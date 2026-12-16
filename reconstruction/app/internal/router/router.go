// Reconstruction of app/internal/router — router.go（MOD-010，P07-B42 实施轮）。
//
// 本文件面（源位 = DWARF decl_line）：
//
//	NewHTTPServer   FUNC-0xea4e00  router.go:30   291 指令
//	  .func1        FUNC-0xea5420  router.go:88   32 指令（后台同步 goroutine 体）
//	  .func1.1      FUNC-0xea54c0  router.go:89   19 指令（deferred panic 兜底）
//
// 语义依据：analysis/function_reports/FUNC-0x{ea4e00,ea5420,ea54c0}/五件套 + goresym
// （Types 0x1065620 resource / 0x1007ba0 Server；itab interface_core.Mux_impl_*core.mux
// 0x1afb838）。装配链（10 步）逐段 asm 坐标见行注。
//
// 勘误（相对 P05 启动树）：router.go:88 goroutine 的树注释「服务运行 goroutine」不准确——
// FUNC-0xea5420 唯一业务调用为 crontab_service SyncRedisLicenseInfo（Redis 许可/频控
// 同步后台任务），真正 HTTP 服务循环在 main.main.func1（ListenAndServe）。
//
// 范围披露：resource +0x18 槽（16B，全函数未写）与 Server Db(+0x10)/Cache(+0x20)（保持 nil，
// main.main.func3/func4 关闭钩子运行时空转）字段名/精确类型不可考，按槽宽落形（见字段注）。
// sse.Server 构造经 sse.NewServer() 前置 shim（原构造器全量内联无独立符号，见该文件头注）；
// middleware.New 与 chat_handler.New 为受控前置面（原构造内联展开无独立 DIE）。
//
// §12 注记：本文件不含凭据/内网地址。
package router

import (
	"errors"

	"app/configs"
	"app/internal/pkg/cache"
	"app/internal/router/middleware"
	"app/internal/web/service/crontab_service"
	"app/pkg/r3labs/sse"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Server — HTTP 服务句柄（goresym Types VA 0x1007ba0，48B）。Mux 由 NewHTTPServer 装配；
// Db/Cache 字段不赋值保持 nil（FUNC-0xea4e00 报告装配链第 10 步：main.main.func3/func4
// 关闭钩子消费此二字段时运行时空转）。字段名取自消费方 main.main 报告面口径。
type Server struct {
	Mux   gin_core.Mux // +0x00（itab,data @0xea53b1-0xea53d6）
	Db    interface{}  // +0x10（16B 槽宽；未赋值，精确类型不可考）
	Cache cache.Repo   // +0x20（16B 槽宽；未赋值）
}

// resource — 路由资源载体（goresym Types VA 0x1065620，80B；字段偏移由 NewHTTPServer
// 装配 asm 逐槽直证：mux@0x00/0x08、logger@0x10、cache@0x28/0x30、middles@0x38/0x40、
// es@0x48）。+0x18 为 16B 未写槽（字段名不可考，按槽宽落形）。
type resource struct {
	mux     gin_core.Mux          // +0x00（0xea52e1/0xea5302）
	logger  *zap.Logger           // +0x10（0xea4ec2）
	nilSlot interface{}           // +0x18（未写；占槽）
	cache   cache.Repo            // +0x28/0x30（0xea50bd/0xea50da）
	middles middleware.Middleware // +0x38/0x40（0xea5323/0xea5340）
	es      *sse.Server           // +0x48（0xea4f58）
}

// Reconstruction of FUNC-0xea4e00 — evidence: analysis.md (E2); R-state: R06
// router.go:30。HTTP 服务装配器，装配链 10 步（asm 坐标逐行注）。
func NewHTTPServer(logger *zap.Logger) (*Server, error) {
	if logger == nil { // 0xea4e20 TEST RAX,RAX
		// github.com/pkg/errors.New：callers() 栈追踪注入（0xa58220）+ fundamental{msg
		// "logger required" 15B @0x10fcb9a, stack}（0xea4e25-0xea4e7d）。
		return nil, errors.New("logger required")
	}
	r := &resource{logger: logger} // newobject 0x1065620 @0xea4e95
	r.es = sse.NewServer()         // 0xea4ed0-0xea4f6c（构造内联副本，经前置 shim）
	cacheRepo, err := cache.New()  // 0xea4f70 CALL 0xa5dc60（实参被忽略，内部直读全局 configs.config）
	if err != nil {
		logger.Fatal("new cache err", zap.Error(err)) // zapcore.Field[1]{key:"error", err} @0xea4fac-0xea50a9
	}
	r.cache = cacheRepo                       // 0xea50bd/0xea50da
	promCfg := configs.GetConfig().Prometheus // 0xea50de-0xea514f：config.Prometheus 88B 整段拷贝（DWARF promCfg）
	mux, err := gin_core.New(logger,          // 0xea52c9 CALL 0xd0fa60
		gin_core.WithDisablePProf(), // funcval 0x19bf310（func2，无捕获；vendor core.go:107）
		gin_core.WithPrometheusOptions(gin_core.PrometheusOpts{ // func3 0xea5520 捕获 88B；vendor core.go:149；0xea5140-0xea5223 逐槽 8B×11 拷贝——configs.PrometheusConfig（Appname/Buckets）与 core.PrometheusOpts（AppName/HistogramBuckets）非 identical，仅名差
			AppName:          promCfg.Appname,
			WatchPath:        promCfg.WatchPath,
			HistogramBuckets: promCfg.Buckets,
			MetricsPath:      promCfg.MetricsPath,
			MetricsPort:      promCfg.MetricsPort,
		}),
	)
	if err != nil {
		panic(err) // 0xea53f3 gopanic（与 cache 失败路径 Fatal 并存的第二种失败语义）
	}
	r.mux = mux
	r.middles = middleware.New(logger, r.cache) // 0xea5319 CALL 0xea02e0（受控前置面，原构造内联）

	// router.go:88 — 后台许可/频控同步 goroutine（FUNC-0xea5420/0xea54c0）。
	// P05 树注释勘误见本文件头注。
	go func() {
		defer func() { // FUNC-0xea54c0：recover → zap.Fatal（内部 os.Exit——panic 即退进程，非静默吞掉）
			if err := recover(); err != nil {
				logger.Fatal("panic recover route go func err") // 消息 31B @0x1112045
			}
		}()
		cronSrv := crontab_service.New(r.cache) // 接收者=&栈上 {cache.Repo itab,data} 对（0xea5484 LEA；构造内联无独立符号——R5W P1/P2-1 勘误：初稿构造 w42a 占位 Service{Cache} 致 goroutine 启动即 panic→Fatal 退进程，与 ELF 常驻心跳相反；本体=FUNC-0xea2ce0 真实现）
		cronSrv.SyncRedisLicenseInfo()          // 0xea5489 CALL 0xea2ce0（10s 轮询→license_status 60s TTL 心跳）
	}()

	setWebRouter(r)               // 0xea53a0 CALL 0xea55c0（router.go:99）
	return &Server{Mux: mux}, nil // newobject 0x1007ba0；Db/Cache 保持 nil
}
