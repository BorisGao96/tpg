# FUNC-0xd2d240 — `(*Client).SubscribeWithContext.func1`（单轮连接+事件分发闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func() error`（闭包；DWARF 原型 `SubscribeWithContext.func1(error ~r0, error ~r0)`+closure 标记；Golang stacktrace `func ...func1() ???`） |
| 源位 | client.go:106（DWARF decl_line 106；两个内联 defer 闭包 func1.1@121 / func1.2@128 属本闭包作用域，另立报告） |
| 指令数 | 288（entry 0xd2d240，排他端 0xd2d8b0=末条 JMP 0xd2d8ab(5B) 推导，body 1648B；asm 头部标签 0xd2d8ae 为含端口径偏小 2；pclntab 槽位 1664B 含对齐填充，三口径并存） |
| 入边 | 0 条直接调用（闭包经 funcval 引用：SubscribeWithContext @0xd2d17c `LEA RDX,[0xd2d240]` 构造 operation 闭包 +0x00 槽；backoff.RetryNotify 经 operation funcval 间接调用） |
| 出边 | 24 条 CALL_DIRECT（runtime.stringtoslicebyte ×2、newobject ×2、gcWriteBarrier1 ×3、gcWriteBarrier2 ×2、c.request @0xd2d350→0xd2ddc0、convI2I ×2、io.ReadAll、net/http.StatusText、convTstring ×2、slicebytetostring、fmt.Errorf、NewEventStreamReader @0xd2d5f7→0xd2f200、startReadLoop @0xd2d607→0xd2d980、net/textproto.MIMEHeader.Get、strings.Index、selectgo @0xd2d7d7→0x450080、morestack）；间接边 4 条：CALL RAX @0xd2d451（defer func1.1=Body.Close）、CALL RCX @0xd2d536（同上）、CALL RAX @0xd2d86d（defer func1.2=Body.Close）、CALL RCX @0xd2d752（handler funcval 用户回调）、CALL RSI @0xd2d55a（ResponseValidator funcval）、CALL RDX @0xd2d692（err.Error() itab 方法） |

## 语义（伪源码重建；asm+伪代码+ELF 字符串直读+DWARF 四方一致，E5）
```go
func() error {
    c.Body = bytes.NewBuffer([]byte(stream))                     // 0xd2d2ab-0xd2d32c（newobject bytes.Buffer 类型@0x100a7e0，存 c+0x98）
    resp, err := c.request(ctx, "")                              // 0xd2d350：RAX=c, RBX/RCX=ctx iface, RDI/RSI=0（stream 实参为空串→request 内 stream 查询参数分支不可达；DWARF 原型 request(c, ctx, stream string)）
    if err != nil {                                              // 0xd2d365 TEST RBX
        if strings.Index(err.Error(), "context canceled") == -1 { // err.Error() itab.fun[0] @0xd2d692；Index("context canceled"@0x10fde88,16) @0xd2d6a0
            return err                                          // 0xd2d715
        }
        return &backoff.PermanentError{Err: err}                // 0xd2d6aa：newobject(backoff.PermanentError 类型@0xfc8120)，itab@0x1af7740，backoff 停止重试
    }
    if c.ResponseValidator != nil {                             // [c+0x50] funcval 判空 @0xd2d37b-0xd2d383
        if err := c.ResponseValidator(c, resp); err != nil {    // CALL RSI @0xd2d55a（funcval 解引用；实参 RAX=c, RBX=resp，RCX 为陈旧值）
            return err                                          // 0xd2d65d（TEST RAX 判 error tab @0xd2d560）
        }
    } else if resp.StatusCode != 200 {                          // [resp+0x10] CMP 0xc8 @0xd2d389
        defer resp.Body.Close()                                 // 闭包 func1.1@0xd2d920 捕获 Body iface（[rsp+0x108] +0/+8/+0x10 @0xd2d3b6-0xd2d3cd）
        body, err := io.ReadAll(resp.Body)                      // convI2I(io.Reader 类型@0xfa5aa0) @0xd2d3d5→ReadAll @0xd2d417
        if err != nil { return err }                            // 0xd2d431（先跑 defer @0xd2d451）
        return fmt.Errorf("could not connect to stream: %s %s", // 格式串 0x1116cd4/0x22 @0xd2d4e5-0xd2d501
            http.StatusText(resp.StatusCode), string(body))     // StatusText @0xd2d482；slicebytetostring @0xd2d4c4；先跑 defer @0xd2d536
    }
    defer resp.Body.Close()                                     // 闭包 func1.2@0xd2d8c0（[rsp+0xf0] @0xd2d578-0xd2d5a4）
    eventStream := NewEventStreamReader(resp.Body, c.maxBufferSize) // convI2I 后 NewEventStreamReader @0xd2d5d8/0xd2d5f7（实参 reader iface + [c+0x80]）
    eventChan, errorChan := c.startReadLoop(eventStream)        // @0xd2d607 → (RAX=eventChan, RBX=errorChan)
    podIp := []byte(resp.Header.Get("infer_pod_ip"))            // MIMEHeader.Get(resp.Header@0x38, "infer_pod_ip"@0x10f9dd1,12) @0xd2d61c-0xd2d634；stringtoslicebyte @0xd2d641
    for {                                                       // 0xd2d754
        select {                                                // selectgo @0xd2d7d7（2 recv case：scase[0]=eventChan elem=&[rsp+0xc8]、scase[1]=errorChan elem=&err@[rsp+0xe0]；block=true）
        case err := <-errorChan:                                // chosen!=0 → 0xd2d83d
            return err                                          // 先跑 defer func1.2 @0xd2d86d（CALL RAX）
        case msg := <-eventChan:                                // chosen==0 → 0xd2d7e5，msg=[rsp+0xc8]
            msg.Comment = podIp                                 // [msg+0x78]=array、[+0x80]=len、[+0x88]=cap（Event.Comment []uint8 @120，DWARF 0x779ae=[]uint8 24B）
            handler(msg)                                        // CALL RCX @0xd2d752（handler=[rsp+0x88]=闭包捕获 +0x30；同步调用，非 go handler）
        }
    }
}
```
- resp（*net/http.Response）字段偏移：StatusCode@0x10（asm `CMP [RAX+0x10],0xc8`）、Header map@0x38（MIMEHeader.Get 实参）、Body io.ReadCloser@0x40/0x48（tab/data，convI2I→io.Reader）。
- 闭包捕获布局（SubscribeWithContext 构造）：+0 code=0xd2d240、+8 c、+0x10/+0x18 stream.ptr/len（→ Body 缓冲初始化）、+0x20/+0x28 ctx iface、+0x30 handler；func1 入口经 RDX 取捕获。
- defer 标志位 [rsp+0x37]：0/1/2 三态跟踪（非 200 分支=1、读循环前=2、各 return 点清零后手动跑 defer 闭包）——Go deferproc/open-defer 编码，两个 Close defer 均为"记录+出口执行"形态。

## 协议语义（SSE 生命周期角色）
单轮连接尝试 + 事件分发（生命周期第 3 步，backoff.RetryNotify 的 operation）：
1. 以 stream 名为请求体（`c.Body=bytes.NewBuffer([]byte(stream))`）发 HTTP 请求：request(c, ctx, stream="")——stream 名经 c.Body 进请求体而非 URL 查询参数（request 内 `stream != ""` 分支从本调用点不可达，fork 特有；配合上游没有的 request(ctx, stream) 双参形态）。
2. 错误分类：`context canceled` 字面子串 → 包成 backoff.PermanentError **终止重试**（ctx 取消=永久错误，E4 上游同构）；其余错误原样返回继续重试。
3. 响应校验三选一：ResponseValidator（用户注入 funcval，见未决）/StatusCode==200/非 200 时读 body 并报 `could not connect to stream: %s %s`。
4. 成功后：resp.Body 包成 EventStreamReader（maxBufferSize 上限）→ startReadLoop 派生 eventChan/errorChan → select 双路循环：错误通道返回（触发上层 backoff 重连），事件通道将 `infer_pod_ip` 响应头写入 msg.Comment 后**同步**调用 handler。
5. fork 特有：`infer_pod_ip` 响应头提取 + 写入 Event.Comment（上游无此逻辑；Event.Comment 类型为 []uint8——上游同名字段为 string，E4 差异）。

## 并发面
- 本闭包运行于 RetryNotify 所在 goroutine（订阅调用方 goroutine）；真正的读循环 goroutine 由 startReadLoop→newproc 派生（见 FUNC-0xd2d980），本函数经 eventChan/errorChan 两 channel 与其通信（channel 操作 selectgo，无锁竞争）。
- handler(msg) 同步调用：handler 内部阻塞会阻塞整个重试循环与事件消费——静态上 handler 若再起 goroutine 则由调用方 batches 责任；本函数无直接 goroutine 派生（newproc 不在出边）。
- **P10 候选（静态竞争嫌疑，沿 B12/B13 先例标注）**：msg.Comment 的写入（读循环 goroutine 经 eventChan 交付 msg 所有权后）由本函数写、handler 读——事件对象所有权经 channel 交接，无共享写，**不构成竞争**；但 c.Body（+0x98）每轮重试重写、c.subscribed 等字段跨 goroutine 无锁访问的完整竞争面需组 b/c（readLoop/processEvent/server 侧）汇总后统一评定，本报告暂按"channel 交接所有权=无竞争"记录，跨函数汇总留待批次收口（见未决 2）。

## 未决项
1. ResponseValidator 调用契约：DWARF 类型 `func(*Client, *http.Response, *error)`（void 返回、error 经 *error 写出，DIE 0x172e90 三形参），但调用点实况 RAX=c、RBX=resp、RCX=陈旧值且调用后按 RAX=error tab 判空（0xd2d560）——机器契约与 DWARF 契约不完全对齐；且 openai/so_model_repo 两个 GetResult 全函数扫描（0xd340c0-0xd361e0、0xd4f680-0xd50ba0）均无对 c+0x50 的指针写入（仅 `movq $0x3,0x50(%rax)` 非相关 store），opts 6 元素（POST method/4×header/body buffer）无一设置 validator → **本二进制内 validator 分支为运行期死分支**（推断 B：全仓库无写入者命题待 P07/P08 全局复核）。
2. 静态竞争嫌疑的跨函数统一评定（c.subscribed/c.Body/Event 所有权链）需组 b（server）+组 c（stream/event）完成后收口；本函数单独看无直接竞争。
3. 上游逐行 diff 未做（E4 按特征匹配 B 级）：PermanentError 包装、"could not connect to stream: %s %s" 格式串与上游 v2 相同（特征匹配），infer_pod_ip/Comment []uint8 为本地差异。
