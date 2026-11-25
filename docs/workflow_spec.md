# TPG 逆向工程流程规范 V1.0

状态：设计基线冻结；尚未开展二进制分析。

## 冻结决策
- 目标：Go ELF 源码重建级，尽可能恢复可编译 Go 工程。
- 第三方依赖：只识别模块/版本及可信度，不复制源码、不 vendor。
- 函数：全量索引；全量反汇编进入统一数据库；关键函数单独导出。
- 工具：主工具+辅助工具交叉验证；先用代表性样本评估后选择。
- 动态分析：静态分析完成后，在隔离环境验证。
- 交付：完整项目目录、源码、分析产物、证据和验证报告。
- 优先级：可编译性与行为还原并重，按模块迭代。
- 未恢复函数：允许受控占位，必须显式标记，禁止计入完成/验收。
- 配置：映射字段、类型、必填性、默认值、运行时覆盖和消费函数。
- 批次：按复杂度、关联关系和实测耗时自适应划分。

## 阶段
| 阶段 | 名称 | 主要产物 | 退出条件 |
|---|---|---|---|
| P00 | 项目初始化 | manifest、原始资产清单、哈希、环境 | 原件只读且身份明确 |
| P01 | ELF/Go 元信息 | ELF、BuildInfo、sections、symbols、PCLN、DWARF | 元信息登记可复查 |
| P02 | 全量函数索引 | 函数边界、名称、源码线索、初始调用关系 | 函数索引可复查 |
| P03 | 代码归属/依赖 | 分类表、依赖版本、可信度 | 未知项明确标 UNKNOWN |
| P04 | 工具评估/反汇编 | 工具评估、统一反汇编数据库 | 主辅工具及版本有记录 |
| P05 | 模块/调用链 | 模块表、调用图、数据流 | 入口和模块边界可解释 |
| P06 | 函数语义分析 | 伪代码、分析报告、证据 | 批次验收或阻塞原因明确 |
| P07 | Go 源码重建 | 源码、类型/接口映射 | 模块可集成或缺口明确 |
| P08 | 配置/API 映射 | 配置字典、消费映射、路由表 | 关键配置/API 可追踪 |
| P09 | 模块集成/编译 | 重建工程、编译日志 | 目标环境构建结果明确 |
| P10 | 隔离动态验证 | 测试记录、行为差异 | 环境隔离且结果可复现 |
| P11 | 验收/交付 | 报告、交付清单 | 缺口、覆盖率和限制披露 |

P05 与 P08 可交叉推进；P06/P07 按批次循环；达到集成条件的模块可提前进入 P09。动态验证不得早于静态分析完成。

## 分类与第三方策略
代码类别：GO_RUNTIME、GO_STDLIB、THIRD_PARTY、PROJECT_BUSINESS、GENERATED、UNKNOWN。第三方只登记 module path/version/version source/confidence、函数映射及 fork/patch 疑点，不保存源码。版本字符串不等于二进制匹配证明。证据不足时保留 UNKNOWN。

## 函数身份与状态
函数身份以 binary_id + entry_address 为依据，不得仅用函数名合并。地址需注明虚拟地址/文件偏移口径。source_unit_id 独立标识重建源码单元，映射支持内联、泛型实例、闭包、包装器及多对多情况。分析进度与源码重建进度分轨管理。

分析状态：F00_NOT_EXTRACTED、F01_DISCOVERED、F02_CLASSIFIED、F03_DEPENDENCY_CHECKED、F04_DISASSEMBLED、F05_DECOMPILED、F06_SEMANTIC_ANALYZED、F07_EVIDENCE_VERIFIED。
重建状态：R00_NOT_STARTED、R01_SOURCE_IDENTIFIED、R02_SIGNATURE_RECOVERED、R03_LOGIC_RECOVERED、R04_TYPES_MAPPED、R05_INTERFACES_MAPPED、R06_IMPLEMENTED、R07_COMPILED、R08_UNIT_TESTED、R09_INTEGRATED、R10_ACCEPTED、R_TEMP_PLACEHOLDER、R_TEMP_MOCK、R_BLOCKED、R_NEEDS_REVIEW。

## 受控占位
占位/Mock 源码必须含 TODO_RECONSTRUCTION 和 function_id/issue_id；在进度表标记 R_TEMP_PLACEHOLDER 或 R_TEMP_MOCK；登记替换条件；不得计入源码恢复率，不得 R10_ACCEPTED。

## 自适应批次与工具评估
简单函数可按数量合并，中等函数按模块/调用链组合，复杂核心函数单独处理；按实际耗时动态调整。工具样本应覆盖普通函数、复杂控制流、interface 动态调用、闭包、泛型、defer/panic/recover、生成函数。记录工具/插件版本、函数边界、Go 元信息、控制流、间接调用、自动化、导出和可复现性。工具私有工程不能作为唯一证据。

## 配置/API、证据与验收
配置字段记录类型、必填、观察值、默认值、校验、覆盖方式、消费函数及证据。配置存在不证明运行时使用。证据等级：E1 元信息；E2 机器码/反汇编；E3 调用/控制流/数据流；E4 依赖版本特征；E5 多独立证据交叉验证。等级不是正确性保证，结论需单独记录置信度。
最终分别披露函数提取/分类覆盖率、业务函数分析率/源码恢复率、编译、单元/集成/行为验证、占位数、未知项和阻塞项。第三方函数不进入业务源码恢复率分母。

## 会话恢复与安全
会话开始读取 manifest/checkpoint/函数进度并核对 binary_id；结束更新任务、批次、函数、产物、证据、问题和 checkpoint。原始资产只读并登记 SHA256。公开仓库不得提交凭据、生产数据、密钥或未经授权的敏感二进制。动态分析使用隔离环境、模拟服务和合成数据。
