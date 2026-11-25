# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 唯一权威规范

本项目的全部工作规范在根目录 [AGENTS.md](./AGENTS.md)。开始任何工作前，必须先完整阅读它，并严格遵循其内容，包括但不限于：

- 智能体执行协议（先读状态文件恢复上下文，不从聊天记忆恢复）；
- 阶段流程 P00–P11 及各阶段退出条件；
- 函数分析/源码重建双轨状态机与受控占位规则；
- 证据体系、产物登记、CSV/JSON 规范；
- 会话开始/结束协议（第 13 节）；
- 验证与安全边界（隔离动态验证、禁止提交凭据）。

本文件不重复、不覆盖 AGENTS.md 的任何规则；两者如有出入，以 AGENTS.md 为准。

## 会话开始必读状态文件

按 AGENTS.md 第 13 节，每次会话从仓库状态恢复上下文：

1. `AGENTS.md`、`README.md`
2. `config/project_manifest.json`、`config/project_config.json`
3. `tracking/session/session_checkpoint.json`
4. `tracking/csv/` 下相关表（function_progress、project_tasks、module_tasks、batch_tasks、issue_tracker、session_history）
5. 核对 `original/app` 的 SHA256 与已登记 `binary_id` 一致

## 当前状态

以 `tracking/session/session_checkpoint.json` 和 README.md「当前状态」为准，不要据此文件推断项目进度。
