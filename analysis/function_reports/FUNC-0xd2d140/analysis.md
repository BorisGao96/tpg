# FUNC-0xd2d140 — `(*Client).SubscribeWithContext`（订阅入口：backoff 重试包装）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *Client) SubscribeWithContext(ctx context.Context, stream string, handler func(*Event)) error`（DWARF 原型：`Client * c, context.Context ctx, string stream, func(*app/pkg/r3labs/sse.Event) * * handler, error ~r0`；Golang stacktrace `func (*Client) SubscribeWithContext(8, struct? {8, 8}, struct? {8, 8}, 8)`；handler 单字参数，func 值口径） |
| 源位 | client.go:105（DWARF decl_line 105） |
| 指令数 | 54（entry 0xd2d140，排他端 0xd2d23a=末条 JMP 0xd2d235(5B) 推导，body 250B；asm 头部标签 0xd2d239 为导出器含端值偏小 1；pclntab 槽位 256B 含对齐填充，三口径并存） |
| 入边 | 2 条 CALL_DIRECT：FUNC-0xd340c0（openai_model_repo）@0xd3540b；FUNC-0xd4f680（so_model_repo）@0xd503b5 |
| 出边 | CALL_DIRECT：backoff.RetryNotify ×2（0xd2d1c0 空策略分支/0xd2d1e9 显式策略分支→0xd2c960）、backoff.NewExponentialBackOff（0xd2d1cc→0xd2c300）、morestack_noctxt（0xd2d212）；无间接调用 |

## 语义（伪源码重建；asm+伪代码一致，E2/DWARF 交叉 E5）
```go
func (c *Client) SubscribeWithContext(ctx context.Context, stream string, handler func(*Event)) error {
    operation := func() error {                       // 栈上闭包 56B @rsp+0x20：+0x00 code=0xd2d240(=SubscribeWithContext.func1)
        return c.connect(ctx, stream, handler)        //   +0x08 c @0xd2d188、+0x10/+0x18 ctx.tab/data @0xd2d19c/0xd2d1a1 前
    }                                                 //   +0x20/+0x28 stream.ptr/len @0xd2d192/0xd2d18d、+0x30 handler @0xd2d1a1
    if c.ReconnectStrategy.tab == nil {               // [c+0x18] iface tab 判空 @0xd2d1a8-0xd2d1ad
        eb := backoff.NewExponentialBackOff()         // @0xd2d1cc
        return backoff.RetryNotify(operation,         // @0xd2d1e9；itab ExponentialBackOff→BackOff=0x1afb7c0（静态）@0xd2d1da
            eb, c.ReconnectNotify)                    // notify 单字 funcval=[c+0x48] @0xd2d1d6
    }
    return backoff.RetryNotify(operation,             // @0xd2d1c0
        c.ReconnectStrategy, c.ReconnectNotify)       // iface{[c+0x18]tab @0xd2d1a6, [c+0x20]data @0xd2d1af}；notify=[c+0x48] @0xd2d1b3
}
```
- 寄存器实参映射（ABIInternal）：RAX=c、RBX/RCX=ctx iface、RDI/RSI=stream.ptr/len、R8=handler；闭包字段按序捕获全部 4 个参数。
- `backoff.BackOff` 为 runtime.iface（DWARF 0x79ee3，2 字）；`backoff.Notify` 为 subroutine_type byte_size 8（DWARF 0x17299c，func 值 1 字）——决定两分支分别传 RBX+RCX 双字 / RDI 单字。
- 与上游 v2 差异：上游 nil 时 `c.ReconnectStrategy = &backoff.ExponentialBackOff{}` 持久写回字段；本分支 new 后仅作局部 iface 直传 RetryNotify，**不写回 c.ReconnectStrategy**（asm 0xd2d1cc-0xd2d1e9 无任何 [c+0x18] 存储，E2 直证）。

## 协议语义（SSE 生命周期角色）
订阅入口（生命周期第 2 步）：把"建立连接+读事件"的整个动作包成 operation 闭包，交 cenkalti/backoff.v1（DEP-076）RetryNotify 做无限重试驱动；连接失败/断开时按指数退避（默认）或用户注入的 ReconnectStrategy 重复执行 func1（func1 内部每轮调 request→startReadLoop，见对应报告）。本函数本身在调用方 goroutine 同步执行（RetryNotify 是阻塞循环），重试期间的 goroutine 由 func1 派生。

## 并发面
本函数无 goroutine/锁/defer；并发安全依赖 RetryNotify 的同步性。读 c.ReconnectStrategy/ReconnectNotify（+0x18/+0x20/+0x48）无锁——若多 goroutine 并发对同一 Client 订阅或运行期修改策略字段则存在无同步读；当前调用方（openai/so_model_repo 各 1 处）为服务装配期一次性调用，静态证据下无实际并发写者，不作 P10 登记。闭包捕获值均在构造期拷贝，无逃逸竞争面。

## 未决项
1. handler 形参 DWARF 渲染为 `func(*Event) *`（尾随 `*` 与 `~r0` 分隔歧义）；单字传参支持 func 值与 *func 二解，以 func1 对 +0x30 槽位的用法终判（见 FUNC-0xd2d240 报告）。
2. 空 stream/nil handler 等参数校验不在本函数（透传给 func1），校验行为随 func1 分析记录。
