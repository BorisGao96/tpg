// Reconstruction of app/internal/router/middleware — param_validate 第二波 B3 批（evalaud 组）：
// checkParamForAudioSpeech / checkParamForEvaluate 2 个 check 核心 R06 落码（asm-first 逐语义恢复）。
//
// 范围（2 函数；analysis/function_reports 五件套为依据面，disassembly.asm 为唯一裁决面）：
//
//	checkParamForAudioSpeech FUNC-0xe7a7c0（槽位 3552B=listing body 3545B+7B 填充/
//		622 指令；middle_param_validate.go:2836；调用方 wrapper FUNC-0xe7a580 @0xe7a5b7
//		CALL rel32=0x204 自算 ✓（wrapper asm 直证 0xe7a5b7 e804020000），B10 钉扎）
//	checkParamForEvaluate    FUNC-0xe63400（槽位 4192B=listing body 4189B+3B 填充/
//		794 指令；:438；调用方 wrapper FUNC-0xe5f3e0 @0xe5f417 CALL rel32=0x3fe4 自算 ✓
//		（wrapper asm 直证 0xe5f417 e8e43f0000），B10 钉扎）
//
// 两核骨架（asm 逐件落注，与 B2 genmod 组/B1 助手互锁）：body 读（fun[37]@itab+0x140 +
// req+0x40 Body.itab 判空 + convI2I 0xfa5aa0 + io.ReadAll 0x481b20）→ 回卷①（bytes.Buffer
// 0x100a7e0/assertI2I2 0xfa5fa0/nopCloserWriterTo itab 0x1afb398 或 nopCloser itab
// 0x1afb3c0 二态重装，与 A3/B2 全同）→ ShouldBindJSON（fun[50]@itab+0x1a8；绑定失败路
// err.Error@itab+0x18 + Mid@itab+0xf0 + log.Error 0xd1bea0 n=2 → 400/1001/"请检查参数
// 类型和必传参数"36B@0x11199dc，不回卷）→ 原始体二次还原 → 与 B2 组的结构差异（asm 直证）：
//
//	audio：ApiKeyString 0xd1ab20 → GetKeyInfo（fun[0]@itab+0x18；136B 栈回传 Errno 直存+
//	  duffcopy 0x4746d0×2）→ err 即落穿（QpsCountLog 0xcf9940 + json.Marshal 0x521c60 +
//	  slicebytetostring 0x459800 + NewLogger 0xd1b960 + zap 0xad58c0 EBX=2 Error 级 6 变参
//	  后直落 Range——safety_checker 门与白名单整段被跳过，非 (500,errCode,codeText) 中止，
//	  与 B2 moderations 中止策略相反）→ err==nil 路：SafetyChecker!=nil 即拒（[reply+0x50]
//	  26B@0x110b1e3）→ 白名单（Data.RateLimit 元素 32B、memequal 0x407780，无
//	  RequestModelString 或路——A 批四核的或路在本核 asm 缺省核对）→ 穷尽
//	  "model参数对应模型未授权"32B@0x11139c5 → Range 助手委托（duffcopy 0x4746ec 96B 值拷
//	  + CALL 0xe7bd80，B1 签名按值收参；TEST AL 失败路 log.Error n=1 reason 不入日志——
//	  与 B2 moderations n=2 异形）→ PromptTokensInt 0xd1a520 + RequestIdString 0xd17720
//	  → PreReportUseParam 144B 栈实体 → PreReportUse（fun[4]@itab+0x38，duffcopy 0x4746c2
//	  拷出参区）→ err 即 zap 后落 200 放行（不中止）；30104→(401,1004)、30103→(401,1006)
//	  均无日志直返（与 B2 images 核带日志异形）；Set("adm_pre_report_use_pid") → (200,0,"")。
//	  无 GetModelConfig/getModelRedirect/json.Marshal 规范化回写/回卷③（asm 缺省核对）。
//
//	evaluate：回卷②后 Model 值串强制覆盖 "360GPT_S2_V9"（12B@0x10f9d89，串头直写含写屏障
//	  0xe63878-0xe638a3，评测端点固定模型；先于 ApiKeyString）→ GetKeyInfo → err 即止
//	  (500,errCode,codeText[errCode]) 无日志（B2 形）→ 双 ContentFilter 拒收（[reply+0xc0]/
//	  [reply+0xc8] nil 即拒，文案 26B@0x110b195/32B@0x11139e5，第二日志参静态串头
//	  0x1af1a20="content_filter"/0x1af1ac0="content_filter_azure"）→ 白名单（同 audio 形，
//	  强制后模型判据）→ Range 助手委托（duffcopy 0x47468a 208B 值拷 + CALL 0xe659e0，
//	  B1 签名；失败路 log.Error n=1 同 audio）→ PromptTokensInt → token 预算段（图片族无、
//	  本核有：is360 复算 ×2 + 模型档位 base budget 表 + MaxTokens 覆盖 + 1024 门 + 总长门，
//	  详见函数注与勘误②）→ p.User nil 门解引用 + RequestIdString → PreReportUseParam 144B
//	  → PreReportUse → err 即止 (500,errCode2,codeText) 无日志（无 zap——与 audio 落穿相反）
//	  → 30104/30103 → Set(pid) → is_vip_qid 尾段（空 map 字面量 mapaccess2，命中本 build
//	  不可达，同构保留）→ (200,0,"")。无 GetModelConfig/回卷③（asm 缺省核对）。
//
// 报告-vs-asm 勘误（asm 直证）：
//   - e63400 报告「pid==30071→(401,1006)/pid==30072→(401,1004)」被否证：asm
//     CMP RAX,0x7598/0x7597=PreReportUseResponse.Errno 30104→1004/30103→1006（与 B2
//     e628c0「pid 三岔值」勘误同族；报告方位映射与 asm 一致，仅对象名/值误书）。
//   - e63400 报告「is360→budget,ctxLimit=4096-promptTokens,4096」「promptTokens>1024 门、
//     文案尾 itoa(1024)」被否证：asm 门= promptTokens vs 模型档位 base budget（
//     "360GPT_S1_V9_PLUGIN"19B@0x1101f3b→8192/16384；"360GPT_S2_V10_AGENT"19B@0x1101f4e 与
//     "360GPT_S2_V10.1_AGENT"21B@0x1104a6b→5000/7000；档位缺省 2048/4096），文案尾数字=
//     FormatInt(档位 base) 非常量 1024；0x400(1024)@0xe63eb6 是非 360 分支（gpt/其余——
//     本 build Model 已强制 360GPT_S2_V9 故为死支）的 base budget；ctxLimit 同为档位值
//     （4096/16384/7000）非恒 4096；报告「非 360 非 gpt 缺省 budget=4000,ctxLimit=2048」
//     为该死支的有效 budget/ctxLimit 对（EAX=0xfa0/ECX=0x800@0xe63d5f 实读），非门限。
//   - e63400 报告「GetPreReportAction(c, PreReportArg 192B 参结构 [RSP+0x328..0x3e8)」被
//     否证：itab fun[4]@+0x38=PreReportUse（接口 0x1b05848 字母序 fun[0..6]+i，genmod/audio
//     同槽同法），参数=PreReportUseParam 144B（duffzero 0x474379+LEA RDI,-0x30 对位、
//     duffcopy 0x4746c2=9 块 144B 拷出参区；字段逐槽对位 KeyVal@+0x00/Model@+0x10/
//     UseTokensReq@+0x20=budget@+0x28=UseTokensRep/ReqId@+0x48/UserId@+0x58，其余恒零；
//     栈实体 [RSP+0x328..0x3b8)）；repo 级 GetPreReportAction（0xd1de40）非本调用。
//   - e63400 报告 is_vip_qid 值 <全局 0x2212ac8> 落定：eface{bool 型 0xf3a500（kind 字节 1
//     ELF 直读）, 值=静态 true（0x2212ac8 字节 0x01 直读）}；空 map 字面量（0xe64143-0xe641a3
//     仅 duffzero+fastrand 零 mapassign，报告面成立）命中分支本 build 不可达——空 map+查+
//     Set 形按 asm 同构保留（置信 B）。
//   - e7a7c0 报告面零实质勘误：落穿语义（safety/白名单跳过、Range+PreReportUse 照常）、
//     PreReportUse err zap 后落 200、30104/30103 无日志直返、E1 表 96B/9 字段偏移均与 asm
//     及已交付 audio_entity.AudioSpeechParam 逐项一致（Report 报告口径成立）。
//
// ELF 字面量/常量逐串直读复核（本轮 fresh 直读，program header VA→file offset 换算）：
// 36B@0x11199dc="请检查参数类型和必传参数"、32B@0x11139c5="model参数对应模型未授权"、
// 26B@0x110b1e3="非法参数safety_checker"、26B@0x110b195="非法参数content_filter"、
// 32B@0x11139e5="非法参数content_filter_azure"、22B@0x1105cac="adm_pre_report_use_pid"、
// 12B@0x10f9d89="360GPT_S2_V9"、19B@0x1101f3b="360GPT_S1_V9_PLUGIN"、19B@0x1101f4e=
// "360GPT_S2_V10_AGENT"、21B@0x1104a6b="360GPT_S2_V10.1_AGENT"、49B@0x11289fa=
// "messages参数过长，消耗token长度需低于"、86B@0x1137d7e="messages参数过长或max_tokens
// 参数值过大，两者消耗token长度和需低于"、10B@0x10f7cd2="is_vip_qid"；静态串头 0x1af1a10=
// {0x1115440,33}="check param part param not allow:"、0x1af1a20={0x10fbd8b,14}=
// "content_filter"、0x1af1ac0={0x110350c,20}="content_filter_azure"、0x1af1b00=
// {0x10fbd99,14}="safety_checker"、0x1af1a30={0x110df7b,28}="check param model not
// allow:"、0x1af1ab0={0x110dfeb,28}="check param range not allow:"（冒号尾——与 A 批
// 0x1af1a40 尾空格形异串）、zap msg 0x1af1960={…,37}="admManageApi GetKeyInfo response
// err "（尾空格）/0x1af1b10={…,39}="admManageApi PreReportUse response err "（尾空格）、
// zap 键 0x1af1980=" err"（4B 首空格）/0x1af1990=" errCode"（8B 首空格）；QPS 静态记录
// 0x1b01828={1.0,"admManageApi","GetKeyInfo","err",0}（与 freq 批 qpsAdmGetKeyInfoErr
// 同一静态记录，freq 头注已预记共用）、0x1b018e8={1.0,"admManageApi","PreReportUse",
// "err",0}（本轮新增落码）；gpt 表键 17B@0x10ff5aa/13B@0x10faf0a/5B@0x10eeed6/9B@0x10f6959。
// callee 符号 nm 直证（QpsCountLog 0xcf9940=json.Marshal 0x521c60/log.NewLogger 0xd1b960/
// zap.(*SugaredLogger).log 0xad58c0/slicebytetostring 0x459800/convTstring 0x40fd20/
// convT64 0x40fca0/convT 0x40fac0/memequal 0x407780/strings.Index 0x515200/FormatInt
// 0x48d160/concatstring2 0x459480/mapaccess1_fast64 0x416540/mapaccess2_faststr 0x417a80/
// mapassign_faststr 0x417e60/mapaccess1_faststr 0x4176c0/fastrand 0x45a600/PromptTokensInt
// 0xd1a520/RequestIdString 0xd17720/ApiKeyString 0xd1ab20/log.Error 0xd1bea0）；型面
// kind 字节直读（0xf3a4c0=string、0xf3a500=bool、0xf3a640=int、0xf4c320=[2]interface{}
// 32B、0xf4c840=[1]interface{} 16B、0xf8f2c0=codeText map 型、0xf8c440=map[string]int
// gpt 表、0xf8c4a0=map[string]bool vip 表、0xf15720=*AudioSpeechParam、0xf157e0=
// *CompletionsEvaluateParam、0x1088f80/0x10b6720=两绑定实体 _type、0x1042620=
// *KeyInfoResponse、0x100f760=*PreReportUseResponse）。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 两个同名受控占位
// （checkParamForAudioSpeech/checkParamForEvaluate）须随本轮摘除（占位摘除统一由主会话
// 执行），否则包级重复声明；w47 接线断言占位 panic 串，随摘除同步失效。编译验证轮以独立
// harness 副本摘占位完成（主仓 cores_w2.go 未触碰）。调用方 wrapper 两件已在
// middle_param_validate.go 交付（(int,int,string) 三返回对接，无 caller 变更）；B1 批
// checkParamRangeForAudioSpeech/checkParamRangeForEvaluate 按值收参签名已交付对接。
//
// 勘误补记（S-20261214-008 C 批轮 ELF 全量复核）：本头注静态串头 2 处 ptr 值笔误随轮修正（0x1af1ab0 ptr 0x110dfb5→0x110dfeb、0x1af1ac0 ptr 0x110b18c→0x110350c；串内容结论不变，ELF 直读裁决）。
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"strconv"
	"strings"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	adm_manage_api_entity "app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	audio_entity "app/internal/web/service/audio_service/entity"
	"app/internal/web/service/chat_service"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// qpsAdmPreReportUseErr — PreReportUse 错误打点静态记录（rodata 0x1b018e8 64B ELF 直读：
// Times 1.0/Api "admManageApi"/Module "PreReportUse"/Method "err"/Code 0；audio 核
// 0xe7b1f4 区段装载）。GetKeyInfo 错误路复用 freq 批 qpsAdmGetKeyInfoErr（同一静态记录
// 0x1b01828，freq 头注已预记 v1 图片与 AudioSpeech 共用），本文件不重复声明。
var qpsAdmPreReportUseErr = prometheus.QPSRecord{Times: 1.0, Api: "admManageApi", Module: "PreReportUse", Method: "err"}

// checkParamForAudioSpeech — FUNC-0xe7a7c0（middle_param_validate.go:2836；body 3545B
// 0xe7a7c0..0xe7b599 excl（末条 JMP 0xe7b594+5B；asm header 口径 0xe7b598）/槽位 3552B；
// 622 指令；帧 0x430）。调用方 wrapper 闭包 FUNC-0xe7a580 @0xe7a5b7（rel32=0x204 自算 ✓）。
// AudioSpeech 端点：绑定 + GetKeyInfo err 落穿（safety/白名单跳过）+ safety_checker 禁用
// + 模型白名单 + Range 七字段下沉（B1 助手）+ PreReportUse 预占（err zap 落 200；
// 30104/30103→401 拒无日志）。
func (m *middleware) checkParamForAudioSpeech(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe7a7f5→CALL 0xe7a800；读体分支内重取 0xe7a811-0xe7a828）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP 0xe7a802；nil→零值短路 0xe7a809-0xe7a80f）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe7a83a/0xe7a841）+ io.ReadAll 0x481b20（0xe7a84e）；err 两丢弃
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（newobject bytes.Buffer 0x100a7e0 @0xe7a88c-0xe7a893；WriterTo 分流 assertI2I2 0xfa5fa0 @0xe7a8ef→itab 0x1afb398/0x1afb3c0 @0xe7a935/0xe7a97a）
	reply := &audio_entity.AudioSpeechParam{}           // newobject 0x1088f80（0xe7a9aa-0xe7a9b1；96B 9 字段）；*型 0xf15720（0xe7a9cd eface 型字）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe7a9c6）；TEST RAX 0xe7a9e4
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe7a9ed/0xe7a9f4）+ Mid fun[27]@itab+0xf0（0xe7aa0e/0xe7aa1d）；log.Error 0xd1bea0（0xe7aae7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe7aaec/0xe7aaf1）+ 36B@0x11199dc len 0x24（0xe7aaf6/0xe7aafd）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe7ab0b-0xe7ac34；仅成功路执行）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe7ac48）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（[m+0x18/0x20] 0xe7ac9b/0xe7aca3→CALL 0xe7acc0）；136B 栈回传：Errno 直存 [RSP+0x0]→[0x318]（0xe7acc2/0xe7acc6）+ duffcopy 0x4746d0 ×2（0xe7acea/0xe7ad2a）；Errno spill [RSP+0x290]/副本基 [RSP+0x298]
	if err != nil {
		// 错误不中止（与 moderations 中止策略对照）：safety_checker 门与白名单整段被跳过，直落 Range+PreReportUse（0xe7add9 块尾 0xe7afb4→0xe7afb9 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr)                                                          // 0xe7ae31 CALL 0xcf9940（静态记录 0x1b01828=freq 批同源，XMM0=1.0 0xe7adf8）
		b, _ := json.Marshal(admKeyInfo)                                                                             // convT（0xe7ae45，型 0x1042620=*KeyInfoResponse）+ json.Marshal（0xe7ae54）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response err ", string(b), " err", err, " errCode", errCode) // NewLogger 0xd1b960（0xe7ae79）+ slicebytetostring 0x459800（0xe7aee3）+ zap 0xad58c0（0xe7afb4，EBX=2 Error 级、6 变参 [RSP+0x1d0..0x230)：msg 37B@0x1af1960 尾空格/string(b)/" err"4B 首空格@0x1af1980/err eface（itab+8 型字 0xe7af28）/" errCode"8B 首空格@0x1af1990/convT64(errCode)）——与 B2 images 核 8 参形异（无 "model" 段，asm 缺省核对）
	} else {
		if reply.SafetyChecker != nil { // [reply+0x50] CMP 0xe7ad44 JNZ 0xe7ad6a——非 nil 即拒（不读 *值）
			log.Error(c, "check param part param not allow:", "safety_checker") // 静态串头 0x1af1a10={0x1115440,33}/0x1af1b00={0x10fbd99,14}（0xe7ad80/0xe7ad8f）；log.Error（0xe7adb5，n=2）
			return 400, 1001, "非法参数safety_checker"                              // 0x190/0x3e9（0xe7adba/0xe7adbf）+ 26B@0x110b1e3 len 0x1a（0xe7adc4/0xe7adcb）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x298+0x28（[RSP+0x2c0/0x2c8] 0xe7ad4b/0xe7ad53）；元素 32B（ADD RDX,0x20 0xe7b442）；穷尽 JGE 0xe7b449/0xe7b44c→0xe7b4ba
			if reply.Model == mm.Model { // reply.Model@+0x00/+0x08（[RSI]/[RSI+8] 0xe7b46b/0xe7b44e）；memequal 0x407780（0xe7b46e，len 门 0xe7b452 短路）——无 RequestModelString 或路（A 批形态缺省核对）
				allowed = true
				break
			}
		}
		if !allowed { // 循环耗尽（0xe7b4ba）
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe7b4d8）+ convTstring 0x40fd20（0xe7b4f8）；log.Error（0xe7b548，n=2）
			return 400, 1001, "model参数对应模型未授权"                        // 0x190/0x3e9（0xe7b54d/0xe7b552）+ 32B@0x11139c5 len 0x20（0xe7b557/0xe7b55e）
		}
	}
	if failed, reason := checkParamRangeForAudioSpeech(*reply); failed { // 96B 值：duffcopy 0x4746ec 拷 reply→调用栈 [RSP+0x0..0x60)（0xe7afce，源 RSI=[RSP+0x188]）+ CALL 0xe7bd80 @0xe7afd7（rel32=0xda4 自算 ✓，B1 签名按值收参）；TEST AL（0xe7afe0 JNZ 0xe7b3ce）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe7b3de）静态串头 0x1af1ab0={0x110dfb5,28 冒号尾}（0xe7b3f4）；log.Error（0xe7b41a，n=1——reason 不入日志，与 moderations n=2 异形）
		return 400, 1001, reason                     // 0x190/0x3e9（0xe7b41f/0xe7b424）+ reason 回传（RBX/RCX 暂存 [RSP+0x128/0xb0] 0xe7b3ce/0xe7b3d6→RCX/RDI 0xe7b429/0xe7b431）
	}
	useTokensReq := intid.PromptTokensInt(c)        // 0xd1a520（0xe7aff8）→[RSP+0xb8]
	reqId := intid.RequestIdString(c)               // 0xd17720（0xe7b015）
	pre := adm_manage_api_entity.PreReportUseParam{ // 144B 栈实体 [RSP+0x3a0..0x430)：duffzero 0x474379 全量清零（0xe7b030，LEA RDI,[RSP+0x3a0]+-0x30 对位）；未列字段 UseTokensRep/Images/ImgW/ImgH/UserId/Action/Quality/OrgId 恒零
		KeyVal:       apiKey,       // +0x00（0xe7b039/0xe7b041）
		Model:        reply.Model,  // +0x10 值串直读（0xe7b059-0xe7b070）
		UseTokensReq: useTokensReq, // +0x20 PromptTokensInt（0xe7b078/0xe7b080）
		ReqId:        reqId,        // +0x48 RequestIdString（0xe7b088/0xe7b090）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe7b0a8）；duffcopy 0x4746c2=9 块 144B 拷出参区（0xe7b0ca）；RAX=resp.Errno/RDI=resp.Data.Pid/RSI=err2.itab/R9=errCode2
	if err2 != nil {                                            // TEST RSI（0xe7b108→JNZ 0xe7b1d5）
		// 错误不中止：打点+Marshal+zap 后直落 200 放行（0xe7b1d5 块尾 0xe7b3b4→0xe7b3b9 汇入实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmPreReportUseErr)                                                             // 0xe7b22d CALL 0xcf9940（静态记录 0x1b018e8，XMM0=1.0 0xe7b1f4）
		b2, _ := json.Marshal(resp)                                                                                       // convT（0xe7b241，型 0x100f760=*PreReportUseResponse）+ json.Marshal（0xe7b250）
		log.NewLogger(c).Error("admManageApi PreReportUse response err ", string(b2), " err", err2, " errCode", errCode2) // NewLogger（0xe7b275）+ zap（0xe7b3b4，6 变参 [RSP+0x230..0x290)：msg 39B@0x1af1b10 尾空格/同 " err"/err/" errCode" 形）
	} else {
		if resp.Errno == 30104 { // CMP RAX,0x7598（0xe7b120 JZ 0xe7b1a3）——无日志直返（与 images 核带日志差异）
			return 401, 1004, code.Text(1004) // EAX=0x191（0xe7b1c2）/EBX=0x3ec（0xe7b1c7）；mapaccess 键 0x3ec（0xe7b1b6）
		}
		if resp.Errno == 30103 { // CMP RAX,0x7597（0xe7b129 JZ 0xe7b171）
			return 401, 1006, code.Text(1006) // EAX=0x191（0xe7b190）/EBX=0x3ee（0xe7b195）；mapaccess 键 0x3ee（0xe7b184）
		}
		c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe7b135）+ fun[43]@itab+0x170（0xe7b142）+ 键 22B@0x1105cac（0xe7b149/0xe7b165）
	}
	return 200, 0, "" // 0xc8/0/0（0xe7b3b9-0xe7b3c2）；morestack 存根 0xe7b56c 区
}

// checkParamForEvaluate — FUNC-0xe63400（middle_param_validate.go:438；body 4189B
// 0xe63400..0xe6445d excl（末条 JMP 0xe64458+5B；asm header 口径 0xe6445c）/槽位 4192B；
// 794 指令；帧 0x520）。调用方 wrapper 闭包 FUNC-0xe5f3e0 @0xe5f417（rel32=0x3fe4 自算 ✓，
// B10 钉扎；放行门取 errCode==0 的 func1 已交付）。Evaluate 校验链：绑定 + Model 强制覆盖
// "360GPT_S2_V9" + GetKeyInfo 阻断 + 双 ContentFilter 拒收 + 模型白名单 + Range 二十字段
// 下沉（B1 助手）+ token 双检（档位 base 门/总长门）+ PreReportUse 预占 + is_vip_qid 尾段。
func (m *middleware) checkParamForEvaluate(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe63435→CALL 0xe63440；读体分支内重取 0xe63451-0xe63468）
	var bodyBytes []byte
	if req.Body != nil { // 0xe63442
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe6347a/0xe63481）+ io.ReadAll 0x481b20（0xe6348e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe634cc-0xe635e6，二态分流同 audio）
	reply := &chat_service.CompletionsEvaluateParam{}   // newobject 0x10b6720（0xe635ea-0xe635f1；208B 20 字段）；*型 0xf157e0（0xe6360d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe63606）；TEST RAX 0xe63624
		log.Error(c, err.Error(), c.Mid()) // 0xe6362d/0xe63634；0xe63646/0xe6365d；log.Error（0xe63727，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe6372c-0xe6373d
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe6374b-0xe63874；仅成功路执行）
	reply.Model = "360GPT_S2_V9"                                     // ★强制覆盖（[reply+0x00]=0x10f9d89/[+0x08]=0xc 串头直写 0xe63878-0xe638a3 含写屏障 0xe63891 区；12B@0x10f9d89）——先于 ApiKeyString
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe638b6）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe638f3-0xe63920）；Errno [RSP+0x218]/副本基 [RSP+0x220]（0xe63922-0xe6398a 同 audio 展开）
	if err != nil {                                                  // TEST RAX（0xe63993）
		return 500, errCode, code.Text(errCode) // errCode=RCX（0xe63ab9 先存 [RSP+0xf8]）；mapaccess（0xe63ac1-0xe63acf）；EAX=0x1f4（0xe63adb）；无日志直返
	}
	if reply.ContentFilter != nil { // [reply+0xc0] CMP 0xe639a4 JNZ 0xe63a4a——非 nil 即拒
		log.Error(c, "check param part param not allow:", "content_filter") // 静态串头 0x1af1a10/0x1af1a20={0x10fbd8b,14}（0xe63a60/0xe63a6f）；log.Error（0xe63a95，n=2）
		return 400, 1001, "非法参数content_filter"                              // 0x190/0x3e9（0xe63a9a/0xe63a9f）+ 26B@0x110b195 len 0x1a（0xe63aa4/0xe63aab）
	}
	if reply.ContentFilterAzure != nil { // [reply+0xc8] CMP 0xe639b2 JNZ 0xe639db
		log.Error(c, "check param part param not allow:", "content_filter_azure") // 静态串头 0x1af1a10/0x1af1ac0={0x110350c,20}（0xe639f1/0xe63a00）；log.Error（0xe63a26，n=2）
		return 400, 1001, "非法参数content_filter_azure"                              // 0x190/0x3e9（0xe63a2b/0xe63a30）+ 32B@0x11139e5 len 0x20（0xe63a35/0xe63a3c）
	}
	allowed := false
	for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x220+0x28（[RSP+0x248/0x250] 0xe639bc/0xe639c4）；元素 32B（ADD RDX,0x20 0xe63af1）；穷尽 JGE 0xe63af8/0xe63afb→0xe63b66
		if reply.Model == mm.Model { // 强制后模型判据（[RSI]/[RSI+8] 0xe63b1a/0xe63afd）；memequal 0x407780（0xe63b20，len 门 0xe63b01 短路）——无 RequestModelString 或路
			allowed = true
			break
		}
	}
	if !allowed { // 循环耗尽（0xe63b66 JGE 0xe64381）
		log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe6439f）+ convTstring（0xe643c0）；log.Error（0xe64411，n=2）
		return 400, 1001, "model参数对应模型未授权"                        // 0xe64416-0xe64427
	}
	if failed, reason := checkParamRangeForEvaluate(*reply); failed { // 208B 值：duffcopy 0x47468a 拷 reply→调用栈 [RSP+0x0..0xd0)（0xe63b8a，源 RSI=[RSP+0x190]）+ CALL 0xe659e0 @0xe63b93（rel32=0x1e48 自算 ✓）；TEST AL（0xe63ba0 JNZ 0xe6430c）
		log.Error(c, "check param range not allow:") // [1]iface 0xf4c840（0xe6431c）静态串头 0x1af1ab0（0xe64332）；log.Error（0xe64358，n=1——reason 不入日志）
		return 400, 1001, reason                     // 0xe6435d-0xe6436f；reason 回传（RBX/RCX 暂存 [RSP+0x148/0xd8] 0xe6430c/0xe64314→RCX/RDI 0xe64367/0xe6436f）
	}
	promptTokens := intid.PromptTokensInt(c) // 0xd1a520（0xe63bb8）→[RSP+0xf0]
	// token 预算段（is360 复算两处 0xe63bc5/0xe63ee0；勘误②见文件头注——门限=档位 base budget 非常量 1024）
	var baseBudget, ctxLimit, budget int
	if strings.HasPrefix(reply.Model, "360GPT") || strings.Contains(reply.Model, "360gpt") { // len≥6 门 CMP@0xe63bcd（JL@0xe63bd2→Index 路 0xe63bfb）+ memequal（"360GPT" 6B@0x10f2506）0xe63be3 + strings.Index（"360gpt" 6B@0x10f250c）0xe63c0e + SETGE（0xe63c16）
		baseBudget, ctxLimit = 2048, 4096                                   // 档位缺省 EAX=0x800/ECX=0x1000（0xe63c37/0xe63c3c/0xe63c6f/0xe63c77）
		if len(reply.Model) >= 19 && reply.Model == "360GPT_S1_V9_PLUGIN" { // CMP 0x13（0xe63c30）+ memequal 19B@0x1101f3b（0xe63c52）→ 8192/16384（0xe63c63/0xe63c68）
			baseBudget, ctxLimit = 8192, 16384
		}
		if len(reply.Model) >= 19 && reply.Model == "360GPT_S2_V10_AGENT" { // CMP 0x13（0xe63c91）+ memequal 19B@0x1101f4e（0xe63cab）→ 5000/7000（0xe63d0b/0xe63d10）
			baseBudget, ctxLimit = 5000, 7000
		}
		if len(reply.Model) >= 21 && reply.Model == "360GPT_S2_V10.1_AGENT" { // CMP 0x15（0xe63cce）+ memequal 21B@0x1104a6b（0xe63ce8）→ 5000/7000
			baseBudget, ctxLimit = 5000, 7000
		}
		budget = 4096 - promptTokens // LEA R8,[RSI-0x1000]+NEG（0xe63d1d/0xe63d24）
	} else if strings.HasPrefix(reply.Model, "gpt") { // ★死支（Model 已强制 360GPT_S2_V9，len<3 XOR 直接落缺省 0xe63d3b；memequal "gpt" 3B@0x10e9943 0xe63d4e）
		limit := map[string]int{ // 栈上现建 0xe63d6e-0xe63e60（duffzero 0x474362+fastrand+mapassign_faststr ×4）
			"gpt-3.5-turbo-16k": 16384, // 0x4000（0xe63def）
			"gpt-3.5-turbo":     4096,  // 0x1000（0xe63e16）
			"gpt-4":             8192,  // 0x2000（0xe63e3d）
			"gpt-4-32k":         32768, // 0x8000（0xe63e65）
		}[reply.Model] // mapaccess1_faststr 0x4176c0（0xe63e8a）
		baseBudget, ctxLimit = 1024, limit // base=0x400（0xe63eb6，勘误②：1024 为本支 base 而非门限）；budget=limit-promptTokens（0xe63e9d/0xe63ea0）
		budget = limit - promptTokens
	} else { // ★死支（非 360 非 gpt）：budget=4000/ctxLimit=2048（0xe63d5f/0xe63d64 EAX=0xfa0/ECX=0x800）、base=1024
		baseBudget, ctxLimit = 1024, 2048
		budget = 4000
	}
	if reply.MaxTokens != nil { // [reply+0x78] TEST（0xe63ec0）
		budget = *reply.MaxTokens // 0xe63ec5——覆盖有效 budget（base/ctxLimit 不受影响）
	}
	if strings.HasPrefix(reply.Model, "360GPT") || strings.Contains(reply.Model, "360gpt") { // is360 复算（0xe63ee0-0xe63f2c）
		if promptTokens > baseBudget { // CMP RCX,[RSP+0xe0]（0xe63f40 JLE 0xe63f89）——对比对象=档位 base（勘误②）
			return 400, 1001, "messages参数过长，消耗token长度需低于" + strconv.FormatInt(int64(baseBudget), 10) // 0x190/0x3e9（0xe63f6e/0xe63f73）+ FormatInt 0x48d160（0xe63f4a，RAX=base）+ concatstring2 0x459480（0xe63f63，前缀 49B@0x11289fa len 0x31）
		}
	}
	if promptTokens+budget > ctxLimit { // LEA RSI,[budget+promptTokens]（0xe63f91）+ CMP [RSP+0xe8]（0xe63fa0 JL 0xe642d0）
		return 400, 1001, "messages参数过长或max_tokens参数值过大，两者消耗token长度和需低于" + strconv.FormatInt(int64(ctxLimit), 10) // 0xe642f9-0xe6430b + FormatInt（0xe642d5，RAX=ctxLimit）+ concatstring2（0xe642ee，前缀 86B@0x1137d7e len 0x56）
	}
	userID := ""
	if reply.User != nil { // [reply+0x98] TEST（0xe63fb8）★nil 门
		userID = *reply.User // 0xe63fbd/0xe63fc0
	}
	requestId := intid.RequestIdString(c)           // 0xd17720（0xe63feb）
	pre := adm_manage_api_entity.PreReportUseParam{ // 144B 栈实体 [RSP+0x328..0x3b8)：duffzero 0x474379 全量清零（0xe6400a，LEA -0x30 对位）；未列字段 Images/ImgW/ImgH/Action/Quality/OrgId 恒零
		KeyVal:       apiKey,       // +0x00（0xe64013/0xe6401b）
		Model:        reply.Model,  // +0x10（0xe64033-0xe6403e）
		UseTokensReq: promptTokens, // +0x20（0xe64052/0xe6405a）
		UseTokensRep: budget,       // +0x28 有效 budget（0xe64062/0xe6406a）——报告 PreReportArg 命名勘误③见头注
		ReqId:        requestId,    // +0x48（0xe64072/0xe6407a）
		UserId:       userID,       // +0x58（0xe64082/0xe64092）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe640b2）；duffcopy 0x4746c2 144B（0xe640cb）；RAX=resp.Errno/RDI=resp.Data.Pid/RSI=err2.itab/R9=errCode2
	if err2 != nil {                                            // TEST RSI（0xe640e6→JNZ 0xe64295）——无 zap 直返（与 audio 落穿相反）
		return 500, errCode2, code.Text(errCode2) // errCode=R9（0xe64295 先存 [RSP+0xf8]）；mapaccess（0xe6429d-0xe642ae）；EAX=0x1f4（0xe642ba）
	}
	if resp.Errno == 30104 { // CMP RAX,0x7598（0xe640ef JZ 0xe64263）——勘误①（报告 pid==30072 面被否证）
		return 401, 1004, code.Text(1004) // EAX=0x191（0xe64282）/EBX=0x3ec（0xe64287）；mapaccess 键 0x3ec（0xe64276）
	}
	if resp.Errno == 30103 { // CMP RAX,0x7597（0xe64100 JZ 0xe64231）
		return 401, 1006, code.Text(1006) // EAX=0x191（0xe64250）/EBX=0x3ee（0xe64255）；mapaccess 键 0x3ee（0xe64244）
	}
	c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64（0xe6410f）+ fun[43]@itab+0x170（0xe6411c）+ 键 22B@0x1105cac（0xe64123/0xe6413c）
	vipMap := map[string]bool{}                    // 空字面量现建 0xe64143-0xe641a3（duffzero 0x474379 hstruct+fastrand，零 mapassign——命中分支本 build 不可达，同构保留勘误④）
	if reply.User != nil && vipMap[*reply.User] {  // [reply+0x98] TEST（0xe641c0）+ mapaccess2_faststr 0x417a80（0xe641e0，map 型 0xf8c4a0；TEST BL 0xe641e7）
		c.Set("is_vip_qid", true) // fun[43]（0xe641f1）+ 键 10B@0x10f7cd2（0xe64200/0xe64207）+ 值=eface{bool 0xf3a500, 静态 true 0x2212ac8（字节 0x01 ELF 直读）}（0xe6420c/0xe64213）
	}
	return 200, 0, "" // 0xc8/0/0（0xe6421c-0xe64225）；morestack 存根 0xe64435 区
}
