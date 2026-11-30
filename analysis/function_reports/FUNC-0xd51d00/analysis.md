# FUNC-0xd51d00 — `so_model_repo.(*repo).GetResultNotStream`（非流式模型调用主流程：backoff 单次 + 响应规整）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResultNotStream(c gin-core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)`（DWARF 原型+from_rtti_method 同形；方法表 *so_model_repo.repo @0xfdf7e0） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:265（DWARF decl_line 265 与 pcfile 一致） |
| 指令数 | 1211（entry 0xd51d00，排他端 0xd538be，body 7102B=0x1BBE；asm 头部标签 0xd538bd 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=7104（=0x1BC0，pclntab 槽位口径 entry..next entry 0xd538c0，含对齐填充 2B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：Repo 接口方法（go:itab.*so_model_repo.repo,so_model_repo.Repo @0x1b00a50），调用方经 itab 动态分发——如实声明 |
| 出边 | 直呼 108 条（语义主链全坐标已由脚本提取存档；关键）：0xd51d6b log.NewLogger / 0xd51df4 zap.Info / 0xd51e25 getDomain(FUNC-0xd4f380) / 0xd51e74 concatstring3、0xd51ec0 concatstring4 / 0xd51f07 c.Set("dst_url") / 0xd51f2a duffzero(0x47433d=320B ModelConfigData) + 0xd51f6a CALL RDX（admManageApi.GetModelConfig）+ 0xd51f8a/0xd51fad duffcopy(0x474628=320B)×2 / 0xd51ff1-0xd5204a GetCnf + duffcopy 512B×2 / 0xd520c0 mapaccess2_faststr("so_model_not_stream_timeout" 27B) / 0xd52120-0xd52209 strings.Replace/Index ×5（mod_glm 链） / 0xd5222e ApiKeyShortString / 0xd52253 NewLogger + 0xd522d4 zap.Info / 0xd522f6/0xd52360 c.Set("real_model"/"proxy_model") / 0xd52372 ModelString / 0xd52435 QpsCountLog("Model Usage") / 0xd5244a CreatedInt / 0xd52467 RequestIdString / 0xd52480 time.Now / 0xd524ca duffzero(0x474390=80B func1 捕获块实测) / 0xd5258a backoff.RetryNotify / 0xd525c6 StatusText(429) / 0xd525e1 Index / 0xd52640 Sprintf("%s gpu busy") / 0xd52736/0xd528c4 log.Error / 0xd52807 Index("context canceled") / 0xd52972-0xd529b8 Since/Set("model_cost") / 0xd529ec time.Now + 0xd52a09 Sub + 0xd52ac3 prom.LatencyLog("Not Stream Res" 14B) / 0xd52acf newobject(SoModelNotStreamResponse) + 0xd52b04 json.Unmarshal / 0xd52b45 util.ContextIsNil / 0xd52bf9 QpsCountLog("Empty Content") / 0xd52e8a duffzero(0x474379=144B choices 元素) / 0xd52f0f growslice / 0xd52f62 runtime.wbMove / 0xd52faa duffcopy(0x4746c2=144B 实测) / 0xd53067/0xd5312a QpsCountLog("Empty Content"/"Error Content") / 0xd53080 utf8.ValidString / 0xd53162-0xd532c2 memequal ×5（agent 模型名表） / 0xd53400/0xd534d5 QpsCountLog("Token Usage NotStream" 21B)×2 / 0xd534ea-0xd53553 ParamMessageOuterString ×3 + json.Valid + stringtoslicebyte / 0xd53580-0xd535af ResponseDatasetsInfoString ×2 / 0xd535e0 RequestModelString / 0xd5360a duffzero(0x474374=160B OpenaiResponse) / 0xd53733-0xd537f7 convT64 ×4 + c.Set("prompt_tokens"/"completion_tokens"/"total_tokens"/"prompt_cache_hit_tokens") / 0xd53840 convT + 0xd5384f json.Marshal / 0xd5388c morestack.abi0；间接 17 条：0xd51f07/0xd51f6a/0xd5231b/0xd52360 CALL RDX（c.Set×2+GetModelConfig）等（全表见 asm），0xd525af CALL RCX（backoff operation funcval 首调）、0xd52c3c CALL RCX（c.Set "model_cost"）、0xd53765 等 CALL RDX ×4（c.Set token 四键） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读+DWARF 四方一致，E5）
```go
// repo_result.go:265
func (r *repo) GetResultNotStream(c core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
    log.NewLogger(c).Info("get so model params:", string(modelParam))       // 0xd51d6b/0xd51df4
    domain, path := getDomain(c, "so_model", modelType)                     // 0xd51e25
    api := domain + "?model=" + modelType                                    // 0xd51e74
    if path != "" { api = domain + path + "?model=" + modelType }            // 0xd51ec0
    c.Set("dst_url", api)                                                    // 0xd51f07
    modelConfig, err, _ := r.admManageApi.GetModelConfig(c, api)             // 0xd51f2a duffzero 320B + 0xd51f6a；duffcopy 320B ×2
    if err != nil { return nil, err, errCode(0 区) }                          // RawMessage 零值直返
    innerModelType := modelType
    if modelConfig.InnerModel != "" { innerModelType = modelConfig.InnerModel }   // 副本 InnerModel@0x10
    cfg, err := config.GetCnf()                                              // 0xd51ffa（先取超时再替换 api——顺序与 GetResult 不同，如实记录）
    timeout := 600
    if err == nil { if v, ok := cfg.TimeoutConfig["so_model_not_stream_timeout"]; ok && v >= 1 { timeout = v } }   // 0xd520c0（键 27B）
    api = strings.Replace(api, modelType, innerModelType, -1)
    if strings.Index(domain, "mod_glm") >= 0 && strings.Index(innerModelType, "-") >= 0 {
        api = strings.Replace(api, innerModelType, strings.Replace(innerModelType, "-", "_", -1), -1)
    }
    apikeyShort := intid.ApiKeyShortString(c)                                // 0xd5222e
    log.NewLogger(c).Info("get so model api:", api)                          // 0xd52253/0xd522d4
    c.Set("real_model", modelType); c.Set("proxy_model", innerModelType)     // 0xd522f6/0xd52360
    prom.QpsCountLog("Model Usage", 1.0, modelType, ...)                     // 0xd52435
    created := intid.CreatedInt(c); requestId := intid.RequestIdString(c)    // 0xd5244a/0xd52467
    start := time.Now()                                                      // 0xd52480
    var res []byte                                                           // res 槽 local_a00（&res 传给 func1）
    operation := GetResultNotStream.func1{timeout, api, modelParam, c, &res} // 0xd524ca duffzero 80B + 逐槽装配
    err = backoff.RetryNotify(operation, backoff.StopBackOff{}, nil)         // 0xd5258a CALL 0xd2c960（notify=nil；策略 itab @zerobase——单次执行）
    if err != nil {
        msg := err.Error()                                                   // 0xd525af 区 fun[0]
        if strings.Index(msg, http.StatusText(429)) >= 0 {                   // 0xd525c6/0xd525e1
            log.Error(c, fmt.Sprintf("%s gpu busy", modelType), msg)         // 0xd52640/0xd52736
            return nil, errors.New(msg), 10143                                // 0x279f
        }
        if strings.Index(msg, "context canceled") < 0 {                      // 0xd52807
            log.Error(c, "get_so_model_not_stream_error_", msg)              // 0xd528c4（静态 gostr 头）
        }
        return nil, errors.New(msg), 10141                                    // 0x279d
    }
    c.Set("model_cost", time.Since(start)/1e6/ms)                            // 0xd52972-0xd529c5（10B key）
    prom.LatencyLog("Not Stream Res", apikeyShort, modelType, time.Since(start))   // 0xd529ec-0xd52ac3（14B tag @0x10fc2a1）
    response := &so_model_entity.SoModelNotStreamResponse{}
    if err := json.Unmarshal(res, response); err != nil {                    // 0xd52b04
        log.Error(c, "unmarshal_so_model_not_stream_re…", err.Error(), string(res))   // 0xd52d20（[3]any 含 res 字符串）
        return nil, errors.New(err.Error()), 10142                            // 0x279e
    }
    if response.InputTokenNum < response.RealPrefixCacheLength {             // +0x30 vs +0x58（asm 0xd52b6c 区）
        response.RealPrefixCacheLength = response.InputTokenNum
    }
    if len(response.Output) == 0 && !util.ContextIsNil(c) {                  // 0xd52b45；Output []string
        prom.QpsCountLog("Empty Content", 1.0, modelType, ...)               // 0xd52bf9（13B @0x10fb438）
    }
    var choices []openai_model_entity.OpenaiNotStreamResponseChoices
    for _, out := range response.Output {                                    // 0xd52e0c 区循环（len @0xd52e... ）
        elem := OpenaiNotStreamResponseChoices{Role: "assistant", Delta: Delta{Content: any(out)}, ...}   // 0xd52e8a duffzero 144B；Role 9B @0x10f6ffe 直读；0xd52eba convTstring
        choices = append(choices, elem)                                      // 0xd52f0f growslice + 0xd52f62 wbMove + 0xd52faa duffcopy 144B
        if len(out) == 0 { prom.QpsCountLog("Empty Content", ...) }          // 0xd53067
        if !utf8.ValidString(out) { prom.QpsCountLog("Error Content", ...) } // 0xd53080/0xd5312a（13B @0x10fb42b）
    }
    if modelType ∈ {"360GPT_S2_V10_AGENT","360GPT_S2_V10.1_AGENT","360gpt-turbo-32k-agent","360gpt-pro-4k-agent","360gpt-pro-8k-agent"}   // 0xd53162-0xd532c2 memequal ×5
       && len(response.Choices) > 0 { choices = response.Choices }           // 整表替换（response.Choices @+? 字段）
    prom.QpsCountLog("Token Usage NotStream", float64(response.InputTokenNum), apikeyShort, modelType, 计/不计 flag=1)   // 0xd53400（21B @0x1102823 邻域直读="Token Usage NotStream"? 实测 21B tag）
    prom.QpsCountLog("Token Usage NotStream", float64(response.OutputTokenNum), apikeyShort, modelType, flag=0)          // 0xd534d5
    inputMessage := []byte(nil)
    if s := intid.ParamMessageOuterString(c); s != "" {                      // 0xd534ea（三次调用：试空+取值+再取——双调用形态同前）
        if json.Valid([]byte(s)) { inputMessage = []byte(s) }                // 0xd53525 Valid
    }
    datasets := []byte(nil)
    if s := intid.ResponseDatasetsInfoString(c); s != "" { datasets = []byte(s) }   // 0xd53580
    reply := openai_model_entity.OpenaiNotStreamResponse{                    // 0xd5360a duffzero 160B(OpenaiResponse)
        Created: created, Id: requestId, Model: intid.RequestModelString(c), Choices: choices,
        Usage: {CompletionTokens: response.OutputTokenNum, PromptTokens: response.InputTokenNum,
                TotalTokens: In+Out, CachedTokens: response.RealPrefixCacheLength, NonCachedTokens: In-RealPrefixCacheLength},   // 五值装配 0xd5360a-0xd5372f 区
        InputMessage: inputMessage, Datasets: datasets}
    c.Set("prompt_tokens", In); c.Set("completion_tokens", Out); c.Set("total_tokens", In+Out); c.Set("prompt_cache_hit_tokens", RealPrefixCacheLength)   // 0xd53733-0xd5382c
    b, _ := json.Marshal(reply)                                              // 0xd53840 convT + 0xd5384f（错误丢弃）
    return b, nil, 0
}
```
- 返回布局（asm 0xd5386a 区）：RAX/RBX/RCX=b{array,len,cap}、RDI=0/RSI=0（err nil）、R8=0（码）。
- SoModelNotStreamResponse 消费偏移：InputTokenNum@+0x30、OutputTokenNum@+0x38、RealPrefixCacheLength@+0x58、Output@+?、Choices@+?（asm 区坐标；实体全字段表属实体 DWARF 任务）。
- Output→choices 元素 144B（duffzero/duffcopy 0x474379/0x4746c2 实测一致）：Role="assistant"（9B @0x10f6ffe）+ Content any(out)（0xd52eba convTstring）+ 其余字段零值。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 超时键 | "so_model_not_stream_timeout" 27B（mapaccess2 @0xd520c0）；默认 600 |
| RetryNotify | 0xd5258a CALL 0xd2c960；operation=func1（FUNC-0xd538c0）；StopBackOff itab @zerobase |
| 429/取消/错误码 | 0xd525c6 StatusText(0x1ad)；"context canceled" 16B；码 0x279f/0x279d/0x279e |
| Unmarshal 对象 | 0xd52acf newobject(so_model_entity.SoModelNotStreamResponse 类型) |
| 元素构造 | Role "assistant" 9B @0x10f6ffe；144B duffzero@0xd52e8a/duffcopy@0xd52faa 实测 |
| agent 表 | memequal ×5 @0xd53162/0xd531c0/0xd53216/0xd5326c/0xd532c2 |
| Usage 五值 | 0xd5372f 区 ADD（In+Out）/SUB（In−Cached） |
| token 四键 | prompt_tokens(13B)/completion_tokens(17B)/total_tokens(12B)/prompt_cache_hit_tokens(23B) 全直读 |

## 并发面（Go 专项）
无 goroutine 启动（backoff.RetryNotify 以 operation funcval 同步调用——0xd525af CALL RCX 在主 goroutine；StopBackOff 单次）；res []byte 由 func1 写回后本函数读——同 goroutine 先写后读，无竞争。channel/锁无。open-coded defer 在 func1 内（见该报告）。静态无竞争嫌疑；P10 候选：无超时重试语义（Retry 命名 vs StopBackOff 单次）已在 func1 未决记录。

## 未决问题
1. OpenaiNotStreamResponse/SoModelNotStreamResponse/OpenaiNotStreamResponseChoices 完整字段 DWARF 表（144B/160B 结构全字段名+偏移）属实体结构恢复任务，本报告只钉消费偏移。
2. ParamMessageOuterString 三次调用/双调用形态（0xd534ea/0xd5350c/0xd53546）与 ResponseDatasetsInfoString 双调用（0xd53580/0xd535a2）——源码形态如实记录，intid 侧为纯读取器（其自身报告可证）。
3. Usage 五值与 OpenAI 标准字段名的映射（CachedTokens→prompt_tokens_details.cached_tokens?）属 R04 类型映射任务。

## 证据分级
E1 symtab（backoff.RetryNotify/wbMove/utf8.ValidString/json.Valid/intid.*）；E2 asm/伪代码逐坐标（1211 指令）；E3 DB 出边 108 条 DETERMINED 逐坐标；E5 ELF 直读（12+ 键与 tag 字符串）+ duff 实测（320B/512B/80B/144B/160B）+ DWARF（签名/ModelConfigData）互证。
