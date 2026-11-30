# FUNC-0xea54c0 — `NewHTTPServer.func1.1`（deferred panic 兜底）

## 行为（E2）
```
RAX = &caller.defer_slot          // 开放编码 defer 的 argp 槽（gorecover 参数）
err := runtime.gorecover(RAX)     // 0x43d300
if err != nil:
    logger.Fatal("panic recover route go func err")  // 0xad2440; msg 0x1112045/31
```
闭包 ctx={fn, logger}（func1 栈上 [RSP+0x20] 构造）。

## 语义要点
1. recover 非零 → `zap.(*Logger).Fatal`——**Fatal 内部 os.Exit(1)**：后台同步任务的任何 panic 将以 fatal 日志终止整个进程（不是 goroutine 孤立崩溃，也不是静默吞掉）。重建时必须保留该"panic 即退进程"语义。
2. 消息字面量 "panic recover route go func err"（31 字节 ELF .rodata 实读）。

## CALL 统计
total 3 = 直呼 3（gorecover 0x43d300、zap.Fatal 0xad2440、morestack 0x471d40）。
