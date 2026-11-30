# FUNC-0xd2ddc0 — `(*Client).request`（HTTP 请求构造与执行）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *Client) request(ctx context.Context, stream string) (*http.Response, error)`（DWARF 原型：`Client * c, context.Context ctx, string stream, Response * ~r0, error ~r1`） |
| 源位 | client.go:320（DWARF decl_line 320） |
| 指令数 | 394（entry 0xd2ddc0，排他端 0xd2e594=末条 JMP 0xd2e58f(5B) 推导，body 2004B；asm 头部标签 0xd2e593 含端口径偏小 1；pclntab 槽位 2016B 含对齐填充，三口径并存） |
| 入边 | 1 条 CALL_DIRECT：FUNC-0xd2d240（SubscribeWithContext.func1）@0xd2d350（实参 RAX=c、RBX/RCX=ctx、RDI/RSI=0 即 stream=""） |
| 出边 | CALL_DIRECT 39 条：net/http.NewRequestWithContext（0xd2de48→0x7a0980）、runtime.newobject ×8、runtime.wbMove（0xd2dea0）、duffcopy/duffzero（0xd2deca/0xd2e3ef）、net/url.(*URL).Query（0xd2df30）、mapassign_faststr ×5、growslice（0xd2df80）、url.Values.Encode（0xd2e003）、textproto.CanonicalMIMEHeaderKey ×4、slicebytetostring、mapiterinit/mapiternext、net/http.(*Client).do（0xd2e536→0x761960）、gopanic（0xd2e552）、gcWriteBarrier2 ×11、morestack_noctxt；无间接调用边 |

## 语义（伪源码重建；asm+伪代码+ELF 字符串直读三方一致，E5）
```go
func (c *Client) request(ctx context.Context, stream string) (*http.Response, error) {
    // context.Background() 内联为常量：itab 0x1b007b0（backgroundCtx）+ &runtime.zerobase(0x2298dc0) @0xd2de2a-0xd2de38
    req, err := http.NewRequestWithContext(context.Background(), c.Method, c.URL, c.Body)
    //                                                   ↑RCX/RDI=c+0xa0/a8  ↑RSI/R8=c+0x60/0x68  ↑R9/R10=itab 0x1af6aa0(bytes.Buffer→io.Reader), c+0x98
    if err != nil { return nil, err }                        // 0xd2de4d→0xd2e40e（resp=nil）
    if ctx == nil { panic("nil context") }                   // [rsp+0xd8] ctx.tab 判空 @0xd2de57-0xd2de63 → gopanic("nil context" 静态串头@0x1af1520→0x10f8bcc) @0xd2e544-0xd2e552
    r2 := new(http.Request); *r2 = *req; r2.ctx = ctx        // WithContext 内联：newobject(Request 0x10b9180) @0xd2de6e；Method.ptr 手工拷 @0xd2deaf-0xd2deb2；余量 wbMove+duffcopy @0xd2dea0/0xd2deca；req2.ctx=[req2+0xe8]/[+0xf0]=ctx @0xd2dedb/0xd2df10
    if stream != "" {                                        // [rsp+0x180] @0xd2df20（当前唯一调用方传 ""，分支不可达）
        q := r2.URL.Query()                                  // 0xd2df30
        q["stream"] = append(q["stream"], stream)            // mapassign("stream"@0x10efff2/6) @0xd2df51 + growslice @0xd2df80
        r2.URL.RawQuery = q.Encode()                         // Encode @0xd2e003 → URL.RawQuery(+0x60/+0x68) @0xd2e011/0xd2e030
    }
    r2.Header.Set("Cache-Control", "no-cache")               // Canonical("Cache-Control"@0x10facc1/0xd) @0xd2e050 + [1]string{"no-cache"@0x10f54a7/8} @0xd2e076 + mapassign @0xd2e0a4
    r2.Header.Set("Accept", "text/event-stream")             // ("Accept"@0x10f255a/6；"text/event-stream"@0x10ff5cc/0x11) @0xd2e104-0xd2e160
    r2.Header.Set("Connection", "keep-alive")                // ("Connection"@0x10f7a3e/0xa；"keep-alive"@0x10f7ade/0xa) @0xd2e1c0-0xd2e214
    if v, ok := c.LastEventID.Load().([]uint8); ok && v != nil {  // Load：[c+0x70] tab/哨兵/[]uint8 rtype 0xf293e0 检查 @0xd2e263-0xd2e2b3；v.ptr!=nil @0xd2e2e0
        r2.Header.Set("Last-Event-ID", string(v))            // slicebytetostring @0xd2e302 + ("Last-Event-ID"@0x10faf72/0xd) @0xd2e320 + mapassign @0xd2e38b
    }
    for k, v := range c.Headers {                            // mapiterinit(c.Headers@c+0x40, hiter 96B duffzero) @0xd2e3d5-0xd2e407
        r2.Header.Set(k, v)                                  // Canonical(k) @0xd2e46c + newobject([1]string) + mapassign @0xd2e4d7；mapiternext @0xd2e424
    }
    return c.Connection.Do(r2)                               // [c+0x58].Do(req2) @0xd2e536→0x761960
}
```
- http.Request 字段偏移（asm 直证）：URL@0x10、Header map@0x38、ctx iface@0xe8/0xf0；url.URL.RawQuery string@0x60。
- 8 个字符串常量全部 ELF 直读核对（stream/Cache-Control/no-cache/Accept/text-event-stream/Connection/keep-alive/Last-Event-ID + panic 串 "nil context"@0x10f8bcc/11）。

## 协议语义（SSE 生命周期角色）
单轮 HTTP 请求执行（生命周期第 3.5 步，func1 每次重试调用一次）：以 `context.Background()` 起底再被传入 ctx 覆盖（WithContext 语义，取消传播由 ctx 决定）；方法/URL/Body 取 Client 字段（Method 默认 GET 或 option 注入、Body=stream 字节缓冲）；固定三个 SSE 必需头 + 重连续传头 `Last-Event-ID`（自 readLoop 维护的 atomic LastEventID，实现断线续传）+ 用户自定义 Headers（规范化键名后逐一 Set）；最后交给 `c.Connection`（可被调用方替换为自定义 transport 的 http.Client，见 openai_model_repo 注入 modelTransport）执行。执行结果（resp/err）回 func1 做 200/validator/错误分类判定。

## 并发面
无 goroutine/锁/channel；在 func1 所在 goroutine（RetryNotify 循环）同步执行。`c.LastEventID.Load()` 与读循环 goroutine 的 `Store()` 构成跨 goroutine 访问，但为 sync/atomic.Value（原子，含 firstStoreInProgress 哨兵检查）——无竞争。`c.Headers`/`c.Body` 假定订阅后不变（构造期写入+每轮重试重写 Body，同一 goroutine）——无静态竞争。ctx 若被调用方并发取消（context.Done）则取消信号经 request context 传播到 Do，属 net/http 内部同步。

## 未决项
1. stream 查询参数分支当前不可达（唯一调用方 func1 传 ""）；若上游仓库存在其它 request 调用点（如 server 侧或未注册函数）则需回填——组 b/c 完成后核对 MOD-038 内 request 入边全集。
2. ctx 参数当前来自 func1 捕获的 SubscribeWithContext 实参（openai/so 传入值待调用方批次确认）。
