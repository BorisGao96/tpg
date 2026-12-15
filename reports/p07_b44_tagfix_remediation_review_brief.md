# P07-B44 tag 族 erratum 整改轮 外审提审简报（ab3ff91）

- 提审对象：`main@ab3ff91`（已推送远端，origin/main 同步；工作树 clean）
- 基线：`6272f5f`（B44 收口波简报提交；其提审对象 e45b07b 外审不通过=类型定义与原始类型元数据不一致，四要求见 §1）
- 提审日期：2026-12-15
- 会话：S-20261215-001（登记：REG 4166 行 / P02-002 v77 / 036 v157 / MT MOD-011 COMPLETED 判定重下 / BT·SH·CK·MF 同步）
- 交付面文件（sha256，审查字节对账锚点）：
  - `reconstruction/app/internal/router/middleware/middleware_handlers.go` = `71fab36b9d24c0a68885371a3d5f9a33d56d1e419d95b0c9ab72ff30aa1b4d1a`（ART-P07-0225 v5）
  - `reconstruction/app/internal/router/middleware/middle_update_log.go` = `4df2c08813a385e8d411ba0a41da74642b41e6f47b943849434474021ef2a649`（ART-P07-0231 v2）
  - `reconstruction/app/internal/router/middleware/middleware_handlers_test.go` = `1f89aa248afd5720b230a05f4120677809ef6b945d0a5dde76f5ac21d9e2d4f8`（ART-P07-0226 v4）
  - `reconstruction/app/internal/router/middleware/middleware_w12_test.go` = `165c6983733e2dae7b509da36b891237baa1e706f10246ad758f1ed8e53c21bf`（ART-P07-0237 v3）
  - `reconstruction/app/internal/router/middleware/middle_typeeq_w51_test.go` = `2cf32f81674b048ea2e851e63dc69acf92e312bf26239b365771ed8cbc0d6290`（ART-P07-0275 v2）
  - `analysis/function_reports/FUNC-0xe44160/analysis.md` = `cc6ae8343eff869e998e8610e361bfce1f1cad16280c79147ad9a9fcc5f34822`（ART-P06-141 v3）
  - `analysis/function_reports/FUNC-0xea0920/analysis.md` = `1b54fc91e48e4777e5dd3955d463cf02e918c3cb960514f2e55464864f24daa2`（ART-P06-1369 v2）
  - `analysis/function_reports/FUNC-0xe65820/analysis.md` = `ecd1f26bff0e653db73febdcf102ac229c4134eee6cdb8eefa074331b2cd11e0`（ART-P06-158 v3）
- 整改形态沿 whitelist erratum 轮（558a88a）先例：修复 + 测试面重锚 + 防同错互证双向实证 + 全门禁重跑 + 登记六面同步。

## 1. 外审四要求逐条回应

| # | 外审要求（6272f5f 波简报 §7/§10 及外审不通过意见） | 本轮回应 | 落点 |
|---|---|---|---|
| 1 | P1：appInfo tag 改回 ELF appId/externalId/appName；补原始键名正向绑定+错误键名负向绑定测试 | 三 tag 逐字翻正（§2.1）；TestResolveAppMetadataTagBinding 四路断言（正向全绑定/部分键回退/负向不绑定/缺键五路回退） | middleware_handlers.go（0225 v5）+ middleware_handlers_test.go（0226 v4） |
| 2 | P1：MMATS 对照 ELF 0x10a1320 九项 omitempty 逐一核对补齐；补零值字段省略测试 | 本轮独立直读九项全清单，补齐恰缺的 7 项；**MMApiTotalCost 亲读确认不属九项，保持无 omitempty**（防反向过度整改）；TestUpdateLogTraceOmitEmpty 零值/满字段双面 | middle_update_log.go（0231 v2）+ middleware_w12_test.go（0237 v3） |
| 3 | P2：toolChoiceStruct 基于 ELF 类型元数据+真实使用点裁决两类型是否不同源、原始使用点对应哪个；不得以"匹配结果相同"或"指针行为验证"代替类型等式语义核验；倾向 A 案按证据定夺，测试改值语义 | A 案成立并落地：三源裁决（类型元数据 kind=25 值形 + 使用点 descriptor 等式直证 + asm 指令级交叉证）确认 0xfe7300 与 openai_model_entity.ToolStruct 为不同源类型、使用点对应 32B 值形本型（§2.3）；w51 值语义重锚+Sizeof/Offset 钉扎，指针语义用例作废 | middleware_handlers.go（0225 v5）+ middle_typeeq_w51_test.go（0275 v2） |
| 4 | MOD-011 COMPLETED 判定重估：已知类型偏差整改+门禁全绿后重下判定依据 | 判定依据四条重下于 MT（§5）；整改后字节面无误收官 | module_tasks.csv MOD-011 注记 |
| 5 | 约束面：ISSUE-P07-010 保持 OPEN；不改 11 个 .eq 汇编分析成果；门禁照旧；登记随轮如实更新 | 全部满足：issue_tracker 零改动；.eq 分析零触碰（仅 ea2a20 锚描述注记随实态更新）；门禁口径与收口波一致（§4）；登记面 REG 8 bump+P02-002 v77+036 v157+MT/BT/SH/CK/MF | 全轮 |

## 2. 三面取证链（本轮独立 ELF 亲读，非转抄收口波/goresym 记录）

解码方法（三面共用）：非 PIE 二进制 structField.name/.typ 存**绝对 VA**（`u64` 直读），structField 24B 步长 {name, typ, offset}，structType 头 +0x38 fields.ptr/+0x40 len；rtyp 自身名 str@+40（i32）以 **name 基=0xeab000（.rodata 起始）** 解析 `[flag][varint len][name][varint pkg][varint tag]`；字段形态以字段 typ VA 处 kind 字节（@+23 & 0x1f）判 25=struct（值形）/22=ptr。

### 2.1 appInfo tag 族（FUNC-0xe44160）

ELF structType desc **0x10096a0** 直读（48B，middleware.appInfo）：

| 偏移 | 字段 | json tag（ELF 亲读） | 交付面整改前 | 整改后 |
|---|---|---|---|---|
| +0x00 | AppId | `json:"appId"` | `app_id` ❌ | `appId` ✓ |
| +0x10 | ExternalId | `json:"externalId"` | `external_id` ❌ | `externalId` ✓ |
| +0x20 | AppName | `json:"appName"` | `app_name` ❌ | `appName` ✓ |

行为面 erratum 机理：`json.Unmarshal(缓存值, &appInfo{})` 键名不匹配→三字段解析落空→AppId 回退 rawApp、ExternalId/AppName 丢失。测试重锚四路：`{"appId":"appA","externalId":"ext1","appName":"名称A"}` 全绑定（app=appA 覆盖 rawApp）；部分键（缺 appId）→ app=rawApp、ext/name 仍绑定；负向旧 `app_id` 族键名→三字段全不绑定（旧实现与旧 tag 同错互证时本用例会假绿，翻正后即为判别用例）；键缺失→(rawApp,"","") 五路回退之一。

### 2.2 multiModelApiTraceStruct omitempty 族（FUNC-0xea0920）

ELF structType desc **0x10a1320** 直读（168B/13 字段，middleware.MultiModelApiTraceStruct），**omitempty 恰九项**：

| 偏移 | 字段 | tag（ELF 亲读） | omitempty | 整改前交付面 |
|---|---|---|---|---|
| +0x00 | LogScene | log_scene | 无 | ✓ |
| +0x10 | RequestId | request_id | 无 | ✓ |
| +0x20 | ApiKey | api_key | 无 | ✓ |
| +0x30 | ApiUser | api_user,**omitempty** | 有 | ❌缺 |
| +0x40 | Qid | qid,omitempty | 有 | ✓ |
| +0x50 | Mid | mid,omitempty | 有 | ✓ |
| +0x60 | MMApiTextSensiCost | mm_api_text_sensi_cost,**omitempty** | 有 | ❌缺 |
| +0x68 | MMApiImgSensiCost | mm_api_img_sensi_cost,**omitempty** | 有 | ❌缺 |
| +0x70 | MMApiModelCost | mm_api_model_cost,**omitempty** | 有 | ❌缺 |
| +0x78 | MMApiS3Cost | mm_api_s3_cost,**omitempty** | 有 | ❌缺 |
| +0x80 | **MMApiTotalCost** | mm_api_total_cost | **无** | ✓（保持无——亲读不在九项，盲补即新缺陷） |
| +0x88 | MMApiModelName | mm_api_model_name,**omitempty** | 有 | ❌缺 |
| +0x98 | MMApiKeyName | mm_api_key_name,**omitempty** | 有 | ❌缺 |

行为面 erratum 机理：零值 trace 结构 Marshal 多打 7 个零值键（image_and_audio_api 打点 JSON 载荷形态漂移）。测试重锚：零值结构 Marshal 后仅 `log_scene/request_id/api_key/mm_api_total_cost` 四键在场（无 omitempty 的恒在场集逐键核对）；满字段结构 13 键全在场。

### 2.3 toolChoiceStruct 值/指针形态裁决（FUNC-0xe65820，A 案）

**裁决=A 案（翻值形）**，三源证据链（类型等式语义核验，非"匹配结果相同"推定）：

1. **类型元数据**：ELF structType desc **0xfe7300** 直读 = `middleware.ToolStruct` 32B {Type string `json:"type"` @+0x00；Function `json:"function"` @+0x10，字段 typ=**0xfb60e0**，其 kind 字节=**25（struct）**=匿名 `struct { Name string "json:\"name\"" }` 16B **值形嵌套**（0xfb60e0 自身直读：size=0x10，单字段 Name tag=`json:"name"`）。元数据层面即值形（kind 25 而非 22），字段名前缀解析为 `*middleware.ToolStruct`/`*struct { Name string "json:\"name\"" }`（ptr-to-this 命名形态）。
2. **使用点 descriptor 等式直证**：checkFunctionParamExist `0xe6583a LEA RAX,[0xfe7300]` + `0xe65841 CALL runtime.newobject`——函数实例化的正是该 32B 值形 descriptor（newobject 分配尺寸即 desc.size=0x20）。
3. **asm 指令级交叉证**：比较循环对 toolStu 侧 `[RDX+0x18]`（0xe65961 嵌套 Name len）/`[RDX+0x10]`（0xe65978 Name ptr）**直读嵌套串头，无 Function 指针解引用**；Tools 侧经 `R9=[RSP+0x70]`（元素+0x10 Function 指针）解引用取 FunctionStruct.Name——两侧形态在指令层面可分。

**两类型不同源确认**：0xfe7300（32B/2 字段/值形嵌套）vs openai_model_entity.ToolStruct（48B/5 字段/Function *FunctionStruct @+0x10，含 WebSearch/Retrieval/Browser 指针位）——尺寸/字段数/形态全异，非同型。原始使用点对应 0xfe7300 本型（交付面 toolChoiceStruct 即其重建锚）。

**落地与测试重锚**：`Function` 翻值形（`toolStu.Function != nil` 守卫随形态消失）；Tools 侧 `t.Function != nil` 守卫保持交付面原样（属 w50 冻结外审行为面，见 §6 披露一）。w51 重锚（0275 v2）：新增 TestTypeEqToolChoiceLayout（Sizeof=32/Offsetof Function=0x10 对 desc 0xfe7300 直等钉扎）；TestTypeEqToolChoiceFields 改值语义——两独立构造同内容值相等（160B eq 双串 len 直比+memequal 的语义化）、嵌套 Name 改写即不等、零值（ToolChoice 缺 function 键→值形零串）与满值不等、map 等值键往返；原"同名异指针不等/共享指针改 Name 仍等"指针语义用例作废。

## 3. 防假绿三轮 FAIL 实证（harness=b44r2 主仓全新拷贝+go-lego-stub replace，改动文件与交付字节 cmp 一致）

| # | 临时翻回旧面 | 新测试真实输出（FAIL 记录） | 判别力结论 |
|---|---|---|---|
| 1 | appInfo tag 翻回 app_id 族 | `--- FAIL: TestResolveAppMetadataTagBinding`：`positive binding: got ("app-pos","",""), want (appA,ext1,名称A)` | 正向绑定假红，且失败形态恰为 erratum 预言（AppId 回退 rawApp+外键/应用名丢名） |
| 2 | 撤销 7 项 omitempty | `--- FAIL: TestUpdateLogTraceOmitEmpty`：`zero value emitted "mm_api_s3_cost" / "mm_api_key_name" / "mm_api_img_sensi_cost" / "mm_api_model_cost" / "mm_api_model_name" ...` | 零值多打假红（正是 trace 日志载荷漂移 erratum） |
| 3 | toolChoiceFunction 翻回指针形+恢复旧守卫 | `--- FAIL: TestTypeEqToolChoiceLayout`：`toolChoiceStruct size = 24, want 32` | 布局钉扎判别形态等式（指针形 24B vs 值形 32B） |

三轮 FAIL 后 sha256 字节一致恢复（`sha256sum -c` OK），终字节复跑见 §4。

## 4. 终字节门禁复跑口径（真实执行，go1.24.9）

- **-race 阶梯**：`go test ./internal/router/middleware/ -count=1/2/3/8 -race` ok **6.743s/12.558s/18.090s/46.779s**（执行于与最终字节 sha256 恒等的字节面，见 §3 恢复证明）。
- **终字节复跑**：plain `ok 5.585s`（首轮）/ 恢复后终字节再确认 plain `ok 5.583s` + `-race -count=1` `ok 6.802s`。
- **internal 全树**：`go test ./internal/... -count=1 -race` 51 包 **32 ok / 19 no-test / 0 FAIL**。
- **vet**：`go vet ./internal/router/middleware/... ./internal/web/service/chat_service/` clean（rc=0）。
- **gofmt**：五改动文件+全 middleware 包 `gofmt -l` 空。
- **§12 凭据面**：新增记录文本+改动文件扫描零命中（middleware_w12_test.go 既有 5 处函数名形状串按冻结面先例 extra_exclude 披露，本轮新增 43 行块独立扫描零命中，见 §6 披露三）。
- **登记面**：VAL-P06-003 `--json-out` 快照重生成 **PASS（4166 行 0 drift/0 missing/0 dup）** + `--self-test` PASS（负场景 gate FAIL 拒收正确）+ 终 bare gate **PASS（4166/4166 全检）**。
- 再生锚一致性：toolChoiceStruct 翻值形后交付面 32B 与原始 ToolStruct·1 eq 的 32B 布局同构（w51 布局钉扎在册；收口波 §3.1 的 cmp/call 语义集比对口径不变，值形再生即原披露的指针形 96B 闭合）。

## 5. MOD-011 COMPLETED 判定重下（四依据，MT 注记已落账）

1. **函数面**：269/269 业务函数全 R06 + 11 GENERATED 收口全 R06 = 280/280 不变；三处 GENERATED 再生锚（appInfo/MMATS/toolChoiceStruct）类型形状经本轮翻正后**与 ELF 类型元数据一致**。
2. **无 panic 墓碑**：35/35 占位已退役（0260 v4 零函数墓碑），包内 panic 桩零在册——不变。
3. **门禁终字节全绿**：§4 全口径（-race 四档阶梯+终字节复跑+internal 全树+vet/gofmt+§12 零命中），且三轮防假绿 FAIL 实证后字节一致恢复。
4. **登记自洽**：REG 4166 行（8 bump+P02-002 v77+036 v157）、VAL-P06-003 PASS+终 bare gate 全检 PASS、FP 280 行状态一致、BT/SH/CK/MF 六面同步；R07 全模块构建留 P09（DEP-082 边界口径维持）。

整改前状态如实记录：收口波 COMPLETED 判定下于 tag 族偏差披露未整改时点，外审不通过；本轮整改闭合后判定重下，偏差期间 COMPLETED 视为不成立的口径与外审意见一致。

## 6. 披露清单

1. **t.Function 原始 asm 无 nil 检查（FP/P10 对账披露，本轮不改）**：原始比较循环对 Tools 侧元素 Function 指针无 nil 检查直接解引用（0xe6595d `MOV RCX,[R9+0x8]`，R9=元素+0x10）——原始面 type="function" 而 function 键缺省的 Tools 元素将 panic。交付面自 w50 轮起带 `t.Function != nil` 冻结外审守卫（skip→不命中→false），该行为面差异**非本轮整改范围**，保持交付面原样；已记 FP FUNC-0xe65820 注记与报告面裁决节，P10 行为对账时按 asm 保真原则复核。
2. **w51 指针语义用例作废**：收口波 w51 的"同名异指针不等/共享指针改 Name 仍等"双语义钉扎随 A 案落地作废，测试改值语义（§2.3）——收口波 §3.3/§4 的指针形披露至此闭合，非新增缺口。
3. **§12 扫描既有命中披露**：middleware_w12_test.go 全文件扫描命中 5 处既有良性形状串（TestW12WhitelistForEvaluate/TestW12ModelRedirectForEvaluate/TestW12SlidingWindowLimiter/checkApikeyLimitForImagesV2/TestW12CheckApikeyLimitForImagesV2，函数名形状类，0237 v2 登记时在案）；本轮新增 43 行块独立扫描零命中；其余四改动文件+三报告面全文件零命中。
4. **零改动面**：11 个 .eq 函数汇编分析成果零触碰（.eq.ToolStruct·1 形状裁决 160B/32B 值形不变，仅 FP ea2a20 锚描述注记随交付实态更新）；issue_tracker 零改动（ISSUE-P07-010 保持 OPEN）；冻结外审行为面（w50 守卫面）零触碰。
5. **工具链口径**：门禁与再生 go1.24.9 vs 原始 go1.21.5（收口波同口径）；测试断言面不依赖工具链差异面。

## 7. 登记面（随轮已落账，供对账）

REG 8 bump：0225 v5/0231 v2/0226 v4/0237 v3/0275 v2（源码+测试五文件重钉）+ P06-141 v3/P06-1369 v2/P06-158 v3（三报告面 append-only 勘误/裁决节，正文零改动）；P02-002 v77（FP 四行翻已修复：e44160/ea0920/e65820 + ea2a20 再生锚翻值形注记）；036 v157（快照 4166 行，snapshot_gate 全字段校验，bare gate PASS+self-test PASS+终 bare gate 4166/4166）；MT MOD-011 COMPLETED 判定重下注记；BT P07-B44 R2 整改波注记；SH S-20261215-001 行；CK（last_session=S-20261215-001，plan 重写）；MF 尾注段。本简报为纯文档轮，登记面随下一实质轮次合并登记（0255 先例）。

## 8. 范围声明与复核焦点

- 本轮 diff 面：3 处类型定义翻正+3 个新测试（-count 面）+w51 一节重写+三报告面 append-only 节+纯登记状态；无新增函数，无冻结面触碰。
- **请外审重点复核（5 项）**：
  1. §2 三面取证链的独立性与充分性（name 基 0xeab000 解码法、kind=25 值形判据、使用点 descriptor 直证是否满足"类型等式语义核验"标准——即是否已排除"匹配结果相同/指针行为验证"替代路径）；
  2. §2.2 MMApiTotalCost 保持无 omitempty 的反向裁决（九项清单是否完整，有无第五处应改未改）；
  3. §3 防假绿三轮 FAIL 实证与 §4 终字节复跑口径（-race 阶梯执行于 sha256 恒等字节面+终字节 count=1 再确认的合并口径是否可接受）；
  4. §5 COMPLETED 判定重下四依据（整改后字节面无误收官是否成立；R07 留 P09 口径下判据完备性）；
  5. §6 披露一分级（原始 asm 无 nil 检查的 panic 行为差异留 P10 对账是否可接受，或需本轮随改——改则违冻结面不动约束，请明示取舍）。

---

## 增补节：t.Function 守卫还原裁决轮（S-20261215-002，提交 cdf1601）

外审复核焦点第 5 项（§6 披露一：原始 asm 无 nil 检查的行为差异留 P10 对账或本轮随改）由**业主裁决**：删 `checkFunctionParamExist` 的 `t.Function != nil` 守卫，忠实还原原始行为——不保留防御分支。本轮即该裁决落地，随附本节记录。

### A.1 还原内容与语义

- **源码**（middleware_handlers.go，ART-P07-0225 v6，sha256 `90fc895042c456798515dec80be2f35fff9e33c88ff5283314d5722bfca82dd3`）：比较条件 `t.Type == "function" && t.Function != nil && t.Function.Name == toolStu.Function.Name` → `t.Type == "function" && t.Function.Name == toolStu.Function.Name`。短路序与原始 asm 一致：0xe65946/0xe6594c Type len+内容检查先行（Type≠"function" 不求值 Function，不 panic），0xe6595d 对 Function==nil 直接解引用 `[R9+0x8]` panic——**type="function" 且 Function==nil 的请求载荷沿原始二进制行为 panic**，panic 传播面随原始保真（P10 集成验证时按生产框架复核上游恢复语义）。
- **测试**（middleware_handlers_test.go，ART-P07-0226 v5，sha256 `328d3c3f9075f43c4b7ef94228c8f53aac68270674b087098010dab377b02e4a`）：TestCheckFunctionParamExistNilFunctionPanics——nil Function 输入断言 panic（recover()==nil 即 Fatal），同名命中 true/异名不命中 false 正负对照（防仅测 panic 路径的假覆盖）。
- **防假绿实证**：harness 内临时加回守卫——panic 断言变红（`type=function with nil Function must panic (original asm 0xe6595d deref semantics, owner-adjudicated)`），FAIL 记录后 sha256 字节一致恢复。
- **同面转录勘误**：源码注释会话 id 笔误 S-20261214-011→S-20261215-001（五文件，实现/断言体零改动；0231 v3/0237 v4/0275 v3 随行重钉）。

### A.2 披露翻转与判定重下

- §6 披露一『交付面 t.Function != nil 冻结外审守卫保持不改，P10 行为对账可复核』**按裁决翻转为已还原**：FP FUNC-0xe65820 注记翻转、报告面 FUNC-0xe65820/analysis.md append-only 勘误（二次）节（ART-P06-158 v4，sha256 `8cd7b3a708bae73b31a51812028662df3496c75b023dbfae1ca1d660fb9cb716`）；§2.3 的『Tools 侧守卫保持』表述同样由本节取代。
- MOD-011 COMPLETED 判定依据按还原后口径重下（MT 注记）：280/280 全 R06（e65820 行为面从守卫偏差面翻为原始保真面）；零 panic 墓碑口径不变（函数内 panic=原始行为保真，非占位墓碑）；门禁终字节全绿；登记自洽（REG 7 bump+P02-002 v78+036 v158，VAL-P06-003 PASS 4166 行+self-test PASS+终 bare gate 4166/4166 全检）。

### A.3 终字节门禁（真实执行，harness=b44r2）

- middleware plain `ok 5.599s`；`-race count=1/2/3/8` ok **6.870s/12.646s/18.253s/47.027s**（本轮阶梯直接执行于最终字节，无恒等字节面换算环节）。
- internal 全树 `-race -count=1`：51 包 **32 ok / 19 no-test / 0 FAIL**；scoped vet rc=0；gofmt clean；§12 零命中（w12 既有形状串白名单不变）。

### A.4 增补节范围声明

本节为纯文档增补（0255 先例，登记随下一实质轮次合并）；ISSUE-P07-010 保持 OPEN 零改动；11 个 .eq 汇编分析成果零触碰；提审字节=main@cdf1601（本节文件所在提交为其后的简报增补提交）。
