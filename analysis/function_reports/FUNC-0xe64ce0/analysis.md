// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamRange
// function_id: FUNC-0xe64ce0
# FUNC-0xe64ce0 — `middleware.(*middleware).checkParamRange`（参数范围校验）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamRange(c core.Context, p *CompletionsParam 展开参数) (*CompletionsParam, bool, string, error, int)` —— 入参为 CompletionsParam 全字段展开（调用方 duffcopy 传参），返回（回填默认值后的 CompletionsParam 栈返回, 越界 bool, 动态 reason, err, errCode） |
| 源位 | middle_param_validate.go:696（DWARF） |
| 指令数 | 552（entry 0xe64ce0，body_end(excl) 0xe65818，body 2872B；master pclntab 槽位 2880B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkParam（FUNC-0xe5f600 @0xe5fdd1）、checkParamForNoFilter（FUNC-0xe60be0）——B3 已记录调用契约 |

## 语义（伪源码重建；反编译可用，三方一致 E5；v2 修正 function 存在性分支方向）
```go
func (m *middleware) checkParamRange(c, p...) (*CompletionsParam, bool, string, error, int) {
    is360 := strings.HasPrefix(p.Model, "360GPT") || strings.Index(p.Model, "360gpt") >= 0   // 0xe64d60/0xe64d8c
    if is360 {
        mc, err, errCode := m.admManageApi.GetModelConfig(c, p.Model)   // fun[1]（0xe64dee）
        if err != nil { return nil, false, "", err, errCode }          // 0xe64e6a duffcopy 栈返回
        dest := mc.SuperParamsDataDetail 默认表                          // newobject 0xe64ea0 + duffcopy 链
        if p.MaxTokens != nil && (*p.MaxTokens <= min || max < *p.MaxTokens) {
            return nil, true, "max_tokens参数应>" + itoa(min) + "，<=" + itoa(max), nil, 0   // concatstring4 0xe64fc4；返回 (…,1,reason,nil,0) 0xe64fd6
        }
        if p.Temperature != nil && 越界 { "temperature参数应>="+FormatFloat(min,"f",-1,64)+"，<="+… }   // 0xe6504a FormatFloat
        if p.TopP != nil && 越界       { "top_p参数应>="+… }
        if p.TopK != nil && 越界       { "top_k参数应>="+… }
        if p.RepetitionPenalty != nil && 越界 { "repetition_penalty参数应>="+… }
        _ = p.PresencePenalty; _ = p.FrequencyPenalty          // 仅默认值回填，无范围校验
        if p.NumBeams != nil && 越界   { "num_beams参数应>="+… }
    }
    // tools 扫描：tools[i].FunctionCall=="function"（0x6e6f6974636e7566）且 ToolChoice==nil → ToolChoice="auto" 装箱
    params := CompletionsParam{ 全字段来自入参 + 上述默认回填 }      // 栈上重建
    if !checkFunctionParamExist(params) {                            // 0xe65733 → 0xe65820；返回语义=「tool_choice
        // 引用的 function 均存在于 tools」的校验通过布尔——false(AL=0) 经 0xe6573a JZ 0xe6578a 进错误返回
        return &params, true, "tool_choice指定的function在tools参数里不存在", nil, 0   // 0xe6578a-0xe657dc（MOV EAX,1 @0xe657bd；54B@0x112c8a4）
    }
    return &params, false, "", nil, 0                                 // 0xe6573c-0xe65789（0xe65773 全零寄存器 = 通过）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 360GPT 判定 | 0xe64d60 memequal("360GPT")；0xe64d8c strings.Index("360gpt") |
| GetModelConfig | 0xe64dee 间接调用（fun[1]）；duffcopy 栈返回 0xe64e0a/0xe64e6a |
| 默认表 | 0xe64ea0 newobject(SuperParamsDataDetail)；0xe64f8a duffcopy ×11 默认回填 |
| 六项范围 | MaxTokens 0xe64f27 FormatInt+0xe64fc4 concatstring4；Temperature/TopP/TopK/RepetitionPenalty/NumBeams 0xe6504a FormatFloat("f",-1,64)+concatstring4 ×6；分隔 "，<=" 5B@0x10eeedb；文案前缀 20/22/16/16/29/20B @0x1103520/0x1105cc2/0x10fe1a8/0x10fe1b8/0x110f61e/0x1103534 |
| bad 返回 | 0xe64fd6 `MOV EAX,1`（越界 bool=1），reason=(RBX,RCX)，err=nil，errCode=0 |
| tools 扫描 | 伪代码 tools 循环区段：FunctionCall=="function" 判（8B 常量比较）→ ToolChoice="auto" 装箱 |
| function 存在性 | 0xe65733 `CALL 0xe65820`（checkFunctionParamExist）；0xe65738 `TEST AL`；0xe6573a `JZ 0xe6578a`——**false(AL=0) 进错误返回**（0xe6578a 块：0xe657bd `MOV EAX,1`，reason 54B@0x112c8a4 "tool_choice指定的function在tools参数里不存在"，err/errCode 全零）；true(AL≠0) 落 0xe6573c 放行（0xe65773 全零寄存器）。v1 报告将方向写反，本 v2 修正（复审 P06-B4） |
| 放行/参数回填 | 0xe6573c-0xe65789 params 栈重建 + (false,"",nil,0)；0xe6578a-0xe657dc 同型错误返回 |

## 未决问题（置信声明）
1. `checkFunctionParamExist`（FUNC-0xe65820）本批只记录调用契约、返回布尔语义（true=校验通过/false=tool_choice 引用的 function 缺失→错误）与固定 reason（其内部留后续子批）。
2. SuperParamsDataDetail 六项 min/max 的数值语义 = adm_manage_api_entity 默认表（Ghidra DWARF 名，置信 B；数值由 GetModelConfig 运行时提供）。
3. PresencePenalty/FrequencyPenalty 仅默认回填无范围校验（伪代码两处 `== nil → dest 默认` 直通，置信 A）。
4. 非 360GPT 模型跳过全部范围校验与 function 存在性检查（goto 0xe6573c，置信 A）。

## 证据分级
E1 类型/接口（ModelConfigData/SuperParamsDataDetail、CompletionsParam 全字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
