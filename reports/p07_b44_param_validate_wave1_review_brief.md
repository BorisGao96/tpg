# P07-B44 param_validate 第一波交付外审提审简报（d800414）

- 提审对象：`main@d800414`（已推送远端，origin/main 同步；工作树 clean）
- 基线：`562b679`（B44 波4 外审整改，已通过外审/业主放行）
- 提审日期：2026-12-14
- 交付面文件（sha256，审查字节对账锚点）：
  - `reconstruction/app/internal/router/middleware/middle_param_validate.go` = `3d97e4244302d47aede4ca91385fefcf864d19883784b0876e424d3c5f791342`（73 函数装配面 R06）
  - `reconstruction/app/internal/router/middleware/middle_param_validate_cores_w2.go` = `bcb489cd7c75ae4448f9bc613b13b8f4049a750ce2d8cc6187caf5c7f276c91d`（35 核心受控占位面，R01 不变）
  - `reconstruction/app/internal/router/middleware/middle_param_validate_w47_test.go` = `97159e6f181987e10caefa58262870b234a1abfdde526cbcf720183f7e1b7482`（W47 接线测试）
- 登记会话：S-20261214-005（REG +3 行 0259..0261；MT 224/269；快照 v150@4152 行）

## 1. 范围（73 函数；P06 报告位 `analysis/function_reports/FUNC-0x…/`；源位=middle_param_validate.go DWARF 行号）

本轮为 param_validate 118 族的第一波（小函数先行）：装配面 wrapper/func1 全量落码；
check 核心为第二波范围，以受控占位面承载（§4.1）。

### 1.1 36 wrapper（全部闭包工厂型，逐指令同构）

36 件 wrapper 均为 `*struct{F uintptr; X0 *middleware}`（型 0xfd86e0）newobject +
func1 槽 + m 捕获写屏障，**26 指令逐指令同构**（程序化复核：归一化指令序列仅分支目标
VA 与 func1 LEA 目标不同，坐标逐件在案）。VA 对（wrapper/func1，func1 指令数，DWARF 源位）：

| wrapper | func1 | func1 指令数 | 源位（wrapper/func1） | check 核心（func1 CALL 目标，占位面） |
|---|---|---|---|---|
| 0xe5f0a0 NoFilter | 0xe5f120 | 127 | :58/:59 | 0xe60be0（1571 指令/6688B） |
| 0xe5f360 Evaluate | 0xe5f3e0 | **117** | :75/:76 | 0xe63400（999/4192B） |
| 0xe62600 OpenaiImagesGenerations | 0xe62680 | 127 | :347/:348 | 0xe628c0（688/2880B） |
| 0xe65ea0 Images | 0xe65f20 | 127 | :876/:877 | 0xe66200（862/3680B） |
| 0xe66160 Files | 0xe661e0 | **1**（纯 RET） | :893/:907 | 无（空实现） |
| 0xe67320 StyleTransfer | 0xe673a0 | 127 | :1043/:1044 | 0xe675e0（983/4256B） |
| 0xe68680 Doodle | 0xe68700 | 127 | :1167/:1168 | 0xe6a780（966/4128B） |
| 0xe68940 PanoramaGen | 0xe689c0 | 127 | :1184/:1185 | 0xe6b7a0（891/3808B） |
| 0xe68c00 BoxTextGen | 0xe68c80 | 127 | :1201/:1202 | 0xe6c680（936/4000B） |
| 0xe68ec0 Document | 0xe68f40 | 127 | :1218/:1219 | 0xe6d620（844/3616B） |
| 0xe69180 IDPicture | 0xe69200 | 127 | :1235/:1236 | 0xe6e440（829/3584B） |
| 0xe69440 AdsPicture | 0xe694c0 | 127 | :1252/:1253 | 0xe6f240（907/3904B） |
| 0xe69700 SR | 0xe69780 | 127 | :1269/:1270 | 0xe70180（823/3552B） |
| 0xe699c0 InPaint | 0xe69a40 | 127 | :1286/:1287 | 0xe70f60（892/3840B） |
| 0xe69c80 Infer | 0xe69d00 | 127 | :1303/:1304 | 0xe71e60（823/3552B） |
| 0xe69f40 ExtractImageFeature | 0xe69fc0 | 127 | :1320/:1321 | 0xe72c40（558/2400B） |
| 0xe6a200 SamClickMatting | 0xe6a280 | 127 | :1337/:1338 | 0xe735a0（891/3840B） |
| 0xe6a4c0 SamAutoMask | 0xe6a540 | 127 | :1354/:1355 | 0xe744a0（635/2752B） |
| 0xe7a500 AudioSpeech | 0xe7a580 | 127 | :2819/:2820 | 0xe7a7c0（826/3552B） |
| 0xe7c140 Moderations | 0xe7c1c0 | **169**（+func1.1 0xe7c4a0，48 指令/256B） | :3204/:3205（func1.1 :3207） | 0xe7c5a0（737/3072B） |
| 0xe7d1a0 ChangeBg | 0xe7d220 | 127 | :3311/:3312 | 0xe74f60（843/3616B） |
| 0xe7d460 Color | 0xe7d4e0 | 127 | :3328/:3329 | 0xe75d80（963/4160B） |
| 0xe7d720 Ocr | 0xe7d7a0 | 127 | :3345/:3346 | 0xe76dc0（783/3392B） |
| 0xe7d9e0 AutoRmWatermark | 0xe7da60 | 127 | :3362/:3363 | 0xe77b00（783/3392B） |
| 0xe7dca0 OcrTable | 0xe7dd20 | 127 | :3379/:3380 | 0xe78840（875/3776B） |
| 0xe7df60 SimpleDraw | 0xe7dfe0 | 127 | :3396/:3397 | 0xe79700（831/3584B） |
| 0xe7e220 CreateAssistant | 0xe7e2a0 | 127 | :3413/:3414 | 0xe7e4e0（668/2816B） |
| 0xe7fb60 ListAssistants | 0xe7fbe0 | 127 | :3529/:3530 | 0xe7fe20（507/2176B） |
| 0xe806a0 ModifyAssistant | 0xe80720 | 127 | :3586/:3587 | 0xe80960（675/2848B） |
| 0xe81b20 CreateThread | 0xe81ba0 | 127 | :3697/:3698 | 0xe81de0（441/1920B） |
| 0xe82560 CreateMessage | 0xe825e0 | 127 | :3754/:3755 | 0xe82820（414/1792B） |
| 0xe82f20 ListMessages | 0xe82fa0 | 127 | :3803/:3804 | 0xe831e0（528/2272B） |
| 0xe83ac0 CreateRun | 0xe83b40 | 127 | :3860/:3861 | 0xe83d80（715/3008B） |
| 0xe84ec0 CreateThreadAndRun | 0xe84f40 | 127 | :3950/:3951 | 0xe85180（696/2944B） |
| 0xe86080 ListRuns | 0xe86100 | 127 | :4044/:4045 | 0xe86340（507/2176B） |
| 0xe86bc0 ProxyModelPermission | 0xe86c40 | 127 | :4101/:4102 | 0xe86e80 checkProxyModelPermission（281/1152B） |

（指令数口径：`objdump -d` 区间非 int3 逐行计数（含 morestack 尾块）；与 P06 报告口径
可能有 ±个位数差，逐件以 disassembly.asm 为裁决面。）

### 1.2 33 件标准 func1 同族模板

```
check 核心(c) (int,int,string)          ← CALL 目标=各 wrapper 行核心 VA（rel32 自证）
→ 放行门 CMP $0xc8,RAX; JE 返回           ← httpCode==200 直通
→ writeJSONContentType（itab fun[45]@+0x168 → ResponseWriter、fun[5]@+0x28 → Header()、
  CanonicalMIMEHeaderKey("Content-Type" 12B) 内联 map 直写、"application/json; charset=utf-8" 31B）
→ notStreamErrRes（strconv.FormatInt(errCode,10) + codeText mapaccess1_fast64@0x2262398
  + concatstring3(text, ":"@1B, reason)）
→ AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Code,Message})（convT 型 0xfc75a0）
```

**同构复核记录（程序化）**：33 件 func1 归一化指令序列（立即数/地址/符号归一后）逐一
diff——差异**仅为** ①CALL 核心目标 VA ②分支目标 VA（各函数局部）。逐件 127 指令。
复核脚本口径与输出已留痕（本简报 §1.1 表指令数列同源）。

### 1.3 例外三件（逐件实锚）

| 件 | VA/指令数 | 实锚依据 |
|---|---|---|
| Evaluate.func1 | 0xe5f3e0 / 117 | 放行门取 **errCode==0**（TEST RBX，非 httpCode 位，0xe5f420）；200 硬编码（MOV $0xc8，0xe5f598）包裹 OpenaiForEvaluateResponse{Status:"failed" 6B@0x10f2500, Reason: code.Text+":"+reason}（duffzero 88B、convT 型 0x1056140；与波4 已外审 freqLimitForEvaluateBody 同构） |
| Moderations.func1 | 0xe7c1c0 / 169 | 标准模板 + time.Now（0xe7c4e1 区段前置）+ open-coded defer func1.1（两出口均执行）；func1.1=0xe7c4a0/48 指令：LatencyLog CALL 0xcf9c60，Api="ParamValidate" 13B@0x10faf4b、Module="moderations_api" 15B@0x10fce10（ELF .rodata 直读；与波4 FreqLimitForModerations 同标签=源码级复用痕迹，坐标实证） |
| Files.func1 | 0xe661e0 / 1 | 纯 RET 空实现（路由占位语义=恒放行零校验）；wrapper 仍为 0xfd86e0 newobject+m 写屏障（捕获直证），源级 `_ = m` 承载 |

## 2. 汇编对照依据（asm-first）

- 逐函数对照 P06 报告 `analysis/function_reports/FUNC-0x…/{pseudocode_ghidra.c,analysis.md,disassembly.asm}`（E2 证据）；本轮全部装配面结论以 asm 清单逐行读为准。
- ELF 字面量程序化直读（original/app，VA→.rodata 段映射读取器）：`Content-Type` 12B、`application/json; charset=utf-8` 31B（0x111230e）、`:` 1B、`failed` 6B@0x10f2500、`ParamValidate` 13B@0x10faf4b、`moderations_api` 15B@0x10fce10。
- 结构面探查（goresym_app_full.json + Ghidra DWARF 型名，双源）：见 §4.2。

## 3. 模板首例验证与放量记录（同族模板纪律）

1. **首例**：Evaluate 对（0xe5f360/0xe5f3e0，例外件）+ Images 对（0xe65ea0/0xe65f20，标准模板件）先行 asm 精读落形（对应 §1.2 骨架与 §1.3 例外锚），与波4 已交付同构件（paramValidateBody/rejectWithEnvelope/freqLimitForEvaluateBody/freqLimitForModerations 三元组）交叉比对确认模板语义一致后，再放量其余 32 件标准对。
2. **放量形态**：33 件标准 func1 直接生成同族 Go 形态（无泛型抽象——本轮模板差异仅核心目标 VA，以逐件独立小函数承载，源级等价于原文件逐件独立形态）；放量后以 §1.2 归一化同构复核全量回验（33/33 仅目标 VA 差异）。
3. **36 wrapper 同构复核**：归一化指令序列逐一 diff，差异仅 func1 LEA 目标 VA（36/36 通过；26 指令逐件相符）。

## 4. 本轮新披露（请外审重点复核）

1. **35 check 核心受控占位面**（middle_param_validate_cores_w2.go，0260）：第二波范围（字节 1152B..6688B 升序；`panic("controlled placeholder FUNC-0x… …: core pending wave2")`）——按 AGENTS 受控占位纪律拒绝伪造行为，R01 状态不变（第二波 asm-first 恢复后翻转）。占位 panic 消息携带 FUNC id，供 W47 接线断言逐件对位。**披露**：这是 middleware 包生产面首次出现受控占位（既往交付轮「生产无 panic 桩」的核对结论为本波前面各波的时点描述，非冻结不变量）；占位面为独立文件、逐件登记 VA/字节数/DWARF 源位，不可达语义=调用即 panic（经 mux 无 recover 直达测试 recover）。信封/放行门**行为断言随第二波核心落码补齐**（占位 panic 先于信封段，本轮不可达——W47 仅断言装配面接线，如实披露）。
2. **结构面双源核对记录**（ModerationsParam 教训吸取，编辑前完成）：
   - 信封型 0xfc75a0 = `openai_model_entity.OpenaiNotStreamErrorResponse`：GoReSym `Types` VA 0xfc75a0（Struct）直证 + Ghidra DWARF 型名直证（两源独立）；字段面为已外审冻结件，本轮零改动。
   - 信封型 0x1056140 = `OpenaiForEvaluateResponse`：Ghidra DWARF 型名直证（Evaluate.func1 convT/Abort 双点位）+ 波4 外审已冻结 88B 布局（Status@+0x38/Reason@+0x48）与本族 func1 asm 槽位（0xa8/0xb8 @RSP 栈帧）逐槽吻合。
   - **本轮零 JSON tag 新定、零参数结构面新落码**（func1 不做 bind；bind 在核心内，属第二波）。
3. **Files.func1 空实现**：32B 纯 RET（asm 唯一事实）；源级以空 body + `_ = m`（捕获直证：wrapper newobject 闭包 + m 写屏障，非静态 funcval）承载。语义=该路由恒放行零校验。
4. **Moderations func1.1 标签复用**：Api="ParamValidate"/Module="moderations_api"——本链非 moderations 路由仍打 moderations_api 标签，与波4 FreqLimitForModerations（Proxy/Moderations 链互打）同形，判源码级复用痕迹（LatencyLog 槽位形态按波4 已外审 LatencyRecord 承载）。
5. **W46 reject 窗口边界时序抖动披露**：全树 `go test -race ./internal/...` 首跑出现 1 次 `TestW46ImagesPairsTemplate/text2img|samAutoMask/reject` 失败（拒绝路 200 放行，判分钟窗键边界穿越）；复跑 ×2 全绿、包内 -race count=1/2/3/8（含 count=8 45.9s）全绿。属波4 测试面既有时间敏感性（W46 用真实时钟分钟窗），非本轮引入（本轮对 freq 族生产面零字节改动；失败用例不在本轮新增测试内）。如外审定谳需整形（固定时钟注入），随第二波测试面处理。
6. **指令数口径**：见 §1.1 表下注（objdump 区间非 int3 计数；与 P06 报告口径差以 disassembly.asm 裁决）。
7. ISSUE-P07-010 保持 OPEN：本轮零生产同步机制新增。

## 5. 验证证据（真实执行，harness=~/tpg-harness/w44-base，go-lego-stub replace）

- `go vet ./internal/router/middleware/`：clean（log.go:193 lock-copy 为既有基线，HEAD 前即存在）
- `gofmt -l`（middleware 包）：clean
- `go test -count=1 ./internal/router/middleware/`：ok 5.5s（含新增 W47：36 wrapper 表驱动逐件——handler 非空 + 真实 stub mux dispatch 后 recover 占位 panic 并断言消息内 FUNC id 与目标核心逐件对位；Files 恒放行 body 透传断言；Moderations defer 接线随件）
- `go test -race -count=1/2/3/8 ./internal/router/middleware/`：全 ok（count=8 45.9s）
- `go test -race -count=1 ./internal/...`：50 包 = 32 ok / 18 no-test / **0 FAIL**（W46 首跑抖动见 §4.5，复跑 ×2 全绿）
- 新文本 §12 凭据扫描：0 命中（新增字面量均为信封文案/键名/标签 ELF 转录）
- 登记后最终字节复跑（收口门禁声明以最终字节为准）：REG 4152 行 bare gate VAL-P06-003 PASS（0 drift/missing/dup）+ 验证器 self-test PASS

## 6. 登记面（随轮已落账，供对账）

- REG +3：ART-P07-0259（装配面 73 函数载体）/ ART-P07-0260（核心占位面）/ ART-P07-0261（W47 测试）
- ART-P02-002 v70（FP 73 行 R01→R06 + 3 条承继注记：Files 空实现/Evaluate 门位/Moderations func1.1 标签）
- ART-P06-036 v150（快照重生成 4152 行，snapshot_gate 全字段校验）
- MT MOD-011 151→224；BT/SH/CK/MF 同步（CK：S-20261214-005 / P07-B44-W7）
- FP 残量 param_validate 45 = 35 checkParamFor/checkProxy 核心（有占位面）+ 10 checkParamRange 叶/中继件（576B..2944B，无占位面随第二波直接落码）；另有 11 type:.eq GENERATED 等式包装函数（R00）为独立收口波

## 7. 第二波预案（待本简报外审定谳后执行）

- 35 核心 + 10 checkParamRange 叶/中继件，字节升序推进（checkProxyModelPermission 281 指令起、checkParamForNoFilter 1571 指令收尾），建议 2–3 个子波；首例核心落码后补齐对应路由的信封/放行门行为断言（W47 预留披露项）。
- 参数/结构面（各路由 Param 型 bind/tag/binding）在核心落码时按 ModerationsParam 教训执行 GoReSym Reconstructed + 偏移表 + 既有分析记录三源核对后才定 tag/binding/type。
- 随后 11 type:.eq GENERATED 收口波 + MOD-011 COMPLETED 判定。
