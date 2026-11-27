// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe85d00 — `middleware.(*middleware).checkParamRangeForCreateThreadAndRun`（Range 助手：ThreadAndRun，兼管嵌套 messages role 枚举）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | 返回五元组 `(entity.CreateThreadAndRunParam, bool, string, error, int)`；入参 (m, c, param 96B 值拷贝) |
| 源位 | middle_param_validate.go:4016 |
| 指令数 | 218（entry 0xe85d00，body_end(excl) 0xe86072，body 882B；master 槽位 896B，两口径并存） |
| 调用方 | FUNC-0xe85180 @0xe8592b（rel32=976 自证 ✓） |
| 下游 | countrunes ×1（0xe85d44）；memequal 0xe85e4a；strings.Index 0xe85e70；duffzero 0xe85d2a(0x47438b)/duffcopy 0xe85d76 等(0x4746ec)×7——96B 参数进出全靠 duffcopy |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamRangeForCreateThreadAndRun(c core.Context, param CreateThreadAndRunParam) (CreateThreadAndRunParam, bool, string, error, int) {
    // duffzero 返回区 0xe85d2a；param 原件保存在 [RSP+0x68 区]（uStack_68），每条 return 前 duffcopy 原值到返回区
    if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 {  // 0xe85d44
        return param, true, "instructions参数最多256000个字符", nil, 0             // 39B@0x111e2b4（0xe85d84，len 0x27；RAX=1/RBX=ptr/ECX=len，RDI/ESI/R8 零化 0xe85d90-0xe85d94）
    }
    for _, msg := range param.Thread.Messages {                    // 循环 0xe85d88-0xe85ec6；slice {ptr, len}=in_stack_18/20（Thread 值内嵌 @+0x10，元素 *CreateMessageParam 8B）
        if !((msg.Role.len == 4 && *(uint32*)msg.Role.ptr == 0x72657375 /*"user"*/) ||
             (msg.Role.len == 9 && *(uint64*)msg.Role.ptr == 0x6e61747369737361 /*"assistan"*/ && msg.Role.ptr[8] == 't')) {
            // ★编译器内联短串比较（无 memequal 调用）：0xe85d9b-0xe85e17 区；违例 0xe85e13 EAX=1
            return param, true, "role参数取值应为user或assistant", nil, 0           // 38B@0x111c944（0xe85e18，len 0x26）
        }
        // 注：本助手不校验 msg.Content（对照 e81de0 的 content 非空检查）
    }
    is360 := param.Model[:6]=="360GPT" || strings.Index(param.Model,"360gpt")>=0   // 0xe85e3e/0xe85e4a；0xe85e64/0xe85e70
    if is360 {  // 360GPT：temp [0,1]、top_p [0,1]
        if param.Temperature != nil && (*param.Temperature < 0.0 || 1.0 < *param.Temperature) {  // uStack_48=+0x40
            return param, true, "temperature参数应>=0，<=1", nil, 0                 // 29B@0x110f658（0xe85ed8）
        }
        if param.TopP != nil && (*param.TopP < 0.0 || 1.0 < *param.TopP) {         // in_stack_50=+0x48
            return param, true, "top_p参数应>=0，<=1", nil, 0                       // 23B@0x11072a4（0xe85f43）
        }
    } else {    // 非 360GPT：temp [0,2]、top_p (0,1]
        if param.Temperature != nil && (*param.Temperature < 0.0 || 2.0 < *param.Temperature) {
            return param, true, "temperature参数应>=0，<=2", nil, 0                 // 29B@0x110f63b（0xe85fb8）
        }
        if param.TopP != nil && (*param.TopP <= 0.0 || 1.0 < *param.TopP) {
            return param, true, "top_p参数应>0，<=1", nil, 0                        // 22B@0x1105cd8（0xe8601b）
        }
    }
    return param, false, "", nil, 0   // 无默认回填；happy 路 duffcopy 原值 + RAX=0（0xe8604b duffcopy 尾）
}
```

## 边界口径与常量
| 字段 | 分支 | 允许域 | 默认回填 |
|---|---|---|---|
| Instructions | 全部 | rune ≤256000 | 无 |
| Thread.Messages[].Role | 全部 | 枚举 {user, assistant}（4B/8B+1B 内联立即数比较：0x72657375、0x6e61747369737361+'t'） | 无 |
| Thread.Messages[].Content | — | **不校验**（与 e81de0 CreateThread 助手差异点） | — |
| Thread.Messages 数组为空 | — | 放行（循环零次，无"messages 非空"门） | — |
| Temperature/TopP | 360GPT | [0,1]/[0,1]（下界闭） | 无 |
| Temperature/TopP | 非360GPT | [0,2]/(0,1] | 无 |
| AssistantId/Thread/Model/ContentFilter/Stream | — | 不在本助手（required/门/禁用在核心 e85180） | — |

返回 ABI（96B 特例）：param 全栈回传（duffcopy），寄存器仅载附加值——RAX=hitRange bool、RBX/RCX=reason {ptr,len}、RDI/RSI=err（零化）、R8=errCode。与调用方 0xe85180 读法（(char)pmVar8、extraout_RDI_00）互锁 ✓。与 e84940（72B，bool 在栈 +0x48）布局不同——由参数体积决定，两口径均已钉。

## 6 个 Range 助手分工与共享性（4/6）
- 唯一承担**嵌套实体（Thread.Messages）字段级枚举校验**的助手；role 常量串 0x111c944 与 e81de0/e82820 共用（"role参数取值应为user或assistant"）。
- 360GPT/非360 边界常量、reason 串与 e84940 完全同集（0x10f2506/0x10f250c、0x110f658/0x11072a4/0x110f63b/0x1105cd8）。
- 本组四助手（e7efe0/e81480/e84940/e85d00）中仅 e7efe0 走远程配置；本函数与 e84940 最同构（96B vs 72B + messages 循环）。

## 未决问题（置信声明）
1. param.Thread.Messages 元素为 *CreateMessageParam 指针（8B 步长 0xe85ec8 ADD 区——循环变量 +8/解引用两级）与 B10 E1（[]*CreateMessageParam）互证；msg 偶为 nil 指针时的行为（解引用 Role.len 会 panic）属原源码语义，如实声明（E2，置信 A）。

## 证据分级
E2 逐坐标；E3 DB 边（0xe85180→本函数 rel32 自证）；E5 三方一致（asm+伪代码+DB；role 立即数 0x72657375/0x6e61747369737361 逐字节解码）。
