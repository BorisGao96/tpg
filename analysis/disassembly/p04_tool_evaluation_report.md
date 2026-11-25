# P04 反汇编工具评估报告（v2 — 审计整改版）

- v2 生成：2026-11-25T13:05Z；会话 S-20261125-004；对应外部审核意见 P04-A～H（ISSUE-P04-001..008）
- v1：2026-11-25T11:05Z（S-20261125-003）
- 输入：`original/app`（Go 1.21.5 / linux-amd64 / 42,229,345B，导出前三重哈希钉扎校验通过）
- 地面真值：pclntab 全量 28,214 函数（function_master.csv，P02 三方交叉验证）
- 样本：9 个，覆盖 AGENTS §6 全部类别，见 `p04_samples.json`

## 结论与工具决策（v2 维持 v1 决策）

| 工具 | 角色 | 关键依据 | 评分性质 |
|---|---|---|---|
| **Ghidra 12.2 PUBLIC**（headless + pyghidra） | **主反汇编工具** | 28,214/28,214 pclntab 入口 100% 精确检出，缺失 0；9/9 样本反编译成功；DB v1.1 全量入库；流程脚本化可复现 | PARTIAL_MEASURED |
| **GoReSym v3.4.1** | **辅助：Go 元信息** | 边界与真值一致性 99.99%（15,655/15,656）；Types 340,977 / Interfaces 126,266；局限：go1.21.5 上 user/std 切分失效，覆盖 55.49% | PARTIAL_MEASURED |
| **Go 官方工具链**（go tool nm/objdump，go1.24.9） | **辅助：交叉校验** | **实测**（9 样本全量对照，见下节）：指令字节 0 差异、直接跳转目标 100% 一致 | MEASURED |

评分性质由 `tool_evaluation.csv` 新增 `score_basis` 列（MEASURED / PARTIAL_MEASURED / QUALITATIVE）区分（AUDIT P04-D 整改）。

## Ghidra 边界对比（vs pclntab，v2 全口径对账）

`analysis/disassembly/boundaries_compare.json`（v2）：

| 口径 | 数值 |
|---|---|
| pclntab 地面真值 | 28,214 |
| `getFunctionCount()`（函数对象总数） | 28,394 |
| 内存函数对象（getFunctions 迭代产出） | 28,355 |
| **EXTERNAL 空间函数对象**（`getExternalFunctions()` 枚举） | **39** |
| 内存唯一入口数 | 28,355（重复入口 0） |
| 精确入口匹配 | 28,214（100%），缺失 0 |
| 额外入口（逐条清单） | 141 |

### AUDIT P04-C：39 差额已解释

`28,394 = 28,355（内存对象）+ 39（EXTERNAL 空间对象）`（`fm.getExternalFunctions()` 直接枚举证实）。Ghidra 为 40 个 UND 动态符号建立外部对象，其中 `stderr` 为数据对象，故函数对象恰为 39 个——即 v1 中 `getFunctionCount()` 与迭代产出（28,355 = 28,214 + 141）之间未解释的 39。v1 `functions_ghidra.jsonl` 实际只含内存对象，报告把它与 getFunctionCount 混同，属统计口径未分列；v2 已分列且外部对象并入 DB。

### AUDIT P04-C：141 额外入口勘正（v1 说法不成立）

v1 报告称"141 条均为 libc 外部导入符号"——**经逐条枚举（`ghidra_extra_entries.json`）不成立**，实际构成：

| 族 | 数量 | 实质（含 master 函数体包含关系证据） |
|---|---|---|
| duffzero/duffcopy 循环体内部入口 | 65 | Ghidra 在 duff 设备块间距地址建函数，如 0x474289 位于 runtime.duffzero（FUNC-0x474240）体内偏移 73 |
| PLT thunk | 74 | musl 导入桩（__errno_location/getaddrinfo/free 等），全部在 pclntab 范围外 |
| Ghidra 默认命名 | 1 | FUN_0054355f，位于 crypto/internal/boring/sig.StandardCrypto 体内偏移 31 |
| text 末标记 | 1 | runtime.etext 符号落在 main.main.WithInfoLevel.func7 体内偏移 16（链接器 etext 与 pclntab 末函数范围重叠） |

67/141 个额外入口位于 master 函数体内（duff 65 + FUN_ 1 + etext 1）；74 个 PLT thunk 在体外。这些额外入口不构成 pclntab 边界误检（检出率仍为 100%/0 缺失），但 v1 的定性描述错误，以本清单为准。

## AUDIT P04-D：官方工具链实测交叉对照（新增）

对全部 9 个样本重跑 `go tool objdump -s <锚定正则>`（go1.24.9），与 Ghidra 指令流逐地址对照：`objdump_crosscheck.json`（脚本 `p04_objdump_crosscheck.py`）。新鲜导出存 `samples/objdump_fresh/`；其中 runtime.gopanic、cacheRepo.Client 与 v1 已入库输出**逐字节一致**（复现性成立；v1 其余文件的行数差异系当时符号模式未锚定而匹配多符号，非工具输出差异）。

实测结果：

| 样本 | 类别 | 指令数 obj/gh | 地址集 | 字节一致 | 直接目标一致 | 结论 |
|---|---|---|---|---|---|---|
| cacheRepo.Client | ordinary | 2/2 | 相等 | 2/2 | — | PASS |
| processMain | complex_control_flow | 4,716/4,712 | obj 多 4 | 4,712/4,712 | 935/935 | 差异已定性 |
| ServeHTTP | interface_dynamic | 589/587 | obj 多 2 | 587/587 | 112/112 | 差异已定性 |
| configs.Init.func1 | closure | 23/22 | obj 多 1 | 22/22 | 6/6 | 差异已定性 |
| atomic Pointer CAS | generic_instance | 26/26 | 相等 | 26/26 | 6/6 | PASS |
| runtime.gopanic | defer_panic_recover | 394/387 | obj 多 7 | 387/387 | 124/124 | 差异已定性 |
| type:.eq.RedisConfig | compiler_generated | 47/47 | 相等 | 47/47 | 9/9 | PASS |
| C2func_getaddrinfo | cgo | 28/28 | 相等 | 28/28 | 4/4 | PASS |
| runtime.morestackc | runtime asm | 7/6 | obj 多 1 | 6/6 | 1/1 | 差异已定性 |

**汇总：字节编码 0 差异；直接跳转/调用目标 1,187/1,187 全一致；15 个 objdump 独有地址 = 10 个 NOP 填充 + 5 条真实指令（全部位于 runtime.gopanic 0x43cf6c–0x43cf7d 的 panic 尾序列，Ghidra 函数体未收录该块）；0 个 Ghidra 独有地址。**

差异定性：边界语义差异（Ghidra 函数体排除 pclntab 范围内的 NOP 填充与个别未被收录的代码块），不是解码分歧；两工具机器码层面完全一致。go objdump 独有能力为 Go 源码行号（Ghidra 导出未含行信息——pclntab 行表回填为 ISSUE-P02-001，P05/P06 处理）。

## 统一反汇编数据库（DB v1.1 — AUDIT P04-A/B/E 整改）

位置 `analysis/disassembly/db/`，元数据与输入钉扎见 `db/db_metadata.json`：

| 文件 | v2 行数 | 说明 |
|---|---|---|
| `functions_ghidra.jsonl` | 28,394 | v2：新增 space 字段；含 39 个 EXTERNAL 对象（v1 缺失） |
| `call_edges.jsonl.gz` | 175,852 | **v2 语义**：仅 CALL；175,754 条 CALL 指令全记录（98 条多目标计算调用展开） |
| `jump_edges.jsonl.gz` | 275,813 | **新增**：JMP/Jcc 独立控制流边（原 v1 混在 call_edges 内） |
| `references.jsonl.gz` | 1,725,629 | **新增（AUDIT P04-A）**：全量交叉引用 |
| `basic_blocks.jsonl.gz` | 424,201 | v1 不变（仍有效） |
| `instructions.jsonl.gz` | 2,376,227 | v1 不变（仍有效） |

### call_edges v2 语义（AUDIT P04-B 修复）

- v1 缺陷：CALL 与 JMP 混流、报告称 255,138 条"CALL 边"；且仅写 `getFlows()` 有引用的指令，**无静态目标的间接调用完全漏记**。
- v2：每条 CALL 指令必产一条记录；`kind ∈ {CALL_DIRECT: 165,417, CALL_INDIRECT: 10,435（to=null，调用存在但目标不可静态解析）, CALL_UNRESOLVED: 0（本轮无流目标落在非函数入口的情况）}`；字段含 from/at/to/to_fn/to_external/mnemonic/operand/inference。
- JMP 拆分至 `jump_edges.jsonl.gz`：`kind ∈ {JUMP_DIRECT, JUMP_CONDITIONAL, JUMP_INDIRECT}`，间接/计算跳转保留操作数与推断说明。

### references v2 字段（AUDIT P04-A）

`from / to / to_space / type / from_fn / to_fn（可空）/ to_external`。类型分布：READ 406,961、WRITE 302,206、READ_WRITE 615、DATA 572,861、UNCONDITIONAL_CALL 163,965、CONDITIONAL_JUMP 186,392、UNCONDITIONAL_JUMP 87,694、COMPUTED_CALL 2,677、COMPUTED_JUMP 2,179、COMPUTED_CALL_TERMINATOR 39（指向 39 个外部对象）、INDIRECTION 40。覆盖全局变量读写、类型元数据、字符串、函数地址取值、函数指针表与跳转表引用。

### 对 P05 的调用关系三类口径（沿用审核建议）

DB v1.1 不应被当作完整已解析调用图。建议 P05 按：

1. **确定边**：CALL_DIRECT（to_fn 已知；经 PLT thunk 时可沿 references 的 THUNK/INDIRECTION 链续解）；
2. **候选边**：计算调用/跳转目标（COMPUTED_*，如 itab/函数值/switch 表）及 P05 类型元数据推断的间接目标；
3. **未解析边**：CALL_INDIRECT（to=null，10,435 条）——调用确证存在，目标未知，禁止当确定事实使用。

## 输入钉扎（AUDIT P04-E）

`p04_ghidra_export.py` v2 在任何导出前强制校验并写入 `db_metadata.json`：original/app SHA256 == 硬编码期望 == manifest.binary_id == manifest.original_assets[app].sha256；function_master.csv SHA256 == ART-P02-001 登记哈希。任一不符即中止（沿用 P03 惯例）。

## 命名权威性（不变）

Ghidra 在多符号碰撞地址（如 0x401000 的 `net(.text)` 段标记）会取非 Go 名称；DB 名称以 function_master（pclntab）为权威，Ghidra 名称仅存于 functions_ghidra.jsonl。

## 已知问题与局限（v2 更新）

1. Ghidra DWARF 导入器对 Go DWARF 数组尺寸产生 "Bad value" 告警（非致命）。
2. CALL_INDIRECT 10,435 条与 COMPUTED_* 目标需 P05 结合 itab/类型元数据推断——已按三类口径建模，不冒充确定边。
3. Ghidra 函数体不收录 pclntab 范围内 NOP 填充与 gopanic 0x43cf6c 尾序列块（实测确认）；P06 语义分析如需该块，从 instructions/pclntab 范围补齐。
4. GoReSym user/std 切分在本目标失效（go1.21.5）；不影响 Types/Interfaces 价值。
5. 反编译可读性为定性评分；processMain 170KB 输出需人工梳理。
6. `go tool objdump` 大符号循环批处理慢，仅作样本级交叉校验，不作全量工具。
7. basic_blocks/instructions 仍为 v1 文件（指令流未受 v1.1 重建影响，登记哈希不变）。

## 复现

- 钉扎校验+导出（DB v1.1）：`JAVA_HOME=tools/jdk-25.0.5.1+2 GHIDRA_INSTALL_DIR=tools/ghidra_12.2_PUBLIC .venv/bin/python automation/parsers/p04_ghidra_export.py`
- 可选重建：追加 `--bbs` / `--instructions` / `--samples`（默认关闭以保持 v1 产物哈希稳定）
- objdump 实测：对 9 样本执行 `go tool objdump -s '<锚定符号正则>' original/app > analysis/disassembly/samples/objdump_fresh/<name>.txt`，然后 `.venv/bin/python automation/parsers/p04_objdump_crosscheck.py`
- 打分：`.venv/bin/python automation/parsers/p04_score_tools.py`（生成 tool_evaluation.csv v2 + p04_scores_summary.json v2）
