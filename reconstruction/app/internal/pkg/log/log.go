// Reconstruction of app/internal/pkg/log — MOD-008（P07-B22 首批，5 函数全量）。
// 语义依据（P06-B18 五件套，逐函数坐标见函数头注释）：
//
//	analysis/function_reports/FUNC-0xd1b960..FUNC-0xd1c460/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射：NewLogger(log.go:16)/Error(log.go:61)/New(log.go:84)/New.func4(log.go:97,
// defer 解锁闭包，折叠进 New 源码体)/init(log.go:79，包级 var 初始化)。New 的三个
// Option 闭包（New.WithInfoLevel.func1 logger.go:56 / WithDisableGlobalLogger.func2
// logger.go:145 / WithDisableConsole.func3 logger.go:139，各 32B，DWARF 归属第三方
// go-lego logger.go）不入业务分母，折叠为对 go-lego 公开 API 的调用（不拷贝第三方
// 源码，AGENTS §5.6）。
//
// 行为偏差（显式登记，用户裁决）：原程序 log.New 双检锁缓存读侧无锁（锁外
// mapaccess2_faststr @0xd1c16f vs 持锁 mapassign_faststr @0xd1c329，ISSUE-P06-059
// DATA_RACE_SUSPECT）。本重建取同步语义：读侧与写侧同受 mmux 保护——源码注释、
// 映射 notes、function_progress notes 三处均留 ISSUE-P06-059 引用；P06 报告冻结面
// 不改动。语义等价性：缓存命中结果与原程序一致（首查/二查/写仍发生），仅消除
// 读-写竞争窗口；zap.L() 分支不与 map 交互，形态保持。
//
// 依赖（版本以 reconstruction/go.mod 登记为准）：go.uber.org/zap v1.24.0（DEP-068）、
// v.src.corp.qihoo.net/soweb/go-lego v1.12.38（DEP-082，含 pkg/logger 与 prometheus
// 子包、gin-core）；gopkg.in/natefinch/lumberjack.v2 v2.0.0（DEP-078，经 go-lego
// WithFileRotationPConfig 的参数类型引用）。不拷贝任何第三方上游源码。
//
// §12 注记：本文件不含任何真实凭据/内网地址；日志文件名 log/zhinao_common_service_<module>.log
// 为相对路径（ELF 格式串 0x1114025 逐字直读），运行目录由部署环境决定。
package log

import (
	"fmt"
	"os"
	"sync"
	"unicode/utf8"

	"go.uber.org/zap" // DEP-068 v1.24.0

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082 v1.12.38（包名含连字符，别名引用沿 MOD-009 先例）
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"        // DEP-082
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"        // DEP-082（包路径无 /pkg 前缀——symtab 精确路径直证，ISSUE-P07-003 R4N 勘误；B22 误书 pkg/prometheus）

	"app/internal/pkg/intid"
	"app/internal/pkg/util"

	lumberjack "gopkg.in/natefinch/lumberjack.v2" // DEP-078 v2.0.0（经 WithFileRotationPConfig 参数类型）
)

// Reconstruction of FUNC-0xd1c460 (P06-B18) — evidence: analysis.md (E1/E2/E3); R-state: R06
// log.go:79（log.init）: init 唯一动作是 mlog = runtime.makemap_small()
// 并经写屏障存全局 0x2262390（symtab B）；mmux（0x2299110）为零值 sync.Mutex，BSS 零
// 初始化（init 体无 mmux 写，推断级）。源码级为包级 var 初始化（编译器将包级变量
// 初始化收集为 ..inittask 0x21fb000；沿 MOD-012 init/map.init.0 拆分形态先例）。
var (
	mlog = make(map[string]*zap.Logger) // app/internal/pkg/log.mlog @0x2262390
	mmux sync.Mutex                     // app/internal/pkg/log.mmux @0x2299110
)

// Reconstruction of FUNC-0xd1b960 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// log.go:16。请求级结构化 zap logger 构造（223 指令）：zap.S() 起点 → nil-interface
// （itab==nil，0xd1be55）与 util.ContextIsNil（0xd1b9c0）双保险直返 → 六个结构化键
// With 链（键名逐字 ELF .rodata 直读，gostr 头 0x1af3d90–0x1af3de0）：
// ip(X-Real-IP 头 0x10f6950 经 MIMEHeader.Get，空回退 ClientIP 方法槽 itab+0x40)/
// hostname(os.Hostname @0xd1baf8)/request_id(intid.RequestIdString)/api-key(c.Get
// itab+0x78，string 断言 0xf3a4c0 后字节截断 16 @0xd1bc40 CMP 0x10)/model(intid.
// ModelString)/api-key-name(intid.ApiKeyNameString 按 rune 截前 4，countrunes CMP 4
// @0xd1bd68，越界保护 panicSliceAcap)。三个 itab 方法槽（+0x140/+0x40/+0x78）的方法名
// Request()/ClientIP()/Get() 为推断级（P06 报告未决 1，DWARF 无接口方法表）——归属
// 依据调用形态与 http.Request.Header@0x38 偏移形状吻合。每次调用自 zap.S() 派生独立
// SugaredLogger（zap.With 返回新实例），无共享可变状态，可并发调用（os.Hostname 每次
// 系统调用为性能注记，非竞争）。
func NewLogger(c gin_core.Context) *zap.SugaredLogger {
	log := zap.S() // 0xd1b98b
	if c == nil {  // itab==0 → 0xd1be55 直返（nil-interface 分支，直接证据）
		return log
	}
	if util.ContextIsNil(c) { // 0xd1b9c0；AL!=0 → 0xd1be44 直返
		return log
	}
	realIp := c.Request().Header.Get("X-Real-IP") // itab+0x140 方法 @0xd1b9e4；Header map 为 Request()+0x38 字段
	if realIp == "" {
		realIp = c.ClientIP() // 空回退：itab+0x40 方法 @0xd1ba84
	}
	log = log.With("ip", realIp) // 键 gostr@0x1af3d90；With @0xd1ba69 / 回退支路 @0xd1baea

	hostname, _ := os.Hostname() // 0xd1baf8（err 丢弃）
	log = log.With("hostname", hostname)

	requestId := intid.RequestIdString(c) // 0xd1bb80
	log = log.With("request_id", requestId)

	if v, ok := c.Get("api-key"); ok { // itab+0x78 @0xd1bc16，实参 ("api-key"@0x10f3ce3,7)；CL=0 → 0xd1be33 直返
		if s, isStr := v.(string); isStr { // 类型字==string 0xf3a4c0 @0xd1bc2f；失配 → 0xd1be22 直返
			apiKey := s
			if len(apiKey) > 16 {
				apiKey = s[:16] // 字节级截断：CMP 0x10 @0xd1bc40 / MOV EDX,0x10 @0xd1bc46
			}
			log = log.With("api-key", apiKey) // 键@0x1af3dc0；With @0xd1bcae
		}
	}

	log = log.With("model", intid.ModelString(c)) // 0xd1bccb；键@0x1af3dd0

	name := intid.ApiKeyNameString(c) // 0xd1bd51
	apiKeyPart := name
	if utf8.RuneCountInString(name) >= 4 { // runtime.countrunes @0xd1bd63；CMP 4 @0xd1bd68
		apiKeyPart = string([]rune(name)[:4]) // stringtoslicerune @0xd1bd8f → [:4] → slicerunetostring @0xd1bdab
	}
	return log.With("api-key-name", apiKeyPart) // 键@0x1af3de0；With @0xd1be14 → RET @0xd1be19
}

// Reconstruction of FUNC-0xd1bea0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// log.go:61。错误日志统一入口（91 指令，367 入边全库第一）：len(args)>0 且 args[0] 为
// string（描述符 0xf3a4c0 直接比较 @0xd1bef2）时 QPS 计数——prometheus.Wrapper（全局
// *prom @0x22623b0，symtab 落名见 FUNC-0xe7c4a0）.QpsCountLog(QPSRecord{Times:1.0
// （模板 0x1b01e80+0x00=0x3ff0000000000000）、Api:args[0]、Module:"Error Log"
// （0x10f6fe3,9B）、Method:intid.ModelString(c)、Code:200（模板 +0x38=0xc8）})，
// 64B QPSRecord 模板 .data 0x1b01e80–0x1b01ebf 直读；返回值 (ret, err) 丢弃（未决 1）。
// 随后 log := NewLogger(c)；二进制直呼 zap 内部 log(ErrorLevel=2, "", args...)——convTslice
// 装箱 @0xd1c020，无 template，args 整体作为 fmtArgs（zap.(*SugaredLogger).log symtab 在案；
// zap v1.24.0 无导出 Log——源码公开等价形态 Error(args...)=s.log(ErrorLevel,"",args,nil)
// @sugar.go:141-143，语义恒等；ISSUE-P07-005 整改勘误）。
// 字段语义注记：指标按 (api, model) 分维计数，"Error Log" 是 module 标签值；
// Code=200 为指标看板约定（P06 报告未决 3，推断）。QpsCountLog 内部并发安全性不在
// 本组范围（未决 2，P10 审查候选线索）。
func Error(c gin_core.Context, args ...interface{}) {
	if len(args) > 0 { // TEST RDI @0xd1bee2
		if name, ok := args[0].(string); ok { // 0xd1bef2；失配 → 跳过计数 @0xd1bff6
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 全局加载 @0xd1bf20；CALL @0xd1bfc9
				Times:  1.0,                  // 模板 +0x00 @0xd1bf97
				Api:    name,                 // args[0] → +0x08/+0x10 @0xd1bf72/0xd1bf7f
				Module: "Error Log",          // 模板 +0x18/+0x20（0x10f6fe3,9B）
				Method: intid.ModelString(c), // CALL 0xd1b120 @0xd1bf2c → +0x28/+0x30
				Code:   200,                  // 模板 +0x38=0xc8；R10 @0xd1bfb0
			})
		}
	}
	log := NewLogger(c) // CALL 0xd1b960 @0xd1bff6
	log.Error(args...)  // convTslice @0xd1c020 → CALL zap.(*SugaredLogger).log @0xd1c060（level 2=ErrorLevel 无 template；zap v1.24.0 无导出 Log，Error(args...)=s.log(ErrorLevel,"",args,nil) @sugar.go:141-143 语义恒等——ISSUE-P07-005 整改）
}

// Reconstruction of FUNC-0xd1c0c0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// log.go:84。按模块缓存的双检锁 JSON 文件日志构造（152 指令）：filename :=
// fmt.Sprintf("log/zhinao_common_service_%s.log", module)（格式串 0x1114025 len 0x20
// ELF 逐字直读）→ 缓存命中直返 → module=="" 返回 zap.L()（0xd1c380，不缓存）→
// mmux.Lock()（CMPXCHG @0xd1c19c / lockSlow @0xd1c1ae）→ defer 解锁（func4 闭包，
// open-coded defer deferBits [0x67]，折叠为本函数 defer 字面量）→ 持锁二查 →
// lumberjack.Logger{MaxSize:128, MaxAge:1, MaxBackups:2, LocalTime:true}（96B 模板
// 0x1b061d8 ELF 直读；字段偏移 DWARF DIE 0x114c8e；本仓库字段序 MaxAge@24 先于
// MaxBackups@32 与上游 v2 不同——疑 vendor fork/变体，P06 报告未决 1，E4 观察项）
// → cfg.Filename = filename（[0xc8]/[0xd0] 覆写）→ logger.WithFileRotationPConfig(cfg)
// → []logger.Option{WithInfoLevel(), opt, WithDisableGlobalLogger(),
// WithDisableConsole()}（funcval 0x19c0990/返回值/0x19c0988/0x19c0980）→
// logger.NewJSONLogger(opts...)，err!=nil → panic(err)（itab._type+data → gopanic
// @0xd1c3a4-0xd1c3b0）→ mlog[filename] = newLog（mapassign + 写屏障）→ 返回。
//
// 【ISSUE-P06-059 行为偏差——用户裁决同步语义】原程序首查 mapaccess2_faststr
// @0xd1c16f 在锁外直读 mlog，与持锁 mapassign @0xd1c329 之间无同步（Go map 并发
// 读写非安全，请求路径 middleware.UpdateLog.func1/补全链路多 goroutine 并发可达，
// 竞态窗口真实存在）。本重建取同步语义：首查移入 mmux 临界区（读侧加锁形态，即
// ISSUE-P06-059 proposed_solution 的"读侧加锁"方向）——缓存命中结果与原程序一致，
// 仅消除读-写竞争窗口；zap.L() 分支不与 map 交互，保持锁外。二查在持锁后成为冗余
// 但按原程序结构保留（首查与二查语义现相同）。P10 隔离动态验证仍可对原程序形态
// 复现竞争窗口（结构坐标已钉扎于 P06 报告，冻结面不改）。
func New(module string) *zap.Logger {
	filename := fmt.Sprintf("log/zhinao_common_service_%s.log", module) // 0x1114025 len 0x20；CALL fmt.Sprintf @0xd1c146

	mmux.Lock() // 【偏差点】原程序首查在锁外（0xd1c16f mapaccess2）；按 ISSUE-P06-059 同步语义处置移入锁内
	defer func() {
		// Reconstruction of FUNC-0xd1c400 (P06-B18) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// log.go:97 — New 的 defer 解锁闭包（21 指令，funcval{code=0xd1c400,
		// ctx=&mmux} 内联于 New 栈帧 [0x88..0x98)）：mmux.Unlock()（MOV RAX,[RDX+8]
		// @0xd1c417 → CALL sync.(*Mutex).Unlock @0xd1c420）。闭包内的 g._panic.argp
		// 修正（0xd1c40e-0xd1c43b）为 panic 期间 defer 执行的标准编译器样板，Go 源级
		// defer 语义天然涵盖，不显式复刻。若 New 临界区 panic 且上层 recover，
		// 解锁仍经本 defer 执行（Unlock 在持锁前提下执行，无叠加风险）。
		mmux.Unlock()
	}()

	if log, ok := mlog[filename]; ok { // 【偏差点】原程序二查 @0xd1c20a 在持锁后；现首查/二查同语义，结构保留
		return log
	}
	if module == "" { // len==0 @0xd1c184 → zap.L @0xd1c380（不缓存，不与 map 交互）
		return zap.L()
	}

	cfg := lumberjack.Logger{ // 96B 模板 duffcopy 0x1b061d8 @0xd1c254；字段序见函数头注
		MaxSize:    128,  // +0x10=128（MB 上限）
		MaxAge:     1,    // +0x18=1（天）
		MaxBackups: 2,    // +0x20=2
		LocalTime:  true, // +0x28=1
	}
	cfg.Filename = filename // [0xc8]/[0xd0] 覆写 @0xd1c265/0xd1c272

	opt := logger.WithFileRotationPConfig(cfg) // 96B 按值传参 @0xd1c28f；CALL 0xade500 @0xd1c298
	opts := []logger.Option{                   // 切片 [0xa8..0xc8) len=4 @0xd1c2ec（3 个 Option 闭包折叠，逐函数坐标头注见各元素上方——B32 补齐，实现面不变）
		// Reconstruction of FUNC-0xd1c4a0 (P06-B18) — evidence: analysis.md (E1/E2/E3); R-state: R06（B32 折叠点头注补齐）
		// New.WithInfoLevel.func1 @0xd1c4a0，2 指令（body 4B，NOSPLIT 叶）：opt 首字节
		// （option+0）清零=InfoLevel(0)（MOV byte ptr [RAX],0x0 @0xd1c4a0；RET @0xd1c4a3）；
		// 无捕获静态 funcval{code} .rodata 0x19c0990→0xd1c4a0 直读自证（B22 交付时折叠为
		// 对 go-lego 公开 API 的调用，不入业务分母）。
		logger.WithInfoLevel(), // funcval 0x19c0990（logger.go:56）；经 0xd1c2af 入 opts 第 1 元素
		opt,                    // 上一行返回值
		// Reconstruction of FUNC-0xd1c4c0 (P06-B18) — evidence: analysis.md (E1/E2/E3); R-state: R06（B32 折叠点头注补齐）
		// New.WithDisableGlobalLogger.func2 @0xd1c4c0，2 指令（body 5B，NOSPLIT 叶）：option+0x31
		// 字节置 1=禁用全局 logger 挂接（MOV byte ptr [RAX+0x31],0x1 @0xd1c4c0；RET @0xd1c4c4；
		// 0x31 布尔字段名推断级，字节写直接证据）；无捕获静态 funcval .rodata 0x19c0988→0xd1c4c0
		// 直读自证。
		logger.WithDisableGlobalLogger(), // funcval 0x19c0988（logger.go:145）；经 0xd1c2c6 入 opts 第 3 元素
		// Reconstruction of FUNC-0xd1c4e0 (P06-B18) — evidence: analysis.md (E1/E2/E3); R-state: R06（B32 折叠点头注补齐）
		// New.WithDisableConsole.func3 @0xd1c4e0，2 指令（body 5B，NOSPLIT 叶）：option+0x30
		// 字节置 1=禁用控制台输出（MOV byte ptr [RAX+0x30],0x1 @0xd1c4e0；RET @0xd1c4e4；
		// 0x30 布尔字段名推断级，字节写直接证据——与 func2 的 0x31 相邻并排）；无捕获静态
		// funcval .rodata 0x19c0980→0xd1c4e0 直读自证。
		logger.WithDisableConsole(), // funcval 0x19c0980（logger.go:139）；经 0xd1c2d5 入 opts 第 4 元素
	}
	newLog, err := logger.NewJSONLogger(opts...) // CALL 0xade660 @0xd1c2f4
	if err != nil {
		panic(err) // RBX!=0 → 0xd1c3a4：err→any 后 gopanic @0xd1c3b0
	}
	mlog[filename] = newLog // mapassign_faststr @0xd1c329 + gcWriteBarrier2 写屏障 @0xd1c342
	return newLog           // 出口先跑 defer（func4 解锁）@0xd1c36e
}
