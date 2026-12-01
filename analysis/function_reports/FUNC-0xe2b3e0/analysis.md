# FUNC-0xe2b3e0 — `app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain.func1`（出站打点过滤器闭包，goroutine 派发）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func1(.context *struct{F uintptr; X0 httplib.Filter; X1 *PrometheusBuilder}, ctx context.Context, req *BeegoHTTPRequest) (*http.Response, error)`（闭包；Golang source prometheus.go:25；三参透传 RAX/RBX/RCX=ctx.tab/ctx.data/req） |
| 源位 | /go/src/app/internal/pkg/httplib_filter/prometheus.go:25（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS（手写闭包体） |
| 指令数 | 90（entry 0xe2b3e0，排他端 0xe2b585，body 421B；asm 头部标签 body_end(excl)=0xe2b584 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 448B（function_master.function_size 口径），含对齐填充 27B） |
| 入边 | DB CALL_DIRECT 入边=0；唯一引用 = FUNC-0xd257c0（-fm 包装）@0xd257f1-0xd257f8 `LEA RCX,[0xe2b3e0]` 装入闭包 F 字段；调用经 FilterChains funcval 间接（beego 请求期） |
| 出边 | 8 条 DETERMINED：time.Now(0x4d8300) ×2 @0xe2b420/0xe2b465、runtime.newobject(0x412380) @0xe2b480、runtime.gcWriteBarrier1(0x473ca0) ×2 @0xe2b4a0/0xe2b4d3、runtime.gcWriteBarrier3(0x473ce0) @0xe2b513、runtime.newproc(0x448540) @0xe2b541、runtime.morestack(0x471d40) @0xe2b56a；间接 1 条：`CALL RSI` @0xe2b454（[[X0]] = next funcval 调用） |

## 语义（伪源码重建；反汇编+反编译+闭包类型直读三方一致，E5）
闭包捕获（类型 0x1061580 的前驱 0x10034c0 由 -fm 装配；X0=next 单字 func 值、X1=builder）：
```go
// prometheus.go:25
func (b *PrometheusBuilder) FilterChain(next httplib.Filter) httplib.Filter {
    return func(ctx context.Context, req *BeegoHTTPRequest) (*http.Response, error) {
        startTime := time.Now()                        // 0xe2b420 CALL time.Now（wall/ext/loc 三字 → [RSP+0x30]/[RSP+0x28]/[RSP+0x68]）
        resp, err := next(ctx, req)                    // 0xe2b434 MOV RDX,[RSP+0x40]（X0）；0xe2b439 MOV RSI,[RDX]（[[X0]]=next.fn）；0xe2b454 CALL RSI
                                                       // 实参 RAX/RBX/RCX = 入口三参原样透传（[RSP+0x80]/[RSP+0x88]/[RSP+0x90]）；结果 RAX/RBX/RCX = resp/err.tab/err.data
        endTime := time.Now()                          // 0xe2b465 CALL time.Now（→ [RSP+0x20]/[RSP+0x18]/[RSP+0x58]）
        go func() {                                    // 闭包类型 0x1061580（80B，E5 直读：{F uintptr; X0 *PrometheusBuilder; X1 time.Time; X2 time.Time; X3 *BeegoHTTPRequest; X4 *http.Response}）
                                                       // 0xe2b479 LEA RAX,[0x1061580] + 0xe2b480 CALL newobject
            b.report(startTime, endTime, req, resp)    // F=0xe2b5a0（func1.1）@0xe2b485-0xe2b48c；X0=builder@+8 @0xe2b4ad；X1=t0@+0x10..0x20 @0xe2b4b1-0xe2b4e0；X2=t1@+0x28..0x38 @0xe2b4e4-0xe2b535；X3=req@+0x40 @0xe2b539；X4=resp@+0x48 @0xe2b53d
        }()                                            // 0xe2b541 CALL runtime.newproc（goroutine 派发，funcval=RAX）
        return resp, err                               // 0xe2b546-0xe2b550（RAX/RBX/RCX 恢复返回）
    }
}
```
- 语义：出站请求过滤器——透传执行 next(ctx, req) 并计时，**异步**（go）上报 QPS/时延打点（report 归 B14 FUNC-0xd1d860），立即返回上游结果；打点失败不影响主链路（goroutine 隔离 + report 内部吞错）。
- time.Time 以三字（wall/ext/loc）进闭包；resp 闭包捕获仅第一字（*http.Response 指针），err 不捕获（report 签名无 err——B14 报告一致）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| t0 采集 | 0xe2b420 CALL time.Now；存槽 0xe2b425-0xe2b42f |
| next 透传调用 | 0xe2b439 `MOV RSI,[RDX]`；0xe2b454 `CALL RSI`（参 RAX/RBX/RCX 透传 0xe2b43c-0xe2b44c） |
| t1 采集 | 0xe2b465 CALL time.Now |
| 打点闭包 | 0xe2b479 `LEA RAX,[0x1061580]`（E5 80B 字段表）；0xe2b480 CALL newobject；F=0xe2b5a0 @0xe2b485-0xe2b48c；10 字装配 @0xe2b4ad-0xe2b53d |
| goroutine 派发 | 0xe2b541 CALL 0x448540（newproc） |
| 返回 | 0xe2b546-0xe2b55a |

## 端点/协议语义
不适用（过滤器包装层；上报目标见 B14 FUNC-0xd1d860——go-lego prometheus.Wrapper CounterVec）。

## 并发面（Go 专项）
- **goroutine 派发 1 处**（newproc @0xe2b541）：打点闭包异步执行；闭包 80B 捕获 builder/两时间/req/resp 共 10 字，逃逸堆分配（newobject 直证）。req/resp 由闭包与调用方共享（resp 在 goroutine 与返回值间只读共享——写只发生于上游），无锁；GC 写屏障覆盖装配段。

## 未决问题
1. 上游调用链（哪些 FilterChains 装配了本过滤器）见各装配方报告（B14/B19 + 本组三 repo）——本报告不跨函数概括。

## 证据分级
E1 DWARF（prometheus.go:25、闭包签名）；E2 asm/伪代码逐坐标；E3 DB 出边 + -fm 引用边 + newproc 间接边；E5 ELF 直读（闭包类型 0x1061580 name/80B/字段名逐字）。
