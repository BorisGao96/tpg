# P09-B58 登记轮运行日志决定性摘录（EV-P09-002；ART-P09-0027）

- 背景：B57/B58 两轮外审共同点名的证据边界缺口——race 门禁与验证链日志在仓库外（/home/bas/tpg-harness）、外审不可独立复核；本件把 P09-B58 轮关键运行断言的决定性摘录入仓，使外审可在仓内独立复核（含 -race 终门翻转史与 w46 种子加固的触发原件）。
- 摘录规则：每类只取能独立证明关键断言的运行记录；各源文件均为单记录短日志，整文件即决定性段，逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。
- 轮次：P09-B58（S-20261218-001，per-DEP 版本特征确认+图钉对齐+w46 种子加固轮；登记脚本 p09_b5_register.py ART-P09-0024）。
- 由 P09-B60 登记轮 p09_b7_register.py（S-20261218-003）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | r1 attempt-1 -race 终门 FATAL（round 2/10）
proves: 整包 -race 门第 2/10 轮真实 FAIL 触发 FATAL 回滚（当时归因 13GB 并发拷贝资源争用、此后同面 20+ 轮未再现——翻转史原件之一）
source: /home/bas/tpg-harness/p09b5_r1_run.log
sha256: 2500eff23905b3eb22921c45fc2bf30d9716fb6cae4029fb2878e7a7534a1c6c (1323 bytes)
```text
FATAL: terminal gate failed (middleware whole-package -race round 2/10 rc=1, VR row VAL-P09-0025); rolling back all files
32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
FAIL
FAIL	app/internal/router/middleware	7.112s
FAIL
```

### E2 | -race 门 10 连绿孤证（FATAL 后立即 10 轮独立复跑全 ok）
proves: 同面 10 轮独立整包 -race 复跑全部 ok——该次 FATAL 未在同面再现的孤证记录（10 个单行日志逐个对账）
note: 时间序=E1 的 FATAL 之后、r1 attempt-2 之前
source: /home/bas/tpg-harness/p09b5_r1_race_1.log
sha256: 84995eb6e856a38dc42e3c7672499a76cc1e5724112f93b4e151f7e8cf6af190 (43 bytes)
```text
ok  	app/internal/router/middleware	7.005s
```

source: /home/bas/tpg-harness/p09b5_r1_race_2.log
sha256: 9278535d1667ba42a3f50f95c7775d8a2180d2191200bc38be307165d45f55b0 (43 bytes)
```text
ok  	app/internal/router/middleware	6.921s
```

source: /home/bas/tpg-harness/p09b5_r1_race_3.log
sha256: f972d703b64abcc5db8b38c9061d5e6a1fd239270079ab8ba517d0e4e2dc8aa5 (43 bytes)
```text
ok  	app/internal/router/middleware	6.964s
```

source: /home/bas/tpg-harness/p09b5_r1_race_4.log
sha256: c4740b0a5ab3ad643887026bd7d274a71d33ccc9b652f62bdea58fda721c0625 (43 bytes)
```text
ok  	app/internal/router/middleware	6.943s
```

source: /home/bas/tpg-harness/p09b5_r1_race_5.log
sha256: a6e0e77199716372537d50caa1275c45d7fc99fe8c15a545acf0e33d6eb35c72 (43 bytes)
```text
ok  	app/internal/router/middleware	6.962s
```

source: /home/bas/tpg-harness/p09b5_r1_race_6.log
sha256: 6b1ea8ec9e33c752ad086eb71bbab0e891e6e62d1335bed5da0cecaf46ee81b1 (43 bytes)
```text
ok  	app/internal/router/middleware	7.011s
```

source: /home/bas/tpg-harness/p09b5_r1_race_7.log
sha256: af207b0dc4e1b08b1106baa890949b724a27b2af8631fb53bb4e6b4bdb616967 (43 bytes)
```text
ok  	app/internal/router/middleware	7.035s
```

source: /home/bas/tpg-harness/p09b5_r1_race_8.log
sha256: a5c4260d058dcb1959713070b16a1131ce710f2ecc9cda4bdfdaa6334d732a00 (43 bytes)
```text
ok  	app/internal/router/middleware	7.041s
```

source: /home/bas/tpg-harness/p09b5_r1_race_9.log
sha256: dd32dae0445c6f82a0fcb4475c79db7201490f397ea33a755caf011dd8f0eea7 (43 bytes)
```text
ok  	app/internal/router/middleware	7.028s
```

source: /home/bas/tpg-harness/p09b5_r1_race_10.log
sha256: 7c2e2862590764848c7075ea3b0c31dd900f2b5b87c9c80cb9778988483bb754 (43 bytes)
```text
ok  	app/internal/router/middleware	7.019s
```

### E3 | r1 attempt-2/3 OK（v1 脚本复演通过面）
proves: v1 脚本（加固前，5 bump 口径）fresh-copy 复演 attempt-2/3 rc=0 OK 面；两份日志字节同一
note: 字节同一对（sha 8b8fb837…）双名披露
source: /home/bas/tpg-harness/p09b5_r1_run2.log
sha256: 8b8fb837aeb77bdf2fcb090d812792debfdc65aa1390c17653041e163efc9ccb (1026 bytes)
```text
OK P09-B58 written with anchor 2026-12-18T00:00:00Z
  the P09 fifth round: per-DEP binary_match_status version-feature confirmation (ISSUE-P07-002 CLOSED) + graph-pin alignment (5 rows): the matrix rerun over all 82 deps is FATAL-free with zero hard counterexamples; 61 rows upgraded to VERSION_FEATURE_CONFIRMED/A (57 feature-confirmed + 4 drift re-audit rows 042/047/067/075 on the beego caliber), 21 kept (10 ABSENT + 7 graph-gap + 4 below threshold); go.mod 5 indirect requires raised to the buildinfo values and tidy regenerated go.sum 489->487 (strict whitelist line-diff); p03 validator V6 vocabulary extended + 11/11 PASS; ISSUE-P07-002 closed (open_issue_ids 15->14); the B57 review-pass verdict folded; REG 4248->4252 (5 bumps + ART-P09-0021..0024); BT/PT +P09-B58, SH S-20261218-001, VR VAL-P09-0023..0025 + the VAL-P03-002 rerun row, snapshot 036 v177 (4252 rows PASS 0 drift); FP/EVREG/MT/MM/FM zero-touch; the terminal gate ran -race x10 + bare + full-module sweep with NO skip, sequentially INSIDE the envelope
```

source: /home/bas/tpg-harness/p09b5_r1_run3.log
sha256: 8b8fb837aeb77bdf2fcb090d812792debfdc65aa1390c17653041e163efc9ccb (1026 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E4 | r1 self-test PASS（78 项白名单负向校验全 trip）
proves: 自测全绿——含「78 项形状串白名单逐项验证仍触发形状扫描」负向边界
source: /home/bas/tpg-harness/p09b5_r1_selftest.log
sha256: cc80bfd626679c51209cfb76be70d5a1384c3a23f8626c76b2c5b54b93c2804e (1135 bytes)
```text
SELF-TEST PASS: the P09-B58 face — the registry builder bumps the 5 pinned files (go.mod/go.sum/dep csv/p03 validator/report) recomputing size/sha and appends ART-P09-0021..0023 + the self row, refusing the spent state; the IT close builder flips ISSUE-P07-002 OPEN->CLOSED with the full resolution and refuses spent/wrong-state input; the PT/BT/ck/mf/sh/vr builders pass synthetic positives and refuse spent/drifted/missing-predecessor/duplicate states (ck removes ISSUE-P07-002 from open_issue_ids with the 2-hop guards); the dep note composer emits the per-class disclosures (upgrade/drift/ABSENT/graph-gap/below-threshold/count-delta); the go.mod/go.sum line-diff whitelists accept the exact tidy diff and refuse any extra change; the p03 upgrade patcher accepts a needle-bearing text and refuses a missing needle; the deliverable sweep passes on the live bytes at either plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG/DEPCSV live byte round-trips; the MOD-040.json serialization caliber pinned; sec.12 boundary positives/negatives with all 78 allowlist entries verified to trip the shape scan and the new record texts run clean
```

### E5 | r2 attempt-1 前置拒绝（VR 平面弄脏拒绝）
proves: 前置断言拒绝 VR 行数/尾行漂移（简报虚构 p03 基线步骤所致——p03 实跑按设计追加 VAL-P03-002 复跑行弄脏平面被拒；VR 还原 B57 字节）——轮前裸平面纪律的守卫原件
source: /home/bas/tpg-harness/p09b5_r2_run.log
sha256: c6ea4a29197ab184745594f7339feb63b9da03da4078f67e8a30e3b51cf77889 (59 bytes)
```text
PRECONDITION REFUSAL: validation_results rows/tail drifted
```

### E6 | r2 attempt-2 矩阵 FATAL（缓存根被回收 5 模块缺失）
proves: 矩阵复跑 rc=2 FATAL——5 个 pinned 上游源在全部缓存根缺失（磁盘回收删除 p09b58-modcache）；守卫+回滚干净；缓存随后按登记矩阵 json 的 220 模块版本并集重建
source: /home/bas/tpg-harness/p09b5_r2b_run.log
sha256: 092c0c02175bdc1363eb735c60282613fd9b5532958c9571ea8833c99bcff830 (1268 bytes)
```text
FATAL: matrix rerun rc=2 (2=drift remains); rolling back all files
: 60,
 "recommend_keep": 22,
 "absent_rows": 10,
 "g1_drift_rows": [],
 "fatal_inconsistencies": [
  "DEP-024: pinned upstream source github.com/go-sql-driver/mysql@v1.7.1 not found in any cache root",
  "DEP-025: pinned upstream source github.com/google/go-querystring@v1.1.0 not found in any cache root",
  "DEP-048: pinned upstream source github.com/shopspring/decimal@v1.2.0 not found in any cache root",
  "DEP-066: pinned upstream source go.uber.org/automaxprocs@v1.5.3 not found in any cache root",
  "DEP-081: pinned upstream source gorm.io/gorm@v1.22.2 not found in any cache root"
 ],
 "deep_dive_ids": [
  "DEP-046",
  "DEP-068",
  "DEP-013",
  "DEP-003",
  "DEP-022",
  "DEP-082"
 ]
}
FATAL: DEP-024: pinned upstream source github.com/go-sql-driver/mysql@v1.7.1 not found in any cache root
FATAL: DEP-025: pinned upstream source github.com/google/go-querystring@v1.1.0 not found in any cache root
FATAL: DEP-048: pinned upstream source github.com/shopspring/decimal@v1.2.0 not found in any cache root
FATAL: DEP-066: pinned upstream source go.uber.org/automaxprocs@v1.5.3 not found in any cache root
FATAL: DEP-081: pinned upstream source gorm.io/gorm@v1.22.2 not found in any cache root
```

### E7 | r2 attempt-3 -race FATAL（w46 种子窗竞态真翻转→触发加固）
proves: 整包 -race 第 1/10 轮真实 FAIL——w46 种子窗竞态真翻转（ts=now 种子在插值间隙的翻转），root cause 确认与种子加固（future anchor）的触发原件
source: /home/bas/tpg-harness/p09b5_r2c_run.log
sha256: 46abefe290f320e15c765e72d72f1726291aa930c9bded44927d566e83b73dba (1323 bytes)
```text
FATAL: terminal gate failed (middleware whole-package -race round 1/10 rc=1, VR row VAL-P09-0025); rolling back all files
32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
[32m* [register env prod][0m
[32m* [register pprof][0m
FAIL
FAIL	app/internal/router/middleware	6.108s
FAIL
```

### E8 | 加固后 self-test PASS（v2/v3 脚本）
proves: 加固后脚本自测全绿（w46 种子加固后 6 bump 口径）；两份字节同一
note: 字节同一对（sha 0a55808b…）双名披露
source: /home/bas/tpg-harness/p09b5_r3_selftest.log
sha256: 0a55808b42e30bcc5c4f47a91f01474a1831bade10f8a4e7a77a7aee5ab541ae (1150 bytes)
```text
SELF-TEST PASS: the P09-B58 face — the registry builder bumps the 6 pinned files (go.mod/go.sum/dep csv/p03 validator/report/w46 test seeds) recomputing size/sha and appends ART-P09-0021..0023 + the self row, refusing the spent state; the IT close builder flips ISSUE-P07-002 OPEN->CLOSED with the full resolution and refuses spent/wrong-state input; the PT/BT/ck/mf/sh/vr builders pass synthetic positives and refuse spent/drifted/missing-predecessor/duplicate states (ck removes ISSUE-P07-002 from open_issue_ids with the 2-hop guards); the dep note composer emits the per-class disclosures (upgrade/drift/ABSENT/graph-gap/below-threshold/count-delta); the go.mod/go.sum line-diff whitelists accept the exact tidy diff and refuse any extra change; the p03 upgrade patcher accepts a needle-bearing text and refuses a missing needle; the deliverable sweep passes on the live bytes at either plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG/DEPCSV live byte round-trips; the MOD-040.json serialization caliber pinned; sec.12 boundary positives/negatives with all 78 allowlist entries verified to trip the shape scan and the new record texts run clean
```

source: /home/bas/tpg-harness/p09b5_r4_selftest.log
sha256: 0a55808b42e30bcc5c4f47a91f01474a1831bade10f8a4e7a77a7aee5ab541ae (1150 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E9 | r3/r4/生产 OK 三件字节同一
proves: v2（r3）/v3（r4）fresh-copy 复演与真仓生产三者的 run OK 面字节同一——登记脚本输出确定性
note: 字节同一组（sha 6645c032…）三名披露
source: /home/bas/tpg-harness/p09b5_r3_run.log
sha256: 6645c03219dc5bc6c6849d29f8eeec13f2c476ff4d2d9e486bf8b2fed4c6c8c8 (1026 bytes)
```text
OK P09-B58 written with anchor 2026-12-18T00:00:00Z
  the P09 fifth round: per-DEP binary_match_status version-feature confirmation (ISSUE-P07-002 CLOSED) + graph-pin alignment (5 rows): the matrix rerun over all 82 deps is FATAL-free with zero hard counterexamples; 61 rows upgraded to VERSION_FEATURE_CONFIRMED/A (57 feature-confirmed + 4 drift re-audit rows 042/047/067/075 on the beego caliber), 21 kept (10 ABSENT + 7 graph-gap + 4 below threshold); go.mod 5 indirect requires raised to the buildinfo values and tidy regenerated go.sum 489->487 (strict whitelist line-diff); p03 validator V6 vocabulary extended + 11/11 PASS; ISSUE-P07-002 closed (open_issue_ids 15->14); the B57 review-pass verdict folded; REG 4248->4252 (6 bumps + ART-P09-0021..0024); BT/PT +P09-B58, SH S-20261218-001, VR VAL-P09-0023..0025 + the VAL-P03-002 rerun row, snapshot 036 v177 (4252 rows PASS 0 drift); FP/EVREG/MT/MM/FM zero-touch; the terminal gate ran -race x10 + bare + full-module sweep with NO skip, sequentially INSIDE the envelope
```

source: /home/bas/tpg-harness/p09b5_r4_run.log
sha256: 6645c03219dc5bc6c6849d29f8eeec13f2c476ff4d2d9e486bf8b2fed4c6c8c8 (1026 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

source: /home/bas/tpg-harness/p09b5_production.log
sha256: 6645c03219dc5bc6c6849d29f8eeec13f2c476ff4d2d9e486bf8b2fed4c6c8c8 (1026 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E10 | --verify PASS 对（5→6 bumped pins 打印修正对账）
proves: r3（v2）verify 报 5 bumped pins、r4（v3）报 6（w46 test v5 计入）——v2→v3 唯一差异=打印枚举修正，rc 均 0；r4 与生产 prod_verify 字节同一
note: r4_verify 与 prod_verify 字节同一（sha 3f2fe774…）
source: /home/bas/tpg-harness/p09b5_r3_verify.log
sha256: 5448e77edb8e140196d26ef0d1e7e4a16d556272797bd5e5fbf3e89ee0c57836 (543 bytes)
```text
P09B5 VERIFY PASS: registry 4252 rows at the P09-B58 terminal state; 5 bumped pins (go.mod v8/go.sum v5/dep csv v3/p03 validator v4/report v4) + ART-P09-0021..0024 reg==disk; ISSUE-P07-002 CLOSED (open_issue_ids 15->14) with ISSUE-P07-010 kept OPEN; CK/MF pointers at P09-B58 with 2-hop history intact; BT/PT +P09-B58, SH S-20261218-001, VR VAL-P09-0023..0025 + the VAL-P03-002 rerun row; snapshot 036 v177 pins the on-disk PASS record (4252 rows 0 drift); FP/EVREG/MT/MM/FM zero-touch; go.mod/go.sum/dep CSV/matrix/validator invariants clean
```

source: /home/bas/tpg-harness/p09b5_r4_verify.log
sha256: 3f2fe7747b18495f997725de35d1e0c6410b5974f94adb0358adfcf535819e8d (555 bytes)
```text
P09B5 VERIFY PASS: registry 4252 rows at the P09-B58 terminal state; 6 bumped pins (go.mod v8/go.sum v5/dep csv v3/p03 validator v4/report v4/w46 test v5) + ART-P09-0021..0024 reg==disk; ISSUE-P07-002 CLOSED (open_issue_ids 15->14) with ISSUE-P07-010 kept OPEN; CK/MF pointers at P09-B58 with 2-hop history intact; BT/PT +P09-B58, SH S-20261218-001, VR VAL-P09-0023..0025 + the VAL-P03-002 rerun row; snapshot 036 v177 pins the on-disk PASS record (4252 rows 0 drift); FP/EVREG/MT/MM/FM zero-touch; go.mod/go.sum/dep CSV/matrix/validator invariants clean
```

source: /home/bas/tpg-harness/p09b5_prod_verify.log
sha256: 3f2fe7747b18495f997725de35d1e0c6410b5974f94adb0358adfcf535819e8d (555 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E11 | 裸验证器双副本 PASS（copy-4/copy-5 各 4252 行 0 drift）
proves: 两个独立 fresh-copy 的裸验证器（VAL-P06-003）各 PASS 4252 行 0 drift 0 missing
source: /home/bas/tpg-harness/p09b5_r3_bare.log
sha256: cd3fc6efb395d939f12e26bcc2dc25a24f3c82e5c8e9adaa2f80b5ab519936ed (178 bytes)
```text
{"result": "PASS", "id": "VAL-P06-003", "root": "/home/bas/tpg-harness/p09b58-copy-4", "rows": 4252, "checked": 4252, "self_excluded": 0, "drift": 0, "missing": 0, "dup_ids": 0}
```

source: /home/bas/tpg-harness/p09b5_r4_bare.log
sha256: 00cd2c7c876b8d7eee1b8f4eadf7ed92fb10874741045fee215424e618d5fddc (178 bytes)
```text
{"result": "PASS", "id": "VAL-P06-003", "root": "/home/bas/tpg-harness/p09b58-copy-5", "rows": 4252, "checked": 4252, "self_excluded": 0, "drift": 0, "missing": 0, "dup_ids": 0}
```

### E12 | ONE-SHOT 重入拒绝（17 项枚举；r3/r4/生产字节同一）
proves: ONE-SHOT 守卫拒绝重入并枚举 17 个已执行态命中；三份字节同一
note: 字节同一组（sha 99bb2629…）三名披露
source: /home/bas/tpg-harness/p09b5_r3_oneshot.log
sha256: 99bb2629c651f668c6418196a1b7561240991433529f36e5cb14263c49045dac (951 bytes)
```text
ONE-SHOT GUARD: records already present (fully or partially executed) -> artifact_registry: ART-P09-0024 already present; artifact_registry: ART-P09-0021 already present; artifact_registry: ART-P09-0022 already present; artifact_registry: ART-P09-0023 already present; checkpoint: the P09-B58 paragraph already present; checkpoint: last_session_id already S-20261218-001; manifest: the P09-B58 paragraph already present; validation_results: VAL-P09-0023..0025 rows already present; validation_results: VAL-P06-002 v177 marker already present; session_history: S-20261218-001 row already present; batch_tasks: P09-B58 row already present; project_tasks: P09-B58 row already present; issue_tracker: ISSUE-P07-002 already closed; dependency_master: VERSION_FEATURE_CONFIRMED already present; go.mod: the aligned pins already present; p03 validator: the V6 token upgrade already present; artifact_registry: ART-P06-036 already at v177; refusing to re-run
```

source: /home/bas/tpg-harness/p09b5_r4_oneshot.log
sha256: 99bb2629c651f668c6418196a1b7561240991433529f36e5cb14263c49045dac (951 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

source: /home/bas/tpg-harness/p09b5_prod_oneshot.log
sha256: 99bb2629c651f668c6418196a1b7561240991433529f36e5cb14263c49045dac (951 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E13 | 生产裸验证器 json（真仓根 4252 行 0 drift）
proves: 生产收口裸验证器 json——root=/home/bas/Projects/tpg、4252/4252 checked、0 drift 0 missing、PASS
source: /home/bas/tpg-harness/p09b5_prod_bare.json
sha256: 672be767f3e34692f133772189db85025753978909f0ac9ed9ca801457046a29 (1467 bytes)
```text
{
 "validation_id": "VAL-P06-003",
 "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
 "root_used": "/home/bas/Projects/tpg",
 "scope": "all artifact_registry rows vs on-disk files (repo-wide, not only C7 pins) + artifact_id uniqueness; the --json-out snapshot row is self-excluded (VAL-P06-002 semantics, ISSUE-P06-014); uniqueness added in VAL-P06-003 (ISSUE-P07-008)",
 "rows_total": 4252,
 "checked_on_disk": 4252,
 "self_excluded": [],
 "drift": [],
 "missing": [],
 "duplicate_artifact_ids": [],
 "result": "PASS",
 "origin": "VAL-P06-001 created in P06-B1-R2 (S-20261126-007) after the audit round found ART-P02-002 drift and a systematic scan additionally found ART-P04-015 drift; makes this class machine-checked repo-wide. v2 (P06-B1-R3, S-20261126-008): repo root now derived from the script's own path (was hardcoded to one machine's directory); portability verified from a pristine checkout copy at a different path and via --root (ISSUE-P06-009). v3 -> VAL-P06-002 (P06-B1-R5, S-20261126-010): snapshot row self-exclusion when --json-out is used; id bumped per the R15 audit rule for check-semantics changes (ISSUE-P06-014). v4 -> VAL-P06-003 (P07-B40 W2-R5M remediation, S-20261210-002): artifact_id uniqueness check + --self-test negative scenario; ISSUE-P07-008 (W1 rows ART-P07-0104..0107 double-booked, undetected for two rounds; stub rows renumbered to 0137..0140).",
 "executed_at": "2026-12-18T14:18:28Z"
}
```

