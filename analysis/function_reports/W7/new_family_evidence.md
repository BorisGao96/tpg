# W7 — gin-core New 构造器族（20 函数）证据包

分析对象：`v.src.corp.qihoo.net/soweb/go-lego/gin-core` 的 New 装配族 20 函数（New 0xd0fa60 起）+ 包级 DisableTrace 0xd0e1a0 + app 侧两个选项闭包 code（0xea58a0/0xea5520）。证据三源：objdump 实操作数亲读（original/app，非 PIE VA=文件内 .text VA）、goresym Types/Interfaces（analysis/disassembly/goresym_app_full.json）、上游模块源码（gin@v1.10.0、otel v1.11.2、sdk v1.11.2、stdouttrace v1.11.2 可亲读；jaeger v1.5.0、otelgin v0.29.0、gin-contrib/pprof v1.3.0、rs/cors v1.8.0、http-swagger v2.0.2、logrus v1.9.3 六个模块**不在本地缓存**，其引用以二进制符号面为准并标注）。冻结消费面：app/internal/router/router.go:75-79、router_test.go:42、middleware_w12_test.go:47-73、harness 替身 m040w5/gin-core/gin_core.go。

标注约定：【直接观察】=汇编/ELF/rodata 亲读；【推断】=多证据一致推出的源级形态；【未验证】=证据不足，见 §I。

---

## 0. ELF 直读类型表（structField 24B {Name*,Typ*,Offset}，name 存绝对 VA，kind=25 值形亲读）

### core.option — 0x10a91e0，size 0x138=312B，15 字段
| 偏移 | 字段 | 类型 | 大小 |
|---|---|---|---|
| +0x00 | disablePProf | bool | 1 |
| +0x01 | disableTraceInfo | bool | 1 |
| +0x02 | disableTraceBigInfo | bool | 1 |
| +0x03 | disableSwagger | bool | 1 |
| +0x04 | disablePrometheus | bool | 1 |
| +0x08 | prometheusOpts | PrometheusOpts (0x1053200) | 88 |
| +0x60 | panicNotify | OnPanicNotify (0xf9cac0 Func) | 8 (funcval) |
| +0x68 | enableCors | bool | 1 |
| +0x70 | enableOpenBrowser | string | 16 |
| +0x80 | debugQueryArg | string | 16 |
| +0x90 | enableLogRequestID | bool | 1 |
| +0x91 | withoutTraceID | bool | 1 |
| +0x98 | payloadField | PayloadField (0x10098e0) | 48 |
| +0xc8 | staticFileSystem | StaticFileSystem (0x103e8a0) | 56 |
| +0x100 | otelOpts | OpenTelemetryOpts (0x103e7e0) | 56 |

OnPanicNotify = `func(core.Context, interface{}, string)`（goresym 0xf9cac0 亲读；与 func2.1 panic 分支调用寄存器 (cc itab/data, panic val/typ, stack ptr/len) 完全吻合）。

### core.PrometheusOpts — 0x1053200，88B（**字段名以 ELF 原始字节为准**：flag+varint 后逐字节亲读）
+0x00 **AppName** string / +0x10 **WatchPath** []string / +0x28 **HistogramBuckets** []float64 / +0x40 **MetricsPath** string / +0x50 **MetricsPort** int。
**注意**：goresym 与 ELF 双源一致为 AppName/HistogramBuckets；configs.PrometheusConfig（app 冻结面，0x1051de0 ELF 亲读）为 **Appname/Buckets**（`01 07 41 70 70 6e...` vs `01 07 41 70 70 4e...`，一字节之差）——两者 underlying **不 identical**，frozen router.go:76 记法 `gin_core.PrometheusOpts(promCfg)` 不能是 Go 类型转换；真实 NewHTTPServer 字节（0xea5140-0xea5223）为**逐槽 8B×11 拷贝**（0x100-0x150 → 0x158-0x1a8），即源码形态是**复合字面量逐字段构造**（布局逐字段同偏移，仅名不同）。实现面必须按 AppName/HistogramBuckets 命名，app 侧写显式逐字段构造。

### core.OpenTelemetryOpts — 0x103e7e0，56B
+0x00 ServiceName string / +0x10 StdoutTrace bool / +0x18 **Endpoint jaeger.EndpointOption (0xfaada0，Interface，16B)** / +0x28 Sampler trace.Sampler (0xfbb7e0 接口，16B)。
jaeger.EndpointOption 是**接口**（非 func 类型——goresym Kind=Interface 亲读）；asm 证据：endpointOptionFunc itab 0x1af7800（`go:itab.jaeger.endpointOptionFunc,jaeger.EndpointOption`）。

### core.StaticFileSystem — 0x103e8a0，56B
AssertRelativePath string / AssetFileDirectory string / HtmlTemplateDirectory string / HtmlTemplateFuncMap template.FuncMap (0xfa9720 Map)。

### core.PayloadField — 0x10098e0，48B
Errno string / Message string / Data string。

### core.Context 接口 — itab 0x1b13918，**73 个 fun 槽（fun[0..72]）**
- fun[0..59] = 60 导出方法：fun[9]=DebugOutput、fun[10]=DebugVal（紧跟 Data 后，字典序）；**接口不含 DisableTrace/TraceDisabled**（二者是 w12 增补槽，二进制无）。
- fun[60..72] = 13 未导出方法：abortError(f60)、disableTrace(f61)、getPayload(f62)、init(f63)、**setAlias(f64)**、setClientIP(f65)、setDebugVal(f66)、setIsInner(f67)、setLogger(f68)、**setQihooUser(f69)**、setTrace(f70)、**setUserID(f71)**、**setUserName(f72)**。f64/f69/f71/f72 四槽 = runtime.unreachableMethod（0x4101a0，Go 1.20+ 死码占位）——名字由 goresym Interfaces 完整签名字典序对位定谳（setAlias 与 init/setClientIP 的字典序区间吻合，余同）。
- **完整签名（goresym Interfaces VA 0x10bd740 全文亲读）与已交付 context.go 声明的差异**：
  1. `AbortWithError(errno.Error)` — **1 参数**（已交付 3 参数 `AbortWithError(code int, obj any, err error) bool` 与二进制不符）；
  2. `Copy() *core.context`（已交付 `Copy() Context`）；
  3. `DebugOutput(string, ...interface{})` — **变参**（已交付 `DebugOutput(a, b string)`）；
  4. `HTML(string, interface{})` — **无 code 参数**（已交付 `HTML(code int, name string, obj any)`）；
  5. `PostForm(string) string`（已交付 `(string, bool)`）；
  6. `RawData() []uint8`（已交付 `([]byte, bool)`）；
  7. `RequestContext() core.StdContext`（已交付 stdctx.Context）；
  8. `ResponseWriter() gin.ResponseWriter`（已交付 http.ResponseWriter）；
  9. 接口含 13 个未导出方法（已交付声明省略——受控偏差，w12 fake 可编译的前提）。
  这些属波5 交付面形状偏差，W7 报告如实登记，整改是否入本轮由主会话裁决。

### gin.ResponseWriter 接口 — 10 方法（含 CloseNotify）
CloseNotify/Flush/Header/Hijack/Pusher/Size/Status/Write/WriteString/Written 字典序 → **fun[6]=Status**（gin v1.10.0 源码 ResponseWriter 含 http.CloseNotifier 嵌入亲读）。func2.1 的 `mov 0x48(%rdx)`=fun[6]=Status() 由此闭合。

---

## A. New 签名与返回（0xd0fa60，5824B，1008 指令）

`func New(logger *zap.Logger, opts ...Option) (Mux, error)` 精确成立：【直接观察】
- 入参：rax=logger、rbx=opts.data、rcx=opts.len（0xd0fa7d/0xd0faac/0xd0fabc 保存）。
- **nil logger 错误路径**（0xd0fa85 test rax,rax; je 0xd0fef5）：`errors.callers()`（0xa58220）+ newobject(errors.fundamental 0x1005b80)，msg=`"logger required"`（0x10fcb9a 15B 亲读），返回 error=(itab 0x1af6520 *errors.fundamental→error, obj)。**app 冻结面 NewHTTPServer:63-69 同构先行（同串同函数）**——gin-core.New 的 nil 检查与 NewHTTPServer 的重复（两层防御，行为一致）。
- 选项循环（0xd0ff8a-0xd0ff95）：`for i := range opts { opts[i](&options) }`——options=newobject(0x10a91e0)（0xd0feda-0xd0fee1），循环体 `mov (%rbx,%rcx,8),%rdx`（opts[i] funcval）→ `mov (%rdx),%rsi; call *rsi`，实参仅 rax=options 指针 ⇒ **Option = func(*option)**（option 未导出）。app 侧只调 gin_core.With*、不构造 Option 字面量 ⇒ **options/option 不导出成立**（替身面同形）。
- 返回：(rax=itab 0x1afb838 *mux→Mux, rbx=*mux(0xe0(rsp), engine=gin.New() 结果 0xd0fb48-0xd0fb50), rcx=0, rdi=0)=(Mux, nil)。error 非 nil 仅 nil-logger 一条路径；**LoadHTMLGlob 的 error 被忽略**（0xd100a0 调后不检查，0xd100a5 直接继续）；swagger/pprof/cors/otel 装配失败均不返回 error（见 C/E）。
- 返回的 Mux = *mux 经 itab 0x1afb838 装箱 ✓（router.go 已交付面）。
- **异常出口**：tracerProvider 返回 err 非 0（0xd10760 test rbx; jne 0xd10b89）→ **直接组装 (Mux, nil) 返回，otel/otelgin/prometheus/func2/func8/func9/Group+GET 全部跳过**【直接观察】。即 exporter 构造失败时错误被静默吞掉、返回空路由器（行为披露项，非推测）。

## B. Option/With* 真实形状

- `type Option func(*option)`、`type option struct`（§0）——option 不导出【直接观察】。
- **WithDisablePProf() Option**（vendor core.go:107 decl；本体被内联进 app NewHTTPServer，无独立符号）：返回闭包 code=0xea58a0（goresym 名 app/internal/router.NewHTTPServer.WithDisablePProf.func2——闭包 code 落在使用点编译单元，goresym 命名习惯），静态 funcval 0x19bf310（无捕获）。闭包体恰两指令：`movb $0x1,(%rax); ret` ⇒ `func(o *option) { o.disablePProf = true }`【直接观察】。movb 目标偏移 = **+0x00**。
- **WithPrometheusOptions(o PrometheusOpts) Option**（vendor core.go:149 decl；同样内联）：闭包 code=0xea5520（NewHTTPServer.WithPrometheusOptions.func3），funcval 0x158(%rsp) 区构造 {code, 88B captured}。闭包体：`wbMove(type 0x1053200, dst=rax+0x08, src=rdx+0x08)`（0xea554b-0xea5552）⇒ `func(o *option) { o.prometheusOpts = opts }`【直接观察】。捕获=88B PrometheusOpts 整段；写目标偏移 **+0x08..+0x60**。
- **PrometheusOpts 字段名**：AppName/HistogramBuckets（§0；与 configs.PrometheusConfig 的 Appname/Buckets 布局逐字段同偏移、名不同）。
- 缺省值：无 WithDisablePProf 时 opt+0x00=0（pprof 注册）；`WithPrometheusOptions` 缺省时 prometheusOpts 零值 → MetricsServerStart 落缺省（path="/gometrics"，port=18081，见 C/F）。

## C. New 体内装配序列（按控制流逐段，VA 锚点 + 串 + 上游）

1. **gin.SetMode("release") 强制**（0xd0fa8f-0xd0fb00）：`"rele"` 立即数比对（0x656c6572）+ ginMode=1（0x2299138）+ modeName="release"（0x10f3d0d 7B 亲读）。不匹配 panic 串拼接 = "gin mode unknown: " (0x1100ab3 18B) + value + " (available mode: debug release test)" (0x111b2f4 37B)——gin v1.10.0 mode.go SetMode 内联形态。**New 无条件把 gin 切到 ReleaseMode**【直接观察】。
2. **gin.New()** 0xb9ab00（0xd0fb07）→ mux 构造：newobject(0xfc1920 *mux desc)（0xd0fb14-0xd0fb20），mux.engine = gin.New() 结果（0xd0fb48-0xd0fb50，writeBarrier 保护）。
3. **启动横幅**：`Sprintf("* [register env %s]", env.active.Value())`（fun[2] 槽 0x28(%rcx) 0xd0fbfb-0xd0fc00；fmt 0x1102032 19B 亲读）→ `Sprintf("\x1b[32m%s\x1b[0m", ...)`（0x10f8d63 11B 亲读，同一 fmt 串在 pprof/swagger/prometheus 三处复用）→ `fmt.Fprintln(os.Stdout, ...)`（0xd0fbe8）。**stdout 直印，不走 logger**。
4. **白名单 map**（0xd0fcd6-0xd0fed7）：makemap hint=14（type 0xf8c4a0 = map[string]bool），14 个 mapassign_faststr 全部置 true。键（VA+长度亲读）：`/gometrics`(10) `/debug/pprof/`(13) `/debug/pprof/cmdline`(20) `/debug/pprof/profile`(20) `/debug/pprof/symbol`(19) `/debug/pprof/trace`(18) `/debug/pprof/allocs`(19) `/debug/pprof/block`(18) `/debug/pprof/goroutine`(22) `/debug/pprof/heap`(17) `/debug/pprof/mutex`(18) `/debug/pprof/threadcreate`(25) `/favicon.ico`(12) `/system/health`(14)。该 map 被 func2 闭包捕获（第三捕获 0x18(rax)）。
5. **选项循环**（0xd0ff5e-0xd0ff95，见 A）。
6. **staticFileSystem 消费**（0xd0ff97-0xd1002d，拷贝 opt+0xc8..0x110 到栈）：
   - `if AssertRelativePath != "" && AssetFileDirectory != ""`（0xd0ffe0 test opt+0xd0; 0xd0ffe5 cmpq opt+0xe0）→ `engine.StaticFS(opt.staticFileSystem.AssertRelativePath, http.Dir(opt.staticFileSystem.AssetFileDirectory))`（0xd1002d CALL gin StaticFS 0xba1800；http.Dir 由 convTstring 装箱 + itab 0x1af7180 http.Dir→http.FileSystem 亲读）。
   - `if HtmlTemplateDirectory != "" && FuncMap != nil`（0xd1003a cmpq opt+0xf0; 0xd1004d test opt+0xf8）→ `engine.LoadHTMLGlob(opt.staticFileSystem.HtmlTemplateDirectory)`（0xd100a0 CALL 0xb9b200）；**返回 error 被丢弃**【直接观察】。
7. **pprof**（0xd100ad-0xd10185）：`if !o.disablePProf && !env.active.IsPro()`（0xd100ad cmpb opt+0x00; 0xd100c4 mov 0x20(%rcx)=**fun[1]=IsPro**；IsPro()=true 即跳过注册）→ `pprof.RouteRegister(engine.RouterGroup, "", nil…)`（0xd100e6 CALL 0xbd7220，rbx=rcx=0=空 prefix 串、rdi=0）→ 绿色 stdout 横幅 `"* [register pprof]"`（0x1100afb 18B 亲读）。gin-contrib/pprof v1.3.0 源码不在缓存：RouteRegister 的精确参数形（是否含 nextMiddlewares 变参）标【未验证】，空串 prefix 与空变参两个观测锚（rdi=0）已固定。
8. **swagger**（0xd1018d-0xd103c5）：`if !o.disableSwagger && os.Getenv("API_DOC") != ""`（0xd1018d cmpb opt+0x03; 0xd101a3 CALL os.Getenv 0x4f3ec0，键 0x10f3bee `API_DOC` 7B 亲读；空值跳过全部 swagger 装配）→ `swaggo/http-swagger/v2.Handler(configs…)`（0xd1024f CALL 0xba8c80），configs = [2]func(*Config) 变参 slice {ptr=0x1b8(rsp), len=cap=2}，两元素 funcval：
   - `{code=New.Layout.func4 0xd137a0, captured="BaseLayout" (0x10f7d2c 10B 亲读)}`；
   - `{code=New.DefaultModelsExpandDepth.func5 0xd13780, captured=-1}`（movq $-1 0xd1020a）。
   Handler 返回值动态类型 = **net/http.HandlerFunc**（0x1af6c40 `go:itab.net/http.HandlerFunc,net/http.Handler` 亲读，装入 A[8]）。http-swagger v2.0.2 源码不在缓存——Config @0x88=Layout string、@0x98=DefaultModelsExpandDepth int 由 func4/func5 写入目标偏移亲读（§D），Handler 签名标注【未验证】（返回 http.HandlerFunc 是 itab 事实，参数列表按 [2]funcval 变参形态定谳）。
   - **WrapH 装配**：A=newobject(0xfd7be0 24B){code=func6, captured=(itab, swagHandler funcval)}=http.HandlerFunc 闭包；B=newobject(0xf52a60 8B)=[1]gin.HandlerFunc 数组槽，B[0]=A；`gin handle("GET", "/docs/*any", [A])`（0xd10321 CALL gin (*RouterGroup).handle 0xba0840；接收者=mux.engine @0 即 Engine.RouterGroup；"GET" 0x10e9364、"/docs/*any" 0x10f7d36 10B 亲读）→ 绿色横幅 `"* [register swagger]"`（0x11035c0 20B）。
9. **cors**（0xd103cd-0xd1056e）：`if o.enableCors`（0xd103cd cmpb opt+0x68）→ cors.Options 栈构造（0x308(rsp) 起 duffcopy 静态模板 0x1b08800+0x80）：
   - AllowedOrigins = ["*"]（newobject 16B {ptr=0x1aed948, len=1}；0x1aed948 单字节 `*` 亲读）；
   - AllowedMethods = ["HEAD","GET","POST","PUT","PATCH","DELETE"]（newobject 0xf4cba0 六槽数组，六个方法串 VA/长度逐个亲读：0x10e9efb/4、0x10e9364/3、0x10e9ef7/4、0x10e993a/3、0x10eeeb8/5、0x10f24e8/6；AllowedMethods 槽 @0x330(rsp)=Options+0x28，rs/cors v1.8.0 Options 布局【推断，源码不在缓存】）；
   - AllowedHeaders = ["*"]（0x348(rsp) 同 "*" 串）；
   - `cors.New(options)`（0xd10535 CALL 0xbdab00）→ `engine.Use(mw)`（0xd10569）。
10. **browser**（0xd10576-0xd1064e）：`if o.enableOpenBrowser != ""`（0xd10580 test opt+0x78 len）→ `browser.Open(o.enableOpenBrowser)`（0xd10590 CALL 0xc3ad60，rax=opt+0x70 ptr、rbx=len）→ `concatstring3("* [register open browser '", url, "']")`（0x110b2cd 26B、0x10e9076 2B 亲读）→ 绿色横幅 stdout。
11. **func1 Use**（0xd10653-0xd106c0）：newobject(0xfd65e0 16B){code=New.func1, captured=logger}→ `engine.Use(func1)`。**顺序：cors → func1**。
12. **otel**（0xd106cd-0xd10816）：`if o.otelOpts.ServiceName != ""`（0xd106cd cmpq opt+0x108=len；为 0 跳到 prometheus 块）：
    - 拷贝 opt+0x100..0x138（56B OpenTelemetryOpts）→ `tracerProvider(o.otelOpts)`（0xd10752 CALL，7 寄存器 ABI 拆分：rax/rbx=ServiceName、cl=StdoutTrace、rdi/rsi=Endpoint iface、r8/r9=Sampler iface）；
    - **err 非 0 → 0xd10b89 直接返回 (Mux, nil)，后续全跳过**（§A）；err=0 → `global.SetTracerProvider(rax=itab 0x1af77a0 *sdktrace.TracerProvider→trace.TracerProvider, rbx=tp)`（0xd10774；上游 otel/internal/global/state.go:50 亲读）；
    - propagator：newobject(0xf52ac0 32B){itab 0x1afe9a0 TraceContext, data=zerobase, itab 0x1afe9d0 Baggage, data=zerobase} → convTslice → compositeTextMapPropagator itab 0x1afea00 → `global.SetTextMapPropagator`（0xd107c0；state.go:79）——**propagation.NewCompositeTextMapPropagator(TraceContext{}, Baggage{})** 内联形态【直接观察】；
    - `otelgin.Middleware(o.otelOpts.ServiceName)`（0xd107e2 CALL 0xc39a20；rax=ServiceName.ptr/rbx=len；opts 变参空 rdi=rsi=rcx=0）→ `engine.Use(otelgin mw)`（0xd10816）。otelgin v0.29.0 源码不在缓存，Middleware(service string, opts …Option) 形态与空 opts 调用锚定。
13. **prometheus**（0xd10823-0xd10a0e）：`if !o.disablePrometheus`（0xd10823 cmpb opt+0x04）：
    - 拷贝 opt+0x08..0x60（88B PrometheusOpts）到 Init 参数区（0x260(rsp) 起）；
    - `env.active.Value()`（0x1088b-0x108a0，fun[2] 槽）→ idc 参数（0x270/0x278(rsp)）；
    - `prometheus.Init(o.prometheusOpts.AppName, env.active.Value(), o.prometheusOpts.WatchPath, o.prometheusOpts.HistogramBuckets)`（0xd10993 CALL 0xcf9160；与已交付签名 `Init(appname, idc string, watchPath []string, buckets []float64)` 逐参吻合）；
    - `MetricsServerStart(path, port)`（0xd109d3 CALL 0xcf9740）参数缺省三连（0xd10998-0xd109cf）：path.ptr==0 → 0x10f7d22 **"/gometrics"**（10B 亲读）、path.len==0 → 10、port==0 → **0x46a1=18081**。即缺省 metrics 端点 = `:18081/gometrics`；
    - `engine.Use(静态 funcval 0x19bfcf0)`（0xd109e4-0xd10a0e）——0x19bfcf8? 不：0x19bfcf0→code **0xd14420 = New.PrometheusAccessLogger.func7**（funcval 目标 qword 亲读）。**顺序：cors → func1 → otelgin → func7**。
14. **func2 Use**（0xd10aad-0xd10b49）：newobject(0x1027040 24B){code=New.func2, captured=(logger, options, whitelist map)}→ `engine.Use(func2)`（0xd10b49）。**func2 第二捕获 = options 对象本身**（非 mux——0xd0ae0 mov 0xd8(rsp)，0xd8(rsp)=options；任务简报"捕获 mux"此处纠正）。
15. **noMethod/noRoute 链装配**（0xd10b4e-0xd10fc2）：静态 funcval 0x19bfce8 → code **0xd0e1a0 = gin-core.DisableTrace**（funcval 目标 qword 亲读）。两轮同模板：
    - `engine.noMethod = []gin.HandlerFunc{ fv{func8, DisableTrace} }`（engine+0x108/0x110/0x118 写入，0xd10c5c-0xd10c35）；
    - `engine.allNoMethod = combine(engine.RouterGroup.Handlers, engine.noMethod)`（makeslice(len+1)+typedslicecopy 两段，写入 engine+0xd8/0xe0/0xe8=allNoMethod，0xd10d3b-0xd10d87）；
    - `engine.noRoute = []gin.HandlerFunc{ fv{func9, DisableTrace} }`（engine+0xf0/0xf8/0x100，0xd10e82-0xd10e5b）；
    - `engine.allNoRoute = combine(Handlers, noRoute)`（engine+0xc0/0xc8/0xd0=allNoRoute，0xd10f7d-0xd10fbb）。
    **"too many handlers" 守卫**（0xd10c73/0xd10ea4 `cmp $0x3f,%rbx; jge panic`）：合并后链长 ≥64 → gopanic("too many handlers" 0x10ff621 17B 亲读)。gin v1.10.0 无此守卫——gin-core 自定义上限【直接观察】。两轮边界检查 `cmp %rcx,%rax; ja panicSliceB`（0xd10cf1/0xd10f23）为编译器常规界检。
    等效语义【推断】：`engine.NoRoute/NoMethod(DisableTrace)` 的 combineHandlers 手展开——404/405 响应前统一挂 DisableTrace 关 trace。
16. **健康端点**（0xd10fc2-0xd1103a）：`root := mux.Group("/system")`（0x10f3d14 7B 亲读，handlers 空）→ `root.GET("/health", fv{code=New.func3 0xd142c0})`（0x10f3d1b 7B 亲读；静态 funcval 0x19bfcf8→0xd142c0 亲读；GET 经 itab fun[2] 动态派发 0xd1101b-0xd1103a）。
17. **返回**（0xd1103c-0xd11057）：(itab 0x1afb838, mux, nil, nil)。

## D. 闭包族逐函数

### New.func1 (0xd13420, 224B) — recover 中间件（gin.HandlerFunc）
```go
func(c *gin.Context) {
    defer func1.1(logger)   // open-coded defer（0x17(rsp) 位图+0x18/0x20 捕获槽）
    c.Next()                // gin Context.Next 完整内联（index@0x68 自增、handlers@0x50/0x58 遍历、panicIndex 界检）
}
```
gin.Context 布局亲读核对：writermem 32B + Request@0x20 + Writer@0x28(iface) + Params@0x38 + handlers.ptr@0x50/len@0x58/index@0x68（v1.10.0 context.go 亲读一致）。

### New.func1.1 (0xd13500, 512B) — panic 日志（deferred）
```go
func(logger *zap.Logger) {
    if r := recover(); r != nil {          // gorecover 0xd1352b
        logger.Error("got panic",          // 0x10f69e0 9B
            zap.String("panic", fmt.Sprintf("%+v", r)),   // 键 0x10eef12 5B；fmt 0x10e996d "%+v" 3B；zapcore.StringType=15（movb $0xf）
            zap.String("stack", string(debug.Stack())))   // 键 0x10eef17 5B；debug.Stack 0xab4100+slicebytetostring
    }
}
```
**不 re-panic**（无 panic 调用）；func2.1 的 recover 与此独立（两处同串不同闭包）。

### New.func2 (0xd11320, 1408B) — 请求前处理中间件（捕获 logger/options/whitelist map）
```go
func(gc *gin.Context) {
    cc := contextPool.Get().(*context)      // 0x2241818 pool；类型断言 0x10cfda0 *context 精确比（jne→panicdottypeE 0xd1184d）
    cc.ctx = gc                             // 0x113dc mov %rcx,(%rbx)
    defer func2.2(cc)                       // open-coded defer 位图 bit0（0x110(rsp) 槽）
    cc.init(gc)                             // (*context).init 0xd0b540（无参接收者调用）
    cc.setLogger(logger)                    // 0xd0c3e0
    ip := ip-tools.GetClientIP(cc.Request())   // 0xc3a8c0；Request 经 fun[37]（0xd0d4c0）
    inner := ip-tools.IsInnerIP(ip)            // 0xc3aa20
    cc.setClientIP(ip); cc.setIsInner(inner)   // 0xd0d7e0 / 0xd0d8e0
    if o.debugQueryArg != "" {                 // opt+0x80/0x88
        cc.setDebugVal(gc.Query(o.debugQueryArg))   // gin Query 0xb946c0；setDebugVal 0xd0df20
    }
    if !whitelist[gc.Request.URL.Path] {       // mapaccess1_faststr(0xf8c4a0)；Path=Request.URL+0x38 亲读
        if v := cc.GetHeader("TRACE-ID"); v != "" {   // 0x10f5697 8B 亲读；GetHeader fun[14] 0xd0cd00
            cc.setTrace(trace.New(v))          // trace.New 0xa5cb60（复用传入 trace）
        } else {
            cc.setTrace(trace.New(""))         // 新建 trace
        }
        if !o.withoutTraceID {                 // opt+0x91
            cc.SetLoggerTraceID(cc.Trace().TraceID())   // Trace fun[56] 0xd0bce0 → trace.T fun[4]（itab+0x38）→ SetLoggerTraceID 0xd0c1c0
        }
        if o.enableLogRequestID && !whitelist[gc.Request.URL.Path] {   // opt+0x90；白名单二次判定【直接观察，冗余条件如实记录】
            rid := cc.GetHeader("X-REQUEST-ID")       // 0x10f9df5 12B
            if rid != "" {
                cc.Set("_request_id_", rid)           // 键 0x10f9ddd 12B；Set fun[43] 0xd0bc00
            } else {
                t := trace.New("")
                rid = fmt.Sprintf("%s%s", t.X, t.Y)   // fmt 0x10ea59b "%s%s" 4B；两参来自 trace.Trace 结构 @+0x8/+0x10 字段（traceID/spanID【推断，pkg/trace 已交付面】）
                cc.Set("_request_id_", rid)
            }
            cc.SetHeader("X-REQUEST-ID", rid)          // fun[45] 0xd0cd60
            cc.SetLoggerRequestID(rid)                  // 0xd0bfa0
        }
    }
    // 手动展开 c.Next()（0xd117d7-0xd11816，与 func1 同模板）
    // open-coded defers LIFO：func2.1（响应面，0xc0(rsp) 闭包）→ func2.2（release）
}
```
func2.1 闭包捕获：{logger, cc itab, cc data, options, gc, time.Now() 三字}（0xd11748-0xd117c2 逐槽亲读）——**startTime 在 func2 入口取**（0xd1136e time.Now）。

### New.func2.1 (0xd118a0, 6944B, 1173 指令) — 响应面 defer。分六段：
**段 1 panic 分支**（0xd11925-0xd11bdc）：
```go
if r := recover(); r != nil {
    stack := string(debug.Stack())
    logger.Error("got panic", zap.String("panic", fmt.Sprintf("%+v", r)), zap.String("stack", stack))
    // 键同 func1.1（0x10eef12/0x10eef17）；Error 0xad2260
    cc.AbortWithError(errno{500, 10564, "Internal Server Error"})   // newobject(0x1043160)：+0x0=0x1f4=500、+0x8=0x2904=10564、+0x10=串 0x1104984 21B；itab 0x1b04b78 *errno.err→errno.Error；经 cc.fun[0]=AbortWithError 单参 errno.Error（§0 签名）
    if o.panicNotify != nil {              // opt+0x60
        o.panicNotify(cc, r, stack)        // funval 调用：寄存器 (cc itab/data, panic val/typ, stack ptr/len) 与 OnPanicNotify 签名互证
    }
}
```
**段 2 404 静默**（0xd11be4-0xd11c06）：`if gc.Writer.Status() == 404 { return }`——Writer iface @gc+0x28/0x30，fun[6]=Status（gin.ResponseWriter 10 方法序，§0）；0x194=404；je 0xd11f54 直接返回。
**段 3 JSONP 成功响应**（0xd11c0c-0xd11f3f）：
```go
if payload := cc.getPayload(); payload != nil {   // fun[62] getPayload（itab+0x208）
    gc.JSONP(200, map[string]any{                 // gin JSONP 0xb97ae0；code=0xc8=200
        o.payloadField.Errno  | "errno":   int64(0),        // 键缺省串 0x10eef1c 5B；int64 值 = 静态 0x1af0e48 qword=0 亲读；type f3a640=int64
        o.payloadField.Message| "message": "success",       // 缺省串 0x10f3d29 7B；值 = 静态串 0x1af1ce0 {0x1118203?→ptr,len=7 "success"} 亲读
        "data":  payload,                                   // 键 0x10ea59f 4B 亲读（固定，不经 payloadField.Data）
        "_dbg":  cc.GetDebugOutput(),                       // 键 0x10ea5a3 4B；fun[13]=GetDebugOutput；值类型 f28b20 [][]any
    })
}
```
**键名可配置**：Errno/Message 取自 opt.payloadField（非空 cmovne 缺省 "errno"/"message"，0xd11c8c-0xd11ce9）；"data"/"_dbg" 固定。**注意**：payloadField.Data 字段（opt+0xb8）在本函数未被读取【直接观察】——Data 键名固定 "data"。
**段 4 trace/请求上下文采集**（0xd11f5d-0xd12013）：
```go
t := cc.Trace()                              // fun[56]
if t == nil { → 段 6 简化分支（0xd12f9e） }
t.(*trace.Trace)                             // itab 精确比 0x1b057f0；失败 panicdottypeI 0xd12fa7（恒应命中）
uri := url.unescape(gc.Request.URL.RequestURI(), 6)   // RequestURI 0x58f460 + unescape 0x58a800 mode=6
body := string(cc.RawData())                  // fun[35]=RawData 0xd130? 经 itab+0x130→fun[35]；slicebytetostring
```
**段 5 截断与状态**（0xd12018-0xd1246b）：`if o.disableTraceBigInfo { if len(body) > 1000 { body=""; }; if len(uri) > 1000 { uri="" } }`（opt+0x02、cmp $0x3e8、cmovg 置 0——双值同截）；日志载荷结构 newobject(0x1055a40)（method/uri/body/status 槽装配，首字段 "un-limit" 0x10f56cf 8B——截断标记【推断】）；`http.StatusText(status)`（0xd12244）+ `time.Since(startTime)` ×2（0xd12271/0xd1246b，双分支各算一次）。
**段 6 日志输出**（0xd124cb-0xd12f90 + d13060 环）：九个 zap.Any 字段（键串逐一亲读）：
`trace_info`(0x10f7d40, 值=trace 对象 0x1055ce0 类型)、`method`(0x10effe0)、`path`(0x10e9f1f)、`http_code`(0x10f69e9, int64)、`business_code`(0x10fafa6)、`success`(0x10f3d22, bool/staticuint64s)、`cost_seconds`(0x10f9e01, **float64** type f3a600)、`trace_id`(0x10f5687)、`error`(0x10eb0d8, multierr)→ `logger.Info("core-interceptor", fields)`（0x10fe1e8 **16B** 亲读；0xad2120 Info）。
**errors 聚合**（0xd12fe1-0xd1317c）：`err = multierr.Append(err, gc.Errors[i].Err)` 循环（itab 0x1af77c0 *gin.Error→error；go.uber.org/multierr.Append 0xa9b980 ×2）——gin.Errors 全链错误进 "error" 字段。
**index≥63 保护分支**（0xd11d04→0xd13060，入口 0xd11cfd `cmpb $0x3f,0x68(%r9)`）：gc.index≥63 时走 Errors multierr 环 + `cc.abortError()`（fun[60]，返回 errno.Error 接口）→ 有错误再构造 {errno, message, _dbg} map → `gc.JSONP(200, ...)`（0xd13355）——**handler 链深度保护的响应面**，与 New 的 64 上限守卫呼应【直接观察】。
panic 分支与常规分支结束后**不 re-panic**【直接观察】。

### New.func2.2 (0xd133c0, 96B)
`defer releaseContext(cc)` 的编译器 thunk：funcval {code=func2.2, captured=(itab 0x1b13918, cc)}，体 = `releaseContext(rax=itab, rbx=cc)`（0xd0b4a0）。与 func8.1/func9.1/router.go wrapHandlers.func1.1 同模板（同源多实例）。

### New.func3 (0xd142c0, 352B) — /system/health handler（gin.HandlerFunc，静态 funcval 0x19bfcf8）
```go
func(c *gin.Context) {
    c.Payload(&struct {
        Timestamp   time.Time `json:"timestamp"`
        Environment string    `json:"environment"`
        Host        string    `json:"host"`
        Status      string    `json:"status"`     // "ok"（0x10e9078 2B 亲读）
    }{time.Now(), env.active.Value(), c.Host(), "ok"})
    // goresym 匿名结构（json tag 亲读）；Host 经 fun[20]（itab+0xb8）；Payload 经 fun[31]（itab+0x110）
}
```
任务简报“time.Now+newobject 推断用途”定谳为健康端点载荷。

### New.wrapHandlers.func8/func9 (0xd11220/0xd11120, 各 160B) + func8.1/func9.1 (0xd112c0/0xd111c0, 各 96B)
与已交付 router.go wrapHandlers.func1/func1.1 **逐指令同构**（仅 funcval 指针不同；33 指令逐一比对一致）：`cc := newContext(gc) → defer funcX.1(cc) → h(cc) → releaseContext`，h = 静态 funcval 0x19bfce8 → **gin-core.DisableTrace**。定性「同源函数多实例」，不需独立实现【直接观察】。
- New.WrapH **不适用**该定性：func6 是独立语义（http.HandlerFunc 桥接，见下）。

### DisableTrace (0xd0e1a0, 96B) — 包级函数（gin.HandlerFunc 类型，w12 增补消费面）
```go
func(c Context) { c.disableTrace() }   // itab+0x200 = fun[61] = (*context).disableTrace 0xd0bee0
```
签名 = func(Context)（core.HandlerFunc 同形——gin 链槽为 gin.HandlerFunc，此处实参为 Context 接口 (rax=itab, rbx=data)【直接观察】；func8 传入的正是 newContext 返回的 Context 接口）。

### New.WrapH.func6 (0xd13700, 128B) — utils.go:48
```go
func(c *gin.Context) {
    h.ServeHTTP(c.Writer, c.Request)
    // h = 捕获的 http.Handler（funcval captured (itab, data)）
    // c.Writer (gin.ResponseWriter) 经 convI2I(0x40fe80, 目标接口 type 0xfbfaa0) 转 http.ResponseWriter 后传参
    // ServeHTTP = h.itab.fun[0]（itab+0x18）
}
```
convI2I 目标 0xfbfaa0 = http.ResponseWriter 接口类型【推断，goresym Interfaces 比对】；源级形态 `func WrapH(h http.Handler) gin.HandlerFunc { return func(c *gin.Context) { h.ServeHTTP(c.Writer, c.Request) } }`【推断】。consumers：swagger Handler 装箱（§C-8）。

### New.Layout.func4 (0xd137a0, 96B) / New.DefaultModelsExpandDepth.func5 (0xd13780, 32B)
```go
func4: func(c *httpSwagger.Config) { c.Layout = "BaseLayout" }    // 写 c+0x88(ptr)/0x90(len)，捕获串 0x10f7d2c
func5: func(c *httpSwagger.Config) { c.DefaultModelsExpandDepth = -1 }  // 写 c+0x98，捕获 movq $-1
```
字段偏移 0x88/0x98 亲读；上游 http-swagger v2.0.2 源码不在缓存，Config 字段名 Layout/DefaultModelsExpandDepth 为 swag v1.16.3 生态通名【推断】+ 偏移直接观察。DWARF 源位 swagger.go:124/139。

### New.PrometheusAccessLogger.func7 (0xd14420, 352B) — 静态 funcval 0x19bfcf0（Use 直接挂载）
```go
func(c *gin.Context) {
    start := time.Now()
    c.Next()                       // gin Next 0xb935a0（非内联，独立调用）
    fv := new(32B funcval){code=func7.1, captured=(c, start.wall, start.ext, start.loc)}
    go fv()                        // runtime.newproc 0x448540 —— **每请求一个 goroutine**【直接观察】
}
```

### New.PrometheusAccessLogger.func7.1 (0xd14500, 1312B) — goroutine 体
```go
func() {
    pw := prometheus.GetWrapper()          // 0xcf9920（多次调用，每次重取）
    if pw == nil {
        logrus.Warn("need to init prometheus!!!")   // 0x110b2e7 26B（静态串头 0x1af1d10 亲读）
        return
    }
    method := c.Request.Method             // Request+0x0/0x8
    path := c.Request.URL.Path             // URL+0x38/0x40
    status := c.Writer.Status()            // fun[6]（10 方法序）
    if !prometheus/middlewares.inArray(path, pw.WatchPath) {   // 0xcf9fe0；WatchPath=prom+0x20 slice
        return                             // 静默（无日志）【直接观察】
    }
    p.QpsCountLog(QPSRecord{Api: path, Method: method, Code: status, …})    // 0xcf9940；记录 64B 栈模板（movups 零值模板+逐槽覆写 path/method，Module 空，Times 见 fastrand 注）
    p.LatencyLog(LatencyRecord{Time: time.Since(start), Api: path, Method: method, …})  // 0xcf9c60
    if fastrand() … { /* 采样位存 0xbc(rsp)，消费点未观测到显式比较【未验证】 */ }
    logrus.WithFields(logrus.Fields{
        "method": method, "path": path, "status": status(int64), "latency": cost(int64, 0x105f280=time.Duration type),
    }).Debug("[app level]prometheus access logger")   // 串 0x1118203 35B（静态串头 0x1af1d00 亲读）；WithFields 0xa77d60 / Debug 0xa77060
}
```
logrus v1.9.3 源码不在缓存；WithFields/Debug/Warn 调用锚定于符号。**任务简报“QpsCountLog/LatencyLog/logrus WithFields/Debug/Warn 字段名、fastrand 用途、GetWrapper 键”逐项落地**：字段名 = method/path/status/latency 四键亲读；Debug 消息 = "[app level]prometheus access logger"；Warn 消息 = "need to init prometheus!!!"；fastrand 值写栈后未观测消费点（采样推断标【未验证】）；GetWrapper 无参（无键）。

## E. tracerProvider (0xd13800, 1824B) + 三个 With* 闭包

**签名**【直接观察，ABI 拆分】：
```go
func tracerProvider(o OpenTelemetryOpts) (*sdktrace.TracerProvider, error)
// 返回 (rax=tp 具体指针, rbx=err.itab, rcx=err.data)；New 以 test rbx 判 err（0xd10760）
```
**不是** otel trace.TracerProvider 接口的实现——它是 gin-core 自有选项载体到 sdk provider 的构造函数；goresym 方法集无 tracerProvider 方法（三个 With* 是独立闭包非方法）【直接观察】。

主体控制流【直接观察】：
1. **exporter 分支**（0xd13854-0xd1390e）：
   - `o.StdoutTrace == false` → jaeger 分支；
   - `o.StdoutTrace == true` 且 `env.active.IsDev()`（fun[0] 槽 0x18(%rcx)）→ **stdouttrace.New([WithPrettyPrint()])**（0xd13909 CALL 0xc38e60；opts=[prettyPrintOption itab 0x1af77e0, data=staticuint64s+8]——`stdouttrace.WithPrettyPrint()` 静态选项 funcval；上游 config.go:56/75 亲读）；
   - `o.StdoutTrace == true` 且生产 → 落 jaeger 分支（test al 后 fallthrough）。
2. **jaeger 分支**（0xd1387a-0xd138c3）：`e := o.Endpoint; if e == nil { e = jaeger.endpointOptionFunc(tracerProvider.WithAgentEndpoint.func1 闭包{nil slice}) }`（默认 AgentHost/Port 环境构造，见 func1）→ `jaeger.New(e)`（0xc32bc0；单 EndpointOption 接口双字直传寄存器——variadic 1 元素的编译形态【推断，上游源码不在缓存】）→ *jaeger.Exporter（itab 0x1afb810 *Exporter→SpanExporter）。
3. **err 出口**（0xd13915-0xd13924）：`if err != nil { return nil, err }`（xor rax; ret——**New 端吞错**，§A）。
4. **Sampler**（0xd1392f-0xd13ac3）：
   - `o.Sampler != nil` → 用传入（0xd13943 jne 0xd13a8f）；
   - `o.Sampler == nil` → `TraceIDRatioBased(0.0001)`（0xc258c0；常量 $f64.3f1a36e2eb1c432d @0x1af0f58 亲读 = **1e-4**）→ `configureSamplersForParentBased([])`（0xc25cc0；上游 sampling.go:107/:182 亲读）= `ParentBased(TraceIDRatioBased(1e-4))` 等价（空 ParentBasedSamplerOption）；
   - **AlwaysSample 禁令**（0xd13aa0-0xd13ae1 + 0xd13eab）：`if s.Description() == alwaysOnSampler.Description() { panic("\`AlwaysSample\` is forbidden due to the storage pressure") }`——parentBased.Description() vs alwaysOnSampler.Description() memequal（上游 sampling.go:131 Description="AlwaysSample"）→ gopanic 串 0x112d551 55B 亲读。**用户显式传 AlwaysSample（或 ParentBased(AlwaysSample)）即 panic**【直接观察】。
5. **WithBatcher**（0xd13ae1 CALL 0xc245a0；上游 provider.go:286 亲读）：批处理 jaeger/stdout exporter。
6. **Resource**（0xd13b5b-0xd13d66）：属性构造（"service." 前缀串 0x10f9e0d 8B 亲读拼接 + `"idc"` 键 0x10e93d9 前 3 字节 + env 值【推断】）→ `resource.NewSchemaless(attrs…)`（0xc1f460；上游 resource.go:81 亲读）；schema 串 "https://opentelemetry.io/schemas/1.4.0" @0x111c96a 亲读（37B+）。
7. **NewTracerProvider**（0xd13e8b CALL 0xc22d00；opts 含 traceProviderOptionFunc itab 0x1af7820 装箱的 WithBatcher/WithResource/WithSampler func2/func3 闭包）→ 返回 (tp, nil)。

**With* 闭包**（非方法，捕获式选项）：
- **WithAgentEndpoint.func1**（0xd14040, 640B, DWARF uploader.go:57）：
  ```go
  func(ep *endpointOptions) {
      host := jaeger.envOr("OTEL_EXPORTER_JAEGER_AGENT_HOST", "localhost")   // 0x11123a9 31B / 0x10f69f2 9B 亲读；jaeger.envOr 0xc32b40
      port := jaeger.envOr("OTEL_EXPORTER_JAEGER_AGENT_PORT", "6831")        // 0x11123c8 31B / 0x10ea5a7 4B 亲读
      for _, o := range captured /* []jaeger.EndpointOption */ { o.Apply(ep) }   // 步进 16B iface 数组
  }
  ```
  【直接观察】（envOr 调用与循环体逐锚）；jaeger 上游 file:line 不可亲读（模块缺失）。
- **WithResource.func2**（0xd13fa0, 160B, DWARF provider.go:306——**注**：DWARF 行号指 gin-core vendor 源文件的行，非 otel 上游行）：
  ```go
  func(c *providerConfig) {
      envRes := resource.Environment()            // 0xc1fbe0；上游 resource.go:235
      res, err := resource.Merge(envRes, captured) // 0xc1f7c0；上游 resource.go:170
      if err != nil { otel.Handle(err) }           // 0xbf53a0——**错误只上报不阻断**
      c.Resource = res
  }
  ```
- **WithSampler.func3**（0xd13f20, 128B, DWARF provider.go:343）：
  ```go
  func(c *providerConfig) { if captured != nil { c.Sampler = captured } }   // iface 非空判定 test rax
  ```

## F. 副作用清单（goroutine/端口/env）

| 副作用 | 锚点 | 内容 |
|---|---|---|
| goroutine | func7.1 经 newproc 0xd144c4 | **每请求一个**（PrometheusAccessLogger 记录 goroutine）；New 本体不起 goroutine |
| 绑端口 | MetricsServerStart 0xd109d3 | MetricsPort 缺省 **18081**（0x46a1）；MetricsPath 缺省 "/gometrics"；port==0/len==0 时落缺省（cmove 序 0xd10998-0xd109cf）——MetricsServerStart 内部 http.ListenAndServe（已交付面），**New 调用即启动监听**【直接观察+已交付面】 |
| env：API_DOC | os.Getenv 0xd101a3 | 非空才注册 swagger |
| env：QIHOO_IDC | pkg/env init（非 New 直读） | env.active.Value()/IsDev()/IsPro() 间接消费（Value→idc/横幅/health；IsDev→stdouttrace 门控；IsPro→pprof 门控） |
| env：OTEL_EXPORTER_JAEGER_AGENT_HOST/PORT | jaeger.envOr 0xd14084/0xd140ab | jaeger agent host/port（缺省 localhost/6831） |
| stdout 直印 | Fprintln ×5 | env 横幅、pprof、swagger、prometheus、browser（绿色 ANSI 包裹；IsPro() 时 pprof 横幅跳过 0xd100cc） |
| browser.Open | 0xd10590 | enableOpenBrowser 非空时开浏览器 |
| gin.SetMode("release") | 0xd0fac4 | 全局 gin 模式强制 |

**测试面可行性建议**（基于证据，不臆造）：
- 端口：传 `PrometheusOpts{MetricsPort: 0, MetricsPath: ""}` 不行——**0 即触发缺省 18081**（cmove 判 0）。避端口需传入非零非常用端口（如经 WithPrometheusOptions 自定义 MetricsPort）；或 `disablePrometheus=true` 选项跳过整个块（opt+0x04）。
- 浏览器：enableOpenBrowser 缺省空串即不触发 ✓。
- swagger：不设 API_DOC env 即跳过 ✓（os.Getenv 空）。
- otel：otelOpts 零值（ServiceName==""）即跳过 ✓；若 ServiceName 非空且 exporter 构造失败，New 吞错返回空 mux（测试需注意该路径副作用为零）。
- pprof：生产环境（QIHOO_IDC 非 dev）不注册 ✓；dev 环境注册 /debug/pprof/*（无端口，同 engine）。
- 白名单路径（/system/health 等）进 func2 后不建 trace——health 端点请求零 trace 副作用。

## G. 字符串/常量表（本族全部 rodata 引用，VA+长度+内容）

**New 主体**：`logger required`(0x10fcb9a,15,err) · `release`(0x10f3d0d,7,mode) · `gin mode unknown: `(0x1100ab3,18) · ` (available mode: debug release test)`(0x111b2f4,37) · `* [register env %s]`(0x1102032,19) · `\x1b[32m%s\x1b[0m`(0x10f8d63,11,绿色 fmt ×4 处) · 白名单 14 键（§C-4，VA 0x10f7d22/0x10faf99/0x1103598/0x11035ac/0x1102045/0x1100ac5/0x1102058/0x1100ad7/0x1105d9e/0x10ff610/0x1100ae9/0x1109d5b/0x10f9de9/0x10fbe17）· `API_DOC`(0x10f3bee,7) · `BaseLayout`(0x10f7d2c,10) · `* [register pprof]`(0x1100afb,18) · `* [register swagger]`(0x11035c0,20) · `GET`(0x10e9364,3) · `/docs/*any`(0x10f7d36,10) · cors 方法串 6（§C-9）· `*`(0x1aed948,1,cors origins/headers) · `* [register open browser '`(0x110b2cd,26) · `']`(0x10e9076,2) · `/system`(0x10f3d14,7) · `/health`(0x10f3d1b,7) · `too many handlers`(0x10ff621,17) · `HEAD`(0x10e9efb,4)。

**func1.1/func2.1 共用**：`%+v`(0x10e996d,3) · `panic`(0x10eef12,5) · `stack`(0x10eef17,5) · `got panic`(0x10f69e0,9)。

**func2**：`TRACE-ID`(0x10f5697,8) · `X-REQUEST-ID`(0x10f9df5,12) · `_request_id_`(0x10f9ddd,12) · `%s%s`(0x10ea59b,4)。

**func2.1**：`errno`(0x10eef1c,5,键缺省) · `message`(0x10f3d29,7,键缺省) · `success`(经静态串头 0x1af1ce0→0x1118203 区域) · `data`(0x10ea59f,4) · `_dbg`(0x10ea5a3,4) · `un-limit`(0x10f56cf,8) · zap 键 9：`trace_info`(0x10f7d40) `method`(0x10effe0) `path`(0x10e9f1f) `http_code`(0x10f69e9) `business_code`(0x10fafa6) `success`(0x10f3d22) `cost_seconds`(0x10f9e01) `trace_id`(0x10f5687) `error`(0x10eb0d8) · `core-interceptor`(0x10fe1e8,16,Info 消息) · `Internal Server Error`(0x1104984,21,errno msg)。

**func3**：`ok`(0x10e9078,2)。

**func7.1**：`method`(0x10effe0,6) · `path`(0x10e9f1f,4) · `status`(0x10efff8,6) · `latency`(0x10f3d30,7) · `[app level]prometheus access logger`(0x1118203,35) · `need to init prometheus!!!`(0x110b2e7,26)。

**tracerProvider/func1**：`service.`(0x10f9e0d,8) · `idc`(0x10e93d9) · `https://opentelemetry.io/schemas/1.4.0`(0x111c96a,37) · `OTEL_EXPORTER_JAEGER_AGENT_HOST`(0x11123a9,31) · `localhost`(0x10f69f2,9) · `OTEL_EXPORTER_JAEGER_AGENT_PORT`(0x11123c8,31) · `6831`(0x10ea5a7,4) · panic 串(0x112d551,55)。

**数值常量**：ginMode=1(Release)；采样率 1e-4（0x1af0f58 f64）；errno{500,10564}；端口 18081(0x46a1)；链长上限 63/64；截断阈 1000(0x3e8)；JSONP code 200(0xc8)；404(0x194)；白名单 map hint 14；swagger configs len 2。

## H. 与 harness 替身面差异清单（登记时须镜像修正）

| # | 替身面 (m040w5 gin_core.go) | 真实面（本报告） |
|---|---|---|
| 1 | `PrometheusOpts{Appname, WatchPath, Buckets, MetricsPath, MetricsPort}` | 字段名 **AppName / HistogramBuckets**（布局/类型同）——configs.PrometheusConfig（Appname/Buckets）与之非 identical，frozen router.go:76 的“转换”记法须实现为逐字段构造 |
| 2 | `options{logger, disableProf, prom}`（3 字段） | **option 15 字段 312B**（§0）；Option=func(*option) 相同 |
| 3 | `New(logger, opts...) (Mux, error)` 直接返回 &mux | 装配链 §C（gin.New+SetMode+10 中间件/端点+noRoute/noMethod 链+health）；错误仅 nil-logger 一条；tracerProvider 失败吞错返回 (mux,nil) |
| 4 | 无 DisableTrace/noRoute/noMethod 概念 | engine.noRoute/noMethod = [DisableTrace 包装]，allNoRoute/allNoMethod 同步 combine，64 上限 panic "too many handlers" |
| 5 | 无 /system/health | mux.Group("/system").GET("/health", func3 Payload(timestamp/environment/host/status:"ok")) |
| 6 | 无 goroutine/端口副作用 | func7 每请求 goroutine + MetricsServerStart 绑 18081 缺省 |
| 7 | `WithDisablePProf` 设 o.disableProf | opt+0x00 disablePProf=true（movb $0x1）✓ 形状一致 |
| 8 | `WithPrometheusOptions` 设 o.prom | opt+0x08 88B wbMove ✓ 形状一致（字段名差 §1） |

**已交付面连带偏差**（非替身面，登记记录用）：context.go 接口声明的 8 处签名差异（§0 core.Context 表）+ 4 个 dead 未导出方法名（setAlias/setQihooUser/setUserID/setUserName，unreachableMethod 槽）。

## I. 风险与未决（UNKNOWN 明细）

1. **六个上游模块源码不在本地模块缓存**：jaeger v1.5.0（envOr/New/endpointOptions/WithAgentEndpoint 上游行）、otelgin v0.29.0（Middleware 形态）、gin-contrib/pprof v1.3.0（RouteRegister 参数表）、rs/cors v1.8.0（Options 字段偏移）、http-swagger v2.0.2（Handler 返回型/Config 字段名）、logrus v1.9.3。相关结论已给二进制锚点；实现时若取回源码须复核 jaeger.New 的 variadic 传递形态与 httpSwagger.Config 的 0x88/0x98 字段名。
2. **jaeger.New 单 EndpointOption 直传寄存器**（0xd138bd-0xd138c3）：variadic slice 的三寄存器形态未出现——上游 New 签名是否 `New(opts ...EndpointOption)` 待源码裁决【未验证】。
3. **func2.1 zap.Any "trace_info" 值结构**（type 0x1055ce0）与 "business_code" 值来源（响应 JSONP errno? payload?）的逐槽语义未完全展开（d124d7-0xd12590 区间只锚了类型与键）——实现面需按 zap.Any(键, 值) 等价改写，值语义在 9 字段中 trace_info/business_code 两项标【未验证】。
4. **func7.1 的 fastrand**：值写 0xbc(rsp) 后未观测到显式消费点——采样/随机用途【未验证】；QPSRecord.Times 赋值源同样未单点定位（栈模板拷贝）。
5. **func2.1 段 4 的 url.unescape mode=6**：net/url 的 encoding 常量 1-5 之外取值 6 的语义（上游 url.go 未逐行核对）【未验证】——实现可等价用 url.PathUnescape 或照抄 mode 参数后以行为测试校准。
6. **StaticFS/LoadHTMLGlob 的条件判定顺序**（AssertRelativePath.len 与 AssetFileDirectory.len 双判）已锚；HtmlTemplateDirectory 与 FuncMap 的与/或边界（0xd1003a/0xd1004d 两判）已锚但模板 FuncMap 注入 t.FuncMap 的具体点未逐槽展开（LoadHTMLGlob 内部承担）——低风险。
7. **module/task 编排注意**：New 依赖已交付面（context 族 75 函数、router/mux 族 31、pkg/trace、pkg/env、ip-tools、pkg/browser、pkg/errno、prometheus 包、quc/entity.UserInfo）；func2.1 依赖的 `(*context).getPayload/abortError/disableTrace` 等未导出方法须在 context_impl.go 已有实现面核销；冻结 app 面编译契约以 configs.PrometheusConfig 与 gin-core.PrometheusOpts 的**逐字段构造**为前提（§B），实现面字段名偏差将直接破坏 router.go:75-79 编译。

—— 证据可复查性：本报告全部 VA/串/字段偏移可经 objdump -d --start-address/--stop-address 与 python3 rodata 直读复核；goresym 类型以 Types/Interfaces 条目 VA 引用。


---

## J. 实施轮勘误（S-20261216-003，实施子代理 asm 复核后主会话裁决，原文保留不改）

1. **"too many handlers" 守卫**：非 gin-core 自定义——gin v1.10.0 combineHandlers 自带 assert1（abortIndex=63，finalSize≥63 即 panic）；§C-15 的「64 上限」「gin v1.10.0 无此守卫」表述作废；noRoute/noMethod 装配 = engine.NoMethod/NoRoute(wrapHandlers([]HandlerFunc{DisableTrace})) 内联展开（gin v1.10.0 engine.noRoute=handlers 直接赋值形态）。
2. **func2 rid 兜底串**：fmt.Sprintf 实参 = "REQ_"（0x1af1cd0 亲读）+ t.Identifier 单串——§D func2 的「%s%s 两参来自 traceID/spanID 双字段」误读作废。
3. **resource 属性键**："service.name"（§E-6 的 8B "service." 截断误读）+ "idc"；schema 经 resource.NewWithAttributes（NewSchemaless 调用+schemaURL 直存 = v1.11.2 内联形态）。
4. **func2.1「index≥63 保护分支」**：实为 gc.IsAborted() 分支（abortIndex=63；abortError 非空才 JSONP{errno:int64(businessCode),message,dbg}；business_code 常规路径恒 0、abort 路径取自 abortError）；panic 路径 500 头+JSONP 10564 经此分支。
5. **jaeger.New v1.5.0**：单 EndpointOption 形参（非 variadic）。
6. **归属裁决（主会话 DWARF 全路径+itab 直读）**：WithSampler.func3/WithResource.func2 = otel/sdk 自有（provider.go:343/:306）；WithAgentEndpoint.func1 = jaeger 自有（uploader.go:57）；WrapH.func6 = gin.WrapH（gin utils.go:48）；Layout.func4/DefaultModelsExpandDepth.func5 = http-swagger/v2 自有（swagger.go:124/:139）；PrometheusAccessLogger.func7/7.1 = go-lego prometheus/middlewares 包 PrometheusAccessLogger()（prometheus.go:23/:28）——七个符号均上游再生闭包（同工具链同版本逐指令/近逐指令同形，func7.1 SSE vs GPR 装载宽度为编译器调度差如实披露），gin-core 源面调上游构造，不手写。
7. **errno.err 构造**：跨包不可复现（原始完全内联+死码消除）→ gin-core 内 internalErrno 等价实现（行为面同：GetHttpCode→AbortWithStatus(500)+Set 存储+abortError 断言回取；itab 具体型偏差披露）。
8. **func7.1 fastrand**：值写栈无任何消费点（duffzero+fastrand 死值）——未复刻，行为面无观测差，UNKNOWN 在册。
9. **浮动勘误**：§0 PrometheusOpts 字段名/option 15 字段/Context 接口 73 方法裁决经实施轮独立复核成立；再生等同性预检：WithSampler/WithResource/WithAgentEndpoint/WrapH/func4/func5/func7 七闭包 0 形状差全同。
