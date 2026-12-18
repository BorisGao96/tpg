# P09-B59 登记轮运行日志决定性摘录（EV-P09-003；ART-P09-0028）

- 背景：B57/B58 两轮外审共同点名的证据边界缺口——race 门禁与验证链日志在仓库外（/home/bas/tpg-harness）、外审不可独立复核；本件把 P09-B59 轮关键运行断言的决定性摘录入仓，使外审可在仓内独立复核（staged fresh-copy 链+depdiff 单行机证）。
- 摘录规则：每类只取能独立证明关键断言的运行记录；各源文件均为单记录短日志，整文件即决定性段，逐字节原文引用、无增删改写；每段给出源路径+sha256+字节数对账锚。
- 轮次：P09-B59（S-20261218-002，DEP-047 勘误回撤轮；登记脚本 p09_b6_register.py ART-P09-0025）。
- 由 P09-B60 登记轮 p09_b7_register.py（S-20261218-003）在登记事务内确定性生成；源日志仍在仓库外，sha256 为其身份锚；预演副本与真仓生产对本件的渲染字节一致

### E1 | staged fresh-copy 链全绿 215s
proves: 一条式复演链 8 阶段全绿——copy/sha 4 点对账/presnap/selftest/run/verify/bare rc=0 + oneshot rc=1（预期拒绝）+ depdiff rc=1（预期变更）；ALL GREEN 215s
source: /home/bas/tpg-harness/p09b6_r1_chain.log
sha256: 9b34ea3253de612e3f47371bb06c2383dc87a757f13fde10159eee6ceea9193d (1015 bytes)
```text
[2026-12-18T14:40:51Z] === P09-B59 r1 chain start on ubuntu, disk: 20G free
[2026-12-18T14:40:51Z] stage copy begin
[2026-12-18T14:41:05Z] stage copy rc=0
[2026-12-18T14:41:06Z] stage sha rc=0 (4-point reconciliation passed, registry main==copy b7be6bb29dabd3e2cf2b8abee871a04b609b4488a94ff5066c5dfedda8d311ea)
[2026-12-18T14:41:06Z] stage presnap rc=0 (8 row counts captured)
[2026-12-18T14:41:06Z] stage selftest begin
[2026-12-18T14:41:08Z] stage selftest rc=0
[2026-12-18T14:41:08Z] stage run begin (anchor 2026-12-18T04:00:00Z)
[2026-12-18T14:44:24Z] stage run rc=0
[2026-12-18T14:44:24Z] stage verify begin
[2026-12-18T14:44:25Z] stage verify rc=0
[2026-12-18T14:44:25Z] stage bare begin
[2026-12-18T14:44:26Z] stage bare rc=0
[2026-12-18T14:44:26Z] stage oneshot begin (bare re-entry, refusal expected)
[2026-12-18T14:44:26Z] stage oneshot rc=1 (nonzero refusal)
[2026-12-18T14:44:26Z] recon depdiff rc=1 (changed; content in p09b6_r1_depdiff.log)
[2026-12-18T14:44:26Z] === chain complete ALL GREEN in 215s
```

### E2 | sha 4 点对账（副本面=主仓面）
proves: 副本轮前对账——b6 脚本 sha+行数、b5 脚本 sha、w46 测试 sha、registry csv 主仓==副本同 sha、双方 git status 仅登记脚本未跟踪
source: /home/bas/tpg-harness/p09b6_r1_sha.log
sha256: 356b1813e48d4571eb4a4d3255aaf1b61e2c6ce0d3c144b58bdcd108c11fbed7 (1220 bytes)
```text
== b6 script (expect 2afb49a7a8d90552ff15ba303998a62b8da4c5948612e27aee60f6a3621f68a0 / 2042 lines)
2afb49a7a8d90552ff15ba303998a62b8da4c5948612e27aee60f6a3621f68a0  /home/bas/tpg-harness/p09b58-copy-6/automation/scripts/p09_b6_register.py
2042 /home/bas/tpg-harness/p09b58-copy-6/automation/scripts/p09_b6_register.py
== b5 script (expect 06ed0d373a7d16fea6d5699554607fe93ccc22c72cfde38cddd622f73b0ff745)
06ed0d373a7d16fea6d5699554607fe93ccc22c72cfde38cddd622f73b0ff745  /home/bas/tpg-harness/p09b58-copy-6/automation/scripts/p09_b5_register.py
== w46 test (expect b217b87d854bc055f9c3e5977a67b3386e018acb60a0c699508c23cd24567b65)
b217b87d854bc055f9c3e5977a67b3386e018acb60a0c699508c23cd24567b65  /home/bas/tpg-harness/p09b58-copy-6/reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go
== registry csv main vs copy
b7be6bb29dabd3e2cf2b8abee871a04b609b4488a94ff5066c5dfedda8d311ea  /home/bas/Projects/tpg/tracking/csv/artifact_registry.csv
b7be6bb29dabd3e2cf2b8abee871a04b609b4488a94ff5066c5dfedda8d311ea  /home/bas/tpg-harness/p09b58-copy-6/tracking/csv/artifact_registry.csv
== git status main
?? automation/scripts/p09_b6_register.py
== git status copy
?? automation/scripts/p09_b6_register.py
```

### E3 | r1 self-test PASS
proves: 自测全绿（2 bump 面/dep-047 回撤 builder/IT 勘误 builder/036 bump builder/78 项白名单负向）
source: /home/bas/tpg-harness/p09b6_r1_selftest.log
sha256: 7f6645ff225a220f2dfaed1b2580b847cd1fa59b6665d3e57e688e1890e1d1ab (1035 bytes)
```text
SELF-TEST PASS: the P09-B59 face — the registry builder bumps the 2 pinned files (dep csv/report) recomputing size/sha and appends the self row, refusing the spent state; the dep-047 revert builder flips only cols 5/6/14 on the B58-upgraded row and refuses spent/wrong-status/drifted-identity/drifted-note input; the IT erratum builder appends to the B58 resolution keeping CLOSED and refuses spent/drifted input; the PT/BT/ck/mf/sh/vr builders pass synthetic positives and refuse spent/drifted/missing-predecessor/duplicate states (open_issue_ids held constant at the 14-id face); the 036 bump builder re-pins v177->v178 recomputing size/sha and refuses the spent state; the dep status counter reads the distribution; the deliverable sweep passes on the live bytes at either plane state; CK/MF/BT/PT/VR/IT/SH/FP/MT/MM/REG/DEPCSV live byte round-trips; the MOD-040.json serialization caliber pinned; sec.12 boundary positives/negatives with all 78 allowlist entries verified to trip the shape scan and the new record texts run clean
```

### E4 | run OK（复演与生产字节同一）
proves: OK P09-B59 面；副本复演与真仓生产两份日志字节同一
note: 字节同一对（sha ad6c4db0…）双名披露
source: /home/bas/tpg-harness/p09b6_r1_run.log
sha256: ad6c4db078af445f4660706f91e87f5bbe3178882132cfcf2147ffed8e14d508 (1081 bytes)
```text
OK P09-B59 written with anchor 2026-12-18T04:00:00Z
  the P09 sixth round (erratum): DEP-047 reverted to PACKAGE_PREFIX_PRESENT/B per the B58 external-review P1 (link-feature evidence only goresym 1/pclntab 1: G2 exported overlap 1, G3 string fingerprint 1, both below the >=3 threshold; the matrix KEEP recommendation was right), the other 81 rows byte-untouched (042/067/075 stay upgraded on owned-symbol evidence 42/10/2002, 065 stays ABSENT), distribution 61/11/10 -> 60/12/10; zero production changes (reconstruction/, go.mod/go.sum, the matrix json/md all zero-touch); ISSUE-P07-002 resolution gained the erratum paragraph staying CLOSED (open_issue_ids 14 constant); the p03 validator (v4 zero-touch) re-ran 11/11 PASS (report v5, the VAL-P03-002 rerun row); VR +VAL-P09-0026; the B58 review-rejection verdict folded; REG 4252->4253 (2 bumps + ART-P09-0025); BT/PT +P09-B59, SH S-20261218-002, snapshot 036 v178 (4253 rows PASS 0 drift); FP/EVREG/MT/MM/FM zero-touch; the terminal gate ran -race x10 + bare + full-module sweep with NO skip, sequentially INSIDE the envelope
```

source: /home/bas/tpg-harness/p09b6_production.log
sha256: ad6c4db078af445f4660706f91e87f5bbe3178882132cfcf2147ffed8e14d508 (1081 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E5 | --verify PASS（2 bumped pins；复演与生产字节同一）
proves: P09B6 VERIFY PASS——2 bumped pins（dep csv v4/报告 v5）+ART-P09-0025 reg==disk+分布 60/12/10+其余 81 行零触碰+快照 v178 在册+CK/MF 指针与 2 跳历史完好；两份字节同一
note: 字节同一对（sha 51881ffa…）双名披露
source: /home/bas/tpg-harness/p09b6_r1_verify.log
sha256: 51881ffafad7cf2f692e9f3ca93489618c45cae77862aec116f9e28ce6f94e5e (708 bytes)
```text
P09B6 VERIFY PASS: registry 4253 rows at the P09-B59 terminal state; 2 bumped pins (dep csv v4/report v5) + ART-P09-0025 reg==disk; DEP-047 reverted to PACKAGE_PREFIX_PRESENT/B with the erratum note (distribution 60/12/10, the other 81 rows byte-untouched); ISSUE-P07-002 CLOSED with the erratum paragraph appended (open_issue_ids 14 constant) and ISSUE-P07-010 kept OPEN; CK/MF pointers at P09-B59 with 2-hop history intact; BT/PT +P09-B59, SH S-20261218-002, VR VAL-P09-0026 + the VAL-P03-002 rerun row; snapshot 036 v178 pins the on-disk PASS record (4253 rows 0 drift); FP/EVREG/MT/MM/FM/go.mod/go.sum/matrix json+md/p03 validator zero-touch; matrix discovery face and the p03 v5 report invariants clean
```

source: /home/bas/tpg-harness/p09b6_prod_verify.log
sha256: 51881ffafad7cf2f692e9f3ca93489618c45cae77862aec116f9e28ce6f94e5e (708 bytes)
（字节同一：sha256 与本段上文相同，内容不重复引）

### E6 | 裸验证器双面 PASS（副本 copy-6/真仓各 4253 行 0 drift）
proves: 副本与真仓裸验证器（VAL-P06-003）各 PASS 4253 行 0 drift 0 missing
source: /home/bas/tpg-harness/p09b6_r1_bare.log
sha256: 36f0df5acc4931ebaa07091cadf7d759040a053b5434ff6da4d5a7062e3c9e6b (178 bytes)
```text
{"result": "PASS", "id": "VAL-P06-003", "root": "/home/bas/tpg-harness/p09b58-copy-6", "rows": 4253, "checked": 4253, "self_excluded": 0, "drift": 0, "missing": 0, "dup_ids": 0}
```

source: /home/bas/tpg-harness/p09b6_prod_bare.json
sha256: 78fdc22cb56dfc02eecd571811415a3cd8701f98d0cfb829e12f9ac38c6bbdd4 (1467 bytes)
```text
{
 "validation_id": "VAL-P06-003",
 "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
 "root_used": "/home/bas/Projects/tpg",
 "scope": "all artifact_registry rows vs on-disk files (repo-wide, not only C7 pins) + artifact_id uniqueness; the --json-out snapshot row is self-excluded (VAL-P06-002 semantics, ISSUE-P06-014); uniqueness added in VAL-P06-003 (ISSUE-P07-008)",
 "rows_total": 4253,
 "checked_on_disk": 4253,
 "self_excluded": [],
 "drift": [],
 "missing": [],
 "duplicate_artifact_ids": [],
 "result": "PASS",
 "origin": "VAL-P06-001 created in P06-B1-R2 (S-20261126-007) after the audit round found ART-P02-002 drift and a systematic scan additionally found ART-P04-015 drift; makes this class machine-checked repo-wide. v2 (P06-B1-R3, S-20261126-008): repo root now derived from the script's own path (was hardcoded to one machine's directory); portability verified from a pristine checkout copy at a different path and via --root (ISSUE-P06-009). v3 -> VAL-P06-002 (P06-B1-R5, S-20261126-010): snapshot row self-exclusion when --json-out is used; id bumped per the R15 audit rule for check-semantics changes (ISSUE-P06-014). v4 -> VAL-P06-003 (P07-B40 W2-R5M remediation, S-20261210-002): artifact_id uniqueness check + --self-test negative scenario; ISSUE-P07-008 (W1 rows ART-P07-0104..0107 double-booked, undetected for two rounds; stub rows renumbered to 0137..0140).",
 "executed_at": "2026-12-18T14:48:23Z"
}
```

### E7 | ONE-SHOT 拒绝双形态
proves: 复演链 oneshot 阶段裸重入（无锚实参）→ usage 拒绝 rc=1；生产收口真重入 → ONE-SHOT GUARD 枚举 16 个已执行态命中拒绝重入
source: /home/bas/tpg-harness/p09b6_r1_oneshot.log
sha256: 8555313ed2b5d9b2501b406fd5ac30e1e3e7c989bf6c30a3cd14d1928ff375dc (63 bytes)
```text
usage: automation/scripts/p09_b6_register.py <ANCHOR_ISO8601Z>
```

source: /home/bas/tpg-harness/p09b6_prod_oneshot.log
sha256: c7bdbd67e979977240e40c9ef5abf51a9b3d16c94de92f18e5edd7987b95416e (937 bytes)
```text
ONE-SHOT GUARD: records already present (fully or partially executed) -> artifact_registry: ART-P09-0025 already present; artifact_registry: ART-P03-002 already at v4; artifact_registry: ART-P03-008 already at v5; artifact_registry: ART-P06-036 already at v178; checkpoint: the P09-B59 paragraph already present; checkpoint: last_session_id already S-20261218-002; manifest: the P09-B59 paragraph already present; validation_results: VAL-P09-0026 row already present; validation_results: VAL-P06-002 v178 marker already present; validation_results: the VAL-P03-002 rerun row at the round anchor already present; session_history: S-20261218-002 row already present; batch_tasks: P09-B59 row already present; project_tasks: P09-B59 row already present; issue_tracker: ISSUE-P07-002 already carries the erratum; dependency_master: the DEP-047 erratum note already present; artifact_registry: ART-P06-036 already at v178; refusing to re-run
```

### E8 | depdiff=恰 DEP-047 单行（含上下文行）
proves: 副本轮 dependency_master.csv 全量 diff 恰一个 hunk（DEP-047 行 status/confidence/notes 三列改写）+DEP-044..050 邻行字节不动——「其余 81 行逐字节不动」的独立机证
source: /home/bas/tpg-harness/p09b6_r1_depdiff.log
sha256: f3933b78e946581ff6e55e2a07a513d5de8da58fbee6af702009ca7de291428c (6804 bytes)
```text
--- /home/bas/tpg-harness/p09b6_r1_pre/dependency_master.csv	2026-12-18 22:41:06.074390075 +0800
+++ /home/bas/tpg-harness/p09b58-copy-6/tracking/csv/dependency_master.csv	2026-12-18 22:41:10.830404630 +0800
@@ -45,7 +45,7 @@
 DEP-044,github.com/rs/cors,v1.8.0,go1.21.5,go_buildinfo,A,VERSION_FEATURE_CONFIRMED,UNKNOWN,UNKNOWN,10,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 版本特征确认（S-20261218-001）：binary_match_status 升 VERSION_FEATURE_CONFIRMED、version_confidence=A（B28 口径：buildinfo 声明+链接代码特征级确认）；G1 三方一致（buildinfo==登记==重建图 pin v1.8.0；go.sum MATCH）；G3 字符串指纹 23 命中（strings_census 子串 ≥3 阈值）；邻版判别 ONE_SIDED（邻版独有符号单向实证）；零硬反例（二进制零上游外函数名）。
 DEP-045,github.com/sagikazarmark/slog-shim,v0.1.0,go1.21.5,go_buildinfo,B,PACKAGE_ABSENT_IN_BINARY,UNKNOWN,UNKNOWN,0,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 归因保留（S-20261218-001）：声明于 buildinfo 但链接面零包前缀符号（pclntab+goresym）=链接期死代码消除/纯间接依赖未入链；G1 三方一致（go.sum MATCH）；特征确认不适用（ABSENT 行不参与版本特征比对）；维持 PACKAGE_ABSENT_IN_BINARY/B。
 DEP-046,github.com/segmentio/kafka-go,v0.4.47,go1.21.5,go_buildinfo,A,VERSION_FEATURE_CONFIRMED,UNKNOWN,UNKNOWN,704,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 版本特征确认（S-20261218-001）：binary_match_status 升 VERSION_FEATURE_CONFIRMED、version_confidence=A（B28 口径：buildinfo 声明+链接代码特征级确认）；G1 三方一致（buildinfo==登记==重建图 pin v0.4.47；go.sum MATCH）；深查已验：v0.4.47 特有 protocol/rawproduce 包完整链接（8 函数+goresym 14 处引用；v0.4.45/v0.4.46 无该包）→ 链接版=v0.4.47 双向证实；G2 符号集 containment 1.0000（链接名全命中上游顶层 func/方法声明，导出交集 82、未解析 0）；邻版判别 ONE_SIDED（邻版独有符号单向实证）；零硬反例（二进制零上游外函数名）。另披露：矩阵实测链接符号数 710（goresym/pclntab 一致）vs CSV function_count 704（差 +6；function_count 列本轮不动）。
-DEP-047,github.com/shiena/ansicolor,v0.0.0-20230509054315-a9deabde6e02,go1.21.5,go_buildinfo,A,VERSION_FEATURE_CONFIRMED,UNKNOWN,UNKNOWN,1,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 图钉对齐+版本特征确认（S-20261218-001）：G1 漂移消解——reconstruction/app/go.mod require 钉版 v0.0.0-20200904210342-c7312218db18→v0.0.0-20230509054315-a9deabde6e02 上调至 buildinfo/CSV 声明值（成因=B54 go.sum 全量生成时 MVS 只见重建图边，原图抬高版本的外来间接边缺位；5 行同因）；对齐后 G1 三方一致（buildinfo==登记==重建图 pin v0.0.0-20230509054315-a9deabde6e02；go.sum MATCH）；特征面不足（G2 导出交集 1、G3 字符串命中 1，未达 ≥3 阈值）；邻版对审双向零反例（声明版独有∩二进制=0、邻版独有∩二进制缺席=0）；NONE_POSSIBLE（邻版函数名级不可分辨：补丁级/形貌无差如实披露，依赖 buildinfo 逐次构建记录+零反例闭环）——beego 同款口径（buildinfo 逐次构建记录+零反例闭环+补丁级不可分辨如实披露）；binary_match_status 升 VERSION_FEATURE_CONFIRMED、version_confidence=A；零硬反例。
+DEP-047,github.com/shiena/ansicolor,v0.0.0-20230509054315-a9deabde6e02,go1.21.5,go_buildinfo,B,PACKAGE_PREFIX_PRESENT,UNKNOWN,UNKNOWN,1,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B59 勘误回撤（S-20261218-002）：B58 外审 P1 指认本行升级依据不足——链接特征证据仅 goresym 1/pclntab 1（G2 导出交集 1、G3 字符串指纹 1，均未达 ≥3 阈值），矩阵 recommendation 本为 KEEP PACKAGE_PREFIX_PRESENT/B（发现时点字节如实），事后看矩阵保守建议是对的；B58 升级套用的 beego 同款口径超出本行证据（该口径前提=特征面充分，本行不成立）→ 回撤维持态：binary_match_status=PACKAGE_PREFIX_PRESENT、version_confidence=B。G1 图钉对齐维持不动（外审认可对齐方向，本轮零触碰 go.mod/go.sum）：buildinfo==登记==重建图 pin v0.0.0-20230509054315-a9deabde6e02；邻版对审双向零反例维持（声明版独有∩二进制=0、邻版独有∩二进制缺席=0，补丁级不可分辨）；NONE_POSSIBLE。其余三漂移行 042/067/075 链接符号 42/10/2002 证据充分维持升级不变；DEP-065 维持 ABSENT；ISSUE-P07-002 收口结论不受影响（原面锚=DEP-046 kafka-go 导出交集 82 命中实锚）。零硬反例。
 DEP-048,github.com/shopspring/decimal,v1.2.0,go1.21.5,go_buildinfo,B,PACKAGE_PREFIX_PRESENT,UNKNOWN,UNKNOWN,10,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 图缺口披露（S-20261218-001）：G1 缺口——重建图尚无该依赖边（go.mod 无 require、go.sum 无 pin）；原图依赖经未重建内部包进入，待重建图补齐该依赖边后消解；G2 符号面 containment 1.0000（链接名全命中上游，导出交集 5）；维持 PACKAGE_PREFIX_PRESENT/B（宁缺勿滥）；零硬反例。
 DEP-049,github.com/sirupsen/logrus,v1.9.3,go1.21.5,go_buildinfo,A,VERSION_FEATURE_CONFIRMED,UNKNOWN,UNKNOWN,159,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 版本特征确认（S-20261218-001）：binary_match_status 升 VERSION_FEATURE_CONFIRMED、version_confidence=A（B28 口径：buildinfo 声明+链接代码特征级确认）；G1 三方一致（buildinfo==登记==重建图 pin v1.9.3；go.sum MATCH）；G2 符号集 containment 1.0000（链接名全命中上游顶层 func/方法声明，导出交集 73、未解析 0）；邻版判别 ONE_SIDED（邻版独有符号单向实证）；零硬反例（二进制零上游外函数名）。另披露：矩阵实测链接符号数 167（goresym/pclntab 一致）vs CSV function_count 159（差 +8；function_count 列本轮不动）。
 DEP-050,github.com/spf13/afero,v1.11.0,go1.21.5,go_buildinfo,A,VERSION_FEATURE_CONFIRMED,UNKNOWN,UNKNOWN,38,0,0,PATH_PREFIX_MATCH_ONLY,EV-P03-001;EV-P03-004,P09-B58 版本特征确认（S-20261218-001）：binary_match_status 升 VERSION_FEATURE_CONFIRMED、version_confidence=A（B28 口径：buildinfo 声明+链接代码特征级确认）；G1 三方一致（buildinfo==登记==重建图 pin v1.11.0；go.sum MATCH）；G2 符号集 containment 1.0000（链接名全命中上游顶层 func/方法声明，导出交集 17、未解析 0）；邻版判别 NONE_POSSIBLE（邻版函数名级不可分辨：补丁级/形貌无差如实披露，依赖 buildinfo 逐次构建记录+零反例闭环）；零硬反例（二进制零上游外函数名）。
```

