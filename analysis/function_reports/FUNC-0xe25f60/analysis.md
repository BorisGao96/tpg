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
1. 【骨架级声明→已闭合】0xe26d2f 起尾部巨块（约 2000 指令）的 PARTIAL 标注已由 P07-B40 W6（S-20261210-013，提交 cd1dae8）asm-first 闭合：同构拼接单元实为三重结构——per-field util.String 展平 LAB×12（0xe26455/0xe26569/0xe262c9/0xe27015/0xe270c2/0xe27b2f/0xe27bcf/0xe27c6f/0xe27d0f/0xe27daf/0xe27e4c/0xe26666，hash 0x778cdb8/0xd99de76 双型判定+16×mapiterinit/iternext）+变量复制（0x474060×27/0x474120×4/0x4740e0×2/0x4740a0×2）+pot 变量替换扫描（0xe265cc 主循环+字符类 8 LAB）；逐单元语义见 reconstruction/.../service_append_buffer.go 行注。
2. 【已落定】0xe26cb0 CALL RDX = potApi.GetResult（itab fun[0]@+0x18，R5S 独立复核确认）；codeParam = content[idxStart+2:idxEnd]（0xe26c5a-0xe26c82 边界算术+panic 门直证）；成功路径返回 events[:len-1]（尾事件丢弃 0xe26cbf DEC——勘误入 MOD-033.json deviations W6 条目）。
3. 【已闭合】needConcat（FUNC-0xe259c0）已于 P07-B40 W4 交付 R06（0xe259c0，8 前缀表+LastIndex 对+正则；R5Q 复核），判定规则见 service_sensitive.go。
4. 【已闭合（P07-B40 W8 收口统一核对，S-20261210-016）】cfg+0x39 旗标与 Eval cfg+0x3a 的型元数据绑定落定：GetModelConfig 返回型 = adm_manage_api_entity.ModelConfigData（DWARF struct DIE 0x16fc24 byte_size 320；StreamJson@56/Pot@57/B10Param@58 三字段同型 bool，DIE 0x77025 直证；类型面已交付于 adm_manage_api_entity/types.go）——即 cfg+0x39=Pot、cfg+0x3a=B10Param。本函数 +0x39 读点（0xe2607f 区）=Pot 旗标，Eval 参数族 +0x3a 读点（0xe1577f/0xe16d69）=B10Param；两偏移与已交付实体字段一一绑定，无语义变更。

## 证据分级
E2 全函数（0xe25f60-0xe2982e 排他端）逐指令（前 1/4 于 P06、尾部巨块于 P07-B40 W6 asm-first 全量复核）；E3 DB 边 153+2 全列、入边 1 条；E1 sse.Event/OpenaiResponse 型 typelink+rodata 实证；E5 与 Eval/func1 的 content 类型分支模式同构对照。**深度声明（v2 更新）：尾部巨块 PARTIAL（B 级）标注已撤销——P07-B40 W6 asm-first 全量闭合（三重结构逐单元语义落码+R5S 复核+13 测试段级覆盖）；前 1/4 逐指令+尾部全量 asm 复核=全函数 E2 级。**
