# P11-B1 轮前独立验证批摘录（EV-P11-001；ART-P11-0001）

环境：GOTOOLCHAIN=go1.21.5 注入全部 go 子进程；app 树 QIHOO_IDC=prod、go-lego 树 QIHOO_IDC=dev（VAL-P09-002 R4K 先例）；pre-round 字节面 git head 8d451a8、工作区零脏项。
门禁裁决：全树 go vet 首跑恰 2 处 copylocks（lumberjack.Logger 96B 含 sync.Mutex 按值传递）——asm 对账 0xd1c254 duffcopy 模板+0xd1c28f 按值传参+0xd1c298 CALL 0xade500（WithFileRotationPConfig 入口），原程序行为保真非重建缺陷；业主指令⑥（真实逆向错误才整改）不整改，如实披露；两包外其余全树包零输出。
摘录形态：整文件逐字节原文引用；逐文件 sha256+字节长前置钉扎（SRC 表）；fence 守卫。

### E1 | P10 harness 自检（unshare OS 级无网）
proves: SELF-CHECK PASS；p10harness 31/31+chat_service 范围化 1/1（32 PASS/0 FAIL）；prescan 0 hits；拷贝钉扎 272 files OK；出网护栏 guards=28 egress_attempts=0
note: 交付门第 9 项；run_selfcheck.sh 驱动（B5 形态第二段 chat_service -run ^TestP10B5 无 -race）
source: /home/bas/tpg-harness/p11b1_selfcheck.log
sha256: f560c67e6096e3da3b49bbf4ac330c42c9d19043169ae23f899a595c9366aef3 (29945 bytes)
```text
== P10 harness self-check 20261219T074336Z ==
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

    p10b2_test.go:382: I057 len==1: panics=29 oks=35 of 64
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

--- PASS: TestP10B2_I057_Normal (0.09s)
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

--- PASS: TestP10B3_B4_AiCloudSignature (0.01s)
=== RUN   TestP10B3_B5_Vector
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestP10B3_B5_Vector (0.01s)
=== RUN   TestP10B3_B6_Robot
--- PASS: TestP10B3_B6_Robot (0.01s)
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

--- PASS: TestP10B5_I058_StreamHit (0.01s)
=== RUN   TestSeamConfigAdmRoute
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestSeamConfigAdmRoute (0.00s)
=== RUN   TestSeamDefaultTransportRemap
[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

--- PASS: TestSeamDefaultTransportRemap (0.01s)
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

--- PASS: TestSensitiveWordDClassRouting (0.01s)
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
ok  	app/internal/web/repository/api_repo/p10harness	0.335s
[32m* [register env prod][0m
=== RUN   TestP10B5_I051_DataMaskDeadStoreFlow
--- PASS: TestP10B5_I051_DataMaskDeadStoreFlow (0.07s)
PASS
ok  	app/internal/web/service/chat_service	0.129s
[4/4] 结果
SELF-CHECK: PASS (logs/selfcheck_20261219T074336Z.log)
```

### E2 | 双树 gofmt -l
proves: 0 行 rc=0×2
note: 交付门第 1 项
source: /home/bas/tpg-harness/p11b1_cargo_gofmt.log
sha256: b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d (128 bytes)
```text
=== cargo gofmt -l reconstruction/go-lego (expect empty) ===
rc=0
=== cargo gofmt -l reconstruction/app (expect empty) ===
rc=0
```

### E3 | 最终构建 go build ./...
proves: go-lego（dev）rc=0+app（prod）rc=0
note: 交付门第 2 项
source: /home/bas/tpg-harness/p11b1_cargo_build.log
sha256: 2343227c2c8ee550f826b3bbad3fb7407bb55ac44fc4e4f25cfd701a11be535d (127 bytes)
```text
=== cargo go-lego build (QIHOO_IDC=dev, go build ./...) ===
rc=0
=== cargo app build (QIHOO_IDC=prod, go build ./...) ===
rc=0
```

### E4 | 全树 go vet ./...（交付完整性首跑）
proves: 恰 2 处 copylocks（asm 保真披露）；两包外零输出
note: 交付门第 3 项；检出定性见摘录头注与 EV 注记，不整改
source: /home/bas/tpg-harness/p11b1_cargo_vet.log
sha256: 7957eb70ed05707fa75e5fb2ad73c376bf655838e5dbb38067a35d5318a21437 (596 bytes)
```text
=== cargo go-lego vet (QIHOO_IDC=dev, go vet ./...) ===
# v.src.corp.qihoo.net/soweb/go-lego/pkg/logger
pkg/logger/logger.go:86:34: WithFileRotationPConfig passes lock by value: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex
pkg/logger/logger.go:87:7: assignment copies lock value to l: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex
rc=1
=== cargo app vet (QIHOO_IDC=prod, go vet ./...) ===
# app/internal/pkg/log
internal/pkg/log/log.go:193:40: call of logger.WithFileRotationPConfig copies lock value: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex
rc=1
```

### E5 | 13 仓库层包 -race 全覆盖
proves: 13/13 rc=0，0 FAIL 0 DATA RACE
note: 交付门第 4 项
source: /home/bas/tpg-harness/p11b1_cargo_repo13.log
sha256: 3b7c55452ba05a8f8b98b510e1ea3d428cf40870eb44955a6f1edabe20107b60 (2593 bytes)
```text
=== cargo repo13 -race browser_result_repo ===
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/browser_result_repo	1.192s
rc=0
=== cargo repo13 -race datasets_repo ===
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	1.149s
rc=0
=== cargo repo13 -race freq_limit_info_repo ===
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	1.188s
rc=0
=== cargo repo13 -race gpu_usage_api_repo ===
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	1.184s
rc=0
=== cargo repo13 -race llm_model_repo ===
ok  	app/internal/web/repository/api_repo/llm_model_repo	1.130s
rc=0
=== cargo repo13 -race location_info_repo ===
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/location_info_repo	1.170s
rc=0
=== cargo repo13 -race openai_tokenize_repo ===
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	1.179s
rc=0
=== cargo repo13 -race pot_api_repo ===
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	1.159s
rc=0
=== cargo repo13 -race push_to_pingce_repo ===
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	1.141s
rc=0
=== cargo repo13 -race robot_repo ===
ok  	app/internal/web/repository/api_repo/robot_repo	1.084s
rc=0
=== cargo repo13 -race search_result_repo ===
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/search_result_repo	1.147s
rc=0
=== cargo repo13 -race so_model_tokenize_repo ===
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	1.192s
rc=0
=== cargo repo13 -race vector_model_repo ===
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	1.173s
rc=0
```

### E6 | middleware 整包 -race 十轮
proves: 10 ok 0 race 0 FAIL
note: 交付门第 5 项
source: /home/bas/tpg-harness/p11b1_cargo_race.log
sha256: 5c99cc023a9743f340457de3e6d9fa860a69f93c685d97997aaa2d0def8b04be (791 bytes)
```text
=== cargo -race round 1/10 ===
ok  	app/internal/router/middleware	7.366s
rc=0
=== cargo -race round 2/10 ===
ok  	app/internal/router/middleware	7.369s
rc=0
=== cargo -race round 3/10 ===
ok  	app/internal/router/middleware	7.228s
rc=0
=== cargo -race round 4/10 ===
ok  	app/internal/router/middleware	7.346s
rc=0
=== cargo -race round 5/10 ===
ok  	app/internal/router/middleware	7.370s
rc=0
=== cargo -race round 6/10 ===
ok  	app/internal/router/middleware	7.352s
rc=0
=== cargo -race round 7/10 ===
ok  	app/internal/router/middleware	7.346s
rc=0
=== cargo -race round 8/10 ===
ok  	app/internal/router/middleware	7.267s
rc=0
=== cargo -race round 9/10 ===
ok  	app/internal/router/middleware	7.389s
rc=0
=== cargo -race round 10/10 ===
ok  	app/internal/router/middleware	7.342s
rc=0
```

### E7 | middleware 裸跑
proves: 1 ok
note: 交付门第 6 项
source: /home/bas/tpg-harness/p11b1_cargo_bare.log
sha256: 6a2b16255565d77f18b31eb013dfaa55b0afc176fe370611623c15deb5830bf9 (82 bytes)
```text
=== cargo middleware bare run ===
ok  	app/internal/router/middleware	5.782s
rc=0
```

### E8 | internal 全树 go test -p 1
proves: 52 包 0 FAIL（32 ok+20 no-test）
note: 交付门第 7 项
source: /home/bas/tpg-harness/p11b1_cargo_internal.log
sha256: 998e40d2d3a1cb18f8c5fd709de26e9b6dbc1770e98d01aa9cb4d2077efdc6a1 (3653 bytes)
```text
=== cargo app internal tree (go test -count=1 -p 1 ./internal/...) ===
?   	app/internal/pkg/cache	[no test files]
ok  	app/internal/pkg/config	0.033s
?   	app/internal/pkg/db	[no test files]
ok  	app/internal/pkg/httplib_filter	0.190s
ok  	app/internal/pkg/intid	0.032s
ok  	app/internal/pkg/kafka_reporter	0.622s
?   	app/internal/pkg/log	[no test files]
?   	app/internal/pkg/util	[no test files]
ok  	app/internal/router	0.046s
ok  	app/internal/router/middleware	5.848s
?   	app/internal/web/code	[no test files]
ok  	app/internal/web/controller/chat_handler	0.056s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo	0.142s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity	0.006s
ok  	app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity	0.014s
ok  	app/internal/web/repository/api_repo/browser_result_repo	0.067s
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	0.046s
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	0.061s
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	0.060s
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/llm_model_repo	0.066s
ok  	app/internal/web/repository/api_repo/location_info_repo	0.041s
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_model_repo	0.129s
ok  	app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity	0.006s
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	0.033s
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	0.056s
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	0.060s
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/robot_repo	0.024s
ok  	app/internal/web/repository/api_repo/search_result_repo	0.037s
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/sensitive_word_repo	0.152s
?   	app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_repo	0.139s
ok  	app/internal/web/repository/api_repo/so_model_repo/so_model_entity	0.013s
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	0.043s
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	0.071s
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
?   	app/internal/web/service/assistants_service/entity	[no test files]
?   	app/internal/web/service/audio_service/entity	[no test files]
ok  	app/internal/web/service/chat_service	13.753s
ok  	app/internal/web/service/chat_service/entity	0.005s
ok  	app/internal/web/service/crontab_service	0.026s
ok  	app/internal/web/service/images_service/entity	0.049s
?   	app/internal/web/service/moderations_service	[no test files]
rc=0
```

### E9 | app 全模块 sweep（无 skip）
proves: 恰 35 ok 0 FAIL
note: 交付门第 8 项
source: /home/bas/tpg-harness/p11b1_cargo_sweep.log
sha256: 93eb55c3a8d1a45e305fed6da59855368f4f35bfc39912a17bda36f5b56d607b (3750 bytes)
```text
=== cargo app full-module sweep (go test -count=1 -p 1 ./...) ===
ok  	app	10.160s
?   	app/configs	[no test files]
ok  	app/docs	0.009s
?   	app/internal/pkg/cache	[no test files]
ok  	app/internal/pkg/config	0.026s
?   	app/internal/pkg/db	[no test files]
ok  	app/internal/pkg/httplib_filter	0.174s
ok  	app/internal/pkg/intid	0.032s
ok  	app/internal/pkg/kafka_reporter	0.620s
?   	app/internal/pkg/log	[no test files]
?   	app/internal/pkg/util	[no test files]
ok  	app/internal/router	0.060s
ok  	app/internal/router/middleware	5.788s
?   	app/internal/web/code	[no test files]
ok  	app/internal/web/controller/chat_handler	0.050s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo	0.115s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity	0.014s
ok  	app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity	0.006s
ok  	app/internal/web/repository/api_repo/browser_result_repo	0.042s
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	0.037s
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	0.045s
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	0.052s
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/llm_model_repo	0.046s
ok  	app/internal/web/repository/api_repo/location_info_repo	0.046s
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_model_repo	0.151s
ok  	app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity	0.006s
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	0.055s
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	0.042s
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	0.051s
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/robot_repo	0.023s
ok  	app/internal/web/repository/api_repo/search_result_repo	0.044s
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/sensitive_word_repo	0.139s
?   	app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_repo	0.105s
ok  	app/internal/web/repository/api_repo/so_model_repo/so_model_entity	0.006s
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	0.051s
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	0.049s
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
?   	app/internal/web/service/assistants_service/entity	[no test files]
?   	app/internal/web/service/audio_service/entity	[no test files]
ok  	app/internal/web/service/chat_service	14.578s
ok  	app/internal/web/service/chat_service/entity	0.012s
ok  	app/internal/web/service/crontab_service	0.040s
ok  	app/internal/web/service/images_service/entity	0.037s
?   	app/internal/web/service/moderations_service	[no test files]
ok  	app/pkg/r3labs/sse	0.074s
rc=0
```

### E10 | presnap 74 文件零漂移对账清单
proves: pre-round 字节面钉扎（B6 轮 73 文件+p10_b6_register.py）
note: 零生产字节漂移对账基准；登记脚本 presnap_reconcile 逐文件复算
source: /home/bas/tpg-harness/p11b1_presnap/target_files.sha
sha256: e511893008132025e2adae39d66fa9f30d4d840aaedeb79f4eb5153de52c5438 (8107 bytes)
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
1c396f3c529750146315f9b598eae51fb9d159f65ca085502de5aa3e9b944185  automation/scripts/p10_b5_register.py
da4828b64d275399a8bbd466ad3c094d876c9732d42c0b7e6ed8f9b1ad4a57ad  automation/scripts/p10_b6_register.py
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
09e4ca90e6ade5945726104c2a6dcd56a94c078fea68e7a7224824852465179e  reports/p10_stage_closure.md
68a1a88c0a846d96c41b591c0682cf158a5c42ccc2d19b8d0da6592e0bce1764  tracking/csv/dependency_master.csv
b917d874bad55c5cacb4229c7afacc8aaa7ef6b12ae43c9947727a6cb13a66c7  tracking/csv/function_master.csv
b43cb0c6eabcbe5ce7454cf32f637ccabae384c136b212f93c6ce6e3ee1184c1  tracking/csv/function_progress.csv
3c78b69a0e8ecc8092c4812e7b105945bb6f57c0bc4a3035d311869582c80c7b  tracking/csv/issue_tracker.csv
541d4979defd369357184ef33c21819ae0edaf74c2495b213e6f397e51131626  tracking/csv/module_master.csv
38070c4a4c1bde2b5ceaf4c529fa4f6f0e2a20a0d8f7cc7ebeb6efe31c51f81b  validation/run_logs/p09_b61_excerpts.md
5ca9b4958137809bc69fc9f82116cbb086c6271c29d1bb69544ce02343e1d5c6  validation/run_logs/p09_b64_excerpts.md
0652e0ecbe7436d47c469d69e40d53c2231636bb9879dafb5ffb9ff3f352d76f  validation/run_logs/p09_b65_excerpts.md
2b79d28271296820a5b44a14b879091d0bb173d669012ff1bdb50c5ec3506964  validation/run_logs/p10_b2_excerpts.md
4a256f7181be6e92a21943d9de25e136c63b8fab785fcda759c29f83d827dbf7  validation/run_logs/p10_b3_excerpts.md
7ff42f1fe0dc47f98a3541c80b914b83a78e5166cf9b6e6d005bc31987219856  validation/run_logs/p10_b4_excerpts.md
1f3f375b9c94e013cfbd1911588f09db37d0182c740c742511f4609e283783e2  validation/run_logs/p10_b5_excerpts.md
40ba101d26473944881737c2916f86e59041fcbab54c174c0fd8dff5e7144b3e  validation/w9_probe/instruction_comparison.md
```

