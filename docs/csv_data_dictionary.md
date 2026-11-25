# CSV 数据字典

CSV：UTF-8、逗号分隔、首行为字段名；空表仅保留表头。字段 snake_case；时间 ISO-8601 UTC；地址使用十六进制并记录 VA/file offset 口径；空值留空。多值字段用分号分隔，避免自然语言混合数据。

| 文件 | 主键/用途 |
|---|---|
| project_tasks.csv | task_id，阶段任务 |
| binary_manifest.csv | binary_id，原始 ELF 身份/哈希/架构登记 |
| original_file_manifest.csv | asset_id，全部原始资产登记与入库状态 |
| module_tasks.csv | module_id，模块任务 |
| module_master.csv | module_id，模块登记（P05 建立：39 业务包 + vendor go-lego；layer 分层；包级确定调用耦合） |
| batch_tasks.csv | batch_id，自适应批次 |
| function_master.csv | function_id，全量函数主表 |
| function_progress.csv | function_id，分析/重建双轨进度 |
| function_classification.csv | function_id，代码归属 |
| dependency_master.csv | dependency_id，第三方版本识别 |
| dependency_function_map.csv | mapping_id，依赖函数映射 |
| tool_evaluation.csv | evaluation_id，工具样本评估 |
| artifact_registry.csv | artifact_id，产物登记 |
| evidence_registry.csv | evidence_id，证据登记 |
| session_history.csv | session_id，会话历史 |
| issue_tracker.csv | issue_id，问题/阻塞 |
| source_mapping.csv | source_unit_id + mapping_id，源码映射 |
| validation_results.csv | validation_id，验证结果 |
| config_dictionary.csv | config_id，配置字典 |
| config_code_mapping.csv | mapping_id，配置消费函数映射 |
| routes.csv | route_id，API 路由映射 |

通用任务状态：NOT_STARTED、READY、IN_PROGRESS、BLOCKED、NEEDS_REVIEW、COMPLETED、FAILED、CANCELLED、SKIPPED。
代码类别：GO_RUNTIME、GO_STDLIB、THIRD_PARTY、PROJECT_BUSINESS、GENERATED、UNKNOWN。
优先级：P0_CRITICAL、P1_HIGH、P2_MEDIUM、P3_LOW、P4_DEFERRED。
分类置信度：A/B/C/D/U（A 直接证据且交叉验证；B 明确但验证不完整；C 推测；D 仅包/函数线索；U 未知）。
映射类型：ONE_TO_ONE、ONE_TO_MANY、MANY_TO_ONE、INLINED、GENERATED、GENERIC_INSTANCE、UNKNOWN。
每个 COMPLETED 任务必须关联输出产物和验收；SKIPPED 必须写原因。function_id 不得只由函数名决定。
tool_evaluation.csv 增列 score_basis（S-20261125-004，AUDIT P04-D）：MEASURED=该行评分由独立实测数据计算；PARTIAL_MEASURED=部分维度实测、部分定性；QUALITATIVE=人工定性。实测依据在 notes 中引用产物。
