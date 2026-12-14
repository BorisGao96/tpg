# P07-B44 param_validate 第二波交付外审提审简报（a1e8973 / 887d4c6）

- 提审对象：`main@887d4c6`（C 批收官提交；B 批=`a1e8973`；均已推送远端，origin/main 同步）
- 基线：`08c478d`（第二波 A 批交付，S-20261214-006；A 批起）与 `d37f985`（第一波外审简报提交点）
  ——本轮提审覆盖第二波 A 批（08c478d，已按需提审候选）+ B 批（a1e8973）+ C 批（887d4c6）
  全部 45 函数（35 check 核心 + 6 checkParamRange 助手 + 4 B 批核心；装配面 73 函数已随
  第一波简报提审，本轮零改动）
- 提审日期：2026-12-14
- 交付面文件（sha256，审查字节对账锚点；实现面 9 + 测试面 3 + 退役/类型面 3）：

| 文件 | sha256 | 内容 |
|---|---|---|
| `internal/router/middleware/middle_param_validate_w2a_range.go` | `ca19228c913f4d287fb76041dd2c89a998611f1590e89442b40e7720397020ea` | A 批 4 助手+Proxy 核 |
| `internal/router/middleware/middle_param_validate_w2a_cores_small.go` | `13eac954e3a17bae52eb3b0ce27be6e8aa20484868badc8e86b68e7004eb23ea` | A 批 5 小核 |
| `internal/router/middleware/middle_param_validate_w2a_cores_large.go` | `f6e9889b2861bf021192332ab27be1c1cbc045bb8bbf040d1507aaa21b574246` | A 批 4 大核 |
| `internal/router/middleware/middle_param_validate_w2b_range.go` | `acc08d38b836b4dcee63314fc2f0348eb89369521eb41b5f306a7c34a08ffc4b` | B 批 6 助手 |
| `internal/router/middleware/middle_param_validate_w2b_cores_genmod.go` | `e71e3b25c93a03371abad03005edf26d304e2c0d739887a33c62e0d933691b56` | B 批 Generations/Moderations 核 |
| `internal/router/middleware/middle_param_validate_w2b_cores_evalaud.go` | `30c85751ba90971031767a397523af2328e792389997bbd62e64f4a1a3d40a75` | B 批 AudioSpeech/Evaluate 核 |
| `internal/router/middleware/middle_param_validate_w2c_cores_img1.go` | `07a3150c4dae1dc00dbeadc9e1cbdc6884bd5847759b3abb30f0d865162d141b` | C1 批 6 images 核 |
| `internal/router/middleware/middle_param_validate_w2c_cores_img2.go` | `3e50ff1895edbc91317142c287f4b9a15b82a9db22c274f3df102bbf892e4246` | C2 批 7 images 核 |
| `internal/router/middleware/middle_param_validate_w2c_cores_img3.go` | `ce34aeafd230a8c965bbf58b384a5405445dba35c7f1956d3445e08e85418774` | C3 批 7 images 核+NoFilter 巨核 |
| `internal/router/middleware/middle_param_validate_w48_test.go` | `29746b83dc368d72bd782227b45bc07691ac6da5491bd5a6a3f04af1b96d74ad` | A 批行为测试 |
| `internal/router/middleware/middle_param_validate_w49_test.go` | `f823c70e62cee9071551a71a3e326e9c689ba8e0896da7e695537dc03c3f4fd9` | B 批行为测试 |
| `internal/router/middleware/middle_param_validate_w50_test.go` | `1c6b31698b8b0853844c07976152d563c94bb5db176b73fbe85e621c5e8fbcf4` | C 批行为测试 |
| `internal/router/middleware/middle_param_validate_cores_w2.go` | `da896ba73b6e14c0f1fe1ac1df7f5eacd5edc52f2427c0e927da1038531daa18` | 占位面退役墓碑（0260 v4） |
| `internal/router/middleware/middle_param_validate_w47_test.go` | `a1918a800fb4989fed67069e873833ddce75ef9cb3c6ff9fe134edf5d528553d` | w47 表裁至 Files 单例（0261 v4） |
| `internal/web/service/assistants_service/entity/param.go` | `e7cfa82ae65b443f39b0f28ba70b5515fb506661c5dce397e12aa7a2d45a84ea` | A 批随批类型面 9 结构体 |

- 登记会话：S-20261214-006/007/008（REG +5 行 0262..0266、+4 行 0267..0270、+4 行
  0271..0274；0260 v2→v3→v4、0261 v2→v3→v4、0268/0269 v2、P02-002 v71→v72→v73、
  036 v151→v152→v153；快照最终 4165 行；MT 238→248→269/269）
- 指令数口径：各函数 P06 `disassembly.asm` listing 计数（与 wave1 简报 objdump 口径
  ±个位数差，逐件以 asm 为裁决面）；槽位字节=pclntab 口径（含对齐填充）。

## 1. 范围：第二波 45 函数 VA/指令数清单

P06 报告位 `analysis/function_reports/FUNC-0x…/`；源位=middle_param_validate.go DWARF 行号。

### 1.1 B 批（a1e8973，10 函数）

**6 个 checkParamRange 助手**（w2b_range.go；签名裁决见 §2）：

| FUNC | 函数 | 槽位/指令 | 源位 | 调用方核心 |
|---|---|---|---|---|
| 0xe7b5a0 | checkParamRangeForImagesSR | 576B/113 | :2995 | 0xe70180 |
| 0xe7bae0 | checkParamRangeForImagesSimpleDraw | 672B/137 | :3126 | 0xe79700 |
| 0xe67060 | checkParamRangeForImages | 704B/177 | :1005 | 0xe66200 |
| 0xe7b7e0 | checkParamRangeForImagesInfer | 768B/141 | :3032 | 0xe71e60 |
| 0xe7bd80 | checkParamRangeForAudioSpeech | 960B/196 | :3160 | 0xe7a7c0 |
| 0xe659e0 | checkParamRangeForEvaluate | 1216B/273 | :826 | 0xe63400 |

**4 核心**：

| FUNC | 函数 | 槽位/指令 | 源位 | 实现文件 |
|---|---|---|---|---|
| 0xe628c0 | checkParamForOpenaiImagesGenerations | 2880B/536 | :364 | w2b_cores_genmod.go |
| 0xe7c5a0 | checkParamForModerations | 3072B/586 | :3229 | w2b_cores_genmod.go |
| 0xe7a7c0 | checkParamForAudioSpeech | 3552B/622 | :2836 | w2b_cores_evalaud.go |
| 0xe63400 | checkParamForEvaluate | 4192B/794 | :438 | w2b_cores_evalaud.go |

### 1.2 C 批（887d4c6，21 函数）

**C1 组**（w2c_cores_img1.go）：ExtractImageFeature 0xe72c40 2400B/427 :2128；
SamAutoMask 0xe744a0 2752B/488 :2265；Ocr 0xe76dc0 3392B/589 :2487；
AutoRmWatermark 0xe77b00 3392B/589 :2570（与前件逐段同构双胞胎）；
SR 0xe70180 3552B/620 :1878；Infer 0xe71e60 3552B/620 :2045（同构双胞胎）。

**C2 组**（w2c_cores_img2.go）：IDPicture 0xe6e440 3584B/633 :1712；
SimpleDraw 0xe79700 3584B/626 :2736（Range 真委托）；Document 0xe6d620 3616B/639 :1629；
ChangeBg 0xe74f60 3616B/638 :2317；Images 0xe66200 3680B/651 :910（Range 真委托+预占三槽动态）；
OcrTable 0xe78840 3776B/661 :2653；PanoramaGen 0xe6b7a0 3808B/681 :1457。

**C3 组**（w2c_cores_img3.go）：InPaint 0xe70f60 3840B/673 :1962；
SamClickMatting 0xe735a0 3840B/673 :2179；AdsPicture 0xe6f240 3904B/688 :1795；
BoxTextGen 0xe6c680 4000B/722 :1543；Doodle 0xe6a780 4128B/737 :1371；
Color 0xe75d80 4160B/724 :2400；StyleTransfer 0xe675e0 4256B/752 :1060；
**checkParamForNoFilter 0xe60be0 6688B/1234 :203（巨核收尾，帧 0x1178）**。

### 1.3 A 批（08c478d，14 函数，本简报一并覆盖）

助手 4：CreateAssistant 0xe7efe0 2944B/474、ModifyAssistant 0xe81480 1696B/325、
CreateRun 0xe84940 1408B/251、CreateThreadAndRun 0xe85d00 896B/218（均为
`*middleware` 方法五元组 `(param,bool,string,error,int)`——与 B 批包级二元组签名
**不同族**，asm 各自裁决）。
核心 10：checkProxyModelPermission 0xe86e80 1152B/217、CreateMessage 0xe82820 1792B/352、
CreateThread 0xe81de0 1920B/378、ListAssistants 0xe7fe20 2176B/402、ListRuns 0xe86340
2176B/402（与 ListAssistants 指令级同构双胞胎）、ListMessages 0xe831e0 2272B/413、
CreateAssistant 0xe7e4e0 2816B/508、ModifyAssistant 0xe80960 2848B/514、
CreateThreadAndRun 0xe85180 2944B/542、CreateRun 0xe83d80 3008B/548。

## 2. B 批 6 助手签名裁决依据

任务面假设「均为 *middleware 方法、返回五元组」被 asm 否证；报告 DWARF 原型展开形
（SR 三指针/SimpleDraw 四参/AudioSpeech 七参）同样被否证。真签名=**包级函数
`func checkParamRangeForXxx(param entity.XxxParam) (bool, string)`**，证据链六方互锁：

1. asm 符号头无接收者形态（`middleware.checkParamRangeForXxx` 无 `(*middleware)`），
   函数帧内零 m 读取；
2. 返回 ABI：EAX=bool（hitRange）、RBX:RCX=reason——六个调用方 CALL 后紧邻
   `TEST AL,AL + JNZ`（0xe709a0/0xe79f40/0xe66a40/0xe72680/0xe7afe0/0xe63ba0）；
3. 六条调用方→助手 rel32 自算全过（w2b_range.go 头注逐条记录）；
4. 实参装配：调用方整结构搬至出参区且零寄存器装配（如 0xe70979-0xe70997、
   0xe669f9-0xe66a33 word0 手搬+duffcopy），被调方槽位=实体字段偏移恒等
   （Images 十项、Evaluate 十项、AudioSpeech 七项与已交付 entity 头注逐项全中）；
5. harness go1.24 `-gcflags=-S` 对 12 字实体复现同形 duffcopy-出参区；
6. A 批 4 助手五元组签名（`R10=hitRange/R11=errCode+栈区 reason/err`）与本批二元组
   并存——两族签名各自 asm 直证，无统一假设。

对比要点：A 批助手带 `error,int` 返回（Evaluate 助手有 GetModelConfig 远程分支）、
B 批六助手零 error 返回（Evaluate 助手 360GPT 固定七段/未知模型直通，无远程调用）。

## 3. 核心汇编要点（B 批 4 + C 批 20 images + NoFilter 巨核）

### 3.1 B 批 4 核心

- **OpenaiImagesGenerations（0xe628c0）**：绑定 72B 8 字段实体（0x107ee00）→
  GetKeyInfo（err 无日志直返 500/errCode/Text）→白名单 `*reply.Model==mm.Model` 单比较
  （无 RequestModelString 或路）→授权元素双串消费：`Split(*Size,"x")`（sep 1B@0x1aedec0）
  →`Atoi(parts[0])/Atoi(parts[1])`→PreReportUseParam 144B{KeyVal,Model:*Model,Images:*N,
  ImgW,ImgH,ReqId,UserId,Quality}→30104→(401,1004)/30103→(401,1006)→Set("adm_pre_report_use_pid")
  →200。**零守卫解引用**（原码同形保留）：*Model/*Size/*N/*Quality 四处裸解引用
  （JSON 缺字段=panic，仅 User 有 nil 门）；Size 无 "x" 段=Split[1] panicIndex
  （报告「len<2 拒收路」证伪，w49 recover 用例直证）；报告 pid==30071/30072 证伪
  （asm CMP 0x7598/0x7597=errno 30104/30103）。日志第二参为 `*string` 指针原样入
  iface（型 0xf101e0 直证，无 convT）。
- **Moderations（0xe7c5a0）**：Model 值串空默认 `"360gpt-turbo-riskdetection"`
  （26B@0x110b161 串头直写+写屏障，与 B7 限流核同串同址两层独立回填）→白名单值串单比较→
  内联 Range 三段（fail 旗标汇合门 0xe7cd2b）：Input 元素数精确 1（len==0||len>1 拒）、
  首元素非空且 ≤1000 runes、SecurityLevel∈{0,1,2}（非 nil 才查）→PreReportUse{KeyVal,
  Model,UseTokensReq=promptTokens}（无 ReqId——与 images 核差异）→err 带日志止 500；
  30104/30103 无日志直返（与 images 核差异）。报告 E1 字段表 `*string/*[]string`
  证伪（与 104B 总长矛盾+asm 值语义），以波4 外审冻结 entity 为准。
  range-fail 日志静态串头 0x1af1ab0={0x110dfeb,28}="check param range not allow:"
  （**冒号尾**——与 A 批四核 0x1af1a40={0x110df97,28} 尾空格形是两个不同串，ELF 直读）。
- **AudioSpeech（0xe7a7c0）**：**GetKeyInfo err 落穿语义**（QpsCountLog 复用 0x1b01828
  静态记录+Marshal(ki)+zap 6 变参后直落 Range——safety/白名单整段被跳过；w49
  invalid-fallback 放行直证，与 Moderations 500 止策略对照）→safety_checker 非 nil 即拒
  （不读 *值）→白名单→Range 委托（duffcopy 0x4746ec 96B 值拷+CALL 0xe7bd80，rel32 自算）→
  PreReportUse err zap 后**落 200 放行**；30104/30103 无日志直返；Range fail 路
  log.Error **n=1**（reason 不入日志）。
- **Evaluate（0xe63400）**：**Model 强制覆盖 "360GPT_S2_V9"（12B@0x10f9d89）先于
  ApiKeyString**→GetKeyInfo err 即止 500（无日志）→双 ContentFilter 拒收（+0xc0/
  +0xc8 非 nil 即拒不读值）→白名单（强制后模型）→Range 委托（duffcopy 0x47468a 208B+
  CALL 0xe659e0）→token 双检（勘误：门限=档位 base budget——S2_V9 缺省 2048/4096、
  S1_V9_PLUGIN 8192/16384、S2_V10[_AGENT] 5000/7000；报告恒 4096/1024 与 gpt 表
  「缺省 4000/2048」死支口径均修正）→PreReportUse{...,UseTokensRep=budget 独有槽}→
  err2 即止 500 无 zap（与 audio 落穿相反）→30104/30103→Set(pid)→is_vip_qid 空表
  命中本 build 不可达（同构保留）。

### 3.2 C 批 20 images 核心（族骨架+逐核差异）

族共享骨架（各核 asm 复核）：绑定→回卷①→GetKeyInfo→（err 路打点段 0x1b01828+
Marshal+zap 6 变参，之后**落穿端点段**——safety/白名单跳过、端点检照跑）→
SafetyChecker 非 nil 即拒→Data.RateLimit 白名单（值串单比较，20 核均无
RequestModelString 或路）→端点专属检→GetPreReportAction（包级单参）→PreReportUse
→30104→(401,1004) 先/30103→(401,1006) 后→Set(pid)→200；PreReportUse err zap 落 200。

逐核端点检与勘误（精确 reason 从各核 asm 直读）：

| 核 | 端点检/差异 | 报告勘误 |
|---|---|---|
| ExtractImageFeature | 无端点检；err=直接 200 fail-open（六核最小子集，无 Range/无预占） | fun[39] 槽位误书（=fun[27] Mid）；err.(T).Message 否证（eface 整体装箱） |
| SamAutoMask | output_format {mask_auto_generate_cnt, mask_auto_generate_matting} 非 nil 才查 | asm 披露门入口 duffcopy 160B=按值小助手内联残迹（直读等价披露） |
| Ocr / AutoRmWatermark | 无端点检；err 落穿预占段（四槽固定 Images:1/ImgW:512/ImgH:512/Action:动作） | 逐段同构双胞胎（589=589 指令） |
| SR / Infer | Range 助手委托（CALL 0xe7b5a0/0xe7b7e0，rel32 自算）+预占四槽 | 报告 GetPreReportAction 两参形否证（单参）；三岔方位序误书（行为无差） |
| IDPicture | BgColor 元素 [0]/[1] 检查（CMP 0x2/JGE——[2] 未检） | 报告 i<3 否证；PreReportUse err 路 Marshal 对象/zap msg 复制粘贴痕迹原样保留（独有变体） |
| SimpleDraw | Range 真委托（CALL 0xe7bae0，duffcopy 128B 出参装配） | — |
| Document | Samples [1,10]（DEC+CMP 0x9/JBE 无符号融合，nil 过门） | — |
| ChangeBg | Size [0,10]（CMP 0xa/JBE 无符号单比较） | 报告复审勘误成立 |
| Images | Range 真委托（CALL 0xe67060）+预占三槽动态 Images=*Samples|1、ImgH=*Height|512、ImgW=*Width|512 | 全族唯二动态槽之一 |
| OcrTable | apply_type {table,chart} 非 nil 才查（reason 22B@0x1105d30） | — |
| PanoramaGen | Prompt>500 拒 + Width∈[512,4096]（ADD -0x200/CMP 0xe00/JA）+ Model 枚举闸 {360CV_S0_V5,360CV_C0_V5,360CV_W0_V5} 外 Action 清零 | 报告「无任何独有检」三项否证；Width *int 型否证（asm 值算术与 entity int 一致） |
| InPaint | SrcS3 {aimember,zhitu} 非 nil 才查 map 才建（18B 违例串） | 报告 err 极性未决落定=落穿形 |
| SamClickMatting | output_format {matting_result,matting_result_contours} + ClickFinish bool 门控预占（false 直落 200——家族唯一条件预占） | 报告 fun[39]=fun[27] 再证 |
| AdsPicture | Whratio map[int]bool 六键 {0,161,56,100,178,235}（家族唯一 int 键）；asm 异形=map 先建 nil 检在后 | 报告「Samples 覆盖块」疑点否证（槽零读，预占 Images 恒 1） |
| BoxTextGen | prompt≤500 + 逐 box len==4 + len(Phrases)==len(Boxes[0])/4 + Samples[1,4] + Model 枚举 Action 闸 | 报告双误否证（比较对象反向+无 len 门）——空 Boxes=panicIndex(0,0)（0x474060 nm 直证，原行为保留，w50 recover 用例）；报告漏检 prompt≤500 与枚举闸 |
| Doodle | prompt≤500 **先于** Style {dopamine_tuya,fu}（位序 asm 直证）+ fu 条件二次 countrunes≤4 + Model 枚举 Action 闸 | 报告「Prompt 500 核心未检」否证；漏检枚举闸 |
| Color | ColorType {real,colorful} + ApplyType {noface}（CL 汇合单出口、首败短路）+ S0→C0 上报映射只覆写 pre.Model 槽（[RSP+0x490/0x498]=pre 基+0x10 直证） | — |
| StyleTransfer | Style 8 键白名单（值串无 nil 门）；"default" 比较对象=**p.Style 非 p.Model** → pre.Model="360CV_S0_V5"+pre.Action="AI_iti"（Action 槽身份落定） | 报告「Model==default」误书否证；「err 跳门控本核独有」降格为家族标准形 |

### 3.3 NoFilter 巨核（0xe60be0，6688B/1234 指令，帧 0x1178）

与已交付 checkParam（0xe5f600 模板）逐条差异（全部 asm 直证）：
①content_filter 字段出现即拒（无 `==false` 判定——checkParam 为 `!=nil && ==false`）；
②白名单双比对但源清单=**Data.RateLimit**（见 §6 erratum）；③checkParamRange 同构复用；
④**两条 400/1001 文案路径均无 is360 门**（49B@0x11289fa/86B@0x1137d7e）——已交付
checkParam 有 is360 门：非 360 模型超限时 NoFilter 拒、checkParam 放行（行为差异实证）；
⑤PreReportUse 预扣：Model=RequestModelString、UseTokensReq=promptTokens、
UseTokensRep=n*maxTokens、ReqId/UserId；**err2 即停 500 无 zap 无 QPS**（与 images 族
zap-200 异形）；⑥401 族五岔：0x7598→(401,1004)、0x7597→(401,1006)、0x7595→(401,1007)、
0x7596→(401,1008)、default Errno≠0→(500,1003)，Errno==0→Set(pid)；⑦VIP QID 九串
（0x10f7c78 连续 ELF 直读，与已交付表逐值一致）→is_vip_qid Set；⑧default_max_tokens/
completions_param_n Sets→规范化回写→(200,0,"")。

## 4. 行为测试（w48/w49/w50，三分支口径）

外审第一波要求的落实口径：接线测试不充当业务行为测试，每核心真实请求经 stub mux
三分支断言。测试基建复用 w12Chain/w12Headers/newTestCache/w46Qid/fallback 装载；
错误信封离线闭合=invalid fallback+新时间戳跳 HTTP 段（repo_result 0xd1e933/0xd1ea26：
`expire(10) >= now-ts(0)` 且 res!=nil → 跳过 HTTP → unmarshal err → fallback 重载仍 err
→ (rsp, err, 10181)）。

- **w48（A 批，10 路由）**：CreateMessage/CreateThread/ListAssistants/ListRuns/
  ListMessages/CreateAssistant/ModifyAssistant/CreateThreadAndRun/CreateRun/Proxy。
  放行=200+规范化回写体断言（List 族 limit 默认 20/order 默认 desc 回写、assistant 族
  temperature:1/top_p:1 默认回填）；拒绝=400 信封 code=1001+动态 reason（role 枚举/
  limit 边界 101 与 -5 无符号下溢同义拒/order 枚举/白名单未授权/content_filter 显式
  false）；错误=500/10181 信封（GetKeyInfo err）。专项：ModifyAssistant/CreateThreadAndRun
  的 Model 空串门（invalid fallback 亦放行=GetKeyInfo 整段不可达直证）、Proxy 四态
  （双空放行跳过/头命中/query 回退/未授权）、ThreadAndRun 嵌套 role 拒绝。
- **w49（B 批，4 路由 28 子测试+Files 收口件）**：Generations（pass+pid/whitelist/bind/500+Size 无
  "x" panic 面 recover 用例——零守卫原行为忠实性证据）；Moderations（空默认模型 pass/
  Input 精确 1 双向/elem 空串与 1001 runes/SecurityLevel 3 拒 2 过/whitelist/bind/500/
  defer 打点路无 panic）；AudioSpeech（pass/safety_checker/whitelist/voice 界 300/
  input 10001 runes/bind/**GetKeyInfo err 落穿放行直证**——invalid fallback 亦 200，
  与 Moderations 500 止对照）；Evaluate（强制模型 pass/dual ContentFilter 200 包裹
  failed 信封/max_tokens 2048 界/token 档位 base 门 prompt_tokens=3000 上下文注入
  「需低于2048」/whitelist/bind/GetKeyInfo err 200 包裹信封）。**第一波遗留信封断言
  补齐**：Evaluate func1 errCode==0 门+≠0 时 HTTP 200 包裹
  OpenaiForEvaluateResponse{status:"failed", reason=code.Text+":"+reason} 逐用例；
  Moderations 标准 400/500 信封逐用例；Files 纯 RET 无信封面收口披露（w47 透传已覆盖，
  零新增面）。
- **w50（C 批，21 路由 100 子测试）**：每路由三基支+err 支按各核实现形态直测——
  fail-open 直返（ExtractImageFeature）、落穿门（SamAutoMask）、落穿预占段（Ocr/
  AutoRmWatermark 等八核，pid 在席断言）、落穿 Range 段（SR/Infer/SimpleDraw/Images）、
  StyleTransfer 落穿时 Style 白名单照查、NoFilter err=500 止（与 images 族落穿形异直证）。
  专项：SamClickMatting ClickFinish=false 时 pid 缺席负断言+true 时在席双证；
  BoxTextGen 空 Boxes recover panic 用例；PanoramaGen 非枚举 model Action 清零仍放行；
  NoFilter content_filter=false 亦拒+token 双门（prompt_tokens=3000>1024 预算门/
  max_tokens 溢出）注入+pass 规范化回写体断言。
- 离线边界（asm-anchored 披露）：PreReportUse 私有渠道缺省早退（IsPrivateBool 缺省
  true，repo 0xd1f8ac）→401 族（30104/30103→401/1004/1006）与 PreReport err 路离线
  不可达，随 P10 集成验证；360GPT 远程配置分支（getModelRedirect+GetModelConfig）
  离线无 stub 面，asm 坐标已钉。

## 5. 占位退役记录

- 第一波（d800414）：35 核心受控占位面（cores_w2.go，占位 panic 携带 FUNC id，
  R01 不变）+w47 接线测试 36 件 recover 对位——第一波简报已披露。
- 第二波摘除：A 批摘 10（0260 v2，余 25）、B 批摘 4+Moderations defer 接线件随真实现
  摘除（0260 v3 余 21、0261 v3 表 22 行）、C 批摘余 21 → **0260 v4 退役墓碑**
  （零函数，头注记录 35/35 生命周期与各批承接文件）、**0261 v4 表裁至 Files 单例行**。
- 接线断言的历史角色：占位 panic 断言（w47）→ 真实现落码后由 w48/w49/w50 真实请求
  行为测试承接（dispatch 达核+三分支输出即最强接线证明）——面级演进随版本 bump
  在 REG 0260/0261 注记逐轮留痕。
- harness 侧测试面（不登记，/tmp-wipe 先例）：go-lego-stub 增 ShouldBindQuery 槽
  （数值探测 form 语义）；11 包 context_w44_fakes_test.go 跟槽。

## 6. 白名单字段 erratum 完整证据链（已交付外审冻结面行为 erratum，本轮只披露）

**结论**：checkParam（FUNC-0xe5f600，第一波前 B42 交付、wave1 简报冻结面）与
checkParamForNoFilter（本波 C3）的白名单遍历源清单，asm 实证为
`keyInfo.Data.RateLimit`（[]KeyInfoRateLimit，32B 元素，Model@+0x00）；
已交付 checkParam 实现遍历的是 `keyInfo.Data.BasicAuthorizations`（[]string，16B 元素）
——**chat 链白名单检查的字段错误**。

证据链：

1. **循环步长**：checkParam asm `0xe5fc5c ADD RDX,0x20`（32B stride）——
   `[]string` 元素步长应为 0x10；`[]KeyInfoRateLimit{Model@0,Rpm@0x10,Tpm@0x18}=32B`。
   源：`analysis/function_reports/FUNC-0xe5f600/disassembly.asm:303`。
2. **切片装载基址**：GetKeyInfo 栈回传副本基=RSP+0x4c0（`0xe5fb02 MOV RDX,[RSP]→
   0xe5fb3b MOV [RSP+0x4c0],RDX` 存 Errno word0 + `0xe5fb43 LEA RDI,[RSP+0x4c8]←
   RSI=[RSP+0x550]` duffcopy 余量，duffcopy 0x4746d0）；白名单循环切片头
   `0xe5fc08 MOV RDX,[RSP+0x4f0]`（ptr）/`0xe5fc10 MOV R8,[RSP+0x4f8]`（len）=
   **副本基+0x30** = KeyInfoResponse.Data(+0x20) + RateLimit(+0x10)（slice ptr@+0x30、
   len@+0x38）——若为 BasicAuthorizations(@Data+0x48) 应为副本基+0x68/+0x70。
3. **元素判据**：循环体 `0xe5fc7c MOV R9,[RDX+0x8]/0xe5fc8c MOV RBX,[RDX]` +
   memequal（0xe5fca5 CALL 0x407780）——取元素首字段 string（Model@+0x00/+0x08）
   与 p.Model 比较，与 A 批五核 `reply.Model==mm.Model` 同构。
4. **同族五核互证**：NoFilter（0xe60be0）与 C 批全部 images 核、A 批 assistant 族
   核、Proxy 核、Generations/Moderations/AudioSpeech/Evaluate 核共 30+ 调用点，
   白名单全部走 Data.RateLimit（resp+0x30 槽位逐一解回已交付 KeyInfoData 布局
   OrgId@0/RateLimit@+0x10/ModelMapping@+0x28/…/BasicAuthorizations@+0x48）。
5. **行为影响面**：chat 链 `checkParam`（POST /v1/chat/completions 路由 ParamValidate）
   白名单判定数据源错误——按 rate_limit 模型表而非 basic_authorizations 清单放行；
   测试面（middleware_handlers_test keyInfoJSON 等以 basic_authorizations 数据自洽
   通过）与实现同错互证，非正确性证据（P06 报告 errata 教训同型）。
6. **登记现状态**：erratum 已四面落账（FP FUNC-0xe5f600 注记/BT/SH/CK+MF、
   S-20261214-008 轮）；**本轮未触碰冻结面**（任务纪律：不改动已通过外审的实现面）。
7. **拟整改方案**（待业主/外审定夺后开整改轮）：middleware_handlers.go checkParam
   白名单循环改 `keyInfo.Data.RateLimit`（元素取 `.Model`）——与 0xe5fc5c/0xe5fc08/
   0xe5fc7c 坐标对齐；测试面 keyInfoJSON 补 rate_limit 数据并断言 basic_authorizations
   不再单独授权（负用例）；同 face 同步修复 §7 三处日志串漂移；整改后按整改轮门禁
   复跑（middleware 全套+全树 -race+vet/gofmt+快照重钉）。

## 7. 同面 3 处日志串漂移（ELF 直读 vs 已交付字面量）

| # | 面 | asm 静态串头（ELF 直读） | 已交付字面量 | 差异 |
|---|---|---|---|---|
| 1 | tokenizer 日志 | 0x1af1a50={0x1108894,24}=`"tokenizer update affect "`（尾空格） | `"tokenizer update affect"`（27B 语义，无尾空格） | 缺尾空格 |
| 2 | content_filter 门日志 | 0x1af1a10={0x1115440,33}=`"check param part param not allow:"`（冒号尾） | `"check param part param not allow"`（无冒号） | 缺冒号 |
| 3 | range-fail 日志 | 0x1af1a40={0x110df97,28}=`"check param range not allow "`（尾空格） | `"check param range not allow"`（无尾空格） | 缺尾空格 |

三处均为日志文案字面量（不影响控制流/返回值），但违反字节保真口径；随 §6 整改轮
同 face 一并修复。本波新交付面已按 ELF 字节落码（含尾空格/冒号尾），无新增漂移。
注：B 批两文件头注曾出现 6 处静态串头 ptr 值笔误（串内容结论不变）——C 批轮 ELF
全量复核修正（0268/0269 v2+文件内勘误补记），示例教训=引 ptr 值必须 self-read。

## 8. 测试证据与登记对账

- middleware 套件：plain ok；`-race` count=1/2/3/8 全绿（最终字节；count=8 46.6s）。
  披露：B 批轮首跑 count=2 一次 FAIL 未捕获细节，其后 6 连绿（按 W46 首跑时序波动
  先例披露）；全树轮曾 1 次 W46 text2img reject 窗口边界抖动（既有测试面敏感性）。
- internal 51 包 `-race`：32 ok / 19 no-test / 0 FAIL（B/C 两批最终字节各连续复跑全绿）。
- scoped vet clean（log.go:193 lock-copy 既有基线除外）；gofmt clean；新文本 §12 凭据
  面扫描零命中。
- 登记对账：REG 4165 行（+13 行 0262..0274 中第二波新增 13=5+4+4；0260 v2/v3/v4、
  0261 v2/v3/v4、0268/0269 v2）；P02-002 v71/v72/v73（FP +14/+10/+21 R06+承继注记+
  0xe5f600 erratum 披露注记）；036 v151/v152/v153（快照 4157→4161→4165 行，
  snapshot_gate 全字段校验，bare gate PASS 0 drift/missing/dup + self-test PASS）；
  MT 269/269（11 个 GENERATED type:.eq 在业务分母外，随收口波处理）；BT/SH/CK/MF
  三轮同步。

## 9. 建议复核焦点（供外审）

1. §2 签名裁决：六助手包级 `(bool,string)`——六调用方 TEST AL+rel32 自算+按值收参
   三证据是否闭合（对照 A 批五元组族确认两族并存合理性）。
2. §3.1 Generations 零守卫解引用与 Size-无-x panic 面：原行为保留的忠实性口径是否
   认可（非缺陷修复面）。
3. §3.3 NoFilter 与 checkParam 的「无 is360 门」行为差异：两核行为分叉为 asm 实证，
   请复核 0xe60409（checkParam）/NoFilter 对应段确认非本轮误读。
4. §6 erratum：证据链 1-4 是否闭合；整改方案与测试面重锚口径是否认可（§6.7）。
5. §7 三处日志串漂移的字节保真修复口径。
6. w49/w50 三分支覆盖：401 族与 PreReport-err 路离线不可达的披露边界是否认可
   （P10 补齐）。
