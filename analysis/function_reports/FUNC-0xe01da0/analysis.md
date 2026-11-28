# FUNC-0xe01da0 — `(*service).processVector`（向量分派决策）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) processVector(c core.Context, dispatchMap *sync.Map, param CompletionsParam) (CompletionsParam, string, error, int)`（DWARF 原型；param 344B 栈传，返回经栈+寄存器混合） |
| 源位 | service_completions.go:1223 |
| 指令数 | 672（entry 0xe01da0，body_end(excl) 0xe02aca，body 3370B；槽位 3392B） |
| 调用方 | DB 2 直呼：0xe06780(doProcessQuestionStream.func1)、0xe11f20(func1)（C 组 goroutine 闭包） |

## MOD-031 向量接口槽位（E5）
- 向量检索经 `s.sensitiveWord.InterventionAnswer` 接口分派：asm `MOV R8,[tab+0x38]; MOV R8,[R8+0x28]`（敏感词 Repo itab fun 表第 4 项 @+0x38）；GoReSym 接口重建：`InterventionAnswer(core.Context, string) (InterventionAnswerResult, error, int)`（E4）。
- 向量仓库实例 vectorRepo 在 New 装配（FUNC-0xdf4ca0 ⑦），本函数实际走敏感词仓库的干预检索（向量化+命中一体化），MOD-031 vector_model_repo 为其下游 HTTP 仓库层。
- 返回结构 InterventionAnswerResult 56B（7 qword），其**末 16 字节为 string 字段**（调用方以 [RSP+0x2b0]/[0x2b8]=q5/q6 作为返回 vectorContent 直读；被调 epilogue 9 寄存器 RAX..R11 + 双 ~r0 DWARF 分块互证，E2/E5）。

## 控制流（伪源码重建；asm/反编译一致 E5）
```go
func (s *service) processVector(c core.Context, dispatchMap *sync.Map, param CompletionsParam) (CompletionsParam, string, error, int) {
    // 1) 检索白答案短路
    if white := intid.RetrievalWhiteAnswer(c); white != "" {          // 0xd1aca0
        dispatchMap.Swap("2-1", true)                                  // 0x47dde0；键头 @0x1af3ea0（E1 实读 "2-1"）
        return param, white, nil, 0
    }
    // 2) 配置门控：GetCnf err==nil 才做 apikey 前缀匹配
    cfg, err := config.GetCnf()                                        // 0xd17160；TEST RAX(err) JZ 扫描
    matched := false
    if err == nil {
        for _, k := range cfg.VectorEnableApikey {                     // []string @cfg+0x20（asm 槽 0x448/0x450）
            if strings.HasPrefix(intid.ApiKeyString(c), k) { matched = true; break }   // 0xd1ab20+0x407780 memequal
        }
    }
    if len(param.Messages) == 0 || !matched {
        dispatchMap.Swap("2-2", true); return param, "", nil, 0        // 键头 @0x1af3eb0 "2-2"
    }
    // 3) 多模态图片拒绝：任一分片 type=="image_url" → 禁用向量
    for _, msg := range param.Messages {
        if parts, ok := msg.Content.([]any); ok {
            for _, p := range parts {
                m := p.(map[string]any)                                // 硬断言 panicdottypeE
                if t, _ := m["type"].(string); t == "image_url" {      // efaceeq vs 常量（二进制唯一 "image_url"@0x10f692c）
                    dispatchMap.Swap("2-2", true); return param, "", nil, 0
                }
            }
        }
    }
    // 4) 输入构造：末消息 content 扁平化（string 直取；[]any string/嵌套 map 值拼接）
    last := param.Messages[len(param.Messages)-1]
    inputStr := flattenContent(last.Content)
    // 5) 模板参数拼接
    if last.Role == "system" (len6) && tpl := intid.ParamSystemPromptTplParam(c); tpl != "" {
        tmp := map[string]string{}; json.Unmarshal([]byte(tpl), &tmp)
        for _, v := range tmp { inputStr += v }
    } else if last.Role == "user" (len4) && tpl := intid.ParamUserPromptTplParam(c); tpl != "" {
        tmp := map[string]string{}; json.Unmarshal([]byte(tpl), &tmp)
        for _, v := range tmp { inputStr += v }
    }
    // 6) 干预/向量检索
    result, _, _ := s.sensitiveWord.InterventionAnswer(c, inputStr)
    if len(result.<末尾 string 字段>) == 0 {                            // asm CMP [RSP+0x2b8],0（=q6=len）
        dispatchMap.Swap("2-2", true); return param, "", nil, 0
    }
    dispatchMap.Swap("2-1", true)
    return param, result.<末尾 string 字段>, nil, 0
}
```
- dispatchMap 键实为 **"2-1"/"2-2"（连字符）**——Ghidra 符号 gostr_2_1/gostr_2_2 的下划线为符号名净化，ELF 直读字符串为 '2-1'(3)/'2-2'(3)（E1，两处 Swap 调用点 0xe01ed5/0xe01ee3→0x1af3ea0 与 0xe0201c/0xe02031→0x1af3eb0、成功尾部 0xe02563/0xe025d3）。
- 消费端：doProcessQuestionNotStream.func3（FUNC-0xe11900）轮询 Load("2-2")（及 "3-3"）。

## 证据分级
直接证据：asm 672 条、DB 55 出边（直呼 54/间呼 1=InterventionAnswer fun 槽）、"2-1"/"2-2"/"image_url" ELF 直读、InterventionAnswerResult 56B+末字段 string（epilogue/DWARF/调用方三互证）。推断（中置信）：InterventionAnswerResult 内部前 5 qword 字段名未落盘；VectorEnableApikey 字段名（Ghidra 未名，按 cfg+0x20 []string 结构）；模板 map 值拼接顺序（map 迭代随机序，源码语义=任意序拼接）。

## 未决问题
1. InterventionAnswer 实现体（FUNC-0xd4bd80，repo_result.go:494，608 指令）属仓库层批次；本报告已临时导出至 /tmp 复核返回寄存器布局（未入仓库，未登记）。
2. "2-1"/"2-2" 与 C 组 dispatchMap 其他键（"3-3" 等）的全键语义表归 C 组汇总。
