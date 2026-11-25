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

P00 项目初始化已完成：original/app（42,229,345 bytes）已推送至私有仓库；本地 SHA256 为 774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd，本地 Git blob SHA 与 GitHub 远端 blob SHA 一致。tpg_common_service.json 已上传并在此前会话完成内容核对。P01 ELF/Go 元信息提取尚未开始。

## 安全提醒

原始二进制和配置文件可能包含内部网络地址、服务拓扑或敏感配置。即使仓库为私有仓库，也不得提交真实凭据、API Key、Token、密码、私钥或生产数据。详见 [AGENTS.md](./AGENTS.md)。
