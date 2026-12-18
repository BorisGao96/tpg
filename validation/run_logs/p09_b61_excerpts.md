# P09-B61 五族竞争嫌疑探针取证决定性摘录（EV-P09-004；ART-P09-0031）

- 背景：P09-B61 竞争嫌疑族独立验证轮——五个竞争嫌疑 issue 按 B57 已确立的探针方法论（测试面时序缝移除/整形取证→真实竞争复现→双源独立捕获（探针批+主会话独立复跑批）→缝在场绿/缝移除红翻转对证→zero-hit 如实披露）逐族独立取证定真伪；六 issue 状态一律不动（保持 OPEN 带风险状态，结论留业主）；零生产面（探针件=临时测试文件，取证后删除+盘面 sha 对账）。
- 摘录规则：每族取能独立证明关键断言的探针轮日志；整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚；字节同一对（vet 双跑）双名披露。
- 轮次：P09-B61（S-20261218-004；登记脚本 p09_b8_register.py ART-P09-0030；报告面勘误 bump 3 行ART-P06-3041/3042/3043 v1→v2）。
- 由 P09-B61 登记轮 p09_b8_register.py（S-20261218-004）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | 052 源1 主捕获（:413/:414 写 vs :443/:438 读）
proves: func1 labelType/sendGroup 写 vs 主干 PushToPingCe/SendMessage 读完整双栈（goroutine 42=func1 经 func2 trampoline、goroutine 40=主测 goroutine 经 getCompletionTraceLogData）
source: /home/bas/tpg-harness/p09b8_052_s1_r1.log
sha256: b7f53e8880e1dc3b10315a4f216a73dd2b72ed64cd6dd24a2b71c980c8710c10 (6129 bytes)
```text
[32m* [register env prod][0m
==================
WARNING: DATA RACE
Write at 0x00c000439ef0 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:413 +0x105
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous read at 0x00c000439ef0 by goroutine 40:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:443 +0x43a4
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
==================
WARNING: DATA RACE
Write at 0x00c000439f00 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:414 +0x144
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous read at 0x00c000439f00 by goroutine 40:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:438 +0x414d
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
--- FAIL: TestP8Probe052RaceField (0.02s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/web/service/chat_service	0.118s
FAIL
```

### E2 | 052 err 盒对 + 绿轮机制披露
proves: s1_r8=err 盒写对（func1 :430 SendMessage 赋值 vs 主干 :446 二次 Marshal 赋值）第三报告；s1_r5=同面绿轮（桩互斥串行化使主干尾段访问 HB func1 写——桩侧偶发序，非生产面同步）
note: s1 批 9/10 红（r5 唯一绿轮）
source: /home/bas/tpg-harness/p09b8_052_s1_r8.log
sha256: 672ae9a11333914b1c9f5cd3559e2fac5fe18196be50fefc8895aaaa70ed6aee (9098 bytes)
```text
[32m* [register env prod][0m
==================
WARNING: DATA RACE
Write at 0x00c0001b6ff0 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:413 +0x105
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous read at 0x00c0001b6ff0 by goroutine 40:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:443 +0x43a4
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
==================
WARNING: DATA RACE
Write at 0x00c0001b7000 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:414 +0x144
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous read at 0x00c0001b7000 by goroutine 40:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:438 +0x414d
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
==================
WARNING: DATA RACE
Write at 0x00c0003017c0 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:430 +0x704
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous write at 0x00c0003017c0 by goroutine 40:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:446 +0x4471
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
--- FAIL: TestP8Probe052RaceField (0.01s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/web/service/chat_service	0.142s
FAIL
```

source: /home/bas/tpg-harness/p09b8_052_s1_r5.log
sha256: f50e60668b1d509d6d5841475ac78d55b99764dcf34114b5aedbcb6fe5749412 (50 bytes)
```text
ok  	app/internal/web/service/chat_service	1.190s
```

### E3 | 052 源2 独立复跑 + 缝在场绿
proves: s2_r1=主会话独立复跑批捕获（同对）；seam_green=TestSafeReviewDispatchGate 等在场 -race 绿态（主干分支不触发——缝本体）
note: s2 批 10/10 红
source: /home/bas/tpg-harness/p09b8_052_s2_r1.log
sha256: 9e46f09119a7f76d9aed1f14ef2736ac6f1486fc1cb2f655e5861078839c61b5 (6129 bytes)
```text
[32m* [register env prod][0m
==================
WARNING: DATA RACE
Write at 0x00c00004eae0 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:413 +0x105
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous read at 0x00c00004eae0 by goroutine 38:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:443 +0x43a4
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 38 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
==================
WARNING: DATA RACE
Write at 0x00c00004eca0 by goroutine 42:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:414 +0x144
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:434 +0x4f

Previous read at 0x00c00004eca0 by goroutine 38:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:438 +0x414d
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 42 (running) created at:
  app/internal/web/service/chat_service.(*service).getCompletionTraceLogData()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_trace_log.go:403 +0x4064
  app/internal/web/service/chat_service.TestP8Probe052RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_052_probe_test.go:52 +0x6af
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 38 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:277 +0x307
==================
--- FAIL: TestP8Probe052RaceField (0.02s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/web/service/chat_service	0.143s
FAIL
```

source: /home/bas/tpg-harness/p09b8_052_seam_green_r1.log
sha256: 00c7460e70168ddad2f7a37446c292fc06869247201d21134ffcc9531f7e68dc (50 bytes)
```text
ok  	app/internal/web/service/chat_service	3.195s
```

### E4 | 009 源1 捕获（回填三字段对）
proves: func1 :192/:193/:195 回填写 vs 主测轮询读三报告（ART-P07-0166 !race 门摘除形态）
source: /home/bas/tpg-harness/p09b8_009_s1_r1.log
sha256: f3aadd6a50cef34ad92221661b0882c58baec29f40cd6d11f72ace273765fdf2 (7950 bytes)
```text
[32m* [register env prod][0m
==================
WARNING: DATA RACE
Write at 0x00c0000dcd80 by goroutine 41:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:192 +0x18b

Previous read at 0x00c0000dcd80 by goroutine 40:
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:35 +0x746
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 41 (running) created at:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:187 +0x6bc
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:28 +0x66d
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:279 +0x307
==================
==================
WARNING: DATA RACE
Read at 0x00c0000dcd90 by goroutine 40:
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:38 +0x99b
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Previous write at 0x00c0000dcd90 by goroutine 41:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:193 +0x219

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:279 +0x307

Goroutine 41 (finished) created at:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:187 +0x6bc
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:28 +0x66d
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Read at 0x00c0000dcdb8 by goroutine 40:
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:38 +0xce4
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Previous write at 0x00c0000dcdb8 by goroutine 41:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:195 +0x348

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:279 +0x307

Goroutine 41 (finished) created at:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:187 +0x6bc
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:28 +0x66d
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
--- FAIL: TestP8Probe009RaceField (0.01s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/web/service/chat_service	0.181s
FAIL
```

### E5 | 009 源2 独立复跑 + sync-face 绿
proves: s2_r1=独立复跑同捕获；seam_green=同场景仅 atomic 观测（不读 pt 字段）-race 绿态
note: 双源 20/20 红轮；RiskType 切片三字（:194）同族面 TSan 栈去重未单列
source: /home/bas/tpg-harness/p09b8_009_s2_r1.log
sha256: f85c9a9ffde9452f5dccd4afa576da5d3ed5cc625b814021c20ed748c62abd9b (7950 bytes)
```text
[32m* [register env prod][0m
==================
WARNING: DATA RACE
Write at 0x00c00011ab40 by goroutine 41:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:192 +0x18b

Previous read at 0x00c00011ab40 by goroutine 40:
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:35 +0x746
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 41 (running) created at:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:187 +0x6bc
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:28 +0x66d
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:279 +0x307
==================
==================
WARNING: DATA RACE
Read at 0x00c00011ab50 by goroutine 40:
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:38 +0x99b
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Previous write at 0x00c00011ab50 by goroutine 41:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:193 +0x219

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:279 +0x307

Goroutine 41 (finished) created at:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:187 +0x6bc
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:28 +0x66d
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Read at 0x00c00011ab78 by goroutine 40:
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:38 +0xce4
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Previous write at 0x00c00011ab78 by goroutine 41:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:195 +0x348

Goroutine 40 (running) created at:
  testing.(*T).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x845
  testing.runTests.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2054 +0x84
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.runTests()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:2052 +0x8ad
  testing.(*M).Run()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1925 +0xcd7
  app/internal/web/service/chat_service.TestMain()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/realctx_test.go:36 +0x234
  main.main()
      _testmain.go:279 +0x307

Goroutine 41 (finished) created at:
  app/internal/web/service/chat_service.(*service).reportToolCallMessages()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/service_completions_entry.go:187 +0x6bc
  app/internal/web/service/chat_service.TestP8Probe009RaceField()
      /home/bas/Projects/tpg/reconstruction/app/internal/web/service/chat_service/p9b8_009_probe_test.go:28 +0x66d
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
--- FAIL: TestP8Probe009RaceField (0.01s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/web/service/chat_service	0.122s
FAIL
```

source: /home/bas/tpg-harness/p09b8_009_seam_green_r1.log
sha256: 574dab81dca7b429ee1af741d951a8a289e9565cb870bbb37d9e97a2f708100a (50 bytes)
```text
ok  	app/internal/web/service/chat_service	1.164s
```

### E6 | 050 空路径绿 + 命中路缝在场绿
proves: 空路径既有用例（无缝形态，chSearch 信道 HB 承载 func1 全部写侧 happens-before）10 轮取首轮；命中路既有用例（datasets 桩 waitKeys/gate 缝在场，g2 等 g1/func3/func4 全写侧）3 轮取首轮——同一 select 两路的缝绿对证面（用例名见摘录引文与 §12 白名单）
source: /home/bas/tpg-harness/p09b8_050_empty_green_r1.log
sha256: 38977bcdb0cb0bfe0c0ed761d4f5a3ac5ee01e1e0a546b756b3e5186ac78b6cf (43 bytes)
```text
ok  	app/internal/router/middleware	1.117s
```

source: /home/bas/tpg-harness/p09b8_050_seam_green_r1.log
sha256: 2c2333494e46cfb93762e5654ed24f83516b19a6efbdbff9e1db4972baf9b6b7 (43 bytes)
```text
ok  	app/internal/router/middleware	1.155s
```

### E7 | 050 命中路缝移除源1（孪生槽捕获）
proves: 主程 :132/:133 读 vs func1 :100 写完整双栈，偏移 +0x304/+0x356 与 B57 A 族披露同槽；本轮含 read-first 序（previous write 在后）与 write-first 序双形态
note: s1 批 7/10 红（3 绿轮=func1 先行完成被桩链 HB 掩蔽面）
source: /home/bas/tpg-harness/p09b8_050_s1_r4.log
sha256: 7b04bc68f633d635577c78ab027d77c861859e107821dda2821cccd4be306003 (15941 bytes)
```text
[32m* [register env prod][0m
[32m* [register pprof][0m
==================
WARNING: DATA RACE
Write at 0x00c00047ee90 by goroutine 37:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:100 +0x304

Previous read at 0x00c00047ee90 by goroutine 36:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:132 +0xaf3
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 37 (running) created at:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:91 +0x7d0
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 36 (running) created at:
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:71 +0x1364
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Write at 0x00c0004ce138 by goroutine 37:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:100 +0x356

Previous read at 0x00c0004ce138 by goroutine 36:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:133 +0xb10
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 37 (running) created at:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:91 +0x7d0
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 36 (running) created at:
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:71 +0x1364
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Read at 0x00c000090420 by goroutine 37:
  reflect.Value.IsNil()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/reflect/value.go:1560 +0x184
  app/internal/pkg/util.ContextIsNil()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/util/common.go:35 +0x153
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:101 +0x37e

Previous write at 0x00c000090420 by goroutine 36:
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.newContext()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/context_impl.go:54 +0x57
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*router).POST.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:148 +0x3e
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 37 (running) created at:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:91 +0x7d0
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 36 (running) created at:
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:71 +0x1364
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
--- FAIL: TestP8Probe050HitPathSeamRemoved (0.01s)
    p9b8_050_probe_test.go:85: probe050: handler-time cost-key-missing=true（主程不等 g1 的可见面）
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/router/middleware	0.135s
FAIL
```

### E8 | 050 缝移除源2 独立复跑 + 裸跑缺位观测
proves: s2_r1=独立复跑捕获；bare_v=非 -race 裸跑 2/2 处理器时刻 process_web_search_cost 缺位（主程不等 g1 直接返回的可见面，B57 裸跑口径同）
note: s2 批 7/10 红；func1 :98 Marshal 读 vs 主程 :147/:149 合并写预测对双源 20 轮未捕获（zero-hit 如实披露，B57 同口径）
source: /home/bas/tpg-harness/p09b8_050_s2_r1.log
sha256: 13a05154fb1bacb29b9512a9acf388de774c8e8545b6f87f2707c01e5b1e0cef (16099 bytes)
```text
[32m* [register env prod][0m
[32m* [register pprof][0m
==================
WARNING: DATA RACE
Write at 0x00c000662c70 by goroutine 37:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:100 +0x304

Previous read at 0x00c000662c70 by goroutine 36:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:132 +0xaf3
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 37 (running) created at:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:91 +0x7d0
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 36 (running) created at:
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:71 +0x1364
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Write at 0x00c000419558 by goroutine 37:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:100 +0x356

Previous read at 0x00c000419558 by goroutine 36:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:133 +0xb10
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 37 (running) created at:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:91 +0x7d0
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Goroutine 36 (running) created at:
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:71 +0x1364
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Write at 0x00c000342350 by goroutine 36:
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.releaseContext()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/context_impl.go:62 +0x47
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1.1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:149 +0x44
  runtime.deferreturn()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/runtime/panic.go:477 +0x30
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158

Previous read at 0x00c000342350 by goroutine 37:
  reflect.Value.IsNil()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/reflect/value.go:1560 +0x184
  app/internal/pkg/util.ContextIsNil()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/util/common.go:35 +0x153
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:101 +0x37e

Goroutine 36 (running) created at:
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:71 +0x1364
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 37 (running) created at:
  app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:91 +0x7d0
  app/internal/router/middleware.(*middleware).processWebSearchAndRetrievalBody()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:49 +0x73
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.(*middleware).ProcessWebSearchAndRetrieval.func5()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:38 +0x3e
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).Group.wrapHandlers.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:150 +0xc3
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xafc
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func2()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:346 +0xa60
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0x151
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.New.func1()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/core.go:173 +0xd0
  github.com/gin-gonic/gin.(*Context).Next()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/context.go:185 +0xeca
  github.com/gin-gonic/gin.(*Engine).handleHTTPRequest()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:633 +0x7f4
  github.com/gin-gonic/gin.(*Engine).ServeHTTP()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/github.com/gin-gonic/gin@v1.10.0/gin.go:589 +0x424
  v.src.corp.qihoo.net/soweb/go-lego/gin-core.(*mux).ServeHTTP()
      /home/bas/Projects/tpg/reconstruction/go-lego/gin-core/router.go:262 +0x53
  app/internal/router/middleware.TestP8Probe050HitPathSeamRemoved.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/router/middleware/p9b8_050_probe_test.go:72 +0x158
==================
--- FAIL: TestP8Probe050HitPathSeamRemoved (0.01s)
    p9b8_050_probe_test.go:85: probe050: handler-time cost-key-missing=false（主程不等 g1 的可见面）
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/router/middleware	0.152s
FAIL
```

source: /home/bas/tpg-harness/p09b8_050_bare_v_r1.log
sha256: c809e4ade5ed535772ffb2a733ebf219945a8c8120ea6f8ab45a314c33ab7a76 (311 bytes)
```text
=== RUN   TestP8Probe050HitPathSeamRemoved
[32m* [register env prod][0m
[32m* [register pprof][0m
    p9b8_050_probe_test.go:85: probe050: handler-time cost-key-missing=true（主程不等 g1 的可见面）
--- PASS: TestP8Probe050HitPathSeamRemoved (0.00s)
PASS
ok  	app/internal/router/middleware	0.060s
```

### E9 | 059 原形态源1（mapaccess2/mapassign 捕获）
proves: 测试面复刻 FUNC-0xd1c0c0 原程序形态（锁外首查+持锁二查+持锁写）并发压力：runtime.mapaccess2_faststr（探针件 :25 锁外读）vs runtime.mapassign_faststr（:34 持锁写）完整双栈——与 issue 钉扎 @0xd1c16f/@0xd1c329 的 runtime 函数同源
source: /home/bas/tpg-harness/p09b8_059_s1_r1.log
sha256: ee4c71ef408149f4591587060a00e6d0069660e393e065988d5bf4c54ffdf3b1 (4628 bytes)
```text
==================
WARNING: DATA RACE
Read at 0x00c000144b10 by goroutine 37:
  runtime.mapaccess2_faststr()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/runtime/map_faststr.go:108 +0x0
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:25 +0xf2
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Previous write at 0x00c000144b10 by goroutine 34:
  runtime.mapassign_faststr()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/runtime/map_faststr.go:203 +0x0
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:34 +0x40e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Goroutine 37 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 34 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Read at 0x00c00022ccd0 by goroutine 37:
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:25 +0x104
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Previous write at 0x00c00022ccd0 by goroutine 34:
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:34 +0x41d
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Goroutine 37 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 34 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
--- FAIL: TestP8Probe059OriginalFormRace (0.01s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/pkg/log	0.115s
FAIL
```

### E10 | 059 源2 独立复跑 + 生产同步语义绿
proves: s2_r1=独立复跑同捕获；sync_green=生产 New（B22 用户裁决同步语义：首查入锁）同形压力 -race 绿态——重建面排除（行为偏差在案）
note: 双源 20/20 红轮
source: /home/bas/tpg-harness/p09b8_059_s2_r1.log
sha256: c2041838b36194581d3ff6d1a5153697b72737ae5d5b06afaa49cd71b6fe8f5d (4628 bytes)
```text
==================
WARNING: DATA RACE
Read at 0x00c0001d7ad0 by goroutine 39:
  runtime.mapaccess2_faststr()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/runtime/map_faststr.go:108 +0x0
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:25 +0xf2
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Previous write at 0x00c0001d7ad0 by goroutine 36:
  runtime.mapassign_faststr()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/runtime/map_faststr.go:203 +0x0
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:34 +0x40e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Goroutine 39 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 36 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
==================
WARNING: DATA RACE
Read at 0x00c000290170 by goroutine 39:
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:25 +0x104
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Previous write at 0x00c000290170 by goroutine 36:
  app/internal/pkg/log.p8b059OriginalForm()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:34 +0x41d
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func2()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:57 +0x15e
  app/internal/pkg/log.TestP8Probe059OriginalFormRace.func4()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:59 +0x41

Goroutine 39 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44

Goroutine 36 (running) created at:
  app/internal/pkg/log.TestP8Probe059OriginalFormRace()
      /home/bas/Projects/tpg/reconstruction/app/internal/pkg/log/p9b8_log_probe_test.go:53 +0x29a
  testing.tRunner()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1595 +0x261
  testing.(*T).Run.func1()
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod/golang.org/toolchain@v0.0.1-go1.21.5.linux-amd64/src/testing/testing.go:1648 +0x44
==================
--- FAIL: TestP8Probe059OriginalFormRace (0.00s)
    testing.go:1465: race detected during execution of test
FAIL
FAIL	app/internal/pkg/log	0.116s
FAIL
```

source: /home/bas/tpg-harness/p09b8_059_sync_green_r1.log
sha256: dd3fb9971cdecc0dfb4da97bc045dfbfee277dab680eaaf50edf83f64314102c (33 bytes)
```text
ok  	app/internal/pkg/log	1.123s
```

### E11 | 07-006 vet copylocks 确定性面（双跑字节同）
proves: go vet ./internal/pkg/log/ 三跑字节同：log.go:193:40 call of logger.WithFileRotationPConfig copies lock value（lumberjack.Logger contains sync.Mutex）——告警面确定性在案
note: 字节同一对（sha 04cbb37d…）双名披露
source: /home/bas/tpg-harness/p09b8_006_vet_copylocks.log
sha256: 04cbb37df57aa3cc43b7a40a62522a6061ee54713f801b26c58055ae8283cc83 (173 bytes)
```text
# app/internal/pkg/log
internal/pkg/log/log.go:193:40: call of logger.WithFileRotationPConfig copies lock value: gopkg.in/natefinch/lumberjack.v2.Logger contains sync.Mutex
```

source: /home/bas/tpg-harness/p09b8_006_vet_copylocks_r2.log
sha256: 04cbb37df57aa3cc43b7a40a62522a6061ee54713f801b26c58055ae8283cc83 (173 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E12 | 07-006 全链并发压力绿
proves: 生产 New 全链（WithFileRotationPConfig 96B 按值拷贝→go-lego `l := cfg` 二次堆拷贝→NewJSONLogger 旋转核）16 goroutine×20 轮×同模块去重+独立模块面 -race 零告警——复制体零共享，锁复制无并发风险
source: /home/bas/tpg-harness/p09b8_006_rot_green_r1.log
sha256: 8d64c5d03717cc7c785aafefabcc1c0d3eac60ee28217ae77648784857482f53 (33 bytes)
```text
ok  	app/internal/pkg/log	1.129s
```

