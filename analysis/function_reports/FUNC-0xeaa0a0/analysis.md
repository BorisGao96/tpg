# FUNC-0xeaa0a0 — `main.main.func2`（关闭钩子 1：HTTP server）

## 行为（E2）
```
RDX=ctx; httpSrv=X0(+8); logger=X1(+0x10)
ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
        // CALL 0x53ea60; parent 类型 0x1b007b0(backgroundCtx) 挂 runtime.zerobase(0x2298dc0)；
        // 超时常量 0x2540be400 = 10,000,000,000ns = 10s
defer cancel()                                   // 槽 [RSP+0xd0]，退出前 CALL RAX
err := httpSrv.Shutdown(ctx)                     // CALL 0x7af9a0 net/http.(*Server).Shutdown
if err != nil: logger.Error("server shutdown err", zap error field)   // 0xad2260; msg 0x1101b5f/19
else:         logger.Info("server shutdown success")                  // 0xad2120; msg 0x1106f68/23
```

## 语义要点
1. 唯一真正生效的优雅关闭钩子：func3/func4 因 router.Server.Db/Cache 恒为 nil 而空转（见其报告）。**本构建的优雅关闭=只关 HTTP server，DB/Redis 连接不主动 Close**。
2. 10s 超时上限覆盖 Shutdown 的连接排水期。

## CALL 统计
total 8 = 直呼 7（WithTimeout、Shutdown、newobject、zap Error/Info、wb 族、morestack）+ 间接 1（deferred cancel CALL RAX）。
