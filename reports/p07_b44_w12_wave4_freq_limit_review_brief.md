# P07-B44 W12 波4 freq_limit 族交付外审提审简报（d9d6c9f）

- 提审对象：`main@d9d6c9f`（已推送远端，origin/main 同步；工作树 clean）
- 基线：`0656c06`（B44 登记收口，已通过外审）
- 提审日期：2026-12-14
- 交付面文件（sha256，审查字节对账锚点）：
  - `reconstruction/app/internal/router/middleware/middle_freq_limit.go` = `4a58b13cf536a12ed3d2d0f137bf6ba52b3c1ab316739e2d5b695e89e39b5c4d`
  - `reconstruction/app/internal/router/middleware/middle_freq_limit_w46_test.go` = `50880bef347f455a958b2cb95199c34e5ac29908d87fde1b59deefe99dd05839`
  - `reconstruction/app/internal/router/middleware/middle_process_retrieval_w44b_test.go` = `f34370d093ac93b0f618856daf0c5ba685e1bf3d06b611d48232756c5a4b056f`（测试面竞争收口随动重钉 ART-P07-0244 v3）
  - `reconstruction/app/internal/web/service/moderations_service/param.go` = `c588b213aaeab0101217ba92543ce90542f175d0e7975330fb4356c70a2c1f16`（MOD-037 类型面随批）

## 1. 范围（57 函数，P06 报告位 `analysis/function_reports/FUNC-0x…/`；源位=middle_freq_limit.go DWARF 行号）

### 1.1 五 check 核心（逐件 asm-first）

| 函数 | VA | 指令数/槽位 | 源位 | 落位要点 |
|---|---|---|---|---|
| checkApikeyLimitForImages（v1 图片） | 0xe49ac0 | 689/4160B | :481 | **反编译 FAILED 面**（Ghidra 12.2 Joined varnode 错误，报告登记）：samples==nil 缺省 4（0xe49b2a `MOV EDX,0x4`）；SetNX 命中仅记日志不短路（asm 双路径汇合 0xe49ec2 `JNZ 0xe49fd6` + Info 块尾 0xe49fd6 实证——与 ForEvaluate 的 SetNX 拒绝策略对照）；GetKeyInfo 错误不中止（静态 QPS 记录 0x1b01828 64B ELF 直读 Times=1.0/Api="admManageApi"/Module="GetKeyInfo"/Method="err"）；判定门序 adjRpm≤0→次数拒绝 / adjImg≥sampleCount→放行（status 三段回写 adjRpm-1/adjImg-sampleCount/now）/ 否则图片拒绝；文案 (0x1ad,0x3ed,40B@0x111f74f 图片数)/(0x1ad,0x3ed,37B@0x111b260 次数)；Sprintf 132B@0x113a3bb 七参 ELF 直读；QPS Module=concat2("ImgLimit"/"ReqLimit", ApiKeyNameString)、Method="hit"（3B@0x10e9952） |
| checkApikeyLimitForEvaluate | 0xe46ea0 | 1117/6176B | :283 | 反编译 FAILED 面；P06 报告 v4 全闭环形态：SetNX 拒绝→429/1005、SetNX err→(500,1003)、status 三段折算（÷60e9 魔数+CMOVG min）、roleMap USER→user/BOT→system、模型强制 360gpt-pro（10B@0x10f7c50）、放行回写 (adjRpm-1, adjTpm-needed, now) |
| checkApikeyLimitForAudioSpeech | 0xe4ab00 | 692/4160B | :562 | GetKeyInfo 错误**不中止**（错误块尾直落主路径，全函数 3 返回点 200/429/429）；countrunes(input)→Set("prompt_tokens")；GetImageType 复用痕迹如实记录；TokenLimit（10B@0x10f7c64）/ReqLimit QPS + Api="checkApikeyLimitForAudio"（24B@0x1108864 ELF 直读）；133B Sprintf 对 0x113a650/0x113a5cb ELF 直读；折算双魔数 M=-0x7777777777777777 SAR5（=÷60）×2 |
| checkApikeyLimitForModerations | 0xe53860 | 596/3200B | :1192 | 自含 body/bind；Model 值串空默认块（asm 0xe53ce0 `CMP [RCX+8],0` 直改串头→360gpt-turbo-riskdetection 26B@0x110b161）；GetKeyInfo err **中止** (500,errCode,codeText)（与 audio 对照）；token 超限直返无日志；全函数零 prometheus（asm 缺省核对） |
| checkApikeyLimitForProxies | 0xe53320 | 51/224B | :1156 | ref_prom 查询→Ref-Prom 头回退（slot14@+0x88）→Set("model")→恒 200（唯一返回块 0xe533bf 实证；无阈值/无 Redis） |

### 1.2 图片闭包族（20 对 wrapper+func1，泛型模板 imagesLimitBody 放量）

| 组 | 函数（VA 对） | 指令数 | 差异点 |
|---|---|---|---|
| 模板首例 | FreqLimitForImages 0xe49200 / func1 0xe49280 | 26 / 379 | 骨架锚：ReadAll→回卷①（WriterTo 二态 0x1afb398/0x1afb3c0）→bind→失败信封（400/1001）→回卷②→samples=1（栈局部 0x60）→check v1（0xe498a2）→200 放行→超限信封 |
| 风格族 17 对 | StyleTransfer 0xe4bb40/0xe4bbc0 … SamAutoMask 0xe525e0/0xe52660 | 26 / 384（逐对） | 仅参数型/check CALL 目标 rel32 自证不同（各报告「限流调用」行 rel32 bytes 逐一在案，如 0xe51ae0 -0x8025、0xe523c0 -0x8905、0xe52ca0 -0x91e5、0xe55480 -0xb9c5、0xe55d60 -0xc2a5、0xe56640 -0xcb85、0xe56f20 -0xd465） |
| AdsPicture | 0xe4f080 / 0xe4f100 | 26 / **389** | 族内唯一 Samples 覆盖块（+5 指令 0xe4f714-0xe4f728：MOV R9,[RDX+0x28]/TEST/JZ/解引用回存） |
| V2 两对 | ChangeBg 0xe544e0/0xe54560、SimpleDraw 0xe57140/0xe571c0 | 26 / 384 | check 目标=checkApikeyLimitForImagesV2（CALL 0xe58580 @0xe54ba0 rel32 +0x39db / @0xe57800 rel32 +0x0d7b，bytes 自证）；第三参 &samples=1（V2 体内 R8 零读取在案） |

### 1.3 其余 wrapper/func1/func1.1

| 函数 | VA | 指令数/槽位 | 源位 | 要点 |
|---|---|---|---|---|
| FreqLimitForEvaluate + func1 | 0xe44740 / 0xe447c0 | 26 / 104 | :48/:49 | func1 放行判定取 **errCode==0**（与 FreqLimit httpCode 判定不同位）；HTTP 200 包裹 OpenaiForEvaluateResponse{Status:"failed" 6B@0x10f2500}（0xc8 硬编码 0xe4498f） |
| FreqLimitForOpenaiImagesGenerations + func1 | 0xe486c0 / 0xe48740 | 26 / 511 | :379/:380 | 全指针参数型 7 字段 nil 默认值块（0xe4896b-0xe48bb8 执行序 Model→N→Quality→Size→ResponseFormat→Style→User；默认串 dall-e-3 8B@0x10f564f/standard/1024x1024/url/vivid ELF 直读）+Marshal 整体回填 body（0xe48bc7）；check 第三参透传 reply.N 指针 |
| FreqLimitForProxy 三元组 | 0xe52ec0 / 0xe52f40 / 0xe53220 | 26 / 129 / 43 | :1131/:1132/:1134 | func1 无 body/bind；open-coded defer（[RSP+0x3f] 旗标双出口内联）LatencyLog（CALL 0xcf9c60@0xe532ec；寄存器布局 RBX=d/RCX,RDI="FreqLimit"9B@0x10f693e/RSI,R8="moderations_api"15B@0x10fce10/R9,R10 空——B42 LatencyRecord 槽位形态承载）；Proxy 路打 moderations_api 标签=源码级复用痕迹（坐标实证） |
| FreqLimitForModerations 三元组 | 0xe53400 / 0xe53480 / 0xe53760 | 26 / 129 / 43 | :1167/:1168/:1170 | 与 Proxy 三元组逐字节同构，差异仅核心目标（CALL 0xe53860@0xe5352a）；本链即 moderations，标签合法（func1.1 报告未决 1） |
| FreqLimitForAudioSpeech + func1 | 0xe57a20 / 0xe57aa0 | 26 / 381 | :1485/:1486 | AudioSpeechParam 双值串传参（Model@0x0/Input@0x10，0xe5809f-0xe580ae 逐寄存器）；无默认值块/Marshal 回填（asm 缺省核对） |

25 wrapper 全部闭包工厂型 0xfd86e0（`*struct{F uintptr; X0 *middleware}`）newobject+func1 槽+m 捕获写屏障，逐字节同构仅 func1 地址不同（各报告 E2 坐标）。

## 2. 汇编对照依据（asm-first）

- 逐函数对照 P06 报告 `analysis.md` + `disassembly.asm`；反编译 FAILED 四面（0xe49ac0/0xe46ea0 及伪代码缺失面）以 asm 清单逐行读为唯一依据（报告 E2/E4 口径维持）。
- 本轮对 v1 图片核心 asm 全量精读（disassembly.asm 695 行逐行）+ ELF 字面量程序化直读复核（original/app，VA→段映射读取器）：Sprintf 格式 132B@0x113a3bb（7 个 %d 计数核验）、133B 对 0x113a650/0x113a5cb、QPS 静态记录 0x1b01828（字段级：Times f64=1.0/Api/Module/Method/Code 逐槽解码）、折算魔数对复核（M=-0x7777777777777777 SAR5 ⇒ ÷60；M=0x44b82fa09b5a52cc SAR28 ⇒ ÷1e9；2^69/M、2^92/M 整除验算）、位加浮点常数 0x39b91502c7a00000、0xa1b203eb3d1a0000 位形解码、ModerationsParam 字段类型表（0x1068320 邻区 type 探查 + 0xe53ce0 值串默认块定谳值类型）。

## 3. images 模板首例验证与放量记录（同族模板纪律）

1. 首例：FreqLimitForImages 对（0xe49200 wrapper + 0xe49280 func1 379 指令）+ checkApikeyLimitForImages（0xe49ac0）先行落码并在 harness 编译/vet/测试通过后，再放量其余 19 对。
2. 放量形态：泛型 `imagesLimitBody[T]`（T=各端点参数型，check/modelOf 闭包承载 ①check 目标 v1/V2 ②AdsPicture Samples 覆盖块）——20 对 func1 逐字节同构（384 指令）已被 P06 报告逐一核证，放量不引入新语义面；两信封件（imagesBindFailEnvelope/imagesRejectEnvelope）族内共享。
3. 每对落码锚：wrapper 26 指令/func1 384 指令与 P06 报告指令数逐一相符（1.2 表）。

## 4. 本轮新披露（请外审重点复核）

1. **v1 图片核心反编译 FAILED 面恢复**（0xe49ac0，689 指令 asm 全量精读落码）：
   - `samples==nil → 4` 缺省（0xe49b2a）；闭包族传参恒 &samples=1，缺省 4 仅核心自身语义。
   - **SetNX 命中仅记日志不短路**（asm 0xe49ec2 `TEST AL/JNZ` + Info 块尾直落 0xe49fd6 双路径汇合实证）——与 ForEvaluate 的 SetNX 拒绝策略为并存两形态，非笔误。
   - status 折算常量链（±0x5e4dfc14c2e60000 内部时间换算 + ÷60/÷1e9 魔数对 + 位加浮点技巧）为编译器内部表示形态；源级以对称 nowNano−ts0 + `refill=elapsed·rate/60s` 承载——**P06 报告未决 1/2 置信 B 承继**（三核心同族；判定门序/上限 0x2710/减额/回写三段全 asm 直证置信 A）。折算标量请外审按报告同口径复核。
2. **GetKeyInfo 错误日志级别 EBX=2（zap Error 级）**：v1 图片/AudioSpeech 均 .Error 落码（0xad58c0 调用 EBX=2 实锚；B42 checkApikeyLimit 同址 EBX=0→.Info 一致性互证）。**V2 同族位（middle_freq_limit_v2.go，已冻结外审面）交付为 .Info，属既有形态，本轮未改**——如外审定谳为勘误，随下一轮整改面处理。
3. **LatencyLog 源级形态**：func1.1 asm 寄存器布局（RBX=d/双串/R9,R10 空）与 B42 已外审 LatencyRecord{Time,Api,Module,Method} 槽位逐寄存器对应，按 B42 形态落码（报告伪代码的 `LatencyLog(d,"FreqLimit","moderations_api")` 三参形态未采用——go-lego DEP-082 不可达，两形态无法二值定谳，取已外审先例）。
4. **Evaluate getPromptTokens 第 4 参取 nil**（asm 0xe47a87 区段寄存器为循环残量；CompletionsEvalParam 无 Functions 字段，nil 为唯一类型化取值）。
5. **ModerationsParam JSON tag 置信 B**（报告面无 tag 证据；偏移表/值类型/空默认块为硬证据——bind 语义不受 tag 影响）。
6. **w44b func4 跨用例 race 闭合**（测试面整形，生产零改动，ART-P07-0244 v3）：`-race count=2` 复跑实证 TestW44bUpdateParamByWebSearchErrorBranches 的 func4 非 360GPT 路读 `config.GetCnf` 与后续用例 TestW44bBudgetFromConfig 的 `withCnf` 写构成跨用例竞争（无生产同步边——func4 泄漏语义=ISSUE-P07-010 族原图竞争）。整改：prioritize 用例 model 改 360gpt-emu 走 adm 桩路（波4 已有收口先例 TestW44bProcessWebSearchAndRetrievalHitPath 同形），func3 尾 SetObserver 排空维持；断言面不涉 model/rstLen，语义等价。整改后 count=2/3/8 复跑全绿。
7. ISSUE-P07-010 保持 OPEN：本轮零生产同步机制新增（defer LatencyLog/竞速语义两处均按原图）。

## 5. 验证证据（真实执行，harness=~/tpg-harness/w44-base，go-lego-stub replace）

- `go vet ./internal/router/middleware/ ./internal/web/service/moderations_service/`：clean
- `gofmt -l`（middleware + moderations_service）：clean
- `go test -count=1 ./internal/router/middleware/`：ok 5.5s（含新增 W46：图片族 20 对表驱动 pass/bind-fail/v1-拒绝三态 + AdsPicture 覆盖对照/Generations 默认值回填/AudioSpeech prompt_tokens 计额/Moderations 空默认+Join 计额+token 直返+RateLimit 覆盖折算回写前缀断言/Evaluate SetNX 拒绝（二请求 200 包裹 failed）+SetNX err→(500,1003)+token 拒绝/Proxy ref_prom 透传+头回退；真实生产函数+真实 mux 分发）
- `go test -race -count=1/2/3/8 ./internal/router/middleware/`：全 ok（count=8 45.9s）
- `go test -race -count=1 ./internal/...`：49 包 = 31 ok / 18 no-test / **0 FAIL**
- scoped vet 唯一残留 `internal/pkg/log/log.go:193` lock-copy 为既有基线（HEAD 前即存在）
- 新文本 §12 凭据扫描：0 命中（新增字面量均为限流键/文案/格式串 ELF 转录）

## 6. 登记面（随轮已落账，供对账）

REG 4149 行：+3（0256 载体 57 函数 / 0257 w46 测试 / 0258 moderations 类型面）+ 0244 v3（w44b 重钉）+ P02-002 v68（FP 重钉）+ P06-036 v148（裸门禁快照，VAL-P06-003 PASS 4149 行 0 drift/missing/dup + self-test PASS）；FP 57 行 R01→R06 + 4 条 PRI 承继注记；MOD-011 151/269（残量 param_validate 118 + type:.eq 11）。

## 7. 范围声明

- 已交付外审面零改动：FreqLimit/checkApikeyLimit/freqLimitFunc/trimMessagesImgBase64（middleware_handlers.go）与 checkApikeyLimitForImagesV2/SlidingWindowLimiter.Limit（middle_freq_limit_v2.go）本轮未触碰。
- harness 替身面增补（go-lego-stub gin-core GetHeader 槽 + 10 个 context_w44_fakes_test.go GetHeader 槽随动 + moderations_service 骨架）为测试面，不入 REG（/tmp-wipe 恢复件先例 S-20261214-001）。
- 下一波：param_validate 118 族（建议分两波）+ type:.eq 11 收口波，待本简报外审结论后开批。
