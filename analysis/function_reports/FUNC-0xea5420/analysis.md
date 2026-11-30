# FUNC-0xea5420 — `NewHTTPServer.func1`（后台同步 goroutine）

## 身份
闭包 `*struct{F uintptr; X0 *zap.Logger; X1 *router.resource}`（newobject 类型 0x1001800 直读）；由 NewHTTPServer 经 runtime.newproc(0xea5393) 启动（router.go:88）。

## 行为（E2）
```
RDX=ctx; logger=X0(+8); resource=X1(+0x10)
defer ctx2={func1.1, logger}          // 开放编码 defer，槽 [RSP+0x30]/标志[RSP+0xf]
iface = (resource+0x28, resource+0x30) // cache.Repo
CALL 0xea2ce0                          // crontab_service.(*service).SyncRedisLicenseInfo
       (service_sync_redis_freqlimit_info.go:56, FUNC-0xea2ce0)
RUN deferred func1.1                   // CALL RCX
```

## 角色勘误（相对 P05）
P05 启动树将本 goroutine 注释为"服务运行 goroutine"（router.go:88）。asm 实证：函数体唯一业务调用 = `crontab_service.(*service).SyncRedisLicenseInfo(cache.Repo)`（DB 确定边 0xea5489→FUNC-0xea2ce0），即 **Redis 许可/频控信息同步的后台任务**（与函数名 SyncRedisLicenseInfo 一致），并非 HTTP 服务循环。真正运行 HTTP 服务的是 main.main.func1（main.go:55，`(*http.Server).ListenAndServe`）。建议登记注记修正 P05 注释。

## CALL 统计
total 3 = 直呼 2（SyncRedisLicenseInfo、morestack 0x471d40）+ 间接 1（deferred func1.1 CALL RCX）。
