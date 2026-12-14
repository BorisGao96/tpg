// Reconstruction of app/internal/router/middleware — param_validate 第二波 C 批 C2 组（images 族 2）：
// checkParamForImagesIDPicture / checkParamForImagesSimpleDraw / checkParamForImagesDocument /
// checkParamForImagesChangeBg / checkParamForImages / checkParamForImagesOcrTable /
// checkParamForImagesPanoramaGen
// 7 个 check 核心 R06 落码（asm-first 逐语义恢复）。
//
// 范围（7 函数，槽位字节升序；analysis/function_reports 五件套为依据面，disassembly.asm 为唯一裁决面）：
//
//	checkParamForImagesIDPicture    FUNC-0xe6e440（槽位 3584B=body 3557B+27B 填充/
//		633 指令；middle_param_validate.go:1712；调用方 wrapper FUNC-0xe69200 @0xe69237
//		CALL rel32=0x5204 自算 ✓；帧 0x4b8）
//	checkParamForImagesSimpleDraw   FUNC-0xe79700（槽位 3584B=body 3577B+7B 填充/
//		626 指令；2736；wrapper FUNC-0xe7dfe0 @0xe7e017 rel32=-0x491c 自算 ✓；帧 0x428）
//	checkParamForImagesDocument     FUNC-0xe6d620（槽位 3616B=body 3609B+7B 填充/
//		639 指令；1629；wrapper FUNC-0xe68f40 @0xe68f77 rel32=0x46a4 自算 ✓；帧 0x4c0）
//	checkParamForImagesChangeBg     FUNC-0xe74f60（槽位 3616B=body 3609B+7B 填充/
//		638 指令；2317；wrapper FUNC-0xe7d220 @0xe7d257 rel32=-0x82fc 自算 ✓；帧 0x4c0）
//	checkParamForImages             FUNC-0xe66200（槽位 3680B=body 3673B+7B 填充/
//		651 指令；910；wrapper FUNC-0xe65f20 @0xe65f57 rel32=0x2a4 自算 ✓；帧 0x458）
//	checkParamForImagesOcrTable     FUNC-0xe78840（槽位 3776B=body 3769B+7B 填充/
//		661 指令；2653；wrapper FUNC-0xe7dd20 @0xe7dd57 rel32=-0x551c 自算 ✓；帧 0x560）
//	checkParamForImagesPanoramaGen  FUNC-0xe6b7a0（槽位 3808B=body 3801B+7B 填充/
//		681 指令；1457；wrapper FUNC-0xe689c0 @0xe689f7 rel32=0x2da4 自算 ✓；帧 0x488）
//
// 七核共享骨架（asm 逐件落注，与 C1 六核互锁；帧内仅 GetKeyInfo 回传副本基/暂存槽随实体尺寸平移）：
// body 读（fun[37]@itab+0x140 + req+0x40 Body.itab 判空 + convI2I 0xfa5aa0 + io.ReadAll 0x481b20）→
// 回卷①（bytes.Buffer 0x100a7e0/assertI2I2 0xfa5fa0/nopCloserWriterTo itab 0x1afb398 或 nopCloser
// itab 0x1afb3c0 二态重装，与 C1/A/B 全同）→ ShouldBindJSON（fun[50]@itab+0x1a8；绑定失败路
// err.Error@itab+0x18 + Mid fun[27]@itab+0xf0 + log.Error 0xd1bea0 n=2 → 400/1001/"请检查参数
// 类型和必传参数"36B@0x11199dc，不回卷）→ 原始体二次还原 → ApiKeyString 0xd1ab20 → GetKeyInfo
// （fun[0]@itab+0x18；136B 栈回传 Errno 直存+duffcopy 0x4746d0 ×2，局部 Errno 基/Data 基逐核见
// 各函数注）→【err 路逐核同形=落穿端点段+预占段】：QpsCountLog+Marshal(&admKeyInfo 型
// 0x1042620=*KeyInfoResponse)+zap（msg 37B@0x1af1960 尾空格，6 变参，QPS 静态记录 0x1b01828=
// freq 批 qpsAdmGetKeyInfoErr 同源复用）后 JMP 各端点段（0xe6ec3c/0xe79ef9/0xe6de19/0xe75759/
// 0xe669f9/0xe79039/0xe6bf99）——safety/白名单整段被跳过，端点专属检与 PreReportUse 照常执行
// （七核均无 C1 extract_image_feature 的 fail-open 直返 200 形，asm 逐件核对）。
// →【err==nil 路】safety_checker 非 nil 即拒（CMP [reply+off] JNZ，不读 *值；off=实体偏移逐核：
// IDPicture 0x60/SimpleDraw 0x38/Document 0x40/ChangeBg 0x48/Images 0x80/OcrTable 0x30/
// PanoramaGen 0x28）→ Data.RateLimit 白名单（元素 32B、reply.Model 值串 vs mm.Model 单比较
// memequal 0x407780 短路——七核均无 RequestModelString 或路，asm 缺省核对）→ 穷尽 log.Error
// （第二参 reply.Model 值串 convTstring 0x40fd20 装箱）+ "model参数对应模型未授权"32B@0x11139c5；
// 命中后 CMP i,len→JL 汇入端点段（编译器合并结构，源形=found+break 惯用式）。
// →【端点专属段逐核，详各函数注】→ GetPreReportAction（0xd1de40 包级单参 RAX=c.itab/RBX=c.data，
// RAX:RBX=动作串回传）→ PreReportUseParam 144B 栈实体（duffzero 0x474379=48B，LEA RDI=[基]+-0x30
// 对位；KeyVal/Model/Action 显式装配，未列字段 UseTokensReq/UseTokensRep/ReqId/UserId/Quality/
// OrgId 恒零；Images/ImgW/ImgH 槽逐核见函数注；asm 装配序 Images→ImgH→ImgW 为编译器重排，源序
// 按声明）→ PreReportUse（fun[4]@itab+0x38，duffcopy 0x4746c2=144B 拷出参区；RAX=resp.Errno/
// RBX:RCX=resp.Message/RDI=resp.Data.Pid/RSI:R8=err2/R9=errCode2）→ err2 即打点（静态记录
// 0x1b018e8=B3 qpsAdmPreReportUseErr 同源）+Marshal+zap 后落 200 放行（不中止）；err2==nil：
// 先 CMP 0x7598(30104)→(401,1004,code.Text(1004) mapaccess1_fast64 全局 [0x2262398] 型 0xf8f2c0)、
// 后 CMP 0x7597(30103)→(401,1006) 均无日志直返；Set("adm_pre_report_use_pid"22B@0x1105cac,
// convT64(resp.Data.Pid)) fun[43]@itab+0x170 → (200,0,"")。
//
// 报告-vs-asm 勘误（asm 直证）：
//   - e6b7a0 报告「无任何枚举/范围白名单——全家族独此一家无独有检」被否证三项（0xe6bf99..0xe6c172
//     区间 asm 全量复核）：①Prompt rune 数检在（countrunes 0x468f20 CMP 0x1f4 JLE，>500 拒，
//     reason 30B@0x1110e1b）；②Width 值域检在（Width-0x200 后 CMP 0xe00 JA 无符号融合=∈[512,4096]，
//     reason 28B@0x110e023 全角逗号形）；③Model 枚举闸在——reply.Model ∈ {"360CV_S0_V5",
//     "360CV_C0_V5","360CV_W0_V5"}（内联立即数 8B+2B+1B 三连比、len 门 0xb）时 Action=GetPreReportAction
//     结果保留，否则 Action 槽 MOVUPS XMM15 清零（0xe6c169）后再 PreReportUse——非白名单 Model 的
//     预占 Action 为空串（asm 调用序：先取 action 装槽后比对清零，落码按此序）。报告「指令数 681
//     为家族最少」亦随之失准（被上述三检撑大）。报告「Width *int required」被否证：asm 对 +0x20
//     槽直接 ADD -0x200 值算术（无解引用），与 entity Width int@0x20 一致。
//   - e6e440 报告「for i := 0; i < 3; i++」被否证：asm 循环 CMP RAX,0x2/JGE——仅 BgColor[0]/[1]
//     受检（0xe6ec5f-0xe6ec93，副本基+0x30/+0x38），BgColor[2]（+0x40）循环内未读；第三元素不受
//     核心检为 asm 锚定原行为（tag binding:required 仍由 validator 层把关）。报告返回形「(46B, i)」
//     亦被否证：返回=(400,1001,reason)，无循环下标。报告「pid, err := GetPreReportAction(c, <duffcopy
//     0x4746a6 展参>）」被否证：0xd1de40 单参调用；176B duffcopy 0x4746a6（0xe6ec56）是 reply→
//     [RSP+0x408..0x4b8) 按值副本（BgColor 循环读体，内联小助手残迹），非展参。报告「三岔 1006/1004」
//     方位序按 asm 落码：先 30104→1004 后 30103→1006（与 C1 同序，行为无差）。报告「+ zap resp」
//     为 PreReportUse-err 路专属（见下条）。
//   - e6e440 PreReportUse-err 路 zap 形=全族独有变体（asm 0xe6ee6b..0xe6f03d 直证）：QPS 打点用
//     PreReportUse 记录 0x1b018e8 ✓，但 Marshal 对象是 &admKeyInfo（型 0x1042620=*KeyInfoResponse，
//     LEA RBX,[RSP+0x268]——非 &resp）、zap msg 是 "admManageApi GetKeyInfo response err "（0x1af1960
//     ——非 0x1af1b10），入参 err/errCode 取 PreReportUse 回传值——原代码复制粘贴痕迹按原样保留
//     （对照其余六核均 = &resp + 0x100f760 + 0x1af1b10 标准形）。
//   - e6d620 报告失败三元组简记「return (1, 26B ...)」口径澄清：asm 实际=先 log.Error n=1 后
//     (400,1001,reason 26B)（0xe6e2bf-0xe6e2e1），与 C1 range-fail 形同。
//   - e74f60 报告复审勘误成立：Size nil 过门（TEST）+ CMP qword [RCX],0xa/JBE 无符号单比较
//     （(u64)v≤10 ≡ v∈[0,10]，v<0 按无符号巨数同拒）与违例文案 23B@0x11072d2 逐字一致。
//   - e66200 报告伪源码「pid, err := GetPreReportAction(c, pre)」被否证（单参形，同 e6e440）；
//     「PreReportArg」命名勘正为 PreReportUseParam；缺省三参 asm 逐槽复核成立（+0x60 Samples|1、
//     +0x58 Height|512、+0x50 Width|512，三字段均 *int 解引用-or-立即数）。Range 委托 asm 直证：
//     duffcopy 0x474698=192B reply→出参区 + CALL 0xe67060 @0xe66a33（rel32=0x628 自算 ✓，B1 签名）。
//   - e79700/e78840 报告主张经 asm 逐项复核成立（SimpleDraw 委托 duffcopy 0x4746d0=128B+CALL
//     0xe7bae0 @0xe79f33 rel32=0x1ba8 自算 ✓；OcrTable 现建 map[string]bool 键 "table"5B@0x10eeee5/
//     "chart"5B@0x10eeeea 相邻共 10B，mapassign_faststr 0x417e60 ×2 + mapaccess2_faststr 0x417a80，
//     fastrand 0x45a600 种子）。
//
// asm 结构披露（同构保留）：
//   - 六核端点段前的按值副本 duffcopy（IDPicture 176B 0x4746a6/Document 152B=Model.ptr 手装+0x4746c2
//     144B/ChangeBg 同 Document/OcrTable 112B 0x4746de/PanoramaGen 96B 0x4746ec）为按值收参小助手
//     被内联的残迹（C1 sam_auto_mask 160B 残迹同族）；单线程读侧直读等价，落码取直读 reply 形
//     （置信 A）。SimpleDraw/Images 两核的 128B 0x4746d0/192B 0x474698 是真委托出参装配（B1 助手
//     按值收参签名对接），非残迹。
//   - 白名单循环耗尽/命中汇合：七核均为「命中后 CMP i,len→JL 汇入端点段」编译器合并结构
//     （0xe6f140/0xe7a414/0xe6e354/0xe75c94/0xe66f74/0xe79614/0xe6c594），源形=found+break 惯用式。
//   - 绑定失败块位置两态：IDPicture 为 JNZ 前跳后置块（0xe66427 同族 JZ 前跳两态并存），
//     其余六核为 TEST 后 JZ 前跳成功路——编译器布局差异，源语义同（绑定失败路不回卷）。
//   - PanoramaGen 端点段两检共享一个失败块（0xe6c4ae，failed/reason 暂存 [RSP+0xb0/0x100]）：
//     prompt 失败即短路跳过 Width 检（JMP 0xe6c022 直落 trampoline），落码取 else-if 链保序。
//
// ELF 字面量/常量逐串直读复核（本轮 fresh 直读，program header VA→file offset 换算）：
// 36B@0x11199dc="请检查参数类型和必传参数"、32B@0x11139c5="model参数对应模型未授权"、
// 26B@0x110b1e3="非法参数safety_checker"、46B@0x1126062="bg_color参数每个元素值应>=0并且<=255"、
// 26B@0x110b231="samples参数应>=1且<=10"、23B@0x11072d2="size参数应>=0且<=10"、22B@0x1105d30=
// "非法参数apply_type"、30B@0x1110e1b="prompt参数最多500个字符"、28B@0x110e023="width参数应
// >=512，<=4096"（全角逗号）、5B@0x10eeee5="table"+5B@0x10eeeea="chart"（相邻共 10B，前邻
// "zhitu"）、22B@0x1105cac="adm_pre_report_use_pid"；静态串头本轮复核同值：0x1af1a10={0x1115440,33}
// "check param part param not allow:"、0x1af1a30={0x110df7b,28}"check param model not allow:"、
// 0x1af1ab0={0x110dfeb,28}"check param range not allow:"（冒号尾）、0x1af1960={0x111b285,37}、
// 0x1af1b10={0x111e23f,39}、0x1af1980={0x10ea557,4}" err"、0x1af1990={0x10f565f,8}" errCode"、
// 0x1af1b00={0x10fbd99,14}"safety_checker"；QPS 静态记录 0x1b01828={1.0,"admManageApi","GetKeyInfo",
// "err",0}（freq 批 qpsAdmGetKeyInfoErr 同源复用）/0x1b018e8={1.0,"admManageApi","PreReportUse",
// "err",0}（B3 qpsAdmPreReportUseErr 同源复用）；PanoramaGen 枚举立即数自算：0x30535f5643303633/
// 0x30435f5643303633/0x30575f5643303633="360CV_S0/C0/W0"+0x565f="_V"+0x35="5"。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 七个同名受控占位（checkParamForImagesIDPicture/
// checkParamForImagesSimpleDraw/checkParamForImagesDocument/checkParamForImagesChangeBg/
// checkParamForImages/checkParamForImagesOcrTable/checkParamForImagesPanoramaGen）须随本轮摘除
// （占位摘除统一由主会话执行），否则包级重复声明；w47 接线断言占位 panic 串，随摘除同步失效。
// 编译验证轮以独立 harness 副本摘占位完成（主仓 cores_w2.go 未触碰）。调用方 wrapper 七件已在
// middle_param_validate.go 交付（(int,int,string) 三返回对接，无 caller 变更）；B1 批
// checkParamRangeForImagesSimpleDraw/checkParamRangeForImages 按值收参签名已交付对接（w2b_range.go）。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"unicode/utf8"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	adm_manage_api_repo "app/internal/web/repository/api_repo/adm_manage_api_repo"
	adm_manage_api_entity "app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	images_entity "app/internal/web/service/images_service/entity"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamForImagesIDPicture — FUNC-0xe6e440（middle_param_validate.go:1712；body 3557B
// 0xe6e440..0xe6f225 excl（末条 JMP 0xe6f220+5B；asm header 口径 0xe6f224 含端弃采）/槽位 3584B；
// 633 指令；帧 0x4b8）。调用方 wrapper 闭包 FUNC-0xe69200 @0xe69237（rel32=0x5204 自算 ✓）。
// IDPicture 端点：绑定 + GetKeyInfo err 落穿（safety/白名单跳过，直落 BgColor 段）+ safety_checker
// 禁用 + 模型白名单 + BgColor[0..1] 逐元素 [0,255] 检（仅前两元素，勘误见文件头注）+
// GetPreReportAction + PreReportUse 固定槽预占（Images=1/ImgW=512/ImgH=512）+ 预占 err 变体 zap
// （Marshal &admKeyInfo + GetKeyInfo 文本，勘误见文件头注）落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesIDPicture(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe6e475→CALL 0xe6e480；读体分支内重取 0xe6e491-0xe6e4a8）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP 0xe6e482；nil→零值短路 0xe6e489-0xe6e48f）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe6e4ba/0xe6e4c1）+ io.ReadAll 0x481b20（0xe6e4ce）；err 两丢弃
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe6e50c-0xe6e513；itab 分流 0xe6e5b5/0xe6e5fa）
	reply := &images_entity.ImagesIDPictureParam{}      // newobject 0x109dba0（0xe6e62a-0xe6e631；176B 12 字段）；*型 0xf15ca0（0xe6e64d eface 型字）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe6e646）；TEST RAX 0xe6e664→JNZ 0xe6eb1e 后置失败块（布局两态披露）
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe6eb1e-0xe6eb25）+ Mid fun[27]（0xe6eb3f）；log.Error 0xd1bea0（0xe6ec18，n=2，[2]iface 0xf4c320 现建）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe6ec1d/0xe6ec22）+ 36B@0x11199dc len 0x24（0xe6ec27/0xe6ec2e）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6e66d-0xe6e796；仅成功路执行）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe6e7aa）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe6e7fb/0xe6e803→CALL 0xe6e820）；136B 栈回传：Errno [RSP]→[RSP+0x2f0]→[RSP+0x268]（0xe6e822/0xe6e826/0xe6e85b）+ duffcopy 0x4746d0=128B ×2（0xe6e84a/0xe6e88a）；Errno 基 [RSP+0x268]/Data 基 [RSP+0x270]
	if err != nil {                                                  // TEST RAX=err.itab（0xe6e893→JNZ 0xe6e939）
		// 错误不中止：打点+zap 后落穿 0xe6ec3c（BgColor 循环入口，0xe6eb19 JMP 无条件实证——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // Wrapper 全局 [0x22623b0]（0xe6e951）+ CALL 0xcf9940（0xe6e991；静态记录 0x1b01828=freq 批同源，XMM0=1.0 0xe6e958）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT（0xe6e9a5，型 0x1042620=*KeyInfoResponse，&admKeyInfo=[RSP+0x268]）+ json.Marshal 0x521c60（0xe6e9b4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger 0xd1b960（0xe6e9d9）+ slicebytetostring 0x459800（0xe6ea43）+ zap 0xad58c0（0xe6eb14，EBX=2 Error 级 6 变参 [RSP+0x208..0x268)：msg 37B@0x1af1960 尾空格/string(b)/" err"4B@0x1af1980/err eface（R11=itab、型字 [itab+8] 0xe6ea88）/" errCode"8B@0x1af1990/convT64(errCode) 0xe6eac8）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x60] CMP 0xe6e8a4 JNZ 0xe6e8ca——非 nil 即拒（不读 *值；entity SafetyChecker@0x60 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 静态串头 0x1af1a10/0x1af1b00（0xe6e8e0/0xe6e8ef）；log.Error（0xe6e915，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0x190/0x3e9（0xe6e91a/0xe6e91f）+ 26B@0x110b1e3 len 0x1a（0xe6e924/0xe6e92b）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x270+0x10=0x28（[RSP+0x298/0x2a0] 0xe6e8ab/0xe6e8b3）；元素 32B（ADD RDX,0x20 0xe6f0c8）；穷尽 JGE 0xe6f0d2→0xe6f13a
			if reply.Model == mm.Model { // reply.Model@+0x00/+0x08（[RSI]/[RSI+8]）；len 门 0xe6f0d8 短路 + memequal 0x407780（0xe6f0f4）——无 RequestModelString 或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe6f13a；命中路 0xe6f12f CMP i,len→JL 0xe6ec3c 汇入 BgColor 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe6f164）+ convTstring 0x40fd20（0xe6f184，值串装箱）；log.Error（0xe6f1d4，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0x190/0x3e9（0xe6f1d9/0xe6f1de）+ 32B@0x11139c5 len 0x20（0xe6f1e3/0xe6f1ea）
		}
	}
	// BgColor 检（asm 披露：duffcopy 0x4746a6=176B reply→[RSP+0x408..0x4b8) 0xe6ec3c-0xe6ec56——按值收参
	// 小助手内联残迹，循环读体取自副本；直读等价，同构披露保留。循环上界 CMP 0x2 勘误见文件头注）
	for i := 0; i < 2; i++ { // 0xe6ec5f-0xe6ec66：XOR EAX/JMP/INC/CMP RAX,0x2/JGE——仅 i∈{0,1}，BgColor[2] 未检
		if reply.BgColor[i] < 0 || reply.BgColor[i] > 255 { // 副本基+0x30+i*8（[RSP+RAX*8+0x438] 0xe6ec6c）TEST JL 0xe6ec77 + CMP 0xff JLE 0xe6ec87
			log.Error(c, "check param range not allow:")   // [1]iface 0xf4c840（0xe6f069）静态串头 0x1af1ab0={0x110dfeb,28 冒号尾}（0xe6f078）；log.Error（0xe6f0a0，n=1——reason 不入日志）
			return 400, 1001, "bg_color参数每个元素值应>=0并且<=255" // 0x190/0x3e9（0xe6f0a5/0xe6f0aa）+ 46B@0x1126062 len 0x2e（0xe6ec93/0xe6ec98 经 [RSP+0xb0/0x100] 暂存 0xe6f052/0xe6f05a）
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（RAX=[RSP+0x4d0]/RBX=[RSP+0x4d8] 0xe6ecb2-0xe6ecba→CALL 0xe6ecc2）；RAX:RBX=动作串（报告「pid, err := GetPreReportAction(c, <展参>）」勘误见文件头注）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x378..0x408)：duffzero 0x474379=48B（0xe6ecea，LEA RDI,[RSP+0x378]+-0x30 对位→[RSP+0x348..0x378)）；未列字段恒零
		KeyVal: apiKey,      // +0x00（0xe6ecf3/0xe6ed03）
		Model:  reply.Model, // +0x10 值串直读（0xe6ed1b/0xe6ed1e）
		Images: 1,           // +0x30 立即数 0x1（0xe6ed32）
		ImgW:   512,         // +0x38 立即数 0x200（0xe6ed4a）
		ImgH:   512,         // +0x40 立即数 0x200（0xe6ed3e；asm 装配序 ImgH 先于 ImgW=编译器重排，源序按声明）
		Action: action,      // +0x68（0xe6ed56/0xe6ed5e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe6ed6e/0xe6ed76）；duffcopy 0x4746c2=144B 拷出参区（0xe6ed8f）；CALL 0xe6edab；RAX=Errno/RDI=Pid/RSI:R8=err2/R9=errCode2（0xe6edb6 起）
	if err2 != nil {                                            // TEST RSI（0xe6edad→JNZ 0xe6ee6b）
		// 错误不中止：打点+zap 后直落 200 放行。★本核 zap=全族变体（asm 直证）：Marshal 对象=&admKeyInfo
		// （型 *KeyInfoResponse，[RSP+0x268]）、msg=GetKeyInfo 文本 0x1af1960——非 &resp/0x100f760/0x1af1b10
		// 标准形；err/errCode 仍取 PreReportUse 回传（原代码复制粘贴痕迹按原样保留）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                           // CALL 0xcf9940（0xe6eec3；静态记录 0x1b018e8=B3 qpsAdmPreReportUseErr 同源，XMM0=1.0 0xe6ee8a）
		b2, _ := json.Marshal(admKeyInfo)                                                                               // convT（0xe6eed7，型 0x1042620=*KeyInfoResponse，&admKeyInfo=[RSP+0x268]——非 resp）+ Marshal（0xe6eee6）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe6ef0b）+ zap（0xe6f038，6 变参 [RSP+0x1a8..0x208)：msg 0x1af1960 @0xe6ef46——GetKeyInfo 文本勘误见文件头注）
	} else {
		if resp.Errno == 30104 { // CMP RAX,0x7598（0xe6edb6 JZ 0xe6ee39）——无日志直返
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe6ee58）/EBX=0x3ec（0xe6ee5d）；mapaccess1_fast64 全局 [0x2262398] 型 0xf8f2c0 键 0x3ec（0xe6ee39-0xe6ee4c）
		}
		if resp.Errno == 30103 { // CMP RAX,0x7597（0xe6edc0 JZ 0xe6ee07；asm 先 30104 后 30103，报告「1006/1004」方位序勘误见文件头注）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe6ee26）/EBX=0x3ee（0xe6ee2b）；mapaccess 键 0x3ee（0xe6ee07-0xe6ee1a）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6edcb）+ fun[43]@itab+0x170（0xe6edd8）+ 键 22B@0x1105cac（0xe6eddf/0xe6edfb ECX=0x16）；JMP 0xe6f03d
	}
	return 200, 0, "" // 0xc8/0/0（0xe6f03d-0xe6f046）；morestack 存根 0xe6f1f8 区
}

// checkParamForImagesSimpleDraw — FUNC-0xe79700（middle_param_validate.go:2736；body 3577B
// 0xe79700..0xe7a4f9 excl（末条 JMP 0xe7a4f4+5B）/槽位 3584B；626 指令；帧 0x428）。调用方
// wrapper 闭包 FUNC-0xe7dfe0 @0xe7e017（rel32=-0x491c 自算 ✓）。SimpleDraw 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 Range 段，与 C1 SR/Infer 同形）+ safety_checker 禁用 +
// 模型白名单 + ApplyType/InitText/InitImage/SrcS3 值域下沉 B1 助手委托（checkParamRangeForImagesSimpleDraw
// FUNC-0xe7bae0 按值收参）+ GetPreReportAction + PreReportUse 固定槽预占（Images=1/ImgW=512/ImgH=512）+
// 预占 err zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesSimpleDraw(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe79735→CALL 0xe79740；读体分支内重取 0xe79751-0xe79768）
	var bodyBytes []byte
	if req.Body != nil { // 0xe79742
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe7977a/0xe79781）+ io.ReadAll（0xe7978e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe797cc-0xe797d3；itab 分流 0xe79775/0xe79b0c）
	reply := &images_entity.ImagesSimpleDrawParam{}     // newobject 0x1090a40（0xe798ea-0xe798f1；136B 10 字段）；*型 0xf15ee0（0xe7990d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe79906）；TEST RAX 0xe79924→JZ 0xe79a4b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe7992d-0xe79934 + fun[27]（0xe7994e）；log.Error（0xe79a27，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe79a2c-0xe79a3d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe79a4b-0xe79b74）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe79b88）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe79bdb/0xe79be3→CALL 0xe79c00）；Errno 基 [RSP+0x288]/Data 基 [RSP+0x290]（0xe79c02-0xe79c76 + duffcopy 0xe79c2a/0xe79c6a）
	if err != nil {                                                  // TEST RAX（0xe79c73→JNZ 0xe79d19）
		// 错误不中止：打点+zap 后落穿 0xe79ef9（Range 委托出参装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe79d31）+ CALL 0xcf9940（0xe79d71；0x1b01828 同源，XMM0=1.0 0xe79d38）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe79d85，&admKeyInfo=[RSP+0x288]）+ Marshal（0xe79d94）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe79db9）+ zap（0xe79ef4，6 变参 [RSP+0x1c8..0x228)，msg 0x1af1960 @0xe79e02）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x38] CMP 0xe79c84 JNZ 0xe79caa——非 nil 即拒（entity SafetyChecker@0x38 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe79cc0/0xe79ccf；log.Error（0xe79cf5，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe79cfa-0xe79d0b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x290+0x10=0x28（[RSP+0x2b8/0x2c0] 0xe79c8b/0xe79c93）；元素 32B（ADD RDX,0x20 0xe7a3a2）；穷尽 JGE 0xe7a3ac→0xe7a414
			if reply.Model == mm.Model { // memequal 0x407780（0xe79fce）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe7a414；命中路 0xe7a409 CMP i,len→JL 0xe79ef9 汇入 Range 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe7a438）+ convTstring（0xe7a458）；log.Error（0xe7a4a8，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe7a4ad-0xe7a4be
		}
	}
	if failed, reason := checkParamRangeForImagesSimpleDraw(*reply); failed { // 136B 值：Model.ptr 手装 [RSP]+duffcopy 0x4746d0=128B 拷 reply+8→调用栈 [RSP+0x8..0x88)（0xe79ef9-0xe79f2a）+ CALL 0xe7bae0 @0xe79f33（rel32=0x1ba8 自算 ✓，B1 签名按值收参）；TEST AL（0xe79f40 JNZ 0xe7a32e）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe7a345）静态串头 0x1af1ab0（0xe7a354）；log.Error（0xe7a37a，n=1——reason 不入日志）
		return 400, 1001, reason                     // 0x190/0x3e9（0xe7a37f/0xe7a384）+ reason 回传（RBX/RCX 暂存 [RSP+0x120/0xb0] 0xe7a32e/0xe7a336→RCX/RDI 0xe7a389/0xe7a391）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe79f48-0xe79f50→CALL 0xe79f58）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x398..0x428)：duffzero 0x474379（0xe79f73，LEA RDI,[RSP+0x398]+-0x30 对位）；恒零槽同 IDPicture
		KeyVal: apiKey,      // +0x00（0xe79f7c/0xe79f8c）
		Model:  reply.Model, // +0x10（0xe79fa4/0xe79fa7）
		Images: 1,           // +0x30（0xe79fbb）
		ImgW:   512,         // +0x38（0xe79fd3）
		ImgH:   512,         // +0x40（0xe79fc7；装配序同前编译器重排）
		Action: action,      // +0x68（0xe79fdf/0xe79fe7）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe79ff7/0xe79fff）；duffcopy 0x4746c2（0xe7a02a）；CALL 0xe7a046；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe7a048-0xe7a060）
	if err2 != nil {                                            // TEST RSI（0xe7a068→JNZ 0xe7a135）
		// 错误不中止：打点+Marshal+zap 后直落 200 放行（zap CALL 0xe7a314→0xe7a319 汇入实证；标准形 &resp+0x100f760+0x1af1b10）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe7a18d；0x1b018e8 同源，XMM0=1.0 0xe7a154）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760=*PreReportUseResponse（0xe7a1a1，&resp=[RSP+0x1a8]）+ Marshal（0xe7a1b0）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe7a1d5）+ zap（0xe7a314，msg 0x1af1b10 @0xe7a222）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe7a080 JZ 0xe7a103）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe7a122）/EBX=0x3ec（0xe7a127）；mapaccess 键 0x3ec（0xe7a103-0xe7a116）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe7a089 JZ 0xe7a0d1）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe7a0f0）/EBX=0x3ee（0xe7a0f5）；mapaccess 键 0x3ee（0xe7a0d1-0xe7a0e4）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe7a095）+ fun[43]@itab+0x170（0xe7a0a2）+ 键 22B@0x1105cac（0xe7a0a9/0xe7a0c5）；JMP 0xe7a319
	}
	return 200, 0, "" // 0xc8/0/0（0xe7a319-0xe7a322）；morestack 存根 0xe7a4cc 区
}

// checkParamForImagesDocument — FUNC-0xe6d620（middle_param_validate.go:1629；body 3609B
// 0xe6d620..0xe6e439 excl（末条 JMP 0xe6e434+5B）/槽位 3616B；639 指令；帧 0x4c0）。调用方
// wrapper 闭包 FUNC-0xe68f40 @0xe68f77（rel32=0x46a4 自算 ✓）。Document 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 Samples 段）+ safety_checker 禁用 + 模型白名单 + Samples
// [1,10] 检（*int 非 nil 才查，DEC+CMP 0x9/JBE 无符号融合）+ GetPreReportAction + PreReportUse
// 固定槽预占（Images=1/ImgW=512/ImgH=512）+ 预占 err zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesDocument(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe6d655→CALL 0xe6d660；读体分支内重取 0xe6d671-0xe6d688）
	var bodyBytes []byte
	if req.Body != nil { // 0xe6d662
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe6d69a/0xe6d6a1）+ io.ReadAll（0xe6d6ae）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe6d6ec-0xe6d6f3；itab 分流 0xe6d795/0xe6da2c）
	reply := &images_entity.ImagesDocumentParam{}       // newobject 0x10908e0（0xe6d80a-0xe6d811；152B 10 字段）；*型 0xf15be0（0xe6d82d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe6d826）；TEST RAX 0xe6d844→JZ 0xe6d96b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe6d84d-0xe6d854 + fun[27]（0xe6d86e）；log.Error（0xe6d947，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe6d94c-0xe6d95d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6d96b-0xe6da94）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe6daa8）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe6dafb/0xe6db03→CALL 0xe6db20）；Errno 基 [RSP+0x288]/Data 基 [RSP+0x290]（0xe6db22-0xe6db96 + duffcopy 0xe6db4a/0xe6db8a）
	if err != nil {                                                  // TEST RAX（0xe6db93→JNZ 0xe6dc39）
		// 错误不中止：打点+zap 后落穿 0xe6de19（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe6dc51）+ CALL 0xcf9940（0xe6dc91；0x1b01828 同源，XMM0=1.0 0xe6dc58）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe6dca5，&admKeyInfo=[RSP+0x288]）+ Marshal（0xe6dcb4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe6dcd9）+ zap（0xe6de14，6 变参 [RSP+0x1c8..0x228)，msg 0x1af1960 @0xe6dd22）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x40] CMP 0xe6dba4 JNZ 0xe6dbca——非 nil 即拒（entity SafetyChecker@0x40 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe6dbe0/0xe6dbef；log.Error（0xe6dc15，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe6dc1a-0xe6dc2b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x290+0x10=0x28（[RSP+0x2b8/0x2c0] 0xe6dbab/0xe6dbb3）；元素 32B（ADD RDX,0x20 0xe6e2e2）；穷尽 JGE 0xe6e2ec→0xe6e354
			if reply.Model == mm.Model { // memequal 0x407780（0xe6e30e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe6e354；命中路 0xe6e349 CMP i,len→JL 0xe6de19 汇入 Samples 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe6e378）+ convTstring（0xe6e398）；log.Error（0xe6e3e8，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe6e3ed-0xe6e3fe
		}
	}
	// Samples 检（asm 披露：Model.ptr 手装 [RSP+0x428]+duffcopy 0x4746c2=144B reply+8→[RSP+0x430..0x4c0)
	// 0xe6de19-0xe6de4a——152B 按值副本内联残迹，直读等价，同构披露保留）
	if reply.Samples != nil && (*reply.Samples < 1 || *reply.Samples > 10) { // 副本基+0x48=[RSP+0x470]（0xe6de53）TEST nil JZ 0xe6de84 过门 + 解引用 DEC 0xe6de68/CMP 0x9 JBE 0xe6de6f——无符号融合 (u64)(v-1)>9 ≡ v∉[1,10]
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe6e285）静态串头 0x1af1ab0（0xe6e294）；log.Error（0xe6e2ba，n=1——reason 不入日志；failed/reason 暂存 [RSP+0xb0/0x100] trampoline 0xe6de71-0xe6de8c）
		return 400, 1001, "samples参数应>=1且<=10"       // 0x190/0x3e9（0xe6e2bf/0xe6e2c4）+ 26B@0x110b231 len 0x1a（0xe6de76/0xe6de7b；报告「return (1, 26B…)」简记勘误见文件头注）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe6de92-0xe6de9a→CALL 0xe6dea2）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x398..0x428)：duffzero 0x474379（0xe6deca）；恒零槽同 IDPicture
		KeyVal: apiKey,      // +0x00（0xe6ded3/0xe6dee3）
		Model:  reply.Model, // +0x10（0xe6defb/0xe6defe）
		Images: 1,           // +0x30（0xe6df12）
		ImgW:   512,         // +0x38（0xe6df2a）
		ImgH:   512,         // +0x40（0xe6df1e；装配序同前编译器重排）
		Action: action,      // +0x68（0xe6df36/0xe6df3e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe6df4e/0xe6df56）；duffcopy 0x4746c2（0xe6df6f）；CALL 0xe6df8b；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe6df8d-0xe6dfa5）
	if err2 != nil {                                            // TEST RSI（0xe6dfad→JNZ 0xe6e075）
		// 错误不中止：打点+Marshal(&resp 0x100f760)+zap(0x1af1b10) 后直落 200 放行（标准形，zap CALL 0xe6e254→0xe6e259 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe6e0cd；0x1b018e8 同源，XMM0=1.0 0xe6e094）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe6e0e1，&resp=[RSP+0x1a8]）+ Marshal（0xe6e0f0）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe6e115）+ zap（0xe6e254，msg 0x1af1b10 @0xe6e162）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe6dfc0 JZ 0xe6e043）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe6e062）/EBX=0x3ec（0xe6e067）；mapaccess 键 0x3ec（0xe6e043-0xe6e056）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe6dfc9 JZ 0xe6e011）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe6e030）/EBX=0x3ee（0xe6e035）；mapaccess 键 0x3ee（0xe6e011-0xe6e024）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6dfd5）+ fun[43]@itab+0x170（0xe6dfe2）+ 键 22B@0x1105cac（0xe6dfe9/0xe6e005）；JMP 0xe6e259
	}
	return 200, 0, "" // 0xc8/0/0（0xe6e259-0xe6e262）；morestack 存根 0xe6e40c 区
}

// checkParamForImagesChangeBg — FUNC-0xe74f60（middle_param_validate.go:2317；body 3609B
// 0xe74f60..0xe75d79 excl（末条 JMP 0xe75d74+5B）/槽位 3616B；638 指令；帧 0x4c0）。调用方
// wrapper 闭包 FUNC-0xe7d220 @0xe7d257（rel32=-0x82fc 自算 ✓）。ChangeBg 端点：与 Document 核
// 逐段同构（指令数 638≈639、骨架/Samples 段位/预占段/三岔/Set 逐一平移对位），差异=绑定实体型
// 0x1097a20（152B；*型 eface 0xf15b60）与端点专属检换为 Size [0,10]（*int 非 nil 才查，CMP 0xa/JBE
// 无符号单比较）——语义同 Document 函数注。
func (m *middleware) checkParamForImagesChangeBg(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe74f95→CALL 0xe74fa0；读体分支内重取 0xe74fb1-0xe74fc8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe74fa2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe74fda/0xe74fe1）+ io.ReadAll（0xe74fee）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7502c-0xe75033；itab 分流 0xe750d5/0xe7536c）
	reply := &images_entity.ImagesChangeBgParam{}       // newobject 0x1097a20（0xe7514a-0xe75151；152B 11 字段）；*型 0xf15b60（0xe7516d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe75166）；TEST RAX 0xe75184→JZ 0xe752ab 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe7518d-0xe75194 + fun[27]（0xe751ae）；log.Error（0xe75287，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe7528c-0xe7529d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe752ab-0xe753d4）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe753e8）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7543b/0xe75443→CALL 0xe75460）；Errno 基 [RSP+0x288]/Data 基 [RSP+0x290]（0xe75462-0xe754d6 + duffcopy 0xe7548a/0xe754ca）
	if err != nil {                                                  // TEST RAX（0xe754d3→JNZ 0xe75579）
		// 错误不中止：打点+zap 后落穿 0xe75759（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe75591）+ CALL 0xcf9940（0xe755d1；0x1b01828 同源，XMM0=1.0 0xe75598）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe755e5，&admKeyInfo=[RSP+0x288]）+ Marshal（0xe755f4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe75619）+ zap（0xe75754，6 变参 [RSP+0x1c8..0x228)，msg 0x1af1960 @0xe75662）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x48] CMP 0xe754e4 JNZ 0xe7550a——非 nil 即拒（entity SafetyChecker@0x48 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe75520/0xe7552f；log.Error（0xe75555，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe7555a-0xe7556b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x290+0x10=0x28（[RSP+0x2b8/0x2c0] 0xe754eb/0xe754f3）；元素 32B（ADD RDX,0x20 0xe75c22）；穷尽 JGE 0xe75c2c→0xe75c94
			if reply.Model == mm.Model { // memequal 0x407780（0xe75c4e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe75c94；命中路 0xe75c89 CMP i,len→JL 0xe75759 汇入 Size 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe75cb8）+ convTstring（0xe75cd8）；log.Error（0xe75d28，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe75d2d-0xe75d3e
		}
	}
	// Size 检（asm 披露：152B 按值副本装配同 Document 0xe75759-0xe7578a 内联残迹，直读等价）
	if reply.Size != nil && (*reply.Size < 0 || *reply.Size > 10) { // 副本基+0x38=[RSP+0x460]（0xe75793）TEST nil JZ 0xe757be 过门 + 解引用 CMP qword 0xa/JBE 0xe757a9——无符号单比较 (u64)v≤10（v<0 与 v>10 同拒，报告复审勘误成立）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe75bc5）静态串头 0x1af1ab0（0xe75bd4）；log.Error（0xe75bfa，n=1——reason 不入日志；failed/reason 暂存 [RSP+0xb0/0x100] trampoline 0xe757ab-0xe757c6）
		return 400, 1001, "size参数应>=0且<=10"          // 0x190/0x3e9（0xe75bff/0xe75c04）+ 23B@0x11072d2 len 0x17（0xe757b0/0xe757b5）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe757cc-0xe757d4→CALL 0xe757e0）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x398..0x428)：duffzero 0x474379（0xe7580a）；恒零槽同 IDPicture
		KeyVal: apiKey,      // +0x00（0xe75813/0xe75823）
		Model:  reply.Model, // +0x10（0xe7583b/0xe7583e）
		Images: 1,           // +0x30（0xe75852）
		ImgW:   512,         // +0x38（0xe7586a）
		ImgH:   512,         // +0x40（0xe7585e；装配序同前编译器重排）
		Action: action,      // +0x68（0xe75876/0xe7587e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe7588e/0xe75896）；duffcopy 0x4746c2（0xe758af）；CALL 0xe758cb；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe758cd-0xe758e5）
	if err2 != nil {                                            // TEST RSI（0xe758ed→JNZ 0xe759b5）
		// 错误不中止：打点+Marshal(&resp 0x100f760)+zap(0x1af1b10) 后直落 200 放行（标准形，zap CALL 0xe75b94→0xe75b99 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe75a0d；0x1b018e8 同源，XMM0=1.0 0xe759d4）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe75a21，&resp=[RSP+0x1a8]）+ Marshal（0xe75a30）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe75a55）+ zap（0xe75b94，msg 0x1af1b10 @0xe75aa2）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe75900 JZ 0xe75983）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe759a2）/EBX=0x3ec（0xe759a7）；mapaccess 键 0x3ec（0xe75983-0xe75996）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe75909 JZ 0xe75951）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe75970）/EBX=0x3ee（0xe75975）；mapaccess 键 0x3ee（0xe75951-0xe75964）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe75915）+ fun[43]@itab+0x170（0xe75922）+ 键 22B@0x1105cac（0xe75929/0xe75945）；JMP 0xe75b99
	}
	return 200, 0, "" // 0xc8/0/0（0xe75b99-0xe75ba2）；morestack 存根 0xe75d4c 区
}

// checkParamForImages — FUNC-0xe66200（middle_param_validate.go:910；body 3673B
// 0xe66200..0xe67059 excl（末条 JMP 0xe67054+5B）/槽位 3680B；651 指令；帧 0x458）。调用方
// wrapper 闭包 FUNC-0xe65f20 @0xe65f57（rel32=0x2a4 自算 ✓）。Text2Img 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 Range 段）+ safety_checker 禁用 + 模型白名单 + Range 委托
// （checkParamRangeForImages FUNC-0xe67060 按值收参，style/prompt/negative/width/height/samples/
// steps/seed/guidance/strength 九项值域全部下沉）+ GetPreReportAction + PreReportUse 动态槽预占
// （Images=*Samples|1/ImgW=*Width|512/ImgH=*Height|512 三可选字段缺省，全族唯二动态槽之一——
// C1 SR/Infer 与其余五核均常量 {1,512,512}）+ 预占 err zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImages(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe66235→CALL 0xe66240；读体分支内重取 0xe66251-0xe66268）
	var bodyBytes []byte
	if req.Body != nil { // 0xe66242
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe6627a/0xe66281）+ io.ReadAll（0xe6628e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe662cc-0xe662d3；itab 分流 0xe66375/0xe6660c）
	reply := &images_entity.ImagesText2ImgParam{}       // newobject 0x10aa2c0（0xe663ea-0xe663f1；200B 15 字段）；*型 0xf15f60（0xe6640d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe66406）；TEST RAX 0xe66424→JZ 0xe6654b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe6642d-0xe66434 + fun[27]（0xe6644e）；log.Error（0xe66527，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe6652c-0xe6653d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6654b-0xe66674）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe66688）→[RSP+0x178/0x118]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe666db/0xe666e3→CALL 0xe66700）；Errno 基 [RSP+0x2b8]/Data 基 [RSP+0x2c0]（0xe66702-0xe66776 + duffcopy 0xe6672a/0xe6676a）
	if err != nil {                                                  // TEST RAX（0xe66773→JNZ 0xe6681c）
		// 错误不中止：打点+zap 后落穿 0xe669f9（Range 委托出参装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe66834）+ CALL 0xcf9940（0xe66874；0x1b01828 同源，XMM0=1.0 0xe6683b）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe66888，&admKeyInfo=[RSP+0x2b8]）+ Marshal（0xe66897）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe668c0）+ zap（0xe669f4，6 变参 [RSP+0x1f8..0x258)，msg 0x1af1960 @0xe66902）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x80] CMP 0xe66784 JNZ 0xe667ad——非 nil 即拒（entity SafetyChecker@0x80 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe667c3/0xe667d2；log.Error（0xe667f8，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe667fd-0xe6680e
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x2c0+0x10=0x28（[RSP+0x2e8/0x2f0] 0xe6678e/0xe66796）；元素 32B（ADD RDX,0x20 0xe66f02）；穷尽 JGE 0xe66f0c→0xe66f74
			if reply.Model == mm.Model { // memequal 0x407780（0xe66f2e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe66f74；命中路 0xe66f69 CMP i,len→JL 0xe669f9 汇入 Range 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe66f98）+ convTstring（0xe66fb8）；log.Error（0xe67008，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe6700d-0xe6701e
		}
	}
	if failed, reason := checkParamRangeForImages(*reply); failed { // 200B 值：Model.ptr 手装 [RSP]+duffcopy 0x474698=192B 拷 reply+8→调用栈 [RSP+0x8..0xc8)（0xe669f9-0xe66a2a）+ CALL 0xe67060 @0xe66a33（rel32=0x628 自算 ✓，B1 签名按值收参）；TEST AL（0xe66a40 JNZ 0xe66e8e）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe66ea5）静态串头 0x1af1ab0（0xe66eb4）；log.Error（0xe66eda，n=1——reason 不入日志）
		return 400, 1001, reason                     // 0x190/0x3e9（0xe66edf/0xe66ee4）+ reason 回传（RBX/RCX 暂存 [RSP+0x150/0xd8] 0xe66e8e/0xe66e96→RCX/RDI 0xe66ee9/0xe66ef1）
	}
	// 三可选字段缺省（全族唯二动态槽之一）：nil 即常量缺省，非 nil 解引用
	samplesVal := 1  // [reply+0x60] Samples *int（0xe66a50 TEST JZ→MOV EDX,0x1 0xe66a5e；非 nil 解引用 0xe66a59）
	heightVal := 512 // [reply+0x58] Height *int（0xe66a63 TEST JZ→MOV ESI,0x200 0xe66a71）
	widthVal := 512  // [reply+0x50] Width *int（0xe66a86 TEST JZ→MOV EDI,0x200 0xe66a94）
	if reply.Samples != nil {
		samplesVal = *reply.Samples
	}
	if reply.Height != nil {
		heightVal = *reply.Height
	}
	if reply.Width != nil {
		widthVal = *reply.Width
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe66aa1-0xe66aa9→CALL 0xe66ab1；报告「GetPreReportAction(c, pre)」两参形勘误见文件头注）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x3c8..0x458)：duffzero 0x474379（0xe66acc，LEA RDI,[RSP+0x3c8]+-0x30 对位）
		KeyVal: apiKey,      // +0x00（0xe66ad5/0xe66ae5）
		Model:  reply.Model, // +0x10（0xe66afd/0xe66b00）
		Images: samplesVal,  // +0x30 动态（[RSP+0xd0]→[RSP+0x3f8] 0xe66b14/0xe66b1c）
		ImgW:   widthVal,    // +0x38 动态（[RSP+0xc8]→[RSP+0x400] 0xe66b34/0xe66b3c）
		ImgH:   heightVal,   // +0x40 动态（[RSP+0xf0]→[RSP+0x408] 0xe66b24/0xe66b2c；asm 装配序 Images→ImgH→ImgW=编译器重排，源序按声明）
		Action: action,      // +0x68（0xe66b44/0xe66b4c）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe66b5c/0xe66b64）；duffcopy 0x4746c2（0xe66b8a）；CALL 0xe66ba6；RAX=Errno→[RSP+0x1d8]/RDI=Pid→[RSP+0x1f0]/RSI=err2.itab/R9=errCode2（0xe66ba8-0xe66bc0）
	if err2 != nil {                                            // TEST RSI（0xe66bc8→JNZ 0xe66c95）
		// 错误不中止：打点+Marshal(&resp 0x100f760)+zap(0x1af1b10) 后直落 200 放行（标准形，zap CALL 0xe66e74→0xe66e79 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe66ced；0x1b018e8 同源，XMM0=1.0 0xe66cb4）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe66d01，&resp=[RSP+0x1d8]）+ Marshal（0xe66d10）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe66d35）+ zap（0xe66e74，msg 0x1af1b10 @0xe66d82）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe66be0 JZ 0xe66c63）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe66c82）/EBX=0x3ec（0xe66c87）；mapaccess 键 0x3ec（0xe66c63-0xe66c76）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe66be9 JZ 0xe66c31）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe66c50）/EBX=0x3ee（0xe66c55）；mapaccess 键 0x3ee（0xe66c31-0xe66c44）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe66bf5）+ fun[43]@itab+0x170（0xe66c02）+ 键 22B@0x1105cac（0xe66c09/0xe66c25）；JMP 0xe66e79
	}
	return 200, 0, "" // 0xc8/0/0（0xe66e79-0xe66e82）；morestack 存根 0xe6702c 区
}

// checkParamForImagesOcrTable — FUNC-0xe78840（middle_param_validate.go:2653；body 3769B
// 0xe78840..0xe796f9 excl（末条 JMP 0xe796f4+5B）/槽位 3776B；661 指令；帧 0x560）。调用方
// wrapper 闭包 FUNC-0xe7dd20 @0xe7dd57（rel32=-0x551c 自算 ✓）。OcrTable 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 apply_type 段）+ safety_checker 禁用 + 模型白名单 +
// apply_type 双值白名单（非 nil 才查，现建 map[string]bool{"table","chart"}）+ GetPreReportAction +
// PreReportUse 固定槽预占（Images=1/ImgW=512/ImgH=512）+ 预占 err zap 落 200 + 30104/30103→401
// 拒无日志。无 Range 段（apply_type {table,chart} 为本端点专属值，与 B 组助手族 {noface}/{human,
// object}/{image,text} 同为值域复刻模式）。
func (m *middleware) checkParamForImagesOcrTable(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe78875→CALL 0xe78880；读体分支内重取 0xe78891-0xe788a8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe78882
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe788ba/0xe788c1）+ io.ReadAll（0xe788ce）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7890c-0xe78913；itab 分流 0xe789b5/0xe78c4c）
	reply := &images_entity.ImagesOcrTableParam{}       // newobject 0x10741e0（0xe78a2a-0xe78a31；112B 7 字段）；*型 0xf15da0（0xe78a4d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe78a46）；TEST RAX 0xe78a64→JZ 0xe78b8b 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe78a6d-0xe78a74 + fun[27]（0xe78a8e）；log.Error（0xe78b67，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe78b6c-0xe78b7d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe78b8b-0xe78cb4）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe78cc8）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe78d1b/0xe78d23→CALL 0xe78d40）；Errno 基 [RSP+0x328]/Data 基 [RSP+0x330]（0xe78d42-0xe78db6 + duffcopy 0xe78d6a/0xe78daa）
	if err != nil {                                                  // TEST RAX（0xe78db3→JNZ 0xe78e59）
		// 错误不中止：打点+zap 后落穿 0xe79039（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe78e71）+ CALL 0xcf9940（0xe78eb1；0x1b01828 同源，XMM0=1.0 0xe78e78）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe78ec5，&admKeyInfo=[RSP+0x328]）+ Marshal（0xe78ed4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe78ef9）+ zap（0xe79034，6 变参 [RSP+0x258..0x2b8)，msg 0x1af1960 @0xe78f42）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x30] CMP 0xe78dc4 JNZ 0xe78dea——非 nil 即拒（entity SafetyChecker@0x30 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe78e00/0xe78e0f；log.Error（0xe78e35，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe78e3a-0xe78e4b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x330+0x10=0x28（[RSP+0x358/0x360] 0xe78dcb/0xe78dd3）；元素 32B（ADD RDX,0x20 0xe795a2）；穷尽 JGE 0xe795ac→0xe79614
			if reply.Model == mm.Model { // memequal 0x407780（0xe795ce）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe79614；命中路 0xe79609 CMP i,len→JL 0xe79039 汇入 apply_type 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe79638）+ convTstring（0xe79658）；log.Error（0xe796a8，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe796ad-0xe796be
		}
	}
	// apply_type 检（asm 披露：duffcopy 0x4746de=112B reply→[RSP+0x2b8..0x328) 0xe79039-0xe79053——按值收参
	// 小助手内联残迹，直读等价，同构披露保留；map 现建每次调用重建）
	if reply.ApplyType != nil { // 副本基+0x28=[RSP+0x2e0]（0xe7905c）CMP JZ 0xe7913c——非 nil 才查
		m := map[string]bool{"table": true, "chart": true} // 现建 0xe7906b-0xe79112（hstruct [RSP+0x1c8..0x1f8) XMM15 清零 ×3+hmap [RSP+0x4c8] 0xe790b3+duffzero 0x474379 [RSP+0x4a0..0x4d0) 0xe790aa+fastrand 0x45a600（0xe790c3）+mapassign_faststr 0x417e60 ×2：键 "table"5B@0x10eeee5（0xe790de/0xe790e5）0xe790ea/键 "chart"5B@0x10eeeea（0xe79101/0xe79108）0xe7910d）
		if _, ok := m[*reply.ApplyType]; !ok {             // 解引用 [RSP+0x2e0]→[RAX]/[RAX+8] 0xe79115-0xe79120；mapaccess2_faststr 0x417a80（0xe79133）；TEST BL 0xe79138
			log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe79545）静态串头 0x1af1ab0（0xe79554）；log.Error（0xe7957a，n=1——reason 不入日志；failed/reason trampoline 0xe79144-0xe79157）
			return 400, 1001, "非法参数apply_type"           // 0x190/0x3e9（0xe7957f/0xe79584）+ 22B@0x1105d30 len 0x16（0xe79149/0xe7914e）
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe7915d-0xe79165→CALL 0xe7916d）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x438..0x4c8)：duffzero 0x474379（0xe7918a，LEA RDI,[RSP+0x438]+-0x30 对位）；恒零槽同 IDPicture
		KeyVal: apiKey,      // +0x00（0xe79193/0xe791a3）
		Model:  reply.Model, // +0x10（0xe791bb/0xe791be）
		Images: 1,           // +0x30（0xe791d2）
		ImgW:   512,         // +0x38（0xe791ea）
		ImgH:   512,         // +0x40（0xe791de；装配序同前编译器重排）
		Action: action,      // +0x68（0xe791f6/0xe791fe）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe7920e/0xe79216）；duffcopy 0x4746c2（0xe7922f）；CALL 0xe7924b；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe7924d-0xe79265）
	if err2 != nil {                                            // TEST RSI（0xe7926d→JNZ 0xe79335）
		// 错误不中止：打点+Marshal(&resp 0x100f760)+zap(0x1af1b10) 后直落 200 放行（标准形，zap CALL 0xe79514→0xe79519 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe7938d；0x1b018e8 同源，XMM0=1.0 0xe79354）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe793a1，&resp=[RSP+0x1a8]）+ Marshal（0xe793b0）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe793d5）+ zap（0xe79514，msg 0x1af1b10 @0xe79422）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe79280 JZ 0xe79303）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe79322）/EBX=0x3ec（0xe79327）；mapaccess 键 0x3ec（0xe79303-0xe79316）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe79289 JZ 0xe792d1）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe792f0）/EBX=0x3ee（0xe792f5）；mapaccess 键 0x3ee（0xe792d1-0xe792e4）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe79295）+ fun[43]@itab+0x170（0xe792a2）+ 键 22B@0x1105cac（0xe792a9/0xe792c5）；JMP 0xe79519
	}
	return 200, 0, "" // 0xc8/0/0（0xe79519-0xe79522）；morestack 存根 0xe796cc 区
}

// checkParamForImagesPanoramaGen — FUNC-0xe6b7a0（middle_param_validate.go:1457；body 3801B
// 0xe6b7a0..0xe6c679 excl（末条 JMP 0xe6c674+5B）/槽位 3808B；681 指令；帧 0x488）。调用方
// wrapper 闭包 FUNC-0xe689c0 @0xe689f7（rel32=0x2da4 自算 ✓）。PanoramaGen 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 prompt/Width 段）+ safety_checker 禁用 + 模型白名单 +
// Prompt rune 数 ≤500 检（countrunes）+ Width ∈[512,4096] 检（无符号融合）+ GetPreReportAction +
// PreReportUse 固定槽预占（Images=1/ImgW=512/ImgH=512）但 Action 受 Model 枚举闸控（三值白名单外
// Action 置空串）+ 预占 err zap 落 200 + 30104/30103→401 拒无日志（报告「无独有检」勘误见文件头注）。
func (m *middleware) checkParamForImagesPanoramaGen(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe6b7d5→CALL 0xe6b7e0；读体分支内重取 0xe6b7f1-0xe6b808）
	var bodyBytes []byte
	if req.Body != nil { // 0xe6b7e2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe6b81a/0xe6b821）+ io.ReadAll（0xe6b82e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe6b86c-0xe6b873；itab 分流 0xe6b915/0xe6bbac）
	reply := &images_entity.ImagesPanoramaGenParam{}    // newobject 0x1056680（0xe6b98a-0xe6b991；96B 5 字段）；*型 0xf15de0（0xe6b9ad）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe6b9a6）；TEST RAX 0xe6b9c4→JZ 0xe6baeb 成功前跳
		log.Error(c, err.Error(), c.Mid()) // 0xe6b9cd-0xe6b9d4 + fun[27]（0xe6b9ee）；log.Error（0xe6bac7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe6bacc-0xe6badd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6baeb-0xe6bc14）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe6bc28）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe6bc7b/0xe6bc83→CALL 0xe6bca0）；Errno 基 [RSP+0x2e8]/Data 基 [RSP+0x2f0]（0xe6bca2-0xe6bd16 + duffcopy 0xe6bcca/0xe6bd0a）
	if err != nil {                                                  // TEST RAX（0xe6bd13→JNZ 0xe6bdb9）
		// 错误不中止：打点+zap 后落穿 0xe6bf99（按值副本装配入口——safety/白名单整段被跳过）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe6bdd1）+ CALL 0xcf9940（0xe6be11；0x1b01828 同源，XMM0=1.0 0xe6bdd8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe6be25，&admKeyInfo=[RSP+0x2e8]）+ Marshal（0xe6be34）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe6be59）+ zap（0xe6bf94，6 变参 [RSP+0x288..0x2e8)，msg 0x1af1960 @0xe6bea2）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x28] CMP 0xe6bd24 JNZ 0xe6bd4a——非 nil 即拒（entity SafetyChecker@0x28 对位；全家族最小偏移）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe6bd60/0xe6bd6f；log.Error（0xe6bd95，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe6bd9a-0xe6bdab
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@Data 基 0x2f0+0x10=0x28（[RSP+0x318/0x320] 0xe6bd2b/0xe6bd33）；元素 32B（ADD RDX,0x20 0xe6c522）；穷尽 JGE 0xe6c52c→0xe6c594
			if reply.Model == mm.Model { // memequal 0x407780（0xe6c54e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe6c594；命中路 0xe6c589 CMP i,len→JL 0xe6bf99 汇入 prompt/Width 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe6c5b8）+ convTstring（0xe6c5d8）；log.Error（0xe6c628，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe6c62d-0xe6c63e
		}
	}
	// prompt/Width 检（asm 披露：duffcopy 0x4746ec=96B reply→[RSP+0x1c8..0x228) 0xe6bf99-0xe6bfb3——按值收参
	// 小助手内联残迹，直读等价，同构披露保留；两检共享失败块 0xe6c4ae，prompt 失败短路跳过 Width 检）
	failed := false
	reason := ""
	if utf8.RuneCountInString(reply.Prompt) > 500 { // 副本基+0x10/+0x18=[RSP+0x1d8/0x1e0]（0xe6bfbc/0xe6bfc4）→ countrunes 0x468f20（0xe6bfcc）CMP 0x1f4 JLE 0xe6bfd7；>500 拒
		failed = true
		reason = "prompt参数最多500个字符" // 30B@0x1110e1b（0xe6bfe3；len 0x1e @0xe6bfde）
	} else if reply.Width < 512 || reply.Width > 4096 { // 副本基+0x20=[RSP+0x1e8]（0xe6bfec，entity Width int 值算术）ADD -0x200/CMP 0xe00/JA 0xe6c007——无符号融合 (u64)(v-0x200)>0xe00 ≡ v∉[512,4096]
		failed = true
		reason = "width参数应>=512，<=4096" // 28B@0x110e023（0xe6c01b；len 0x1c @0xe6c016，全角逗号）
	}
	if failed { // TEST AL（0xe6c022 JNZ 0xe6c4ae；failed/reason 暂存 [RSP+0xb0/0x100] 0xe6c4ae/0xe6c4b6）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe6c4c5）静态串头 0x1af1ab0（0xe6c4d4）；log.Error（0xe6c4fa，n=1——reason 不入日志）
		return 400, 1001, reason                     // 0x190/0x3e9（0xe6c4ff/0xe6c504）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe6c02a-0xe6c032→CALL 0xe6c03a）——asm 先取 action 装槽后比对清零，落码按此序
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x3f8..0x488)：duffzero 0x474379（0xe6c055，LEA RDI,[RSP+0x3f8]+-0x30 对位）；恒零槽同 IDPicture
		KeyVal: apiKey,      // +0x00（0xe6c05e/0xe6c06e）
		Model:  reply.Model, // +0x10（0xe6c086/0xe6c089）
		Images: 1,           // +0x30（0xe6c09d）
		ImgW:   512,         // +0x38（0xe6c0b5）
		ImgH:   512,         // +0x40（0xe6c0a9；装配序同前编译器重排）
		Action: action,      // +0x68（0xe6c0c1/0xe6c0c9）
	}
	switch reply.Model { // Model 枚举闸（0xe6c0d1-0xe6c167：len 门 0xb + 内联立即数三连比 0x30535f5643303633
	case "360CV_S0_V5": //   ="360CV_S0"+0x565f"_V"+0x35"5" @0xe6c0e2-0xe6c100 / 0x30435f5643303633="360CV_C0…" @0xe6c114-0xe6c133 / 0x30575f5643303633="360CV_W0…" @0xe6c148-0xe6c162）
	case "360CV_C0_V5":
	case "360CV_W0_V5":
	default:
		pre.Action = "" // 非白名单 Model：Action 槽 MOVUPS XMM15 清零（0xe6c169 [RSP+0x460..0x470)）——预占 Action 空串（报告「无枚举检」勘误见文件头注）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe6c17a/0xe6c182）；duffcopy 0x4746c2（0xe6c1aa）；CALL 0xe6c1c3；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab/R9=errCode2（0xe6c1c5-0xe6c1dd）
	if err2 != nil {                                            // TEST RSI（0xe6c1e5→JNZ 0xe6c2b9）
		// 错误不中止：打点+Marshal(&resp 0x100f760)+zap(0x1af1b10) 后直落 200 放行（标准形，zap CALL 0xe6c494→0xe6c499 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe6c311；0x1b018e8 同源，XMM0=1.0 0xe6c2d8）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe6c325，&resp=[RSP+0x1a8]）+ Marshal（0xe6c334）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe6c359）+ zap（0xe6c494，msg 0x1af1b10 @0xe6c3a2）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe6c200 JZ 0xe6c287）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe6c2a6）/EBX=0x3ec（0xe6c2ab）；mapaccess 键 0x3ec（0xe6c287-0xe6c29a）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe6c20d JZ 0xe6c255）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe6c274）/EBX=0x3ee（0xe6c279）；mapaccess 键 0x3ee（0xe6c255-0xe6c268）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6c219）+ fun[43]@itab+0x170（0xe6c226）+ 键 22B@0x1105cac（0xe6c22d/0xe6c249）；JMP 0xe6c499
	}
	return 200, 0, "" // 0xc8/0/0（0xe6c499-0xe6c4a2）；morestack 存根 0xe6c64c 区
}
