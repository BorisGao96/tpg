# FUNC-0xea4e00 — `app/internal/router.NewHTTPServer`（HTTP 服务装配器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func NewHTTPServer(logger *zap.Logger) (*router.Server, error)`（恢复；arg1 由 zap.Fatal 接收器 0xad2440 与 func1 闭包类型 `*struct{F;X0 *zap.Logger;X1 *router.resource}` 双证） |
| 源位 | router.go:30 |
| 量度 | entry 0xea4e00，body_end(excl) 0xea540f，body 1551B（291 指令）；master 槽位 1568B 含填充 |

## 装配链（E2 asm 逐段）
1. **nil 防御**：`logger==nil → (nil, pkg/errors.New("logger required"))`——CALL 0xa58220 `github.com/pkg/errors.callers`（栈追踪注入）+ newobject `*errors.fundamental`(0x1005b80)（msg 0x10fcb9a/15 "logger required" + stack）；错误 itab 0x1af6520=`(*errors.fundamental, error)`（rtype 直读解码）。
2. **resource**：newobject `*router.resource`(0x1065620, 80B)；logger→+0x10。
3. **SSE 服务器**：newobject `*sse.Server`(0x10957a0, app/pkg/r3labs/sse)——`runtime.makemap_small`×2（Headers/streams）+ ChanSize=0x400(1024) + 三布尔 +0x19/+0x1a=1、+0x1b=0 → resource+0x48。
4. **Redis 客户端**：CALL 0xa5dc60 `app/internal/pkg/cache.New`——实参寄存器被忽略，内部直读全局 `app/configs.config`(0x2261700) 后 cache.redisConnect；返回 `(cache.Repo, err)` → resource+0x28/0x30。err≠0 → 组 [1]zapcore.Field(0xf4bc60){key:"error"(0x10eb0d8/5), iface=err} → `zap.(*Logger).Fatal`(0xad2440) "new cache err"(0x10fabd7/13)。
5. **gin 引擎**：CALL 0xd0fa60 `gin-core.New(logger, opts...)`，opts=[2]gin-core.Option（DWARF 数组类型直证）：elem0 funcval 0x19bf310→**0xea58a0 `NewHTTPServer.WithDisablePProf.func2`**（无捕获；DWARF decl=vendor core.go:107——gin-core WithDisablePProf 内联后的闭包命名）；elem1 闭包 **0xea5520 `NewHTTPServer.WithPrometheusOptions.func3`**（捕获栈上 PrometheusOpts 88B，DWARF `noalg.struct{F;X0 PrometheusOpts}` 96B、core.go:149）。err≠0 → `runtime.gopanic`(0x43cbc0)。
6. **Mux 入 resource**：`resource+0x00/0x08 = (itab, data)`（0xea52e1/0xea5302，与 P05 route_registration_evidence.json step2 逐地址互证）。
7. **中间件管理器**：CALL 0xea02e0 `middleware.New(logger, cache.Repo)`（B12 MOD-011）→ resource+0x38/0x40（0xea5323/0xea5340，P05 step3 互证）。
8. **后台 goroutine**：newobject `*struct{F;X0 *zap.Logger;X1 *router.resource}`(0x1001800){fn=0xea5420 func1, logger, resource} → `runtime.newproc`(0x448540)（router.go:88）。**角色勘误见 func1 报告：P05 树注释"服务运行 goroutine"不准确，实为 crontab Redis 同步任务。**
9. **路由注册**：CALL 0xea55c0 `setWebRouter(resource)`（router.go:99，P05 step4 互证）。
10. **返回**：newobject `*router.Server`(0x1007ba0, 48B){Mux+0x00=mux iface}；`return (srv, nil, nil)`。**Db(+0x10)/Cache(+0x20) 字段不赋值（保持 nil）**——直接后果见 main.main.func3/func4（关闭钩子运行时空转）。

## 未决问题
1. sse.Server 仅注入 chat_service（经 setWebRouter），本函数与路由注册中均无 SSE 端点注册调用——SSE 暴露机制静态不可见（P08 问题）。
2. gin-core.New 失败路径 panic(err) 与 cache 失败路径 Fatal(err)：两种失败语义并存，重建时需分别保留。
