// Reconstruction of app/internal/router/middleware — param_validate 第二波 C 批 C3 组（images 族 3 +
// NoFilter 巨核收尾）：
// checkParamForImagesInPaint / checkParamForImagesSamClickMatting / checkParamForImagesAdsPicture /
// checkParamForImagesBoxTextGen / checkParamForImagesDoodle / checkParamForImagesColor /
// checkParamForImagesStyleTransfer / checkParamForNoFilter
// 8 个 check 核心 R06 落码（asm-first 逐语义恢复；NoFilter 6688B 巨核收尾 param_validate 残量核心区）。
//
// 范围（8 函数，槽位字节升序；analysis/function_reports 五件套为依据面，disassembly.asm 为唯一裁决面）：
//
//	checkParamForImagesInPaint           FUNC-0xe70f60（槽位 3840B=body 3833B+7B 填充/
//		673 指令；middle_param_validate.go:1962；调用方 wrapper FUNC-0xe69a40 @0xe69a77
//		CALL rel32=0x74e4 自算 ✓（ELF 直读 e8e4740000）；帧 0x578）
//	checkParamForImagesSamClickMatting   FUNC-0xe735a0（槽位 3840B=body 3833B+7B 填充/
//		673 指令；2179；wrapper FUNC-0xe6a280 @0xe6a2b7 rel32=0x92e4 自算 ✓；帧 0x610）
//	checkParamForImagesAdsPicture        FUNC-0xe6f240（槽位 3904B=body 3897B+7B 填充/
//		688 指令；1795；wrapper FUNC-0xe694c0 @0xe694f7 rel32=0x5d44 自算 ✓；帧 0x528）
//	checkParamForImagesBoxTextGen        FUNC-0xe6c680（槽位 4000B=body 3973B+27B 填充/
//		722 指令；1543；wrapper FUNC-0xe68c80 @0xe68cb7 rel32=0x39c4 自算 ✓；帧 0x4c0）
//	checkParamForImagesDoodle            FUNC-0xe6a780（槽位 4128B=body 4121B+7B 填充/
//		737 指令；1371；wrapper FUNC-0xe68700 @0xe68737 rel32=0x2044 自算 ✓；帧 0x580）
//	checkParamForImagesColor             FUNC-0xe75d80（槽位 4160B=body 4153B+7B 填充/
//		724 指令；2400；wrapper FUNC-0xe7d4e0 @0xe7d517 rel32=-0x779c 自算 ✓；帧 0x640）
//	checkParamForImagesStyleTransfer     FUNC-0xe675e0（槽位 4256B=body 4249B+7B 填充/
//		752 指令；1060；wrapper FUNC-0xe673a0 @0xe673d7 rel32=0x204 自算 ✓；帧 0x568）
//	checkParamForNoFilter                FUNC-0xe60be0（槽位 6688B=body 6685B+3B 填充/
//		1234 指令；203；wrapper FUNC-0xe5f120 @0xe5f157 rel32=0x1a84 自算 ✓；帧 0x1178
//		大帧显式 morestack 序 0xe60be0-0xe60bf4）★巨核收尾
//
// 七 images 核共享骨架（asm 逐件落注，与 C1/C2 六核互锁；帧内仅 GetKeyInfo 回传副本基/按值副本基
// 随实体尺寸平移）：body 读（fun[37]@itab+0x140 + req+0x40 Body.itab 判空 + convI2I 0xfa5aa0 +
// io.ReadAll 0x481b20）→ 回卷①（bytes.Buffer 0x100a7e0/assertI2I2 0xfa5fa0/nopCloserWriterTo itab
// 0x1afb398 或 nopCloser itab 0x1afb3c0 二态重装，与 C1/A/B 全同）→ ShouldBindJSON（fun[50]@
// itab+0x1a8；绑定失败路 err.Error@itab+0x18 + Mid fun[27]@itab+0xf0 + log.Error 0xd1bea0 n=2 →
// 400/1001/"请检查参数类型和必传参数"36B@0x11199dc，不回卷）→ 原始体二次还原 → ApiKeyString
// 0xd1ab20 → GetKeyInfo（fun[0]@itab+0x18；136B 栈回传 Errno 直存+duffcopy 0x4746d0 ×2，Errno 基/
// 副本基/RateLimit@副本基+0x28 逐核见各函数注）→【err 路逐核同形=落穿端点段】：QpsCountLog+
// Marshal(&admKeyInfo 型 0x1042620=*KeyInfoResponse)+zap（msg 37B@0x1af1960 尾空格，6 变参，QPS
// 静态记录 0x1b01828=freq 批 qpsAdmGetKeyInfoErr 同源复用）后 JMP 各端点段（0xe71759/0xe73d99/
// 0xe6fa39/0xe6ce79/0xe6af79/0xe76579/0xe67dd9）——safety/白名单整段被跳过，端点专属检与
// PreReportUse 照常执行（七核均无 C1 extract_image_feature 的 fail-open 直返 200 形，asm 逐件核对；
// InPaint 报告「未决问题 1 GetKeyInfo err 极性留 EV 复核」就此落定=落穿形）。
// →【err==nil 路】safety_checker 非 nil 即拒（CMP [reply+off] JNZ，不读 *值；off=实体偏移逐核：
// InPaint 0x38/SamClick 0xa8/AdsPicture 0x40/BoxTextGen 0x60/Doodle 0x38/Color 0x30/
// StyleTransfer 0x38）→ Data.RateLimit 白名单（元素 32B、reply.Model 值串 vs mm.Model 单比较
// memequal 0x407780 短路——七核均无或路，asm 缺省核对）→ 穷尽 log.Error（第二参 reply.Model 值串
// convTstring 0x40fd20 装箱）+ "model参数对应模型未授权"32B@0x11139c5；命中后 CMP i,len→JL 汇入
// 端点段（编译器合并结构，源形=found+break 惯用式）。
// →【端点专属段逐核，详各函数注】→ GetPreReportAction（0xd1de40 包级单参 RAX=c.itab/RBX=c.data，
// RAX:RBX=动作串回传；InPaint/Doodle 报告「GetPreReportAction(c, <参>)」两参形再证误书）→
// PreReportUseParam 144B 栈实体（duffzero 0x474379=48B；KeyVal/Model/Action 显式装配，未列字段
// UseTokensReq/UseTokensRep/ReqId/UserId/Quality/OrgId 恒零；Images/ImgW/ImgH 恒 {1,512,512} 七核
// 同值——C1 Images 核动态三槽形为家族孤例不改；asm 装配序 Images→ImgH→ImgW 为编译器重排，源序
// 按声明）→ PreReportUse（fun[4]@itab+0x38，duffcopy 0x4746c2=144B 拷出参区；RAX=resp.Errno/
// RBX:RCX=resp.Message/RDI=resp.Data.Pid/RSI:R8=err2/R9=errCode2）→ err2 即打点（静态记录
// 0x1b018e8=B3 qpsAdmPreReportUseErr 同源）+Marshal(&resp 型 0x100f760)+zap（msg 39B@0x1af1b10
// 尾空格）后落 200 放行（不中止）；err2==nil：先 CMP 0x7598(30104)→(401,1004,code.Text(1004)
// mapaccess1_fast64 全局 [0x2262398] 型 0xf8f2c0)、后 CMP 0x7597(30103)→(401,1006) 均无日志直返
// （报告「三岔 1006/1004」方位序沿用 C1/C2 勘误按 asm 落码）；Set("adm_pre_report_use_pid"
// 22B@0x1105cac, convT64(resp.Data.Pid)) fun[43]@itab+0x170 → (200,0,"")。
//
// 报告-vs-asm 勘误（asm 直证，逐件 ELF/落码复核）：
//   - e70f60 报告伪源码「pid, err := GetPreReportAction(c, <参>）」被否证（单参形，同 C1 六核）；
//     「三岔 1006/1004」方位序误书按 asm 落码（先 30104→1004）；「未决 1 GetKeyInfo err 极性」
//     落定=落穿 SrcS3 段（0xe71754 CALL zap→0xe71759 直落实证）。
//   - e735a0 报告绑定失败路第二参「RequestID fun[39]」槽位号误书：itab+0xf0=fun[27]=Mid（C1 六核
//     同槽同法家族勘误）；ClickFinish→PreReportUse 条件块（[reply+0xa0] CMP byte JZ 0xe742b9
//     直落 200）报告成立 ✓；GetKeyInfo-err 落穿 output_format 段成立 ✓。
//   - e6f240 任务疑点「AdsPicture Samples 覆盖块」被否证：全函数无 Samples 槽读（*int@+0x28=
//     按值副本基+0x30=[RSP+0x338] 零命中，0xe6f240..0xe70179 区间全量核对），预占 Images 恒 1
//     非动态；报告「Kw 1..20/Samples 1..30/Src enums 核心未强制」成立 ✓（tag 层 only）；
//     Whratio map[int]bool 6 键白名单成立 ✓（家族唯一 int 键白名单）——asm 与 string 白名单核
//     异形一处：map 无 nil 前置门先建（0xe6fa73-0xe6fb85），nil 检在其后（0xe6fb90 TEST JZ），
//     落码按此序（置信 A）。
//   - e6c680 报告对应检「if len(p.Boxes) > 0 && len(p.Phrases)>>2 != <boxes 计数槽位>」双误被否证
//     （0xe6d42e-0xe6d448 asm 直证）：①比较对象反向——asm 为 len(p.Phrases) == len(p.Boxes[0])/4
//     （[RSI+0x8]=副本基+0x20 首元素 len SHR 0x2 后与 Phrases.len@副本基+0x40=[RSP+0x468] 比对，
//     非报告的 Phrases>>2 vs boxes 计数）；②无 len(Boxes)>0 门——len(Boxes)==0 路 JBE 0xe6d49f →
//     CALL 0x474060（nm 直证=runtime.panicIndex，RAX=0/RCX=0=index out of range[0] with length 0）
//     =空 Boxes panic，asm 锚定原行为（落码取直接下标 reply.Boxes[0]，Go 自身边界检同 panic 形）；
//     报告「对应检语义置信 B」就此升 A。报告漏检两项由 asm 补齐：Prompt rune 数 ≤500 检在
//     （0xe6ceb3-0xe6ced1 countrunes 0x468f20 CMP 0x1f4 JG，与 Doodle 同文案异串）与 Model 枚举
//     Action 闸在（0xe6cfaf-0xe6d049 三值白名单外 Action 槽清零，PanoramaGen 同形——C2 勘误模式
//     第二例，报告「本核独有检」清单遗漏）。
//   - e6a780 报告「Prompt tag maxLength=500 反而核心未检」被否证：countrunes ≤500 检在且位序先于
//     Style 白名单（0xe6afac-0xe6afb9，副本基+0x10 读体）；报告伪源码「白名单 miss 先于 prompt
//     检」位序误书按 asm 落码（prompt500 → Style 白名单 → fu 条件检）；报告漏检 Model 枚举
//     Action 闸在（0xe6b1ef-0xe6b289 同 BoxTextGen/PanoramaGen 形）；fu→prompt≤4 条件检成立 ✓
//     （len==2+word 0x7566+二次 countrunes CMP 4/SETG）。
//   - e675e0 报告「if p.Model == 'default' → pre.Model=360CV_S0_V5 + 附串 AI_iti」比较对象误书：
//     asm 比对 [reply+0x10]/[reply+0x18]=Style（0xe68086-0xe680a6 len==7+立即数 0x61666564/
//     0x6c75/0x74="default"）——Style=="default" 才覆写 pre.Model/pre.Action 槽；三 360CV 枚举
//     闸保留/清零 Action 成立 ✓（比较对象=reply.Model 原值 0xe680de 直证——default 覆写后闸仍比
//     原 Model，两段独立）；报告「err≠nil 跳过门控」=家族标准落穿形非本核独有（七核同形）；
//     报告「附串（+0x4a8 槽）字段身份置信 B」落定=pre.Action 槽（0x4a8=pre 基 0x440+0x68）。
//   - e75d80 报告主张逐项复核成立：双白名单 CL 标志汇合单出口（0xe767c0 TEST CL JNZ 0xe76bee，
//     color_type miss 直跳失败装配短路 apply_type=else-if 语义）、S0→C0 映射仅覆写 pre.Model 槽
//     （[RSP+0x490/0x498]=pre 基+0x10 直证，reply.Model 不回写）、三岔序 30104→1004 ✓。
//   - e60be0 与已交付 checkParam（0xe5f600，middleware_handlers.go）逐条差异 asm 确证：
//     ①content_filter 更严=字段出现即拒（[p+0x118] CMP JNZ，无 ==false 比对；checkParam 为
//     !=nil && ==false 双条件）——报告成立 ✓；②白名单双比对成立但源清单=Data.RateLimit
//     （元素 32B KeyInfoRateLimit、Model@+0x00，ADD RDX,0x20/0xe61234；非 BasicAuthorizations
//     []string 16B 形——0xe5f600 白名单循环 stride 0x20 交叉核对同形，middleware_handlers.go
//     已交付 BasicAuthorizations 面为 erratum 候选，本轮只披露不触碰既有文件）；③checkParamRange
//     同构复用 ✓（CALL 0xe64ce0 @0xe61397，duffzero 0x474334+duffcopy 0x47461a=336B 参数副本；
//     err2→500/errCode2/code.Text、bad→log.Error n=2+400/1001/reason 同形）；④token 预算门两条
//     400/1001 文案路径均无 is360 门（0xe61916 CMP promptTokens,promptLimit JG 直跳 49B 块；
//     0xe61a19-0xe61a3d totalLimit<和||maxTokens<1 直跳 86B 块——已交付 checkParam 的
//     「if is360 && …」双门在本核 asm 缺省，行为差异按 asm 落码并披露：is360=false 且超限时
//     NoFilter 拒、checkParam 放行）；⑤PreReportUse 配额预占为 NoFilter 新增段：Model 槽=
//     RequestModelString（非 p.Model）、UseTokensReq=promptTokens/UseTokensRep=n*maxTokens
//     （IMUL 0xe61bec）、ReqId=RequestIdString、UserId=*p.User|""（nil 即空串 0xe61b8e XOR）、
//     Images/ImgW/ImgH/Action/Quality/OrgId 恒零、无 GetPreReportAction；err2 即停 500/errCode2/
//     code.Text 无 zap 无 QPS（与 images 族 zap-200 放行异形）；⑥401 族五岔 asm 逐支对位：
//     0x7598→log("pre report apikey not enough ",30072)→(401,1004,键 0x3ec)、0x7597→log(
//     "pre report apikey day limit ",30071)→(401,1006,0x3ee)、0x7595→log("pre report apikey
//     not exist ",30069)→(401,1007,0x3ef)、0x7596→log("pre report apikey expire ",30070)→
//     (401,1008,0x3f0)、Errno 非零 default→log("pre report error unknown ",Errno)→(500,1003,
//     0x3eb)、Errno==0→Set(pid)（0xe61d2c TEST RAX JZ 分岔）——报告 errno/键值逐一对位成立 ✓；
//     ⑦VIP QID 九串 ELF 直读 0x10f7c78..0x10f7cd1 连续 10B×9 与已交付 checkParam 表逐值一致 ✓；
//     ⑧"tokenizer update affect "24B 尾空格（0x1af1a50={0x1108894,24} fresh 直读）——0xe5f600
//     asm 同用 0x1af1a50（0xe604bc/0xe6067c），middleware_handlers.go 已交付 23B 无尾空格面为
//     erratum 候选（同批披露：content_filter 门日志首参 0x1af1a10 冒号尾 33B、range-fail 日志
//     0x1af1a40 尾空格 28B，已交付 checkParam 均写短——三处均系常量字节面差异，本轮不触碰）。
//
// asm 结构披露（同构保留）：
//   - 七 images 核端点段前的按值副本 duffcopy（InPaint 0x2b8=Model.ptr 手装+0x4746d0 128B/
//     SamClick 0x508 手装+0x474660 256B/AdsPicture 0x310 手装+0x4746de 112B/BoxTextGen 0x428
//     手装+0x4746c2 144B/Doodle 0x2c8 纯 0x4746d0 128B 整拷/Color 0x2e8 手装+0x4746d0 128B/
//     StyleTransfer 0x2b8 手装+0x4746de 112B）为按值收参小助手被内联的残迹（C1/C2 同族；
//     duffcopy 尺寸经 0x474740 锚点自算：0x474660=256B 新钉）；单线程读侧直读等价，落码取
//     直读 reply 形（置信 A）。
//   - 白名单循环耗尽/命中汇合：七核均为「命中后 CMP i,len→JL 汇入端点段」编译器合并结构
//     （0xe71d74/0xe743b4/0xe70094/0xe6d520/0xe6b6b4/0xe76cd4/0xe68594），源形=found+break。
//   - BoxTextGen/Doodle/StyleTransfer/Color 四核端点检共享单失败块（0xe6cf00/0xe6b140/直接
//     return 块 0xe684ae/0xe76bee，failed/reason 暂存 [RSP+0xb0/0x100]），首败短路=else-if
//     链保序落码。
//   - Model 枚举 Action 闸装配序（BoxTextGen 0xe6cfaf/Doodle 0xe6b1ef/StyleTransfer 0xe680de）：
//     asm 先取 action 装槽后比对清零，落码按此序（C2 PanoramaGen 先例同口径）。
//   - NoFilter GetCnf err 路两 map 头保空直取（0xe6179e LEA 已零初始化头）——与 cnf,_ 零值面
//     行为等价（nil map mapaccess 返零值），落码取 cnf,_ 形（置信 A）。
//
// ELF 字面量/常量逐串直读复核（本轮 fresh 直读，program header VA→file offset 换算；引 ptr 必
// self-read）：
// 36B@0x11199dc="请检查参数类型和必传参数"、32B@0x11139c5="model参数对应模型未授权"、
// 26B@0x110b1e3="非法参数safety_checker"、26B@0x110b195="非法参数content_filter"、
// 25B@0x1109cc5="非法参数output_format"、18B@0x1100a59="非法参数src_s3"、22B@0x1105d1a=
// "非法参数color_type"、22B@0x1105d30="非法参数apply_type"、54B@0x112c8da="whratio参数值应为
// 0,161,56,100,178,235中的一个"、30B@0x1110e39="boxes参数应为4个坐标值"、52B@0x112b0ff=
// "boxes的4个坐标值应与phrases参数一一对应"、25B@0x1109cac="samples参数应>=1，<=4"、
// 35B@0x111819a="style参数指定的风格不支持"、28B@0x110e007="prompt参数最多4个字符"、
// 30B@0x1110e1b="prompt参数最多500个字符"、11B@0x10f8d16="360CV_S0_V5"、11B@0x10f8d21=
// "360CV_C0_V5"、6B@0x10f2524="AI_iti"、22B@0x1105cac="adm_pre_report_use_pid"；白名单键串：
// 8B@0x10f569f="aimember"/5B@0x10eeee0="zhitu"/14B@0x10fbdd1="matting_result"/23B@0x11072bb=
// "matting_result_contours"/13B@0x10faf3e="dopamine_tuya"/2B@0x10e906c="fu"/7B@0x10f3cb9=
// "default"/14B@0x10fbda7="dopamine_style"/16B@0x10fe1c8="RetroAnime_style"/13B@0x10faf17=
// "chunjie_style"/14B@0x10fbdb5="Blindbox_style"/14B@0x10fbdc3="american_anime"/13B@0x10faf24=
// "colorful_tuya"/13B@0x10faf31="vintage_anime"/4B@0x10ea567="real"/8B@0x10f56a7="colorful"/
// 6B@0x10f252a="noface"；NoFilter 串组：6B@0x10f2506="360GPT"/6B@0x10f250c="360gpt"/
// 12B@0x10f9d71="total_tokens"/13B@0x10faed6="prompt_tokens"/49B@0x11289fa="messages参数过长，
// 消耗token长度需低于"/86B@0x1137d7e="messages参数过长或max_tokens参数值过大，两者消耗token长
// 度和需低于"/10B@0x10f7cd2="is_vip_qid"+VIP 九串 0x10f7c78..0x10f7cc8 连续 10B×9=
// "3429579045".."3429579053"；静态串头本轮 fresh 复核：0x1af1a10={0x1115440,33}"check param
// part param not allow:"（冒号尾）/0x1af1a20={0x10fbd8b,14}"content_filter"（新钉）/
// 0x1af1a30={0x110df7b,28}"check param model not allow:"/0x1af1a40={0x110df97,28}"check param
// range not allow "（尾空格）/0x1af1a50={0x1108894,24}"tokenizer update affect "（尾空格，新钉
// ——任务简报 21B 预填失准）/0x1af1a60={0x110f601,29}"pre report apikey not enough "（尾空格）/
// 0x1af1a70={0x110dfb3,28}"pre report apikey day limit "（尾空格）/0x1af1a80={0x110dfcf,28}
// "pre report apikey not exist "（尾空格，新钉）/0x1af1a90={0x1109c7a,25}"pre report apikey
// expire "（尾空格，新钉）/0x1af1aa0={0x1109c93,25}"pre report error unknown "（尾空格，新钉）/
// 0x1af1ab0={0x110dfeb,28}"check param range not allow:"（冒号尾）/0x1af1960={0x111b285,37}/
// 0x1af1b10={0x111e23f,39}/0x1af1980={0x10ea557,4}" err"/0x1af1990={0x10f565f,8}" errCode"/
// 0x1af1b00={0x10fbd99,14}"safety_checker"；QPS 静态记录 0x1b01828={1.0,"admManageApi",
// "GetKeyInfo","err",0}（freq 批 qpsAdmGetKeyInfoErr 同源复用）/0x1b018e8={1.0,"admManageApi",
// "PreReportUse","err",0}（B3 qpsAdmPreReportUseErr 同源复用）；helper nm 直证：0x474060=
// runtime.panicIndex（BoxTextGen 空 Boxes 边界检）、0xd17960=intid.RequestModelString、
// 0xd17720=intid.RequestIdString、0xd1a520=intid.PromptTokensInt、0xd1a820=intid.
// PromptOrgTokensInt、0xd17160=config.GetCnf、0x48d160=strconv.FormatInt、0x515200=
// strings.Index、0x416880/0x4166e0=mapassign/mapaccess2_fast64（AdsPicture int 键白名单）。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 八个同名受控占位（checkParamForImagesInPaint/
// checkParamForImagesSamClickMatting/checkParamForImagesAdsPicture/checkParamForImagesBoxTextGen/
// checkParamForImagesDoodle/checkParamForImagesColor/checkParamForImagesStyleTransfer/
// checkParamForNoFilter）须随本轮摘除（占位摘除统一由主会话执行），否则包级重复声明；w47 接线
// 断言占位 panic 串，随摘除同步失效。编译验证轮以独立 harness 副本摘占位完成（主仓 cores_w2.go
// 未触碰）。调用方 wrapper 八件已在 middle_param_validate.go 交付（(int,int,string) 三返回对接，
// 无 caller 变更）；checkParamRange（0xe64ce0）已交付于 middleware_handlers.go（签名对接）。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址（VIP QID 数字串为 asm 锚定的
// rodata 字面量复刻，非凭据）。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"strconv"
	"strings"
	"unicode/utf8"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	adm_manage_api_repo "app/internal/web/repository/api_repo/adm_manage_api_repo"
	adm_manage_api_entity "app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/service/chat_service"
	images_entity "app/internal/web/service/images_service/entity"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamForImagesInPaint — FUNC-0xe70f60（middle_param_validate.go:1962；body 3833B
// 0xe70f60..0xe71e59 excl（末条 JMP 0xe71e54+5B；asm header 口径 0xe71e58 含端弃采）/槽位 3840B；
// 673 指令；帧 0x578）。调用方 wrapper 闭包 FUNC-0xe69a40 @0xe69a77（rel32=0x74e4 自算 ✓）。
// InPaint 端点：绑定 + GetKeyInfo err 落穿（safety/白名单跳过，直落 SrcS3 段，报告未决 1 落定）
// + safety_checker 禁用 + 模型白名单 + SrcS3 双值白名单（非 nil 才查、map 才建）+ GetPreReportAction
// + PreReportUse 固定槽预占（Images=1/ImgW=512/ImgH=512）+ 预占 err zap 落 200 + 30104/30103→401
// 拒无日志。
func (m *middleware) checkParamForImagesInPaint(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe70f95→CALL 0xe70fa0；读体分支内重取 0xe70fb1-0xe70fc8）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP 0xe70fa2；nil→零值短路 0xe70fa9-0xe70faf）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe70fda/0xe70fe1）+ io.ReadAll 0x481b20（0xe70fee）；err 两丢弃
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7102c-0xe71033；itab 分流 0xe710d5/0xe7111a）
	reply := &images_entity.ImagesInPaintParam{}        // newobject 0x10890c0（0xe7114a-0xe71151；136B 9 字段）；*型 0xf15ce0（0xe7116d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe71166）；TEST RAX 0xe71184→JZ 0xe712ab 成功前跳
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe7118d/0xe71194）+ Mid fun[27]（0xe711ae）；log.Error 0xd1bea0（0xe71287，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe7128c/0xe71291）+ 36B@0x11199dc len 0x24（0xe71296/0xe7129d）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe712ab-0xe713d4；仅成功路执行）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe713e8）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7143b/0xe71443→CALL 0xe71460）；Errno [RSP+0x340]/副本基 [RSP+0x348]（0xe71462/0xe71493/0xe7149b + duffcopy 0x4746d0=128B ×2 0xe7148a/0xe714ca）；RateLimit@副本基+0x28=[RSP+0x370/0x378]
	if err != nil {                                                  // TEST RAX（0xe714d3→JNZ 0xe71579）
		// 错误不中止：打点+zap 后落穿 0xe71759（SrcS3 段入口——safety/白名单整段被跳过；报告未决 1 落定）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // Wrapper 全局 [0x22623b0]（0xe71591）+ CALL 0xcf9940（0xe715d1；静态记录 0x1b01828=freq 批同源，XMM0=1.0 0xe71598）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT（0xe715d6，型 0x1042620=*KeyInfoResponse，&admKeyInfo=[RSP+0x340]）+ json.Marshal 0x521c60（0xe715f4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger 0xd1b960（0xe71619）+ slicebytetostring 0x459800（0xe71683）+ zap 0xad58c0（0xe71754，EBX=2 Error 级 6 变参 [RSP+0x258..0x2b8)：msg 37B@0x1af1960 尾空格/string(b)/" err"4B@0x1af1980/err eface（R11=itab、型字 [itab+8] 0xe716c8）/" errCode"8B@0x1af1990/convT64(errCode) 0xe71708）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x38] CMP 0xe714e4 JNZ 0xe7150a——非 nil 即拒（不读 *值；entity SafetyChecker@0x38 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 静态串头 0x1af1a10/0x1af1b00（0xe71520/0xe7152f）；log.Error（0xe71555，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0x190/0x3e9（0xe7155a/0xe7155f）+ 26B@0x110b1e3 len 0x1a（0xe71564/0xe7156b）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x348+0x28（[RSP+0x370/0x378] 0xe714eb/0xe714f3）；元素 32B（ADD RDX,0x20 0xe71d02）；穷尽 JGE 0xe71d0c→0xe71d74
			if reply.Model == mm.Model { // reply.Model@+0x00/+0x08；memequal 0x407780（0xe71d2e，len 门 0xe71d12 短路）——无 RequestModelString 或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe71d74；命中路 0xe71d69 CMP i,len→JL 0xe71759 汇入 SrcS3 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe71d98）+ convTstring 0x40fd20（0xe71db8，值串装箱）；log.Error（0xe71e08，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0x190/0x3e9（0xe71e0d/0xe71e12）+ 32B@0x11139c5 len 0x20（0xe71e17/0xe71e1e）
		}
	}
	// SrcS3 白名单（asm 披露：Model.ptr 手装 [RSP+0x2b8]+duffcopy 0x4746d0=128B reply+8→[RSP+0x2c0..0x340)
	// 0xe71759-0xe7178a——按值收参小助手内联残迹，直读等价，同构披露保留；map 现建每次调用重建，
	// 非 nil 才建（0xe71793 CMP JZ 0xe71884 nil 直过门））
	if reply.SrcS3 != nil { // 副本基+0x48=[RSP+0x300]（0xe71793）——非 nil 才查（map 才建）
		m := map[string]bool{"aimember": true, "zhitu": true} // 现建 0xe717a6-0xe71852（hstruct 零清+hmap [RSP+0x4d8] duffzero 0x474379 0xe717ea+fastrand 0x45a600（0xe71803）+mapassign_faststr 0x417e60 ×2：键 "aimember"8B@0x10f569f len 0x8（0xe7181e/0xe71825）0xe7182a/键 "zhitu"5B@0x10eeee0 len 0x5（0xe71841/0xe71848）0xe7184d）
		if _, ok := m[*reply.SrcS3]; !ok {                    // 解引用 [RSP+0x300]→[RCX]/[RDI] 0xe7185d-0xe71860；mapaccess2_faststr 0x417a80（0xe71873）；TEST BL 0xe71878
			log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe71c9e）静态串头 0x1af1ab0={0x110dfeb,28 冒号尾}（0xe71cb4）；log.Error（0xe71cda，n=1——reason 不入日志）
			return 400, 1001, "非法参数src_s3"               // 0x190/0x3e9（0xe71cdf/0xe71ce4）+ 18B@0x1100a59 len 0x12（0xe71899/0xe7189e 经 [RSP+0xb0/0x100] 暂存 0xe71c8e/0xe71c96）
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（RAX=[RSP+0x590]/RBX=[RSP+0x598] 0xe718ad-0xe718c0→CALL 0xe718c0；报告「GetPreReportAction(c, <参>)」两参形勘误见文件头注）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x450..0x4e0)：duffzero 0x474379=48B（0xe718ea，LEA RDI,[RSP+0x450]+-0x30 对位）；未列字段 UseTokensReq/UseTokensRep/ReqId/UserId/Quality/OrgId 恒零
		KeyVal: apiKey,      // +0x00（0xe718f3/0xe71903）
		Model:  reply.Model, // +0x10 值串直读（0xe7191b/0xe7191e）
		Images: 1,           // +0x30 立即数 0x1（0xe71932）
		ImgW:   512,         // +0x38 立即数 0x200（0xe7194a）
		ImgH:   512,         // +0x40 立即数 0x200（0xe7193e；asm 装配序 ImgH 先于 ImgW=编译器重排，源序按声明）
		Action: action,      // +0x68（0xe71956/0xe7195e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe7196e/0xe71976）；duffcopy 0x4746c2=144B 拷出参区（0xe7198f）；CALL 0xe719ab；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe719ad-0xe719c5）
	if err2 != nil {                                            // TEST RSI（0xe719cd→JNZ 0xe71a95）
		// 错误不中止：打点+Marshal+zap 后直落 200 放行（zap CALL 0xe71c74→0xe71c79 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe71aed；静态记录 0x1b018e8=B3 qpsAdmPreReportUseErr 同源，XMM0=1.0 0xe71ab4）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760=*PreReportUseResponse（0xe71af2，&resp=[RSP+0x1a8]）+ Marshal（0xe71b10）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe71b35）+ zap（0xe71c74，6 变参 [RSP+0x1f8..0x258)，msg 39B@0x1af1b10 尾空格/同 " err"/err2（itab+8 型字）/ " errCode" 形）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe719e0 JZ 0xe71a63）——无日志直返（报告「三岔 1006/1004」方位序勘误见文件头注）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe71a82）/EBX=0x3ec（0xe71a87）；mapaccess1_fast64 全局 [0x2262398] 型 0xf8f2c0 键 0x3ec（0xe71a63-0xe71a76）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe719e9 JZ 0xe71a31）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe71a50）/EBX=0x3ee（0xe71a55）；mapaccess 键 0x3ee（0xe71a31-0xe71a44）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe719f5）+ fun[43]@itab+0x170（0xe71a02）+ 键 22B@0x1105cac（0xe71a09/0xe71a25 ECX=0x16）；JMP 0xe71c79
	}
	return 200, 0, "" // 0xc8/0/0（0xe71c79-0xe71c82）；morestack 存根 0xe71e2c 区
}

// checkParamForImagesSamClickMatting — FUNC-0xe735a0（middle_param_validate.go:2179；body 3833B
// 0xe735a0..0xe74499 excl（末条 JMP 0xe74494+5B）/槽位 3840B；673 指令；帧 0x610）。调用方
// wrapper 闭包 FUNC-0xe6a280 @0xe6a2b7（rel32=0x92e4 自算 ✓）。SamClickMatting 端点：绑定 +
// GetKeyInfo err 落穿（safety/白名单跳过，直落 output_format 段，报告成立 ✓）+ safety_checker
// 禁用 + 模型白名单 + output_format 双值白名单（非 nil 才查）+ ClickFinish bool 门控预占块
// （false 直返 200 不预占，真才 GetPreReportAction+PreReportUse+三岔/Set——全家族唯一条件预占）
// + 预占 err zap 落 200。
func (m *middleware) checkParamForImagesSamClickMatting(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe735d5→CALL 0xe735e0；读体分支内重取 0xe735f1-0xe73608）
	var bodyBytes []byte
	if req.Body != nil { // 0xe735e2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe7361a/0xe73621）+ io.ReadAll（0xe7362e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))  // 回卷①（0xe7366c-0xe73673；itab 分流 0xe73715/0xe7375a）
	reply := &images_entity.ImagesSamClickMattingParam{} // newobject 0x10afe40（0xe7378a-0xe73791；264B 17 字段）；*型 0xf15ea0（0xe737ad）
	if err := c.ShouldBindJSON(reply); err != nil {      // fun[50]@itab+0x1a8（0xe7379e）；TEST RAX 0xe737c4→JZ 0xe738eb 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe737cd-0xe737d4 + fun[27]（0xe737ee；报告 fun[39] RequestID 槽位号勘误见文件头注）；log.Error（0xe738c7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe738cc-0xe738dd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe738eb-0xe73a14）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe73a28）→[RSP+0x160/0xf8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe73a7b/0xe73a83→CALL 0xe73aa0）；Errno [RSP+0x2d0]/副本基 [RSP+0x2d8]（0xe73aa2/0xe73adb + duffcopy 0x4746d0=128B ×2 0xe73aca/0xe73b0a）；RateLimit@副本基+0x28=[RSP+0x300/0x308]
	if err != nil {                                                  // TEST RAX（0xe73b13→JNZ 0xe73bbc）
		// 错误不中止：打点+zap 后落穿 0xe73d99（output_format 段入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe73bd4）+ CALL 0xcf9940（0xe73c14；0x1b01828 同源，XMM0=1.0 0xe73bdb）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe73c19，&admKeyInfo=[RSP+0x2d0]）+ Marshal（0xe73c37）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe73c60）+ zap（0xe73d94，6 变参 [RSP+0x270..0x2d0) 同 InPaint 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0xa8] CMP 0xe73b24 JNZ 0xe73b4d——非 nil 即拒（entity SafetyChecker@0xa8 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe73b63/0xe73b72；log.Error（0xe73b98，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe73b9d-0xe73bae
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x2d8+0x28（[RSP+0x300/0x308] 0xe73b2e/0xe73b36）；元素 32B（ADD RDX,0x20 0xe74342）；穷尽 JGE 0xe7434c→0xe743b4
			if reply.Model == mm.Model { // memequal 0x407780（0xe7436e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe743b4；命中路 0xe743a9 CMP i,len→JL 0xe73d99 汇入 output_format 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe743d8）+ convTstring（0xe743f8）；log.Error（0xe74448，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe7444d-0xe7445e
		}
	}
	// output_format 门（asm 披露：Model.ptr 手装 [RSP+0x508]+duffcopy 0x474660=256B reply+8→
	// [RSP+0x510..0x610) 0xe73d99-0xe73dca——264B 按值副本内联残迹（0x474740 锚点自算新钉），直读等价）
	if reply.OutputFormat != nil { // 副本基+0xb0=[RSP+0x5b8]（0xe73dd3）CMP JZ 0xe73ec4——非 nil 才查（map 才建）
		m := map[string]bool{"matting_result": true, "matting_result_contours": true} // 现建 0xe73de6-0xe73e92（键 "matting_result"14B@0x10fbdd1 len 0xe（0xe73e5e/0xe73e65）0xe73e6a/键 "matting_result_contours"23B@0x11072bb len 0x17（0xe73e81/0xe73e88）0xe73e8d）
		if _, ok := m[*reply.OutputFormat]; !ok {                                     // 解引用 [RSP+0x5b8]→[RCX]/[RDI] 0xe73e9d-0xe73ea0；mapaccess2_faststr 0x417a80（0xe73eb3）；TEST BL 0xe73eb8
			log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe742de）静态串头 0x1af1ab0（0xe742f4）；log.Error（0xe7431a，n=1——reason 不入日志）
			return 400, 1001, "非法参数output_format"        // 0x190/0x3e9（0xe7431f/0xe74324）+ 25B@0x1109cc5 len 0x19（0xe73ed9/0xe73ede 经 [RSP+0xb0/0x110] 暂存 0xe742ce/0xe742d6）
		}
	}
	if !reply.ClickFinish { // [reply+0xa0] CMP byte 0xe73eed JZ 0xe742b9——false 直落 200（本预占块整段跳过，全家族唯一条件预占）
		return 200, 0, "" // 0xc8/0/0（0xe742b9-0xe742c2）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe73efa-0xe73f0a→CALL 0xe73f0a）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x3e0..0x470)：duffzero 0x474379（0xe73f2a）；恒零槽同 InPaint
		KeyVal: apiKey,      // +0x00（0xe73f33/0xe73f43）
		Model:  reply.Model, // +0x10（0xe73f5b/0xe73f5e）
		Images: 1,           // +0x30（0xe73f72）
		ImgW:   512,         // +0x38（0xe73f8a）
		ImgH:   512,         // +0x40（0xe73f7e；装配序同前编译器重排）
		Action: action,      // +0x68（0xe73f96/0xe73f9e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe73fae/0xe73fb6）；duffcopy 0x4746c2（0xe73fcf）；CALL 0xe73feb；RAX=Errno→[RSP+0x1c0]/RDI=Pid→[RSP+0x1d8]/RSI=err2.itab/R9=errCode2（0xe73fed-0xe74005）
	if err2 != nil {                                            // TEST RSI（0xe7400d→JNZ 0xe740d5）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe7412d；0x1b018e8 同源，XMM0=1.0 0xe740f4）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe74132，&resp=[RSP+0x1c0]）+ Marshal（0xe74150）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe74175）+ zap（0xe742b4，msg 0x1af1b10 @0xe741c2）→直落 0xe742b9
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe74020 JZ 0xe740a3）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe740c2）/EBX=0x3ec（0xe740c7）；mapaccess 键 0x3ec（0xe740a3-0xe740b6）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe74029 JZ 0xe74071）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe74090）/EBX=0x3ee（0xe74095）；mapaccess 键 0x3ee（0xe74071-0xe74084）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe74035）+ fun[43]@itab+0x170（0xe74042）+ 键 22B@0x1105cac（0xe74049/0xe74065）；JMP 0xe742b9
	}
	return 200, 0, "" // 0xc8/0/0（0xe742b9-0xe742c2）；morestack 存根 0xe7446c 区
}

// checkParamForImagesAdsPicture — FUNC-0xe6f240（middle_param_validate.go:1795；body 3897B
// 0xe6f240..0xe70179 excl（末条 JMP 0xe70174+5B）/槽位 3904B；688 指令；帧 0x528）。调用方
// wrapper 闭包 FUNC-0xe694c0 @0xe694f7（rel32=0x5d44 自算 ✓）。AdsPicture 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 Whratio 段）+ safety_checker 禁用 + 模型白名单 + Whratio
// map[int]bool 六键白名单 {0,161,56,100,178,235}（家族唯一 int 键；map 无 nil 前置门先建，nil 检
// 在后——与 string 白名单核异形）+ GetPreReportAction + PreReportUse 固定槽预占（Images=1/
// ImgW=512/ImgH=512；Samples 不参与——任务疑点「Samples 覆盖块」否证见文件头注）+ 预占 err zap
// 落 200 + 30104/30103→401 拒无日志。Kw/Samples/Src 核心未强制（tag 层 only，报告同判 ✓）。
func (m *middleware) checkParamForImagesAdsPicture(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe6f275→CALL 0xe6f280；读体分支内重取 0xe6f291-0xe6f2a8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe6f282
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe6f2ba/0xe6f2c1）+ io.ReadAll（0xe6f2ce）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe6f30c-0xe6f313；itab 分流 0xe6f3b5/0xe6f3fa）
	reply := &images_entity.ImagesAdsPictureParam{}     // newobject 0x1073fa0（0xe6f42a-0xe6f431；120B 7 字段）；*型 0xf15aa0（0xe6f44d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe6f43e）；TEST RAX 0xe6f464→JZ 0xe6f58b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe6f46d-0xe6f474 + fun[27]（0xe6f48e）；log.Error（0xe6f567，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe6f56c-0xe6f57d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6f58b-0xe6f6b4）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe6f6c8）→[RSP+0x1a0/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe6f71b/0xe6f723→CALL 0xe6f740）；Errno [RSP+0x388]/副本基 [RSP+0x390]（0xe6f742/0xe6f746/0xe6f77b + duffcopy 0x4746d0=128B ×2 0xe6f76a/0xe6f7aa）；RateLimit@副本基+0x28=[RSP+0x3b8/0x3c0]
	if err != nil {                                                  // TEST RAX（0xe6f7b3→JNZ 0xe6f859）
		// 错误不中止：打点+zap 后落穿 0xe6fa39（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe6f871）+ CALL 0xcf9940（0xe6f8b1；0x1b01828 同源，XMM0=1.0 0xe6f878）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe6f8b6，&admKeyInfo=[RSP+0x388]）+ Marshal（0xe6f8d4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe6f8f9）+ zap（0xe6fa34，6 变参 [RSP+0x2b0..0x310) 同 InPaint 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x40] CMP 0xe6f7c4 JNZ 0xe6f7ea——非 nil 即拒（entity SafetyChecker@0x40 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe6f800/0xe6f80f；log.Error（0xe6f835，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe6f83a-0xe6f84b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x390+0x28（[RSP+0x3b8/0x3c0] 0xe6f7cb/0xe6f7d3）；元素 32B（ADD RDX,0x20 0xe70022）；穷尽 JGE 0xe7002c→0xe70094
			if reply.Model == mm.Model { // memequal 0x407780（0xe7004e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe70094；命中路 0xe70089 CMP i,len→JL 0xe6fa39 汇入 Whratio 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe700b8）+ convTstring（0xe700d8）；log.Error（0xe70128，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe7012d-0xe7013e
		}
	}
	// Whratio 白名单（asm 披露：Model.ptr 手装 [RSP+0x310]+duffcopy 0x4746de=112B reply+8→
	// [RSP+0x318..0x388) 0xe6fa39-0xe6fa6a——120B 按值副本内联残迹，直读等价；map[int]bool 型
	// 0xf8e9c0，mapassign_fast64 0x416880/mapaccess2_fast64 0x4166e0——家族唯一 int 键白名单）
	whratioSet := map[int]bool{0: true, 161: true, 56: true, 100: true, 178: true, 235: true} // 现建 0xe6fa73-0xe6fb85（无 nil 前置门——先建后检与 string 白名单核异形；六键 ECX=0x0/0xa1(161)/0x38(56)/0x64(100)/0xb2(178)/0xeb(235) 逐次 mapassign+byte[RAX]=1）
	if reply.Whratio != nil {                                                                 // 副本基+0x20=[RSP+0x330]（0xe6fb88）TEST JZ 0xe6fbb0——nil 过门
		if _, ok := whratioSet[*reply.Whratio]; !ok { // 解引用 [RSP+0x330]→[RCX] 0xe6fb95；mapaccess2_fast64 0x4166e0（0xe6fba7）；TEST BL 0xe6fbac
			log.Error(c, "check param range not allow:")             // [1]iface 0xf4c840（0xe6ffbe）静态串头 0x1af1ab0（0xe6ffd4）；log.Error（0xe6fffa，n=1——reason 不入日志）
			return 400, 1001, "whratio参数值应为0,161,56,100,178,235中的一个" // 0x190/0x3e9（0xe6ffff/0xe70004）+ 54B@0x112c8da len 0x36（0xe6fbbd/0xe6fbc2 经 [RSP+0xb0/0x158] 暂存 0xe6ffae/0xe6ffb6）
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe6fbd1-0xe6fbe1→CALL 0xe6fbe1）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x498..0x528)：duffzero 0x474379（0xe6fc0a）；恒零槽同 InPaint
		KeyVal: apiKey,      // +0x00（0xe6fc13/0xe6fc23）
		Model:  reply.Model, // +0x10（0xe6fc3b/0xe6fc3e）
		Images: 1,           // +0x30（0xe6fc52）
		ImgW:   512,         // +0x38（0xe6fc6a）
		ImgH:   512,         // +0x40（0xe6fc5e；装配序同前编译器重排）
		Action: action,      // +0x68（0xe6fc76/0xe6fc7e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe6fc8e/0xe6fc96）；duffcopy 0x4746c2（0xe6fcaf）；CALL 0xe6fccb；RAX=Errno→[RSP+0x200]/RDI=Pid→[RSP+0x218]/RSI=err2.itab/R9=errCode2（0xe6fccd-0xe6fce5）
	if err2 != nil {                                            // TEST RSI（0xe6fced→JNZ 0xe6fdb5）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe6fe0d；0x1b018e8 同源，XMM0=1.0 0xe6fdd4）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe6fe12，&resp=[RSP+0x200]）+ Marshal（0xe6fe30）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe6fe55）+ zap（0xe6ff94，msg 0x1af1b10 @0xe6fea2）→直落 0xe6ff99
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe6fd00 JZ 0xe6fd83）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe6fda2）/EBX=0x3ec（0xe6fda7）；mapaccess 键 0x3ec（0xe6fd83-0xe6fd96）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe6fd09 JZ 0xe6fd51）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe6fd70）/EBX=0x3ee（0xe6fd75）；mapaccess 键 0x3ee（0xe6fd51-0xe6fd64）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6fd15）+ fun[43]@itab+0x170（0xe6fd22）+ 键 22B@0x1105cac（0xe6fd29/0xe6fd45）；JMP 0xe6ff99
	}
	return 200, 0, "" // 0xc8/0/0（0xe6ff99-0xe6ffa2）；morestack 存根 0xe7014c 区
}

// checkParamForImagesBoxTextGen — FUNC-0xe6c680（middle_param_validate.go:1543；body 3973B
// 0xe6c680..0xe6d605 excl（末条 JMP 0xe6d600+5B）/槽位 4000B；722 指令；帧 0x4c0）。调用方
// wrapper 闭包 FUNC-0xe68c80 @0xe68cb7（rel32=0x39c4 自算 ✓）。BoxTextGen 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落四检段）+ safety_checker 禁用 + 模型白名单 + Prompt rune 数
// ≤500 + Boxes 逐内层 len==4 + Phrases.len == len(Boxes[0])/4（空 Boxes panic=原行为，勘误见
// 文件头注）+ Samples [1,4] + Model 枚举 Action 闸（三值外 Action 置空串，报告漏检）+
// GetPreReportAction + PreReportUse 固定槽预占 + 预占 err zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesBoxTextGen(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe6c6b5→CALL 0xe6c6c0；读体分支内重取 0xe6c6d1-0xe6c6e8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe6c6c2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe6c6fa/0xe6c701）+ io.ReadAll（0xe6c70e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe6c74c-0xe6c753；itab 分流 0xe6c7f5/0xe6c83a）
	reply := &images_entity.ImagesBoxTextGenParam{}     // newobject 0x107eaa0（0xe6c86a-0xe6c871；152B 8 字段）；*型 0xf15b20（0xe6c88d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe6c87e）；TEST RAX 0xe6c8a4→JZ 0xe6c9cb 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe6c8ad-0xe6c8b4 + fun[27]（0xe6c8ce）；log.Error（0xe6c9a7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe6c9ac-0xe6c9bd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6c9cb-0xe6caf4）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe6cb08）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe6cb53/0xe6cb5b→CALL 0xe6cb80）；Errno [RSP+0x288]/副本基 [RSP+0x290]（0xe6cb82/0xe6cb86/0xe6cbbb + duffcopy 0x4746d0 ×2 0xe6cbaa/0xe6cbea）；RateLimit@副本基+0x28=[RSP+0x2b8/0x2c0]
	if err != nil {                                                  // TEST RAX（0xe6cbf3→JNZ 0xe6cc99）
		// 错误不中止：打点+zap 后落穿 0xe6ce79（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe6ccb1）+ CALL 0xcf9940（0xe6ccf1；0x1b01828 同源，XMM0=1.0 0xe6ccb8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe6ccf6，&admKeyInfo=[RSP+0x288]）+ Marshal（0xe6cd14）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe6cd39）+ zap（0xe6ce74，6 变参 [RSP+0x228..0x288) 同 InPaint 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x60] CMP 0xe6cc04 JNZ 0xe6cc2a——非 nil 即拒（entity SafetyChecker@0x60 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe6cc40/0xe6cc4f；log.Error（0xe6cc75，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe6cc7a-0xe6cc8b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x290+0x28（[RSP+0x2b8/0x2c0] 0xe6cc0b/0xe6cc13）；元素 32B（ADD RDX,0x20 0xe6d4a9）；穷尽 JGE 0xe6d4b3→0xe6d51d
			if reply.Model == mm.Model { // memequal 0x407780（0xe6d4d5）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe6d51d；命中路 0xe6d512 CMP i,len→JL 0xe6ce79 汇入四检段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe6d544）+ convTstring（0xe6d564）；log.Error（0xe6d5b4，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe6d5b9-0xe6d5ca
		}
	}
	// 四检段（asm 披露：Model.ptr 手装 [RSP+0x428]+duffcopy 0x4746c2=144B reply+8→[RSP+0x430..0x4c0)
	// 0xe6ce79-0xe6ceaf——152B 按值副本内联残迹，直读等价；四检共享失败门 0xe6cf00（TEST AL→
	// JNZ 0xe6d38e 失败块 log n=1+400/1001/reason，failed/reason 暂存 [RSP+0xb0/0x100]），首败短路）
	if utf8.RuneCountInString(reply.Prompt) > 500 { // 副本基+0x10/+0x18=[RSP+0x438/0x440]（0xe6ceb3）→ countrunes 0x468f20（0xe6cec6）CMP 0x1f4 JG 0xe6ceed；报告漏检项补齐见文件头注
		log.Error(c, "check param range not allow:")
		return 400, 1001, "prompt参数最多500个字符" // 30B@0x1110e1b len 0x1e（0xe6cef2/0xe6cef7）
	}
	for _, box := range reply.Boxes { // 副本基+0x20/+0x28=[RSP+0x448/0x450]（0xe6ced3-0xe6cee6）；循环 0xe6d409-0xe6d429（步长 0x18=内层 []float64 头）
		if len(box) != 4 { // CMP [RDX+0x8],0x4（0xe6d411）JZ 下一元素
			log.Error(c, "check param range not allow:")
			return 400, 1001, "boxes参数应为4个坐标值" // 30B@0x1110e39 len 0x1e（0xe6d41d/0xe6d422）
		}
	}
	// 对应检（asm 直证勘误见文件头注：比较对象=Phrases.len vs Boxes[0].len>>2；无 len>0 门，
	// 空 Boxes→panicIndex=Go 下标越界 panic，落码取直接下标保原行为）
	if len(reply.Phrases) != len(reply.Boxes[0])/4 { // 0xe6d433-0xe6d448：[RSI+0x8]=Boxes[0].len SHR 0x2（0xe6d437）+ CMP Phrases.len@副本基+0x40=[RSP+0x468]；len(Boxes)==0 路 JBE 0xe6d49f→CALL 0x474060=runtime.panicIndex（nm 直证，RAX=0/RCX=0）
		log.Error(c, "check param range not allow:")
		return 400, 1001, "boxes的4个坐标值应与phrases参数一一对应" // 52B@0x112b0ff len 0x34（0xe6d44f/0xe6d454）
	}
	if reply.Samples != nil && (*reply.Samples < 1 || *reply.Samples > 4) { // 副本基+0x50=[RSP+0x478]（0xe6d465）TEST nil JZ 0xe6d494 过门 + 解引用 DEC 0xe6d475/CMP 0x3 JBE 0xe6d47c——无符号融合 (u64)(v-1)>3 ≡ v∉[1,4]
		log.Error(c, "check param range not allow:")
		return 400, 1001, "samples参数应>=1，<=4" // 25B@0x1109cac len 0x19（0xe6d483/0xe6d488）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe6cf08-0xe6cf18→CALL 0xe6cf18）——asm 先取 action 装槽后比对清零，落码按此序
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x398..0x428)：duffzero 0x474379（0xe6cf33）；恒零槽同 InPaint
		KeyVal: apiKey,      // +0x00（0xe6cf3c/0xe6cf4c）
		Model:  reply.Model, // +0x10（0xe6cf64/0xe6cf67）
		Images: 1,           // +0x30（0xe6cf7b）
		ImgW:   512,         // +0x38（0xe6cf93）
		ImgH:   512,         // +0x40（0xe6cf87；装配序同前编译器重排）
		Action: action,      // +0x68（0xe6cf9f/0xe6cfa7）
	}
	switch reply.Model { // Model 枚举 Action 闸（0xe6cfaf-0xe6d049：len 门 0xb + 内联立即数三连比 0x30535f5643303633="360CV_S0"+0x565f"_V"+0x35"5" @0xe6cfc0-0xe6cfdd / 0x30435f5643303633="360CV_C0…" @0xe6cff1-0xe6d013 / 0x30575f5643303633="360CV_W0…" @0xe6d028-0xe6d047——报告漏检项补齐见文件头注）
	case "360CV_S0_V5": // 命中 → JZ 0xe6d052 保留 Action
	case "360CV_C0_V5":
	case "360CV_W0_V5":
	default:
		pre.Action = "" // 非白名单 Model：MOVUPS XMM15 清零 [RSP+0x400]（0xe6d049）——预占 Action 空串
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe6d05a/0xe6d062）；duffcopy 0x4746c2（0xe6d08a）；CALL 0xe6d0a3；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe6d0a5-0xe6d0bd）
	if err2 != nil {                                            // TEST RSI（0xe6d0c5→JNZ 0xe6d199）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe6d1f1；0x1b018e8 同源，XMM0=1.0 0xe6d1b8）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe6d1f6，&resp=[RSP+0x1a8]）+ Marshal（0xe6d214）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe6d239）+ zap（0xe6d374，msg 0x1af1b10 @0xe6d282）→直落 0xe6d379
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe6d0e0 JZ 0xe6d167）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe6d186）/EBX=0x3ec（0xe6d18b）；mapaccess 键 0x3ec（0xe6d167-0xe6d17a）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe6d0ed JZ 0xe6d135）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe6d154）/EBX=0x3ee（0xe6d159）；mapaccess 键 0x3ee（0xe6d135-0xe6d148）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6d0f9）+ fun[43]@itab+0x170（0xe6d106）+ 键 22B@0x1105cac（0xe6d10d/0xe6d129）；JMP 0xe6d379
	}
	return 200, 0, "" // 0xc8/0/0（0xe6d379-0xe6d382）；morestack 存根 0xe6d5d8 区
}

// checkParamForImagesDoodle — FUNC-0xe6a780（middle_param_validate.go:1371；body 4121B
// 0xe6a780..0xe6b799 excl（末条 JMP 0xe6b794+5B）/槽位 4128B；737 指令；帧 0x580）。调用方
// wrapper 闭包 FUNC-0xe68700 @0xe68737（rel32=0x2044 自算 ✓）。Doodle 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落三检段）+ safety_checker 禁用 + 模型白名单 + Prompt rune 数
// ≤500（位序先于 Style 白名单——报告位序误书/漏检勘误见文件头注）+ Style 双值白名单
// {dopamine_tuya,fu}（非 nil 才查）+ fu 条件触发二次 countrunes ≤4 + Model 枚举 Action 闸（报告
// 漏检）+ GetPreReportAction + PreReportUse 固定槽预占 + 预占 err zap 落 200 + 30104/30103→401
// 拒无日志。
func (m *middleware) checkParamForImagesDoodle(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe6a7b5→CALL 0xe6a7c0；读体分支内重取 0xe6a7d1-0xe6a7e8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe6a7c2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe6a7fa/0xe6a801）+ io.ReadAll（0xe6a80e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe6a84c-0xe6a853；itab 分流 0xe6a8f5/0xe6a93a）
	reply := &images_entity.ImagesDoodleParam{}         // newobject 0x107ebc0（0xe6a96a-0xe6a971；128B 8 字段）；*型 0xf15c20（0xe6a98d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe6a97e/0xe6a986→CALL 0xe6a9a2）；TEST RAX 0xe6a9a4→JZ 0xe6aacb 成功前跳
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe6a9ad/0xe6a9b4）+ Mid fun[27]（0xe6a9ce→CALL 0xe6a9dd）；log.Error（0xe6aaa7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe6aaac/0xe6aab1）+ 36B@0x11199dc len 0x24（0xe6aab6/0xe6aabd）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6aacb-0xe6abf4 区）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe6ac08）→[RSP+0x158/0xf0]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe6ac5b/0xe6ac63→CALL 0xe6ac80）；Errno [RSP+0x348]/副本基 [RSP+0x350]（0xe6ac82/0xe6ac86/0xe6acbb + duffcopy 0x4746d0 ×2 0xe6acaa/0xe6acea）；RateLimit@副本基+0x28=[RSP+0x378/0x380]
	if err != nil {                                                  // TEST RAX（0xe6acf3→JNZ 0xe6ad99）
		// 错误不中止：打点+zap 后落穿 0xe6af79（全值副本+prompt 检入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe6adb1）+ CALL 0xcf9940（0xe6adf1；0x1b01828 同源，XMM0=1.0 0xe6adb8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe6adf6，&admKeyInfo=[RSP+0x348]）+ Marshal（0xe6ae14）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe6ae39）+ zap（0xe6af74，6 变参 [RSP+0x268..0x2c8) 同 InPaint 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x38] CMP 0xe6ad04 JNZ 0xe6ad2a——非 nil 即拒（entity SafetyChecker@0x38 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe6ad40/0xe6ad4f；log.Error（0xe6ad75，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe6ad7a-0xe6ad8b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x350+0x28（[RSP+0x378/0x380] 0xe6ad0b/0xe6ad13）；元素 32B（ADD RDX,0x20 0xe6b642）；穷尽 JGE 0xe6b64c→0xe6b6b4
			if reply.Model == mm.Model { // memequal 0x407780（0xe6b66e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe6b6b4；命中路 0xe6b6a9 CMP i,len→JL 0xe6af79 汇入三检段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe6b6d8）+ convTstring（0xe6b6f8）；log.Error（0xe6b748，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe6b74d-0xe6b75e
		}
	}
	// 三检段（asm 披露：duffcopy 0x4746d0=128B reply→[RSP+0x2c8..0x348) 0xe6af79-0xe6af93——全值
	// 副本无 Model.ptr 手装（128B 整拷），直读等价；三检共享失败门 0xe6b140（TEST AL→JNZ 0xe6b5ce
	// 失败块 log n=1+400/1001/reason，暂存 [RSP+0xb0/0x108]）；位序 asm 直证=prompt500 → Style
	// 白名单 → fu 条件检）
	if utf8.RuneCountInString(reply.Prompt) > 500 { // 副本基+0x10/+0x18=[RSP+0x2d8/0x2e0]（0xe6af9c）→ countrunes 0x468f20（0xe6afac）CMP 0x1f4 JLE 0xe6afcf 过；报告「Prompt 500 核心未检」勘误见文件头注
		log.Error(c, "check param range not allow:")
		return 400, 1001, "prompt参数最多500个字符" // 30B@0x1110e1b len 0x1e（0xe6afbe/0xe6afc3）
	}
	if reply.Style != nil { // 副本基+0x40=[RSP+0x308]（0xe6afcf）TEST JZ 0xe6b127——非 nil 才查（map 才建）
		m := map[string]bool{"dopamine_tuya": true, "fu": true} // 现建 0xe6afde-0xe6b092（键 "dopamine_tuya"13B@0x10faf3e len 0xd（0xe6b05e/0xe6b065）0xe6b06a/键 "fu"2B@0x10e906c len 0x2（0xe6b081/0xe6b088）0xe6b08d）
		if _, ok := m[*reply.Style]; !ok {                      // 解引用 [RSP+0x308]→[RCX]@0xe6b09d 存 [RSP+0x120]/[RDI]@0xe6b0a8 存 [RSP+0xb8]；mapaccess2_faststr 0x417a80（0xe6b0c3）；TEST BL 0xe6b0c8
			log.Error(c, "check param range not allow:")
			return 400, 1001, "style参数指定的风格不支持" // 35B@0x111819a len 0x23（0xe6b134/0xe6b139）
		}
		if *reply.Style == "fu" && utf8.RuneCountInString(reply.Prompt) > 4 { // 0xe6b0cc-0xe6b109：len==2（CMP [RSP+0xb8],0x2 JNZ 0xe6b10e 跳过）+ word [RCX],0x7566（"fu" LE，0xe6b0e2）+ 二次 countrunes（0xe6b100）CMP 0x4/SETG CL——报告「fu→prompt≤4」成立 ✓
			log.Error(c, "check param range not allow:")
			return 400, 1001, "prompt参数最多4个字符" // 28B@0x110e007 len 0x1c（0xe6b119/0xe6b11e）
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe6b148-0xe6b158→CALL 0xe6b158）——asm 先取 action 装槽后比对清零，落码按此序
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x458..0x4e8)：duffzero 0x474379（0xe6b173）；恒零槽同 InPaint
		KeyVal: apiKey,      // +0x00（0xe6b17c/0xe6b18c）
		Model:  reply.Model, // +0x10（0xe6b1a4/0xe6b1a7）
		Images: 1,           // +0x30（0xe6b1bb）
		ImgW:   512,         // +0x38（0xe6b1d3）
		ImgH:   512,         // +0x40（0xe6b1c7；装配序同前编译器重排）
		Action: action,      // +0x68（0xe6b1df/0xe6b1e7）
	}
	switch reply.Model { // Model 枚举 Action 闸（0xe6b1ef-0xe6b287：同 BoxTextGen 三立即数形——报告漏检项补齐见文件头注）
	case "360CV_S0_V5": // 命中 → JZ 0xe6b292 保留 Action
	case "360CV_C0_V5":
	case "360CV_W0_V5":
	default:
		pre.Action = "" // 非白名单 Model：MOVUPS XMM15 清零 [RSP+0x4c0]（0xe6b289）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe6b29a/0xe6b2a2）；duffcopy 0x4746c2（0xe6b2ca）；CALL 0xe6b2e3；RAX=Errno→[RSP+0x1b8]/RDI=Pid→[RSP+0x1d0]/RSI=err2.itab/R9=errCode2（0xe6b2e5-0xe6b2fd）
	if err2 != nil {                                            // TEST RSI（0xe6b305→JNZ 0xe6b3d9）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe6b431；0x1b018e8 同源，XMM0=1.0 0xe6b3f8）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe6b436，&resp=[RSP+0x1b8]）+ Marshal（0xe6b454）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe6b479）+ zap（0xe6b5b4，msg 0x1af1b10 @0xe6b4c2）→直落 0xe6b5b9
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe6b320 JZ 0xe6b3a7）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe6b3c6）/EBX=0x3ec（0xe6b3cb）；mapaccess 键 0x3ec（0xe6b3a7-0xe6b3ba）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe6b32d JZ 0xe6b375）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe6b394）/EBX=0x3ee（0xe6b399）；mapaccess 键 0x3ee（0xe6b375-0xe6b388）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6b339）+ fun[43]@itab+0x170（0xe6b346）+ 键 22B@0x1105cac（0xe6b34d/0xe6b369）；JMP 0xe6b5b9
	}
	return 200, 0, "" // 0xc8/0/0（0xe6b5b9-0xe6b5c2）；morestack 存根 0xe6b76c 区
}

// checkParamForImagesColor — FUNC-0xe75d80（middle_param_validate.go:2400；body 4153B
// 0xe75d80..0xe76db9 excl（末条 JMP 0xe76db4+5B）/槽位 4160B；724 指令；帧 0x640）。调用方
// wrapper 闭包 FUNC-0xe7d4e0 @0xe7d517（rel32=-0x779c 自算 ✓）。Color 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落双检段）+ safety_checker 禁用 + 模型白名单 + ColorType 双值
// 白名单 {real,colorful} + ApplyType 单值白名单 {noface}（双检 CL 标志汇合单出口，首败短路）+
// GetPreReportAction + PreReportUse 固定槽预占但 pre.Model 受 S0→C0 上报映射（比较对象=pre.Model
// 槽，reply.Model 不回写——全族唯一模型映射）+ 预占 err zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesColor(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe75db5→CALL 0xe75dc0；读体分支内重取 0xe75dd1-0xe75de8 区）
	var bodyBytes []byte
	if req.Body != nil { // 0xe75dc2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe75dfa/0xe75e01）+ io.ReadAll 0x481b20（0xe75e0e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe75e4c-0xe75e53；itab 分流 0xe75ef5/0xe75f3a）
	reply := &images_entity.ImagesColorParam{}          // newobject 0x1090780（0xe75f6a-0xe75f71；136B 10 字段）；*型 0xf15ba0（0xe75f8d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe75f7e/0xe75f86→CALL 0xe75fa2）；TEST RAX 0xe75fa4→JZ 0xe760cb 成功前跳
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe75fad/0xe75fb4）+ Mid fun[27]（0xe75fce→CALL 0xe75fdd）；log.Error（0xe760a7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe760ac/0xe760b1）+ 36B@0x11199dc len 0x24（0xe760b6/0xe760bd）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe760cb-0xe761f4 区）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe76208）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe76253/0xe7625b→CALL 0xe76280）；Errno [RSP+0x370]/副本基 [RSP+0x378]（0xe76282/0xe76286/0xe762bb + duffcopy 0x4746d0 ×2 0xe762aa/0xe762ea）；RateLimit@副本基+0x28=[RSP+0x3a0/0x3a8]
	if err != nil {                                                  // TEST RAX（0xe762f3→JNZ 0xe76399）
		// 错误不中止：打点+zap 后落穿 0xe76579（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe763b1）+ CALL 0xcf9940（0xe763f1；0x1b01828 同源，XMM0=1.0 0xe763b8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe763f6，&admKeyInfo=[RSP+0x370]）+ Marshal（0xe76414）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe76439）+ zap（0xe76574，6 变参 [RSP+0x288..0x2e8) 同 InPaint 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x30] CMP 0xe76304 JNZ 0xe7632a——非 nil 即拒（entity SafetyChecker@0x30 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe76340/0xe7634f；log.Error（0xe76375，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe7637a-0xe7638b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x378+0x28（[RSP+0x3a0/0x3a8] 0xe7630b/0xe76313）；元素 32B（ADD RDX,0x20 0xe76c62）；穷尽 JGE 0xe76c6c→0xe76cd4
			if reply.Model == mm.Model { // memequal 0x407780（0xe76c8e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe76cd4；命中路 0xe76cc9 CMP i,len→JL 0xe76579 汇入双检段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe76cf8）+ convTstring（0xe76d18）；log.Error（0xe76d68，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe76d6d-0xe76d7e
		}
	}
	// 双检段（asm 披露：Model.ptr 手装 [RSP+0x2e8]+duffcopy 0x4746d0=128B reply+8→[RSP+0x2f0..0x370)
	// 0xe76579-0xe765aa——按值收参小助手内联残迹，直读等价；两检共享失败块 0xe76bee（CL 标志汇合，
	// color_type miss 直跳失败装配 0xe767a4 短路 apply_type=else-if 语义））
	if reply.ColorType != nil { // 副本基+0x28=[RSP+0x310]（0xe765b3）CMP JZ 0xe766b0——非 nil 才查（map 才建）
		m := map[string]bool{"real": true, "colorful": true} // 现建 0xe765c6-0xe76672（键 "real"4B@0x10ea567 len 0x4（0xe7663e/0xe76645）0xe7664a/键 "colorful"8B@0x10f56a7 len 0x8（0xe76661/0xe76668）0xe7666d）
		if _, ok := m[*reply.ColorType]; !ok {               // 解引用 [RSP+0x310]→[RCX]/[RDI] 0xe7667d-0xe76680；mapaccess2_faststr 0x417a80（0xe76693）；TEST BL 0xe766a0
			log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe76bfe）静态串头 0x1af1ab0（0xe76c14）；log.Error（0xe76c3a，n=1——reason 不入日志）
			return 400, 1001, "非法参数color_type"           // 0x190/0x3e9（0xe76c3f/0xe76c44）+ 22B@0x1105d1a len 0x16（0xe767b1/0xe767b6 经 [RSP+0xb0/0x100] 暂存 0xe76bee/0xe76bf6）
		}
	}
	if reply.ApplyType != nil { // 副本基+0x38=[RSP+0x320]（0xe766b0）CMP JZ 0xe76781——非 nil 才查（map 才建）
		m := map[string]bool{"noface": true}   // 现建 0xe766bf-0xe7674f（键 "noface"6B@0x10f252a len 0x6（0xe7673e/0xe76745）0xe7674a）
		if _, ok := m[*reply.ApplyType]; !ok { // 解引用 [RSP+0x320]→[RCX]/[RDI] 0xe7675a-0xe7675d；mapaccess2_faststr 0x417a80（0xe76770）；TEST BL 0xe76775
			log.Error(c, "check param range not allow:")
			return 400, 1001, "非法参数apply_type" // 22B@0x1105d30 len 0x16（0xe76796/0xe7679b 同块暂存）
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe767c8-0xe767d8→CALL 0xe767d8）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x480..0x510)：duffzero 0x474379（0xe767f3）；恒零槽同 InPaint
		KeyVal: apiKey,      // +0x00（0xe767fc/0xe7680c）
		Model:  reply.Model, // +0x10（0xe76824/0xe76827）
		Images: 1,           // +0x30（0xe7683b）
		ImgW:   512,         // +0x38（0xe76853）
		ImgH:   512,         // +0x40（0xe76847；装配序同前编译器重排）
		Action: action,      // +0x68（0xe7685f/0xe76867）
	}
	if pre.Model == "360CV_S0_V5" { // 0xe7686f-0xe7689d：pre.Model 槽（[RSP+0x490/0x498]=pre 基+0x10）len==11+CMP 0x30535f5643303633+"_V"+'5'——比较对象=pre.Model 槽非原 reply.Model（asm 槽位直证）
		pre.Model = "360CV_C0_V5" // 11B@0x10f8d21（0xe7689f-0xe768ae ptr 直写+len 0xb）——仅预占上报映射，reply.Model 不回写（报告同判成立 ✓）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe768ba/0xe768c2）；duffcopy 0x4746c2（0xe768ea）；CALL 0xe76903；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe76905-0xe7691d）
	if err2 != nil {                                            // TEST RSI（0xe76925→JNZ 0xe769f9）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe76a51；0x1b018e8 同源，XMM0=1.0 0xe76a18）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe76a56，&resp=[RSP+0x1a8]）+ Marshal（0xe76a74）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe76a99 区）+ zap（0xe76bd4 对位，msg 0x1af1b10）→直落 0xe76bd9
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe76940 JZ 0xe769c7）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe769e6）/EBX=0x3ec（0xe769eb）；mapaccess 键 0x3ec（0xe769c7-0xe769da）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe7694d JZ 0xe76995）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe769b4）/EBX=0x3ee（0xe769b9）；mapaccess 键 0x3ee（0xe76995-0xe769a8）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe76959）+ fun[43]@itab+0x170（0xe76966）+ 键 22B@0x1105cac（0xe7696d/0xe76989）；JMP 0xe76bd9
	}
	return 200, 0, "" // 0xc8/0/0（0xe76bd9-0xe76be2）；morestack 存根 0xe76d96 区
}

// checkParamForImagesStyleTransfer — FUNC-0xe675e0（middle_param_validate.go:1060；body 4249B
// 0xe675e0..0xe68679 excl（末条 JMP 0xe68674+5B）/槽位 4256B；752 指令；帧 0x568）。调用方
// wrapper 闭包 FUNC-0xe673a0 @0xe673d7（rel32=0x204 自算 ✓）。StyleTransfer 端点：绑定 + GetKeyInfo
// err 落穿（家族标准落穿形——报告「本核独有」降格，见文件头注）+ safety_checker 禁用 + 模型白名单
// + Style 8 值白名单（string 无 nil 门，map 现建）+ GetPreReportAction + PreReportUse 固定槽预占
// 但受双重闸：Style=="default" → pre.Model 映射 "360CV_S0_V5" 且 pre.Action 覆写 "AI_iti"（比较
// 对象=Style——报告 Model 误书勘误见文件头注）；reply.Model 三值枚举外 Action 清零 + 预占 err
// zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesStyleTransfer(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe67615→CALL 0xe67620；读体分支内重取 0xe67638-0xe67648 区）
	var bodyBytes []byte
	if req.Body != nil { // 0xe67622
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe6765a/0xe67661）+ io.ReadAll 0x481b20（0xe6766e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe676ac-0xe676b3；itab 分流 0xe67755/0xe6779a）
	reply := &images_entity.ImagesStyleTransferParam{}  // newobject 0x1074300（0xe677ca-0xe677d1；120B 7 字段）；*型 0xf15f20（0xe677ed）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe677de/0xe677e6→CALL 0xe67802）；TEST RAX 0xe67804→JZ 0xe6792b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe6780d/0xe67814）+ Mid fun[27]（0xe6782e→CALL 0xe6783d）；log.Error（0xe67907，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe6790c/0xe67911）+ 36B@0x11199dc len 0x24（0xe67916/0xe6791d）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6792b-0xe67ab5 区）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe67a68）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe67abb/0xe67ac3→CALL 0xe67ae0）；Errno [RSP+0x330]/副本基 [RSP+0x338]（0xe67ae2/0xe67ae6/0xe67b1b + duffcopy 0x4746d0 ×2 0xe67b0a/0xe67b4a）；RateLimit@副本基+0x28=[RSP+0x360/0x368]
	if err != nil {                                                  // TEST RAX（0xe67b53→JNZ 0xe67bf9）——落穿形=家族标准（报告「本核独有」降格见文件头注）
		// 错误不中止：打点+zap 后落穿 0xe67dd9（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe67c11）+ CALL 0xcf9940（0xe67c51；0x1b01828 同源，XMM0=1.0 0xe67c18）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe67c56，&admKeyInfo=[RSP+0x330]）+ Marshal（0xe67c74）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe67c99）+ zap（0xe67dd4，6 变参 [RSP+0x258..0x2b8) 同 InPaint 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x38] CMP 0xe67b64 JNZ 0xe67b8a——非 nil 即拒
			log.Error(c, "check param part param not allow:", "safety_checker") // 静态串头 0x1af1a10/0x1af1b00（0xe67ba6/0xe67bb5 对位）；log.Error（0xe67bd5，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0x190/0x3e9（0xe67bda/0xe67bdf）+ 26B@0x110b1e3 len 0x1a（0xe67be4/0xe67beb）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x338+0x28（[RSP+0x360/0x368]）；元素 32B（ADD RDX,0x20 0xe68522）；穷尽 JGE 0xe6852c→0xe68594
			if reply.Model == mm.Model { // memequal 0x407780（0xe6854e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe68594；命中路 0xe68589 CMP i,len→JL 0xe67dd9 汇入 Style 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe685b8）+ convTstring（0xe685d8）；log.Error（0xe68628，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe6862d-0xe6863e
		}
	}
	// Style 白名单（asm 披露：Model.ptr 手装 [RSP+0x2b8]+duffcopy 0x4746de=112B reply+8→[RSP+0x2c0..0x330)
	// 0xe67dd9-0xe67e0a——120B 按值副本内联残迹，直读等价；Style 为 string 无 nil 门；miss 路无共享
	// failed 门=直跳失败块 0xe684ae）
	styleSet := map[string]bool{ // 现建 0xe67e13-0xe67f8b（mapassign_faststr 0x417e60 ×8，每次调用重建；函数级作用域避让接收器名 m）
		"default":          true, // 7B@0x10f3cb9 len 0x7（0xe67e81/0xe67e88）
		"dopamine_style":   true, // 14B@0x10fbda7 len 0xe（0xe67ea4/0xe67eab）
		"RetroAnime_style": true, // 16B@0x10fe1c8 len 0x10（0xe67ec7/0xe67ece）
		"chunjie_style":    true, // 13B@0x10faf17 len 0xd（0xe67eea/0xe67ef1）
		"Blindbox_style":   true, // 14B@0x10fbdb5 len 0xe（0xe67f0d/0xe67f14）
		"american_anime":   true, // 14B@0x10fbdc3 len 0xe（0xe67f30/0xe67f37）
		"colorful_tuya":    true, // 13B@0x10faf24 len 0xd（0xe67f57/0xe67f5e）
		"vintage_anime":    true, // 13B@0x10faf31 len 0xd（0xe67f7a/0xe67f81）
	}
	if _, ok := styleSet[reply.Style]; !ok { // 副本基+0x10/+0x18=[RSP+0x2c8/0x2d0]（0xe67f8e）；mapaccess2_faststr 0x417a80（0xe67fad）；TEST BL 0xe67fb2
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe684be）静态串头 0x1af1ab0（0xe684d4）；log.Error（0xe684fa，n=1——reason 不入日志）
		return 400, 1001, "style参数指定的风格不支持"          // 0x190/0x3e9（0xe684ff/0xe68504）+ 35B@0x111819a len 0x23（0xe684ff 区，经 [RSP+0xb0/0x100] 暂存 0xe684ae/0xe684b6）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe67fd4-0xe67fe4→CALL 0xe67fe4）——asm 先取 action 装槽后比对清零，落码按此序
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x440..0x4d0)：duffzero 0x474379（0xe6800a）；恒零槽同 InPaint
		KeyVal: apiKey,      // +0x00（0xe68013/0xe68023）
		Model:  reply.Model, // +0x10（0xe6803b/0xe6803e）
		Images: 1,           // +0x30（0xe68052）
		ImgW:   512,         // +0x38（0xe6806a）
		ImgH:   512,         // +0x40（0xe6805e；装配序同前编译器重排）
		Action: action,      // +0x68（0xe68076/0xe6807e）
	}
	if reply.Style == "default" { // 0xe68086-0xe680a6：len==7@reply+0x18+立即数三连比 dword 0x61666564="defa"/word 0x6c75="ul"/byte 0x74="t"——比较对象=Style（报告「Model==default」勘误见文件头注）
		pre.Model = "360CV_S0_V5" // 11B@0x10f8d16（0xe680a8-0xe680b7 ptr+len 0xb）——仅预占上报映射
		pre.Action = "AI_iti"     // 6B@0x10f2524（0xe680c3-0xe680d2 ptr+len 0x6）覆写 Action 槽（[RSP+0x4a8/0x4b0]=pre 基+0x68 直证——报告「附串字段身份置信 B」落定=Action）
	}
	switch reply.Model { // Model 枚举闸（0xe680de-0xe68174：len 门 0xb+三立即数 0x30535f5643303633/0x30435f5643303633/0x30575f5643303633+"_V"+'5'——比较对象=reply.Model 原值，default 覆写不影响本闸）
	case "360CV_S0_V5": // 命中 → JZ 0xe6817f 保留 Action（GetPreReportAction 结果或 "AI_iti"）
	case "360CV_C0_V5":
	case "360CV_W0_V5":
	default:
		pre.Action = "" // 非白名单 Model：MOVUPS XMM15 清零 [RSP+0x4a8]（0xe68176）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe68187/0xe6818f）；duffcopy 0x4746c2（0xe681aa）；CALL 0xe681c3；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe681c5-0xe681dd）
	if err2 != nil {                                            // TEST RSI（0xe681e5→JNZ 0xe682b9）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe68311；0x1b018e8 同源，XMM0=1.0 0xe682d8）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe68316，&resp=[RSP+0x1a8]）+ Marshal（0xe68334）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe68359）+ zap（0xe68494，msg 0x1af1b10 @0xe683a2）→直落 0xe68499
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe68200 JZ 0xe68287）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe682a6）/EBX=0x3ec（0xe682ab）；mapaccess 键 0x3ec（0xe68287-0xe6829a）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe6820d JZ 0xe68255）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe68274）/EBX=0x3ee（0xe68279）；mapaccess 键 0x3ee（0xe68255-0xe68268）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe68219）+ fun[43]@itab+0x170（0xe68226）+ 键 22B@0x1105cac（0xe6822d/0xe68249）；JMP 0xe68499
	}
	return 200, 0, "" // 0xc8/0/0（0xe68499-0xe684a2）；morestack 存根 0xe6859a 区
}

// checkParamForNoFilter — FUNC-0xe60be0（middle_param_validate.go:203；body 6685B
// 0xe60be0..0xe625fd excl（末条 JMP 0xe625f8+5B）/槽位 6688B；1234 指令；帧 0x1178 大帧显式
// morestack 序）。调用方 wrapper 闭包 FUNC-0xe5f120 @0xe5f157（rel32=0x1a84 自算 ✓）。
// NoFilter 端点（无过滤变体）=已交付 checkParam（0xe5f600）同构骨架+八条差异（asm 逐条确证，
// 详文件头注）：①content_filter 出现即拒（无 ==false 比对）；②白名单双比对源清单=Data.RateLimit
// （元素 32B 非 []string）；③checkParamRange 同构复用；④token 预算双文案路径无 is360 门；
// ⑤PreReportUse 配额预占（Model=RequestModelString/UseTokensReq=promptTokens/UseTokensRep=
// n*maxTokens/UserId=*p.User|""，err 即停 500 无 zap）；⑥401 族五岔 errno→errno 文案+convT64+
// (401,1004/1006/1007/1008) 或 (500,1003)；⑦VIP QID 九串表→is_vip_qid Set；⑧规范回写→
// (200,0,"")。GetKeyInfo err=停 500（与 images 族落穿形异，与 checkParam 同形）。
func (m *middleware) checkParamForNoFilter(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe60c1d→CALL 0xe60c27；读体分支内重取 0xe60c38-0xe60c4f）
	var body []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP 0xe60c29）
		body, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe60c61/0xe60c68）+ io.ReadAll 0x481b20（0xe60c75）；err 两丢弃
	}
	req.Body = io.NopCloser(bytes.NewBuffer(body)) // 回卷①（0xe60cb3-0xe60cba；itab 分流 0xe60d65/0xe60daa）
	p := &chat_service.CompletionsParam{}          // newobject 0x10c59e0（0xe60dda-0xe60de1；344B）；*型 0xf15760（0xe60dfd）
	if err := c.ShouldBindJSON(p); err != nil {    // fun[50]@itab+0x1a8（0xe60dee）；TEST RAX 0xe60e14→JZ 0xe60f3b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe60e1d/0xe60e24）+ Mid fun[27]（0xe60e3e）；log.Error 0xd1bea0（0xe60f17，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe60f1c/0xe60f21）+ 36B@0x11199dc len 0x24（0xe60f26/0xe60f2d）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(body))                // 原始体二次还原（0xe60f3b-0xe61065）
	apiKey := intid.ApiKeyString(c)                               // 0xd1ab20（0xe61079）→[RSP+0x3a8/0x328]
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe610b3/0xe610bb→CALL 0xe610e0）；Errno [RSP+0x508]/副本基 [RSP+0x510]（0xe610e2-0xe6114f + duffcopy 0x4746d0=128B ×2 0xe6110a/0xe6114a）；RateLimit@副本基+0x28=[RSP+0x538/0x540]
	if err != nil {                                               // TEST RAX（0xe61153→JNZ 0xe611fc）——err 即停 500（checkParam 同形；与 images 族落穿形异）
		return 500, errCode, code.Text(errCode) // 0xe611fc-0xe61233：errCode 暂存 [RSP+0x300]（0xe611fc）+ mapaccess1_fast64 全局 [0x2262398] 型 0xf8f2c0 键=errCode（0xe61212）+ EAX=0x1f4（0xe6121e）——无日志直返
	}
	if p.ContentFilter != nil { // [p+0x118] CMP 0xe61164 JNZ 0xe6118d——字段出现即拒（无 ==false 比对，checkParam 差异①）
		log.Error(c, "check param part param not allow:", "content_filter") // 静态串头 0x1af1a10={0x1115440,33 冒号尾}/0x1af1a20={0x10fbd8b,14}（0xe611a3/0xe611b2）；log.Error（0xe611d8，n=2）
		return 400, 1001, "非法参数content_filter"                              // 0x190/0x3e9（0xe611dd/0xe611e2）+ 26B@0x110b195 len 0x1a（0xe611e7/0xe611ee）
	}
	allowed := false
	for _, am := range keyInfo.Data.RateLimit { // RateLimit@副本基 0x510+0x28（[RSP+0x538/0x540] 0xe6116e/0xe61176）；元素 32B KeyInfoRateLimit（ADD RDX,0x20 0xe61234）；穷尽 JGE 0xe61243→0xe62523——源清单=RateLimit 非 BasicAuthorizations（checkParam 差异②勘误见文件头注）
		if p.Model == am.Model || intid.RequestModelString(c) == am.Model { // 首比对 p.Model@+0x00/+0x08 vs am.Model@+0x00/+0x08 memequal 0x407780（0xe61280，len 门 0xe61274 短路）；miss 才 CALL 0xd17960=RequestModelString（0xe612d2，短路或路 0xe612b9）+ 二次 memequal（0xe612f4）
			allowed = true
			break
		}
	}
	if !allowed { // 循环耗尽（0xe6132b→0xe62523）
		log.Error(c, "check param model not allow:", p.Model) // 静态串头 0x1af1a30（0xe62541）+ convTstring 0x40fd20（0xe62561）；log.Error（0xe625b1，n=2）
		return 400, 1001, "model参数对应模型未授权"                    // 0x190/0x3e9（0xe625b6/0xe625bb）+ 32B@0x11139c5 len 0x20（0xe625c0/0xe625c7）
	}
	_, bad, reason, err2, errCode2 := m.checkParamRange(c, p) // 0xe64ce0（0xe61397，已交付签名对接；duffzero 0x474334+duffcopy 0x47461a=336B 参数副本装配 0xe61331-0xe61376，返回值拷回 [RSP+0xac8..] 0xe6139c-0xe6140a）
	if err2 != nil {                                          // TEST RDX（0xe61413→JNZ 0xe624e8）
		return 500, errCode2, code.Text(errCode2) // 0xe624e8-0xe62522：errCode2 暂存 [RSP+0x300]（0xe624e8）+ mapaccess 键=errCode2（0xe62501）+ EAX=0x1f4（0xe6250d）——同 GetKeyInfo-err 形
	}
	if bad { // TEST AL（0xe61420 JZ 0xe614ea 放行）
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40={0x110df97,28 尾空格}（0xe61457）+ convTstring（0xe61472）；log.Error（0xe614c2，n=2 第二参 reason）——与 0x1af1ab0 冒号尾异串；已交付 checkParam 无尾空格 erratum 候选见文件头注
		return 400, 1001, reason                             // 0x190/0x3e9（0xe614c7/0xe614cc）+ reason 回传（RCX=[RSP+0x380]/RDI=[RSP+0x2d0] 0xe614d1/0xe614d9）
	}
	promptTokens := intid.PromptTokensInt(c)                                             // 0xd1a520（0xe614fa）→[RSP+0x2f0]
	is360 := strings.HasPrefix(p.Model, "360GPT") || strings.Contains(p.Model, "360gpt") // memequal 6B@0x10f2506 len 0x6（0xe61519-0xe61525 HasPrefix 形）+ strings.Index 0x515200 6B@0x10f250c len 0x6（0xe61550）TEST RAX/SETGE DL（0xe61555/0xe61558）
	var totalLimit, promptLimit int
	if is360 {
		mc, err3, errCode3 := m.admManageApi.GetModelConfig(c, p.Model) // fun[1]@itab+0x20（0xe6159b-0xe615c6 CALL R8）；ModelConfigData 320B 栈回传 duffcopy 0x474628=320B ×2（0xe615ea/0xe6160d，0x474740 锚点自算）
		if err3 != nil {
			return 500, errCode3, code.Text(errCode3) // 0xe6163e-0xe61675：errCode3 暂存 [RSP+0x2f8]（0xe6163e）+ mapaccess 键=errCode3（0xe61654）+ EAX=0x1f4（0xe61660）
		}
		totalLimit, promptLimit = mc.SuperParams.Default.TotalTokens, mc.SuperParams.Default.PromptTokens // 副本槽 [RSP+0x930]/[RSP+0x928]（0xe6161b/0xe61623）
	} else {
		cnf, _ := config.GetCnf()                           // 0xd17160（0xe61753）；512B 值 duffcopy 0x474580=512B ×2（0xe6176d/0xe61790）；err 路两 map 头保空直取（0xe6179c→0xe6179e）——cnf,_ 零值面行为等价（披露见文件头注）
		totalMap := cnf.OpenaiModelConfig["total_tokens"]   // map[string]map[string]int 型 0xf8c500 mapaccess1_faststr 0x4176c0（0xe617d3）键 12B@0x10f9d71 len 0xc
		promptMap := cnf.OpenaiModelConfig["prompt_tokens"] // 同型（0xe617fe）键 13B@0x10faed6 len 0xd
		promptLimit = promptMap[p.Model]                    // map[string]int 型 0xf8c440（0xe61832/0xe6185a）
		if promptLimit < 1 {
			promptLimit = 1024 // CMP qword [RAX],0x0 JG 0xe6184b→缺省 MOV EDX,0x400（0xe61844）
		}
		totalLimit = totalMap[p.Model]
		if totalLimit < 1 {
			totalLimit = 2048 // 缺省 MOV EDX,0x800（0xe618a2）
		}
	}
	maxTokens := totalLimit - promptTokens // SUB RCX,RSI（0xe618da，RSI=promptTokens/RCX=totalLimit）
	if p.MaxTokens != nil {                // [p+0xa0]（0xe618f0）TEST JZ 保缺省
		maxTokens = *p.MaxTokens
	}
	n := 1
	if p.N != nil { // [p+0x88]（0xe618ff）TEST JZ 0xe61910 缺省 MOV R9D,0x1
		n = *p.N
	}
	if promptTokens > promptLimit { // 0xe61916 CMP RSI,RDX JG 0xe624a9——无 is360 门（checkParam 差异④勘误见文件头注）
		return 400, 1001, "messages参数过长，消耗token长度需低于" + strconv.Itoa(promptLimit) // FormatInt 0x48d160 基 0xa（0xe624b1）+ concatstring2 0x459480（0xe624ca）+ 49B@0x11289fa len 0x31（0xe624c3）
	}
	if orgTok := intid.PromptOrgTokensInt(c); promptLimit < orgTok { // 0xd1a820（0xe6194f）；CMP RAX,promptLimit（0xe61960）JLE 0xe61a19 跳过
		log.NewLogger(c).Info("tokenizer update affect ", orgTok) // NewLogger 0xd1b960（0xe61979）+ zap Info（0xe61a14，msg 24B@0x1af1a50={0x1108894,24} 尾空格 fresh 直读——已交付 checkParam 23B 无尾空格 erratum 候选见文件头注；第二参 convT64 0xe619cb）
	}
	if totalLimit < promptTokens+maxTokens || maxTokens < 1 { // 0xe61a19-0xe61a3d：RCX=promptTokens+RDX=maxTokens（LEA 0xe61a29）CMP totalLimit JL 0xe61a3f 失败 / TEST maxTokens JG 0xe61a7e 过——失败路无 is360 门（checkParam 差异④）
		return 400, 1001, "messages参数过长或max_tokens参数值过大，两者消耗token长度和需低于" + strconv.Itoa(totalLimit) // FormatInt（0xe61a44）+ concatstring2（0xe61a60）+ 86B@0x1137d7e len 0x56（0xe61a49）
	}
	if orgTok2 := intid.PromptOrgTokensInt(c); totalLimit < maxTokens+orgTok2 { // 0xe61a7e-0xe61aaa：RCX=maxTokens+RAX=orgTok2（LEA 0xe61a9b）CMP totalLimit JGE 0xe61b6d 跳过
		log.NewLogger(c).Info("tokenizer update affect ", orgTok2) // NewLogger（0xe61ac0）+ zap（0xe61b60，同上 msg 0x1af1a50）
	}
	// PreReportUse 配额预占（checkParam 差异⑤新增段；与 images 七核同段对比：Model=RequestModelString
	// 非 p.Model、计费槽 UseTokensReq/UseTokensRep 非零、无 GetPreReportAction/Action 恒零、err 即
	// 停 500 无 zap 无 QPS；asm 序 p.User 解引用→RequestModelString→RequestIdString→IMUL→装配）
	userVal := ""
	if p.User != nil { // [p+0xe0]（0xe61b75）TEST JZ 0xe61b8e——nil 即空串（XOR ESI/EDI）
		userVal = *p.User
	}
	preModel := intid.RequestModelString(c)         // 0xd17960（0xe61bb2）→[RSP+0x408/0x340]
	reqId := intid.RequestIdString(c)               // 0xd17720（0xe61bd7）
	pre := adm_manage_api_entity.PreReportUseParam{ // 144B 栈实体 [RSP+0x618..0x6a8)：duffzero 0x474379（0xe61c0a）
		KeyVal:       apiKey,        // +0x00（0xe61c13/0xe61c1b）
		Model:        preModel,      // +0x10（0xe61c2b/0xe61c33）
		UseTokensReq: promptTokens,  // +0x20（0xe61c3b）
		UseTokensRep: n * maxTokens, // +0x28（IMUL RCX=n,RDX=maxTokens 0xe61bec→0xe61c43）
		ReqId:        reqId,         // +0x48（0xe61c6b/0xe61c73）
		UserId:       userVal,       // +0x58（0xe61c7b/0xe61c83）
		// Images/ImgW/ImgH/Action/Quality/OrgId 恒零（asm 缺省核对：0xe61c13..0xe61c9b 装配区仅六槽）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe61ca3/0xe61cab）；duffcopy 0x4746c2=144B 拷出参区（0xe61cca）；CALL 0xe61ce6；RAX=Errno/RDI=Pid/RSI:R8=err2/R9=errCode2
	if err2 != nil {                                            // TEST RSI（0xe61ce8→JNZ 0xe6246e）——err 即停 500 无 zap 无 QPS（与 images 族 zap-200 放行异形）
		return 500, errCode2, code.Text(errCode2) // 0xe6246e-0xe624a8：errCode2 暂存 [RSP+0x310]（0xe6246e）+ mapaccess 键=errCode2（0xe62487）+ EAX=0x1f4（0xe62493）
	}
	switch resp.Errno { // 0xe61cf1-0xe61d2f：五岔序 0x7598/0x7597/0x7595/0x7596/default（asm 逐支对位成立 ✓）
	case 30104: // 0x7598（0xe61cf1 JZ 0xe623b7）
		log.Error(c, "pre report apikey not enough ", 30072) // 静态串头 0x1af1a60={0x110f601,29 尾空格}（0xe623d7）+ convT64(0x7598=30072)（0xe623e7）；log.Error（0xe62437，n=2）
		return 401, 1004, code.Text(1004)                    // mapaccess1_fast64 键 0x3ec=1004（0xe6244f）；EAX=0x191/EBX=0x3ec（0xe6245b/0xe62460）
	case 30103: // 0x7597（0xe61d00 JZ 0xe622ff）
		log.Error(c, "pre report apikey day limit ", 30071) // 0x1af1a70={0x110dfb3,28 尾空格}（0xe6231d）+ convT64(0x7597=30071)（0xe6232d）
		return 401, 1006, code.Text(1006)                   // 键 0x3ee=1006（0xe62393）；EAX=0x191/EBX=0x3ee（0xe623a4/0xe623a9）
	case 30069: // 0x7595（0xe61d0c JZ 0xe62248）
		log.Error(c, "pre report apikey not exist ", 30069) // 0x1af1a80={0x110dfcf,28 尾空格}（0xe62266）+ convT64(0x7595=30069)（0xe62276）
		return 401, 1007, code.Text(1007)                   // 键 0x3ef=1007（0xe622d9）；EAX=0x191/EBX=0x3ef（0xe622ec/0xe622f1）
	case 30070: // 0x7596（0xe61d20 JZ 0xe6218f）
		log.Error(c, "pre report apikey expire ", 30070) // 0x1af1a90={0x1109c7a,25 尾空格}（0xe621ad）+ convT64(0x7596=30070)（0xe621c0）
		return 401, 1008, code.Text(1008)                // 键 0x3f0=1008（0xe62224）；EAX=0x191/EBX=0x3f0（0xe62235/0xe6223a）
	}
	if resp.Errno != 0 { // 0xe61d2c TEST RAX JZ 0xe61df7——Errno 非零未知码
		log.Error(c, "pre report error unknown ", resp.Errno) // 0x1af1aa0={0x1109c93,25 尾空格}（0xe61d5b）+ convT64(Errno)（0xe61d6e）；log.Error（0xe61dc0，n=2）
		return 500, 1003, code.Text(1003)                     // mapaccess 键 0x3eb=1003（0xe61dd3）；EAX=0x1f4/EBX=0x3eb（0xe61de4/0xe61de9）
	}
	c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe61dfa）+ fun[43]@itab+0x170（0xe61e07）+ 键 22B@0x1105cac（0xe61e0e/0xe61e27 ECX=0x16）
	// VIP QID 表（makemap hint 9：EBX=0x9+CALL 0x412e60 0xe61e60；mapassign_faststr 0x417e60 ×9；
	// 9 串 ELF rodata 0x10f7c78 连续直读 10B×9 与已交付 checkParam 表逐值一致 ✓）
	vip := map[string]bool{
		"3429579045": true, "3429579046": true, "3429579047": true,
		"3429579048": true, "3429579049": true, "3429579050": true,
		"3429579051": true, "3429579052": true, "3429579053": true,
	}
	if p.User != nil { // [p+0xe0]（0xe61fb0）TEST JZ 0xe62012——nil 跳过
		if vip[*p.User] { // 解引用→[RCX]/[RDI]（0xe61fbc/0xe61fbf）；mapaccess2_faststr 0x417a80（0xe61fd5）；TEST BL 0xe61fda
			c.Set("is_vip_qid", true) // 键 10B@0x10f7cd2 len 0xa（0xe61ff5/0xe61ffc）+ bool 型字 0xf3a500+静态 true 0x2212ac8（0xe62001/0xe62008）；fun[43]@itab+0x170（0xe61fe6）
		}
	}
	pJson, _ := json.Marshal(p)                     // convT（0xe62012，型 0x10c59e0=CompletionsParam 值面，副本 [RSP+0xac8]）+ Marshal（0xe62030）——指针/值面 Marshal 输出同形披露
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 规范化回写（0xe6204d-0xe62176；bytes.Buffer 0x100a7e0+itab 分流 0xe6210e/0xe6214a）
	return 200, 0, ""                               // 0xc8/0/0（0xe6217a-0xe62186）；morestack 存根 0xe625d5 区
}
