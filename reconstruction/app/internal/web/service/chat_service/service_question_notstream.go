// Reconstruction of app/internal/web/service/chat_service — service_question_notstream.go
// 非流式问答编排族（MOD-033 P07-B40 W7b 实施轮，7 函数源码重建：核心 + 3 goroutine 体 +
// 3 panic-recover trampoline）。
//
// 语义依据（P06-B13 组 C 五件套，asm-first 逐指令复核）：
//
//	analysis/function_reports/FUNC-0xe108e0, FUNC-0xe11f20, FUNC-0xe11b40,
//	FUNC-0xe11900, FUNC-0xe29960, FUNC-0xe29a80, FUNC-0xe29ba0/{analysis.md,
//	disassembly.asm, metadata.json, evidence.json, pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节 + nm 符号解析）：
//	  - 状态键箱实读（string header 逐箱）："1-0"@0x1af3e90/"1-1"@0x1af3e80/
//	    "2-0"@0x1af3f30/"2-1"@0x1af3ea0/"2-2"@0x1af3eb0/"3-0"@0x1af3ed0/
//	    "3-1"@0x1af3ef0/"3-2"@0x1af3f00/"3-3"@0x1af3ec0/"3-4"@0x1af3ee0/
//	    "4-0"@0x1af3f10/"4-1"@0x1af3f20——轮询槽 [RSP+0x18d..0x197] 按箱重钉。
//	  - itab 0x1b13918 fun[7]=(*context).Copy @0xd0e0a0（ELF itab fun 数组 qword 直读
//	    + nm 符号解析；DIE 0x80af20 原型 (c)*context→~r0 *context）——Context 拷贝为
//	    gin-core 接口面（harness 桩本轮增补 Copy 槽，非交付面）。
//	  - reply_rst_source 值串箱：VectorWhiteAnswer@0x1af3f40(17B)/RiskQuestionWhiteAnswer
//	    @0x1af3f50(23B)/RiskQuestionReject@0x1af3f60(18B)/ModelGenerate@0x1af3f70(13B)/
//	    RiskQuestionSafeModel@0x1af3f80(21B)；Set 键 "reply_rst_source"(16B)。
//	  - DWARF：core DIE（decl_line 2440，原型 (s,cReq,params)→(RawMessage,error,int)，
//	    形参名 cReq/params）；func1 2466/func1.1 2467；func2 2481/func2.1 2482；
//	    func3 2496/func3.1 2497；func3 funcval 9 字段类型名直证；ErrorInfoStr DIE
//	    0x1a32d2（24B：ErrorCode@0/Error@8）。
//	  - trampoline funcval 静态箱：func1.1→0x19c09d0/func2.1→0x19c09d8/
//	    func3.1→0x19c09e0（16 实例归一化结论见 FUNC-0xe29960 analysis.md）。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe108e0 analysis.md 骨架表 S8「2-2&&3-1 → ModelGenerate」/S9「2-2&&3-3 →
//     RiskQuestionSafeModel」键号失实：轮询槽按箱重钉后实为 S8=2-2&&3-3（ModelGenerate→
//     processMainNotStream @0xe114b3，附加 4-1 CL 寄存器旗标）与 S9=2-2&&3-2
//     （RiskQuestionSafeModel→processModelGenerateNotStream @0xe115b2）——箱 0x1af3ec0
//     实读 "3-3"、0x1af3f00 实读 "3-2"、0x1af3ef0 实读 "3-1"（S7 2-2&&3-4 无误）。
//   - S9 分支方向落定（analysis.md「err==0 → 信封直返；err!=0 → processMainNotStream
//     兜底」反置）：asm 0xe11612 TEST RDI,RDI → JNZ 0xe116e6（err!=nil → 零 reply 错误
//     信封直返 (nil,err,errCode)）；err==nil → processMainNotStream(cCopy,*params,*reply)
//     消费 func3 未启动时 S9 现跑的模型 reply——语义自洽（safe_model 路径 "3-2" 置位，
//     func3 等 "3-3" 不启动，reply 由 S9 自己产出）。 Ghidra 伪代码同向互证。
//   - 轮询门落定：0xe11248 读 [RSP+0x195] 非 "4-1"（该槽仅 0xe10dce 写入，=Load("1-1")
//     ok=isPreReportSuc）——分发全矩阵以 isPreReportSuc 为门；"4-1" 经寄存器 CL 单独
//     参与S8 合取（0xe112d3 TEST CL,CL）。尾部 RiskQuestionWhiteAnswer 条件 0xe1175c
//     重读 [0x195]（isPreReportSuc，尾可达即恒真）+ 2-2&&3-1。
//   - analysis.md S3「空 map 必 miss 的语义后果（早退支路死码性）」随轮落定：preReportUse
//     先于探测运行（0xe10af6 < 0xe10c56），"1-0"/"1-1" 已 Swap——早退支路活跃非死码。
package chat_service

import (
	"encoding/json"
	"runtime/debug"
	"strconv"
	"sync"
	"time"

	"github.com/pkg/errors"

	"app/internal/pkg/log"
	"app/internal/pkg/util"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
)

// ErrorInfoStr — 共享错误盒（DIE 0x1a32d2：24B；ErrorCode@0/Error@8；func1/2/3 与核心
// 跨 goroutine 裸写无同步——装配忠实面，ISSUE-P06-052 同族披露，产品码不加 asm 不存在的锁）。
// 本轮增量面：全仓库首处声明（此前仅 asm funcval 类型名/DWARF 证据，无已交付声明）。
type ErrorInfoStr struct {
	ErrorCode int
	Error     error
}

// Reconstruction of FUNC-0xe108e0 (P06-B13 组 C) — evidence: analysis.md (E2/E3/E5,
// 勘误见文件头注); R-state: R06。service_completions.go:2440。非流式问答编排核心（785
// 指令/4108B body；DWARF 原型 (s,cReq,params)→(RawMessage,error,int)；DB 直呼 83 条；
// 入边 Completions 属 W8 未交付面）。骨架：S1 共享状态堆分配（newobject×12 @0xe10920-
// 0xe10a88：params 堆副本/dispatchMap/errorInfo/白答案×2/tmpErr×3/tmpErrCode×3/reply）→
// S2 预上报（preReportUse 0xdff2e0 @0xe10af6 + Set("pre_report_cost") @0xe10b8d + errCode!
// =0 → errors.New 型 errorInfo 发布 @0xe10bc8）→ S3 入口标志探测（"1-0"/"1-1" @0xe10c56/
// 0xe10c7b——preReportUse 已 Swap，非空 map）→ S4 早退信封（"1-0" → ContextIsNil 门 +
// status/http_code Set + NewLogger+trace Info @0xe10ca7-0xe10da6 → (nil,errorInfo.Error,
// errorInfo.ErrorCode)）→ S5 派生 goroutine×3（newproc @0xe10ec0/0xe10faa/0xe110b4）→
// S6 10ms 轮询（Sleep 1e7 @0xe110c0；Load "2-0".."4-1" 十键，错误短路 2-0/3-0/4-0 →
// 0xe1188f 信封；门=isPreReportSuc @0xe11248；循环头 0xe110b9）→ S7 拒绝分发（2-2&&3-4 →
// Set RiskQuestionReject @0xe11334 → doProcessSensitiveInputRejectNotStream 0xe01760
// @0xe113b0）→ S8 模型路（2-2&&3-3&&4-1 → Set ModelGenerate @0xe11443 → processMain
// NotStream 0xe0d540 @0xe114b3，reply 入参=func3 产出盒）→ S9 安全模型路（2-2&&3-2 →
// Set RiskQuestionSafeModel @0xe11546 → processModelGenerateNotStream 0xe03ee0 @0xe115b2；
// err==nil → processMainNotStream @0xe11672 消费现跑 reply；err!=nil → 0xe116e6 零 reply
// 信封）→ S10 白答案收尾（2-1 → VectorWhiteAnswer 或 2-2&&3-1 → RiskQuestionWhiteAnswer
// → doProcessWhiteAnswerNotStream 0xe007a0 @0xe11819）。
func (s *service) doProcessQuestionNotStream(cReq gin_core.Context, param CompletionsParam) (json.RawMessage, error, int) { // 2440
	params := &param // 2441（堆共享副本 newobject @0xe10920——func1/func2 局部拷贝→调用→写回同一对象；与 Stream 关键差异：无通道槽）
	dispatchMap := &sync.Map{}
	errorInfo := &ErrorInfoStr{}
	whiteAnswerVector := new(string)                            // local_78
	whiteAnswerSensitive := new(string)                         // local_70
	tmpErrVector := new(error)                                  // local_68
	tmpErrSensitive := new(error)                               // local_60
	tmpErrModel := new(error)                                   // local_58
	tmpErrCodeVector := new(int)                                // local_50
	tmpErrCodeSensitive := new(int)                             // local_48
	tmpErrCodeModel := new(int)                                 // local_40
	reply := new(json.RawMessage)                               // local_38
	t0 := time.Now()                                            // 0xe10aa0（pre_report_cost 基准，先于 Copy）
	c := cReq.Copy()                                            // itab fun[7] CALL R8 @0xe10ad1——goroutine 族与全部 Set 走拷贝上下文
	httpCode, errCode, errMsg := s.preReportUse(c, dispatchMap) // 0xe10af6 CALL 0xdff2e0（RBX=0x1b13918/RCX=copy data/RDI=dispatchMap）
	c.Set("pre_report_cost", time.Since(t0).Milliseconds())     // convT64(/1e6) @0xe10b20-0xe10b8d（int64 装箱）
	if errCode != 0 {                                           // 0xe10bc8 区 TEST——errors.fundamental{msg,callers()} 装配
		errorInfo.ErrorCode = errCode
		errorInfo.Error = errors.New(errMsg)
	}
	_, isPreReportError := dispatchMap.Load("1-0") // 0xe10c56（箱 0x1af3e90）→ [0x196]
	_, isPreReportSuc := dispatchMap.Load("1-1")   // 0xe10c7b（箱 0x1af3e80）→ CL→[0x195] @0xe10dce
	if isPreReportError {                          // 0xe10c8f TEST → S4 早退信封
		if !util.ContextIsNil(cReq) { // 0xe10ca7 CALL 0xd174c0（原始 cReq 判定，非拷贝）
			c.Set("status", strconv.Itoa(errCode))                // FormatInt(·,10) @0xe10cb4 + Set（键 6B）
			c.Set("http_code", httpCode)                          // convT64 int 装箱 @0xe10d00（键 9B@0x10f69e9）
			log.NewLogger(c).Info(s.getCompletionTraceLogData(c)) // 0xe10d40/0xe10d64/0xe10d9e Info
		}
		return nil, errorInfo.Error, errorInfo.ErrorCode // 0xe10dab-0xe10dcd（nil reply + errorInfo 槽）
	}
	go func() { // 2466（func1 @0xe11f20；newproc @0xe10ec0；funcval 8 捕获 {params,whiteAnswerVector,tmpErrVector,tmpErrCodeVector,s,c,dispatchMap,errorInfo}）
		defer func() { // 2467（func1.1 @0xe29960 静态 funcval 0x19c09d0；open-coded deferBits 旗标）
			if err := recover(); err != nil { // gorecover 0x43d300
				logger.S().Error("panic recover. err:", err, string(debug.Stack())) // zap.S 0xad1580 + debug.Stack 0xab4100 + Sugared.log EBX=2
			}
		}()
		t1 := time.Now()                                                                   // 0xe11f?? time.Now（早于调用，duffzero 0x474334 + duffcopy 0x47461a 局部拷贝即 *params 值传）
		newParams, vectorContent, err, errCode := s.processVector(c, dispatchMap, *params) // CALL 0xe01da0 @0xe12072（RDI=dispatchMap @0xe12053）
		*params = newParams                                                                // 写回共享堆副本
		*whiteAnswerVector = vectorContent
		*tmpErrVector = err
		*tmpErrCodeVector = errCode
		if err != nil { // TEST itab
			errorInfo.Error = err // 共享错误盒裸写（披露，头注）
			errorInfo.ErrorCode = errCode
		}
		c.Set("vector_cost", time.Since(t1).Milliseconds()) // convT64 int64 + Set（键 11B）
	}()
	go func() { // 2481（func2 @0xe11b40；newproc @0xe10faa；funcval 8 捕获 {params,whiteAnswerSensitive,tmpErrSensitive,tmpErrCodeSensitive,s,c,dispatchMap,errorInfo}——与 func1 指令流同构仅 reloc/键差）
		defer func() { // 2482（func2.1 @0xe29a80 静态 funcval 0x19c09d8）
			if err := recover(); err != nil {
				logger.S().Error("panic recover. err:", err, string(debug.Stack()))
			}
		}()
		t2 := time.Now()
		newParams, sensitiveContent, err, errCode := s.processSensitiveInput(c, dispatchMap, *params) // CALL 0xe02ae0
		*params = newParams
		*whiteAnswerSensitive = sensitiveContent
		*tmpErrSensitive = err
		*tmpErrCodeSensitive = errCode
		if err != nil {
			errorInfo.Error = err
			errorInfo.ErrorCode = errCode
		}
		c.Set("sensitive_input_cost", time.Since(t2).Milliseconds())
	}()
	go func() { // 2496（func3 @0xe11900；newproc @0xe110b4；funcval 9 捕获 {dispatchMap,isPreReportSuc,reply,tmpErrModel,tmpErrCodeModel,s,c,params,errorInfo}——asm funcval 类型名直证）
		defer func() { // 2497（func3.1 @0xe29ba0 静态 funcval 0x19c09e0）
			if err := recover(); err != nil {
				logger.S().Error("panic recover. err:", err, string(debug.Stack()))
			}
		}()
		// 汇聚屏障：do-while 先睡后查（0xe119b6 Sleep 1e7 → 0xe119ca Load "2-2" 箱 0x1af3eb0
		// → 0xe11a?? Load "3-3" 箱 0x1af3ec0 → 内层条件 isPreReportSuc（X1）→ 外层 ok2&&ok3）。
		// 白答案/拒绝/safe_model 路径 "3-3" 恒缺 → 本 goroutine 永眠轮询（装配忠实面披露）。
		for {
			time.Sleep(10 * time.Millisecond)
			_, okVectorNotHit := dispatchMap.Load("2-2")
			_, okModelGenerate := dispatchMap.Load("3-3")
			if isPreReportSuc && okVectorNotHit && okModelGenerate { // TEST X1 @内层出口 + ok2/ok3 外层
				break
			}
		}
		replyRst, err, errCode := s.processModelGenerateNotStream(c, dispatchMap, *params) // CALL 0xe03ee0 @0xe11a72（duffcopy 344B param）
		*reply = replyRst
		*tmpErrModel = err
		*tmpErrCodeModel = errCode
		if err != nil {
			errorInfo.Error = err
			errorInfo.ErrorCode = errCode
		}
	}()
	// 装载旗标提升至函数域（asm 栈旗标槽 [0x18d..0x197] 为帧级存储）——S10 尾部矩阵
	// （0xe116f6 区）break 后直接复用同槽旗标。
	var isVectorWhiteAnswer, isVectorNotHit, isRiskQuestionReject, isModelGenerate, isRiskQuestionSafeModel, isRiskQuestionWhiteAnswer bool
	for { // S6 轮询（循环头 0xe110b9；每轮 Sleep 后十键 Load，槽 [0x18f]/[0x18d]/[0x18e]/[0x194]/[0x190]/[0x192]/[0x193]/[0x191]/[0x197] + CL）
		time.Sleep(10 * time.Millisecond)                      // 0xe110c0 CALL 0x470940（1e7ns）
		_, isVectorError := dispatchMap.Load("2-0")            // [0x18f]（箱 0x1af3f30）
		_, isVectorWhiteAnswer = dispatchMap.Load("2-1")       // [0x18d]（箱 0x1af3ea0）
		_, isVectorNotHit = dispatchMap.Load("2-2")            // [0x18e]（箱 0x1af3eb0）
		_, isRiskQuestionError := dispatchMap.Load("3-0")      // [0x194]（箱 0x1af3ed0）
		_, isRiskQuestionWhiteAnswer = dispatchMap.Load("3-1") // [0x190]（箱 0x1af3ef0）
		_, isRiskQuestionReject = dispatchMap.Load("3-4")      // [0x192]（箱 0x1af3ee0）
		_, isModelGenerate = dispatchMap.Load("3-3")           // [0x193]（箱 0x1af3ec0）
		_, isRiskQuestionSafeModel = dispatchMap.Load("3-2")   // [0x191]（箱 0x1af3f00）
		_, isModelError := dispatchMap.Load("4-0")             // [0x197]（箱 0x1af3f10）
		_, isModelGenerateDone := dispatchMap.Load("4-1")      // CL（箱 0x1af3f20；0xe11212 结果仅存寄存器）
		// 局部 is* 名与键的配对为语义推断（DWARF 名 Ghidra 未落盘，伪代码 unresolved 表十名；
		// 键-箱-槽映射为 ELF 直读铁证）。
		if isVectorError || isRiskQuestionError || isModelError { // 0xe11217-0xe11242 短路 → 0xe1188f
			return nil, errorInfo.Error, errorInfo.ErrorCode // 零 reply 信封（0xe1188f-0xe118b1）
		}
		if !isPreReportSuc { // 0xe11248 读 [0x195]（=isPreReportSuc，非 "4-1"，头注勘误）JZ 0xe110b9
			continue
		}
		if isVectorWhiteAnswer { // 0xe11258-0xe11264 JNZ 0xe116f6 → S10 尾
			break
		}
		if isVectorNotHit && isRiskQuestionWhiteAnswer { // 0xe11272-0xe11291（2-2 && "3-1" → JNZ 0xe1130e → 0xe1170a 尾部敏感白答支路）
			break
		}
		if isVectorNotHit && isRiskQuestionReject { // 0xe112a5 [0x192]="3-4" JNZ 0xe11315 → S7
			c.Set("reply_rst_source", "RiskQuestionReject")                                                          // convTstring @0xe11328-0xe11340（箱 0x1af3f60）
			rstReply, rstErr, rstCode := s.doProcessSensitiveInputRejectNotStream(c, *params, *whiteAnswerSensitive) // CALL 0xe01760 @0xe113b0（RDI:RSI=白答案串解引用 @0xe11350-0xe1135b；param 112B duffcopy @0xe1138a）
			*reply = rstReply
			errorInfo.Error = rstErr
			errorInfo.ErrorCode = rstCode
			return *reply, errorInfo.Error, errorInfo.ErrorCode // 0xe113dd-0xe11423（回读槽信封）
		}
		if isVectorNotHit && isModelGenerate && isModelGenerateDone { // 0xe112c5 [0x193]="3-3" + 0xe112d3 TEST CL("4-1") → S8
			c.Set("reply_rst_source", "ModelGenerate")                              // 箱 0x1af3f70 @0xe11443
			rstReply, rstErr, rstCode := s.processMainNotStream(c, *params, *reply) // CALL 0xe0d540 @0xe114b3（reply 入参 = func3 产出盒解引用 @0xe1145a-0xe114b0）
			*reply = rstReply
			errorInfo.Error = rstErr
			errorInfo.ErrorCode = rstCode
			return *reply, errorInfo.Error, errorInfo.ErrorCode // 0xe114b8-0xe116e5 区出口
		}
		if isVectorNotHit && isRiskQuestionSafeModel { // 0xe112f4 [0x191]="3-2" JNZ 0xe11527 → S9
			c.Set("reply_rst_source", "RiskQuestionSafeModel")                                    // 箱 0x1af3f80 @0xe11546
			rstReply, rstErr, rstCode := s.processModelGenerateNotStream(c, dispatchMap, *params) // CALL 0xe03ee0 @0xe115b2（RDI=dispatchMap @0xe115aa）
			*reply = rstReply
			errorInfo.Error = rstErr
			errorInfo.ErrorCode = rstCode
			if rstErr == nil { // 0xe11612 TEST RDI,RDI → fallthrough（头注勘误：方向与 analysis.md 反置）
				rstReply, rstErr, rstCode = s.processMainNotStream(c, *params, *reply) // CALL 0xe0d540 @0xe11672（消费 S9 现跑 reply @0xe11626-0xe1166c）
				*reply = rstReply
				errorInfo.Error = rstErr
				errorInfo.ErrorCode = rstCode
				return *reply, errorInfo.Error, errorInfo.ErrorCode // 0xe11677-0xe116e5
			}
			return nil, errorInfo.Error, errorInfo.ErrorCode // 0xe116e6-0xe116f5（零 reply，err 寄存器直返）
		}
	}
	// S10 白答案收尾（0xe116f6-0xe1188e 分支矩阵；选串向量优先，两者互斥由分派端保证）
	var tmpWhiteAnswer string // EDX=0/R8D=0 零串槽 @0xe1177c-0xe11787
	if isPreReportSuc {       // TEST DL @0xe116f6（尾可达即恒真，装配忠实面保留门形）
		if isVectorWhiteAnswer { // TEST R8B @0xe1170c JNZ 0xe11722
			c.Set("reply_rst_source", "VectorWhiteAnswer") // 箱 0x1af3f40 @0xe11741
			tmpWhiteAnswer = *whiteAnswerVector            // [0x1f0] 解引用 @0xe1174d-0xe11758
		}
	}
	if isPreReportSuc && isVectorNotHit && isRiskQuestionWhiteAnswer { // 0xe1175c [0x195] + 0xe11789 R9B("2-2") + 0xe1178e R10B("3-1")
		c.Set("reply_rst_source", "RiskQuestionWhiteAnswer") // 箱 0x1af3f50 @0xe117b2
		tmpWhiteAnswer = *whiteAnswerSensitive               // [0x1f8] 解引用 @0xe117be-0xe117c9
	}
	rstReply, rstErr, rstCode := s.doProcessWhiteAnswerNotStream(c, *params, tmpWhiteAnswer) // CALL 0xe007a0 @0xe11819（RDI:RSI=选串 @0xe11813-0xe11816；param 112B duffcopy @0xe117f3）
	*reply = rstReply
	errorInfo.Error = rstErr
	errorInfo.ErrorCode = rstCode
	return *reply, errorInfo.Error, errorInfo.ErrorCode // 0xe1181e-0xe1188e
}
