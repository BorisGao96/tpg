// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe25f60 — `chat_service.(*service).appendBufferData`（SSE 流式缓冲·巨核）

## 身份
| 项 | 值 |
|---|---|
| 签名（asm 实证） | `func (s *service) appendBufferData(c core.Context, ev *sse.Event, events []*sse.Event) ...`——R9-in=ev（+0x30 处 Data []byte）、RDI/RSI/R8-in=events(ptr/len/cap)、返回 (RDI=0,RSI=0)（快路径 @0xe260fe-0xe2610a） |
| 源位 | service_completions.go:4486 |
| 指令数 | 3033（entry 0xe25f60，排他端 0xe2982e，body 14542B；槽位 14560B=18B 填充） |
| 出边 | 153 直呼+2 间接==DB；两处 CALL_INDIRECT：GetModelConfig.fun[1]@0xe26023、0xe26cb0 处接口调用 |
| 入边 | DB 唯一：processMain @0xe07696（processMain 为 MOD-033 最大函数 25814B） |

## 缓冲结构与追加语义（前 1/4 段逐指令实读）
```go
func (s *service) appendBufferData(c core.Context, ev *sse.Event, events []*sse.Event) (int, int) {
    realModel := intid.RealModelString(c)                       // 0xd1b1e0 @0xe25fc3
    cfg, err, _ := s.admManageApi.GetModelConfig(realModel, c)  // fun[1]@0xe26023；112B 值返回 duffcopy×2 @0xe2604a-0xe26072
    if err != nil { /* 0xe262fd 错误路径 */ }
    if !cfg.Flag {                                              // byte @cfg+0x39（[RSP+0x3e9]）——与 Eval 的 +0x3a 同族不同偏移
        // 快路径：直接 append（无解析）
        if cap(events) < len(events)+1 { events = growslice(events, 1, *sse.Event 0xf815e0) }  // 0xe2607f-0xe260c3
        events[len(events)] = ev                                // 8B 指针元素写 @0xe260f9
        return 0, 0                                             // 0xe260fe-0xe2610a
    }
    // 增量路径（特型模型）：
    resp := openai_model_entity.OpenaiResponse{}                // 型 0x10978a0 newobject @0xe2610b-0xe26117
    json.Unmarshal(ev.Data /*ev+0x30 切片*/, &resp)             // 型 0xf156a0 @0xe26146
    if len(resp.... ) == 0 { /* 0xe262d8 空分支 */ }
    if !needConcat(events /*0xe259c0 包级助手 1412B*/, ...) { /* 0xe264d2 分支 B */ }
    prev := openai_model_entity.OpenaiResponse{}
    json.Unmarshal(events[len-1].Data /*+0x30 切片*/, &prev)    // 0xe2618a-0xe261e0（panicSlice 守卫 0xe261a5）
    // delta content 提取：eface 与 ""(0x1af1490) efaceq 比较（0xe2620e-0xe26219）
    // string(0x778cdb8)/[]interface{}(0xd99de76/itab 0xf29fe0) 类型分支 @0xe2625f-0xe262b9 → 0xe295e1 拼接主循环
    ...
}
```

## 缓冲/拼接语义表（已实证）
| 维度 | 实证 | 坐标 |
|---|---|---|
| 缓冲载体 | `[]*sse.Event` 切片（元素 8B 指针；型 0xf815e0=*sse.Event）——**缓冲结构=事件指针数组**，非字节环形缓冲 | 0xe260bc/0xe260f9 |
| 追加语义 | cap 不足 growslice(1)→尾槽写 ev（append 单事件） | 0xe2607f-0xe260f9 |
| 分派开关 | GetModelConfig(realModel).+0x39 旗标 byte | 0xe2607f |
| 增量解析 | ev.Data→OpenaiResponse（choices[].delta 结构族，型 0x10978a0/0xf156a0 双 rtype 同名异址） | 0xe26146/0xe261e0 |
| 合并判定 | needConcat(events...) 包级助手（FUNC-0xe259c0，1412B，B13-C/A 范围） | 0xe26176 |
| 拼接主循环 | 0xe26d2f-0xe29801 约 2000 指令的同构重复单元：strings.Index(0x515200)+concatstring2(0x459480)+convTstring+duffzero+panicIndex/panicSliceB 守卫+map 迭代(0x4141c0/0x414460)——字符级分块 delta 拼接 | 0xe26d2f-0xe29801 |
| 边界条件 | len-1 索引 panicSlice 守卫（0xe261a5）、空 content efaceq ""（0xe2620e）、`events[len]==nil` 检查（0xe26cb2 后 TEST RDI） | 各坐标 |
| 第二接口调用 | 0xe26cb0 CALL RDX 后 len-1 比较（0xe26cb7-0xe26cca）——具体接口槽位留复审 | 0xe26cb0 |

## 并发保护（任务要求项）
- **本函数体内无 goroutine/锁/channel 原语**：出边 153 直呼中无 newproc/chan/sync 族函数（DB 全列核对）；缓冲所有权=调用方 processMain 单 goroutine 串行传入（唯一入边）。
- 与 B12-E 并行分析的流式基建（sse.Server）交互：本函数仅操作 events 切片与 ev.Data，**无 s.es 字段访问**（service+0x10 es 未在本函数前段出现）——跨函数并发保护结论留 B13-C/A 组对 processMain 的分析互证。

## 未决问题
1. 【骨架级声明】0xe26d2f-0xe29801 尾部巨块（约 2000 指令）为同构拼接单元重复，本批按结构级登记（每单元出边坐标全录），逐单元语义留复审增补——不得据此宣称该区 F06。
2. 0xe26cb0 间接调用的接口与槽位未定。
3. needConcat（FUNC-0xe259c0）判定规则属相邻函数，建议与本函数复审同批。
4. cfg+0x39 旗标与 Eval cfg+0x3a 为同一结构体（GetModelConfig 112B 返回）的不同 bool 字段还是对齐误差，需型元数据绑定（GetModelConfig 返回型未在本批解码）。

## 证据分级
E2 asm 前 1/4（0xe25f60-0xe26d2f）逐指令+尾部结构级；E3 DB 边 153+2 全列、入边 1 条；E1 sse.Event/OpenaiResponse 型 typelink+rodata 实证；E5 与 Eval/func1 的 content 类型分支模式同构对照。**深度声明：尾部巨块 PARTIAL（B 级）已如实标注。**
