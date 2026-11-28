// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# updateParamByWebSearch.func4（rstLen goroutine）
（`app/internal/router/middleware.(*middleware).updateParamByWebSearch.func4`，源位 middle_process_web_search.go:191；entry 0xe95ac0，指令数 169，body 排他端 0xe95e58，body 920B；master 槽位口径见 metadata，两口径并存）

## 身份/边界
funcval{0xe95ac0, param, m, c, rstLen, chConfig}（newproc 0xe93f87）；源位 :191；下游 getModelRedirect 0xe5e960（跨批 rel32 ✓）、admManageApi.GetModelConfig（itab+0x20 槽1，ART-P06-094 契约同 B11）、config.GetCnf、mapaccess1_faststr×2、chansend、func4.1 defer。

## 语义（伪源码 E2/E5）
```go
func() {
    defer func4.1()                                    // open-coded defer（deferBits [RSP+0x7c9]）
    if strings.Contains(param.Model, "360GPT"/"360gpt") {   // memequal len>=6 / Index SETGE（同主函数常量对）
        realModel := m.getModelRedirect(c, param.Model)      // B11 契约：360GPT 族重定向
        modelConfig, err, errCode := m.admManageApi.GetModelConfig(c, realModel)
        if <0 < 取值> { *rstLen = <modelConfig 字段>/2 }      // duffzero+duffcopy SuperParamsDataDetail 值域，Ghidra 字段恢复为 errCode 槽（置信 B：字段名未钉，偏移实证）
    } else {
        cfgContent := config.GetCnf()                        // fastrand 桩（map 迭代随机化不涉及）
        if err == nil {
            m := cfgContent.<openaiModelConfig map[string]map[string]int>["prompt_tokens"]   // 13B key 内联
            if m[param.Model] > 0 { *rstLen = m[param.Model] / 2 }
        }
    }
    chConfig <- struct{}{}
}
```
（*rstLen 缺省 500 由主流程 new(int)=500 预置；仅成功路覆盖。）

## 与 B11 契约衔接
getModelRedirect/GetModelConfig 调用形态与 B11 Range 助手 360GPT 分支一致（itab+0x20 槽1、错误即零附加返回）；本函数是本组唯一触发模型授权链的 goroutine。

## 证据
E2 169 指令全坐标；E3 DB：caller 无直呼（funcval），callee getModelRedirect 1 边（跨批）；置信 A（modelConfig 取值字段名置信 B）。
