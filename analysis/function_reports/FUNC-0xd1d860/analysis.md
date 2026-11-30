# FUNC-0xd1d860 — `(*PrometheusBuilder).report`（出站 HTTP prom 打点）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (builder *PrometheusBuilder) report(startTime, endTime time.Time, req *beegohttplib.BeegoHTTPRequest, resp *net/http.Response)`（DWARF 原型；未导出方法，prometheus.go:40） |
| 源位 | prometheus.go:40（DWARF） |
| 指令数 | 170（entry 0xd1d860，body_end(excl) 0xd1dc68，body 1032B=0xd1dc68−0xd1d860；master pclntab 槽位 1056B，两口径并存。B14-R1 勘误：初稿误写 1036B） |
| 调用方 | FilterChain.func1.1 @0xe2b5e0（DB 入边=1；该闭包体=单次 report 调用，属 httplib_filter 出站过滤器链，请求完成后触发） |
| 出边 | 10 条 CALL_DIRECT：go-lego prom QpsCountLog/LatencyLog、zap.S×2、SugaredLogger.Error×2、time.Time.Sub、runtime.convT、runtime.convTstring、morestack |

## 语义（伪源码重建；E2+E5）
```go
type PrometheusBuilder struct {   // 32B，DWARF @0x16ed8a
    Api    string   // +0
    Module string   // +16
}

func (b *PrometheusBuilder) report(startTime, endTime time.Time, req *BeegoHTTPRequest, resp *http.Response) {
    var status int
    if resp != nil { status = resp.StatusCode } else { status = -1 }   // resp+0x10 @0xd1d8b1-0xd1d8bc
    method := req.Request.Method                                       // req+0x10→*http.Request；Method@0 @0xd1d8cb-0xd1d8da

    qps := prometheus.QPSRecord{Times: 1.0, Api: b.Api, Module: b.Module, Method: method} // 栈上构造 @0x110..0x14f
    if err := prometheus.Wrapper.QpsCountLog(1.0, b.Api, b.Module, method, status, ...); err != nil {
        zap.S().Error("record prometheus QPS error: ", err, qps)       // 0xd1d9ac 起；convT 装箱 QPSRecord(64B)
    }

    latency := endTime.Sub(startTime)                                  // 0xd1da89 time.Time.Sub
    if err := prometheus.Wrapper.LatencyLog(latency, b.Api, b.Module, method, ...); err != nil {
        zap.S().Error("record prometheus latency error: ", err, b.Api) // 0xd1db48 起；convTstring 装箱 Api
    }
}
```
（QpsCountLog/LatencyLog 的完整形参表属第三方 go-lego 库内部契约，按 AGENTS §5 识别版本即止；本函数侧实参排布已逐寄存器核对：RAX=Wrapper 接收者，XMM0=1.0 f64（0x3ff0000000000000 直证），RBX/RCX=Api，RDI/RSI=Module，R8/R9=Method，R10=status，时延/起止 Time 走栈。）

## 上报目标 / 字段 / 触发点
| 维度 | 结论 |
|---|---|
| 上报目标 | go-lego prometheus 单例 `prometheus.Wrapper`（v.src.corp.qihoo.net/soweb/go-lego/prometheus.Wrapper @0x22623b0，symtab 30384）；底层 prom{Appname, Idc string, WatchPath []string, counter *github.com/prometheus/client_golang/prometheus.CounterVec}（72B，DWARF）——即经 client_golang CounterVec 落标的**自研封装**，非 gin 侧自建打点，非 beego 自带 |
| QPS 记录 | QpsCountLog(times=1.0, api, module, method, status)；失败日志附 QPSRecord{Times,Api,Module,Method}（64B，DWARF @0x167a71） |
| 时延记录 | LatencyLog(endTime.Sub(startTime), api, module, method, ...)；失败日志附 LatencyRecord{Time time.Duration,Api,Module}（56B，DWARF @0x167b32） |
| 日志通道 | zap.S().Error（全局 logger），消息字面量 29B/33B（rodata 直读核对） |
| 触发点 | beego httplib 出站过滤链：FilterChain.func1.1 闭包在请求完成后调 report(start,end,req,resp)——覆盖服务作为客户端外呼（模型代理/检索等）的 QPS+时延观测 |
| 契约对照 | 与 B7/B12 已证业务侧 `prometheus.QpsCountLog(1.0, ...)` 调用形态一致（FUNC-0xe58580 等 analysis.md，E5）——同一 Wrapper 单例、同一 (1.0, api…) 形态 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| status 缺省 -1 | 0xd1d8bc `MOV RDX,-1` |
| QPSRecord.Times=1.0 | 0xd1d8e3 `MOV R11,0x3ff0000000000000` → 0xd1d8ed 存 [RSP+0x110] |
| QpsCountLog 调用 | 0xd1d991（Wrapper 读自 [0x22623b0] @0xd1d963） |
| QPS 错误日志 | 0xd1d9ac zap.S；0xd1da2d Error；串 @0x1af42e0（29B） |
| end-start 时延 | 0xd1da89 `CALL time.Time.Sub` |
| LatencyLog 调用 | 0xd1db2d |
| 时延错误日志 | 0xd1db48 zap.S；0xd1dbc5 Error；串 @0x1af42f0（33B）；附 Api（convTstring @0xd1db48 区段） |

## 未决问题
1. QpsCountLog/LatencyLog 完整形参表与落标命名（counter vec 名/标签集）属 go-lego 第三方内部，本批不展开（依赖识别已覆盖，DEP 表为准）。
2. configs.Prometheus（appname/watchPath/buckets/metricsPath，Mod-001 对照表）与 prom 结构字段名同构，推测为其初始化来源；装配函数（Wrapper 全局 0x22623b0 的写入方）不在本组范围——登记 P08/后续批次线索。
3. FilterChain.func1.1 的注册位（PrometheusBuilder.FilterChain→beego httplib.AddFilter 链）属 httplib_filter 模块其他函数，本批仅证调用入边。

## 证据分级
E2 asm/伪代码逐坐标；E3 DB 调用边（入 1 出 10）；E5 DWARF 结构 + rodata 字面量/常量直读 + symtab 单例 + B7/B12 前批报告交叉。
