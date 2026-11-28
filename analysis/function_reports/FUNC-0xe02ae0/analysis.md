// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe02ae0 — `processSensitiveInput`（输入侧敏感检测调度）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (s *service) processSensitiveInput(c core.Context, dispatchMap *sync.Map, param CompletionsParam) (CompletionsParam, string, error, int)` |
| 源位 | service_completions.go:1277（DWARF） |
| 指令数 | 453（entry 0xe02ae0，body_end(excl) 0xe034d7，body 2551B；master 槽位 2560B，两口径并存） |
| DB 直呼入边 | doProcessQuestionStream.func2 ×1；doProcessQuestionNotStream.func2 ×1（经 go 协程异步调度——dispatchMap 即跨协程共享状态载体） |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
func (s *service) processSensitiveInput(c, dispatchMap *sync.Map, param) (CompletionsParam, string, error, int) {
    if !contentAuditEnabledForContext(c, *param.ContentFilter) {       // 0xe02b66
        dispatchMap.Swap("3-3", true); return param, "", nil, 0
    }
    hitAction, rstContent, err, errCode := s.processSensitiveQuestionNew(c, param.Messages)   // @0xe02ba3
    if err != nil {
        if !util.ContextIsNil(c) {
            c.Set("status", strconv.Itoa(errCode)); c.Set("http_code", <静态>); c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode)))
            log.NewLogger(c).Info(s.getCompletionTraceLogData(s))
        }
        dispatchMap.Swap("3-0", true); return param, "", err, errCode
    }
    switch hitAction {
    case "reject":        // 6B
        dispatchMap.Swap("3-4", true); return param, rstContent, nil, 0     // 敏感答内容上抛
    case "white_answer":  // 12B
        dispatchMap.Swap("3-1", true); return param, rstContent, nil, 0     // 白名单答内容上抛
    case "safe_model":    // 10B
        redirected := s.getModelRedirect(c, "360gpt-turbo-32k-responsibility"(31B))    // @0xe02dad
        if redirected == "360zhinao-turbo-safetyguard-bf16-16k-250807"(43B) || redirected == "zhinao"(6B) {
            mc := s.admManageApi.GetModelConfig(c, ...)                   // itab 名解析
            param.SuperParams.Default.{Temperature,TopP,TopK,MaxTokens} = &mc.SuperParams.Default.{...}   // 采样参数指针换绑
        }
        param.Model = redirected
        dispatchMap.Swap("3-2", true); return param, "", nil, 0
    case "data_mask":     // 9B
        tmp := map[string]string{}; json.Unmarshal([]byte(rstContent), &tmp)
        for k, v := range tmp { param.Messages = s.messagesDataMask(param.Messages, k, v) }   // @0xe033e0 原位掩写
        dispatchMap.Swap("3-3", true); return param, "", nil, 0
    default:              // none/normal
        dispatchMap.Swap("3-3", true); return param, "", nil, 0
    }
}
```

## dispatchMap 阶段键矩阵（sync.Map.Swap(key, boxed true)；值恒 runtime.staticuint64s+1）
| 键(3B) | 写入条件 | 坐标 |
|---|---|---|
| "3-0" | QuestionNew err | 0xe02c57（LEA 0x1af3e70→"3-0"） |
| "3-1" | hitAction=="white_answer" | 0xe02d01（0x1af3ee0? 实取 0x1af3ef0→"3-1"） |
| "3-2" | hitAction=="safe_model" | 0xe02f80（0x1af3f00→"3-2"） |
| "3-3" | data_mask / default / audit 关闭 | 0xe030d2、0xe03360、0xe02c??（0x1af3ec0→"3-3"；data_mask 与 default 共用此键） |
| "3-4" | hitAction=="reject" | 0xe032cc（0x1af3ed0→"3-4"） |

注：data_mask 与 default（none）**共用 "3-3"**（两处 LEA 同址 0x1af3ec0，asm 实证）；"3-x" 家族与 rodata 中 "1-x"/"2-x" 键（0x10e9abd..）同属调度阶段标记族，消费方为 doProcessQuestion* 协程族（跨批 B13-C）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 审计门 | 0xe02b66 CALL contentAuditEnabledForContext；TEST AL JZ→Swap("3-3") 直返 |
| 安全模型改写 | 0xe02da1 LEA 31B；0xe02dcc LEA 43B；0xe02dd8 memequal；GetModelConfig 后 4 指针换绑（0xe02edf LEA 同型） |
| data_mask 掩写 | 0xe03065 Unmarshal(map)；0xe033e0 messagesDataMask；mapiterinit 循环 |
| AbortWithStatus | fun[1] @0xe02e8d（安全模型重定向分支内上下文中止） |

## 证据分级
E1 常量全解（5 个 3B 阶段键 + 31B/43B/6B 模型名）；E2 asm/伪代码逐坐标；E3 DB 边（←2 func2 协程入边）；E5 三方一致；接口槽位 admManageApi（service+0x78/0x80）引自 ART-P06-094 同族解析法。

## 未决问题（置信声明）
1. "3-3" 在 data_mask 与 default 共用的业务语义（疑=「无需内容处置」合并标记）→ asm A；意图 B。
2. dispatchMap 消费方完整读集合（doProcessQuestion* 协程与 processMain 的 Get 载荷）→ B13-C 组/后续批（本组仅证写入侧）。
