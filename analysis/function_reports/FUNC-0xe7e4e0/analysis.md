// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe7e4e0 — `middleware.(*middleware).checkParamForCreateAssistant`（CreateAssistant 参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForCreateAssistant(c gin-core.Context) (int, int, string)`（原型含 `~r0 int, ~r1 int, ~r2 string`；DWARF 局部变量 bodyBytes/apiKey/admKeyInfo/err/errCode/reason/modelCheckOk/hitRange/reply/replyNew 全数恢复） |
| 源位 | middle_param_validate.go:3429（DWARF，pseudocode 头 `Golang source` 行） |
| 指令数 | 508（entry 0xe7e4e0，body_end(excl) 0xe7efc5=末条指令 0xe7efc0 `JMP 0xe7e4e0`+5B，body 2789B；master pclntab 槽位 2816B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe7e2a0 @0xe7e2d7（CALL 0xe7e4e0，rel32 自证 0x204，B10 已钉） |
| 下游 | checkParamRangeForCreateAssistant FUNC-0xe7efe0 @0xe7ebcb（CALL rel32=1040 自证 0xe7ebd0+0x410=0xe7efe0 ✓）；getModelRedirect/GetModelConfig 经 Range 助手间接依赖 |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamForCreateAssistant(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil {                                  // 0xe7e522 CMP [req+0x40],0（http.Request.Body itab@+0x40）
        bodyBytes, _ = io.ReadAll(io.Reader(c.Request().Body))    // 0xe7e55a convI2I(io.Reader 0xfa5aa0)+0xe7e56e io.ReadAll（err 不检查，仅存 ptr/len/cap 0xe7e573-0xe7e583）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))   // 0xe7e5ac-0xe7e6c6（newobject bytes.Buffer 0x100a7e0 40B；assertI2I2 io.WriterTo 0xfa5fa0 分流 nopCloserWriterTo 0x1009ee0/itab 0x1afb398 与 nopCloser 0xffca80/itab 0x1afb3c0；写回 [req+0x40/0x48] 0xe7e6a9/0xe7e6c6）
    reply := new(entity.CreateAssistantParam)                     // 0xe7e6ca LEA 0x1068620（B10 E1 钉扎同型互证）+0xe7e6d1 newobject；*Param 类型 0xf16860
    if err := c.ShouldBindJSON(reply); err != nil {               // fun[50] @itab+0x1a8 0xe7e6e6→CALL 0xe7e702
        log.Error(c, []interface{}{err.Error(), c.Mid()})         // 0xe7e714 error.Error()（error itab+0x18 槽0，非 gin RW）；fun[27] Mid @itab+0xf0 0xe7e73d；log.Error 0xd1bea0 0xe7e807
        return 400, 1001, "请检查参数类型和必传参数"               // 0xe7e80c-0xe7e822（EAX=0x190/EBX=0x3e9/{0x11199dc,0x24=36B}）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))   // 0xe7e842-0xe7e968 回卷 #2（bind 后再回卷，同一 bodyBytes）
    apiKey := intid.ApiKeyString(c)                               // 0xe7e968 CALL 0xd1ab20
    admKeyInfo, err, errCode = m.admManageApi.GetKeyInfo(c, apiKey)  // 0xe7e993 [m+0x18]=admManageApi.tab→fun[0]@itab+0x18（GetKeyInfo=该接口槽0）；CALL 0xe7e9c0；多值 duffzero 0xe7e98a + duffcopy 0xe7e9ea/0xe7ea2a 展开
    if err != nil {                                               // 0xe7ea33 TEST RAX,RAX; JNZ 0xe7ea5c
        return 500, errCode, code.codeText[errCode]               // 0xe7ea5c-0xe7ea93（codeText 全局 0x2262398；mapaccess1_fast64 map[int]string 0xf8f2c0；EAX=0x1f4）
    }
    // 模型白名单：遍历 GetKeyInfo 返回的模型 slice（元素 32B，首字段 string；0xe7ea94 ADD RDX,0x20 实证）
    for _, mm := range admKeyInfo.<models> {                      // 0xe7eaa0-0xe7eb88；命中：reply.Model==mm.Model（memequal 0xe7eae0）|| intid.RequestModelString(c)==mm.Model（0xd17960 0xe7eb32 + memequal 0xe7eb54）
    }
    if !found {                                                   // 循环耗尽 0xe7eaa3/0xe7eb8b JGE 0xe7eee6
        log.Error(c, []interface{}{"check param model not allow:", reply.Model})  // 静态串头 0x1af1a30={0x110df7b,28B}；convTstring 0xe7ef24；log.Error 0xe7ef74
        return 400, 1001, "model参数对应模型未授权"                // 0xe7ef79-0xe7ef8a（EAX=0x190/EBX=0x3e9/{0x11139c5,0x20=32B}）
    }
    replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForCreateAssistant(c, *reply)  // 0xe7eb91-0xe7ebae 复制 56B 值到栈 +0xe7ebcb CALL；返回五元组（Param 值, bool, string, error, int）——hitRange=R10B 0xe7ec60 TEST；err 判定 0xe7ebda CMP [RSP+0x48],0 JNZ 0xe7eeab；reason=[RSP+0x38/0x40]
    if err2 != nil { return 500, errCode2, code.codeText[errCode2] }  // 0xe7eeab-0xe7eee5（codeText 0x2262398）
    if hitRange {                                                 // 0xe7ec60 TEST R10B,R10B; JZ 0xe7ed2a
        log.Error(c, []interface{}{"check param range not allow", reason})    // 静态串头 0x1af1a40={0x110df97,28B}（尾随空格）；convTstring 0xe7ecb2；log.Error 0xe7ed02
        return 400, 1001, reason                                  // 0xe7ed07-0xe7ed19（EAX=0x190/EBX=0x3e9/reason=[RSP+0x108/0xb0]）
    }
    b, _ := json.Marshal(interface{}(replyNew))                   // convT(CreateAssistantParam 0x1068620) 0xe7ed39 + json.Marshal 0x521c60 0xe7ed48
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))           // 0xe7ed7c-0xe7ee92 回卷 #3（用默认值补齐后的 replyNew JSON 重写请求体）
    return 200, 0, ""                                             // 0xe7ee96-0xe7eeaa（EAX=0xc8/EBX=0/ECX=0/RDI=0）
}
```

## 字段校验矩阵（核心本体；数值规则在本组 Range 助手 FUNC-0xe7efe0）
| 字段(CreateAssistantParam 0x1068620 56B，B10 E1) | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体 JSON | ShouldBindJSON 绑定失败 | fun[50] 0xe7e702；错误分支 0xe7e707 | (400,1001,"请检查参数类型和必传参数" 36B) |
| Model | 非空由 binding:"required"（绑定层）；白名单=GetKeyInfo 模型 slice 命中（自身或 RequestModelString） | 循环 0xe7ea94-0xe7eb88 | (400,1001,"model参数对应模型未授权" 32B) |
| Temperature/TopP/Name/Description/Instructions | 范围/长度规则在 checkParamRangeForCreateAssistant（本组 FUNC-0xe7efe0） | CALL 0xe7ebcb | hitRange=true → (400,1001,reason)；err → (500,errCode,codeText) |
| — | key 权限取数失败 | GetKeyInfo err 0xe7ea33 | (500,errCode,codeText[errCode]) |
| — | 全部通过 | — | (200,0,"")，且请求体被 replyNew JSON 重写（0xe7ed48-0xe7ee92） |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| body 读+回卷 ×3 | 读 0xe7e55a-0xe7e573；回卷 0xe7e5ac-0xe7e6c6 / 0xe7e842-0xe7e968 / 0xe7ed7c-0xe7ee92 |
| 绑定 | 0xe7e6ca LEA 0x1068620；0xe7e6d1 newobject；0xe7e6e6 fun[50] 装载；0xe7e702 CALL |
| 绑定失败路径 | 0xe7e714 err.Error（error itab+0x18）；0xe7e73d fun[27] Mid；0xe7e807 log.Error；0xe7e80c-0xe7e822 返回常量 |
| GetKeyInfo | 0xe7e993 [m+0x18]；0xe7e9a3 fun[0]@itab+0x18；0xe7e9c0 CALL；0xe7e98a duffzero(0x474382)；0xe7e9ea/0xe7ea2a duffcopy(0x4746d0) |
| codeText 500 路 | 0xe7ea64 全局 0x2262398；0xe7ea6b LEA 0xf8f2c0；0xe7ea72 CALL mapaccess1_fast64；0xe7ea7e EAX=0x1f4 |
| 白名单循环 | 0xe7ea94 ADD RDX,0x20（元素 32B）；0xe7eae0/0xe7eb54 memequal；0xe7eb32 RequestModelString 0xd17960 |
| Range 调用 | 0xe7eb91-0xe7ebae 56B 值拷贝；0xe7ebcb CALL rel32=1040 ✓；0xe7ebda err 判定；0xe7ec60 hitRange 判定 |
| 收尾 | 0xe7ed39 convT；0xe7ed48 json.Marshal 0x521c60；0xe7ee96 MOV EAX,0xc8 |

## 与 B10 E1 schema 互证
- 参数实体 0x1068620=entity.CreateAssistantParam（56B/ptrdata 0x38）与本核心 newobject 0xe7e6d1 一致（B10 FUNC-0xe7e2a0 钉扎，E1+E2 互锁）。
- binding:"required" 在 Model（tag 层）：核心无 Model 空串门（对照 e85180/e83d80 的 `Model!=""` 门，本函数缺失与 required 一致）。
- 信封契约（wrapper 侧 OpenaiNotStreamErrorResponse 0xfc75a0）不受核心影响：核心只返回三元组。

## 骨架归一化对比（组内 Create* 全链四核：e7e4e0/e80960/e83d80/e85180）
公共骨架（按序）：body 读+回卷① → ShouldBindJSON → 绑定失败路（err.Error+Mid+log.Error→(400,1001,"请检查参数类型和必传参数"@0x11199dc 36B；常量集 0xf4c320/0xf3a4c0/0x100a7e0/0x1af6aa0/0xfa5fa0/0xfa5aa0/0x1009ee0/0xffca80/0x1afb398/0x1afb3c0 全同）→ 回卷② → ApiKeyString 0xd1ab20 → GetKeyInfo（admManageApi fun[0]）→ (500,errCode,codeText) → 白名单循环（memequal×2+RequestModelString 0xd17960，元素 32B）→ (400,1001,"model参数对应模型未授权"@0x11139c5 32B) → Range 助手 CALL → (500,errCode,codeText) → hitRange 路（log "check param range not allow"@0x1af1a40）→ (400,1001,reason) → json.Marshal → 回卷③ → (200,0,"")。
差异（全链四核互比，全部为增量语义非骨架变形）：
| 函数 | Model 空串门 | content_filter 检查 | Range 助手 | 指令数 |
|---|---|---|---|---|
| e7e4e0 | 无（binding required） | 无 | 0xe7efe0 @0xe7ebcb | 508 |
| e80960 | 有（Model!="" 门） | 无（ModifyAssistantParam 无该字段） | 0xe81480 @0xe8106e | 514 |
| e83d80 | 有 | 有（==false 拒绝） | 0xe84940 @0xe84514 | 548 |
| e85180 | 有 | 有（==false 拒绝） | 0xe85d00 @0xe8592b | 542 |

对照 List* 三核（e7fe20/e831e0/e86340）：无 ApiKeyString/GetKeyInfo/白名单/Range，改 ShouldBindQuery+limit/order 内联校验；对照 body-简核（e81de0/e82820）：无权限/Range，改 messages 循环。

## 跨批依赖（显式记录，AGENTS §8）
- FUNC-0xe7efe0（本组已析）、intid.ApiKeyString 0xd1ab20 / intid.RequestModelString 0xd17960、log.Error 0xd1bea0、code.codeText 0x2262398（MOD-012 文案表）、admManageApi 接口（GetKeyInfo=槽0；接口 itab VA 未在本批解码，字段偏移 [m+0x18/0x20] E2 实证）。
- GetKeyInfo 多值返回含 32B 元素 slice（首字段 string）：元素结构类型级解码留 E1 补充（本批 E2 只钉 32B 步长与首字段 string 比对）。

## 未决问题（置信声明）
1. GetKeyInfo 返回的模型 slice 元素类型（32B，首字段 string）名称/全字段 → E1 类型元数据解码补充（步长+比对用法置信 A；命名不落，置信 C）。
2. admManageApi 接口方法表 VA 与 GetKeyInfo/GetModelConfig 槽位表 → 后续接口表专项（本批仅 E2 偏移实证）。
3. "重写请求体"（回卷③用 replyNew JSON）对下游 handler 的语义影响（下游以重写后 body 为准）→ P07/P10 动态验证（asm 三处回卷置信 A；业务影响置信 B）。

## 证据分级
E1 类型（0x1068620 参数实体 B10 解码互证；codeText 0x2262398 symtab 实证）；E2 asm/伪代码逐坐标（本文件全部坐标）；E3 DB 调用边（wrapper→funcval；func1→checker 0xe7e2d7；checker→Range 0xe7ebcb）；E5 三方一致（asm+Ghidra 伪代码+DB v1.2 指令流互锁；DWARF 变量名与控制流一致）。接口槽位 fun[18]/fun[27]/fun[37]/fun[50] 均引自 ART-P06-094（analysis/metadata/gin_core_interface_methods.json）。
