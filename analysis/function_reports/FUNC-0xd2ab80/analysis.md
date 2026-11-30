# FUNC-0xd2ab80 — `app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1`（GPU 用量后台刷新 goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | GetGpuUsage（FUNC-0xd2a540）的 func1 闭包：`func(wg *sync.WaitGroup, modelType string, r *repo, c gin-core.Context)` 经捕获变量传入（闭包类型 0x104e9a0 56B：F/@0、X0 *WaitGroup/@8、X1 string/@0x10、X2 *repo/@0x20、X3 Context/@0x28，ELF 类型名直读）；Golang stacktrace: func ...(*repo).GetGpuUsage.func1(struct? {8, 8}, struct? {8, 8}) ??? |
| 源位 | /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:96（DWARF decl 与 pclntab pcfile 双口径一致，行号均 96，无分歧） |
| 指令数 | 493（entry 0xd2ab80，排他端 0xd2b67d=组表 end_excl，body 2813B=0xAFD；asm 末条 JMP@0xd2b678 长 5B 实算收口于 0xd2b67d；asm 头部标签 body_end(excl)=0xd2b67c 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=2816（=0xB00，pclntab 槽位口径 entry..next entry 0xd2b680（func1.2），含对齐填充 3B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：唯一启动路径为 GetGpuUsage 的 runtime.newproc 派生（goroutine 边，直呼图不含）；candidate 图亦 0 条（如实声明） |
| 出边 | 直呼 43 条（全部 symtab 解析，按执行序）：runtime.newobject 0x412380 ×6（@0xd2ac4d GpuUsageResponse、0xd2ad20 [2]any、0xd2afa9 [1]string、0xd2b080 filter 闭包、0xd2b0a0 PrometheusBuilder、0xd2b289 [2]any、0xd2b390 [2]any）/ duffzero 0x47433d @0xd2ac73（320B，GetModelConfig 返回暂存）/ **adm_manage_api GetModelConfig 接口方法 CALL RDX @0xd2acb3**（itab 方法，r.admManageApi 字段）/ duffcopy 0x474628 ×2（@0xd2acca、0xd2aced，320B 暂存转置）/ err.Error CALL RCX @0xd2ad06 / runtime.convTstring 0x40fd20 @0xd2ad52 / log.Error 0xd1bea0 @0xd2ada2 / funcval CALL R8 @0xd2adba（func1.2=wg.Done）/ func1.1 0xd2b6e0 @0xd2adc5（recover 守卫，直呼）/ getDomain 0xd2a400 @0xd2ae03 / runtime.concatstring4 0x4595e0 @0xd2ae63 / log.NewLogger 0xd1b960 @0xd2ae88 / runtime.convTstring @0xd2aed5 / zap.Info 0xad4940 @0xd2af09 / getTimeout 0xd2a420 @0xd2af1a / context.WithTimeout 0x53ea60 @0xd2af30 / httplib.NewBeegoRequestWithCtx 0xd08240 @0xd2af62 / net/textproto.CanonicalMIMEHeaderKey 0x741300 @0xd2af8d / runtime.mapassign_faststr 0x417e60 @0xd2afe7 / gcWriteBarrier ×6（0xd2ad73、0xd2b00f、0xd2b055、0xd2b0c4、0xd2b100、0xd2b1f6、0xd2b2e2、0xd2b3ea）/ gcWriteBarrier1 0x473ca0 @0xd2b0c4 / runtime.growslice 0x4556e0 @0xd2b161 / runtime.typedslicecopy 0x418c60 @0xd2b1b8 / httplib.(*BeegoHTTPRequest).Bytes 0xd0a560 @0xd2b218 / err.Error CALL RCX @0xd2b240 / strings.Index 0x515200 @0xd2b24e / err.Error CALL RCX @0xd2b270 / log.Error @0xd2b311 / funcval CALL RAX ×2 @0xd2b329、0xd2b340（cancel、func1.2）/ func1.1 @0xd2b34a / encoding/json.Unmarshal 0x51b400 @0xd2b377 / runtime.slicebytetostring 0x459800 @0xd2b3c4、0xd2b4c0 / runtime.convTstring @0xd2b3c9、0xd2b4c5、0xd2b52e、0xd2b5d4 / log.Error @0xd2b419 / funcval CALL R8 ×2 @0xd2b431、0xd2b447 / func1.1 @0xd2b452 / log.NewLogger @0xd2b471 / zap.Info @0xd2b4f9 / runtime.convT64 0x40fca0 @0xd2b550、0xd2b5f9 / sync.(*Map).Swap 0x47dde0 @0xd2b575、0xd2b620 / funcval CALL RCX ×2 @0xd2b638（cancel）、0xd2b64d（func1.2）/ func1.1 @0xd2b657 / runtime.deferreturn? morestack 0x471d40 @0xd2b673。间接 9 条：CALL RDX @0xd2acb3（GetModelConfig）、CALL RCX @0xd2ad06/0xd2b240/0xd2b270（err.Error×3）、CALL R8/RAX/RCX ×6（defer 槽 funcval：func1.2 wg.Done 与 cancel） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:96（GetGpuUsage.func1，闭包体；open-coded defer：deferBits 字节 @ [RSP+0x16f]）
func1(wg, modelType, r, c) {
    // 闭包解包：wg=[闭包+8]、modelType=[+0x10/+0x18]、r=[+0x20]、c=[+0x28/+0x30]
    defer func1.1()          // recover 守卫（注册最先，执行最后；slot0）
    defer wg.Done()          // func1.2 包装（slot1）
    responseTmp := new(GpuUsageResponse)                          // 0xd2ac46 LEA 0xff37e0（24B ELF 直读）+ 0xd2ac4d newobject；0xd2ac5a Model 置 nil
    modelConfig, err, _ := r.admManageApi.GetModelConfig(c, modelType)
        // 0xd2ac73 duffzero 320B（ModelConfigData 返回暂存实测）→ 0xd2acb3 CALL RDX（接口方法）→ 0xd2acca/0xd2aced duffcopy 320B×2
    if err != nil {                                               // err.Error() CALL RCX @0xd2ad06
        log.Error(c, "get model config err:", err.Error())        // 0xd2ad20 [2]any；elem0 gostr@0x1af4860（21B ELF 直读）；0xd2ada2 log.Error
        return                                                    // 出口1：0xd2adba CALL R8（func1.2）+ 0xd2adc5 CALL func1.1
    }
    domain := getDomain(c)                                        // 0xd2ae03 CALL（恒空串，见 FUNC-0xd2a400 报告）
    name := modelType
    if modelConfig.InnerModel != "" { name = modelConfig.InnerModel }  // 0xd2ae08 起：非零内层模型名替换（0xd2adf0-0xd2ae50 区）
    api := domain + "/getUsage" + "?model=" + name
        // 0xd2ae63 concatstring4(nil, domain, "/getUsage"（9B @0x10f707c ELF 直读）, "?model="（7B @0x10f4270 ELF 直读）, name)——domain 恒空 → api 实为相对路径 "/getUsage?model=<name>"（无 scheme/host，如实记录）
    log.NewLogger(c).Info("get model gpu usage api:", api)        // 0xd2ae88 + 0xd2af09（elem0 gostr@0x1af4870 24B）
    timeout := getTimeout("get_gpu_usage")                        // 0xd2af0e LEA 0x10fb46c（13B ELF 直读）+ EBX=0xd + 0xd2af1a CALL
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd2af30（itab 0x1b007b0/zerobase）
    defer cancel()                                                // 注册最后（slot2），执行最先；deferBits@0xd2adaf/0xd2b625 序列直证
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")        // 0xd2af62（"GET" 3B）
    req.Req.Header["Content-Type"] = []string{"application/json"} // 0xd2af8d Canonical + 0xd2afa9/0xd2afe7（仅此一头）
    req.Setting.Retries = 1                                       // pseudocode 直证（asm [RAX+0x78]=1）
    req.Setting.Transport = net/http.DefaultTransport
    req.Setting.FilterChains = append(req.Setting.FilterChains, (&httplib_filter.PrometheusBuilder{
        Api: api,                                                 // 动态 api 串（与 datasets 批次硬编码不同）
        Module: "get_gpu_usage",                                  // 固定 13B
    }).FilterChain)                                               // 0xd2b080-0xd2b1f6：filter 闭包+builder+growslice 0xd2b161+typedslicecopy 0xd2b1b8
    res, err := req.Bytes()                                       // 0xd2b218
    if err != nil {
        if strings.Index(err.Error(), "context canceled") < 0 {   // 0xd2b240 CALL RCX + 0xd2b24e Index（"context canceled" 16B @0x10fde88 ELF 直读）；超时取消静默
            log.Error(c, "get gpu usage api err:", err.Error())   // 0xd2b289 [2]any + 0xd2b311 log.Error（elem0 gostr@0x1af4880 22B）
        }
        return                                                    // 出口2：0xd2b329/0xd2b340 CALL RAX（cancel、func1.2）+ 0xd2b34a func1.1
    }
    if err := json.Unmarshal(res, responseTmp); err != nil {      // 0xd2b377（iface{*GpuUsageResponse 指针类型, responseTmp}）
        log.Error(c, "unmarshal gpu usage response err res:", string(res))  // 0xd2b390 [2]any + 0xd2b419（elem0 gostr@0x1af4890 37B）
        return                                                    // 出口3：0xd2b431/0xd2b447 CALL R8 + 0xd2b452 func1.1
    }
    log.NewLogger(c).Info("get gpu usage:", string(res))          // 0xd2b471 + 0xd2b4f9（elem0 gostr@0x1af48a0 14B）
    if responseTmp.Usage > 1.0 { responseTmp.Usage = 1.0 }        // 0xd2b506 MOVSD XMM0,[RCX+0x10]（Usage@+16）；0xd2b50b 常量 1.0@0x1af0e78（ELF 直读）；0xd2b513 UCOMISD；0xd2b517 JBE；0xd2b519 写回 [RCX+0x10]=1.0
    config.ModelGpuUsageFallback.Swap(modelType, float64(responseTmp.Usage))
        // 0xd2b52e convTstring(modelType)？——实为 convTstring/convT64 装配：0xd2b52e convTstring（key iface data）、0xd2b550 convT64（float64 值）+ 0xd2b575 Swap（@0x2265cc0，float64 类型）
    sec := time.Now().Unix()                                      // 0xd2b57a time.Now + 常量分解（wallToInternal/unixToInternal）
    config.ModelGpuUsageFallbackTimestamp.Swap(modelType, sec)    // 0xd2b5d4 convTstring + 0xd2b5f9 convT64 + 0xd2b620 Swap（@0x2265ce0，int64 类型）
    return                                                        // 出口4：0xd2b638 CALL RCX（cancel）+ 0xd2b64d CALL RCX（func1.2）+ 0xd2b657 func1.1
}
```
- defer 结构（open-coded，deferBits 字节 @ [RSP+0x16f]）：slot0=func1.1（recover 守卫，FUNC-0xd2b6e0）、slot1=func1.2（wg.Done 包装，FUNC-0xd2b680）、slot2=cancel（WithTimeout 之后注册）。四出口 LIFO 执行序：cancel→wg.Done→recover 守卫（0xd2ada7 deferBits=1→0xd2adba R8→0xd2adc5；0xd2b329/0xd2b340；0xd2b431/0xd2b447；0xd2b625 =3→0xd2b638/0xd2b64d/0xd2b657 =1→0）。GetModelConfig 错误出口先于 cancel 注册，故只跑 wg.Done+守卫。
- 与 GetGpuUsage 的协议：成功路径 Swap 写回用量（钳制 ≤1.0）与时间戳（Unix 秒），GetGpuUsage 的 wg.Wait/重读随之拿到新值；错误路径只 wg.Done 放行（等待方读到旧缓存/-1.0）。
- ModelConfigData 返回暂存实测 320B（duffzero 0x47433d+duffcopy 0x474628 尺寸按 B18 duff 口径换算一致），InnerModel 字段为 string（pseudocode 命名）；字段表属 adm_manage_api_repo 分析范围，本报告只登记用途。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| responseTmp 分配 | 0xd2ac46 LEA 0xff37e0（GpuUsageResponse 24B）→ 0xd2ac4d newobject |
| GetModelConfig 接口调用 | 0xd2acb3 CALL RDX（r.admManageApi itab 方法）；duffzero/dupcopy 320B @0xd2ac73/0xd2acca/0xd2aced |
| 出口1（模型配置错） | 0xd2ad06 err.Error；0xd2ada2 log.Error；0xd2adba CALL R8（wg.Done）；0xd2adc5 func1.1 |
| getDomain+URL 拼接 | 0xd2ae03 getDomain；0xd2ae63 concatstring4（"/getUsage"@0x10f707c 9B + "?model="@0x10f4270 7B，ELF 直读） |
| GET 请求 | 0xd2af62 NewBeegoRequestWithCtx（"GET"）；单头 Content-Type @0xd2afe7 |
| 取消静默 | 0xd2b24e strings.Index（"context canceled" 16B @0x10fde88） |
| Usage 钳制 | 0xd2b4d8-0xd2b52e 区（>1.0→1.0） |
| Swap 写回 | 0xd2b575（Fallback，float64）/ 0xd2b620（Timestamp，int64）；convT64 @0xd2b550/0xd2b5f9 |
| 出口4（成功） | 0xd2b638 cancel；0xd2b64d wg.Done；0xd2b657 func1.1 |
| deferBits 字节 | [RSP+0x16f]：0xd2ada7=1、0xd2adbd=0、0xd2b625=3、0xd2b63a=1、0xd2b64f=0 |

## 并发面（Go 专项）
- 本函数即 goroutine 体（由 GetGpuUsage newproc 派生）；与 GetGpuUsage 经 sync.Map Swap/Load 与 wg.Done/Wait 同步。
- **defer 三件套**：recover 守卫（func1.1：zap.S().Error("panic recover. err:", r, string(debug.Stack()))）、wg.Done（func1.2）、cancel——open-coded defer，deferBits 直证。
- panic 面：recover 吞掉本 goroutine 内 panic 并打日志（防 goroutine panic 崩进程）；无主动 gopanic。
- map 写：req 头 mapassign 局部对象；全局 sync.Map Swap×2 为本 goroutine 的缓存写侧（与 GetGpuUsage Load 并发安全由 sync.Map 保证）。
- 无 channel；无锁直呼。

## 未决问题
1.（非阻塞）domain=getDomain(c) 恒空串 → api 为相对路径 "/getUsage?model=<name>"（无 scheme/host）；beego 对相对 URL 的行为属 httplib 模块范围，本报告如实记录拼接结果。
2.（非阻塞）GetModelConfig 返回的 int 业务码被 `_` 忽略（duffcopy 暂存后未检验，汇编直证三出口仅 err 参与分支）。

## 证据分级
E1 nm symtab（全部直呼目标+Swap/Index/convT64/concatstring4）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（0 DETERMINED 如实声明；funcval 间接边 4 处坐标登记）；E5 ELF 数据直读（5 个 gostr 头 0x1af4860-0x1af48a0、"/getUsage"/"?model="/\"context canceled\"、GpuUsageResponse 0xff37e0 24B、闭包类型 0x104e9a0 56B 名）。
