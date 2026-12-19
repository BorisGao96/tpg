# P09-B64 十七行计数列登记更正简报（S-20261219-003，锚点 2026-12-19T08:00:00Z）

登记脚本 `automation/scripts/p09_b11_register.py`（ART-P09-0035，sha256 `f1e75463f345b49c3db519bd3ed9575afc9634c12bbd4ea7282c64c1dd24b465`）；零生产面登记更正轮。

## 1. 任务前提的盘面实查与改向

原任务（波次派发）为「13 个仓库层模块落码+测试」：以 module_tasks.csv 现行列为准，`analyzed_function_count>0 且 reconstructed_function_count=0` 的仓库层模块（MOD-016/017/018/019/020/021/023/024/025/026/027/030/031，约 49 函数）。主会话盘面实查发现前提不成立：

- 13 模块已于 **P07-B41（57f76fe，S-20261211-002）全量落码交付**：13 包 52 函数（49 业务 R06 + 3 GENERATED 照录），双代理并行交付，stub 统一时摘除 panic 体；磁盘 13 包 `repo_result.go`+测试+entity 子包全在，生产文件零 panic 零 TODO。
- 外审 **B41（3ae839d，S-20261211-003）PASS**：「zero new P1/P2, no rework, 13 modules COMPLETED maintained」。
- P09-B54（ba983db）再把其测试面统一到真实核心（interface-embedding 模式），全仓终门 35/35 包 0 FAIL。
- function_progress.csv 逐包实查：49 业务函数全部 `R06_IMPLEMENTED`。
- 本轮轮前抽样 4 包 `-race` 复跑全绿。

唯一真实缺陷：module_tasks.csv 的 `reconstructed_function_count` 列仍为 0——B41 交付轮只 bump 了状态列与注记、漏更计数列；同型漂移还见于 B42（MOD-010/013/035）与 B53（MOD-039）交付的四个非仓库层模块行。系统性登记漂移，非代码缺口。

**业主改向裁决（Orca 编排，2026-12-19）**：选 B——17 行一并更正（13 仓库层 + 4 非仓库层同型行），一轮清掉漂移；同根缺陷分两轮修只会留下第二次同类外审点名。每行目标值以 function_progress 实查与磁盘实现为准；原「W3 重建误派」作废、与 B64 无关联。

## 2. 十七行前后对照表

| 模块 | 包/层 | related/analyzed | recon 前值 | recon 本轮 | 漂移源交付轮 | 磁盘核验 |
|---|---|---|---|---|---|---|
| MOD-010 | app/internal/router（非仓库层） | 4/4 | 0 | **4** | B42 | router.go 在位 |
| MOD-013 | web/controller/chat_handler（非仓库层） | 6/6 | 0 | **6** | B42 | 包在位 |
| MOD-016 | api_repo/browser_result_repo | 6/6 | 0 | **6** | B41 | 生产 .go 零 panic |
| MOD-017 | api_repo/datasets_repo | 5/5 | 0 | **5** | B41 | 同上 |
| MOD-018 | api_repo/freq_limit_info_repo | 4/4 | 0 | **4** | B41 | 同上 |
| MOD-019 | api_repo/gpu_usage_api_repo | 6/6 | 0 | **6** | B41 | 同上 |
| MOD-020 | api_repo/llm_model_repo | 2/2 | 0 | **2** | B41 | 同上 |
| MOD-021 | api_repo/location_info_repo | 3/3 | 0 | **3** | B41 | 同上 |
| MOD-023 | api_repo/openai_tokenize_repo | 3/3 | 0 | **3** | B41 | 同上 |
| MOD-024 | api_repo/pot_api_repo | 3/3 | 0 | **3** | B41 | 同上 |
| MOD-025 | api_repo/push_to_pingce_repo | 3/3 | 0 | **3** | B41 | 同上 |
| MOD-026 | api_repo/robot_repo | 2/2 | 0 | **2** | B41 | 同上 |
| MOD-027 | api_repo/search_result_repo | 5/5 | 0 | **5** | B41 | 同上 |
| MOD-030 | api_repo/so_model_tokenize_repo | 4/4 | 0 | **4** | B41 | 同上 |
| MOD-031 | api_repo/vector_model_repo | 3/3 | 0 | **3** | B41 | 同上 |
| MOD-035 | service/crontab_service（非仓库层） | 2/2 | 0 | **2** | B42 | 包在位 |
| MOD-039 | main（非仓库层） | 6/6 | 0 | **6** | B53 | main.go 在位 |

合计：仓库层 13 行 49 函数 + 非仓库层 4 行 18 函数 = 17 行 67 函数计数更正。逐行注记披露漂移根因（「【S-20261219-003 计数列勘误】…」段），状态列与 integrated 列零触碰（integrated 列口径各模块历史不一致、多数已交付模块为 0，非本轮漂移类，随轮披露不动）。

## 3. 更正方法论（目标值权威口径）

- **FP 现算对账**：登记脚本在事务前置逐行按 function_master `PROJECT_BUSINESS` + 包匹配（MOD-010/MOD-013/MOD-035/MOD-039 用精确包路径等值，仓库层用包路径包含）现算 function_progress R06 实数，要求 `(业务总数, R06 数) == 目标值`，任何一行不齐即前置拒绝——目标值不来自任何人工估计。
- **磁盘实现面核验**：13 仓库层包逐包断言存在生产 `.go` 文件且 `panic(` 计数为 0；4 个非仓库层面（router/chat_handler/crontab_service/main.go）在位断言。
- **耦合变更面**：行级断言只允许 col6（reconstructed_function_count）与 col13（注记）两处变更；其余 23 行字节零触碰；逐行 related/analyzed==目标值、recon/integrated 前置=0、status=COMPLETED 前置钉扎，任何漂移前置拒绝。

## 4. 复演史与生产

**轮前独立复跑批（p09b12_cargo_*，2026-12-19T01:35–01:38Z，全部落盘）**：13 仓库层包 `-race -count=1` 全覆盖（13/13 rc=0，0 FAIL 0 DATA RACE）+ middleware 整包 `-race -count=1` 十轮（10 ok 0 race）+ middleware 裸跑 1 ok + app 全模块 sweep 无 skip 恰 35 ok 0 FAIL + 双树 gofmt 0 行。该批于本轮预字节面独立重证终门全部声称（信封内终门为 capture_output rc 断言、成功即丢弃——b62/b63 同口径；在盘决定性证据=本复跑批逐轮原始输出）。p09b12_presnap（60 文件 sha256 清单）前置对账零生产漂移。

**复演史（如实披露）**：

- **r1（copy-1）中止**：登记脚本预置的 presnap 把 `evidence_registry.csv` 误列入零触碰面，而本轮 EVREG 是变更面（+EV-P09-006 单行追加）；事务 post-write 逐文件对账 FATAL（`zero-touch target drifted: tracking/csv/evidence_registry.csv`）→ BaseException 全量字节回滚 → rc=1，副本未出信封即中止，零残留。修正=presnap 重生成（剔除 EVREG，60 文件 6650 字节，sha `ddcd66179b6d34f6…` 前缀）+脚本 SRC 钉扎随动（r1 脚本身份 `cea5c7486c6318d2…` ≠ r2 `f1e75463f345b49c…`，双名可查，p09b12_r1_sha.log 在案）。
- **r2（copy-2）fresh-copy 一次通过**：全链 rc=0，242s——copy/sha 六点对账（registry main==copy `b9223d5dc189be29…`、MT main==copy `3c0622bc73004ec8…`、b11/b10/b9 脚本三 sha+presnap sha 全同）→ presnap（9 表行数基线）→ self-test → run（信封内终门顺序跑：common/本脚本 self-test→--verify→裸验证器→双树 gofmt→13 仓库层包 -race 全覆盖→middleware 整包 -race 十轮 0 race 0 FAIL→裸跑→app 全模块 sweep 无 skip 恰 35 ok 0 FAIL）→ --verify PASS → 裸验证器 PASS（root=copy-2，4264 行 0 drift 0 missing 0 dup）→ ONE-SHOT 拒绝（rc=1）。r2 校验的脚本身份与生产字节同一（`f1e75463…`）。

**生产（真仓 rc=0，约 4 分钟）** + 收口后顺序复跑：`--verify` PASS（P09B11 VERIFY PASS：4264 行终态+摘录件确定性渲染逐字节同一+17 行更正态对 FP 现算复核）+ 裸验证器 PASS（`{"result":"PASS","rows":4264,"checked":4264,"drift":0,"missing":0,"dup_ids":0}`）+ ONE-SHOT 双形态拒绝（usage 面 rc=1；带锚复跑 30 项执行态命中逐项枚举拒绝）。

## 5. 登记面变化（同事务，bump-before-snapshot）

- **REG** 4262→4264：+ART-P09-0036（摘录件 `validation/run_logs/p09_b64_excerpts.md` EVIDENCE，17093 字节 257 行，sha `5ca9b4958137809b…`，6 段 E1..E6 由 6 个 sha256+字节长前置钉扎的源文件确定性渲染，fence 守卫；事务外源=上述复跑批）+ART-P09-0035（本脚本 REGISTRATION_SCRIPT）。
- **EVREG** 793→794：+EV-P09-006（RUN_LOG_EXCERPT/E3/A；前 793 行零触碰）。
- **MT** 17 行 reconstructed_function_count 勘误（§2 表）。
- **VR** 289→291：+VAL-P09-0033（本轮信封内终门）+VAL-P09-0034（17 行更正覆盖面）+VAL-P06-002 executed_at 跟随 v183（follow 链 v172..v183 完整）。
- **快照 ART-P06-036** v182→v183（4264 行 PASS 0 drift 0 missing 0 dup，executed_at=锚点；snapshot sha `b2e5e010f215f49c…` 前缀）。
- **BT/PT** +P09-B64（开批收口同轮，BT 64 行/PT 137 行）；**SH** +S-20261219-003（225 行，functions_completed=0）；**CK/MF** 指针 P09-B63→P09-B64（2 跳历史段落完好；CK open_issue_ids 13 不变）。

## 6. 零触碰面

reconstruction/ 全部生产代码与测试、go.mod/go.sum、issue_tracker 全表（13 个 OPEN issue 状态一律不动；ISSUE-P07-010 结案态不动）、FP/MM/FM、dep 平面（dep csv v4/矩阵 json+md/p03 验证器与报告——零改动故无 p03 实跑，B57/B60/B61/B62/B63 零 bump 轮同口径）、original/ 只读、历史登记脚本。git 变更面恰为：9 个登记/状态文件修改 + 新增登记脚本与摘录件。§12 白名单 81 项沿用零新增，全部新文本+摘录件零命中（主会话预扫独立复核）。

## 7. 遗留与下一步

- P09-B64 外审复审回传（复审范围=17 行计数列更正+ART-P09-0036/EV-P09-006+覆盖面 VAL-P09-0034）；P09-B63/B62/B61 外审复审回传仍待。
- 其余五竞争族 issue（ISSUE-P06-050/052/059、ISSUE-P07-006/009）OPEN 维持，处置留业主。
- 原波次任务的「W3」编号作废：本批即 P09-B64，与误派无关联（BT 注记在案）。

## 8. 复演与运行日志索引（仓库外 /home/bas/tpg-harness）

`p09b12_cargo_{chain,gofmt,repo13,race,bare,sweep}.log`（轮前复跑批）；`p09b12_presnap/target_files.sha`；`p09b12_r1_{chain,sha,run}.log`+rc（r1 中止史）；`p09b12_r2_{chain,sha,selftest,run,verify,bare,oneshot}.log`+rc+pre/post（r2 一次通过全史）；`p09b12_prod_{run,verify,bare,oneshot_usage,oneshot}.log`（生产+收口复跑）。
