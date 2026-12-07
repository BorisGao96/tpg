// Reconstruction of app/internal/pkg/httplib_filter — MOD-005（P07-B32，1 函数 + 载体类型）。
// 语义依据（P06-B14）：
//
//	analysis/function_reports/FUNC-0xd1d860/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射：(*PrometheusBuilder).report（DWARF 行号 prometheus.go:40，@0xd1d860，170 指令，
// body 1032B=B14-R1 勘误口径）→ 文件内方法；PrometheusBuilder 32B（DWARF @0x16ed8a：
// Api@0/Module@16）。唯一调用入边 FilterChain.func1.1 @0xe2b5e0（出站过滤器链，请求完成后
// 触发；FilterChain 注册位属本模块其他函数——P06 报告未决 3，本批仅证调用入边）。
//
// 依赖与 API-shape 核对（B32）：
//   - github.com/beego/beego/v2 v2.1.6（DEP-003，公开模块，上游源码亲读）：client/httplib
//     httplib.go:115 BeegoHTTPRequest 结构 url@0/req@16/params@24/files@32/setting@40（208B）
//     与二进制 DWARF（同字段序同偏移，208B）逐字段吻合。字段为未导出 req，app 侧经导出
//     getter GetRequest()（上游 httplib.go 直读：return b.req）访问——P06 报告伪源码
//     "req.Request.Method" 系分析师对 req 字段偏移读的简写（二进制无 "Request" 字段名，
//     DWARF 直证 req@16）；asm [R10+0x10]→[R11+0]/[R11+8] 与 GetRequest() 内联后的机器
//     形态一致（trivial getter 必内联）。http.Request.Method 为 stdlib 首字段（@0）。
//   - v.src.corp.qihoo.net/soweb/go-lego v1.12.38（DEP-082，私有模块，上游不可亲读）：打点
//     契约以二进制 DWARF/symtab 直证——包路径 v.src.corp.qihoo.net/soweb/go-lego/prometheus
//     （symtab 8 符号，无 /pkg 前缀；注意 B22 交付面 log.go 的 import 写作 pkg/prometheus，
//     与本二进制证据不符——零触碰纪律下本文件按证据路径 import，log.go 偏差留登记轮处置）；
//     (*prom).QpsCountLog(p,r QPSRecord)(ret,err) @0xcf9940 与 (*prom).LatencyLog(p,
//     r LatencyRecord)(ret,err) @0xcf9c60（DWARF <7fbdf4>/<7fbef2>，与 report 内两处 CALL
//     目标逐一吻合）；QPSRecord 64B{Times f64@0,Api@8,Module@24,Method@40,Code@56}（DWARF
//     <167a72>）、LatencyRecord 56B{Time@0,Api@8,Module@24,Method@40}（DWARF <167b33>）——
//     P06 报告 LatencyRecord 记 3 字段（Time/Api/Module）与 56B 尺寸自相矛盾，56B 需第 4
//     字段，DWARF 直证 Method@40（栈布局 [0x100]/[0x108] 写入吻合）；Wrapper 全局 *prom
//     @0x22623b0（symtab 直证）。上游签名亲读缺失如实登记（P06 报告未决 1）。
//
// 运行性披露（静态检查与实际运行分列，沿 B31 纪律）：本包 import DEP-082 私有模块（go-lego），
// 模块解析不可达——单包编译/测试/scoped vet 全部不可运行（P09 既有阻塞口径，与 log 包同）。
// 本批权衡后仅交付实现面+静态检查（gofmt），不写测试文件：report 的可断言语义（打点副作用）
// 全部落在 go-lego Wrapper 内部（无上游 API 无法设计非伪造断言，P06 报告未决 1），且测试文件
// 在依赖齐备前连类型检查都不可达——写入的断言属不可验证声明（AGENTS §6.3）。与 kafka_reporter
// 先例（B28 写测试+BLOCK 披露）的差异及理由如上，留复核裁量。
//
// §12 注记：本文件不含真实凭据/内网地址。
package httplib_filter

import (
	"context"
	"net/http"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6（B32 API-shape 亲读核对通过，见文件头注）
	"go.uber.org/zap"                          // DEP-068 v1.24.0

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus" // DEP-082 v1.12.38（包路径 symtab 直证，见文件头注）
)

// PrometheusBuilder — 32B（DWARF @0x16ed8a：Api@0/Module@16）。出站 HTTP 打点载体，
// 由 FilterChain 装配（P06 报告未决 2/3，装配函数不在本组范围）。
type PrometheusBuilder struct {
	Api    string // +0
	Module string // +16
}

// Reconstruction of FUNC-0xd1d860 (P06-B14) — evidence: analysis.md (E2/E3/E5); R-state: R06
// prometheus.go:40。出站打点（170 指令）：resp==nil 时 status=-1 哨兵（TEST R11 @0xd1d8b1；
// MOV RDX,-1 @0xd1d8bc），否则 resp.StatusCode（[R11+0x10] @0xd1d8b6）→ method :=
// req.GetRequest().Method（[R10+0x10] @0xd1d8cb → Method@0 @0xd1d8cf/0xd1d8da）→
// QpsCountLog 失败分支 zap.S().Error（zap.S @0xad1580 @0xd1d9ac；消息串 @0x1af42e0 29B；
// convT 装箱 QPSRecord 类型 0x1056760 @0xd1da1d；Error @0xad4a40 @0xd1da60）→
// latency := endTime.Sub(startTime)（CALL 0x4d7c40 @0xd1da89，起止 Time 六字长寄存器逐一
// 复原）→ LatencyLog 失败分支 zap.S().Error（@0xd1db48；消息串 @0x1af42f0 33B；convTstring
// 装箱 Api @0x40fd20 @0xd1dbc5）。两打点返回 (ret, err) 中 ret 丢弃、err 经 TEST RBX 判空
// （@0xd1d996/@0xd1db32），nil 即跳过日志。
func (builder *PrometheusBuilder) report(startTime, endTime time.Time, req *httplib.BeegoHTTPRequest, resp *http.Response) {
	var status int
	if resp != nil { // TEST R11,R11 @0xd1d8b1；JZ → 哨兵
		status = resp.StatusCode // [R11+0x10] @0xd1d8b6（http.Response.StatusCode）
	} else {
		status = -1 // 哨兵 @0xd1d8bc MOV RDX,-1
	}
	method := req.GetRequest().Method // [R10+0x10] @0xd1d8cb（beego req@16，getter 内联）→ Method@0 @0xd1d8cf/0xd1d8da

	qps := prometheus.QPSRecord{ // 栈上 [0x110..0x14f)，兼作打点实参与失败日志装箱源
		Times:  1.0,            // MOV R11,0x3ff0000000000000 @0xd1d8e3 → [0x110]
		Api:    builder.Api,    // [RAX]/[RAX+8] @0xd1d91c → [0x118]/[0x120]
		Module: builder.Module, // [RAX+0x10]/[RAX+0x18] @0xd1d933 → [0x128]/[0x130]
		Method: method,         // [0x138]/[0x140] @0xd1d94b
		Code:   status,         // [0x148] @0xd1d95b
	}
	if _, err := prometheus.Wrapper.QpsCountLog(qps); err != nil { // Wrapper 读 [0x22623b0] @0xd1d963；CALL 0xcf9940 @0xd1d991；TEST RBX @0xd1d996
		zap.S().Error("record prometheus QPS error: ", err, qps) // zap.S @0xad1580 @0xd1d9ac；串 @0x1af42e0(29B)；convT @0xd1da1d；Error @0xad4a40 @0xd1da60（3 变参）
	}

	latency := endTime.Sub(startTime) // CALL time.Time.Sub 0x4d7c40 @0xd1da89 → [0xd8] @0xd1dab2
	lr := prometheus.LatencyRecord{   // 栈上 [0xd8..0x110)
		Time:   latency,        // @0xd1dab2
		Api:    builder.Api,    // [RDX]/[RDX+8] @0xd1dac2 → [0xe0]/[0xe8]
		Module: builder.Module, // [RDX+0x10]/[RDX+0x18] @0xd1dad9 → [0xf0]/[0xf8]
		Method: method,         // [0x88]/[0x48] @0xd1daf1 → [0x100]/[0x108]
	}
	if _, err := prometheus.Wrapper.LatencyLog(lr); err != nil { // Wrapper 读 @0xd1db0e；CALL 0xcf9c60 @0xd1db2d；TEST RBX @0xd1db32
		zap.S().Error("record prometheus latency error: ", err, builder.Api) // @0xd1db48；串 @0x1af42f0(33B)；convTstring @0x40fd20 @0xd1dbc5（装箱 Api）
	}
}

// Reconstruction of FUNC-0xe2b3e0 (P06-B20) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// prometheus.go:25。FilterChain 方法本体无独立符号（全内联；-fm 方法值包装 FUNC-0xd257c0 GENERATED
// 160B 不重建——沿 GENERATED 先例，其 0xd257f1 LEA RCX,[0xe2b3e0] 装本闭包 F 字段）；本闭包体
// 91 指令（entry 0xe2b3e0，槽位 448B 含 int3 填充 27B；复核双工具实测 91 条非填充指令）。签名 = beego httplib.FilterChain 类型面
// （client/httplib/filter.go:24 v2.1.6 亲读，AddFilters 形参同型）；闭包捕获类型 0x10034c0
// {F;X0 next;X1 builder}（E5 直读：X0 装载 @0xe2b40a→[RSP+0x40]、X1 @0xe2b413→[RSP+0x50]）。
// 出站打点过滤器：透传执行 next 前后计时，goroutine 异步上报（打点失败不影响主链路——report
// 内部吞错，B14 口径；唯一调用入边经 FilterChains funcval 间接，beego 请求期）。
func (builder *PrometheusBuilder) FilterChain(next httplib.Filter) httplib.Filter {
	return func(ctx context.Context, req *httplib.BeegoHTTPRequest) (*http.Response, error) {
		startTime := time.Now()     // 0xe2b420 CALL time.Now → wall/ext/loc [RSP+0x30]/[RSP+0x28]/[RSP+0x68]
		resp, err := next(ctx, req) // 0xe2b434 MOV RDX,[RSP+0x40]（X0）→ 0xe2b439 MOV RSI,[RDX]（[[X0]]=next.fn）→ 0xe2b454 CALL RSI；实参 RAX/RBX/RCX 三参透传 @0xe2b43c-0xe2b44c
		endTime := time.Now()       // 0xe2b465 CALL time.Now → [RSP+0x20]/[RSP+0x18]/[RSP+0x58]

		// Reconstruction of FUNC-0xe2b5a0 (P06-B20) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
		// prometheus.go:34。func1.1 嵌套闭包体（29 指令，槽位 128B 含填充）：argp 重校准前导
		// 0xe2b5ae-0xe2b5b5/0xe2b5f2-0xe2b5fd（开放编码 defer 形态）→ 捕获装载 9 字 @0xe2b5b7-0xe2b5d7（80B=8B F+9×8B，复核实测 9 条 mov）
		// （闭包类型 0x1061580 80B E5 直读 {F;X0 builder;X1/X2 time.Time;X3 req;X4 resp}，与装配段
		// 0xe2b485 F=0xe2b5a0 / 0xe2b4ad X0 / 0xe2b4b1-0xe2b535 X1/X2 / 0xe2b539 X3 / 0xe2b53d X4
		// 逐偏移对齐）→ 0xe2b5e0 CALL report 0xd1d860（寄存器排布 RAX=builder、RBX/RCX/RDI=t0
		// 三字、RSI/R8/R9=t1 三字、R10=req、R11=resp，与 B14 签名逐寄存器吻合）。
		go func() {
			builder.report(startTime, endTime, req, resp) // 0xe2b541 CALL runtime.newproc 派发（goroutine 隔离）
		}()
		return resp, err // 0xe2b546-0xe2b55a（RAX/RBX/RCX 恢复返回）
	}
}
