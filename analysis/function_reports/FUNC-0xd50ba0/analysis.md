# FUNC-0xd50ba0 — `so_model_repo.(*repo).GetResult.func1`（SSE 流式事件回调：指标/清洗/回写）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(msg *sse.Event)`（DWARF 原型：GetResult.func1(app/pkg/r3labs/sse.Event * msg)；closure 17 词捕获：{fn@0, c.tab@+1, c.data@+2, modelType{ptr,len}@+3/+4, &modelConfig(栈副本指针)@+5? — 以父装配实测为准：父 duffzero 144B 后装配 {c.tab, c.data, modelType×2, &isChinese, &isFirst, &sTime, &modelWordMaxIntervalCost, requestId, apikeyShort, &modelConfig, once, replySig, replyChan} 槽序） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:149（DWARF decl_line 149 与 pcfile 一致） |
| 指令数 | 733（entry 0xd50ba0，排他端 0xd51b1b，body 3963B=0xF7B；asm 头部标签 0xd51b1a 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=3968（=0xF80，pclntab 槽位口径 entry..next entry 0xd51b20，含对齐填充 5B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：funcval+捕获块由 FUNC-0xd4f680 @0xd5024a（duffzero 0x474379=144B 实测）装配后经 SubscribeWithContext（0xd503b5 CALL 0xd2d140）作 handler 闭包传入，MOD-038 记录其读循环经 handler funcval 间接调用（CALL RCX @0xd2d752）——如实声明 |
| 出边 | 直呼 71 条（语义主链）：0xd50ca0 slicebytetostring / 0xd50cf7 utf8.Valid / 0xd50da3、0xd51ad5 prom.QpsCountLog / 0xd50de0、0xd50e13 strings.Replace / 0xd50e37 regexp.MatchString / 0xd50ed2/0xd51016/0xd51187/0xd511cd/0xd51210/0xd512e5 time.Now / 0xd50eea 等 time.Time.Sub ×5 / 0xd51011、0xd51141、0xd512e0 prom.LatencyLog ×3 / 0xd5104b intid.PromptTokensInt / 0xd51326 intid.RequestModelString / 0xd5134a duffzero(0x474374=160B OpenaiResponse 实测) / 0xd51394 newobject([1]OpenaiResponseChoices) / 0xd51420 newobject(OpenaiResponse) + 0xd51454 json.Unmarshal / 0xd514b4 runtime.efaceeq（Content=="" 判定） / 0xd5150e、0xd51a0c sync.(*Once).doSlow ×2 / 0xd51532 newobject / 0xd515c0 log.Error / 0xd51628-0xd5170c convT64 ×4 / 0xd51766-0xd51840 memequal ×5（agent 模型名表） / 0xd51861 json.Valid / 0xd51871 newobject + 0xd518a0 json.Unmarshal / 0xd518e9 convT + 0xd518f8 json.Marshal / 0xd51916/0xd51937 newobject（[7]uint8 "message" / sse.Event） / 0xd519c5 chansend1（replyChan ← &Event） / 0xd51ae8/0xd51af2 panicIndex、0xd51af7 panicdivide、0xd51b01 panicSliceB / 0xd51b0c morestack.abi0；间接 6 条：0xd50ce0 CALL R9（c.Set itab fun@0x170 槽："infer_pod_ip"）、0xd50f40/0xd5165a/0xd516a2/0xd516fb/0xd51741 CALL RDX（c.Set ×2 + prom 方法 ×2 等） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读+DWARF 四方一致，E5）
```go
// repo_result.go:149
func(msg *sse.Event) {
    c.Set("infer_pod_ip", string(msg.Comment))             // 0xd50ca0 slicebytetostring(msg+0x78/+0x80=Comment，DWARF Event.Comment@0x78)；0xd50ce0 c.Set（key 12B "infer_pod_ip"）
    if !utf8.Valid(msg.Data) {                             // 0xd50cf7 utf8.Valid（Data@+0x30，DWARF）
        prom.QpsCountLog("Error Content", 1.0, ...)        // 0xd50da3（tag 13B @0x10fb42b 直读）
    }
    data := strings.Replace(string(msg.Data), "<br>", "\n", -1)   // 0xd50dba/0xd50de0（4B "<br>"/1B "\n"）
    if *isChinese {                                        // 捕获 bool 指针 @[DX+5 区]，0xd50e13 前置 TEST
        data = strings.Replace(data, ",", "，", -1)        // 0xd50e13（1B ","→3B 全角逗号 @0x10e9961 直读=EF BC 8C）
    }
    *isChinese = regexp.MatchString(`^[一-龥]{0,}$`, data) // 0xd50e37 CALL 0x61c200（15B 模式 @0x10fd392 直读=`^[一-龥]{0,}$`，Result 写回捕获指针）
    if strings.HasPrefix(data, "data: ") {                 // 0xd50e69 memequal(local_268,"data: ",6)
        data = data[6:]                                    // 0xd50ed2 前缀截断（panicSliceB 守卫 0xd51b01）
    }
    if !*isFirst {                                         // 非 首 事件
        d := time.Since(*sTime)                            // 0xd50ed2/0xd50eea
        if *modelWordMaxIntervalCost < d/ms { *modelWordMaxIntervalCost = d/ms }   // 0xd50f0d convT64 区（整除 ms 序）
        prom.LatencyLog("Every Res", requestId, apikeyShort, modelType, d)         // 0xd51011（9B @0x10f7061）
        *sTime = time.Now()                                // 0xd51016 区
    } else {                                               // 首 事件
        d := time.Since(*sTime); c.Set("model_first_word_cost", d/ms)  // 0xd51187 区（key 21B）
        prom.LatencyLog("First Res", requestId, apikeyShort, modelType, d2)        // 0xd51141（9B @0x10f7058）
        k := intid.PromptTokensInt(c)/1000 + 1             // 0xd5104b；除零守卫 panicdivide 0xd51af7；-1 特判取负
        modelWordIntervalPerK := d2 / k                    // 0xd51228 区（每千 token 首字间隔）
        prom.LatencyLog("First Res KToken", requestId, apikeyShort, modelType, d3) // 0xd512e0（16B @0x10fe838）
        *sTime = time.Now(); *isFirst = false
    }
    requestModel := intid.RequestModelString(c)            // 0xd51326
    choices := []OpenaiResponseChoices{{Delta: Delta{Content: any(data)}}}   // 0xd5134a duffzero 160B(OpenaiResponse) + 0xd51394 newobject([1]Choices)（Content any{string type 0xf3a4c0, convTstring(data)}）
    if modelConfig.StreamJson {                            // 捕获 modelConfig 栈副本 bool@0x38（DWARF ModelConfigData.StreamJson@0x38）非零
        resp := &OpenaiResponse{}; json.Unmarshal(msg.Data, resp)      // 0xd51420/0xd51454
        if resp.InputTokenNum < resp.RealPrefixCacheLength { resp.RealPrefixCacheLength = resp.InputTokenNum }
        if len(resp.Choices) == 0 || resp.Choices[0].Delta.Content == "" {   // 0xd514b4 efaceeq(与 "" @0x1af1490 16 零字节直读)
            once.Do(func(){ replySig <- struct{}{} })      // 0xd5150e doSlow（func1.1 FUNC-0xd51b60）
            if *isFirst 区条件 { log.Error(c, "request_so_model_err_choices_emp", string(msg.Data)) }  // 0xd515c0
            return                                          // 空守卫：不回写事件
        }
        choices[0].Delta.Content = resp.Choices[0].Delta.Content   // any 透传（0xd51420 区 after）
        if resp.InputTokenNum > 0 { c.Set("prompt_tokens", In) }        // 0xd51628（13B key）
        if resp.OutputTokenNum > 0 { c.Set("completion_tokens", Out) }  // 0xd51670（17B）
        if In>0 && Out>0 { c.Set("total_tokens", In+Out) }              // 0xd516c9（12B）
        c.Set("prompt_cache_hit_tokens", resp.RealPrefixCacheLength)    // 0xd5170c（23B key @0x1107aa3 区）
    }
    if modelType ∈ {"360GPT_S2_V10_AGENT","360GPT_S2_V10.1_AGENT","360gpt-turbo-32k-agent","360gpt-pro-4k-agent","360gpt-pro-8k-agent"}   // 0xd51766-0xd51840 memequal ×5（立即数串）
       && json.Valid(msg.Data) {                              // 0xd51861
        resp2 := &OpenaiResponse{}; json.Unmarshal(msg.Data, resp2)      // 0xd51871/0xd518a0
        if len(resp2.Choices) > 0 { choices = resp2.Choices }            // 整表替换（0xd5189b 区）
    }
    replyJson, _ := json.Marshal(OpenaiResponse{...choices..., Created/Id/Model 等捕获装配})   // 0xd518e9 convT + 0xd518f8 Marshal（错误丢弃）
    replyChan <- &sse.Event{Event: "message", Data: replyJson}        // 0xd51916 newobject([7]uint8 'm','e','s','s','a','g','e' 逐字节立即数)+0xd51937 newobject(Event)+0xd519c5 chansend1（replyChan 捕获槽）
    once.Do(func(){ replySig <- struct{}{} })              // 0xd51a0c doSlow（func1.2 FUNC-0xd51b20）——流结束信号
    prom.QpsCountLog("Token Usage", 1.0, requestModel, ...) // 0xd51ad5（tag "Token Usage" 11B）
}
```
- DWARF sse.Event 布局（本会话重提取 DIE）：timestamp@0、ID@24、Data@48(0x30)、Event@72(0x48)、Retry@96(0x60)、Comment@120(0x78)——msg.Data/msg.Comment 偏移钉扎。
- isChinese 检测闭环：先按当前 *isChinese 决定逗号替换，再用中文区间正则更新 *isChinese——上一事件状态影响本次替换（跨事件可变状态经捕获指针共享，见并发面）。
- 首/次事件双计时：*sTime 每事件后重置；modelWordMaxIntervalCost 取事件间隔最大值（ptr 共享）。
- json.Marshal 错误丢弃（0xd518f8 后无检查，replyJson 零值仍发送）——源码形态如实记录。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Comment→Set | 0xd50ca0/0xd50ce0（"infer_pod_ip"） |
| 逗号替换 | 0xd50e13（"，" 3B @0x10e9961=EF BC 8C 直读） |
| 中文正则 | 0xd50e37 CALL 0x61c200（模式 15B @0x10fd392=`^[一-龥]{0,}$` 直读） |
| "data: " 前缀 | 0xd50e69 memequal（6B 立即数） |
| 三段 LatencyLog | "Every Res"@0x10f7061、"First Res"@0x10f7058、"First Res KToken"@0x10fe838（ELF 直读） |
| 空守卫 efaceeq | 0xd514b4 CALL 0x4088c0（"" 数据 @0x1af1490=16 零字节直读） |
| "message" 事件名 | 0xd51916 newobject 后逐字节立即数 0x6d/0x65/0x73/0x73/0x61/0x67/0x65 |
| chansend | 0xd519c5 CALL 0x40a4e0（replyChan=&Event{message, replyJson}） |
| agent 模型名表 | memequal ×5 @0xd51766/0xd517a0/0xd517d3/0xd51809/0xd51840（19/21/22/19/19B 立即数） |
| panic 守卫 | panicIndex 0xd51ae8/0xd51af2、panicdivide 0xd51af7、panicSliceB 0xd51b01 |

## 并发面（Go 专项）
**跨事件共享可变状态（经捕获指针）**：isChinese/isFirst/sTime/modelWordMaxIntervalCost/once 五组。写读方：SSE 读循环 goroutine 逐事件**同步**调用 handler（MOD-038 0xd2d752 CALL RCX，非 go handler）→ 同一 goroutine 顺序执行，静态无竞争；once.Do 保证 replySig 单次信号。replyChan <- &Event 为 channel 交接所有权（父 GetResult 消费），无共享写。chansend 阻塞面：replyChan 无缓冲或消费方停滞时本回调挂起，进而阻塞 SSE 读循环——P10 候选（消费方反压行为，静态无法判定缓冲容量，须动态验证）。无锁使用。

## 未决问题
1. replyChan/replySig 缓冲容量与父函数消费时序（GetResult 主流程 chansend "end" 事件与 func1 once 信号的先后）属 P10 动态验证。
2. `^[一-龥]{0,}$` 恒真（允许 0 个中文字符）——MatchString 恒返回 true？模式 `{0,}` 上界不限但区间仅中文……任意全中文/空串串=true，含非中文字符=false；作为 isChinese 判定语义成立（"是否全中文"），如实记录，不作意图推断。
3. json.Marshal 错误丢弃路径（replyJson 为 nil 时仍发送 Event）——上游 json.Unmarshal 将失败并触发其错误分支，行为闭环但留 P10 观察项。

## 证据分级
E1 symtab（regexp.MatchString/utf8.Valid/prom.*/sync.(*Once).doSlow/efaceeq/chansend1）；E2 asm/伪代码逐坐标（733 指令）；E3 DB 出边 71 条 DETERMINED 逐坐标；E5 ELF 直读（模式串/全角逗号/四 tag/空串槽）+ DWARF Event 布局重提取 + MOD-038 handler 同步调用互证。
