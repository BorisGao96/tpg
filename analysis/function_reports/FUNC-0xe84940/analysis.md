// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe84940 — `middleware.(*middleware).checkParamRangeForCreateRun`（Range 助手：CreateRun，最薄全静态分支）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | 返回五元组 `(entity.CreateRunParam, bool, string, error, int)`；入参 (m, c, param 72B 值拷贝) |
| 源位 | middle_param_validate.go:3926 |
| 指令数 | 251（entry 0xe84940，body_end(excl) 0xe84eb9，body 1401B；master 槽位 1408B，两口径并存） |
| 调用方 | FUNC-0xe83d80 @0xe84514（rel32=1063 自证 ✓） |
| 下游 | 仅 countrunes ×1（0xe84984）、memequal 0xe849b6、strings.Index 0xe849e2；**无 newobject/无远程调用/无默认回填** |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamRangeForCreateRun(c core.Context, param CreateRunParam) (CreateRunParam, bool, string, error, int) {
    if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 {  // 0xe84984；in_stack_28=+0x20 Instructions*
        return param, true, "instructions参数最多256000个字符", nil, 0             // 39B@0x111e2b4（0xe84e79，len 0x27）
    }
    is360 := param.Model[:6]=="360GPT" || strings.Index(param.Model,"360gpt")>=0  // 0xe849aa/0xe849b6 memequal；0xe849d6/0xe849e2 Index
    if is360 { // 360GPT：两字段均 [0,1] 闭区间（下界闭！）
        if param.Temperature != nil && (*param.Temperature < 0.0 || 1.0 < *param.Temperature) {
            return param, true, "temperature参数应>=0，<=1", nil, 0                 // 29B@0x110f658（0xe84a9b，len 0x1d）
        }
        if param.TopP != nil && (*param.TopP < 0.0 || 1.0 < *param.TopP) {
            return param, true, "top_p参数应>=0，<=1", nil, 0                       // 23B@0x11072a4（0xe84b79，len 0x17）
        }
    } else {   // 非 360GPT：temp [0,2]；top_p (0,1]
        if param.Temperature != nil && (*param.Temperature < 0.0 || 2.0 < *param.Temperature) {
            return param, true, "temperature参数应>=0，<=2", nil, 0                 // 29B@0x110f63b（0xe84c5b，len 0x1d）
        }
        if param.TopP != nil && (*param.TopP <= 0.0 || 1.0 < *param.TopP) {
            return param, true, "top_p参数应>0，<=1", nil, 0                        // 22B@0x1105cd8（0xe84d39，len 0x16）
        }
    }
    return param, false, "", nil, 0                                                // 无默认回填（nil Temperature/TopP 保持 nil 透传）
}
```

## 边界口径与常量
| 字段 | 分支 | 允许域 | 默认回填 |
|---|---|---|---|
| Instructions | 全部 | rune ≤256000（文案 "instructions参数最多256000个字符" 39B——本函数文案字段名正确，与 e81480 的 name 误文案对照） | 无 |
| Temperature | 360GPT | [0.0, 1.0]（<0 违例，0 允许） | 无（nil 透传） |
| Temperature | 非360GPT | [0.0, 2.0] | 无 |
| TopP | 360GPT | [0.0, 1.0]（<0 违例，0 允许） | 无 |
| TopP | 非360GPT | (0.0, 1.0]（≤0 违例） | 无 |
| AssistantId/Model/ContentFilter/Stream | — | 本助手不校验（required/门/禁用在核心 e83d80） | — |

float 常量：1.0 上界比较用 [0x1af0e78]、2.0 上界用 [0x1af0f20]（与 e7efe0/e81480 共池）；0.9/0.5 不出现（无默认回填）。全部 reason 串为静态 {LEA,MOV len} 对自证（0xe84a9b/0xe84aaa、0xe84b79/0xe84b88、0xe84c5b/0xe84c6a、0xe84d39/0xe84d48、0xe84e79/0xe84e88）。

## 6 个 Range 助手分工与共享性（3/6）
- 与 e7efe0/e81480/e85d00 同属"全静态"组（无 GetModelConfig）；差异：本函数**无任何默认回填**（CreateRunParam 的 Temperature/TopP nil 即透传 nil），360GPT 与非 360GPT 两分支仅边界常量不同（[0,1] vs [0,2]/(0,1]）。
- CreateRunParam 无 Name/Description 字段 → 三个 countrunes 只剩 Instructions 一个。
- 返回 ABI：72B param 无法进 9 寄存器 → param 栈回传（[RSP..0x48)），bool@+0x48、reason@+0x50/0x58、err@+0x60、errCode@+0x68（调用方 0xe84519-0xe84528 MOVZX R15D,[RSP+0x48]/CMP [RSP+0x60] 读法互锁 ✓）。

## 未决问题（置信声明）
1. TopP 360GPT 分支下界口径（<0 违例 → 0 允许）与非 360（≤0 违例）不对称为 E2 实证；与 e7efe0 360GPT=配置边界、e85d00 同本函数口径一致（置信 A）。

## 证据分级
E2 逐坐标；E3 DB 边（0xe83d80→本函数 rel32 自证）；E5 三方一致（asm+伪代码+DB）。
