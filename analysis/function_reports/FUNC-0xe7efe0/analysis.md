// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe7efe0 — `middleware.(*middleware).checkParamRangeForCreateAssistant`（Range 助手：CreateAssistant，唯一带远程配置分支）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | 返回五元组 `(entity.CreateAssistantParam, bool, string, error, int)`（Ghidra 多值类型名 multireturn_...CreateAssistantParam_bool_string_error_int_）；入参 (m, c, param 56B 值拷贝于入栈) |
| 源位 | middle_param_validate.go:3473 |
| 指令数 | 474（entry 0xe7efe0，body_end(excl) 0xe7fb46=末条指令 0xe7fb41 `JMP 0xe7efe0`+5B，body 2918B；master 槽位 2944B，两口径并存） |
| 调用方 | FUNC-0xe7e4e0 @0xe7ebcb（rel32=1040 自证 ✓） |
| 下游 | getModelRedirect FUNC-0xe5e960 @0xe7f395（rel32=-133690 ✓，跨批）；GetModelConfig（admManageApi fun[1]@itab+0x20 0xe7f3e2）；utf8.RuneCountInString(runtime.countrunes 0x468f20)×3、strings.Index 0x515200、strconv.FormatFloat 0x489a40×4、concatstring4 0x4595e0×2 |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamRangeForCreateAssistant(c core.Context, param CreateAssistantParam) (CreateAssistantParam, bool, string, error, int) {
    if param.Name != nil && utf8.RuneCountInString(*param.Name) > 256 {          // countrunes 0xe7f04d；0x100
        return param, true, "name参数最多256个字符", nil, 0                       // 28B@0x110e05b（冷路 0xe7fae8，len 0x1c@0xe7faf5）
    }
    if param.Description != nil && utf8.RuneCountInString(*param.Description) > 512 {  // 0xe7f08c；0x200
        return param, true, "description参数最多512个字符", nil, 0                 // 35B@0x11181e0（冷路 0xe7fa3a，len 0x23）
    }
    if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 {  // 0xe7f0cc；0x3e800
        return param, true, "instructions参数最多256000个字符", nil, 0             // 39B@0x111e2b4（冷路 0xe7f98c，len 0x27）
    }
    is360 := (len(param.Model) >= 6 && param.Model[:6] == "360GPT") || strings.Index(param.Model, "360gpt") >= 0
    // 0xe7f0f5-0xe7f14f：memequal("360GPT" 0x10f2506,6) 0xe7f116 / Index("360gpt" 0x10f250c) 0xe7f142 SETGE
    if is360 { // —— 360GPT 分支：边界来自远程模型配置 ——
        redirected := m.getModelRedirect(c, param.Model)                          // 0xe7f395 CALL 0xe5e960（跨批）
        cfg, err, errCode := m.admManageApi.GetModelConfig(c, redirected)         // fun[1]@itab+0x20 0xe7f3e2（GetModelConfig=接口槽1）；err≠nil 直接零附加返回（0xe7f3e2 后 TEST，伪代码 pmVar6≠nil 分支）
        detail := new(adm_manage_api_entity.SuperParamsDataDetail)                // newobject 0xe7f4a0（类型 LEA 见 asm；duffcopy 载入配置值 0xe7f40a-0xe7f46a）
        if param.Temperature != nil && (*param.Temperature < detail.MinTemp || detail.MaxTemp < *param.Temperature) {
            // 边界取自配置：min=[RSP+0x1e8] 0xe7f4ed、max=[RSP+0x198] 0xe7f4fc；UCOMISD 0xe7f4f6/0xe7f505
            minS := strconv.FormatFloat(min, 'f', -1, 64)                         // 0xe7f52a（0x66='f',-1,0x40=64）
            maxS := strconv.FormatFloat(max, 'f', -1, 64)                         // 0xe7f559
            reason := "temperature参数应>=" + minS + "，<=" + maxS                 // concatstring4 0xe7f5cf（22B@0x1105cc2 + 5B@0x10eeedb）
            return param, true, reason, nil, 0                                    // 0xe7f5d4-0xe7f645（R10D=1/R11D=0）
        }
        if param.Temperature == nil { param.Temperature = &detail.Temperature }   // 默认=配置值：0xe7f646 LEA RDX,[RAX+0x28]
        if param.TopP != nil && (*param.TopP < detail.MinTopP || detail.MaxTopP < *param.TopP) {
            // min=[RSP+0x1f8] 0xe7f66d、max=[RSP+0x1a8] 0xe7f67c
            reason := "top_p参数应>=" + FormatFloat(min) + "，<=" + FormatFloat(max)  // 16B@0x10fe1a8 前缀（0xe7f748/0xe7f74f）
            return param, true, reason, nil, 0
        }
        if param.TopP == nil { param.TopP = &detail.TopP }                        // 0xe7f7c6（+0x30）
        return param(已补默认), false, "", nil, 0
    }
    // —— 非 360GPT 分支：常量边界（rodata IEEE754 立即数）——
    if param.Temperature != nil && (*param.Temperature < 0.0 || 2.0 < *param.Temperature) {
        // 0xe7f169 UCOMISD XMM0,0；0xe7f176 MOVSD XMM2,[0x1af0f20]=2.0；违例→0xe7f19a
        return param, true, "temperature参数应>=0，<=2", nil, 0                    // 29B@0x110f63b（0xe7f212/len 0x1d@0xe7f221）
    }
    if param.Temperature == nil { param.Temperature = addr(1.0) }                 // new(float64 0xf3a600)←[0x1af0e78]=1.0（0xe7f248-0xe7f260）
    if param.TopP != nil && (*param.TopP <= 0.0 || 1.0 < *param.TopP) {
        // 0xe7f280 UCOMISD JBE（≤0 违例）；0xe7f286 UCOMISD XMM0(1.0),*p JC（>1 违例）
        return param, true, "top_p参数应>0，<=1", nil, 0                           // 22B@0x1105cd8（0xe7f312/len 0x16@0xe7f321）
    }
    if param.TopP == nil { param.TopP = addr(1.0) }                               // 0xe7f348-0xe7f360
    return param(已补默认), false, "", nil, 0
}
```

## 数值范围常量表（IEEE754 rodata 立即数逐一落值）
| 常量 VA | 值(f64) | 用途 |
|---|---|---|
| 0x1af0f20 | 2.0 | 非360GPT Temperature 上界 |
| 0x1af0e78 | 1.0 | 非360GPT Temperature/TopP 默认值；TopP 上界比较数 |
| 0x110f63b | —（串29B） | "temperature参数应>=0，<=2" |
| 0x1105cd8 | —（串22B） | "top_p参数应>0，<=1" |
| 0x1105cc2 / 0x10eeedb | —（串22B/5B） | 360GPT 动态 reason 拼接 "temperature参数应>="/"，<=" |
| 0x10fe1a8 | —（串16B） | 360GPT top_p 动态 reason 前缀 "top_p参数应>=" |

## 边界口径（区分闭开区间，逐指令核实）
| 字段 | 分支 | 允许域 | 违例判据 | 默认回填 |
|---|---|---|---|---|
| Name | 全部 | rune 数 ≤256 | countrunes>0x100（0xe7f04d） | 不回填 |
| Description | 全部 | rune 数 ≤512 | >0x200（0xe7f08c） | 不回填 |
| Instructions | 全部 | rune 数 ≤256000 | >0x3e800（0xe7f0cc） | 不回填 |
| Temperature | 360GPT | [配置min, 配置max]（闭区间，<min 或 >max 违例） | 0xe7f4f6/0xe7f505 | nil→&配置Temperature（+0x28） |
| Temperature | 非360GPT | [0.0, 2.0] 闭区间 | 0xe7f170 JC / 0xe7f17e JC | nil→1.0 |
| TopP | 360GPT | [配置min, 配置max] | 0xe7f676/0xe7f685 | nil→&配置TopP（+0x30） |
| TopP | 非360GPT | **(0.0, 1.0] 左开右闭**（≤0 即违例，0xe7f280 JBE） | 0xe7f280/0xe7f28a | nil→1.0 |

## 返回 ABI（与调用方 0xe7e4e0 读法互锁）
- 56B param 值经 RAX..R9 七寄存器返回（Model{ptr,len}+5 指针字段）；R10=hitRange bool；R11=errCode int；栈区返回 reason {ptr,len}（违例路 [RSP+0x518/0x520]）与 error（XMM15 零化=nil）。
- 违例路统一：param 原值回传 + R10D=1 + R11D=0 + reason；放行路：param（含默认回填）+ R10=0。

## 6 个 Range 助手分工与共享性（本组 2/6，另见 e81480/e84940/e85d00 各报告）
- **本函数是六助手中唯一在 360GPT 分支走远程配置的**：getModelRedirect（0xe5e960，B11-A/B 组范围）→ GetModelConfig（接口槽1）→ SuperParamsDataDetail 边界 + FormatFloat×4+concatstring4×2 动态 reason。其余三个含 360GPT 分支的助手（e81480/e84940/e85d00）均无远程调用，360GPT 分支用静态常量（temp [0,1]/top_p [0,1]）。
- 共享常量："360GPT"/"360gpt"（0x10f2506/0x10f250c）；float 常量池 0x1af0e78(1.0)/0x1af0f20(2.0)（e81480 另用 0x1af0f10=0.9/0x1af0f00=0.5）；reason 串 0x110f63b/0x1105cd8 为 e7efe0/e81480/e84940/e85d00 四处共用。
- CreateThreadAndRun 的助手（e85d00）额外承担嵌套 Thread.Messages 的 role 枚举校验（"role参数取值应为user或assistant"）。

## 未决问题（置信声明）
1. GetModelConfig 返回的 SuperParamsDataDetail 字段名/偏移（min/max 槽 [RSP+0x198/0x1e8/0x1a8/0x1f8] 的类型级来源）→ E1 解码补充；Temperature 默认取 &detail+0x28、TopP &detail+0x30（E2 实证偏移，字段命名推定不落）。
2. getModelRedirect（0xe5e960）内部逻辑 → 本组范围外（返回值仅作为 GetModelConfig 实参，E2 边自证）。
3. GetModelConfig err 路的返回值（伪代码 pmVar6≠nil 直接返回、无 reason）→ asm 未逐坐标钉（置信 B，冷路寄存器恢复）。

## 证据分级
E2 asm/伪代码逐坐标（全部边界判据/常量/返回路）；E3 DB 调用边（0xe7e4e0→本函数 1 边；本函数→0xe5e960 1 边）；E5 三方一致（asm+伪代码+DB；违例 reason 的 {ptr,len} 由 LEA+MOV 立即数对自证）。接口槽位 fun[18]/fun[37] 引自 ART-P06-094；countrunes=runtime.countrunes（utf8.RuneCountInString 的 runtime 层）。
