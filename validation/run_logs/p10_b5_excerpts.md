# P10-B5 轮前独立验证批摘录（EV-P10-004；ART-P10-0007）

- 背景：P10-B5=P10 阶段 4 收口批（业主 D1-D6 裁决 2026-12-20 延续；无阶段开关）：ISSUE-P06-058 归属确认（getDomain scene 死值/GetModelRoute 键空间经缝① 配置注入双向实证）+ISSUE-P06-051 归属验证（messagesDataMask 多分片死存储影响面全链注入对照）+P10 全阶段收口登记（批次链 B1..B5+差异披露汇总+凭据面终态）；零生产面、IT 仅 051/058 两行两列耦合注记（OPEN 维持处置留业主）。
- 本件=本轮轮前独立验证批（p10b5_selfcheck.log+p10b5_cargo_*）+presnap 的决定性摘录：终门全部声称（P10 harness 自检+双树 gofmt+13 仓库层包 -race 全覆盖+middleware 整包 -race 十轮+裸跑+全模块 sweep）于本轮预字节面逐轮落盘；信封内终门为 capture_output rc 断言（成功即丢弃，b62..b65/b2/b3/b4 同口径），在盘决定性证据=本批逐轮原始输出。
- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。
- 轮次：P10-B5（S-20261219-008；登记脚本 p10_b5_register.py ART-P10-0008）。
- 由 P10-B5 登记轮 p10_b5_register.py（S-20261219-008）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | P10 harness 自检（unshare 隔离，含 B5 新增 4 测试）
proves: p10harness 全包 31/31 PASS+chat_service 范围化 1/1 PASS+§12 预扫 0 命中+manifest 272 文件对账 OK+出网护栏计数恒 0（guards 聚合）——058/051 归属验证动态面的决定性证据（各测试逐项断言见 --- PASS 行与断言面）
note: unshare 网络命名空间 OS 级无网；GOTOOLCHAIN=go1.21.5+QIHOO_IDC=prod 脚本注入；chat_service 段无 -race（052 同族披露面，生产面 !race 口径同）
source: /home/bas/tpg-harness/p10b5_selfcheck.log
sha256: a2828b1d564e3561405fdbcc7ef4630a14cd4986fcf756c83bd0cd5d906aad26 (29945 bytes)
```text
== P10 harness self-check 20261219T062331Z ==
[1/4] §12 预扫（harness 新文本面）
prescan: 0 hits
[2/4] 拷贝钉扎对账（snapshot/copy_manifest.sha256）
manifest: 272 files OK
[3/4] 端到端自检（unshare 网络命名空间：无环回外接口，OS 层出网物理不可达）
=== RUN   TestP10B2_C1_10121
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_C1_10121 (0.00s)
=== RUN   TestP10B2_C2_10122
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_C2_10122 (0.00s)
=== RUN   TestP10B2_C3_10144
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_C3_10144 (0.00s)
=== RUN   TestP10B2_C4_NilZero
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_C4_NilZero (0.00s)
=== RUN   TestP10B2_D_Routing
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_D_Routing (0.01s)
=== RUN   TestP10B2_I057_Len0
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_I057_Len0 (0.00s)
=== RUN   TestP10B2_I057_Len1
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

    p10b2_test.go:382: I057 len==1: panics=34 oks=30 of 64
--- PASS: TestP10B2_I057_Len1 (0.05s)
=== RUN   TestP10B2_I057_Normal
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B2_I057_Normal (0.07s)
=== RUN   TestP10B3_B1_AdmToken
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B3_B1_AdmToken (0.01s)
=== RUN   TestP10B3_B2_Datasets
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B3_B2_Datasets (0.00s)
=== RUN   TestP10B3_B3_SensitiveKeyVal
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B3_B3_SensitiveKeyVal (0.01s)
=== RUN   TestP10B3_B4_AiCloudSignature
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B3_B4_AiCloudSignature (0.00s)
=== RUN   TestP10B3_B5_Vector
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B3_B5_Vector (0.00s)
=== RUN   TestP10B3_B6_Robot
--- PASS: TestP10B3_B6_Robot (0.00s)
=== RUN   TestP10B4_A1_UploadFile
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B4_A1_UploadFile (0.00s)
=== RUN   TestP10B4_A2_ListFiles
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B4_A2_ListFiles (0.00s)
=== RUN   TestP10B4_A3_RetrieveFile
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B4_A3_RetrieveFile (0.00s)
=== RUN   TestP10B4_A4_DeleteFile
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B4_A4_DeleteFile (0.00s)
=== RUN   TestP10B4_A5_RetrieveFileContent
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B4_A5_RetrieveFileContent (0.00s)
=== RUN   TestP10B5_I058_SceneKeysInertMiss
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B5_I058_SceneKeysInertMiss (0.01s)
=== RUN   TestP10B5_I058_ModelTypeKeyHit
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B5_I058_ModelTypeKeyHit (0.01s)
=== RUN   TestP10B5_I058_StreamHit
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B5_I058_StreamHit (0.00s)
=== RUN   TestSeamConfigAdmRoute
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestSeamConfigAdmRoute (0.00s)
=== RUN   TestSeamDefaultTransportRemap
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestSeamDefaultTransportRemap (0.00s)
=== RUN   TestSeamBeegoSetting
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestSeamBeegoSetting (0.00s)
=== RUN   TestOpenaiRouteChain
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestOpenaiRouteChain (0.01s)
=== RUN   TestMoonshotStubSeam
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestMoonshotStubSeam (0.00s)
=== RUN   TestSensitiveWordDClassRouting
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestSensitiveWordDClassRouting (0.00s)
=== RUN   TestCClassMustFail
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestCClassMustFail (0.00s)
=== RUN   TestEgressGuardRefusal
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestEgressGuardRefusal (0.00s)
=== RUN   TestEgressAggregateFinal
    selfcheck_test.go:370: P10 self-check: guards=28 egress_attempts=0
--- PASS: TestEgressAggregateFinal (0.00s)
PASS
ok  	app/internal/web/repository/api_repo/p10harness	0.244s
[32m* [register env prod][0m
=== RUN   TestP10B5_I051_DataMaskDeadStoreFlow
--- PASS: TestP10B5_I051_DataMaskDeadStoreFlow (0.06s)
PASS
ok  	app/internal/web/service/chat_service	0.109s
[4/4] 结果
SELF-CHECK: PASS (logs/selfcheck_20261219T062331Z.log)
```

### E2 | 双树 gofmt（cargo）
proves: go-lego/app 双树 gofmt -l 输出 0 行+双 rc=0——终门 gofmt 声称的在盘证据
source: /home/bas/tpg-harness/p10b5_cargo_gofmt.log
sha256: b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d (128 bytes)
```text
=== cargo gofmt -l reconstruction/go-lego (expect empty) ===
rc=0
=== cargo gofmt -l reconstruction/app (expect empty) ===
rc=0
```

### E3 | 13 仓库层包 -race 全覆盖（cargo）
proves: 13 包逐包 -race -count=1：13/13 rc=0、0 FAIL、0 DATA RACE
note: GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级
source: /home/bas/tpg-harness/p10b5_cargo_repo13.log
sha256: 232666c206d70e9d0896895f61eb6733e8a54d3facd24cda9bc32db246656f78 (2593 bytes)
```text
=== cargo repo13 -race browser_result_repo ===
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/browser_result_repo	1.149s
rc=0
=== cargo repo13 -race datasets_repo ===
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	1.128s
rc=0
=== cargo repo13 -race freq_limit_info_repo ===
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	1.203s
rc=0
=== cargo repo13 -race gpu_usage_api_repo ===
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	1.172s
rc=0
=== cargo repo13 -race llm_model_repo ===
ok  	app/internal/web/repository/api_repo/llm_model_repo	1.115s
rc=0
=== cargo repo13 -race location_info_repo ===
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/location_info_repo	1.155s
rc=0
=== cargo repo13 -race openai_tokenize_repo ===
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	1.129s
rc=0
=== cargo repo13 -race pot_api_repo ===
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	1.139s
rc=0
=== cargo repo13 -race push_to_pingce_repo ===
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	1.142s
rc=0
=== cargo repo13 -race robot_repo ===
ok  	app/internal/web/repository/api_repo/robot_repo	1.068s
rc=0
=== cargo repo13 -race search_result_repo ===
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/search_result_repo	1.175s
rc=0
=== cargo repo13 -race so_model_tokenize_repo ===
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	1.164s
rc=0
=== cargo repo13 -race vector_model_repo ===
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	1.184s
rc=0
```

### E4 | middleware 整包 -race 十轮（cargo）
proves: 10 轮逐轮落盘 10 ok 0 race 0 FAIL
source: /home/bas/tpg-harness/p10b5_cargo_race.log
sha256: 6079ad6ad0a9e61e437884bc78c073de162e01cd13cf5d2eac4c34c533087fda (791 bytes)
```text
=== cargo -race round 1/10 ===
ok  	app/internal/router/middleware	7.270s
rc=0
=== cargo -race round 2/10 ===
ok  	app/internal/router/middleware	7.181s
rc=0
=== cargo -race round 3/10 ===
ok  	app/internal/router/middleware	7.140s
rc=0
=== cargo -race round 4/10 ===
ok  	app/internal/router/middleware	7.113s
rc=0
=== cargo -race round 5/10 ===
ok  	app/internal/router/middleware	7.113s
rc=0
=== cargo -race round 6/10 ===
ok  	app/internal/router/middleware	7.159s
rc=0
=== cargo -race round 7/10 ===
ok  	app/internal/router/middleware	7.110s
rc=0
=== cargo -race round 8/10 ===
ok  	app/internal/router/middleware	7.139s
rc=0
=== cargo -race round 9/10 ===
ok  	app/internal/router/middleware	7.134s
rc=0
=== cargo -race round 10/10 ===
ok  	app/internal/router/middleware	7.167s
rc=0
```

### E5 | middleware 裸跑（cargo）
proves: 裸跑 1 ok rc=0
source: /home/bas/tpg-harness/p10b5_cargo_bare.log
sha256: e492762fbfecce816cb521dd7f24013541c7fcdf974c22475c9b8831adcd8882 (82 bytes)
```text
=== cargo middleware bare run ===
ok  	app/internal/router/middleware	5.775s
rc=0
```

### E6 | app 全模块 sweep（cargo）
proves: 无 skip 恰 35 ok 0 FAIL——全模块 sweep 终门声称的独立重证
source: /home/bas/tpg-harness/p10b5_cargo_sweep.log
sha256: f4c837b06bd56dbd4123965076945cd4816eb80988c116c8328f2c3f8618e004 (3750 bytes)
```text
=== cargo app full-module sweep (go test -count=1 -p 1 ./...) ===
ok  	app	10.143s
?   	app/configs	[no test files]
ok  	app/docs	0.008s
?   	app/internal/pkg/cache	[no test files]
ok  	app/internal/pkg/config	0.032s
?   	app/internal/pkg/db	[no test files]
ok  	app/internal/pkg/httplib_filter	0.171s
ok  	app/internal/pkg/intid	0.034s
ok  	app/internal/pkg/kafka_reporter	0.621s
?   	app/internal/pkg/log	[no test files]
?   	app/internal/pkg/util	[no test files]
ok  	app/internal/router	0.040s
ok  	app/internal/router/middleware	5.758s
?   	app/internal/web/code	[no test files]
ok  	app/internal/web/controller/chat_handler	0.053s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo	0.123s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity	0.005s
ok  	app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity	0.005s
ok  	app/internal/web/repository/api_repo/browser_result_repo	0.037s
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	0.029s
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	0.043s
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	0.036s
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/llm_model_repo	0.045s
ok  	app/internal/web/repository/api_repo/location_info_repo	0.052s
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_model_repo	0.132s
ok  	app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity	0.007s
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	0.038s
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	0.041s
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	0.040s
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/robot_repo	0.017s
ok  	app/internal/web/repository/api_repo/search_result_repo	0.057s
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/sensitive_word_repo	0.086s
?   	app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_repo	0.092s
ok  	app/internal/web/repository/api_repo/so_model_repo/so_model_entity	0.005s
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	0.042s
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	0.049s
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
?   	app/internal/web/service/assistants_service/entity	[no test files]
?   	app/internal/web/service/audio_service/entity	[no test files]
ok  	app/internal/web/service/chat_service	13.857s
ok  	app/internal/web/service/chat_service/entity	0.008s
ok  	app/internal/web/service/crontab_service	0.026s
ok  	app/internal/web/service/images_service/entity	0.044s
?   	app/internal/web/service/moderations_service	[no test files]
ok  	app/pkg/r3labs/sse	0.039s
rc=0
```

### E7 | 零生产漂移对证（presnap）
proves: 本轮 zero-touch 面（生产树+登记非变更面+既有脚本/摘录件）69 文件逐文件 sha256 清单——复跑批与本轮终字节面的零生产漂移对证锚（run_production 前置逐文件对账；本轮变更面=REG/EVREG/VR/SNAP/SH/CK/MF/BT/PT+IT 051/058 两行+新摘录件+本脚本+reports/p10_stage_closure.md，均不入清单；B4 轮 67 文件清单全数续用+B4 脚本+B4 摘录件两枚新冻结面）
source: /home/bas/tpg-harness/p10b5_presnap/target_files.sha
sha256: ae506d5907ec493ca98b6447262b26a3940cf04e88f27f44e23e626adab6f2ab (7602 bytes)
```text
e07722ad8910bc33011d17913b5327a1934ac0c67f516e3cd247a4b6f21de616  AGENTS.md
2d2d1cfe54f2915d5ff99fb75f269483e7e595e34fecdc27c82c0e0da4aebc9c  analysis/dependencies/dep_feature_matrix.json
b0bd42f075a8ade8977d2dff816197b90fcaaf4e218951e000e2c09dafb527cd  analysis/dependencies/dep_feature_matrix.md
6226dabe4043acfccafacc8c4f946c6c8c8b15181cf1763633d613622e61a4c6  analysis/dependencies/p03_validation_report.json
086f081cb4f414b9c1f540d6e53048c6daad903a285ad8b2546233f8b1b243ff  analysis/disassembly/samples/w6_router_asm.jsonl
d40f3a133ccaa3fef8131e2630f021f50bf411e850fba0350c4e7e4ccd308dcd  analysis/disassembly/samples/w7_asm.jsonl
fe765baf9e49d2b2ff03a0e858e02c9b695813ecd4d2164ee18c66658f986cad  analysis/disassembly/samples/w9_eq_orig_disasm.jsonl
09a9e82224ae1a4eb4c5a63befcd2614efd629371c5c69fea13432a9f716538b  analysis/function_reports/W7/new_family_evidence.md
8bd6df1fd34d3ae2edb2f5e324b86493a3946fdf27e335e90b20ae35439f73c7  analysis/function_reports/W7/stdcontext_evidence.md
96cc148deff5152e5f94232d7290300698501af8b6ac8e35ae2e310e07d259a2  analysis/function_reports/W9/w9_eq_evidence.md
6dc9ac92c6a82bf3e7e73d11eaec675bbb3471f7f09c7ddfe1a9e01e7bc8e55a  analysis/reconstruction/source_mapping/MOD-040.json
db432af3acbdad9c58dfaf207df52b7735642842f68e15bbe1f35fdf706dd00e  automation/scripts/p06_txn.py
ad2c25f650292916dbb31be996291bdc0347018bc8559c27f2cd9632e3893b4a  automation/scripts/p07_dirrect_r4e_register.py
89d684dc301be0b498b49358a1b05cdf740dc97baacbf16ab149daee0e80d34d  automation/scripts/p07_dirrect_r4f_register.py
290127390cd3151c11e7dbc0806a28a037e708446e9f0e689d9cabeee86b8363  automation/scripts/p07_dirrect_r4g_register.py
d241590d770b185fb81a08993b72319f221785fa6bd09f1d379f89f114200b5f  automation/scripts/p07_dirrect_r4h_register.py
689272f915f86b5d3a1b23e094dc00038fb275f0984c6189de3098333d7c62c6  automation/scripts/p07_dirrect_r4i_register.py
388ebce047a05a646987fe35b822f07d15c56bf68d82ee6e0b420a094f6a6d94  automation/scripts/p07_dirrect_r4j_register.py
2a6dd172f26b1a4b5607f9b6258b3ebfa49fc9f04633c50df9d812cc0bdc4ebc  automation/scripts/p07_dirrect_r4k_register.py
53f89d87715bdbbc538ba5f88f66ae48f5c962cbcf406fdfb069900823ab7764  automation/scripts/p07_dirrect_r4l_register.py
d3b47b418488ea57f0f0b3265f84602b2d185abd4d91791fd9530b69343d7578  automation/scripts/p07_dirrect_r4m_register.py
58d12144601ab01b4c288b45f60ef5befd18485fa3c8c7d8b4cee0f359fc569d  automation/scripts/p07_register_common.py
d262664efc0cd4fa3db6924d10e5b0b76259310d4918b014199f00ed488eba2d  automation/scripts/p09_b10_register.py
f1e75463f345b49c3db519bd3ed9575afc9634c12bbd4ea7282c64c1dd24b465  automation/scripts/p09_b11_register.py
b74aa4b78d12401634fe0e85a75622e93e7e5e89986810f7a6d807f15157d84f  automation/scripts/p09_b12_register.py
da9bf5cf01a836157bf95e6300e829dceddb48cb684ed8f58c0c0022c54909bf  automation/scripts/p09_b1_register.py
5ca4ac2b9d05a71dc568ca23977edcf87d737bd24ee80119ec7a7d607b6d78c8  automation/scripts/p09_b2_register.py
3ecd2e4f583f7a9914a31cde0664875b6fa6f8e0ca180c194aebbe9c1593e919  automation/scripts/p09_b3_register.py
ee4756ec643f0c2f9f2857c8fc6c9bdbee1c162391805aa720d632e6f75b8ea9  automation/scripts/p09_b4_register.py
7de53c547697d56156b5d85aa6df946a48b649bea3472cd62f045b27e1e2d1dd  automation/scripts/p09_b58_dep_matrix.py
06ed0d373a7d16fea6d5699554607fe93ccc22c72cfde38cddd622f73b0ff745  automation/scripts/p09_b5_register.py
2afb49a7a8d90552ff15ba303998a62b8da4c5948612e27aee60f6a3621f68a0  automation/scripts/p09_b6_register.py
79122e182883fc923e4e9f5a58182c37b912df8e8e3d433829ef4a6f49517067  automation/scripts/p09_b7_register.py
eac31421b6f724b457b6fcde195951c2822d3a6470c10d81666b67f8ca99a1b6  automation/scripts/p09_b8_register.py
5a0ff2ff8ca7805cbe1cf2a680adbdca2efce4a7078244d2477da25e93ab571f  automation/scripts/p09_b9_register.py
023d2ab6c43f27af3c2e06681cdb830129eb04e125fd2df212753b3e9a5e22ba  automation/scripts/p10_b1_register.py
9701a0ab95eaed8b3cf3212f1f27c2292c84fe002ef9db9c5c7eca3c85f3e8dd  automation/scripts/p10_b3_register.py
8447568013df9c45883f09497a9f97c630d0f9c3baec8f6af75b044671f64e7f  automation/scripts/p10_b4_register.py
5046e872d91179052d21db2d584fbf2283ed43631ae8f8aee434bafd6d3a77cb  automation/validators/p03_validate_classification.py
62e9daeea0465efb02fdb76884fc662f9d195ab3ad6d837129f05be7ef03e072  automation/validators/p06_validate_registry.py
65089197a95559654089bc3f65e9f80caa3f38b74101dd6bcc5daed10005bc37  reconstruction/app/go.mod
1b59971cf2f5ee8c30da6515f789d483624a4c2e6a516abcbce655a6c3146e0e  reconstruction/app/go.sum
c3894c7e9da3c111f3ef6dcdeca1456e28f7ded51c04ca13390a0c3427448494  reconstruction/app/internal/pkg/db/db.go
b217b87d854bc055f9c3e5977a67b3386e018acb60a0c699508c23cd24567b65  reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go
da72ad2f1e4748fd1964494e220cae0393ba06b03a9e6b5aef4ce31aadf825e5  reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go
bfab1708b57bc531f45e85690bc71839953a2f650471552e1c7dbbd72011b859  reconstruction/app/internal/router/middleware/middle_process_web_search_w44c_test.go
82a07c57bc13886a01bd52036014f2a882be35dfa544ecde37b06613a1c02cfb  reconstruction/app/internal/router/router.go
995c0a06d5bf1faec1053634b742ce4171815154c15fa9d6a7fefa5bb5b4684f  reconstruction/app/main.go
aa0f6af614c56bbf0ba198b2df84189a905234eed4ca842dc017f3054aa3c5f4  reconstruction/go-lego/gin-core/router.go
6c287e7fd1cfbac5a18537e57165f2fc8d01faf966a07b763006ab6cf08f0e03  reconstruction/go-lego/gin-core/router_test.go
9088e74d8e9acb5b3a69ae55543b25d54663eb9bd82ee45fc2bd64cbf05f111a  reconstruction/go-lego/gin-core/std_context.go
4fcb35088c7d9ea8aa7c0b639bcfba7030b08e18fd543b60e03cff2acb4c32ba  reconstruction/go-lego/pkg/logger/logger_test.go
642c936880a9fa944b50975fa71c4f9eac5b355c7b9339ade52f4e5d9575d4c9  reconstruction/go-lego/prometheus/middlewares/middlewares.go
0a5bf5918bea1e4dbe4d738bbe27133fa1d69d46b447f44b5892e58967d95abc  reconstruction/go-lego/prometheus/middlewares/middlewares_test.go
5a34f4e742a1c2e73f536cd513e181831cd2d8ce44d20306c6499c4b80b45f31  reconstruction/go-lego/prometheus/middlewares/prometheus.go
953338cf1a48ae7ad08babe022840af6bc868fb3471cb8326d75eaefbca53b78  reconstruction/go-lego/prometheus/middlewares/prometheus_test.go
a161bc7edc9565fb971ec3b878bb9d74cf67ee0ec1d6351efccd4b6e081c24ab  reconstruction/go-lego/prometheus/prometheus.go
e576084c5be2b1f050fe538aeeff53b17c28e3d83ad1e04e0960a9b0e987f277  reports/p07_module_overview.md
68a1a88c0a846d96c41b591c0682cf158a5c42ccc2d19b8d0da6592e0bce1764  tracking/csv/dependency_master.csv
b917d874bad55c5cacb4229c7afacc8aaa7ef6b12ae43c9947727a6cb13a66c7  tracking/csv/function_master.csv
b43cb0c6eabcbe5ce7454cf32f637ccabae384c136b212f93c6ce6e3ee1184c1  tracking/csv/function_progress.csv
541d4979defd369357184ef33c21819ae0edaf74c2495b213e6f397e51131626  tracking/csv/module_master.csv
38070c4a4c1bde2b5ceaf4c529fa4f6f0e2a20a0d8f7cc7ebeb6efe31c51f81b  validation/run_logs/p09_b61_excerpts.md
5ca9b4958137809bc69fc9f82116cbb086c6271c29d1bb69544ce02343e1d5c6  validation/run_logs/p09_b64_excerpts.md
0652e0ecbe7436d47c469d69e40d53c2231636bb9879dafb5ffb9ff3f352d76f  validation/run_logs/p09_b65_excerpts.md
2b79d28271296820a5b44a14b879091d0bb173d669012ff1bdb50c5ec3506964  validation/run_logs/p10_b2_excerpts.md
4a256f7181be6e92a21943d9de25e136c63b8fab785fcda759c29f83d827dbf7  validation/run_logs/p10_b3_excerpts.md
7ff42f1fe0dc47f98a3541c80b914b83a78e5166cf9b6e6d005bc31987219856  validation/run_logs/p10_b4_excerpts.md
40ba101d26473944881737c2916f86e59041fcbab54c174c0fd8dff5e7144b3e  validation/w9_probe/instruction_comparison.md
```

