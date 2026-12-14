// Reconstruction of app/internal/router/middleware — param_validate 第二波 C 批 C1 组（images 族 1）：
// checkParamForImagesExtractImageFeature / checkParamForImagesSamAutoMask / checkParamForImagesOcr /
// checkParamForImagesAutoRmWatermark / checkParamForImagesSR / checkParamForImagesInfer
// 6 个 check 核心 R06 落码（asm-first 逐语义恢复）。
//
// 范围（6 函数，字节升序；analysis/function_reports 五件套为依据面，disassembly.asm 为唯一裁决面）：
//
//	checkParamForImagesExtractImageFeature FUNC-0xe72c40（槽位 2400B=listing body 2374B+26B 填充/
//		427 指令；middle_param_validate.go:2128；调用方 wrapper FUNC-0xe69fc0 @0xe69ff7
//		CALL rel32=0x8c44 自算 ✓（wrapper asm 直证 0xe69ff7 e8448c0000），B10 钉扎）
//	checkParamForImagesSamAutoMask         FUNC-0xe744a0（槽位 2752B=body 2726B+26B 填充/
//		488 指令；2265；wrapper FUNC-0xe6a540 @0xe6a577 rel32=0x9f24 自算 ✓）
//	checkParamForImagesOcr                 FUNC-0xe76dc0（槽位 3392B=body 3366B+26B 填充/
//		589 指令；2487；wrapper FUNC-0xe7d7a0 @0xe7d7d7 rel32=-0x6a1c 自算 ✓）
//	checkParamForImagesAutoRmWatermark     FUNC-0xe77b00（槽位 3392B=body 3366B+26B 填充/
//		589 指令；2570；wrapper FUNC-0xe7da60 @0xe7da97 rel32=-0x5f9c 自算 ✓）
//	checkParamForImagesSR                  FUNC-0xe70180（槽位 3552B=body 3545B+7B 填充/
//		620 指令；1878；wrapper FUNC-0xe69780 @0xe697b7 rel32=0x69c4 自算 ✓）
//	checkParamForImagesInfer               FUNC-0xe71e60（槽位 3552B=body 3545B+7B 填充/
//		620 指令；2045；wrapper FUNC-0xe69d00 @0xe69d37 rel32=0x8124 自算 ✓）
//
// 六核共享骨架（asm 逐件落注，与 B2/B3 核互锁；帧内仅 GetKeyInfo 回传副本基/暂存槽随实体尺寸平移）：
// body 读（fun[37]@itab+0x140 + req+0x40 Body.itab 判空 + convI2I 0xfa5aa0 + io.ReadAll 0x481b20）→
// 回卷①（bytes.Buffer 0x100a7e0/assertI2I2 0xfa5fa0/nopCloserWriterTo itab 0x1afb398 或 nopCloser
// itab 0x1afb3c0 二态重装，与 A3/B2 全同）→ ShouldBindJSON（fun[50]@itab+0x1a8；绑定失败路
// err.Error@itab+0x18 + Mid fun[27]@itab+0xf0 + log.Error 0xd1bea0 n=2 → 400/1001/"请检查参数
// 类型和必传参数"36B@0x11199dc，不回卷）→ 原始体二次还原 → ApiKeyString 0xd1ab20 → GetKeyInfo
// （fun[0]@itab+0x18；136B 栈回传 Errno 直存+duffcopy 0x4746d0 ×2）→【err 路逐核三形，asm 直证】：
//
//	extract_image_feature：QpsCountLog+Marshal+zap 后直返 200 放行（本核无后续段可落穿，0xe73419
//	  块与白名单命中 JL 汇合；safety/白名单整段被跳过——报告「fail-open」成立）；
//	sam_auto_mask：同上打点+zap 后落穿 output_format 门（0xe74c74→0xe74c79 无返回实证，
//	  safety/白名单被跳过）；
//	ocr/auto_rm_watermark：同上打点+zap 后落穿 GetPreReportAction+PreReportUse 预占段
//	  （0xe775b4→0xe775b9、0xe782f4→0xe782f9 无返回实证）；
//	sr/infer：同上打点+zap 后落穿 Range 助手委托（0xe70974→0xe70979、0xe72654→0xe72659 无返回
//	  实证——与 B3 audio 同形；四核打点同用静态记录 0x1b01828，复用 freq 批 qpsAdmGetKeyInfoErr）。
//
// →【err==nil 路】safety_checker 非 nil 即拒（CMP [reply+off] JNZ，不读 *值；off 逐核=实体偏移：
// extract 0x38/sam 0x48/ocr·autorm 0x28/sr·infer 0x30）→ Data.RateLimit 白名单（元素 32B、
// reply.Model 值串 vs mm.Model 单比较 memequal 0x407780 短路——六核均无 RequestModelString 或路，
// A 批四核的或路在本族 asm 缺省核对）→ 穷尽 log.Error（第二参 reply.Model 值串 convTstring 装箱，
// 与 B2 images 核 *string 指针入 iface 异形）+ "model参数对应模型未授权"32B@0x11139c5。
// 【端点专属段三形】：extract=无（最小子集）；sam=output_format 双值白名单（非 nil 才查，现建
// map[string]bool，miss 路 log n=1）；ocr/autorm/sr/infer=GetPreReportAction（0xd1de40 包级，
// RAX=c.itab/RBX=c.data 单参）+ PreReportUse 固定槽预占（PreReportUseParam 144B：KeyVal/Model/
// Images=1/ImgW=512/ImgH=512/Action=路由动作，UseTokensReq/UseTokensRep/ReqId/UserId/Quality
// 恒零；ocr/autorm 无 Range 段，sr/infer 在白名单与预占段之间插 Range 助手委托——duffcopy
// 0x4746c2 144B/0x4746b4 160B 按值收参 + CALL 0xe7b5a0/0xe7b7e0（rel32 自算 ✓）+ TEST AL，
// B1 签名 (bool,string) 对接）→ PreReportUse（fun[4]@itab+0x38，duffcopy 0x4746c2 144B 拷出参区）
// → err 即打点（静态记录 0x1b018e8，复用 B3 qpsAdmPreReportUseErr）+Marshal+zap 后落 200 放行
// （不中止，与 B3 audio 同形）；err==nil：30104→(401,1004,code.Text)、30103→(401,1006) 均无日志
// 直返（与 B2 images 核带日志异形）；Set("adm_pre_report_use_pid", resp.Data.Pid) → (200,0,"")。
//
// 报告-vs-asm 勘误（asm 直证）：
//   - e72c40 报告绑定失败路第二参「fun[39] RequestID (itab+0xf0)」槽位号误书：itab+0xf0=fun[27]=
//     Mid（B2/B3 同槽同法，genmod 头注同口径）；报告「logger.Error(... err.(类型).Message ...)」
//     被否证：0xe7337b-0xe7338e 实为 error 接口→eface 装箱（R11=err.itab、型字=[itab+0x8]、
//     数据原样），非 Message 字段访问，落码取 err 整体入参。
//   - e70180/e71e60 报告伪源码「pid, err := GetPreReportAction(c, <参>)」被否证：0xd1de40 调用
//     仅装配 RAX=c.itab/RBX=c.data 单参（0xe709a8-0xe709b8/0xe72688-0xe72698），返回 RAX:RBX=动作
//     串，无第二参；「三岔 1006/1004」方位序误书：asm 先 CMP 0x7598(30104)→1004 后 CMP
//     0x7597(30103)→1006（与 B2/B3 预占三岔序一致），行为无差、源序按 asm 落码。
//   - e744a0 报告「GetKeyInfo-err 落穿 output_format 检查」「键 0x1105d04/0x110b24b」与 asm 一致
//     成立；e76dc0/e77b00 报告伪源码（GetPreReportAction(c) 单参 + Images/ImgW/ImgH/Action 四槽
//     固定值）经 asm 逐槽复核成立（0x3b8=1/0x3c0=0x200/0x3c8=0x200/0x3f0=action，两核同值）。
//   - e72c40 报告「GetKeyInfo 失败=跳过校验直接放行 200」成立（本核特有形态：无段可落穿故为
//     直返 200，与同族落穿形语义等价）。
//   - 跨文件观测：B3 evalaud 文件头注「0x1af1ab0={0x110dfb5,28}」指针值误书——本轮 ELF 直读
//     0x1af1ab0={0x110dfeb,28}="check param range not allow:"（0x110dfb5 落在 "pre report apikey
//     day limit " 串区内）；串内容结论（冒号尾、与 A 批 0x1af1a40 尾空格形 0x110df97 异串）不变，
//     已交付源码面不受影响，登记勘误随本轮披露。
//
// asm 结构披露（同构保留）：
//   - sam_auto_mask output_format 门入口处 duffcopy 0x4746b4=160B 值拷 reply→[RSP+0x3a8..0x448)
//     （0xe74c79-0xe74c93）后 CMP [RSP+0x3f8]（=拷贝基+0x50 OutputFormat）——按值收参小助手被
//     内联的残迹（与 moderations 内联 Range 的 duffcopy 残迹同族）；单线程读侧直读等价，
//     落码取直读 reply 形（置信 A）。
//   - 白名单循环耗尽/命中汇合：六核均为「命中后 CMP i,len→JL 汇入后继段」编译器合并结构
//     （0xe734a6/0xe74e66/0xe77a06/0xe78746/0xe70e74/0xe72b54），源形=found+break 惯用式。
//   - PreReportUseParam 字面量 asm 装配序 Images→ImgH→ImgW 为编译器重排（0xe77632/0xe7763e/
//     0xe7764a 等），源序按结构体声明序落码。
//
// ELF 字面量/常量逐串直读复核（本轮 fresh 直读，program header VA→file offset 换算）：
// 36B@0x11199dc="请检查参数类型和必传参数"、32B@0x11139c5="model参数对应模型未授权"、
// 26B@0x110b1e3="非法参数safety_checker"、25B@0x1109cc5="非法参数output_format"、22B@0x1105d04=
// "mask_auto_generate_cnt"、26B@0x110b24b="mask_auto_generate_matting"、22B@0x1105cac=
// "adm_pre_report_use_pid"；静态串头 0x1af1a10={0x1115440,33}="check param part param not
// allow:"、0x1af1b00={0x10fbd99,14}="safety_checker"、0x1af1a30={0x110df7b,28}="check param
// model not allow:"、0x1af1ab0={0x110dfeb,28}="check param range not allow:"（冒号尾，勘误见上）、
// zap msg 0x1af1960={0x111b285,37}="admManageApi GetKeyInfo response err "（尾空格）/
// 0x1af1b10={0x111e23f,39}="admManageApi PreReportUse response err "（尾空格）、zap 键
// 0x1af1980={0x10ea557,4}=" err"（首空格）/0x1af1990={0x10f565f,8}=" errCode"（首空格）；QPS 静态
// 记录 0x1b01828={1.0,"admManageApi","GetKeyInfo","err",0}（freq 批 qpsAdmGetKeyInfoErr 同源复用）/
// 0x1b018e8={1.0,"admManageApi","PreReportUse","err",0}（B3 qpsAdmPreReportUseErr 同源复用）；
// 预占常量 0x1/0x200(512)（Images/ImgW/ImgH，ocr/autorm/sr/infer 四核同值：0xe77632-0xe7764a/
// 0xe78372-0xe7838a/0xe70a1b-0xe70a33/0xe726fb-0xe72713）。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 六个同名受控占位（checkParamForImagesExtractImageFeature/
// checkParamForImagesSamAutoMask/checkParamForImagesOcr/checkParamForImagesAutoRmWatermark/
// checkParamForImagesSR/checkParamForImagesInfer）须随本轮摘除（占位摘除统一由主会话执行），否则
// 包级重复声明；w47 接线断言占位 panic 串，随摘除同步失效。编译验证轮以独立 harness 副本摘占位
// 完成（主仓 cores_w2.go 未触碰）。调用方 wrapper 六件已在 middle_param_validate.go 交付
// （(int,int,string) 三返回对接，无 caller 变更）；B1 批 checkParamRangeForImagesSR/
// checkParamRangeForImagesInfer 按值收参签名已交付对接。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	adm_manage_api_repo "app/internal/web/repository/api_repo/adm_manage_api_repo"
	adm_manage_api_entity "app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	images_entity "app/internal/web/service/images_service/entity"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamForImagesExtractImageFeature — FUNC-0xe72c40（middle_param_validate.go:2128；body 2374B
// 0xe72c40..0xe73586 excl（末条 JMP 0xe73581+5B；asm header 口径 0xe73585 含端弃采）/槽位 2400B；
// 427 指令；帧 0x2e0）。调用方 wrapper 闭包 FUNC-0xe69fc0 @0xe69ff7（rel32=0x8c44 自算 ✓）。
// ExtractImageFeature 端点：绑定 + GetKeyInfo err 即打点后 200 放行（本核无 Range/预占段，
// fail-open 直返形）+ safety_checker 禁用 + 模型白名单——六核最小子集（0xe7319c..0xe734a6
// 区间仅 safety CMP 与授权循环两段，asm 缺省核对无其他段）。
func (m *middleware) checkParamForImagesExtractImageFeature(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe72c75→CALL 0xe72c80；读体分支内重取 0xe72c91-0xe72ca8）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP 0xe72c82；nil→零值短路 0xe72c89-0xe72c8f）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe72cba/0xe72cc1）+ io.ReadAll 0x481b20（0xe72cce）；err 两丢弃
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))      // 回卷①（newobject bytes.Buffer 0x100a7e0 @0xe72d0c-0xe72d13；WriterTo 分流 assertI2I2 0xfa5fa0 @0xe72d6f→itab 0x1afb398/0x1afb3c0 @0xe72db5/0xe72dfa）
	reply := &images_entity.ImagesExtractImageFeatureParam{} // newobject 0x10740c0（0xe72e2a-0xe72e31；120B 7 字段）；*型 0xf15c60（0xe72e4d eface 型字）
	if err := c.ShouldBindJSON(reply); err != nil {          // fun[50]@itab+0x1a8（0xe72e46）；TEST RAX 0xe72e64
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe72e6d/0xe72e74）+ Mid fun[27]@itab+0xf0（0xe72e8e/0xe72e9d，报告 fun[39] 槽位号勘误见文件头注）；log.Error 0xd1bea0（0xe72f67，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe72f6c/0xe72f71）+ 36B@0x11199dc len 0x24（0xe72f76/0xe72f7d）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe72f8b-0xe730b4；仅成功路执行）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe730c8）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（[m+0x18/0x20] 0xe730fb/0xe730ff→CALL 0xe73120）；136B 栈回传：Errno [RSP]→[RSP+0x258]→[RSP+0x1d0]（0xe73122/0xe73126/0xe7315b）+ duffcopy 0x4746d0=128B ×2（0xe7314a/0xe7318a）；Errno 基 [RSP+0x1d0]/副本基 [RSP+0x1d8]
	if err != nil {                                                  // TEST RAX（0xe73193→JNZ 0xe73239）
		// ★fail-open 直返形：safety/白名单整段被跳过；无后续段可落穿，zap 后直返 200（err 路 RET 0xe7342d 与白名单命中 JL 0xe73419 汇合实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // Wrapper 全局 [0x22623b0]（0xe73251）+ CALL 0xcf9940（0xe73291；静态记录 0x1b01828=freq 批 qpsAdmGetKeyInfoErr 同源，XMM0=1.0 0xe73258）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT（0xe732a5，型 0x1042620=*KeyInfoResponse）+ json.Marshal 0x521c60（0xe732b4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger 0xd1b960（0xe732d9）+ slicebytetostring 0x459800（0xe73343）+ zap 0xad58c0（0xe73414，EBX=2 Error 级 6 变参 [RSP+0x170..0x1d0)：msg 37B@0x1af1960 尾空格/string(b)/" err"4B@0x1af1980/err eface（R11=itab 0xe7337b、TEST 0xe73383、型字 [itab+8] 0xe73388——报告 Message 字段访问勘误见头注）/" errCode"8B@0x1af1990/convT64(errCode) 0xe733c8）
		return 200, 0, ""                                                                                            // 0xc8/0/0（0xe73419-0xe73422）
	}
	if reply.SafetyChecker != nil { // [reply+0x38] CMP 0xe731a4 JNZ 0xe731ca——非 nil 即拒（不读 *值；与 entity SafetyChecker@0x38 对位）
		log.Error(c, "check param part param not allow:", "safety_checker") // 静态串头 0x1af1a10/0x1af1b00（0xe731e0/0xe731ef）；log.Error（0xe73215，n=2）
		return 400, 1001, "非法参数safety_checker"                              // 0x190/0x3e9（0xe7321a/0xe7321f）+ 26B@0x110b1e3 len 0x1a（0xe73224/0xe7322b）
	}
	allowed := false
	for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x1d8+0x28（[RSP+0x200/0x208] 0xe731ab/0xe731b3）；元素 32B（ADD RSI,0x20 0xe7342e）；穷尽 JGE 0xe73438→0xe734a6
		if reply.Model == mm.Model { // reply.Model@+0x00/+0x08（[RDX]/[RDX+8] 0xe73459/0xe7343a）；memequal 0x407780（0xe73460，len 门 0xe73440 短路）——无 RequestModelString 或路（A 批形态缺省核对）
			allowed = true
			break
		}
	}
	if !allowed { // 循环耗尽（0xe734a6；命中路 0xe7349b CMP i,len→JL 0xe73419 汇入 200）
		log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe734ca）+ convTstring 0x40fd20（0xe734ea，值串装箱——与 B2 images 核 *string 指针入 iface 异形）；log.Error（0xe7353a，n=2）
		return 400, 1001, "model参数对应模型未授权"                        // 0x190/0x3e9（0xe7353f/0xe73544）+ 32B@0x11139c5 len 0x20（0xe73549/0xe73550）
	}
	return 200, 0, "" // 0xc8/0/0（0xe73419-0xe73422，err 路/命中路/本路三汇合）；morestack 存根 0xe7355e 区
}

// checkParamForImagesSamAutoMask — FUNC-0xe744a0（middle_param_validate.go:2265；body 2726B
// 0xe744a0..0xe74f46 excl（末条 JMP 0xe74f41+5B）/槽位 2752B；488 指令；帧 0x448）。调用方
// wrapper 闭包 FUNC-0xe6a540 @0xe6a577（rel32=0x9f24 自算 ✓）。SamAutoMask 端点：绑定 +
// GetKeyInfo err 落穿（safety/白名单跳过，直落 output_format 门）+ safety_checker 禁用 +
// 模型白名单 + output_format 双值白名单（非 nil 才查）+ 无 GetPreReportAction/PreReportUse
// （asm 缺省核对；成功=门通过即 200）。
func (m *middleware) checkParamForImagesSamAutoMask(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe744d5→CALL 0xe744e0；读体分支内重取 0xe744f1-0xe74508）
	var bodyBytes []byte
	if req.Body != nil { // 0xe744e2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe7451a/0xe74521）+ io.ReadAll 0x481b20（0xe7452e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7456c-0xe74573；itab 分流 0xe74615/0xe7465a）
	reply := &images_entity.ImagesSamAutoMaskParam{}    // newobject 0x1097d20（0xe7468a-0xe74691；160B 11 字段）；*型 0xf15e60（0xe746ad）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe746a6）；TEST RAX 0xe746c4
		log.Error(c, err.Error(), c.Mid()) // 0xe746cd/0xe746d4 + fun[27]（0xe746ee）；log.Error（0xe747c7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe747cc-0xe747dd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe747eb-0xe74914）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe74928）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7495b/0xe7495f→CALL 0xe74980）；Errno [RSP+0x288]/副本基 [RSP+0x290]（0xe74982/0xe74986/0xe749b3/0xe749bb + duffcopy 0xe749aa/0xe749ea）
	if err != nil {                                                  // TEST RAX（0xe749f3→JNZ 0xe74a99）
		// 错误不中止：打点+zap 后落穿 0xe74c79（output_format 门入口，CALL 0xe74c74→下条 0xe74c79 无返回实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe74ab1）+ CALL 0xcf9940（0xe74af1；0x1b01828 同源，XMM0=1.0 0xe74ab8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe74b05，&admKeyInfo=[RSP+0x200]）+ Marshal（0xe74b14）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe74b39）+ zap（0xe74c74，6 变参 [RSP+0x1a0..0x200) 同 extract 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x48] CMP 0xe74a04 JNZ 0xe74a2a——非 nil 即拒（entity SafetyChecker@0x48 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe74a40/0xe74a4f；log.Error（0xe74a75，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe74a7a-0xe74a8b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x290+0x28（[RSP+0x230/0x238] 0xe74a0b/0xe74a13）；元素 32B（ADD RDX,0x20 0xe74df1）；穷尽 JGE 0xe74dfb→0xe74e66
			if reply.Model == mm.Model { // [RSI]/[RSI+8]=Model、[RDX]/[RDX+8]=elem（0xe74dfd/0xe74e17）；memequal 0x407780（0xe74e20）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe74e6c；命中路 0xe74e5b CMP i,len→JL 0xe74c79 汇入 output_format 门）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe74e8a）+ convTstring（0xe74eaa）；log.Error（0xe74efa，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe74eff-0xe74f10
		}
	}
	// output_format 门（asm 披露：duffcopy 0x4746b4=160B 值拷 reply→[RSP+0x3a8..0x448) 0xe74c79-0xe74c93
	// 后 CMP [RSP+0x3f8]=拷贝基+0x50 OutputFormat 0xe74c9c——按值收参小助手内联残迹，直读等价，同构披露保留）
	if reply.OutputFormat != nil { // CMP [RSP+0x3f8],0 JZ 0xe74d7c——非 nil 才查
		m := map[string]bool{"mask_auto_generate_cnt": true, "mask_auto_generate_matting": true} // 现建 0xe74cab-0xe74d52（hstruct [RSP+0x170..0x1a0) XMM15 清零+buckets [RSP+0x310] 0xe74cf3+duffzero 0x474379 [RSP+0x2e8..0x318) 0xe74cea+fastrand 0x45a600（0xe74d03）+mapassign_faststr 0x417e60 ×2：键 22B@0x1105d04 len 0x16（0xe74d1e/0xe74d25）0xe74d2a/键 26B@0x110b24b len 0x1a（0xe74d41/0xe74d48）0xe74d4d）
		if _, ok := m[*reply.OutputFormat]; !ok {                                                // 解引用 [RSP+0x3f8]→[RAX]/[RAX+8] 0xe74d55-0xe74d60；mapaccess2_faststr 0x417a80（0xe74d73）；TEST BL 0xe74d78
			log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe74d91）静态串头 0x1af1ab0={0x110dfeb,28 冒号尾}（0xe74da7）；log.Error（0xe74dcd，n=1——reason 不入日志）
			return 400, 1001, "非法参数output_format"        // 0x190/0x3e9（0xe74dd2/0xe74dd7）+ 25B@0x1109cc5 len 0x19（0xe74ddc/0xe74de3）
		}
	}
	return 200, 0, "" // 0xc8/0/0（0xe74d7c-0xe74d90；OutputFormat nil JZ 直达/命中路 TEST 后贯通）；morestack 存根 0xe74f1e 区
}

// checkParamForImagesOcr — FUNC-0xe76dc0（middle_param_validate.go:2487；body 3366B
// 0xe76dc0..0xe77ae6 excl（末条 JMP 0xe77ae1+5B）/槽位 3392B；589 指令；帧 0x418）。调用方
// wrapper 闭包 FUNC-0xe7d7a0 @0xe7d7d7（rel32=-0x6a1c 自算 ✓）。Ocr 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落预占段）+ safety_checker 禁用 + 模型白名单 +
// GetPreReportAction 路由动作 + PreReportUse 固定槽预占（Images=1/ImgW=512/ImgH=512/Action；
// UseTokensReq/UseTokensRep/ReqId/UserId/Quality 恒零 asm 恒零核对）+ 预占 err zap 落 200 +
// 30104/30103→401 拒无日志。无端点专属 Range 检查（asm 键串零命中核对）。
func (m *middleware) checkParamForImagesOcr(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe76df5→CALL 0xe76e00；读体分支内重取 0xe76e11-0xe76e28）
	var bodyBytes []byte
	if req.Body != nil { // 0xe76e02
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe76e3a/0xe76e41）+ io.ReadAll（0xe76e4e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe76e8c-0xe76e93；itab 分流 0xe76f35/0xe76f7a）
	reply := &images_entity.ImagesOcrParam{}            // newobject 0x107ece0（0xe76faa-0xe76fb1；120B 8 字段）；*型 0xf15d60（0xe76fcd）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe76fc6）；TEST RAX 0xe76fe4
		log.Error(c, err.Error(), c.Mid()) // 0xe76fed/0xe76ff4 + fun[27]（0xe7700e）；log.Error（0xe770e7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe770ec-0xe770fd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe7710b-0xe77234）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe77248）→[RSP+0x138/0xe0]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7729b/0xe7729f→CALL 0xe772c0）；Errno [RSP+0x278]/副本基 [RSP+0x280]（0xe772c2/0xe772c6/0xe772f3/0xe772fb + duffcopy 0xe772ea/0xe7732a）
	if err != nil {                                                  // TEST RAX（0xe77333→JNZ 0xe773d9）
		// 错误不中止：打点+zap 后落穿 0xe775b9（GetPreReportAction 入口，CALL 0xe775b4→下条 0xe775b9 无返回实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe773f1）+ CALL 0xcf9940（0xe77431；0x1b01828 同源，XMM0=1.0 0xe773f8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe77445，&admKeyInfo=[RSP+0x278]）+ Marshal（0xe77454）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe77479）+ zap（0xe775b4，6 变参 [RSP+0x1b8..0x218) 同 extract 形）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x28] CMP 0xe77344 JNZ 0xe7736a——非 nil 即拒（entity SafetyChecker@0x28 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe77380/0xe7738f；log.Error（0xe773b5，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe773ba-0xe773cb
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x280+0x28（[RSP+0x2a8/0x2b0] 0xe7734b/0xe77353）；元素 32B（ADD RSI,0x20 0xe7798e）；穷尽 JGE 0xe77998→0xe77a06
			if reply.Model == mm.Model { // [RDX]/[RDX+8]=Model（0xe779b9/0xe7799a）；memequal 0x407780（0xe779c0）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe77a0c；命中路 0xe779fb CMP i,len→JL 0xe775b9 汇入预占段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe77a2a）+ convTstring（0xe77a4a）；log.Error（0xe77a9a，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe77a9f-0xe77ab0
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（RAX=[RSP+0x430]=c.itab/RBX=[RSP+0x438]=c.data 0xe775b9-0xe775c9→CALL 0xe775c9）；RAX:RBX=动作串
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x388..0x418)：duffzero 0x474379=48B 全量清零（0xe775ea，LEA RDI,[RSP+0x388]+-0x30 对位→[RSP+0x358..0x388)）；未列字段 UseTokensReq/UseTokensRep/ReqId/UserId/Quality/OrgId 恒零
		KeyVal: apiKey,      // +0x00（0xe775f3/0xe77603）
		Model:  reply.Model, // +0x10 值串直读（0xe7761b/0xe7761e）
		Images: 1,           // +0x30 立即数 0x1（0xe77632）
		ImgW:   512,         // +0x38 立即数 0x200（0xe7764a）
		ImgH:   512,         // +0x40 立即数 0x200（0xe7763e；asm 装配序 ImgH 先于 ImgW=编译器重排，源序按声明）
		Action: action,      // +0x68（0xe77656/0xe7765e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe77676）；duffcopy 0x4746c2=144B 拷出参区（0xe7768f）；RAX=resp.Errno→[RSP+0x198]/RDI=resp.Data.Pid→[RSP+0x1b0]/RSI=err2.itab/R8=err2.data/R9=errCode2（0xe776ad-0xe776c5）
	if err2 != nil {                                            // TEST RSI（0xe776cd→JNZ 0xe77795）
		// 错误不中止：打点+Marshal+zap 后直落 200 放行（zap CALL 0xe77974→0xe77979 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // [0x22623b0]（0xe777ad）+ CALL 0xcf9940（0xe777ed；静态记录 0x1b018e8=B3 qpsAdmPreReportUseErr 同源，XMM0=1.0 0xe777b4）
		b2, _ := json.Marshal(resp)                                                                                       // convT（0xe777f9，型 0x100f760=*PreReportUseResponse，&resp=[RSP+0x198]）+ Marshal（0xe77810）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe77835）+ zap（0xe77974，6 变参 [RSP+0x218..0x278)：msg 39B@0x1af1b10 尾空格/同 " err"/err2（itab+8 型字 0xe778e8）/" errCode" 形）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe776e0 JZ 0xe77763）——无日志直返（与 B2 images 核带日志异形）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe77782）/EBX=0x3ec（0xe77787）；mapaccess1_fast64 全局 [0x2262398] 型 0xf8f2c0 键 0x3ec（0xe77763-0xe77776）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe776e9 JZ 0xe77731）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe77750）/EBX=0x3ee（0xe77755）；mapaccess 键 0x3ee（0xe77731-0xe77744）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe776f5）+ fun[43]@itab+0x170（0xe77702）+ 键 22B@0x1105cac（0xe77709/0xe77725 ECX=0x16）；JMP 0xe77979
	}
	return 200, 0, "" // 0xc8/0/0（0xe77979-0xe77982）；morestack 存根 0xe77abe 区
}

// checkParamForImagesAutoRmWatermark — FUNC-0xe77b00（middle_param_validate.go:2570；body 3366B
// 0xe77b00..0xe78826 excl（末条 JMP 0xe78821+5B）/槽位 3392B；589 指令；帧 0x418）。调用方
// wrapper 闭包 FUNC-0xe7da60 @0xe7da97（rel32=-0x5f9c 自算 ✓）。AutoRmWatermark 端点：与 Ocr
// 核逐段同构（指令数 589=589、骨架/预占段/三岔/Set 逐一平移对位；Ocr 报告对照节同构判定
// 成立），差异=绑定实体型 0x107e980（*型 eface 0xf15ae0）与各自 VA——语义同 Ocr 函数注。
func (m *middleware) checkParamForImagesAutoRmWatermark(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe77b35→CALL 0xe77b40；读体分支内重取 0xe77b51-0xe77b68）
	var bodyBytes []byte
	if req.Body != nil { // 0xe77b42
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe77b7a/0xe77b81）+ io.ReadAll（0xe77b8e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))  // 回卷①（0xe77bcc-0xe77bd3；itab 分流 0xe77c75/0xe77cba）
	reply := &images_entity.ImagesAutoRmWatermarkParam{} // newobject 0x107e980（0xe77cea-0xe77cf1；120B 8 字段）；*型 0xf15ae0（0xe77d0d）
	if err := c.ShouldBindJSON(reply); err != nil {      // fun[50]@itab+0x1a8（0xe77d06）；TEST RAX 0xe77d24
		log.Error(c, err.Error(), c.Mid()) // 0xe77d2d/0xe77d34 + fun[27]@itab+0xf0（0xe77d4e）；log.Error（0xe77e27，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe77e2c-0xe77e3d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe77e4b-0xe77f74）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe77f88）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe77fdb/0xe77fdf→CALL 0xe78000）；Errno [RSP+0x278]/副本基 [RSP+0x280]（0xe78002/0xe78006/0xe78033/0xe7803b + duffcopy 0xe7802a/0xe7806a）
	if err != nil {                                                  // TEST RAX（0xe78073→JNZ 0xe78119）
		// 错误不中止：打点+zap 后落穿 0xe782f9（GetPreReportAction 入口，CALL 0xe782f4→下条 0xe782f9 无返回实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe78131）+ CALL 0xcf9940（0xe78171；0x1b01828 同源，XMM0=1.0 0xe78138）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe78185，&admKeyInfo=[RSP+0x278]）+ Marshal（0xe78194）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe781b9）+ zap（0xe782f4，6 变参 [RSP+0x1b8..0x218)，msg 0x1af1960 @0xe78202）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x28] CMP 0xe78084 JNZ 0xe780aa——非 nil 即拒
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe780c0/0xe780cf；log.Error（0xe780f5，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe780fa-0xe7810b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x280+0x28（[RSP+0x2a8/0x2b0] 0xe7808b/0xe78093）；穷尽 JGE 0xe786d8→0xe78746
			if reply.Model == mm.Model { // memequal 0x407780（0xe78700）；TEST AL 0xe78705——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe7874c；命中路 0xe7873e CMP i,len→JL 0xe782f9 汇入预占段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe7876a）+ convTstring（0xe7878a）；log.Error（0xe787da，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe787df-0xe787f0
		}
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe782f9-0xe78309→CALL 0xe78309）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x388..0x418)：duffzero 0x474379（0xe7832a）；恒零槽同 Ocr
		KeyVal: apiKey,      // +0x00（0xe78333/0xe78343）
		Model:  reply.Model, // +0x10（0xe7835b/0xe7835e）
		Images: 1,           // +0x30（0xe78372）
		ImgW:   512,         // +0x38（0xe7838a）
		ImgH:   512,         // +0x40（0xe7837e；装配序同 Ocr 编译器重排）
		Action: action,      // +0x68（0xe78396/0xe7839e）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe783b6）；duffcopy 0x4746c2（0xe783cf）；CALL 0xe783eb；RAX=Errno→[RSP+0x198]/RDI=Pid→[RSP+0x1b0]/RSI=err2.itab（0xe783ed-0xe78405）
	if err2 != nil {                                            // TEST RSI（0xe7840d→JNZ 0xe784d5）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe7852d；0x1b018e8 同源）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe78541）+ Marshal（0xe78558）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe78575）+ zap（0xe786b4，msg 0x1af1b10 @0xe785c2）
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe78420 JZ 0xe784a3）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe784c2）/EBX=0x3ec（0xe784c7）；mapaccess 键 0x3ec（0xe784b1）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe78429 JZ 0xe78471）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe78490）/EBX=0x3ee（0xe78495）；mapaccess 键 0x3ee（0xe7847f）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe78435）+ fun[43]@itab+0x170（0xe78442）+ 键 22B@0x1105cac（0xe78449）；JMP 0xe786b9
	}
	return 200, 0, "" // 0xc8/0/0（0xe786b9-0xe786c2）；morestack 存根 0xe787ee 区
}

// checkParamForImagesSR — FUNC-0xe70180（middle_param_validate.go:1878；body 3545B
// 0xe70180..0xe70f59 excl（末条 JMP 0xe70f54+5B）/槽位 3552B；620 指令；帧 0x428）。调用方
// wrapper 闭包 FUNC-0xe69780 @0xe697b7（rel32=0x69c4 自算 ✓）。SR 端点：绑定 + GetKeyInfo
// err 落穿（safety/白名单跳过，直落 Range 段，与 B3 audio 同形）+ safety_checker 禁用 +
// 模型白名单 + Range 三字段下沉（B1 助手按值收参）+ GetPreReportAction + PreReportUse 固定槽
// 预占（同 Ocr 四槽形）+ 预占 err zap 落 200 + 30104/30103→401 拒无日志。
func (m *middleware) checkParamForImagesSR(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe701b5→CALL 0xe701c0；读体分支内重取 0xe701d1-0xe701e8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe701c2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe701fa/0xe70201）+ io.ReadAll（0xe7020e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7024c-0xe70253；itab 分流 0xe702f5/0xe7033a）
	reply := &images_entity.ImagesSRParam{}             // newobject 0x1097ba0（0xe7036a-0xe70371；144B 11 字段）；*型 0xf15e20（0xe7038d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe70386）；TEST RAX 0xe703a4
		log.Error(c, err.Error(), c.Mid()) // 0xe703ad/0xe703b4 + fun[27]（0xe703ce）；log.Error（0xe704a7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe704ac-0xe704bd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe704cb-0xe705f4）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe70608）→[RSP+0x148/0xe8]
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7065b/0xe7065f→CALL 0xe70680）；Errno [RSP+0x288]/副本基 [RSP+0x290]（0xe70682/0xe70686/0xe706b3/0xe706bb + duffcopy 0xe706aa/0xe706ea）
	if err != nil {                                                  // TEST RAX（0xe706f3→JNZ 0xe70799）
		// 错误不中止：打点+zap 后落穿 0xe70979（Range 助手委托入口，CALL 0xe70974→下条 0xe70979 无返回实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe707b1）+ CALL 0xcf9940（0xe707f1；0x1b01828 同源，XMM0=1.0 0xe707b8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT 0x1042620（0xe70805，&admKeyInfo=[RSP+0x288]）+ Marshal（0xe70814）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe70839）+ zap（0xe70974，6 变参 [RSP+0x1c8..0x228)，msg 0x1af1960 @0xe70882）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x30] CMP 0xe70704 JNZ 0xe7072a——非 nil 即拒（entity SafetyChecker@0x30 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe70740/0xe7074f；log.Error（0xe70775，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe7077a-0xe7078b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x290+0x28（[RSP+0x2b8/0x2c0] 0xe7070b/0xe70713）；元素 32B（ADD RDX,0x20 0xe70e02）；穷尽 JGE 0xe70e0c→0xe70e74
			if reply.Model == mm.Model { // [RSI]/[RSI+8]=Model（0xe70e0e/0xe70e2b）；memequal 0x407780（0xe70e2e）——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe70e7a；命中路 0xe70e69 CMP i,len→JL 0xe70979 汇入 Range 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe70e98）+ convTstring（0xe70eb8）；log.Error（0xe70f08，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe70f0d-0xe70f1e
		}
	}
	if failed, reason := checkParamRangeForImagesSR(*reply); failed { // 144B 值：RDI=RSP + duffcopy 0x4746c2=144B 拷 reply→调用栈 [RSP+0x0..0x90)（0xe70979/0xe7098e，源 RSI=[RSP+0x180]）+ CALL 0xe7b5a0 @0xe70997（rel32=0xac04 自算 ✓，B1 签名按值收参）；TEST AL（0xe709a0 JNZ 0xe70d8e）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe70d9e）静态串头 0x1af1ab0（0xe70db4）；log.Error（0xe70dda，n=1——reason 不入日志）
		return 400, 1001, reason                     // 0x190/0x3e9（0xe70ddf/0xe70de4）+ reason 回传（RBX/RCX 暂存 [RSP+0x120/0xb0] 0xe70d8e/0xe70d96→RCX/RDI 0xe70de9/0xe70df1）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe709a8-0xe709b8→CALL 0xe709b8；报告「GetPreReportAction(c, <参>)」两参形勘误见文件头注）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x398..0x428)：duffzero 0x474379（0xe709d3，LEA RDI,[RSP+0x398]+-0x30 对位）；恒零槽同 Ocr
		KeyVal: apiKey,      // +0x00（0xe709dc/0xe709ec）
		Model:  reply.Model, // +0x10（0xe70a04/0xe70a07）
		Images: 1,           // +0x30（0xe70a1b）
		ImgW:   512,         // +0x38（0xe70a33）
		ImgH:   512,         // +0x40（0xe70a27；装配序同前编译器重排）
		Action: action,      // +0x68（0xe70a3f/0xe70a47）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe70a5f）；duffcopy 0x4746c2（0xe70a8a）；CALL 0xe70aa6；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab（0xe70aa8-0xe70ac0）
	if err2 != nil {                                            // TEST RSI（0xe70ac8→JNZ 0xe70b95）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe70bed；0x1b018e8 同源，XMM0=1.0 0xe70bb4）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe70bf9，&resp=[RSP+0x1a8]）+ Marshal（0xe70c10）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe70c35）+ zap（0xe70d74，msg 0x1af1b10 @0xe70c82）→直落 0xe70d79
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe70ae0 JZ 0xe70b63）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe70b82）/EBX=0x3ec（0xe70b87）；mapaccess 键 0x3ec（0xe70b71）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe70ae9 JZ 0xe70b31）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe70b50）/EBX=0x3ee（0xe70b55）；mapaccess 键 0x3ee（0xe70b3f）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe70af5）+ fun[43]@itab+0x170（0xe70b02）+ 键 22B@0x1105cac（0xe70b09/0xe70b25）；JMP 0xe70d79
	}
	return 200, 0, "" // 0xc8/0/0（0xe70d79-0xe70d82）；morestack 存根 0xe70f2c 区
}

// checkParamForImagesInfer — FUNC-0xe71e60（middle_param_validate.go:2045；body 3545B
// 0xe71e60..0xe72c39 excl（末条 JMP 0xe72c34+5B）/槽位 3552B；620 指令；帧 0x428）。调用方
// wrapper 闭包 FUNC-0xe69d00 @0xe69d37（rel32=0x8124 自算 ✓）。Infer 端点：与 SR 核逐段同构
// （指令数 620=620；GetKeyInfo err 落穿 Range 段/白名单/预占段/三岔/Set 逐一平移对位），差异=
// 绑定实体型 0x10a2500（160B；*型 eface 0xf15d20）、Range 委托目标 FUNC-0xe7b7e0（duffcopy
// 0x4746b4=160B）——语义同 SR 函数注。
func (m *middleware) checkParamForImagesInfer(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe71e95→CALL 0xe71ea0；读体分支内重取 0xe71eb1-0xe71ec8）
	var bodyBytes []byte
	if req.Body != nil { // 0xe71ea2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I（0xe71eda/0xe71ee1）+ io.ReadAll（0xe71eee）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7212c-0xe72133；itab 分流 0xe721d5/0xe7221a）
	reply := &images_entity.ImagesInferParam{}          // newobject 0x10a2500（0xe7204a-0xe72051；160B 13 字段）；*型 0xf15d20（0xe7206d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe72066）；TEST RAX 0xe72084
		log.Error(c, err.Error(), c.Mid()) // 0xe7208d/0xe72094 + fun[27]（0xe720ae）；log.Error（0xe72187，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe7218c-0xe7219d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe721ab-0xe722d4）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe722e8）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7233b/0xe7233f→CALL 0xe72360）；Errno [RSP+0x288]/副本基 [RSP+0x290]（0xe72362/0xe72366/0xe72393/0xe7239b + duffcopy 0xe7238a/0xe723ca）
	if err != nil {                                                  // TEST RAX（0xe723d3→JNZ 0xe72479）
		// 错误不中止：打点+zap 后落穿 0xe72659（Range 助手委托入口，CALL 0xe72654→下条 0xe72659 无返回实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // [0x22623b0]（0xe72491）+ CALL 0xcf9940（0xe724d1；0x1b01828 同源，XMM0=1.0 0xe72498）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT（0xe724e5，型 0x1042620=*KeyInfoResponse，&admKeyInfo=[RSP+0x288]）+ Marshal（0xe724f4）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger（0xe72519）+ zap（0xe72654，msg 0x1af1960 @0xe72562）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x30] CMP 0xe723e4 JNZ 0xe7240a——非 nil 即拒（entity SafetyChecker@0x30 对位）
			log.Error(c, "check param part param not allow:", "safety_checker") // 0xe72420/0xe7242f；log.Error（0xe72455，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0xe7245a-0xe7246b
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x290+0x28（[RSP+0x2b8/0x2c0] 0xe723eb/0xe723f3）；元素 32B（ADD RDX,0x20 0xe72ae2）；穷尽 JGE 0xe72aec→0xe72b54
			if reply.Model == mm.Model { // memequal 0x407780（0xe72b0e）；TEST AL 0xe72b13——无或路
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe72b5a；命中路 0xe72b49 CMP i,len→JL 0xe72659 汇入 Range 段）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe72b78）+ convTstring（0xe72b98）；log.Error（0xe72be8，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe72bed-0xe72bfe
		}
	}
	if failed, reason := checkParamRangeForImagesInfer(*reply); failed { // 160B 值：RDI=RSP + duffcopy 0x4746b4=160B 拷 reply→调用栈 [RSP+0x0..0xa0)（0xe72659/0xe7266e，源 RSI=[RSP+0x180]）+ CALL 0xe7b7e0 @0xe72677（rel32=0x9164 自算 ✓，B1 签名）；TEST AL（0xe72680 JNZ 0xe72a6e）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe72a7e）静态串头 0x1af1ab0（0xe72a94）；log.Error（0xe72aba，n=1）
		return 400, 1001, reason                     // 0x190/0x3e9（0xe72abf/0xe72ac4）+ reason 回传（RBX/RCX 暂存 [RSP+0x120/0xb0] 0xe72a6e/0xe72a76→RCX/RDI 0xe72ac9/0xe72ad1）
	}
	action := adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40 包级单参（0xe72688-0xe72698→CALL 0xe72698）
	pre := adm_manage_api_entity.PreReportUseParam{     // 144B 栈实体 [RSP+0x398..0x428)：duffzero 0x474379（0xe726b3）；恒零槽同 Ocr
		KeyVal: apiKey,      // +0x00（0xe726bc/0xe726cc）
		Model:  reply.Model, // +0x10（0xe726e4/0xe726e7）
		Images: 1,           // +0x30（0xe726fb）
		ImgW:   512,         // +0x38（0xe72713）
		ImgH:   512,         // +0x40（0xe72707；装配序同前编译器重排）
		Action: action,      // +0x68（0xe7271f/0xe72727）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe7273f）；duffcopy 0x4746c2（0xe7276a）；CALL 0xe72786；RAX=Errno→[RSP+0x1a8]/RDI=Pid→[RSP+0x1c0]/RSI=err2.itab（0xe72788-0xe727a0）
	if err2 != nil {                                            // TEST RSI（0xe727a8→JNZ 0xe72875）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // CALL 0xcf9940（0xe728cd；0x1b018e8 同源，XMM0=1.0 0xe72894）
		b2, _ := json.Marshal(resp)                                                                                       // convT 0x100f760（0xe728d9，&resp=[RSP+0x1a8]）+ Marshal（0xe728f0）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe72915）+ zap（0xe72a54，msg 0x1af1b10 @0xe72962）→直落 0xe72a59
	} else {
		if resp.Errno == 30104 { // CMP RDX,0x7598（0xe727c0 JZ 0xe72843）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe72862）/EBX=0x3ec（0xe72867）；mapaccess 键 0x3ec（0xe72851）
		}
		if resp.Errno == 30103 { // CMP RDX,0x7597（0xe727c9 JZ 0xe72811）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe72830）/EBX=0x3ee（0xe72835）；mapaccess 键 0x3ee（0xe7281f）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe727d5）+ fun[43]@itab+0x170（0xe727e2）+ 键 22B@0x1105cac（0xe727e9/0xe72805）；JMP 0xe72a59
	}
	return 200, 0, "" // 0xc8/0/0（0xe72a59-0xe72a62）；morestack 存根 0xe72c0c 区
}
