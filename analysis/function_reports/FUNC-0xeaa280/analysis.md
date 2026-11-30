# FUNC-0xeaa280 — `main.main.func1`（HTTP 服务 goroutine）

## 行为（E2）
```
RDX=ctx; httpSrv=X0(+8); logger=X1(+0x10)      // 闭包类型 *struct{F;X0 *http.Server;X1 *zap.Logger}
err := httpSrv.ListenAndServe()                 // CALL 0x7b03a0 net/http.(*Server).ListenAndServe
if err != nil && err != http.ErrServerClosed:    // 全局 0x2242690（16B iface，symtab 直证）；runtime.ifaceeq 0x408980
    logger.Fatal("http server startup err",     // 0xad2440; msg 0x1106f7f/23
                 [1]zapcore.Field{key:"error", iface:err})   // 0xf4bc60/0x106d720
```

## 语义要点
1. 服务地址 ":8001"、Handler=Mux 由 main.main 构造（见 main.main 报告步骤 8）。
2. **http.ErrServerClosed 静默**：优雅关闭流程中 func2 的 Shutdown 会使 ListenAndServe 返回 ErrServerClosed——此分支静默返回（goroutine 自然退出），不产生错误日志。
3. 其余错误 → Fatal（进程退出）。启动失败（端口占用等）= 进程级失败。
4. goroutine 入口带编译器生成的 g._panic.argp 再锚定前导（见 FUNC-0x7ccfa0 报告对该前导的说明；本二进制共 11 个函数含此前导，覆盖全部 go 语句闭包）。

## CALL 统计
total 6 = 直呼 6（ListenAndServe、ifaceeq、newobject、zap.Fatal、morestack 等）。
