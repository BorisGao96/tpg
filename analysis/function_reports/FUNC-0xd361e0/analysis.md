# FUNC-0xd361e0 — `(*repo).GetResult.func1`（SSE 逐事件处理器闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func(*sse.Event)`（原型 `GetResult.func1(app/pkg/r3labs/sse.Event * msg)`；closure 标记） |
| 源位 | repo_result.go:189（DWARF decl_file/decl_line；func1.1/1.2/1.3 为其内部 once.Do 分支闭包） |
| 指令数 | 440（entry 0xd361e0，排他端 0xd36b4f=末条 JMP(5B) 推导，body 2399B；asm 头部标签 0xd36b4e 含端口径偏小 1（P06-CAL）；pclntab 槽位 2432B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；经 funcval 引用：GetResult @0xd352f8（`LEA RDX,[0xd361e0]` 装闭包 ctx +0 槽）→ SubscribeWithContext handler 形参 → SubscribeWithContext.func1 select 循环 `CALL RCX` @0xd2d752（MOD-038） |
| 出边 | CALL_DIRECT：0x47f080=sync.(*Once).doSlow ×3 @0xd362e3/0xd364ac/0xd36b2c；json.Unmarshal 0x51b400 @0xd36383；convT64 0x40fca0 ×5 @0xd363a6 等；c.Set（itab+0x170 fun[43]，间接）×4 @0xd363d5/0xd3641a/0xd36460/0xd36535；time.Now 0x4d8300 ×5 @0xd364cb 等；time.Time.Sub 0x4d7c40 ×4 @0xd364e3 等；prom LatencyLog 0xcf9c60 ×2 @0xd36603/0xd367a0；intid.RequestIdString 0xd17720 @0xd36856；concatstring3 0x459520 @0xd3688a；prom QpsCountLog 0xcf9940 @0xd36961；intid.RequestModelString 0xd17960 @0xd36973；convT 0x40fac0 @0xd36a0a；json.Marshal 0x521c60 @0xd36a19；newobject 0x412380 ×3 @0xd36355/0xd3630b/0xd36a37 等；chansend1 0x40a4e0 @0xd36aec；log.Error 0xd1bea0 @0xd36340；gcWriteBarrier 0x473ca0/0x473cc0；morestack.abi0 0x471d40 @0xd36b40 |

## 闭包上下文布局（GetResult @0xd352d8-0xd353bf 装配，13 字，E2+E5）
| 偏移 | 捕获 | GetResult 源槽 | DWARF 锚 |
|---|---|---|---|
| +0x00 | code=0xd361e0 | LEA @0xd352f8 | — |
| +0x08 | once *sync.Once | [RSP+0x470]（newobject @0xd34160） | once:123 |
| +0x10 | replySig chan struct{} | [RSP+0xca8]（第 5 参寄存器 R11 落栈） | 形参 |
| +0x18 | *bool isFirst | &[RSP+0x206]（=1 @0xd3504c） | isFirst:171 |
| +0x20/+0x28 | c gin_core.Context{tab,data} | [RSP+0x460]/[RSP+0xc78] | 形参 |
| +0x30 | *time.Time sTime | &[RSP+0x4b8]（time.Now @0xd35054） | sTime:172 |
| +0x38/+0x40 | modelType string | [RSP+0xc80]/[RSP+0xc88] | 形参 |
| +0x48/+0x50 | apikeyShort string | [RSP+0x3d0]/[RSP+0x2b0]（ApiKeyShortString @0xd350a0） | apikeyShort:174 |
| +0x58 | *int64 modelWordMaxIntervalCost | &[RSP+0x260]（=0 @0xd350b5） | :175 |
| +0x60 | replyChan chan *Event | [RSP+0xc60]（第 6 参栈参） | 形参 |

## 语义（伪源码重建；asm+伪代码+DWARF 局部名+ELF 直读一致，E5）
```go
func(msg *sse.Event) {                                          // msg 为 *sse.Event（RAX）；Data slice @msg+0x30..0x40
    if len(msg.Data) == 6 && string(msg.Data[:4]) == "[DON" && msg.Data[4:6] == "E]" { // 立即数 0x4e4f445b/0x5d45 @0xd36289-0xd362ac
        once.Do(func1_1)                                        // 闭包 {code=0xd36be0, replySig} 栈上装配 @0xd362b2-0xd362d6
        if isFirst {                                            // *local_190 读 @0xd362fd
            log.Error(c, "request openai err first done")       // 串头 0x1af55a0（29B，ELF 直读）@0xd36304-0xd36340
        }
        return
    }
    var resp openai_model_entity.OpenaiResponse               // newobject(0x10978a0, 160B) @0xd3634e
    json.Unmarshal(msg.Data, &resp)                           // 0xd3636a-0xd36383
    if resp.Usage != nil {                                    // +0x50 指针 @0xd36388-0xd36394
        if resp.Usage.PromptTokens > 0 { c.Set("prompt_tokens", ...) }        // +0x8；键 13B@0x10faed6 @0xd3639d-0xd363d5
        if resp.Usage.CompletionTokens > 0 { c.Set("completion_tokens", ...) } // +0x0；键 17B@0x10ff599 @0xd363e3-0xd3641a
        if resp.Usage.TotalTokens > 0 { c.Set("total_tokens", ...) }          // +0x10；键 12B@0x10f9d71 @0xd36424-0xd36460
    }
    if len(resp.Choices) == 0 {                               // +0x8 len @0xd3646a
        once.Do(func1_2)                                      // {code=0xd36ba0, replySig} @0xd36471-0xd364ac
        return
    }
    if isFirst {                                              // 首片分支 @0xd364ba-0xd364c5
        ms := time.Now().Sub(*sTime).Milliseconds()           // 0xd364cb-0xd36506
        if int(modelWordMaxIntervalCost) < ms { ... }         // 非首片侧更新，此分支为首片侧先读（见下）
        prometheus.LatencyLog(ms, modelType, "First Res"(9B@0x10f7058), apikeyShort) // CALL 0xcf9c60 @0xd36603
        *sTime = time.Now()                                   // @0xd36608-0xd36635（含写屏障）
        isFirst = false                                       // byte [RDX]=0 @0xd36639-0xd36641
    } else {                                                  // 后续片 @0xd36649
        ms := time.Now().Sub(*sTime).Milliseconds()           // 0xd36649-0xd36681
        if int64(modelWordMaxIntervalCost) < ms {             // CMP [RAX],RDX @0xd36689
            modelWordMaxIntervalCost = time.Now().Sub(*sTime).Milliseconds() // 更新最大片间隔 @0xd3668e-0xd366ce
        }
        ms2 := time.Now().Sub(*sTime).Milliseconds()
        prometheus.LatencyLog(ms2, modelType, "Every Res"(9B@0x10f7061), apikeyShort) // @0xd367a0
        *sTime = time.Now()                                   // @0xd367a5-0xd367d2
    }
    if len(resp.Choices) != 0 && resp.Choices[0].FinishReason == "content_filter" { // +0x60/+0x68，立即数比较 @0xd367d6-0xd36816
        c.Set("third_risk", true)                             // 键 10B@0x10f8218；true 静态 0x2212ac8；类型 0xf3a500 @0xd36818-0xd36846
    }
    id := intid.RequestIdString(c)                            // 0xd17720 @0xd36856
    if resp.Id != "" { id = id + "|" + resp.Id }              // concatstring3(reqId, "|"(0x1aede20), resp.Id+0x20/0x28) @0xd3686c-0xd3688a
    prometheus.QpsCountLog("Token Usage", modelType, apikeyShort, 1.0, 0) // 名 ptr 0x10f9351 内嵌模板 0x1b01ed0；1.0 常量 @0x1af0e78；CALL 0xcf9940 @0xd36961
    model := intid.RequestModelString(c)                      // 0xd17960 @0xd36973
    reply := OpenaiResponse{                                   // 栈重建 @[0x1c8..0x200] @0xd36978-0xd369f3：
        Choices: resp.Choices,                                 //   +0x00..0x10（[RDX]/[RDX+8]/[RDX+0x10]）
        Created: resp.Created,                                 //   +0x18
        Id:      id,                                           //   +0x20（改写为 requestId|resp.Id）
        Model:   model,                                        //   +0x30
    }
    b, _ := json.Marshal(reply)                               // convT(0x10978a0)+Marshal @0xd369fb-0xd36a19
    replyChan <- &sse.Event{Event: []byte("message"), Data: b} // "message" 内联字节 0x7373656d/0x65676173 @0xd36a44-0xd36a4a；Event{+0x30/+0x38 len/+0x40 cap, Data +0x48..} 装配 @0xd36a51-0xd36ad0
    once.Do(func1_3)                                          // {code=0xd36b60, replySig} @0xd36af1-0xd36b2c
}
```

## 协议语义（SSE 流消费与转发角色）
每事件回调：(1) OpenAI 终止哨兵 `data: [DONE]`（读 msg.Data 而非 Event 字段）触发 once 保护的 replySig 单次信号 + 首 done 异常日志；(2) 逐片解析 OpenaiResponse 并把 Usage 三 token 数写回 Context；(3) 空 Choices 片同样触发一次 replySig 后丢弃；(4) 首字/逐字延迟观测——首片记 "First Res" 并清 isFirst，后续片记 "Every Res" 并维护 modelWordMaxIntervalCost（最大片间隔毫秒，供 GetResult 写 model_interval_cost）；(5) content_filter finish_reason → third_risk 标记；(6) 重建响应（Choices/Created 保留、Id 改写为 `requestId|resp.Id`、Model 取请求模型）Marshal 后以 `message` 事件推 replyChan，随后 once.Do(func1_3) 完成信号。三个 once.Do 分支共享同一 once（GetResult 传入），程序生命周期内只有首个到达的分支真正执行 → replySig 至多发一次。

## 闭包谱系
父函数 GetResult（repo_result.go:189 定义）；内嵌 3 个 once.Do 闭包：func1.1@:191（[DONE] 分支）、func1.2@:213（空 Choices 分支）、func1.3@:249（正常发送后）——三者捕获同一 replySig，代码体一致（见各自报告）。归属包 openai_model_repo，decl_file=repo_result.go，无分叉。

## 并发面
- 执行 goroutine：SubscribeWithContext.func1 的 select 循环所在 goroutine（与 GetResult 同 goroutine 同步调用，MOD-038 FUNC-0xd2d240/FUNC-0xd2d980 证据：handler 无 go 前缀，读循环 goroutine 只写 eventChan/errorChan）→ 对捕获变量（isFirst/sTime/modelWordMaxIntervalCost/once）的读写与 GetResult 前后代码天然串行，channel 通信建立 happens-before，编译行为无未同步竞争，**不登记 P10 候选**。
- chansend1 两处（replyChan 转发）为会合点；若上游接收协程消费慢则阻塞读循环 goroutine（背压），非竞争。
- 无锁（sync.Once 内部原子由 runtime 保证）。

## 未决项
1. msg+0x30 字段名归属（Data vs Event）：asm 仅证偏移；MOD-038 Event 布局（Comment@+0x78）旁证 +0x30 为 Data（[DONE] 与 Unmarshal 同源），字段名以 Event 类型分析批次为准。
2. LatencyLog/QpsCountLog 参数结构同 GetResult 未决 3（模板直读，签名归 go-lego 批次）。
3. 首片分支对 modelWordMaxIntervalCost 的比较+更新与后续片侧共享同一逻辑（伪代码 lh 分支在首片侧亦读 RAX 槽）；两分支先后顺序按 asm 0xd36649（首片）/0xd364ba 路径记录，与伪代码一致，语义=首片不计入最大间隔（推断 B）。
