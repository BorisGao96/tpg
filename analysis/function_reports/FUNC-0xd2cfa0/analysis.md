# FUNC-0xd2cfa0 — `app/pkg/r3labs/sse.NewClient`（SSE 客户端构造器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func NewClient(url string, opts []func(*Client)) *Client`（DWARF 原型：`string url, []func(*app/pkg/r3labs/sse.Client) opts, app/pkg/r3labs/sse.Client * ~r0`；Golang stacktrace `func app/pkg/r3labs/sse.NewClient(struct? {8, 8}, struct? {8, 8, 8})`；opts 变参/切片二形态 DWARF 不区分，按切片口径记录） |
| 源位 | client.go:82（DWARF decl_line 82） |
| 指令数 | 90（entry 0xd2cfa0，排他端 0xd2d135=末条 JMP 0xd2d130(5B) 推导，body 405B；asm 头部标签值 0xd2d134 为导出器 getMaxAddress() 含端口径，偏小 1；master pclntab 槽位 416B=entry..next entry 含对齐填充，三口径并存） |
| 入边 | 2 条 CALL_DIRECT：FUNC-0xd340c0（app/internal/web/repository/api_repo/openai_model_repo）@0xd34797；FUNC-0xd4f680（so_model_repo）@0xd4ff60（DB call_graph_determined v1.2） |
| 出边 | 8 条 CALL_DIRECT：runtime.makemap_small ×2（0xd2cfc6/0xd2cfd0）、runtime.newobject ×2（0xd2cfe1/0xd2d020）、runtime.gcWriteBarrier1 ×2（0xd2d000/0xd2d0a9）、runtime.gcWriteBarrier6 ×1（0xd2d040）、runtime.morestack_noctxt ×1（0xd2d112）；另 1 条间接 CALL RSI @0xd2d0d7（opts 元素 funcval 解引用） |

## 语义（伪源码重建；asm+伪代码+ELF 数据直读三方一致，E5）
```go
func NewClient(url string, opts ...func(*Client)) *Client {
    headers := make(map[string]string)                          // makemap_small @0xd2cfc6
    subscribed := make(map[chan *Event]chan struct{})           // makemap_small @0xd2cfd0
    c := new(Client)                                            // newobject(类型描述符 0x10af440, 176B) @0xd2cfe1
    c.URL.str, c.URL.len = url.ptr, url.len                     // [c+0x60]=url.ptr（gcWriteBarrier1 @0xd2d000）, [c+0x68]=url.len @0xd2cfeb
    c.Connection = new(net/http.Client)                         // newobject(类型描述符 0x103e120, 48B) @0xd2d020 → [c+0x58] @0xd2d077（gcWriteBarrier6 @0xd2d040）
    c.Headers = headers                                         // @0xd2d07b
    c.subscribed = subscribed                                   // @0xd2d07f
    c.maxBufferSize = 0x40000000                                // @0xd2d083，1<<30=1073741824（默认缓冲上限 1GiB）
    c.Method = "GET"                                            // [c+0xa0]=0x10e9364（"GET"，ELF .rodata 直读核对）、[c+0xa8]=3 @0xd2d0b1-0xd2d08e；指针存储经 gcWriteBarrier1 @0xd2d0a9
    for _, opt := range opts {                                  // 循环头 0xd2d0e6（RDI=opts.len 上界，RAX 计数 @0xd2d0de）
        opt(c)                                                  // RDX=opts.ptr[AX*8] @0xd2d0cd → RSI=funcval.codeptr @0xd2d0d1 → CALL RSI @0xd2d0d7（函数值动态调用）
    }
    return c                                                    // RAX=RCX @0xd2d0f0
}
```
- 栈增长检查：入口 `CMP RSP,[R14+0x10]`/`JBE 0xd2d0f9` → morestack_noctxt 后 JMP 回 0xd2cfa0（Go ABIInternal 协程栈模型）。
- 三个指针字段写入均带 gcWriteBarrier 保护（[0x22995e0] 为 runtime.writeBarrier 标志位全局，0 时跳过栅栏调用）。

## Client 结构布局（DWARF @0x172b8b，176B，本函数写入项加粗）
| 偏移 | 字段 | 类型 |
|---|---|---|
| 0x00 | Retry | time.Time |
| 0x18 | ReconnectStrategy | gopkg.in/cenkalti/backoff%2ev1.BackOff（DEP-076 v1.1.0） |
| 0x28 | disconnectcb | ConnCallback = func(*Client) |
| 0x30 | connectedcb | ConnCallback = func(*Client) |
| 0x38 | subscribed | map[chan *Event]chan struct{} |
| 0x40 | Headers | map[string]string |
| 0x48 | ReconnectNotify | backoff.Notify = func(error, time.Duration) |
| 0x50 | ResponseValidator | app/pkg/r3labs/sse.ResponseValidator（接口） |
| 0x58 | Connection | *net/http.Client（new 出 48B 默认实例） |
| 0x60 | URL | string |
| 0x70 | LastEventID | string |
| 0x80 | maxBufferSize | int = 0x40000000 |
| 0x88 | mu | sync.Mutex |
| 0x90 | EncodingBase64 | bool |
| 0x91 | Connected | bool |
| 0x98 | Body | *bytes.Buffer |
| 0xa0 | Method | string = "GET" |

## 协议语义（SSE 生命周期角色）
客户端对象构造（生命周期起点）：分配 176B Client、初始化空 Headers/subscribed 表、默认 `net/http.Client`、`Method="GET"`、`maxBufferSize=1GiB`，再应用调用方 option 函数列表（自定义 header/回调/重连策略由此注入）。不发起网络请求；连接由 SubscribeWithContext.func1（FUNC-0xd2d240）→ request（FUNC-0xd2ddc0）执行。构造器不入 goroutine，无锁操作（mu 未触碰）。

## 并发面
无 goroutine 启动、无锁、无 defer。两个 map（Headers/subscribed）在此构造后将被读循环/发布路径并发读写：subscribed 以 map 为订阅登记介质且后续有 mu 保护写（见 SubscribeWithContext 族），本函数构造期单线程写入，无静态竞争。间接调用仅 option 函数（调用方传入，构造期同步执行）。

## 溯源（E4）
包路径 `app/pkg/r3labs/sse` 保留上游 `github.com/r3labs/sse` 命名（vendored-fork 落位业务树，MOD-038 已登记）；结构形状（subscribed map[chan *Event]chan struct{}、maxBufferSize、EncodingBase64/Connected/Method、ReconnectStrategy/ReconnectNotify 用 cenkalti/backoff.v1=DEP-076、ResponseValidator 接口）与上游 v2 系列特征一致（推断 B，未做上游逐行 diff）；本地差异：新增首字段 `Retry time.Time`，连接回调为非导出 `disconnectcb/connectedcb`（上游对应导出命名 OnConnected/OnDisconnect，推断 B）。E4 溯源素材：`app/pkg/r3labs/sse.NewClient`。

## 未决项
1. opts 变参/普通切片二形态 DWARF 不区分（不影响语义）；两个调用方（openai/so_model_repo）实际传入的 option 组合属调用方批次范围。
2. 上游对应版本号未做逐特征比对（E4 现为 v2 系列特征匹配，置信 B）；可在 P04+ 依赖升级验证时补 A。
