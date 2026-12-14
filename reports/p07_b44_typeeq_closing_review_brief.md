# P07-B44 type:.eq 收口波 + e5f600 报告同步 外审提审简报（e45b07b）

- 提审对象：`main@e45b07b`（已推送远端，origin/main 同步；工作树 clean）
- 基线：`558a88a`（B44 白名单 erratum 整改轮，已通过外审）
- 提审日期：2026-12-14
- 会话：S-20261214-010（登记：REG 4166 行 / P02-002 v76 / 036 v156 / MT MOD-011 COMPLETED / BT·SH·CK·MF 同步）
- 交付面文件（sha256，审查字节对账锚点）：
  - `reconstruction/app/internal/router/middleware/middle_typeeq_w51_test.go` = `bd64bfb191961458d63a39899f2f966b43db2a202c53eca05f07fb6db57cc09c`（ART-P07-0275）
  - `analysis/function_reports/FUNC-0xe5f600/analysis.md` = `b86fb0636458adbcdfd6917268f2290be1320ffda7a27b7c69104702dcc76330`（ART-P06-115 v3）
- 本轮实现面零触碰（已过外审冻结面不动）；唯一新增 Go 文件为测试面。

## 1. 范围（11 个 GENERATED type:.eq 等式包装函数，MOD-011 最后函数波）

收口形态=**编译器再生折叠**（沿 MOD-015 指针包装折叠先例）：源码只承载类型定义与使用点，`.eq` 函数体由编译器再生；R06 判据=再生符号在册 + cmp/call 语义集与原始函数体一致 + 等式行为测试钉扎。

| 函数（VA） | eq 体 | 类型布局（三源裁决） | desc/字段类型直读 | 原始使用点（描述符 rip 引用） | 交付再生锚 |
|---|---|---|---|---|---|
| type:.eq.middleware 0xea21a0 | 768B/159 指令 | 216B 14 字段：logger@0x0 直比 + 13 接口字段 tab 直比（快路径）+ ifaceeq 深比（data@0xd0 收尾） | 0x10a6620（size 0xd8/kind Struct） | New 0xea0667（newobject） | middleware{}（New 装配面，middleware.go:41） |
| type:.eq.MultiModelApiTraceStruct 0xea24a0 | 544B | 168B：8 串 len 直比+ptr memequal；+0x60 处 **40B 五 int 块单 memequal** | 0x10a1320（13 字段 tag 逐一在案） | UpdateLog.func1 0xea0cb6（Marshal 装箱） | multiModelApiTraceStruct（middle_update_log.go:26） |
| type:.eq.PromptTemplateParam·11 0xea26c0 | 256B | 64B {Time,Question,Location,History} 四串 | 0x103e4e0 | **无直接代码引用**——仅经 ·12 嵌套 eq CALL + 字段类型引用触发 | searchKeywordPromptTemplateParam |
| type:.eq.PromptJsonStruct·12 0xea27c0 | 128B | 80B {PromptId, PTP 四串版}；嵌套 eq CALL | 0xfe6f40 | GetSearchKeywordsResult 0xe9c07e/0xe9c095（convT+Marshal×2） | searchKeywordPromptParam |
| type:.eq.PromptJsonStruct·3 0xea2840 | 160B | 32B {PromptId, PTP{History}} 双串直比 | 0xfe6fe0 | GetIntentResult 0xe96d39 | intentPromptParam（三副本折叠单型，见 §3 披露） |
| type:.eq.PromptJsonStruct·6 0xea28e0 | 160B | 同 ·3 同构 | 0xfe7080 | GetSkillCategoryResult 0xe98119 | 同上 |
| type:.eq.PromptJsonStruct·9 0xea2980 | 160B | 同 ·3 同构 | 0xfe7120 | GetIntentResultNew 0xe9a783 | 同上 |
| type:.eq.ToolStruct·1 0xea2a20 | 160B | 32B {Type, **Function struct{Name} 值形嵌套**} | 0xfe7300（structType 直读 Function typ=0xfb60e0 struct，非指针） | checkFunctionParamExist 0xe6583a/0xe65841（newobject+Unmarshal） | toolChoiceStruct（指针形——结构 diverge，见 §3 披露） |
| type:.eq.appInfo 0xea2ac0 | 192B | 48B 三串 {AppId,ExternalId,AppName} | 0x10096a0 | resolveAppMetadata 0xe4420e（Unmarshal 装箱） | appInfo（middleware_handlers.go:494） |
| type:.eq.struct{Intent;Category} 0xea2b80 | 160B | 32B 双串；tag=意图识别/类别 | 0xfd8660 | GetIntentResult 族 newobject 0xe9701c | 同 tag 匿名结构就地构造（不落共享命名型——交付面既定形态沿袭） |
| type:.eq.[1]BatchInsertParamSegments 0xea2c20 | 192B | 48B **[1] 数组单元素内联三串比较（无循环）** | arr 0xf52220 / elem 0x100fb20 | GetIntentResultNew.func1 0xe9b91c（[1] 数组 newobject） | w51 显式数组锚（交付面切片字面量建模，JSON 行为等价） |

## 2. 三源裁决与引用点定位方法（asm-first）

1. **eq 函数体 asm 亲读**（objdump 全量 dump，11 函数 848 行逐指令）：cmp 偏移序列 + runtime 调用形态（ifaceeq/memequal）即类型布局的权威记录。
2. **ELF structType 直读**（权威字段面）：以 goresym Types VA 定位描述符；`fields@desc+0x38`（ptr/len/cap），structField 24B（name ptr/typ/offset），name 编码 flag bit1=tag 存在——11 型的字段名、json tag、偏移全部 ELF 亲读取证（非转抄）。
3. **goresym Types 表交叉**：Reconstructed 文本与 ELF 直读互证（已知一处表述歧义由 ELF 裁决：四份 PJS 描述符文本同名，嵌入的 PTP 形态以 eq 体嵌套调用与 desc 尺寸区分——0xfe6f40 size=0x50 嵌四串版，0xfe6fe0/7080/7120 size=0x20 嵌 {History} 版）。
4. **引用点定位链**（.eq 无代码 call 边的取证路径）：全镜像扫 `.eq` 地址 → 命中 .rodata 链接器合并等式指针簇（0xeae028..0xeae078，8B 步长，11+1 项连续）→ 以簇槽地址反查描述符（=槽引用 VA−0x18，equal 槽@+0x18 指向簇槽）→ objdump rip 注释 `# <descVA> <type:` 定位引用指令所属函数。11 个使用点全数落地（§1 表末列），与已交付函数一一对应，无悬空再生锚。

## 3. 再生证明与折叠披露（请外审重点复核 3.3/3.4）

### 3.1 再生证明（go1.24.9 再生 vs go1.21.5 原始，工具链版本差异如实）

- `go test -c -o` 后 `go tool nm`：11 形状再生符号**全数在册**（middleware/multiModelApiTraceStruct/searchKeywordPromptParam/searchKeywordPromptTemplateParam/intentPromptParam/appInfo/toolChoiceStruct + [1]BatchInsertParamSegments + 匿名结构）。
- disasm 归一化比对：**cmp 偏移 multiset 与 runtime call multiset 6 形状全同**——middleware 15cmp/13ifaceeq、MMATS 9cmp/9memequal、PTP4 5cmp/4memequal、intent32B 3cmp/2memequal、appInfo 4cmp/3memequal、[1]BIPS 4cmp/3memequal；eq 体尺寸全等（768/544/256/128/160/192/192B）。寄存器分配与 spill 指令数随编译器版本漂移（n_regen>n_orig），属调度噪音，非语义差异——已如实披露，不作为等同判据。

### 3.2 PJS 三副本折叠（披露一）

原始 ·3/·6/·9 为三个函数内同声明同名局部型（三份同构描述符+三份同构 eq 体，160B×3）；交付面折叠为单一命名型 intentPromptParam（再生 1 份 160B）。等式语义逐形状全同；类型身份层面的三副本未逐一复刻——如外审要求逐副本复刻（三份独立局部声明），可在整改轮展开，行为面无差。

### 3.3 toolChoiceStruct 指针形 diverge（披露二）

ELF structType 0xfe7300 直读裁决原始 ToolStruct·1 为**值形嵌套** `Function struct{Name string}`（32B，eq 两串 memequal）；已交付 toolChoiceStruct 为 `Function *struct{Name}` 指针形（B42 面沿报告落码），再生 eq 96B、`==` 比指针身份。**行为面影响**：ToolChoice 缺 function 键时指针 nil vs 值形零串——match/match 判定结果等价（w51 测试双语义钉扎：同名异指针不等+共享指针改 Name 仍等）。结构保真缺口随 §6 整改方案裁决。

### 3.4 [1]BIPS 切片建模（披露三）

原始 GetIntentResultNew.func1 以 **[1] 数组** newobject 构造（0xe9b91c）；交付面以切片字面量建模（JSON 序列化行为等价）。[1] 数组 eq 经 w51 显式 `map[[1]BatchInsertParamSegments]` 锚再生，4cmp/3memequal 全同。

## 4. w51 等式测试口径（ART-P07-0275，9 测试组全绿）

- **布局钉扎**：`unsafe.Sizeof/Offsetof` 对 ELF desc 尺寸/关键偏移直等断言（216=0xd8/168=0xa8（MMApiTextSensiCost@0x60、MMApiKeyName@0x98）/80=0x50/64=0x40/32=0x20/48=0x30/[1]=48）。
- **等式语义**：逐字段扰动表（middleware 14 字段含 logger 指针新实例/接口 nil 化逐槽；MMATS 13 字段含 40B int 块逐 int；其余各型逐字段）——扰动即不等、全同即等。
- **map 键往返**：各命名型+匿名结构+`[1]` 数组 map[键]插入/等键命中/扰键未命中——真实触发再生 eq 的运行路径。
- **toolChoice 双语义**：指针身份语义（同名异指针不等/共享指针改 Name 仍等）与值形语义分叉点显式断言（§3.3 的测试化）。

## 5. MOD-011 COMPLETED 判定四依据（MT 已翻转，随轮落账）

1. **函数面**：269/269 业务函数全 R06 + 11 GENERATED 收尾全 R06 = 包内 280/280（GENERATED 不入业务分母口径维持，沿 MOD-022/MOD-015 先例）。
2. **无 panic 墓碑**：受控占位面 35/35 已于第二波 A/B/C 全部真实现摘除；cores_w2.go 为零函数退役墓碑（0260 v4）；包内 panic 桩零在册。
3. **门禁全绿**：middleware plain 5.55s ok + `-race count=1/2/3/8` 6.75/12.51/18.07/46.62s 全 ok；internal 51 包 `-race -count=1` 32 ok/19 no-test/0 FAIL；vet clean（middleware scoped；log.go:193 lock-copy 为 P07 前既有基线）；gofmt clean；新文本 §12 凭据面零命中。
4. **登记自洽**：REG 4166 行（+ART-P07-0275）、快照 036 v156 全字段校验、裸验证器 VAL-P06-003 PASS（0 drift/0 missing/0 dup）+ self-test PASS；FP 280 行状态一致；R07 全模块构建留 P09（DEP-082 边界口径维持）。

## 6. e5f600 报告同步与坐标勘误（ART-P06-115 v3；外审整改轮要求的报告面补齐）

- **追加节**「白名单源清单裁决与纠错记录」：伪源码 `keyInfo.模型白名单` 笼统记法的字段身份裁决=`keyInfo.Data.RateLimit`（元素 `.Model`），六坐标 ELF 亲读表——0xe5fb02/0xe5fb3b/0xe5fb43 GetKeyInfo 拷贝基址三点钉扎、0xe5fc08 切片头 ptr 槽（=0x4c0+0x30=Data(+0x20)+RateLimit(+0x10)）、0xe5fc10 len 槽、0xe5fc5c 步长 0x20、0xe5fc7c 元素 Model 串头 len 装载、0xe5fca5 memequal；BasicAuthorizations 反证（[]string 16B 步长形态切片头应在 +0x68，asm 无此形态）。
- **纠错记录**：初版实现循报告笼统记法遍历 BasicAuthorizations 的错误结论与 S-20261214-008 披露→S-20261214-009（558a88a，业主定夺）翻正全程；**测试重锚**说明（keyInfoJSON 重锚+负用例 TestChatChainWhitelistSourceRateLimit+防假绿双向实证）；**报告-实现两面对应关系**（报告笼统记法=初版实现走错字段根因；本节即外审要求的两面同步）。
- **坐标勘误说明**：历史登记面（SH 行等）曾转写 `0xe7fc7c`——ELF 亲读该 VA 不在 checkParam 体（body 排他端 0xe60bcc 之外），正确坐标 **0xe5fc7c**，报告表为准。伪源码面零改动（append-only erratum 节制）。

## 7. tag 族三处勘误：证据链与拟整改方案（已交付外审冻结面，本轮零触碰，请业主/外审定夺后开批整改轮）

### 7.1 appInfo json tag 族（FUNC-0xe44160，middleware_handlers.go resolveAppMetadata）

- **证据链**：ELF structType 0x10096a0 直读三字段 tag={appId, externalId, appName} + goresym Types 双证；交付面=app_id/external_id/app_name。
- **行为面影响**：`json.Unmarshal(缓存值, &appInfo{})` 键名不匹配→三字段解析落空→app 回退 rawApp、externalId/appName 丢名（缓存值确含 appId 键时行为漂移；erratum 同 whitelist 轮分级）。
- **拟整改**：三 tag 逐字对齐 ELF 翻正为 {appId, externalId, appName}；测试面补 appId 键载荷正/负两用例（防同错互证）；回归 w12 测试面 appInfo 消费断言；全门禁重跑。

### 7.2 multiModelApiTraceStruct omitempty 族（FUNC-0xea0920，middle_update_log.go）

- **证据链**：ELF structType 0x10a1320 直读 13 字段 tag——api_user/qid/mid/mm_api_text_sensi_cost/mm_api_img_sensi_cost/mm_api_model_cost/mm_api_s3_cost/mm_api_model_name/mm_api_key_name 九项带 omitempty；交付面 7 处缺失（api_user/四 int cost/model_name/key_name；qid/mid/log_scene/request_id/api_key/total_cost 六项已符）。
- **行为面影响**：trace 日志零值字段多打（image_and_audio_api 打点 JSON 载荷形态漂移）。
- **拟整改**：7 处 tag 补 `omitempty` 对齐 ELF；测试面补零值字段省略断言；全门禁重跑。

### 7.3 toolChoiceStruct Function 指针形（FUNC-0xe65820，middleware_handlers.go）

- **证据链**：见 §3.3（ELF 0xfe7300 值形裁决 + w51 双语义钉扎）。
- **行为面影响**：match/match 判定结果等价（缺 function 键两种形态均不命中）——结构保真缺口非行为缺陷。
- **拟整改（两案提请裁决）**：A 案=翻值形 `Function struct{Name}`（与原始 ToolStruct·1 逐字段对齐，去 nil 检、再生 eq 与原始 160B 等尺寸；结构保真最优）；B 案=维持指针形（登记为同构异形披露面，w51 双语义测试即终态）。倾向 A 案。

整改轮形态沿 whitelist erratum 轮先例：修复+测试面重锚+防同错互证双向实证+全门禁重跑+登记五面同步。

## 8. 验证证据（真实执行，harness=~/tpg-harness/w2c-final，go-lego-stub replace，与仓库 HEAD 字节同步）

- middleware：`go test ./internal/router/middleware/ -count=1` ok（5.550s）；`-race -count=1/2/3/8` ok（6.751/12.507/18.070/46.624s）——w51 9 测试组在册全绿。
- internal 全树：`go test ./internal/... -race -count=1` 51 包 32 ok/19 no-test/0 FAIL。
- 再生证明：`go test -c -o /tmp/tpg_eq/mw51.test` + `go tool nm`（11 形状符号在册）+ 分段 disasm 语义集比对（§3.1 数字）。
- vet/gofmt clean；新文本 §12 零命中。

## 9. 登记面（随轮已落账，供对账）

REG +1（ART-P07-0275 测试面）+ ART-P06-115 v3（e5f600 analysis.md）+ P02-002 v76（FP 11 行 R00→R06+3 条 tag 勘误披露注记+EQ11 列位修正小账）+ 036 v156（快照 4166 行，snapshot_gate 全字段校验）；MT MOD-011 IN_PROGRESS→COMPLETED（判定依据注记）；BT/SH/CK/MF 同步；issue_tracker 零改动（ISSUE-P07-010 保持 OPEN）。

## 10. 范围声明与复核焦点

- 本轮零实现面改动；两个既有交付文件（w51 测试新增、e5f600 报告 append）之外的 diff 面=纯登记状态。
- **请外审重点复核（5 项）**：
  1. §3.1 再生等同判据口径（cmp/call 语义集+尺寸等同是否足以支撑 GENERATED 函数 R06；寄存器调度噪音的豁免是否成立）；
  2. §3.2/3.3/3.4 三项折叠/diverge 披露的分级（PJS 3→1 与 [1]BIPS 切片建模是否需逐副本/逐数组复刻，toolChoice 是否采 §7.3 A 案）；
  3. §5 COMPLETED 判定四依据的完备性（R07 留 P09 口径下 COMPLETED 是否成立）；
  4. §6 坐标勘误（0xe7fc7c→0xe5fc7c）与历史 SH 行的差异处理是否需随登记面再勘误；
  5. §7 三处 tag 勘误的证据链与整改方案分级（是否业主定夺后单开整改轮）。
