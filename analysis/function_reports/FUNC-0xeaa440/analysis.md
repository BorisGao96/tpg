# FUNC-0xeaa440 — `main.main.func9`（deferred logger.Sync）

## 行为（E2）
```
RDX=ctx; logger=X0(+8)      // 闭包 ctx={fn, logger}（main.main [RSP+0x68] 构造）
logger.Sync()                // CALL 0xad24e0 zap.(*Logger).Sync（logger.go:275）
```

## 语义要点
main.main 末尾开放编码 defer（[RSP+0x2f] 标志；main 返回路径 0xea9bc2 关标志 → 0xea9bd2 CALL RSI 执行）。关闭钩子 Close 返回（信号已触发、三钩子已跑完）后执行——**退出前最后的日志 flush**。Fatal 路径不经过此函数（zap.Fatal 内部自行 exit）。

## CALL 统计
total 2 = 直呼 2（Sync、morestack）。
