# TPG Go 逆向工程项目

本仓库用于 Go ELF 服务的系统化逆向分析与源码重建。

> **AI 智能体和协作者的第一条规则：开始任何工作前，必须先完整阅读根目录 [AGENTS.md](./AGENTS.md)。**
>
> AGENTS.md 是本项目唯一权威工作规范，包含目标、冻结决策、阶段流程、完整目录结构、函数级进度管理、第三方依赖识别、工具评估、证据要求、验证安全边界和跨会话续接协议。其他文档不得另行定义冲突规则。

## 项目入口

- [AGENTS.md — 智能体工作总则与完整工程规范](./AGENTS.md)
- [CSV 数据字典](./docs/csv_data_dictionary.md)
- [项目 Manifest](./config/project_manifest.json)
- [会话断点](./tracking/session/session_checkpoint.json)
- [函数主表](./tracking/csv/function_master.csv)
- [函数进度表](./tracking/csv/function_progress.csv)

## 当前状态

P01–P03 已完成并经三轮外部审计整改（S-20261125-003）：Go 1.21.5 / linux-amd64 / 非 PIE / CGO_ENABLED=1 / vendor 模式构建；**28,214 个函数全量索引并完成归属分类——GO_RUNTIME 1,495 / GO_STDLIB 9,754 / GENERATED 1,071 / THIRD_PARTY 15,190 / PROJECT_BUSINESS 704（40 包），UNKNOWN=0**，分类经独立验证器 11 项检查全 PASS；82 个依赖登记（72 个在二进制中有包路径命中，10 个零命中如实记录）。产物入口：`analysis/elf/p01_metadata_report.md`、`analysis/functions/p02_function_index_report.md`、`analysis/dependencies/p03_attribution_report.md`。

P04 工具评估完成并经三轮外部审计整改（第三轮 S-20261125-006，ISSUE-P04-001..014 全部关闭；call_edges 经独立验证器 VAL-P04-001 6/6 复核，身份校验 AND 强制+失败自测）：Ghidra 12.2 主反汇编工具（pclntab 边界 100% 精确检出）、GoReSym 元信息辅助、Go 官方工具链对照辅助（9 样本实测：指令字节 0 差异、直接跳转目标 1187/1187 一致）。**统一反汇编 DB v1.2 已正式冻结为 P05 输入基线（用户宣告，2026-11-25，基线提交 fd10521）**：28,394 函数对象（28,355 内存 + 39 EXTERNAL）/ 424,201 基本块 / 调用点模型 call_edges（175,754 调用点 / 175,852 边：确定边 CALL_DIRECT 162,743、候选边 CALL_COMPUTED 2,674、未解析 CALL_INDIRECT 10,435，32 个多目标调用点可由 DB 独立核实）/ 275,813 跳转边 / 1,725,629 全量交叉引用 / 2,376,227 指令；输入钉扎 + Ghidra 工程身份双重验证（Executable MD5 + .text 全量 11,179,505B 逐字节对照）见 `db/db_metadata.json`。

**P05 模块/调用链恢复已完成（S-20261125-008）**：三类口径调用图（确定边 162,743 含 PLT thunk 链解析、候选 2,674、未解析 10,435，计数与 DB v1.2 metadata 精确一致，现由独立验证器持续复核）；module_master.csv 40 模块（39 业务包覆盖全部 704 业务函数 + vendor go-lego，6 层分层）+ module_tasks 40 工作项；主要入口可解释——main.main 确定性启动链全 traced（932 节点），路由注册经 itab fun[] 直读复原：**POST /v1/chat/completions，中间件链 InitParam→Whitelist→FreqLimit→ModelRedirect→ParamValidate**（`analysis/modules/route_registration_evidence.json`，可复算）；113 个分类 CONFLICT 的调用图复核经外部审计整改（S-20261125-009 R1）撤回了初版 91 行升级（无反证≠正向证据），现已逐位恢复 v2 登记内容：113 行全部保持 CONFLICT，复核结果仅为一致性记录（102 CONSISTENT_NOT_DECISIVE / 11 NO_EDGE_EVIDENCE），终局依赖 ISSUE-P02-001 行表回填。R3 新增独立验证器并经 R4–R6 三轮强化（行级级联配对+字段级断言+全量 ELF 独立复算含 5 张 itab 槽位地址与 code_va 逐项比对+登记产物哈希核查+未解析调用点集合完整性及负向自测；R4 强化曾实证抓出并驱动修复 38 条 thunk 边元数据缺失；当前验证记录 VAL-P05-009 7/7 PASS（检查语义较 008 有一处变更：P05-005-R1 将 C7 function_master 钉扎由 db_metadata 构建时点值迁移至 ART-P02-001 登记行 sha256+size 双断言，db_metadata 原值保留为溯源 INFO；002..008 superseded 保留），自测四用例（正对照/未解析重复+遗漏变异被拒/确定边重复+遗漏变异被拒/function_master 与 ART-P02-001 登记行失配变异被拒），R7 补齐确定边调用点集合完整性）+ DB 文件级哈希钉扎。报告入口：`analysis/modules/p05_module_callchain_report.md`。下一步 P06 函数批次语义分析（聚类输入：module_tasks + business_call_graph 2,082 边 + 出入度统计）；P05-005 DWARF 行表回填可与 P06 并行；**P05 已正式冻结（用户宣告，2026-11-26）**：冻结范围=analysis/modules/ 全部调用图/模块/路由证据产物（验证链 VAL-P05-002..009，仅 009 7/7 PASS 当前有效；009 为 P05-005 回填后的 C7 钉扎迁移升版记录，冻结交付物零触碰）；P06 函数批次语义分析启动。整改历史：外部复审整改系列（R1–R15，十五轮）全部完成——技术主体各轮均通过，整改集中于状态同步、登记追溯与验证器强化（R4 强化实证抓出 38 条 thunk 边元数据缺失、R14 起 13 个登记产物哈希纳入验证门禁 C7 钉扎）；逐轮明细以 issue_tracker（ISSUE-P05-001..025 均关闭）/ session_history / git 提交历史为准；遗留跟踪：ISSUE-P02-001。

**P06 函数批次语义分析已启动（S-20261126-005，首批次 P06-B1 完成）**：MOD-013 chat_handler 全部 6 函数 `F06_SEMANTIC_ANALYZED`+`R01_SOURCE_IDENTIFIED`（33 产物 ART-P06-001..033 / 7 证据 EV-P06-001..007，报告入口 `analysis/function_reports/FUNC-0xea3880..0xea4800/`）。关键产出：E1 级请求/响应 schema（6 个类型全字段恢复：CompletionsParam 344B/31 字段、OpenaiNotStreamErrorResponse 嵌套 Error{Code,Message} 等，字段偏移与 asm 互证）；gin-core.Context 接口方法名经 itab 元数据解码（fun[2]=AbortWithStatusJSON / fun[23]=JSON / fun[27]=Mid / fun[50]=ShouldBindJSON）；POST /v1/chat/completions 请求期控制器全链路（Bind→QpsCountLog→chatService.Completions→错误码 10101/10111/10114→429、10104/10105→400、1004/1006/1007/1008→401、其余→500；流式跳过写响应）与 Evaluate/Eval 200 包裹失败信封；Completions 注册链（MOD-010 0xea55c0）与 P05 路由证据 E5 互证。下一批：MOD-011 middleware（269 函数按前缀分子批）/ MOD-033 chat_service（94 函数）/ MOD-012 code；P05-005（ISSUE-P02-001）并行待办。

## 安全提醒

原始二进制和配置文件可能包含内部网络地址、服务拓扑或敏感配置。即使仓库为私有仓库，也不得提交真实凭据、API Key、Token、密码、私钥或生产数据。详见 [AGENTS.md](./AGENTS.md)。
