# FUNC-0xd340c0 — `(*repo).GetResult`（OpenAI 流式对话仓储主入口，SSE 集成核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (*repo) GetResult(r *repo, c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int)`（DWARF DIE @0x82720a；局部 once:123/scene:124/api:128/saasApikey:134/useAscendSafetyReplyModel:135/cfg,err:136/saasKey:138/&modelParamStruct:145/client:151/k,v:159/isFirst:171/sTime:172/apikeyShort:174/modelWordMaxIntervalCost:175/timeout:178/timeoutTmp,ok:181/ctx,cancel:187） |
| 源位 | repo_result.go:122（DWARF decl_line） |
| 指令数 | 1450（entry 0xd340c0，排他端 0xd361ca=末条 JMP(5B) 推导，body 8362B；asm 头部标签 0xd361c9 含端口径偏小 1（P06-CAL）；pclntab 槽位 8480B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；经导出接口 `openai_model_repo.Repo` 分发：ELF .rodata itab @0x1b06ae8 直读（inter=*openai_model_repo.Repo @0x1021ac0，type=*repo @0x1076700，GetResult=fun[3]@+0x30）；调用方 callsite 属接口消费方批次（MOD-033 chat_service），未在本组钉扎 |
| 出边 | CALL_DIRECT（节选，全部坐标钉扎）：getDomain 0xd33f40 @0xd341f9；config.GetCnf 0xd17160 @0xd34273/0xd35213；json.Unmarshal 0x51b400 @0xd343af/0xd359d6；json.Marshal 0x521c60 @0xd343f8；log.NewLogger 0xd1b960 @0xd34440/0xd34f8e；zap Info 0xad4940 @0xd344c8/0xd35014；concatstring2 0x459480 @0xd34559/0xd34f05；intid.ApiKeyString 0xd1ab20 @0xd34540；intid.RealOrgIdInt 0xd1aee0 @0xd345c3；strconv.FormatInt 0x48d160 @0xd345cd；intid.RequestIdString 0xd17720 @0xd34637；sse.NewClient 0xd2cfa0 @0xd34797；c.Set（itab+0x170 fun[43]，间接）@0xd3424b/0xd354a0/0xd354e3；c.Header（itab+0xb0 fun[19]，间接）@0xd34814；intid.ApiKeyShortString 0xd1ad60 @0xd34881/0xd350a0；log.Error 0xd1bea0 @0xd34967/0xd35759/0xd35cb8/0xd35e28/0xd35fd6；errors.callers 0xa58220 @0xd3496c 等 6；mapassign_faststr 0x417e60 @0xd34e67/0xd34f40；strings.Index 0x515200 @0xd35607/0xd35887；fmt.Sprintf 0x5001c0 @0xd35666；stringtoslicebyte 0x4599c0 @0xd359c2/0xd35b20/0xd35ff3；time.Now 0x4d8300 @0xd35054/0xd35071/0xd35420；time.Time.Sub 0x4d7c40 @0xd35440；convT64 0x40fca0 @0xd35466/0xd354ab；intid.PromptTokensInt 0xd1a520 @0xd35115；prom QpsCountLog 0xcf9940 @0xd351e7；mapaccess2_faststr 0x417a80 @0xd35280；context.WithTimeout 0x53ea60 @0xd352ab；slicebytetostring 0x459800 @0xd353e0；sse.SubscribeWithContext 0xd2d140 @0xd3540b；chansend1 0x40a4e0 @0xd355af；cancel funcval 间接 `CALL [RDX]` @0xd3581d/0xd35bdb/0xd35ec6/0xd360ae/0xd360f9；slice/gc panic 守卫 0x474120/0x4741a0 @0xd36120-0xd3613a；morestack_noctxt @0xd36193 |

## 语义（伪源码重建；asm+伪代码+DWARF 局部名+ELF 字符串/itab/funcval 直读多方一致，E5）
```go
func (r *repo) GetResult(c core.Context, modelType string, modelParam json.RawMessage,
                         replySig chan struct{}, replyChan chan *sse.Event) (error, int) {
    once := &sync.Once{}                                                    // newobject(sync.Once) @0xd34160
    scene := "openai_model"                                                 // 12B@0x10fa73d @0xd34180
    if modelType == "360gpt-turbo-32k-responsibility" {                     // len==0x1f && memequal @0xd34175-0xd341a7
        scene = "so_model"                                                  // 8B@0x10f5b77 @0xd341b6
    }                                                                       // scene 经 RDI/RSI 传 getDomain（编译体死值，见 getDomain 报告未决 1）
    api := r.getDomain(c, scene, modelType)                                 // :128 @0xd341f9
    if api == "" {                                                          // TEST RBX @0xd34200 → 0xd34871
        apikeyShort := intid.ApiKeyShortString(c)                           // 0xd34881
        log.Error(c, "request openai api route not found :", modelType, apikeyShort) // 串头 0x1af5540（"request openai api route not found :" 36B）
        return errors.New("未找到业务模型路由配置"), 10100                   // msg 33B@0x1116397；errors.fundamental itab 0x1af6520；码 0x2794 @0xd349d7
    }
    c.Set("dst_url", api)                                                   // 键 7B@0x10f4231，convTstring @0xd34219，Set fun[43] @0xd3424b
    cfg, _ := config.GetCnf()                                               // 0xd34273+duffcopy 512B ConfigExtCnfFile 值
    var saasApikey string; var useAscendSafetyReplyModel bool
    if ok { saasApikey = cfg.SaasApikey; useAscendSafetyReplyModel = cfg.UseAscendSafetyReplyModel } // cfg+0x1a0/+0x1b1（DWARF 字段名）
    paramBytes := modelParam
    if useAscendSafetyReplyModel && modelType == "360gpt-turbo-32k-responsibility" { // 0xd3430e-0xd34355
        p := &openai_model_entity.OpenaiModelParams{}                       // newobject 0x10b8300 @0xd34380
        json.Unmarshal(modelParam, p)                                       // 0xd343af
        p.Model = "responsibility"                                          // 14B@0x10fc691 @0xd343d8-0xd343df
        paramBytes, _ = json.Marshal(p)                                     // 0xd343f8
    }
    log.NewLogger(c).Info("get openai model params:", string(paramBytes))   // 串头 0x1af5550（24B）@0xd3445f-0xd344c8
    hdrAuth := "Bearer " + intid.ApiKeyString(c)                            // 0xd34540-0xd34559
    hdrOrg := strconv.FormatInt(intid.RealOrgIdInt(c), 10)                  // 0xd345c3-0xd345cd
    hdrReqID := intid.RequestIdString(c)                                    // 0xd34637
    body := bytes.NewBuffer(paramBytes)                                     // newobject(bytes.Buffer 0x100a7e0)+三字段装配 @0xd34692-0xd346d9
    client := sse.NewClient(api,                                            // :151 @0xd34797；opts 6 项 @0xd346dd-0xd34794：
        ClientRequestMethodPost(),                                          //   opts[0]=静态 funcval 0x19c1268→func2
        ClientRequestHeader("Content-Type", "application/json"),            //   opts[1]=func3 ctx@[0x568]
        ClientRequestHeader("Authorization", hdrAuth),                      //   opts[2]=func4 ctx@[0x540]
        ClientRequestHeader("360GPT-Organization", hdrOrg),                 //   opts[3]=func5 ctx@[0x518]
        ClientRequestHeader("u-request-id", hdrReqID),                      //   opts[4]=func6 ctx@[0x4f0]
        ClientRequestBody(body))                                            //   opts[5]=func7 ctx@[0x498]
    client.Connection = &http.Client{Transport: modelTransport}             // newobject 0x103e120 @0xd347ab；Transport{itab 0x1af7200, 全局 [0x2262b38]} @0xd347b0-0xd347d2 → client+0x58
    if h := c.Header(); h != nil {                                          // fun[19] @0xd34814；两遍 map 迭代深拷贝 0xd34840-0xd34cbd
        h2 := cloneHeader(h)
        for k, v := range h2 {
            if strings.HasPrefix(k, "Zhinaoextra-") && len(v) != 0 {        // 前缀 12B@0x10fa755 @0xd34d82-0xd34e15（两段 memequal+切片守卫）
                client.Headers[k[len("Zhinaoextra-"):]] = v[0]              // client+0x40 mapassign @0xd34e67
            }
        }
    }
    if modelType == "360gpt-turbo-32k-responsibility" && saasApikey != "" { // 0xd34ebd-0xd34ee9
        client.Headers["Authorization"] = "Bearer " + saasApikey            // 覆盖 @0xd34f05-0xd34f40
    }
    log.NewLogger(c).Info("request openai stream api ", api)                // 串头 0x1af5560（26B）@0xd34f9b-0xd35014
    client.ReconnectStrategy = backoff.StopBackOff{}                        // itab 0x1afc4e0 + data 0x2298dc0（noptrbss）@0xd35019-0xd35041
    isFirst := true                                                         // [RSP+0x206]=1 @0xd3504c
    sTime := time.Now()                                                     // :172 @0xd35054（入 func1 闭包）
    t2 := time.Now()                                                        // 供订阅耗时 @0xd35071
    apikeyShort := intid.ApiKeyShortString(c)                               // :174 @0xd350a0
    var modelWordMaxIntervalCost int64                                      // :175 [RSP+0x260]=0 @0xd350b5
    c.Set("real_model", modelType)                                          // 键 10B@0x10f8222 @0xd350d6-0xd35103
    promptTokens := intid.PromptTokensInt(c)                                // 0xd1a520 @0xd35115
    prometheus.QpsCountLog("Token Usage", modelType, apikeyShort, 1, float64(promptTokens)) // prom Wrapper @0x22623b0；名 "Token Usage"@0x10f9351 内嵌静态模板 0x1b01ec0..0x1b01ef0；CALL 0xcf9940 @0xd351e7
    timeout := 600                                                          // :178；缺省 0x258 @0xd3525e/0xd35291
    if v, ok := cfg.ConstCfg["openai_model_stream_timeout"]; ok && v > 0 {  // :181；map 0xf8c440=map[string]int 键 27B@0x110d680 @0xd3526d-0xd35291
        timeout = v
    }
    ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second) // :187 @0xd352ab（IMUL 0x3b9aca00 @0xd35296）
    handler := func(msg *sse.Event) { /* GetResult.func1，见 FUNC-0xd361e0 */ } // :189；闭包 ctx 13 字 @[0x690..0x6f0] @0xd352d8-0xd353bf
    err := sse.SubscribeWithContext(client, ctx, string(paramBytes), handler) // 0xd353e0+0xd3540b
    c.Set("model_cost", time.Now().Sub(t2).Milliseconds())                  // 键 10B@0x10f820e @0xd35420-0xd354a0
    c.Set("model_interval_cost", modelWordMaxIntervalCost)                  // 键 19B@0x1102765 @0xd354ab-0xd354e3
    replyChan <- &sse.Event{Event: []byte("end"), Data: []byte("ok")}       // 3 个 newobject 内联字节装配（0x65 0x6e 0x64 / 0x6b6f）@0xd354e6-0xd355af，chansend1 @0xd355af
    if err == nil { cancel(); return nil, 0 }                               // 0xd360d1-0xd3611b
    msg := err.Error()                                                      // error itab fun[0] 间接 @0xd355d5
    if strings.Index(msg, http.StatusText(429)) >= 0 {                      // 0x1ad @0xd355e7-0xd3560f
        log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error())    // fmt 11B@0x10f9367 @0xd3564a-0xd3568f
        return errors.New(err.Error()), 10101                               // 0x2795 @0xd357fe，cancel @0xd3581d
    }
    if strings.Index(msg, http.StatusText(400)) >= 0 {                      // 0x190 @0xd35867-0xd3588f
        body := strings.TrimPrefix(msg, fmt.Sprintf("could not connect to stream: %s ", http.StatusText(400))) // fmt 32B@0x1114885 @0xd358ea-0xd35947（memequal+切片）
        var er openai_model_entity.OpenaiNotStreamErrorResponse             // newobject 0xfc75a0 @0xd3598d
        if err2 := json.Unmarshal([]byte(body), &er); err2 != nil {         // 0xd359c2-0xd359db
            log.Error(c, "unmarshal openai stream response err", err2.Error(), body) // 串头 0x1af5570（36B）@0xd35ee9-0xd35fb7
            return errors.New(body), 10102                                  // 0x2796 @0xd3608f，cancel @0xd360ae
        }
        if er.Error.Code == "content_filter" {                              // 14B 比较（0x5f746e65746e6f63/0x746c696f/0x7265）@0xd359f1-0xd35a2d
            c.Set("third_risk", true)                                       // 键 10B@0x10f8218；true 静态值 .noptrdata@0x2212ac8=0x01；类型 0xf3a500 @0xd35a56-0xd35a64
            log.Error(c, fmt.Sprintf("hit azure content management policy", ...)) // fmt 35B@0x1118f00 @0xd35a67-0xd35a7a
            return errors.New(body), 10104                                  // 0x2798 @0xd35bbc，cancel @0xd35bdb
        }
        if er.Error.Message != "" {                                          // [RDX+0x18]!=0 @0xd35bfe
            log.Error(c, "unmarshal openai stream response is error message ", body) // 串头 0x1af5580（50B）@0xd35d9f-0xd35e8c
            return errors.New(body), 10105                                  // 0x2799 @0xd35ea7，cancel @0xd35ec6
        }
    }
    log.Error(c, "request openai err:", err.Error())                        // 串头 0x1af5590（19B）@0xd35c09-0xd35d5d
    return errors.New(err.Error()), 10100                                   // 0x2794 @0xd35d5d，cancel @0xd35d7c
}
```
- 错误对象统一 `github.com/pkg/errors.fundamental{msg, stack=errors.callers()}`，itab 0x1af6520；返回码常量立即数 0x2794/0x2795/0x2796/0x2798/0x2799=10100/10101/10102/10104/10105（asm `MOV qword [RSP+0x208],imm` 五处钉扎）。
- cancel 在全部 6 个返回点显式调用（`MOV RDX,[RSP+0xc48]; MOV RAX,[RDX]; CALL RAX`），无 deferreturn；isFirst 闭包指针 [RSP+0x206]。
- OpenaiNotStreamErrorResponse 布局：Error.Code string@0、Error.Message string@0x10（asm 清零 [RAX]/[RAX+0x10] 与 len 判定 +0x8/+0x18 互证），与 B1 chat_handler 的 E1 schema 一致。
- "could not connect to stream: %s " 前缀剥离逻辑：memequal(32B) 命中→msg[32:]，未命中→原 msg（0xd35947-0xd35985）。

## 协议语义（OpenAI 流式请求全链路角色）
本模块被调方主入口（经 Repo 接口 fun[3] 分发）：(1) 路由解析 getDomain 取模型域（空→10100）；(2) 装配 r3labs sse 客户端——Method=POST、四个标准头（Content-Type/Authorization/360GPT-Organization/u-request-id）、Body=modelParam、连接复用全局 modelTransport（TLS 不校验 + /etc/hosts 优先拨号），并把请求头中 `Zhinaoextra-*` 透传为 sse 头（剥前缀取首值）；responsibility 模型在 Saas 模式下覆盖 Authorization 为 SaasApikey、并把请求体 model 字段改写为 "responsibility"；(3) 关闭 sse 自动重连（StopBackOff），context 超时取配置键 openai_model_stream_timeout（缺省 600s）；(4) 订阅流：每事件经 GetResult.func1 解析转发到 replyChan，终态写 "end"/"ok" 事件；(5) 指标与观测：Token Usage QpsCountLog、model_cost/model_interval_cost/real_model/dst_url 写 Context、首字/逐片延迟由 func1 经 LatencyLog 上报；(6) 错误分类：429→10101（gpu busy）、400+可解析→content_filter 10104 / Message 10105 / 其余 10102、其他→10100。

## 闭包谱系
| 子闭包 | decl 源位 | 归属 | 对接 |
|---|---|---|---|
| GetResult.func1 | repo_result.go:189 | 本函数消息处理器 | SubscribeWithContext 第 4 参（funcval @[RSP+0x690] 13 字 ctx） |
| func1.1/1.2/1.3 | :191/:213/:249 | func1 内 3 个 once.Do 分支 | replySig 发送（见各自报告） |
| ClientRequestMethodPost.func2 | sse client.go:31（分叉） | opts[0] | 静态 funcval 0x19c1268 |
| ClientRequestHeader.func3..6 | sse client.go:37（分叉） | opts[1..4] | 栈上 ctx @0x568/0x540/0x518/0x4f0 |
| ClientRequestBody.func7 | sse client.go:43（分叉） | opts[5] | ctx @0x498 捕获 *bytes.Buffer |

opts 装配：`[RSP+0x5c0]` 6 字 funcval 数组 @0xd346dd-0xd34794，`sse.NewClient` 以 opts 循环 `CALL RSI` 逐项应用（MOD-038 FUNC-0xd2cfa0 报告）。

## 并发面（Go 专项）
- goroutine：本函数不派生 goroutine；读循环 goroutine 由 SubscribeWithContext→startReadLoop 内部派生（唯一 newproc 点，MOD-038 FUNC-0xd2d980 报告）。
- channel：replySig（chan struct{}，func1.1/1.2/1.3 经 once 发送一次；接收方为上游接口消费者协程，出组）；replyChan（chan *Event，func1 发 "message"、本函数发终态 "end"/"ok"）。
- 闭包共享变量（once/isFirst/sTime/modelWordMaxIntervalCost）由 func1 写、本函数在 SubscribeWithContext 返回后读——handler 在 SubscribeWithContext.func1 的 select 循环内**同步调用**（CALL RCX @0xd2d752，MOD-038 FUNC-0xd2d240 报告），与 GetResult 同一 goroutine 串行，读循环 goroutine 仅经 eventChan/errorChan 通信（channel happens-before）→ 编译行为下无未同步跨 goroutine 访问，**不登记 P10 候选**（依据 E3：调用方同一 goroutine + channel 同步）。
- 无 defer/panic 主动使用；slice 守卫 panic（panicSliceB/Alen/3Acap @0xd3611c-0xd3613a）为深拷贝循环边界保护。

## 未决项
1. getDomain 的 scene 死值与 routes[modelType] 键分叉（详见 FUNC-0xd33f40 未决 1）——影响路由命中正确性，建议 issue 登记。
2. 接口调用方（Repo.fun[3] 分发）具体 callsite 未钉扎（属 MOD-033 chat_service 批次）；replySig/replyChan 的消费协程模型同样在调用方侧。
3. QpsCountLog/LatencyLog 参数结构按 asm 寄存器/栈装配记录（模板 0x1b01ec0 直读）；go-lego prom 包的完整签名归 go-lego 模块分析，本报告不重复声明。
4. OpenaiModelParams（0x10b8300）仅恢复 Model 字段偏移 0（asm [RBX]/[RBX+8] 装配 "responsibility"）；其余字段（if any）未逐一恢复，不影响本函数语义。
