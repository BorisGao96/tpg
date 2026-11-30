# FUNC-0xd4f680 — `so_model_repo.(*repo).GetResult`（SSE 流式模型调用主流程）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResult(c gin-core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int)`（DWARF 原型+from_rtti_method 同形；方法表 *so_model_repo.repo @0xfdf7e0） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:90（DWARF decl_line 90 与 pcfile 一致） |
| 指令数 | 866（entry 0xd4f680，排他端 0xd50b8a，body 5386B=0x150A；asm 头部标签 0xd50b89 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=5408（=0x1520，pclntab 槽位口径 entry..next entry 0xd50ba0，含对齐填充 22B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：Repo 接口方法（go:itab.*so_model_repo.repo,so_model_repo.Repo @0x1b00a50，E1），调用方经 itab 动态分发（服务层流式链路），DB 不含接口边——如实声明 |
| 出边 | 直呼 84 条（语义主链，runtime 辅助 gcWriteBarrier/newobject/duff 从略）：0xd4f740 log.NewLogger / 0xd4f7c8 zap.Info / 0xd4f7f9 getDomain(FUNC-0xd4f380) / 0xd4f845 log.Error + 0xd4f84a errors.callers / 0xd4f925 concatstring3、0xd4f96e concatstring4 / 0xd4f9b5、0xd4fa0a c.Set(0x170 槽)/admManageApi.GetModelConfig / 0xd4fab7-0xd4fba0 strings.Replace/Index ×5 / 0xd4fbc5 NewLogger、0xd4fc46 zap.Info / 0xd4fc92、0xd4fcd6 c.Set ×2 / 0xd4fce8 intid.ModelString / 0xd4fdae prom.QpsCountLog / 0xd4fe24 RequestIdString / 0xd4ff60 sse.NewClient / 0xd4ffa3/0xd4ffc0 time.Now ×2 / 0xd4fff5 CreatedInt / 0xd50012 RequestIdString / 0xd50037 ApiKeyShortString / 0xd50068 PromptTokensInt / 0xd5013a QpsCountLog / 0xd5015a GetCnf / 0xd501da mapaccess2_faststr("so_model_stream_timeout") / 0xd50206 context.WithTimeout / 0xd5038a slicebytetostring / 0xd503b5 sse.SubscribeWithContext / 0xd503ca time.Now + 0xd503e7 Time.Sub / 0xd5040d/0xd50450 convT64 / 0xd504a9 util.ContextIsNil / 0xd50554 QpsCountLog / 0xd50625 chansend1(replyChan←"end"/"ok" Event) / 0xd50660 http.StatusText(429) / 0xd50680 strings.Index / 0xd506e0 fmt.Sprintf("%s gpu busy") / 0xd507d6 log.Error + 0xd50801 errors.callers / 0xd508e0 strings.Index("context canceled") / 0xd50920 newobject + 0xd509a2 log.Error + 0xd509cd errors.callers；间接 15 条：0xd4f9b5 CALL RDX（c.Set "dst_url"）、0xd4fa0a CALL RDX（admManageApi itab GetModelConfig）、0xd4fc92/0xd4fcd6 CALL RDX（c.Set "real_model"/"proxy_model"）、0xd50445/0xd50488 CALL R9（c.Set "model_cost"/"model_interval_cost"）、0xd50647 CALL RDX（cancel funcval）、0xd50709/0xd507ef CALL RDX（err.Error()）、0xd5089b CALL RAX（err.Error()）、0xd508d2/0xd50902 CALL RDX（err.Error()）、0xd509bb CALL RCX（err.Error()）、0xd50a66/0xd50ab1 CALL RAX（cancel/err.Error()） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读四方一致，E5）
```go
// repo_result.go:90
func (r *repo) GetResult(c core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int) {
    var err error; var errCode int
    once := new(sync.Once)                                   // 0xd4f720 newobject(sync.Once)
    log.NewLogger(c).Info("get so model params:", string(modelParam))   // 0xd4f740/0xd4f7c8（静态头 29B→"get so model params:"）
    domain, path := getDomain(c, "so_model", modelType)      // 0xd4f7f9 CALL 0xd4f380（scene="so_model" 8B）
    if domain == "" {                                        // 0xd4f806 区 len 检查
        log.Error(c, "get_model_type_domain_err_not_exist")  // 0xd4f845（静态 gostr 头 [1]any）
        return errors.New("get model type domain err,not exist"), 10140   // 0xd4f84a callers+0xd4f860 newobject(errors.fundamental)+0xd4f88c 写屏障；msg 35B；码 0x279c
    }
    api := domain + "?model=" + modelType                    // 0xd4f925 concatstring3（"?model=" 7B @0x10f4270）
    if path != "" { api = domain + path + "?model=" + modelType }       // 0xd4f96e concatstring4
    c.Set("dst_url", api)                                    // 0xd4f983/0xd4f9b5（key 7B @0x10f4231 直读）
    modelConfig, err, _ := r.admManageApi.GetModelConfig(c, api)        // 0xd4f9ca duffzero(0x47433d=320B ModelConfigData 实测 返回槽)+0xd4fa0a CALL RDX（iface itab 方法）；0xd4fa2a/0xd4fa4d duffcopy(0x474628=320B 实测)×2 两份栈副本
    if err != nil { return err, errCode(0 区) }              // 伪代码 multireturn 直返路径
    innerModelType := modelType
    if modelConfig.InnerModel != "" { innerModelType = modelConfig.InnerModel }   // DWARF ModelConfigData.InnerModel@0x10（副本 +0x678/+0x680 区）
    api = strings.Replace(api, modelType, innerModelType, -1)           // 0xd4fab7
    if strings.Index(domain, "mod_glm") >= 0 {               // 0xd4fae8（"mod_glm" 7B）
        if strings.Index(innerModelType, "-") >= 0 {         // 0xd4fb23（"-" 1B）
            api = strings.Replace(api, innerModelType, strings.Replace(innerModelType, "-", "_", -1), -1)   // 0xd4fb6d/0xd4fba0
        }
    }
    log.NewLogger(c).Info("get so model api:", api)          // 0xd4fbc5/0xd4fc46（静态头 26B→"get so model api:"）
    c.Set("real_model", modelType); c.Set("proxy_model", innerModelType)   // 0xd4fc92（10B @0x10f8222）/0xd4fcd6（11B @0x10f92ee）
    modelString := intid.ModelString(c)                      // 0xd4fce8
    prom.QpsCountLog("Model Usage", 1.0, modelType, ...)     // 0xd4fdae（tag 11B；0x3ff0000000000000=1.0 直读于栈装配）
    opts := []func(*sse.Client){                             // 0xd4fe24 起：func3={"Content-Type"→"application/json"}（FUNC-0xd51c80）、func4={"sid"→RequestIdString(c)}（FUNC-0xd51c00）、func5={Body→newobject(bytes.Buffer){modelParam}}（FUNC-0xd51ba0）、func2={Method→"POST"}（静态 funcval @0x19c0a48→0xd54800 直读）
        ClientRequestHeader.func3, ClientRequestHeader.func4, ClientRequestBody.func5, ClientRequestMethodPost.func2,
    }
    client := sse.NewClient(api, opts...)                    // 0xd4ff60 CALL 0xd2cfa0（opts[4]）
    client.ReconnectStrategy = backoff.StopBackOff{}         // 0xd4ff6c 区：itab @（backoff_StopBackOff implements BackOff）+data=&zerobase（写屏障 0xd4ff80）——重连禁用
    sTime1 := time.Now(); sTime2 := time.Now()               // 0xd4ffa3/0xd4ffc0
    created := intid.CreatedInt(c); requestId := intid.RequestIdString(c); apikeyShort := intid.ApiKeyShortString(c)   // 0xd4fff5/0xd50012/0xd50037
    prom.QpsCountLog("Token Usage", float64(intid.PromptTokensInt(c)), apikeyShort, modelType, ...)   // 0xd50068/0xd5013a
    cfg, err := config.GetCnf()                              // 0xd5015a（duffzero/duffcopy 512B 同前）
    timeoutTmp := 600
    if err == nil { if v, ok := cfg.TimeoutConfig["so_model_stream_timeout"]; ok && v >= 1 { timeoutTmp = v } }   // 0xd501da mapaccess2_faststr（键 23B "so_model_stream_timeout"）
    ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeoutTmp)*time.Second)   // 0xd50206（秒→ns 序同 getTimeout 形态）
    handler := GetResult.func1{c, modelType, &isChinese, &isFirst, &sTime, &modelWordMaxIntervalCost, requestId, apikeyShort, &modelConfig, once, replySig, replyChan, ...}   // 0xd5024a duffzero(0x474379=144B 捕获块实测)后逐槽装配
    err = client.SubscribeWithContext(ctx, handler)          // 0xd5038a slicebytetostring(modelParam)+0xd503b5 CALL 0xd2d140（阻塞至流结束）
    cost := time.Since(sTime2)                               // 0xd503ca/0xd503e7
    c.Set("model_cost", cost/ms)                             // 0xd5040d/0xd50445（10B key @0x10f820e）
    c.Set("model_interval_cost", ...)                        // 0xd50450/0xd50488（19B key @0x1102765；值=func1 维护的捕获计数槽 local_a00）
    if <连接标志 local_a23[0]> && !util.ContextIsNil(c) {    // 0xd504a9 CALL 0xd174c0
        prom.QpsCountLog("Empty Content"?—13B @0x10fb438 区 tag, 1.0, modelType, ...)   // 0xd50554
    }
    replyChan <- &sse.Event{Event: "end", Data: "ok"}        // 0xd50560/0xd50580/0xd50599 newobject([3]uint8 'e','n','d' / [2]uint8 0x6b6f "ok" / Event)+0xd50625 chansend1
    if err != nil {                                          // 0xd50632 区 TEST（SubscribeWithContext err）
        cancel()                                             // 0xd50647 CALL RDX
        return err, errCode                                  // 首选路径（errCode 仍 0 区）
    }
    msg := err.Error()                                       // 0xd50709 CALL RDX（fun[0]）
    if strings.Index(msg, http.StatusText(429)) >= 0 {       // 0xd50660 StatusText(0x1ad=429)；0xd50680 Index
        log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error())   // 0xd506e0 Sprintf（11B "%s gpu busy"）/0xd507d6 log.Error/0xd507ef err.Error() 二次
        return errors.New(err.Error()), 10143                // 0xd50801 callers+0xd50815 newobject(fundamental)；码 0x279f；0xd50842 后 cancel 已调
    }
    if strings.Index(err.Error(), "context canceled") < 0 {  // 0xd508e0 Index（16B "context canceled"）；err.Error() 第三次 0xd5089b
        log.Error(c, "request_360so_err_", err.Error())      // 0xd50920/0xd509a2（静态 gostr 头）/0xd509bb err.Error()
    }
    return errors.New(err.Error()), 10141                    // 0xd509cd callers+0xd509e1 newobject；码 0x279d
}
```
- 返回寄存器布局（三路错误返回）：RAX=err.tab/RBX=err.data/R8=码（0xd50647 区 cancel 后装载；success 路径 0xd50a9c 区 err=0,码=0）。
- opts 装配坐标：func3 槽 @0xd4ff24 区（local_808）、func4 槽 @0xd4fe1c 区（local_830）、func5 @0xd4fe86 newobject bytes.Buffer + local_8a8、func2 LEA 0x19c0a48 @0xd4ff5c。
- 三布尔标志 [RSP+a23 区]（连接/流/ctx 存在）：0xd4ff95 区置位、返回前置零——手工生命周期管理非 defer，如实记录。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| domain 空守卫 | 0xd4f806-0xd4f845（码 0x279c=10140 @0xd4f876 MOV 区） |
| GetModelConfig iface 调用 | 0xd4fa0a CALL RDX；320B duffzero @0xd4f9ca（0x47433d 逐指令实测=20 MOVUPS） |
| mod_glm 替换链 | 0xd4fae8/0xd4fb23 Index、0xd4fb6d/0xd4fba0 Replace（"mod_glm"/"-" 立即数） |
| opts 四闭包 | @0xd4fe24-0xd4ff5c（func2 静态 funcval 0x19c0a48→0xd54800 直读） |
| StopBackOff | 0xd4ff6c 区 itab 装配（gopkg.in/cenkalti/backoff.v1 符号，E1） |
| 超时键 | "so_model_stream_timeout" 23B @0x1101...（mapaccess2 @0xd501da）；默认 600（0xd501f4 区） |
| "end"/"ok" 事件 | 0xd50560-0xd50625（逐字节立即数） |
| 429 判定 | 0xd50660 StatusText(0x1ad)；"%s gpu busy" 11B |
| 错误码 | 0x279c(10140)/0x279f(10143)/0x279d(10141) 三处 MOV 立即数 |
| c.Set 键 | dst_url/real_model/proxy_model/model_cost/model_interval_cost（5 键 ELF 直读） |

## 并发面（Go 专项）
**goroutine 侧**：SSE 读循环由 SubscribeWithContext 内部创建（MOD-038 startReadLoop），本函数与 handler（func1）跨 goroutine 经 replyChan/replySig channel 交接，无共享内存写（func1 捕获的 &sTime 等指针仅读循环 goroutine 访问）。**once**：单次信号。**channel 阻塞面**：replyChan <- "end"/"ok"（0xd50625）与 func1 内事件发送共用消费方——反压挂起风险 P10 候选。**无锁使用**（sync.Once 内部原子除外）。**错误路径 err.Error() 多次调用**（最多 4 次，坐标见出边）——纯读安全。静态无竞争嫌疑；P10 候选：channel 反压 + StopBackOff 单次尝试下 SubscribeWithContext 返回错误即终止的语义。

## 未决问题
1. 服务层调用方（接口分发）与 replyChan 消费形态不在 DETERMINED 图内，待服务层批次/P08 路由映射补全。
2. admManageApi.GetModelConfig 的实参表（iface 槽方法第二参语义：api 或 modelType）由方法签名侧（FUNC-0xd227c0 报告）核对，本报告只钉调用坐标。
3. "model_interval_cost" 的值源（func1 捕获槽计数）与键名语义（间隔成本 ms）以 func1 LatencyLog 三段为准，单位换算留 P10。

## 证据分级
E1 symtab（sse.NewClient/SubscribeWithContext/backoff itab/prom.*/intid.*）；E2 asm/伪代码逐坐标（866 指令）；E3 DB 出边 84 条 DETERMINED 逐坐标 + Repo itab @0x1b00a50；E5 ELF 直读（10+ 字符串、funcval 0x19c0a48、1.0 常量 0x3ff0000000000000）+ duff 链实测（320B×3、144B、512B）+ DWARF（签名/ModelConfigData.InnerModel@0x10/Event 布局）互证。
