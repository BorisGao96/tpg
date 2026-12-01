# FUNC-0xe2b5a0 — `...httplib_filter.(*PrometheusBuilder).FilterChain.func1.1`（异步打点闭包体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func1.1(.context *struct{F uintptr; X0 *PrometheusBuilder; X1/X2 time.Time; X3 *BeegoHTTPRequest; X4 *http.Response})`（闭包；prometheus.go:34） |
| 源位 | /go/src/app/internal/pkg/httplib_filter/prometheus.go:34（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS（手写闭包体） |
| 指令数 | 29（entry 0xe2b5a0，排他端 0xe2b603，body 99B；asm 头部标签 body_end(excl)=0xe2b602 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 128B（function_master.function_size 口径），含对齐填充 29B） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用 = FUNC-0xe2b3e0 @0xe2b485-0xe2b48c `LEA RCX,[0xe2b5a0]` 装入打点闭包 F 字段；执行经 runtime.newproc goroutine 间接 |
| 出边 | 2 条 DETERMINED：app/internal/pkg/httplib_filter.(*PrometheusBuilder).report(0xd1d860) @0xe2b5e0、runtime.morestack(0x471d40) @0xe2b5eb |

## 语义（伪源码重建；反汇编+闭包类型直读一致，E5）
```go
// prometheus.go:34
func1.1(closure RDX) {
    // panic argp 重校准（开放编码 defer 前导形态）0xe2b5ae-0xe2b5b5 / 0xe2b5f2-0xe2b5fd
    b    := closure.X0        // 0xe2b5b7 MOV RAX,[RDX+8]
    t0   := closure.X1        // 0xe2b5bb/0xe2b5bf/0xe2b5c3：wall/ext/loc ← [RDX+0x10]/[+0x18]/[+0x20]
    t1   := closure.X2        // 0xe2b5c7/0xe2b5cb/0xe2b5cf：← [RDX+0x28]/[+0x30]/[+0x38]
    req  := closure.X3        // 0xe2b5d3 MOV R10,[RDX+0x40]
    resp := closure.X4        // 0xe2b5d7 MOV R11,[RDX+0x48]
    b.report(t0, t1, req, resp)   // 0xe2b5e0 CALL 0xd1d860（B14 FUNC-0xd1d860：go-lego prom QpsCountLog/LatencyLog 打点）
}
```
- 语义：goroutine 体——单次调用 report（prometheus.go:40，170 指令，B14 已归档），形参排布与 B14 报告签名逐寄存器吻合（RAX=builder、RBX/RCX/RDI=t0 三字、RSI/R8/R9=t1 三字、R10=req、R11=resp）。
- 与 FUNC-0xd44240（robot SendMessage.func1）同为"argp 重校准 + 间接/直呼"的 defer/goroutine 闭包形态，逐指令独立核对。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 捕获装载 | 0xe2b5b7-0xe2b5d7（10 字，与 0x1061580 字段表偏移逐一对齐，E5） |
| report 调用 | 0xe2b5e0 `CALL 0x00d1d860` |
| argp 重校准 | 0xe2b5ae TEST R12；0xe2b5f2-0xe2b5fd |
| 栈扩容 | 0xe2b5a0-0xe2b5a4 前导；0xe2b5eb CALL morestack |

## 端点/协议语义
不适用（打点转发；目标见 B14 FUNC-0xd1d860）。

## 并发面（Go 专项）
- 以独立 goroutine 执行（FUNC-0xe2b3e0 newproc 派发）；无锁无 channel；report 内部 zap/prom 写共享单例（Wrapper）由其内部契约保证（B14 报告口径）。

## 未决问题
1. 无（B14 report 报告承担下游语义；本件为装配/调用接力层）。

## 证据分级
E1 DWARF（prometheus.go:34）；E2 asm/伪代码逐坐标；E3 DB 出边（report+morestack）+ func1 引用边；E5 闭包类型 0x1061580 字段偏移逐字直读。
