# P07-B44 W12 波3残量交付外审提审简报（526e87f）

- 提审对象：`main@526e87f`（已推送远端，origin/main 同步；工作树 clean）
- 基线：`60eb005`（波4，已通过外审）
- 提审日期：2026-12-14
- 交付面文件（sha256，审查字节对账锚点）：
  - `reconstruction/app/internal/router/middleware/middle_process_web_search.go` = `dd1d116ba8021fd22b72d5cae9f267d7377760d92640aa1916450b8f42e2a2a1`
  - `reconstruction/app/internal/router/middleware/middle_process_web_search_w44d_test.go` = `4d470426fad3c3f5daafd95d7d5c605182cd5250351cec8759221da64b88505f`

## 1. 范围（8 函数，P06 报告位 `analysis/function_reports/FUNC-0x…/`）

| 函数 | VA | 指令数/边界 | 落位 |
|---|---|---|---|
| (*middleware).ProcessWebSearch | 0xe92b00 | 26 指令 | 包装器闭包工厂（同 retrieval/prompt 26 指令同构族） |
| ProcessWebSearch.func1 | 0xe92b80 | 122 指令 | cost 打点+do 直呼+非 200 信封（同 processRetrievalBody 骨架） |
| (*middleware).doProcessWebSearch | 0xe92e00 | 324 指令 | 读体→reset①→bind→updateParamByWebSearch→拷回→Marshal→reset③ |
| GetSkillCategoryWithRagModeration | 0xe98f80 | 158 指令 | RAG 同步优先竞速（funcval 七字捕获 wg/category/m/c/param） |
| …WithRagModeration.func1 | 0xe99300 | 59 指令 | 双 defer（recover 静态 funcval 0x19bfc70 + open-coded wg.Done 0xe99460，LIFO） |
| …func1.2（wg.Done 包装） | 0xe99460 | 21 指令 | `defer wg.Done()` 编译器包装形态 |
| GetSkillCategoryByRagModeration | 0xe99ca0 | 305 指令 | datasets.Search 固定 datasetId 写死 + {"类别"} 直解 |
| GetIntentResultByRagModeration | 0xe994c0 | 370 指令 | datasetIds/docIds 入参 + {"意图识别"} + RAG: 阈值判定 |

另：GetSkillCategoryResult（0xe97cc0，4800B，后续波次巨核）以**受控零值前向声明**收口编译面（GSCWRM.func1 唯一直呼方，源内注释如实标注非最终语义）。

## 2. 汇编对照依据（asm-first）

- 逐函数对照 P06 报告 `analysis.md` + `disassembly.asm` + `pseudocode_ghidra.c`，本轮对控制流敏感段独立复核 asm 原文（doProcessWebSearch 0xe931cb-0xe934cd 成功/失败双路、GSCWRM 0xe98f80-0xe992b3 竞速双路、GIRBM 0xe997c0-0xe99898 判定段、func1 0xe92b80-0xe92dcf 信封段）。
- ELF 字面量直读核对（original/app，VA→段映射程序化读取）：datasetId `7683fa07-b35e-454a-909a-3cee97257931`（36B@0x1119a6c）、`hybrid_search`（13B@0x10faf65）、`qiyuan`（6B@0x10f2536）、`bge-reranker-base`（17B@0x10ff5bb）、scene `intent_rag_moderation`（21B@0x1104ad4）、`RAG:`（4B@0x10ea57f）、`}`（1B@0x1aedd90）、`llm`（3B@0x10e9964）、`search`（6B@0x10f253c）、阈值 0.5（f64@0x1af0f00）/0.95（f64@0x1af0f18）、Set 键 `web_search_auto_intent_category`（31B@0x111232d）、cost 键 `process_web_search_cost`（23B@0x1107317）、Content-Type 12B@0x10f9b9d / 31B@0x111230e、bind 失败文案 36B@0x11199dc。

## 3. 本轮新披露（请外审重点复核）

1. **doProcessWebSearch 报告面勘误×2**（asm 直证，已写入函数体注释并随 commit 披露）：
   - body 复位仅两次（ReadAll 后 reset① 0xe92ec4-0xe92fc9、成功路 Marshal 后 reset③ 0xe933ad-0xe934b5）；bind 与 updateParamByWebSearch 之间**无**报告 role 行所称"重置原始 body"。
   - 成功路为 `*reply = replyNew` **整体拷回**（Model 单写 0xe9332e + duffcopy 0xe93341，同 doProcessPrompt/Retrieval 形态），报告"仅拷回 Model"为误。
2. **P06 报告面既有出入备查**：ProcessWebSearch.func1 分析称 `AbortWithStatus`+`Writer()`，asm 槽位实为 ResponseWriter(fun[42]@+0x168)→Header(+0x28) mapassign + AbortWithStatusJSON(fun[2]@+0x28)，与同族一致，按同族落码（`writeJSONContentType`+`AbortWithStatusJSON`）。
3. GSCWRM 竞速语义：rag 命中即返回不等待 func1（LLM 结果作废），func1 写 *category 与主流程无同步边——ISSUE-P07-010 同族，生产字节零同步改动（该 ISSUE 保持 OPEN）。

## 4. 验证证据（真实执行，harness=~/tpg-harness/w44-base，go-lego-stub replace）

- `go vet ./internal/router/middleware/`：clean
- `gofmt -l`（middleware 包）：clean
- `go test -count=1 ./internal/router/middleware/`：ok（含新增 W44d 9 测试：bind 失败/透传/改写 E2E/GSCWRM 两路/GSCBRM 三路/GIRBM 判定表/处理器 400 信封）
- `go test -race -count=1/1/2/3/8 ./internal/router/middleware/`：全 ok（W44d 改写 E2E 复用 w44c 已验证时序整形：360GPT+adm release 链有序化 *rstLen 写、location gate 停泊 func3、await-key 排空，无泄漏 goroutine）
- `go test -race -count=1 ./internal/...`：全 ok（0 FAIL）
- 新文本 §12 凭据扫描：0 命中（新增字面量均为业务键/参数 ELF 转录）

## 5. 范围声明

- 登记面（function_progress / artifact_registry / snapshot / module_tasks / session_history / checkpoint）本轮未动，待下一登记轮统一落账。
- 模块余量：MOD-011 巨核 6 函数（GetIntentResult 5088B / GetIntentResultNew 5504B+闭包 / GetSkillCategoryResult 4800B，交付时须替换本轮前向声明）、freq_limit 57、param_validate 118、type:.eq 11。
