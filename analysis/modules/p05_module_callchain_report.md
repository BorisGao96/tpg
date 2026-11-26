# P05 模块/调用链恢复报告

- 会话：主体交付 S-20261125-008；其后外部复审整改系列（多轮）的逐轮明细以 issue_tracker / session_history / 提交历史为准，本头部不罗列轮次与范围（结构约定：任何轮次枚举都会再次过期）。
- 输入基线：统一反汇编 DB v1.2（用户冻结 @ 提交 fd10521，`analysis/disassembly/db/`，身份保证见 `db/db_metadata.json`；R3 起 DB 文件级哈希钉扎至 artifact_registry 登记值）
- 函数主表：function_master.csv（ART-P02-001，SHA256 与 DB v1.2 input_pins 一致，本阶段所有脚本均已钉扎校验）
- 任务：P05 主体任务与历次整改任务，明细以 project_tasks.csv 为准（本头部不罗列具体任务号范围）。

## 1. 三类口径调用图（P05-001）

按 checkpoint 既定三类口径，从 DB v1.2 `call_edges.jsonl.gz`（v3 调用点模型）构建，计数经与 db_metadata 精确核对一致（`p05_call_graph_stats.json` 的 `consistency.matches_db_metadata=true`，脚本在计数不一致时中止）：

| 类别 | 口径 | 数量 | 产物 |
|---|---|---|---|
| 确定边 DETERMINED | `kind=CALL_DIRECT`（target_resolution=DIRECT 且 to_fn 非空） | 162,743 | `call_graph_determined.jsonl.gz` |
| 候选边 CANDIDATE | `kind=CALL_COMPUTED`（Ghidra 已解析出候选目标，但为 COMPUTED_CALL 引用） | 2,674 | `call_graph_candidate.jsonl.gz` |
| 未解析 UNRESOLVED | `kind=CALL_INDIRECT`（to=null） | 10,435 | 同上 |
| 跳转表清单 | `JUMP_INDIRECT`（COMPUTED_JUMP，不构成调用边） | 2,226 | `indirect_call_inventory.json` |

- PLT thunk 链解析：对 87 个 is_thunk 函数，确定边目标若为 thunk 则沿其 jump_edges 续解（深度上限 6）。结果：58 条经 GOT 间接跳转定性为外部（GOT_INDIRECT）、38 条解析到内部目标（INTERNAL）、1 条无跳转边（NONE）。解析链逐边记录于 `thunk_chain`/`thunk_status` 字段，thunk 跳数不产生额外边。
- 函数级出入度：`function_degree_stats.jsonl.gz`（28,214 个主表函数的确定边 caller/callee 去重计数）。**未改动 function_master.csv 本身**——其 SHA256 是 DB v1.2 的登记输入钉扎（ART-P02-001），本阶段不破坏冻结基线的引用完整性；如后续阶段需要回填 master 列，应升版登记。
- 业务包内确定边：704 个业务函数 / 2,082 条业务↔业务确定边 / 110 个包对（`business_call_graph.json`、`package_call_matrix.json`）。
- 中间产物 `entry_trace.json`：main.main 确定性可达树（932 节点 / 7,195 边，深度上限 7）与路由器函数体引用清单。

## 2. 主要入口可解释（P05-003，P05 退出条件之一）

### 2.1 启动链（全部有确定边证据）

```
main.main (FUNC-0xea9700, /go/src/app/main.go)
├── app/configs.Init (FUNC-0x8c0640)                    配置装载（mapstructure 结构见 configs.go 类型等价函数）
├── go-lego logger.NewJSONLogger（main.main.func5..func8 为 WithField/WithInfoLevel/WithTimeLayout/WithSentry 选项闭包）
├── app/internal/router.NewHTTPServer (FUNC-0xea4e00)   HTTP 服务构建（router.go）
│   ├── app/internal/pkg/cache.New                      Redis 客户端（失败 → zap Logger.Fatal, router.go:55）
│   ├── app/internal/router/middleware.New              业务中间件管理器（router.go:86，存入 resource+0x38 接口）
│   ├── go-lego gin-core.New（router.go:60，返回存入 resource+0x00 接口；WithPrometheusOptions.func3 等选项闭包）
│   ├── runtime.newproc(NewHTTPServer.func1)            服务运行 goroutine（router.go:88）
│   └── setWebRouter(resource)                          路由注册（router.go:99）
└── go-lego shutdown.NewHook                            退出钩子
```

main.main 确定性可达树共 932 节点/7,195 边（`entry_trace.json`）。其中业务函数仅 10 个（深度≤3）——**请求期业务链路不在确定边上**，全部经接口/函数值分发到达（见 §2.2），这正是 Go+gin 架构下确定边口径的预期形态，不构成分析缺口。

### 2.2 路由注册与中间件链（接口分发，证据链完整）

`setWebRouter`（FUNC-0xea55c0，router_web.go）中的注册调用在本 DB 中全部为 CALL_INDIRECT（接口分发，无确定边）。本阶段经 itab fun[] 表直读（从钉扎 ELF 按固定地址读取，不依赖槽位顺序假设）+ objdump 指令流参数对照，完整复原（`route_registration_evidence.json`，机制可复算）：

1. `gin-core.New(...)` 返回 go-lego `Mux` 接口（itab `0x1afb838`：slot0=`(*mux).Group`）；
2. `middleware.New(...)` 返回业务 `Middleware` 接口（itab `0x1b13de8`，78 个方法槽）；
3. 五次中间件 getter 接口调用（偏移 0xf0/0x270/0x20/0x108/0x118）产生链 **InitParam → Whitelist → FreqLimit → ModelRedirect → ParamValidate**；
4. `mux.Group("v1", <5 中间件>)`（Mux slot0，路径字面量 "v1"，ptr 0x10e8dff/len $0x2）；返回 go-lego `RouterGroup` 接口（itab `0x1b05ff8`）；
5. `.POST("/chat/completions", <闭包>)`（RouterGroup slot7，路径字面量 ptr 0x10ff27a/len $0x11=17 字节实测 `/chat/completions`）；
6. handler 构造：`chat_handler.(*handler).Completions` 在注册期调用一次（0xea5806），返回闭包作为实际 per-request HandlerFunc（runtime.newobject 0xf4c8a0 包装）。go-lego 每个handler 另经 `wrapHandlers.func1 → newContext` 框架包装。

**有效路由：`POST /v1/chat/completions`，中间件链 [InitParam, Whitelist, FreqLimit, ModelRedirect, ParamValidate]，控制器 `chat_handler.(*handler).Completions` 闭包。**

- 方法名结论依据：两个 itab 的 fun[] 表逐槽直读（`*gin.Engine→IRoutes` 0x1b09090、`*gin.RouterGroup→IRoutes` 0x1b09120 为 gin 原生表，用于排除；`*gin-core.router→RouterGroup` 0x1b05ff8 slot7=`(*router).POST` 为结论依据）；`(*mux).Group` 反汇编证实返回 `go:itab.*router,RouterGroup`（core.go:258 LEAQ），证据链闭合。
- 局限声明：本服务在静态视图下仅此一条显式注册路由；`tpg_common_service.json` 中出现的模型路由/分流配置表明更多行为路由可能经配置+动态分发实现（如 ModelRedirect/ModelDispatch 中间件），其解释属 P06 语义分析与 P08 配置映射范围。
- routes.csv 正式登记（method/path/schema/auth/config 关联）按阶段划分属 P08；本报告与 `route_registration_evidence.json` 为其输入证据。

### 2.3 中间件包结构

`app/internal/router/middleware`（269 函数，最大业务包）的 `Middleware` 接口按方法名前缀分组：FreqLimit 系列（限流，~26 个场景变体）、ParamValidate 系列（参数校验，~35 个）、Process* 系列（browser/prompt/retrieval/websearch 内容处理）、ModelDispatch/ModelRedirect（模型调度/重定向）、Whitelist、InitParam、UpdateLog、DisableLog 等——与 tpg_common_service.json 的模型路由/限流/安全策略配置形态吻合（配置字段级映射留待 P08）。

## 3. 模块边界与分层（P05-002/003，P05 退出条件之一）

`tracking/csv/module_master.csv`（新表，40 行）+ `module_tasks.csv`（40 个模块工作项，NOT_STARTED）：39 个业务包（master package_path 口径，704 函数全覆盖）+ vendor go-lego（MOD-040，DEP-082 v1.12.38，261 函数，仅版本/匹配级识别）。

分层（依据 `package_call_matrix.json` 的确定边耦合，映射规则见 `p05_build_module_master.py`）：

| 层 | 模块 | 说明 |
|---|---|---|
| L0_BOOTSTRAP | main, app/configs, app/docs | 入口与配置 |
| L1_ROUTER | app/internal/router, router/middleware, pkg/httplib_filter | 路由/中间件链 |
| L2_CONTROLLER | web/controller/chat_handler | HTTP 控制器 |
| L3_SERVICE | web/service/*（chat_service 94 函数为业务核心） | 业务服务层 |
| L4_REPOSITORY | web/repository/api_repo/*（18 包） | 上游模型/业务 API 调用 |
| L5_INFRA_PKG | pkg/cache, log, config, intid, util, kafka_reporter；app/pkg/r3labs/sse | 基础设施 |

关键耦合事实（确定边口径）：

- `chat_service → intid`（328 调用点，最强包间耦合；intid 88 函数为 ID 生成核心）；
- `middleware → log`（277）、`middleware → intid`（153）：中间件链重度依赖日志与 ID；
- `intid → util`（88）：intid 单向依赖 util；
- 各 api_repo → log/intid/config：仓库层统一走基础包；
- `middleware → adm_manage_api_repo`（19）：中间件直接调用管理 API 仓库（白名单/频控信息来源，待 P06 语义确认）；
- service → repository 方向的确定边较弱（如 chat_service → sensitive_word_repo 8），大量仓库调用经接口分发（见 §4）。

口径差异登记：`app_packages_inventory.json`（ART-P03-004）按 DWARF 源文件分组为 40 包（main.go 拆为 'app'(5)+‘main'(5)），function_master package_path 口径合并为 39 包；module_master 以 master 口径为准（MOD-039 'main' 行已注明），两种视图覆盖同一 704 函数，无遗漏。

## 4. 间接调用清单与定性（P05-004）

`indirect_call_inventory.json`：

- **CALL_COMPUTED 2,674（候选）**：全部带 Ghidra 解析候选目标。分布：STDLIB→STDLIB 1,387、THIRDPARTY→THIRDPARTY 840、THIRDPARTY→STDLIB 308（defer/闭包/接口的运行时模式为主）；业务侧：middleware→middleware 31、openai_model_repo 16、chat_service 12、sse 8、robot_repo 6——业务候选边全部保留 CANDIDATE 口径，不进确定图。
- **CALL_INDIRECT 10,435（未解析）**：THIRDPARTY 5,815 / STDLIB 2,609 / RUNTIME 122（库内部分发）；业务侧 1,877：middleware 1,074、chat_service 309、intid 88、openai_model_repo 87、so_model_repo 51、adm_manage 47、sensitive_word 35、chat_handler 30 等。业务包中这些调用点与接口方法调用（repo/service 接口、go-lego Context）形态吻合，按三类口径保留为未解析事实；逐调用点的 itab 推断属 P06 函数级分析，不在模块级强制展开。
- **JUMP_INDIRECT 2,226**：switch/跳转表分发清单（含操作数），`indirect_call_inventory.json` 全量枚举。
- 归类规则：候选/未解析边**不进入**任何确定调用结论；本报告所有链路结论仅使用确定边或 itab 直读证据。
- **CONFLICT 归因复核（113 行）——v1 升级已撤回（R1，外部审计 S-20261125-009）**：初版复核将 91 行升级为 CONFIRMED_P05_CALLGRAPH（其中 73 个 THIRD_PARTY 行的依据是"无业务码邻居"——这只是无反证，不是正向归属证据；18 个 GO_STDLIB 行的邻域一致性在确定调用图本身不完整（10,435 个未解析间接调用点）的前提下不构成最终证明）。审计判定该推理不成立后已整改：function_classification.csv **逐位恢复**至登记 v2 内容（SHA256 84fcada8… 与 ART-P03-001 v2 登记值精确一致，113 行全部回到 CONFLICT）；`p05_conflict_review.py` 重写为**纯一致性记录器**（不再写任何追踪 CSV），102 行记为 CONSISTENT_NOT_DECISIVE、11 行 NO_EDGE_EVIDENCE；这些行的最终关闭依赖 P03 自身信号的补强或 ISSUE-P02-001 pclntab 行表回填。逐行邻域记录保留于 `p05_conflict_review.json`（v2）。

## 5. 结论与 P05 退出条件核对

| 退出条件 | 状态 | 证据 |
|---|---|---|
| 主要入口可解释 | ✅ | §2：启动链确定边全 traced；路由 POST /v1/chat/completions + 5 中间件链 itab 直读复原 |
| 模块边界可解释 | ✅ | §3：module_master 40 模块 + 6 层 + 包级确定耦合矩阵 |
| module_master 登记 | ✅ | tracking/csv/module_master.csv（40 行）+ module_tasks.csv |
| 调用图产物登记 | ✅ | call_graph_determined/candidate、package_call_matrix、business_call_graph、indirect_call_inventory、function_degree_stats、entry_trace、route_registration_evidence（登记见 artifact_registry.csv） |

遗留与后续（如实披露，含 R1–R3 审计整改记录）：

1. **CONFLICT 复核结论已按审计整改（R1）**：S-20261125-008 初版曾升级 91 行，该升级在 S-20261125-009 外部审计整改中撤回（详见 §4）；当前 113 行全部保持 CONFLICT，复核结果仅为一致性记录（102 CONSISTENT_NOT_DECISIVE / 11 NO_EDGE_EVIDENCE），最终关闭依赖行表回填或其他独立正向证据。
2. **P05-005（ISSUE-P02-001 DWARF 行表回填）**：未实施，任务保持 NOT_STARTED；pclntab pcfile 解码方案已在 issue 中登记；10,802 个缺 decl_file 函数与 113 个 CONFLICT 行的终局都依赖它。
3. **外部仓库审计（S-20261125-009）四项发现已全部整改**：(1) 复核逻辑缺陷→R1 撤回+纯一致性记录器；(2) 报告/README/manifest/checkpoint 状态矛盾→R2 本报告及各状态文件统一（manifest status 现为 P05_COMPLETED_P06_READY，checkpoint last_completed_task_id 已更新，pending=P05-005）；(3) VAL-P05-001 无独立验证器→R3 新增 `automation/validators/p05_validate_call_graph.py` 独立复算（VAL-P05-001 已标注 superseded）；(4) 输入钉扎→R3 为 builder 增加 DB 文件级哈希钉扎（对 artifact_registry 登记值），resolve_thunk 增加多目标 AMBIGUOUS 歧义断言（现二进制 87 个 thunk 零多目标，加固后产物解压内容逐位一致）。
   **第二轮复审（R4，S-20261125-010）三项发现亦已全部整改**：(a) P05-004 任务 notes 残留已撤回结论→勘误改写（明确记录初版升级已撤回、当前 113 行全部 CONFLICT）；(b) 验证器 C2/C6 范围不足→强化为逐条 (callsite_id, target_index, 目标地址) 级联配对+每调用点完整性核查，C6 改为全量 ELF 独立复算（五个 itab 槽位全部重读、路径字面量按 (VA,len) 重读字节、19 处分发坐标的指令字节逐一校验）——**强化后的 C2 立即抓出 builder 真实缺陷：38 条经 thunk 内部解析的确定边漏记 thunk_status/to_callsite_target/DETERMINED_THUNK 类标（v1/v2 静默丢弃），已修复重生成（ART-P05-001 v3，边集不变）；C3 覆盖修正后 thunk 边全量 97 条**；(c) ART-P03-001 登记哈希字段残留被撤回 v3 值（e06e0b8b…）与说明矛盾→字段修正为实际 v2 内容（84fcada8…，R1 时漏改字段）；C7 扩展 12 个登记产物磁盘哈希核查，登记漂移类别可被验证器自动发现。强化版验证记录=VAL-P05-003（7/7 PASS）。**第三轮复审（R5，同日）三项细节亦已整改**：(a) C2 字段级断言补全——builder 为确定/候选行增加 target_index 字段（ART-P05-001/002 v4，边集不变），验证器逐条断言产物 target_index/candidate_resolution/edge_class 与 DB 一致且与 thunk 元数据互斥；(b) C6 itab 验证范围精确化并扩展——『3 个结论 itab 7 个关键槽位重读 + 2 个 gin IRoutes 排除性辅助 itab 全表重读核对』（修正此前『五 itab 全读』的不准确表述）；(c) manifest notes 补 R4/R5 同步。当前验证记录=**VAL-P05-008（7/7 PASS；检查语义较 007 有一处变更：C7 钉扎 12→13；VAL-P05-002..007 superseded 保留历史）**；声明范围与实际执行的断言逐字段对齐。**第六至八轮复审整改（R8–R10，同日）**：R8——README 清理陈旧验证引用并补 R7 摘要、验证器 history 字段补齐至 R8（此前停留在 R5，与实际检查内容脱节）、ART-P05-013 哈希实算核实（升 v6）；R9——README/report/manifest『当前验证记录』统一至 VAL-P05-007、checkpoint last_session_id 同步、session_history 完整性以证据回应（后续定位观察来源为一份 P00 时代遗留副本）；R10——checkpoint 关键字段收口至真实最新状态（P05-R10/S-20261125-010-R10）、定位并显式删除 P00 时代异构旧副本 tracking/session/session_history.csv（权威文件唯一=tracking/csv/session_history.csv）、全状态文件回读验证一致。**第九、十轮复审整改（R11–R12，同日）**：R11——ISSUE-P05-019 会话数勘误（16 条，含 as-of 口径）、manifest/报告/README 整改历史同步、附带发现并修复 ISSUE-P05-017/018/019 短行缺陷（11/13/13→17 列）；R12——权威会话表 10 行（S-008..S-010-R11）缺空 function_ids 字段致其后整体左移，在缺失位置插入空字段使全部值归位（非行尾补逗号），全表 18 行 14 列+逐行语义校验通过。此后逐轮整改明细以 issue_tracker/session_history/提交历史为准，本报告不逐轮重写。**第五轮复审（R7，同日）两项整改**：(a) C2 确定边分支获得与未解析分支同级的显式处理——逐行唯一性断言+与 DB CALL_DIRECT 调用点集合精确相等，自测扩展确定边重复+遗漏负向用例（三用例全绿）；(b) manifest notes 同步 R6/R7 与 VAL-P05-006。**第四轮复审（R6，同日）四项发现整改**：(a) C2 增加未解析调用点集合级完整性（逐行唯一性+与 DB CALL_INDIRECT 调用点集合精确相等），并以 --self-test 负向用例证实不变量真实生效（重复+遗漏变异被拒、正对照通过，p05_validator_selftest.json）；(b) C6 全部五张 itab 的每个已核槽位增加 ELF 实际地址==登记 code_va 精确比对（不再仅比方法名）；(c) README/checkpoint 与 R5/R6 状态同步（checkpoint last_completed_task_id=P05-R6）；(d) 时间戳勘误：以『首次包含该记录的 git 提交时间』为可验证锚点，修正 R1–R5 期间手写标注晚于实际提交时间的记录（原始值见 git 历史）。
4. 路由表完整化（多路由可能经配置动态分发）依赖 P06 中间件语义分析 + P08 配置映射；当前静态显式路由仅 1 条已在 §2.2 如实声明。
5. module_tasks.csv 40 个模块工作项就绪，为 P06 自适应批次规划提供聚类输入（批次划分按 AGENTS §8 结合复杂度/依赖跨度决定，不按固定大小）。

**P05 冻结状态**：P05 已由用户正式宣告冻结（2026-11-26，R16 整改后；冻结范围=analysis/modules/ 全部调用图/模块/路由证据产物；权威验证链 VAL-P05-002..008，仅 VAL-P05-008 7/7 PASS 当前有效；冻结登记见 project_manifest.json `frozen_deliverables.p05_module_callchain` 与 session_checkpoint.json `frozen_baselines`）。
**冻结基线文档勘误（P06-B1 外部复审发现，S-20261126-006）**：本报告原稿末行为『P05 的正式冻结声明待复审通过后由用户作出』——系冻结宣告前的历史表述，R16 执行冻结时未同步本行，与 manifest/checkpoint 的冻结登记矛盾；现按外部复审要求正式勘误如上。本勘误仅修订本行文档状态，P05 技术基线（调用图/模块边界/路由证据及全部数据产物）未作任何变更；本文件随勘误升版重登记（ART-P05-010 v10），C7 钉扎继续生效。
