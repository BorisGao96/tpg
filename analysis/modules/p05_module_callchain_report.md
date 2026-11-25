# P05 模块/调用链恢复报告

- 会话：S-20261125-008（2026-11-25）
- 输入基线：统一反汇编 DB v1.2（用户冻结 @ 提交 fd10521，`analysis/disassembly/db/`，身份保证见 `db/db_metadata.json`）
- 函数主表：function_master.csv（ART-P02-001，SHA256 与 DB v1.2 input_pins 一致，本阶段所有脚本均已钉扎校验）
- 任务：P05-001（调用图）/ P05-002（module_master）/ P05-003（入口与边界解释）/ P05-004（间接调用复核）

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
- **CONFLICT 归因复核（113 行，`p05_conflict_review.json`，验证器 `automation/validators/p05_conflict_review.py`）**：以 P05 确定边邻域（与 P03 归因信号相互独立的证据类）做方向感知佐证——**91 行 CONFIRMED_P05_CALLGRAPH**（18 个 GO_STDLIB 行内联闭包：确定邻域全部落在 runtime+stdlib、无任何用户码邻居；73 个 THIRD_PARTY 行：无任何业务码确定邻居——不可能是业务码的候选），review_status 已升级并在 notes 记录依据；**22 行保持 CONFLICT**（11 个 PROJECT_BUSINESS 叶子形态：泛型实例/闭包仅 runtime/stdlib 邻居，一致但不决定性，需 ISSUE-P02-001 行表回填终局；11 个 THIRD_PARTY 零确定边：无邻域证据）。function_classification.csv 升版 v3（91 行变更，ART-P03-001 v3）。

## 5. 结论与 P05 退出条件核对

| 退出条件 | 状态 | 证据 |
|---|---|---|
| 主要入口可解释 | ✅ | §2：启动链确定边全 traced；路由 POST /v1/chat/completions + 5 中间件链 itab 直读复原 |
| 模块边界可解释 | ✅ | §3：module_master 40 模块 + 6 层 + 包级确定耦合矩阵 |
| module_master 登记 | ✅ | tracking/csv/module_master.csv（40 行）+ module_tasks.csv |
| 调用图产物登记 | ✅ | call_graph_determined/candidate、package_call_matrix、business_call_graph、indirect_call_inventory、function_degree_stats、entry_trace、route_registration_evidence（登记见 artifact_registry.csv） |

遗留与后续（如实披露）：

1. **P05-004 后半（113 个 CONFLICT 归因复核）**：未在本会话完成，任务保持 IN_PROGRESS，输入 function_classification.csv review_status=CONFLICT 113 行；与 ISSUE-P02-001 行表回填并行推进。
2. **P05-005（ISSUE-P02-001 DWARF 行表回填）**：未在本会话完成，任务 NOT_STARTED；pclntab pcfile 解码方案已在 issue 中登记。
3. 路由表完整化（多路由可能经配置动态分发）依赖 P06 中间件语义分析 + P08 配置映射；当前静态显式路由仅 1 条已在 §2.2 如实声明。
4. module_tasks.csv 40 个模块工作项就绪，为 P06 自适应批次规划提供聚类输入（批次划分按 AGENTS §8 结合复杂度/依赖跨度决定，不按固定大小）。
