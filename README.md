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

P01 ELF/Go 元信息提取与 P02 全量函数索引已完成（S-20261125-003）：Go 工具链 go1.21.5（BuildInfo/DWARF/pclntab 三源一致）、主模块 `app (devel)`、82 个依赖、CGO_ENABLED=1、非 PIE（image base 0x400000）；**28,214 个函数**已入 `tracking/csv/function_master.csv`（function_id=FUNC-\<entry VA\>），pclntab/symtab/DWARF 三方计数交叉一致；DWARF 源码线索证实原源码树为 `/go/src/app`（843 个业务源文件，16,440 条函数声明路径）。产物入口：`analysis/elf/p01_metadata_report.md`、`analysis/functions/p02_function_index_report.md`。下一步 P03 代码归属分类。待确认：`tpg_common_service.json` 仓库副本哈希（939ab6eb.../47712B）与登记（e5c04ff8.../47713B）不一致，见 ISSUE-P01-001。

## 安全提醒

原始二进制和配置文件可能包含内部网络地址、服务拓扑或敏感配置。即使仓库为私有仓库，也不得提交真实凭据、API Key、Token、密码、私钥或生产数据。详见 [AGENTS.md](./AGENTS.md)。
