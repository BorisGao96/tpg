# FUNC-0xd2f980 — `(*Server).ServeHTTP`（SSE 服务端 HTTP 入口）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) ServeHTTP(w http.ResponseWriter, r *http.Request)`（DWARF 原型三参；Golang signature [from_rtti_method]；http.Handler 接口实现，方法属 *sse.Server（DWARF {@address 01053040 *sse.Server}）） |
| 源位 | http.go:16（DWARF decl_line 16） |
| 指令数 | 587（entry 0xd2f980，排他端 0xd30645=末条 JMP 0xd30640(5B) 推导，body 3269B；asm 头部标签 0xd30644 含端口径偏小 1；pclntab 槽位 3296B 含对齐填充，三口径并存） |
| 入边 | 3 条 CALL_DIRECT（chat_service 业务 SSE 端点）：FUNC-0xdf6760 @0xdf6d8f、FUNC-0xdf7a00 @0xdf7f4f、FUNC-0xe06ec0 @0xe06ff7（app/internal/web/service/chat_service；经 http.Handler itab 分发后的直接边，B13 EV-P06-315 曾记录 convI2I ResponseWriter 关联） |
| 出边 | CALL_DIRECT 60+：runtime.assertI2I2（0xd2f9cc→0x40ff80，Flusher 断言）、CanonicalMIMEHeaderKey ×4、newobject ×5、mapassign_faststr ×4、net/http.Error ×4（0x7ad6a0）、mapiterinit/mapiternext、url.(*URL).Query（0xd2fe08）、mapaccess1_faststr（0xd2fe23）、getStream（0xd2fe64→0xd31100）、CreateStream（0xd2fe93→0xd30920）、MIMEHeader.Get（0xd2fec0）、strconv.Atoi（0xd2fece→0x488980）、addSubscriber（0xd2fef3→0xd31560）、newproc（0xd2ffb6→0x448540，派发 func1 goroutine）、chanrecv2（0xd300ad→0x40b220）、time.Now/Time.Add/Time.After（0xd30105/0xd3014a/0xd3016d）、memequal、convTslice ×6、convI2I ×6（io.Writer 归一）、fmt.Fprintf ×6/Fprint/Fprintln、bytes.genSplit（0xd302f2→0x517e20，SplitData 分支）、morestack；间接边：w.Header() itab 方法 ×4、flusher.Flush()（CALL RDX @0xd303f8，Fluster itab.fun[0]@0x18） |

## 语义（伪源码重建；asm+伪代码+ELF 字符串直读+DWARF 结构四方一致，E5）
```go
func (s *Server) ServeHTTP(w http.ResponseWriter, r *http.Request) {
    flusher, ok := w.(http.Flusher)                       // assertI2I2 @0xd2f9cc；失败 → http.Error(w,"Streaming unsupported!"@0x1105d88/22, 500) @0xd2fcaa→RET
    h := w.Header()                                       // itab 方法 ×4 处调用（每 Header.Set 一次重取）
    h.Set("Content-Type", "text/event-stream")            // 0xd2fa0b-0xd2fa6c（串@0x10f9b9d/12 + 0x10ff5cc/17）
    h.Set("Cache-Control", "no-cache")                    // 0xd2fad2-0xd2fb33（@0x10facc1/13 + 0x10f54a7/8）
    h.Set("Connection", "keep-alive")                     // 0xd2fb9d-0xd2fc00（@0x10f7a3e/10 + 0x10f7ade/10）
    for k, v := range s.Headers { h.Set(k, v) }           // s.Headers@0（Server DWARF @0x17346b）mapiterinit @0xd2fc6a-0xd2fcc3
    streamID := r.URL.Query().Get("stream")               // Query @0xd2fe08 + mapaccess1_faststr("stream"——6B 串) @0xd2fe23；空 → http.Error(w,"Please specify a stream!"@0x11088dc/24,500) @0xd3008f
    stream := s.getStream(streamID)                       // @0xd2fe64（grp_b FUNC-0xd31100）
    if stream == nil {
        if !s.AutoStream {                                // Server.AutoStream @0x1a（DWARF @26）——asm CMP byte [s+0x1a]（读循环区）
            http.Error(w, "Stream not found!"@0x10ff5dd/17, 500)  // @0xd30060
            return
        }
        stream = s.CreateStream(streamID)                 // @0xd2fe93（grp_b FUNC-0xd30920）
    }
    if lastID := r.Header.Get("Last-Event-ID"); lastID != "" {    // MIMEHeader.Get(r.Header@req+0x38?, "Last-Event-ID"@0x10faf72/13) @0xd2fec0
        if _, err := strconv.Atoi(lastID); err != nil {       // Atoi @0xd2fece（返回值被丢弃——仅判错，eventid 传参见 addSubscriber 实参）
            http.Error(w, "Last-Event-ID must be a number!"@0x111238a/31, 400)  // @0xd3002f
            return
        }
    }
    sub := stream.addSubscriber(r, ...)                       // @0xd2fef3（grp_b FUNC-0xd31560；实参含 r/重放 ID，详见 grp_b 报告）
    fn := new(funcval{F, r, sub, s, stream, streamID})        // newobject 6 字段 funcval @0xd2ff07（gcWriteBarrier4 @0xd2ff42）
    fn.F = ServeHTTP.func1                                    // 0xd30660 @0xd2ff97-0xd2ff9d
    go fn()                                                   // newproc @0xd2ffb6
    w.WriteHeader(200)
    for {                                                     // 0xd3009d
        ev, ok := <-sub.connection                            // chanrecv2(sub.connection@Subscriber+8) @0xd300ad；!ok → RET（通道关闭=订阅终止）
        if !ok { return }
        if len(ev.Data) == 0 && len(ev.Comment) == 0 {        // [ev+0x38]==0 && [ev+0x78]==0 @0xd3018a → 跳出循环
            break
        }
        if s.EventTTL != 0 {                                  // Server.EventTTL @8
            if time.Now().After(ev.timestamp.Add(s.EventTTL)) { continue }   // Now/Add/After @0xd30105-0xd3016d；过期事件丢弃
        }
        if len(ev.Data) != 0 {                                // @0xd3018a 前置
            if !s.SplitData {                                 // Server.SplitData @0x19（asm CMP byte [R11+0x19] @0xd30195）
                if ev.Data[0] == ':' {                        // ':' 前缀 → 注释行透传 @0xd301a6-0xd301d9（memequal 1B）
                    fmt.Fprintf(w, "%s\n", ev.Data)           // "%s\n"@0x10e996a/3 @0xd3024a
                } else {
                    fmt.Fprintf(w, "data: %s\n", ev.Data)     // "data: %s\n"@0x10f69bc/9 @0xd302c0
                }
            } else {
                for _, sd := range bytes.Split(ev.Data, []byte("\n")) {   // genSplit(sep=0x0a 栈字节 @0xd302ca) @0xd302f2
                    fmt.Fprintf(w, "data: %s\n", sd)          // @0xd304d5（SplitData 循环 0xd3045a-0xd304f2）
                }
            }
        }
        if len(ev.Event) != 0 { fmt.Fprintf(w, "event: %s\n", ev.Event) }   // 串@0x10f7cfa/10 @0xd30575
        if len(ev.Retry) != 0 { fmt.Fprintf(w, "retry: %s\n", ev.Retry) }   // 串@0x10f7d04/10 @0xd305f5
        if len(ev.Comment) != 0 { fmt.Fprintf(w, ": %s\n", ev.Comment) }    // 串@0x10eef03/5 @0xd3038a
        fmt.Fprint(w, "\n")                                   // 事件终止空行：静态串头@0x1af1840→{0x1aed8f8,1}='\n' @0xd303e2（0x500420）
        flusher.Flush()                                       // CALL RDX（itab.fun[0]=Flush）@0xd303f8
    }
    fmt.Fprintln(os.Stdout, "ev data empty")                  // 通道空事件哨兵跳出后：Fprintln(os.Stdout@0x2261b70, "ev data empty"@0x10faf7f/13 静态串头@0x1af1cc0) @0xd3044c→RET
}
```
- 关键结构偏移：Server{Headers@0,EventTTL@8,BufferSize@0x10,EncodeBase64@0x18,SplitData@0x19,AutoStream@0x1a,AutoReplay@0x1b,OnSubscribe@0x20,OnUnsubscribe@0x28,streams@0x30,muStreams@0x38}（DWARF @0x17346b，80B）；Subscriber{quit@0(chan *Subscriber),connection@8,removed@0x10,eventid@0x18,URL@0x20}（DWARF @0x173378，40B）；Event 字段 Data@0x30/Event@0x48/Retry@0x60/Comment@0x78、timestamp@0。
- 14 个字符串常量全部 ELF 直读核对（3 头 + 4 错误 + 4 格式 + "stream"/"Last-Event-ID" + stdout 哨兵串）。

## 协议语义（SSE 生命周期角色）
服务端 SSE 推流入口（server 侧生命周期起点）：校验 Flusher→写 SSE 三必需头+服务器级 Headers→按 `?stream=` 查询参数定位/自动建流（AutoStream）→校验 `Last-Event-ID` 头为数字（断线重连续传入口，重放逻辑在 addSubscriber/Eventlog，grp_b/c）→addSubscriber 注册订阅者→派 func1 goroutine 监听断开→200+Flush 后进入推流循环：从 sub.connection 收事件，EventTTL 过滤过期，按 SplitData 决定 data 行拆分，event/retry/comment 字段带格式写出，空行+Flush 收尾。**ID 字段（ev.ID）在推流循环不写出**（无 "id: %s" 分支，asm 全函数核对）——id 仅用于订阅时重放定位。Data 首字节为 ':' 时整行按注释透传（"%s\n"）。收到 Data/Comment 双空的哨兵事件即退出 handler（断开信号，由 func1 投递 sub 指针充当哨兵——类型上 *Subscriber 塞入 chan *Event 的裸通道值，语义靠"空事件"判定兜住）。

## 并发面
- **goroutine 派生点**（server 侧）：newproc @0xd2ffb6 派 ServeHTTP.func1（断开监听/流清理）。
- 推流循环与发布方（stream.Publish 等，grp_b）经 sub.connection（unbuffered/带缓冲待 grp_b 定）通信；chanrecv2 阻塞消费。
- Server 共享字段：Headers/AutoStream/SplitData/EventTTL 为配置期只读约定；streams map 有 muStreams（@0x38）但本函数不直接碰 map（经 getStream/CreateStream/RemoveStream，锁在那些函数内）。
- **P10 候选评估**：本函数对 s 的只读字段访问在 handler goroutine 并发进行——若无运行期写者则无竞争；AutoStream 等 Server 布尔是否存在运行期写者待 grp_b（NewServer/Option 族）确认，暂不登记。
- 哨兵事件（sub.connection 收到 *Subscriber 原值）依赖"空 Data+空 Comment"判定而非类型——若真实事件恰好 Data/Comment 双空（纯 retry 或空块）也会触发退出 handler：**语义边界**（非数据竞争，行为歧义点，记入未决）。

## 未决项
1. addSubscriber 实参（重放 eventid 如何传入）与 connection 通道缓冲大小属 grp_b（FUNC-0xd31560）报告范围。
2. 哨兵事件与"真实空事件"歧义（见并发面）：上游 v2 用独立 done channel——本 fork 以空事件判定兜底，是否上游同构待逐行 diff（推断 B）。
3. func1 的 RemoveStream 自动清理条件细节见 FUNC-0xd30660 报告。
