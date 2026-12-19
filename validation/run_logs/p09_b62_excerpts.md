# P09-B62 终门运行日志决定性摘录（EV-P09-005；ART-P09-0034）

- 背景：B62 外审「有条件通过」唯一 P2 整改轮——VAL-P09-0030 声称的 middleware 整包 -race 十轮+sweep 35/35 等终门运行结果，因 B62 运行日志未随提交入库而无法被外审独立复核；按 B57/B58/B61 同等证据标准把 B62 终门运行日志决定性摘录补录为仓内 evidence artifact；零生产面；IT 全表零触碰（010 结案态与 13 OPEN issue 不动）。
- 关键披露：B62 信封内终门（common/本脚本 self-test→--verify→裸验证器→双树 gofmt→middleware 整包 -race x10→裸跑→全模块 sweep）的原始 stdout 由登记脚本（ART-P09-0032，reg==disk，sha 在册）以 subprocess capture_output 捕获——成功即丢弃、不落盘；任一失败（rc≠0/FAIL/DATA RACE/ok 行缺位）即 FATAL→全量字节回滚→run 阶段 rc≠0。在盘决定性证据=双 run 阶段 rc=0+OK 行终门断言（E6/E8）+上述失败路径语义；终门逐轮原始输出的独立重证见本轮轮前复跑批（E11，逐字节落盘）。
- 摘录规则：整文件逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚；字节同一对双名披露；非全量倾倒——每段取能独立证明 VAL-P09-0030 关键断言的记录。
- 轮次：P09-B63（S-20261219-002；登记脚本 p09_b10_register.py ART-P09-0033）。
- 由 P09-B63 登记轮 p09_b10_register.py（S-20261219-002）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | B62 复演 r1 链：§12 前置拒绝中止
proves: fresh-copy 复演史第一手：copy/sha/presnap/selftest 四站 rc=0 后 run 阶段 §12 扫描拒绝（rc=1）中止，副本未触碰即回滚——复演缺陷如实披露的在盘证据
source: /home/bas/tpg-harness/p09b9_r1_chain.log
sha256: 31b8326fc7d9b79d8a004806226e7cc075270729208dc701af0b58c0fda2be91 (708 bytes)
```text
[2026-12-18T16:18:26Z] === P09-B62 r1 chain start on ubuntu, disk: 17G free
[2026-12-18T16:18:26Z] stage copy begin
[2026-12-18T16:18:32Z] stage copy rc=0
[2026-12-18T16:18:32Z] stage sha rc=0 (4-point reconciliation passed, registry main==copy 08b5b64bfd67ace9c33dc5c1d5b2f4c90c140a9da99eab7563b91f0c1d75ba38, b9 sha f5cf14504c2a6847e8bd0d3aaddfefbc9cfee10a0d31e5430ab006a98a17800b)
[2026-12-18T16:18:32Z] stage presnap rc=0 (8 row counts captured)
[2026-12-18T16:18:32Z] stage selftest begin
[2026-12-18T16:18:33Z] stage selftest rc=0
[2026-12-18T16:18:33Z] stage run begin (anchor 2026-12-19T00:00:00Z)
[2026-12-18T16:18:34Z] CHAIN-ABORT: run FAILED rc=1 (rollback expected; copy preserved for diagnosis)
```

### E2 | r1 拒绝面+修正前脚本身份
proves: 拒绝原文（凭据体正则命中，AGENTS §12 前置拒绝）+r1 sha 4 点对账（b9 脚本 sha f5cf14…=修正前字节）——对证登记披露「修正为 risk disclosure 后盘面重扫零命中」（修正前后两个脚本身份可查）
note: b9 sha r1=f5cf14… ≠ r2=5a0ff2…（E3），两脚本身份链在案
source: /home/bas/tpg-harness/p09b9_r1_run.log
sha256: c0539e9f82e063c68688e845f90bfae3a358a631ac65cec1a604afa2fd3098a3 (137 bytes)
```text
FATAL: production: sk- credential body present in /home/bas/tpg-harness/p09b9-copy-1/automation/scripts/p09_b9_register.py (AGENTS §12)
```

source: /home/bas/tpg-harness/p09b9_r1_sha.log
sha256: bb3ab1f89b337aa01241bc0978759c2f09f40b59a3d758dfd536beca14918d6b (1075 bytes)
```text
== b9 script main (expect f5cf14504c2a6847e8bd0d3aaddfefbc9cfee10a0d31e5430ab006a98a17800b)
f5cf14504c2a6847e8bd0d3aaddfefbc9cfee10a0d31e5430ab006a98a17800b  /home/bas/tpg-harness/p09b9-copy-1/automation/scripts/p09_b9_register.py
== b8 script (expect eac31421b6f724b457b6fcde195951c2822d3a6470c10d81666b67f8ca99a1b6)
eac31421b6f724b457b6fcde195951c2822d3a6470c10d81666b67f8ca99a1b6  /home/bas/tpg-harness/p09b9-copy-1/automation/scripts/p09_b8_register.py
== presnap list (expect 899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f)
899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f  /home/bas/tpg-harness/p09b9_presnap/target_files.sha
== registry csv main vs copy
08b5b64bfd67ace9c33dc5c1d5b2f4c90c140a9da99eab7563b91f0c1d75ba38  /home/bas/Projects/tpg/tracking/csv/artifact_registry.csv
08b5b64bfd67ace9c33dc5c1d5b2f4c90c140a9da99eab7563b91f0c1d75ba38  /home/bas/tpg-harness/p09b9-copy-1/tracking/csv/artifact_registry.csv
== git status main
?? automation/scripts/p09_b9_register.py
== git status copy
?? automation/scripts/p09_b9_register.py
```

### E3 | r2 fresh-copy 一次通过链
proves: 全链 rc 链（copy/sha/presnap/selftest/run/verify/bare/oneshot 拒绝）+205s ALL GREEN+sha 4 点行（registry main==copy 08b5b6…、b9 sha 5a0ff2…）——B62 复演一次通过的 rc 证据链
source: /home/bas/tpg-harness/p09b9_r2_chain.log
sha256: a14b88a3201ae1ac8c1a489138b1334b7fa3d5eb04bcd2744aa8025a72c37a22 (1003 bytes)
```text
[2026-12-18T16:19:37Z] === P09-B62 r1 chain start on ubuntu, disk: 14G free
[2026-12-18T16:19:37Z] stage copy begin
[2026-12-18T16:19:47Z] stage copy rc=0
[2026-12-18T16:19:48Z] stage sha rc=0 (4-point reconciliation passed, registry main==copy 08b5b64bfd67ace9c33dc5c1d5b2f4c90c140a9da99eab7563b91f0c1d75ba38, b9 sha 5a0ff2ff8ca7805cbe1cf2a680adbdca2efce4a7078244d2477da25e93ab571f)
[2026-12-18T16:19:48Z] stage presnap rc=0 (8 row counts captured)
[2026-12-18T16:19:48Z] stage selftest begin
[2026-12-18T16:19:48Z] stage selftest rc=0
[2026-12-18T16:19:48Z] stage run begin (anchor 2026-12-19T00:00:00Z)
[2026-12-18T16:23:01Z] stage run rc=0
[2026-12-18T16:23:01Z] stage verify begin
[2026-12-18T16:23:02Z] stage verify rc=0
[2026-12-18T16:23:02Z] stage bare begin
[2026-12-18T16:23:02Z] stage bare rc=0
[2026-12-18T16:23:02Z] stage oneshot begin (bare re-entry, refusal expected)
[2026-12-18T16:23:02Z] stage oneshot rc=1 (nonzero refusal)
[2026-12-18T16:23:02Z] === chain complete ALL GREEN in 205s
```

### E4 | r2 sha 4 点对账全文
proves: registry csv main==copy sha 同一+git status 双树（各仅未跟踪新登记脚本一行）+presnap 清单 sha——复演基线字节对账全文
source: /home/bas/tpg-harness/p09b9_r2_sha.log
sha256: 3c6705c8af839b179e02c50d82017e419793a84b1ee52b81df5e42724f197ee3 (1075 bytes)
```text
== b9 script main (expect 5a0ff2ff8ca7805cbe1cf2a680adbdca2efce4a7078244d2477da25e93ab571f)
5a0ff2ff8ca7805cbe1cf2a680adbdca2efce4a7078244d2477da25e93ab571f  /home/bas/tpg-harness/p09b9-copy-2/automation/scripts/p09_b9_register.py
== b8 script (expect eac31421b6f724b457b6fcde195951c2822d3a6470c10d81666b67f8ca99a1b6)
eac31421b6f724b457b6fcde195951c2822d3a6470c10d81666b67f8ca99a1b6  /home/bas/tpg-harness/p09b9-copy-2/automation/scripts/p09_b8_register.py
== presnap list (expect 899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f)
899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f  /home/bas/tpg-harness/p09b9_presnap/target_files.sha
== registry csv main vs copy
08b5b64bfd67ace9c33dc5c1d5b2f4c90c140a9da99eab7563b91f0c1d75ba38  /home/bas/Projects/tpg/tracking/csv/artifact_registry.csv
08b5b64bfd67ace9c33dc5c1d5b2f4c90c140a9da99eab7563b91f0c1d75ba38  /home/bas/tpg-harness/p09b9-copy-2/tracking/csv/artifact_registry.csv
== git status main
?? automation/scripts/p09_b9_register.py
== git status copy
?? automation/scripts/p09_b9_register.py
```

### E5 | self-test 双跑字节同一对
proves: copy 侧与 main 树 self-test 输出字节同一（sha fb7f12…）双名披露——VAL-P09-0030「self-test rc=0」断言的证据载体
note: 字节同一对（sha fb7f12…）
source: /home/bas/tpg-harness/p09b9_r2_selftest.log
sha256: fb7f129b88ebdfcff57382a93d34f96679c3d431de683a60a04b7a71708d4cf1 (375 bytes)
```text
SELF-TEST PASS: build_it_010 happy+spent+drift refusals with the closure coupling asserted; the REAL ISSUE-P07-010 face dual-state checked (B57 errata pre-state / closure post-state); bump_snap_row v180->v181 happy+spent; build_vr follow+append arithmetic and spent refusal; build_sh/bt/pt arithmetic; build_ck 13-id removal + guard chain; build_registry one self-row append
```

source: /home/bas/tpg-harness/p09b9_selftest_main.log
sha256: fb7f129b88ebdfcff57382a93d34f96679c3d431de683a60a04b7a71708d4cf1 (375 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E6 | r2 信封 run rc=0+OK 终门断言
proves: run 阶段 rc=0 的完整 OK 摘要：终门顺序（common/本脚本 self-test→--verify→裸验证器→双树 gofmt→middleware 整包 -race x10→裸跑→全模块 sweep 无 skip）在信封内执行——终门断言的在盘载体（copy 侧）
note: 与生产侧 run 日志字节同一（sha 29b29f…，见 E8）
source: /home/bas/tpg-harness/p09b9_r2_run.log
sha256: 29b29ffbb74c00d1863737c9ccdb69d95d30fa61cf5902a97fd096dcb40e755f (1401 bytes)
```text
OK P09-B62 written with anchor 2026-12-19T00:00:00Z
  the P09 ninth round (ISSUE-P07-010 owner-adjudication closure registration): IT OPEN->CLOSED with the closure paragraph appended to the B57 errata resolution per AIS-dev item 42 (2026-12-19) - keep the asm-faithful original behavior, no production synchronization, close as a standing risk disclosure; the resolution cites the in-repo evidence chain (B57 dual-source probe ART-P09-0026/EV-P09-001, B60 in-repo excerpts EV-P09-001..003, B61 hit-path same-family independent re-capture 14/20 EV-P09-004/ART-P09-0031); the park-leak retain-or-hand-over obligation resolves as RETAIN per the B56 acceptance record; the lifecycle-family remediation stays valid (VAL-P09-0016..0019); checkpoint open_issue_ids 14->13 (= the issue_tracker OPEN set); zero production face (reconstruction/ and go.mod/go.sum untouched); the other five race-family issues stay OPEN with risk states; ART-P09-0032 (this script) registered (REG 4259->4260); VR +VAL-P09-0030 + VAL-P06-002 v181 follow; BT/PT +P09-B62, SH S-20261219-001, snapshot 036 v181 (4260 rows PASS 0 drift); the terminal gate ran common/script self-test + --verify + bare validator + dual-tree gofmt + middleware whole-package -race x10 + bare run + full-module sweep with NO skip, sequentially INSIDE the envelope (no p03 re-run: the dependency plane is untouched, the B57/B60/B61 zero-bump precedent)
```

### E7 | r2 verify+bare+oneshot 拒绝
proves: --verify PASS 全文+裸验证器 PASS（root=copy-2，4260 行 0 drift）+ONE-SHOT rc=1 拒绝（无锚参数 usage 面）——复演侧收口三件
source: /home/bas/tpg-harness/p09b9_r2_verify.log
sha256: 14dfc1329a46ddd7a437a1d69822478041ae6061ea3667ea544bd0479650e98c (788 bytes)
```text
P09B9 VERIFY PASS: registry 4260 rows at the P09-B62 terminal state; ART-P09-0032 (this script) reg==disk; ISSUE-P07-010 CLOSED at the owner-adjudication closure state (AIS-dev item 42: asm-faithful keep, no production sync, standing risk disclosure; resolution = B57 errata + one closure paragraph, updated_at/closed_at anchored); checkpoint open_issue_ids 13 == the IT OPEN set; VR VAL-P09-0030 + VAL-P06-002 v181 follow; CK/MF pointers at P09-B62 with 2-hop history intact; BT/PT +P09-B62, SH S-20261219-001, snapshot 036 v181 pins the on-disk PASS record (4260 rows 0 drift); the five probed race-family issues + ISSUE-P06-062 kept at their pre-round states (zero movement); EVREG 792 zero-touch; FP/MT/MM/FM/go.mod/go.sum/matrix json+md/dep csv v4/report v5/p03 validator zero-touch
```

source: /home/bas/tpg-harness/p09b9_r2_bare.log
sha256: 7a7e19bb2423258f7737e1f6d5d374070ca12f523ce280ad32ac2e738c9a23e7 (177 bytes)
```text
{"result": "PASS", "id": "VAL-P06-003", "root": "/home/bas/tpg-harness/p09b9-copy-2", "rows": 4260, "checked": 4260, "self_excluded": 0, "drift": 0, "missing": 0, "dup_ids": 0}
```

source: /home/bas/tpg-harness/p09b9_r2_oneshot.log
sha256: b9a7425672ea15a4d2af811dbd1e3c165fdff4272e85ba067ba89db315a9b272 (63 bytes)
```text
usage: automation/scripts/p09_b9_register.py <ANCHOR_ISO8601Z>
```

### E8 | 生产 run rc=0+OK 终门断言
proves: 真仓生产 run 阶段 rc=0 的完整 OK 摘要（与 copy 侧字节同一）——VAL-P09-0030 终门断言的在盘载体（生产侧）
note: 与 E6 字节同一（sha 29b29f…）双名披露
source: /home/bas/tpg-harness/p09b9_production.log
sha256: 29b29ffbb74c00d1863737c9ccdb69d95d30fa61cf5902a97fd096dcb40e755f (1401 bytes)
```text
OK P09-B62 written with anchor 2026-12-19T00:00:00Z
  the P09 ninth round (ISSUE-P07-010 owner-adjudication closure registration): IT OPEN->CLOSED with the closure paragraph appended to the B57 errata resolution per AIS-dev item 42 (2026-12-19) - keep the asm-faithful original behavior, no production synchronization, close as a standing risk disclosure; the resolution cites the in-repo evidence chain (B57 dual-source probe ART-P09-0026/EV-P09-001, B60 in-repo excerpts EV-P09-001..003, B61 hit-path same-family independent re-capture 14/20 EV-P09-004/ART-P09-0031); the park-leak retain-or-hand-over obligation resolves as RETAIN per the B56 acceptance record; the lifecycle-family remediation stays valid (VAL-P09-0016..0019); checkpoint open_issue_ids 14->13 (= the issue_tracker OPEN set); zero production face (reconstruction/ and go.mod/go.sum untouched); the other five race-family issues stay OPEN with risk states; ART-P09-0032 (this script) registered (REG 4259->4260); VR +VAL-P09-0030 + VAL-P06-002 v181 follow; BT/PT +P09-B62, SH S-20261219-001, snapshot 036 v181 (4260 rows PASS 0 drift); the terminal gate ran common/script self-test + --verify + bare validator + dual-tree gofmt + middleware whole-package -race x10 + bare run + full-module sweep with NO skip, sequentially INSIDE the envelope (no p03 re-run: the dependency plane is untouched, the B57/B60/B61 zero-bump precedent)
```

### E9 | 生产收口三件
proves: --verify PASS 全文+裸验证器 PASS（root=真仓，4260 行 0 drift 0 missing 0 dup）+ONE-SHOT 拒绝（11 项执行态命中逐项枚举）
note: 与 copy 侧 verify 字节同一（sha 14dfc1…）双名披露
source: /home/bas/tpg-harness/p09b9_prod_verify.log
sha256: 14dfc1329a46ddd7a437a1d69822478041ae6061ea3667ea544bd0479650e98c (788 bytes)
```text
P09B9 VERIFY PASS: registry 4260 rows at the P09-B62 terminal state; ART-P09-0032 (this script) reg==disk; ISSUE-P07-010 CLOSED at the owner-adjudication closure state (AIS-dev item 42: asm-faithful keep, no production sync, standing risk disclosure; resolution = B57 errata + one closure paragraph, updated_at/closed_at anchored); checkpoint open_issue_ids 13 == the IT OPEN set; VR VAL-P09-0030 + VAL-P06-002 v181 follow; CK/MF pointers at P09-B62 with 2-hop history intact; BT/PT +P09-B62, SH S-20261219-001, snapshot 036 v181 pins the on-disk PASS record (4260 rows 0 drift); the five probed race-family issues + ISSUE-P06-062 kept at their pre-round states (zero movement); EVREG 792 zero-touch; FP/MT/MM/FM/go.mod/go.sum/matrix json+md/dep csv v4/report v5/p03 validator zero-touch
```

source: /home/bas/tpg-harness/p09b9_prod_bare.log
sha256: 34ec42902a0c1dfbd105b07637c0e431ba664b2853265caaa8bcbe6e32a692ff (165 bytes)
```text
{"result": "PASS", "id": "VAL-P06-003", "root": "/home/bas/Projects/tpg", "rows": 4260, "checked": 4260, "self_excluded": 0, "drift": 0, "missing": 0, "dup_ids": 0}
```

source: /home/bas/tpg-harness/p09b9_prod_oneshot.log
sha256: 4256cb2058eea1d812a90c00c7687136d6c0e43497edd1ed2ff3e719a2596a55 (665 bytes)
```text
ONE-SHOT GUARD: records already present (fully or partially executed) -> artifact_registry: ART-P09-0032 already present; artifact_registry: ART-P06-036 already at v181; checkpoint: the P09-B62 paragraph already present; checkpoint: last_session_id already S-20261219-001; manifest: the P09-B62 paragraph already present; validation_results: VAL-P09-0030 row already present; validation_results: VAL-P06-002 v181 marker already present; session_history: S-20261219-001 row already present; batch_tasks: P09-B62 row already present; project_tasks: P09-B62 row already present; issue_tracker: ISSUE-P07-010 already closed/carries the closure note; refusing to re-run
```

### E10 | 关键披露：B62 信封内终门原始 stdout 未落盘
proves: meta 披露段（无源文件）：B62 信封内 -race 十轮+sweep 等终门原始输出由登记脚本 capture_output 捕获成功即丢弃未落盘；失败路径=FATAL+全量字节回滚+run 阶段 rc≠0（代码形态见在册 ART-P09-0032 reg==disk 的 run_production 终门区块，sha 在 REG 在册行）；在盘决定性证据=E6/E8 的 run rc=0+OK 终门断言；独立重证见 E11
note: 本段为披露段，不引源文件
### E11 | 轮前独立复跑批（落盘补强）
proves: 本轮于 B62 终字节面独立重证终门声称：middleware 整包 -race -count=1 十轮逐轮落盘（10 ok 0 race 0 FAIL）+裸跑 1 ok+app 全模块 sweep 恰 35 ok 0 FAIL+双树 gofmt 0 行；presnap 字节同一（sha 899b0d…）对证零生产漂移——VAL-P09-0030「整包 -race 十轮 0 race+sweep 35/35 ok」声称的独立重证
note: GOTOOLCHAIN=go1.21.5 注入+QIHOO_IDC=prod 进程级；p09b10_presnap 与 p09b9_presnap 字节同一（sha 899b0d…）
source: /home/bas/tpg-harness/p09b10_cargo_race.log
sha256: cb035feafdec441e9f67a6863ee7e262e4b280981a3c47aa81f0941ccce37e79 (791 bytes)
```text
=== cargo -race round 1/10 ===
ok  	app/internal/router/middleware	7.138s
rc=0
=== cargo -race round 2/10 ===
ok  	app/internal/router/middleware	7.086s
rc=0
=== cargo -race round 3/10 ===
ok  	app/internal/router/middleware	7.123s
rc=0
=== cargo -race round 4/10 ===
ok  	app/internal/router/middleware	7.074s
rc=0
=== cargo -race round 5/10 ===
ok  	app/internal/router/middleware	7.123s
rc=0
=== cargo -race round 6/10 ===
ok  	app/internal/router/middleware	7.171s
rc=0
=== cargo -race round 7/10 ===
ok  	app/internal/router/middleware	7.102s
rc=0
=== cargo -race round 8/10 ===
ok  	app/internal/router/middleware	7.086s
rc=0
=== cargo -race round 9/10 ===
ok  	app/internal/router/middleware	7.109s
rc=0
=== cargo -race round 10/10 ===
ok  	app/internal/router/middleware	7.131s
rc=0
```

source: /home/bas/tpg-harness/p09b10_cargo_bare.log
sha256: 2de969c1961cba655d8b538328461dc8bf7e0d6c60c85fff8a308d82755728dc (82 bytes)
```text
=== cargo middleware bare run ===
ok  	app/internal/router/middleware	5.768s
rc=0
```

source: /home/bas/tpg-harness/p09b10_cargo_sweep.log
sha256: 8063afb2958552cd1f64a155853cdd6f889d08ca96451901f0205058d79800f5 (3750 bytes)
```text
=== cargo app full-module sweep (go test -count=1 -p 1 ./...) ===
ok  	app	10.157s
?   	app/configs	[no test files]
ok  	app/docs	0.007s
?   	app/internal/pkg/cache	[no test files]
ok  	app/internal/pkg/config	0.018s
?   	app/internal/pkg/db	[no test files]
ok  	app/internal/pkg/httplib_filter	0.183s
ok  	app/internal/pkg/intid	0.044s
ok  	app/internal/pkg/kafka_reporter	0.617s
?   	app/internal/pkg/log	[no test files]
?   	app/internal/pkg/util	[no test files]
ok  	app/internal/router	0.062s
ok  	app/internal/router/middleware	5.812s
?   	app/internal/web/code	[no test files]
ok  	app/internal/web/controller/chat_handler	0.050s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo	0.135s
ok  	app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity	0.008s
ok  	app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity	0.012s
ok  	app/internal/web/repository/api_repo/browser_result_repo	0.058s
?   	app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/datasets_repo	0.059s
?   	app/internal/web/repository/api_repo/datasets_repo/datasets_entity	[no test files]
ok  	app/internal/web/repository/api_repo/freq_limit_info_repo	0.090s
?   	app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/gpu_usage_api_repo	0.055s
?   	app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/llm_model_repo	0.066s
ok  	app/internal/web/repository/api_repo/location_info_repo	0.049s
?   	app/internal/web/repository/api_repo/location_info_repo/location_info_entity	[no test files]
ok  	app/internal/web/repository/api_repo/openai_model_repo	0.084s
ok  	app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity	0.008s
ok  	app/internal/web/repository/api_repo/openai_tokenize_repo	0.028s
?   	app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/pot_api_repo	0.030s
?   	app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity	[no test files]
ok  	app/internal/web/repository/api_repo/push_to_pingce_repo	0.054s
?   	app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity	[no test files]
ok  	app/internal/web/repository/api_repo/robot_repo	0.013s
ok  	app/internal/web/repository/api_repo/search_result_repo	0.048s
?   	app/internal/web/repository/api_repo/search_result_repo/search_result_entity	[no test files]
ok  	app/internal/web/repository/api_repo/sensitive_word_repo	0.115s
?   	app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity	[no test files]
ok  	app/internal/web/repository/api_repo/so_model_repo	0.082s
ok  	app/internal/web/repository/api_repo/so_model_repo/so_model_entity	0.011s
ok  	app/internal/web/repository/api_repo/so_model_tokenize_repo	0.061s
?   	app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity	[no test files]
ok  	app/internal/web/repository/api_repo/vector_model_repo	0.036s
?   	app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity	[no test files]
?   	app/internal/web/service/assistants_service/entity	[no test files]
?   	app/internal/web/service/audio_service/entity	[no test files]
ok  	app/internal/web/service/chat_service	13.027s
ok  	app/internal/web/service/chat_service/entity	0.013s
ok  	app/internal/web/service/crontab_service	0.019s
ok  	app/internal/web/service/images_service/entity	0.040s
?   	app/internal/web/service/moderations_service	[no test files]
ok  	app/pkg/r3labs/sse	0.037s
rc=0
```

source: /home/bas/tpg-harness/p09b10_cargo_gofmt.log
sha256: b93e66a443517e3fa5ebef89e8ec067b5640abf28f5c2d959f115c16ffa9184d (128 bytes)
```text
=== cargo gofmt -l reconstruction/go-lego (expect empty) ===
rc=0
=== cargo gofmt -l reconstruction/app (expect empty) ===
rc=0
```

source: /home/bas/tpg-harness/p09b10_presnap/target_files.sha
sha256: 899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f (11721 bytes)
```text
dbf40839f122958aeb9b1b6a02433b6407a2ef7697268b7535e7ec74e74d704f  reconstruction/app/internal/router/middleware/middle_disablelog.go
4a58b13cf536a12ed3d2d0f137bf6ba52b3c1ab316739e2d5b695e89e39b5c4d  reconstruction/app/internal/router/middleware/middle_freq_limit.go
1dbf0357bbafe7464d17f45b844fc26e0064c8f0315a72abb28a59e6f7c1f87d  reconstruction/app/internal/router/middleware/middle_freq_limit_v2.go
b217b87d854bc055f9c3e5977a67b3386e018acb60a0c699508c23cd24567b65  reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go
1bacb6e98b04fb4f36d2dc293e30b371c6583fcdc973901dc1535d406d3a0119  reconstruction/app/internal/router/middleware/middle_init_param.go
a22667b1123e48a5cfe35c0c91998cffa209fcc858c6bfb67789bfe63fb86ac5  reconstruction/app/internal/router/middleware/middle_model_dispatch.go
9a2ad1da81ff3ac03d2fe5eda6f3667a0c2d090681069499aeb08dd603f3d9ae  reconstruction/app/internal/router/middleware/middle_model_redirect.go
da896ba73b6e14c0f1fe1ac1df7f5eacd5edc52f2427c0e927da1038531daa18  reconstruction/app/internal/router/middleware/middle_param_validate_cores_w2.go
3d97e4244302d47aede4ca91385fefcf864d19883784b0876e424d3c5f791342  reconstruction/app/internal/router/middleware/middle_param_validate.go
f6e9889b2861bf021192332ab27be1c1cbc045bb8bbf040d1507aaa21b574246  reconstruction/app/internal/router/middleware/middle_param_validate_w2a_cores_large.go
13eac954e3a17bae52eb3b0ce27be6e8aa20484868badc8e86b68e7004eb23ea  reconstruction/app/internal/router/middleware/middle_param_validate_w2a_cores_small.go
ca19228c913f4d287fb76041dd2c89a998611f1590e89442b40e7720397020ea  reconstruction/app/internal/router/middleware/middle_param_validate_w2a_range.go
30c85751ba90971031767a397523af2328e792389997bbd62e64f4a1a3d40a75  reconstruction/app/internal/router/middleware/middle_param_validate_w2b_cores_evalaud.go
e71e3b25c93a03371abad03005edf26d304e2c0d739887a33c62e0d933691b56  reconstruction/app/internal/router/middleware/middle_param_validate_w2b_cores_genmod.go
acc08d38b836b4dcee63314fc2f0348eb89369521eb41b5f306a7c34a08ffc4b  reconstruction/app/internal/router/middleware/middle_param_validate_w2b_range.go
07a3150c4dae1dc00dbeadc9e1cbdc6884bd5847759b3abb30f0d865162d141b  reconstruction/app/internal/router/middleware/middle_param_validate_w2c_cores_img1.go
3e50ff1895edbc91317142c287f4b9a15b82a9db22c274f3df102bbf892e4246  reconstruction/app/internal/router/middleware/middle_param_validate_w2c_cores_img2.go
ce34aeafd230a8c965bbf58b384a5405445dba35c7f1956d3445e08e85418774  reconstruction/app/internal/router/middleware/middle_param_validate_w2c_cores_img3.go
a1918a800fb4989fed67069e873833ddce75ef9cb3c6ff9fe134edf5d528553d  reconstruction/app/internal/router/middleware/middle_param_validate_w47_test.go
29746b83dc368d72bd782227b45bc07691ac6da5491bd5a6a3f04af1b96d74ad  reconstruction/app/internal/router/middleware/middle_param_validate_w48_test.go
16b3f90d08c7a041df017b5df7e72b7c4e0cf374bcd55dd2822c8a6f0ba50102  reconstruction/app/internal/router/middleware/middle_param_validate_w49_test.go
7630ef4e99966fbcfbea5ca17b7b14d4b67ddf27189530c0382e181c484a675d  reconstruction/app/internal/router/middleware/middle_param_validate_w50_test.go
09b773e643acd1fbbd13d3f4ded9e48c15416ef1e2dce8e4a4afc94dff902df1  reconstruction/app/internal/router/middleware/middle_process_browser.go
35c1b26e73729537c2eb684e2088eaea0f9d54ac7c6420b20a57ca73d4484c00  reconstruction/app/internal/router/middleware/middle_process_browser_test.go
ba9b68505b247b5952e6969f061e0cb1ac34baa72bbc829c1c01d1de604029a8  reconstruction/app/internal/router/middleware/middle_process_prompt.go
b89421211f32df2f266314c06310f7d01b383aff413652440493e225c736616f  reconstruction/app/internal/router/middleware/middle_process_prompt_test.go
9f7441e1cf12ac27459d59e03c2e32192acd6ad6276020108abcc4434fb17d64  reconstruction/app/internal/router/middleware/middle_process_retrieval.go
da72ad2f1e4748fd1964494e220cae0393ba06b03a9e6b5aef4ce31aadf825e5  reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go
e19d632b7ca963972477136657bfc5c2b8cb867d0e6cb1c0f1a9738e05b1e040  reconstruction/app/internal/router/middleware/middle_process_web_search_and_retrieval.go
1b8e97e09f899416c214bc454d4a7832c8c4aaf4104f64efa6d2bb9addc50386  reconstruction/app/internal/router/middleware/middle_process_web_search.go
bfab1708b57bc531f45e85690bc71839953a2f650471552e1c7dbbd72011b859  reconstruction/app/internal/router/middleware/middle_process_web_search_w44c_test.go
e021e451e9ef71d5e1f9e941f2489401e6f022d8adaef11e21abd97f9a04a99e  reconstruction/app/internal/router/middleware/middle_process_web_search_w44d_test.go
87459800ffc91b8af50a59bd94fc61816c3aa1a71efedf5414368036e3c998d4  reconstruction/app/internal/router/middleware/middle_process_web_search_w45b_test.go
9201f041de19ca8fc6d29cf011b77544ab295d4688f19e27eafbe1561e62380e  reconstruction/app/internal/router/middleware/middle_process_web_search_w45_test.go
446e2061b145ea428f2f544ea1760ceffbe38f8f239d97fb88aace29a0d96e96  reconstruction/app/internal/router/middleware/middle_typeeq_w51_test.go
7223ba546a92eaf8ce6c68c4d7a45e90b57fc707b303db0ca6d7b24e1a43e0eb  reconstruction/app/internal/router/middleware/middle_update_log.go
a8c198fef6551bde5b6eea1e4e768a77aa5db7e88e9a69ecfc6b8aadec22a82d  reconstruction/app/internal/router/middleware/middleware.go
90fc895042c456798515dec80be2f35fff9e33c88ff5283314d5722bfca82dd3  reconstruction/app/internal/router/middleware/middleware_handlers.go
1cc7ed654817bcd2a46f2b3e1f895d2f6179f9460fbac02bf7c3004f408ed4e6  reconstruction/app/internal/router/middleware/middleware_handlers_test.go
0f8674eaff47ad3dc16ef9a282b1ea6b139e0b2cd0310b093b52cb64b9c47364  reconstruction/app/internal/router/middleware/middleware_w12_test.go
51723f4ade41cf16be2941c116d7bf0e99e3e72ec853ae24993da1bb1eab5d0c  reconstruction/app/internal/router/middleware/middle_whitelist.go
d262d933b92ef52cbb027f244856ad7948ad7f769e72d50aee30ccd9e1fde315  reconstruction/app/internal/router/middleware/prom_init_test.go
3e5f46eba161dafcb70f3777da9ed8001c1db62ca2fcc5396e2c7730325b0426  reconstruction/app/internal/web/service/chat_service/agent_tools_report.go
7b3a94ba0f3dbdbb87858e9f1bc1222b6d76e666bc66112b974af1efc308a3d5  reconstruction/app/internal/web/service/chat_service/context_b42_fakes_test.go
6a854a7ce89048bf89fd3c028d9d56edb1c0ceba73e088178cbca1edd7d969e9  reconstruction/app/internal/web/service/chat_service/realctx_test.go
f1e46fdd5d334940caf5fdeec101d7c9ceebb085c17f2fe61aa481dc0cd6b57e  reconstruction/app/internal/web/service/chat_service/service_append_buffer.go
c00eccd0a8e714d62720713d4b7d5e9c231cf2d08e11386c1311ad9411771170  reconstruction/app/internal/web/service/chat_service/service_completions_entry_async_test.go
f88dfe138a8a7c1c3506e8841db78304c72e1e249f3981ed13bda3322b1ad197  reconstruction/app/internal/web/service/chat_service/service_completions_entry.go
a1a5abda43df2671c2f68b9477d8d20dc72976209387ea9229bf4f6e6d215f76  reconstruction/app/internal/web/service/chat_service/service_completions_entry_test.go
4909a8f746e1efa65b51056382c846c6d84c8695100ce23de4ad47f1a3e2584e  reconstruction/app/internal/web/service/chat_service/service_completions.go
2872ee7773e2864d479f42523b4d5b3f365a84db29aa25d3bd0b4352efa9b9fd  reconstruction/app/internal/web/service/chat_service/service_disposition.go
b0de2fc31515633f8cee124355495dd9aca76eb8d0d324bad508cd6baf7f65a6  reconstruction/app/internal/web/service/chat_service/service_disposition_test.go
c23cf00f1e9b08d93d54606e5ef9b843037bcc3bf86cc1e4d0ec21040fbddd0a  reconstruction/app/internal/web/service/chat_service/service_eval_notstream.go
ebf35fb87e9b809ca781ac92f28cac51ecd7b40bf3bcd3c4cfbe0f1744f8676f  reconstruction/app/internal/web/service/chat_service/service_eval_stream.go
52b83ef0488fe30291a0dfe6cdff5802fe13dd3e945e84a05c933de5917656b5  reconstruction/app/internal/web/service/chat_service/service_eval_test.go
ea394d89ecd213ab986a97c7eba62620348e080787ec0f193d0c0cbcaaacfe31  reconstruction/app/internal/web/service/chat_service/service.go
19118b2858c12101d6fb28fffd66784ef0456f928b48a255336a51fc53cdfebb  reconstruction/app/internal/web/service/chat_service/service_main_pipeline.go
ee568bf081bfb52ea2bde6cc5d7adbf2753ef246fbd78f5a32455d6c44a3a6fe  reconstruction/app/internal/web/service/chat_service/service_main_pipeline_notstream.go
14ff22d7e9ccb3450a63fbf0185c3d8b65854f6a1f208e188fe861c204635406  reconstruction/app/internal/web/service/chat_service/service_main_pipeline_test.go
93646c7e75f8aaa4d6dc8256fdbdb94ca614aa4fa95145c423d5e1c2eb7680dd  reconstruction/app/internal/web/service/chat_service/service_param.go
508bff6144f64251ce22b06dc1cbf50af10b8f94dde4173f62c8327426c5042e  reconstruction/app/internal/web/service/chat_service/service_param_test.go
67c0ebd917dd0e77774ca6a3f31be9ca30abdc7738eb12320f070a303f30a52f  reconstruction/app/internal/web/service/chat_service/service_pre_report.go
9ac6c22ddf49261aec0fba742f8e90ef9dd94190cfa7f419c9bad60f4f3a148f  reconstruction/app/internal/web/service/chat_service/service_pre_report_test.go
b16f64a4ad274871b6f492f55d6131f6864df500580721f5f39cb2b095a7be70  reconstruction/app/internal/web/service/chat_service/service_process.go
58d6a6a157561bb6bb94a31fd807ee86e90fffae9dd24d47f2efa219ad24d3a5  reconstruction/app/internal/web/service/chat_service/service_question_notstream_async_test.go
6592f932ee16ccdb075154415837e007a3d65dca58d3f7a2d54a5b62fbeeba0a  reconstruction/app/internal/web/service/chat_service/service_question_notstream.go
62bef8c14714719c9a18c6815381428749e2a381758a535c075d2bcd58361e1f  reconstruction/app/internal/web/service/chat_service/service_question_notstream_test.go
a5cb07a9139a592d06e1e2494b32ae2f545a09db0fec1068c0c4c29da6496998  reconstruction/app/internal/web/service/chat_service/service_question_stream_async_test.go
a77d85c6e21681a8acabf60312f19dcb7ec8a1e34cb340dda0ca5b60b836fc19  reconstruction/app/internal/web/service/chat_service/service_question_stream.go
e2f992474d51f88f81f7345f533c88638e516dc11ce662dd4ed8e893b600dba3  reconstruction/app/internal/web/service/chat_service/service_question_stream_test.go
68939281f23fdbcd346c1acb868e574f357aa55707eb6191c9ad18412e0fdc75  reconstruction/app/internal/web/service/chat_service/service_sensitive_async_test.go
ae8c91470043e31f3557acd420131e8c0dd40f82509a391c8ac09cf6b6d3c121  reconstruction/app/internal/web/service/chat_service/service_sensitive_flow_async_test.go
2406c57301c8ba60f649f258d07b7671f0e9f16c5832a96d5ddf3c4a86f534c7  reconstruction/app/internal/web/service/chat_service/service_sensitive_flow.go
35339ffc18967a5a7d23ff2a69694aab3c8da13cc17f91b1176544cf2c37c5b7  reconstruction/app/internal/web/service/chat_service/service_sensitive_flow_test.go
625878875e491878a9414ea79b9a64cae975860b0597b1ff7f0667b4802c6233  reconstruction/app/internal/web/service/chat_service/service_sensitive.go
9027859ab9fcefe00d5aef6be0267a743fe3a3949c7941d52378cc494020c86b  reconstruction/app/internal/web/service/chat_service/service_sensitive_test.go
8a877599a5f0194ee28d8e75914536edc58af673af439ab11d36a6c6ae85e99f  reconstruction/app/internal/web/service/chat_service/service_test.go
7a78040479aef6055ff9640a653b441420cff43013efd4f6710ecce894f73ceb  reconstruction/app/internal/web/service/chat_service/service_trace_log.go
4b0163eec9a178bd6bd1cc55ffd20194d0d95d008892c32f501ceedc40e17f37  reconstruction/app/internal/web/service/chat_service/service_trace_log_test.go
6c5979d6f70b072363a22abb81732a7eeab082ca4626e94b46b230d386fbf407  reconstruction/app/internal/pkg/log/log.go
35edef61239b2d43bba4c60b15b42c33b58a043a1d160658135e05404089ab1d  reconstruction/go-lego/pkg/logger/logger.go
4fcb35088c7d9ea8aa7c0b639bcfba7030b08e18fd543b60e03cff2acb4c32ba  reconstruction/go-lego/pkg/logger/logger_test.go
```

source: /home/bas/tpg-harness/p09b9_presnap/target_files.sha
sha256: 899b0df6378f77de0475a6d2316d8985c5d94b377e491aee369ec6ec5a27bc3f (11721 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

