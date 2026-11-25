# P04 反汇编工具评估报告

- 生成：2026-11-25T11:05:00Z；会话 S-20261125-003
- 输入：`original/app`（Go 1.21.5 / linux-amd64 / 42MB，SHA256 与 binary_id 一致）
- 地面真值：pclntab 全量 28,214 函数（function_master.csv，P02 三方交叉验证）
- 样本：9 个，覆盖 AGENTS §6 全部 8 类（普通/复杂控制流/interface/闭包/泛型/defer-panic-recover/编译器生成/cgo + runtime asm），见 `p04_samples.json`

## 结论与工具决策

| 工具 | 角色 | 关键依据 |
|---|---|---|
| **Ghidra 12.2 PUBLIC**（headless + pyghidra） | **主反汇编工具** | 28,214/28,214 pclntab 入口**100% 精确检出**（+141 条全为 libc 外部导入，零漏检零误拆）；424,201 基本块、255,138 调用边、9/9 样本反编译成功；全流程脚本化可复现 |
| **GoReSym v3.4.1** | **辅助：Go 元信息** | 边界与真值一致性 **99.99%**（15,655/15,656）；Types 340,977 / Interfaces 126,266 条（P07 类型恢复主源）；33 秒全量。局限：go1.21.5 目标上 user/std 切分失效（StdFunctions=None），覆盖 55.49% |
| **Go 官方工具链**（go tool nm/objdump，go1.24.9） | **辅助：交叉校验** | 符号表覆盖 28,229 FUNC；objdump 带 Go 源码行号；无 BB 模型、无批处理能力 |

评估明细 27 行（3 工具 × 9 样本 × 8 维度）：`tracking/csv/tool_evaluation.csv`（EVAL-P04-001..027）

## Ghidra 边界对比（vs pclntab）

- 检出函数 28,394；**精确入口匹配 28,214（100%）**；缺失 0
- 多出的 141 条均为 libc 外部导入符号（__errno_location/getaddrinfo/free 等，每项 PLT+External 两条），不属于 Go 函数

## 样本级统计（Ghidra）

| 类别 | 函数 | 指令 | 基本块 | 间接调用~ | 直接调用 | 反编译 |
|---|---|---|---|---|---|---|
| ordinary | cacheRepo.Client | 2 | 1 | 0 | 0 | OK 732B |
| complex_control_flow | chat_service.processMain | 4,712 | 677 | 34 | 440 | OK 170KB（可读性 3/5） |
| interface_dynamic | sse.ServeHTTP | 587 | 76 | 7 | 64 | OK 16KB |
| closure | configs.Init.func1 | 22 | 7 | 0 | 3 | OK 1KB |
| generic_instance | sync/atomic(*Pointer).CAS | 26 | 6 | 0 | 2 | OK 1.6KB |
| defer_panic_recover | runtime.gopanic | 387 | 83 | 1 | 70 | OK 9KB（xrefs 3,232） |
| compiler_generated | type:.eq.app/configs.RedisConfig | 47 | 9 | 0 | 4 | OK 1.1KB |
| cgo | _cgo_...C2func_getaddrinfo | 28 | 1 | 0 | 4 | OK 828B |
| ordinary(runtime asm) | runtime.morestackc | 6 | 1 | 0 | 1 | OK 526B |

## 统一反汇编数据库（DB v1）

位置 `analysis/disassembly/db/`：
- `functions_ghidra.jsonl` — 28,394 函数（名称/入口/尺寸/外部/桩）
- `basic_blocks.jsonl.gz` — 424,201 块（含后继边）
- `call_edges.jsonl.gz` — 255,138 条 CALL 边（direct/unresolved/indirect）
- `instructions.jsonl.gz` — 全量指令流（函数/地址/助记符/字节/流）

命名权威性：Ghidra 在多符号碰撞地址（如 0x401000 的 `net(.text)` 段标记）会取非 Go 名称；DB 的名称以 function_master（pclntab）为权威，Ghidra 名称仅存于 functions_ghidra.jsonl。

## 已知问题与局限

1. Ghidra DWARF 导入器对 Go DWARF 数组尺寸产生 "Bad value" 告警（非致命，类型仍导入）
2. 间接调用计数为启发式（寄存器操作数模式），未人工逐条验证——记入 P05/P06 复核
3. GoReSym user/std 切分在本目标失效（go1.21.5）；不影响其 Types/Interfaces 价值
4. 反编译可读性为定性评分（3–5/5），processMain 级别的大函数 170KB 输出需人工梳理
5. pyghidra 桥接 API 与 Ghidra 12.2 存在版本差异（BasicBlockModel/DestReference 等），脚本已适配

## 复现

- 分析：`JAVA_HOME=tools/jdk-25.0.5.1+2 tools/ghidra_12.2_PUBLIC/support/analyzeHeadless ghidra_proj tpg_app -import original/app`（日志 `ghidra_proj/analysis.log`）
- 导出：`GHIDRA_INSTALL_DIR=... .venv/bin/python automation/parsers/p04_ghidra_export.py`
- 打分：`.venv/bin/python automation/parsers/p04_score_tools.py`
- 样本构建与选择：`automation/parsers/p04_select_samples.py`（规则化，可复现）
