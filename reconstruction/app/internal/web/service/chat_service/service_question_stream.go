// Reconstruction of app/internal/web/service/chat_service — service_question_stream.go
// 流式问答编排巨核 + 9 派生 goroutine 体 + 9 panic-recover defer 模板（MOD-033 P07-B40 W7a
// 实施轮，19 函数源码重建）。
//
// 语义依据（P06-B13 五件套，asm-first 逐段复核；每段 VA 锚点见函数体内行注）：
//
//	analysis/function_reports/FUNC-0xe048e0, FUNC-0xe06780, FUNC-0xe063a0,
//	FUNC-0xe06160, FUNC-0xe05ea0, FUNC-0xe05e40, FUNC-0xe05de0, FUNC-0xe05d80,
//	FUNC-0xe05c20, FUNC-0xe05bc0, FUNC-0xe29cc0..FUNC-0xe2a5c0/
//	{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//	+ original/app ELF 直读复核（python LE 逐字节）：
//	  - 调度键串（rodata 直读）：dispatchMap 阶段键 "1-0"(0x1af3e90)/"1-1"(0x1af3e80)/
//	    "2-0"(0x1af3f30)/"2-1"(0x1af3ea0)/"2-2"(0x1af3eb0)/"3-0"(0x1af3ed0)/"3-1"(0x1af3ef0)/
//	    "3-4"(0x1af3ee0)/"3-3"(0x1af3ec0)/"3-2"(0x1af3f00)/"4-0"(0x1af3f10)；
//	  - reply_rst_source 值串："ModelGenerate"(hdr 0x1af3f70)/"RiskQuestionReject"(0x1af3f60)/
//	    "RiskQuestionSafeModel"(0x1af3f80)/"VectorWhiteAnswer"(0x1af3f40)/
//	    "RiskQuestionWhiteAnswer"(0x1af3f50)；Set 键 "reply_rst_source" 16B@0x10fe758；
//	  - 打点键串："pre_report_cost" 15B@0x10fd2fc/"vector_cost" 11B@0x10f92d8/
//	    "sensitive_input_cost" 20B@0x1103ca0/"status" 6B@0x10efff8/"http_code" 9B@0x10f69e9/
//	    "wait_cost"(hdr 0x1af3f90)/"debug info stream request cancel "(33B 含尾空格 0x1af3fa0——R5T P1 勘误，下划线系报告面误传)；
//	  - 运行时助手：newproc 0x448540/makechan 0x40a300/selectnbrecv 0x40bb60/selectgo
//	    0x450080/Sleep 0x470940/chanrecv1 0x40b200/Sync.Map.Load 包装 0x47d220/
//	    errors.callers 0xa58220/duffcopy 0x47461a/duffzero 0x474334/convT64 0x40fca0/
//	    convTstring 0x40fd20/gin Set 0xb939c0/time.Now 0x4d8300/Sub 0x4d7c40。
//
// 闭包→go-statement 映射注记（W3 既定句式，service_trace_log.go 同款）：
//
//	父核 9 处 newproc（0xe04f00/0xe04fea/0xe05108/0xe051a4/0xe054b4/0xe055d8/0xe058ad/
//	0xe057ae/0xe05ac9）实启动 func1..func9——源级由本文件 9 条 go 语句承载，无独立源体；
//	funcN.1（0xe29cc0..0xe2a5c0，16 实例归一化 53 指令模板）= 各 go 语句内 defer 闭包
//	（open-coded defer + 静态 funcval 0x19c09e8..0x19c0a28），源级由 defer 字面量承载。
//
// 报告面勘误/落定（本波独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe048e0 analysis.md 未决①落定：S4 Load("1-0")/Load("1-1") 非死读——preReportUse
//     已先行 Swap（"1-0"=预报告错误 / "1-1"=成功）；"1-0" 命中即 S5 早退信封；"1-1" ok 值
//     捕获进 func3（asm 0xe04e0e [0x19e] 存槽 → 0xe0502c 闭包 X1 字节直证）并作轮询推进门。
//   - FUNC-0xe05c20 analysis.md 未决（func8 chansend1 目标通道）落定：asm 0xe05d18
//     CMP [tmpErrSafeModel],0 → 0xe05d2e chansend1(RAX=replySigSafeError [RSP+0x190]=X8)
//     ——仅 err!=nil 时向 replySigSafeError 发信号（零尺寸元素 elem 指针=deferBits 栈槽，
//     值无意义）；父核 selectgo 0xe05804 scase0=replySigSafeError → 错误信封直返、
//     scase1=replySigSafe → RiskQuestionSafeModel 路——报告面 A- 通道指认升级 A。
//   - FUNC-0xe048e0 S9 拒绝路 rstContent 落定：doProcessSensitiveInputReject 第四参 =
//     *whiteAnswerSensitive（asm 0xe054c4 R8:R9=[0x250] 解引直证），非 ghidra 伪码缺省。
//   - 未决⑤（CompletionsParam 拷贝口径）落定：runtime.duffcopy 0x47461a = 链基 0x4743c0
//     起第 43 块（14B/块 × 43 = 602B 偏移）→ 复制 336B = 64-43 块（nm duffcopy 0x4743c0
//   - objdump 14B/块 直证；W6 面注释「112B」为块折算勘误，随本面纠正）——源级
//     paramCopy := params 全量值拷贝（Model.str 显式 MOV + 336B duffcopy = 344B 全结构）。
//
// 受控披露（不可考细节，如实标注）：
//   - 闭包内 *params 写回（func1/func2）：asm 回写 344B（Model.str + 336B duffcopy，
//     块折算勘误见头注）；源级 *paramCopy = retParam 全量赋值，与 asm 逐字节同面。
//   - func1/func2 的 c.Set("vector_cost"/"sensitive_input_cost") 无 ContextIsNil 门
//     （asm 0xe06b17/func2 同位直呼直证）——cCopy 由 cReq.Copy() 生成非 nil，照录。
//   - S12 tmpWhiteAnswer 三门（ok11 && ok21 → Vector；ok11 && ok22 && ok31 → Sensitive）：
//     ok11 门为轮询推进门在 S12 的编译器重载形态，行为面恒真（preReportUse 已 Swap），
//     源级以轮询旗标承载。
//   - 并发红线：9 goroutine 共享 paramCopy/dispatchMap/errorInfo/whiteAnswer/tmpErr 盒，
//     写者面 = func1/func2 各写专属串槽+专属 error 盒、func3 写专属盒 + errorInfo、
//     errorInfo 由父核读——与 asm 派发拓扑逐槽一致，不加锁（asm 无 sync 原语直证，
//     DB CALL 集合无 mutex/atomic 出边）。
//
// §12 注记：本文件不含凭据/内网地址。"RiskQuestionReject"/"ModelGenerate"/
// "RiskQuestionSafeModel"/"VectorWhiteAnswer"/"RiskQuestionWhiteAnswer" 为 reply_rst_source
// 业务枚举字面量（hdr 0x1af3f40..0x1af3f80 直读）；"1-0"/"1-1"/"2-0".."4-0" 为 sync.Map
// 调度阶段键；"panic recover. err:" 为既有 defer 模板业务字面量（0x1101ff9）。
package chat_service

import (
	"encoding/json"
	"errors"
	"runtime/debug"
	"strconv"
	"sync"
	"time"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
)

// Reconstruction of FUNC-0xe048e0 (P06-B13) — evidence: analysis.md (E2/E3, 勘误见文件头注);
// R-state: R06。service_completions.go:1474。流式问答编排核心（888 指令/4814B body/4832B
// 槽位；DB 直呼 102 条与冻结集合精确相等；确定入边 Completions 0xdf5580 W8 未交付）。
// 六核之一；S1-S12 分段表见 analysis.md，逐段锚点见行注。
func (s *service) doProcessQuestionStream(cReq gin_core.Context, params CompletionsParam) (json.RawMessage, error, int) {
	// —— S1 共享状态堆分配（0xe04920-0xe04a74 newobject×11；paramCopy=全量值拷贝，勘误见头注）——
	paramCopy := params                 // 0xe04920 newobject(0x10c59e0) + Model.str MOV @0xe04955 + duffcopy 0x47461a 336B @0xe0498a（344B 全结构）
	dispatchMap := &sync.Map{}          // 0xe04993（0x103ea20）
	errorInfo := &ErrorInfoStr{}        // 0xe049a7（0xfee560）
	whiteAnswerVector := new(string)    // 0xe049c0
	whiteAnswerSensitive := new(string) // 0xe049db
	tmpErrVector := new(error)          // 0xe049f6
	tmpErrSensitive := new(error)       // 0xe04a11
	tmpErrModel := new(error)           // 0xe04a29
	tmpErrCodeVector := new(int)        // 0xe04a41
	tmpErrCodeSensitive := new(int)     // 0xe04a55
	tmpErrCodeModel := new(int)         // 0xe04a6d
	// —— S2 通道创建（0xe04a81-0xe04ade makechan×4）——
	replyChan := make(chan *sse.Event, 4096)     // 0xe04a8d（0xf3f040，4096）
	replySig := make(chan struct{}, 1)           // 0xe04aa6（0xf3d400，1）
	replyChanSafe := make(chan *sse.Event, 4096) // 0xe04ac0
	replySigSafe := make(chan struct{}, 1)       // 0xe04ad9
	// —— S3 上下文复制 + 预上报（0xe04ae6-0xe04c84）——
	start := time.Now()                                             // 0xe04ae6
	cCopy := cReq.Copy()                                            // 0xe04b17（itab fun+0x50 间接）
	httpCode, errCode, errMsg := s.preReportUse(cCopy, dispatchMap) // 0xe04b40（0xdff2e0）
	cCopy.Set("pre_report_cost", time.Since(start).Milliseconds())  // 0xe04bd4（键 15B@0x10fd2fc；convT64 int64）
	if errCode != 0 {                                               // 0xe04be1
		errorInfo.ErrorCode = errCode        // 0xe04bf2（+0 槽）
		errorInfo.Error = errors.New(errMsg) // 0xe04bf5 callers 0xa58220 + fundamental 装配 0xe04c02-0xe04c84
	}
	// —— S4 入口标志探测（0xe04c88-0xe04cc7；勘误见头注：preReportUse 已 Swap 非死读）——
	_, okPreReportError := dispatchMap.Load("1-0") // 0xe04ca0（0x1af3e90）
	_, okPreReportOK := dispatchMap.Load("1-1")    // 0xe04cc2（0x1af3e80）→ func3 捕获 X1
	if okPreReportError {                          // 0xe04ccf
		// —— S5 早退信封（0xe04cd7-0xe04e0d）——
		if !util.ContextIsNil(cReq) { // 0xe04ce7（0xd174c0，形参 cReq）
			cCopy.Set("status", strconv.FormatInt(int64(errCode), 10))    // 0xe04d01（FormatInt 0x48d160）
			cCopy.Set("http_code", httpCode)                              // 0xe04d64（int 装箱 0xf3a640）
			log.NewLogger(cCopy).Info(s.getCompletionTraceLogData(cCopy)) // 0xe04d80/0xe04da4/0xe04de6
		}
		return nil, errorInfo.Error, errorInfo.ErrorCode // 0xe04deb-0xe04e0d
	}
	// —— S6 派生 goroutine×3（向量核/敏感词核/模型回退核；0xe04f00/0xe04fea/0xe05108）——
	go func() { // FUNC-0xe06780 doProcessQuestionStream.func1（170 指令）
		defer func() { // func1.1（0xe29cc0，53 指令模板，静态 funcval 0x19c09e8）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		t0 := time.Now()                                                                        // 0xe06832
		retParam, vectorContent, err, errCode := s.processVector(cCopy, dispatchMap, paramCopy) // 0xe068d2（0xe01da0）
		paramCopy = retParam                                                                    // 0xe069cd-0xe06a0f（344B 写回）
		*whiteAnswerVector = vectorContent                                                      // 0xe06a13-0xe06a37（X1 串槽）
		*tmpErrVector = err                                                                     // 0xe06a3a-0xe06a5e（X2）
		*tmpErrCodeVector = errCode                                                             // 0xe06a62-0xe06a6a（X3）
		if err != nil {                                                                         // 0xe06a6d（TEST [tmpErr] itab）
			errorInfo.ErrorCode = *tmpErrCodeVector // 0xe06aa2-0xe06aa5
			errorInfo.Error = *tmpErrVector         // 0xe06a81-0xe06a9e
		}
		cCopy.Set("vector_cost", time.Since(t0).Milliseconds()) // 0xe06b17（键 11B@0x10f92d8）
	}()
	go func() { // FUNC-0xe063a0 doProcessQuestionStream.func2（170 指令；与 func1 同构）
		defer func() { // func2.1（0xe29de0，静态 funcval 0x19c09f0）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		t0 := time.Now()                                                                                   // 0xe063f8 区
		retParam, sensitiveContent, err, errCode := s.processSensitiveInput(cCopy, dispatchMap, paramCopy) // 0xe064eb 区（0xe02ae0）
		paramCopy = retParam                                                                               // 同 func1 写回拓扑
		*whiteAnswerSensitive = sensitiveContent
		*tmpErrSensitive = err
		*tmpErrCodeSensitive = errCode
		if err != nil {
			errorInfo.ErrorCode = *tmpErrCodeSensitive
			errorInfo.Error = *tmpErrSensitive
		}
		cCopy.Set("sensitive_input_cost", time.Since(t0).Milliseconds()) // 键 20B@0x1103ca0
	}()
	go func() { // FUNC-0xe06160 doProcessQuestionStream.func3（103 指令，模型回退核）
		defer func() { // func3.1（0xe29f00，静态 funcval 0x19c09f8）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		for { // 轮询：Sleep 10ms → Load("2-2")/Load("3-3")（0xe0621d 循环头）
			time.Sleep(10 * time.Millisecond)  // 0xe0621d（EAX=0x989680）
			_, ok22 := dispatchMap.Load("2-2") // 0xe06240（0x1af3eb0）
			_, ok33 := dispatchMap.Load("3-3") // 0xe06262（0x1af3ec0）
			if okPreReportOK && ok22 && ok33 { // 0xe0626f-0xe06287（三门与）
				break
			}
		}
		err, errCode := s.processModelGenerate(cCopy, dispatchMap, paramCopy, replySig, replyChan) // 0xe062e3（0xe034e0）
		*tmpErrModel = err                                                                         // 0xe062e8-0xe06310（X2）
		*tmpErrCodeModel = errCode                                                                 // 0xe06314-0xe0631c（X3）
		if err != nil {                                                                            // 0xe0631f（TEST itab）
			errorInfo.ErrorCode = *tmpErrCodeModel // 0xe06356-0xe06359
			errorInfo.Error = *tmpErrModel         // 0xe06333-0xe06352
		}
	}()
	// —— S7 流初始化（0xe05124 streamInit 0xe06b60；err 即返）——
	streamId, errInit, errCodeInit := s.streamInit(cCopy)
	if errInit != nil { // 0xe05129
		return nil, errInit, errCodeInit // 0xe051ab-0xe051c3
	}
	// —— S6b 断连监视核（0xe051a4 newproc，streamInit 成功后）——
	go func() { // FUNC-0xe05ea0 doProcessQuestionStream.func4（140 指令）
		defer func() { // func4.1（0xe2a020，静态 funcval 0x19c0a00）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		ctx := cReq.Request().Context()                  // 0xe05ef5/0xe05f23（itab fun+0x140 + (*Request).Context 内联 nil→Background）
		<-ctx.Done()                                     // 0xe05f27（chanrecv1 0x40b200 阻塞）
		if intid.CompletionReplyRstString(cCopy) != "" { // 0xe05f38（0xd184e0）；已有回复静默退出
			return // 0xe05f43 JNZ 直落 defer
		}
		loggerC := log.NewLogger(cCopy)                                                                               // 0xe05f55（0xd1b960）
		waitCost := time.Now().UnixMilli() - intid.InitTime(cCopy).UnixMilli()                                        // 0xe05f60/0xe05fe1 + 双 UnixMilli 内联展开
		loggerC.With("wait_cost", waitCost).Info("debug info stream request cancel ", intid.ApiKeyShortString(cCopy)) // R5T P1 同轮整改：ELF 0x1af3fa0 len 33 直读 // 0xe060b9 With 0xad47c0 + 0xe0612e Info 0xad4940（双参）
	}()
	// 轮询旗标（S8 每迭代刷新；S12 末值消费——asm 槽 0x196..0x19f）
	var ok21, ok22, ok31 bool
	for { // —— S8 10ms 轮询（0xe051c4-0xe053e5）——
		time.Sleep(10 * time.Millisecond)     // 0xe051c4
		_, ok20 := dispatchMap.Load("2-0")    // 0xe051e4（0x1af3f30）
		_, ok21Tmp := dispatchMap.Load("2-1") // 0xe05228（0x1af3ea0）
		_, ok22Tmp := dispatchMap.Load("2-2") // 0xe05228 区（0x1af3eb0）
		_, ok30 := dispatchMap.Load("3-0")    // 0xe0526a 区（0x1af3ed0）
		_, ok31Tmp := dispatchMap.Load("3-1") // 0x1af3ef0
		_, ok34 := dispatchMap.Load("3-4")    // 0x1af3ee0
		_, ok33 := dispatchMap.Load("3-3")    // 0x1af3ec0
		_, ok32 := dispatchMap.Load("3-2")    // 0x1af3f00
		_, ok40 := dispatchMap.Load("4-0")    // 0x1af3f10
		ok21, ok22, ok31 = ok21Tmp, ok22Tmp, ok31Tmp
		// 错误短路：2-0/3-0/4-0 任一置位 → errorInfo 信封（0xe05301-0xe05322 JNZ 0xe05b51）
		if ok20 || ok30 || ok40 {
			return nil, errorInfo.Error, errorInfo.ErrorCode // 0xe05b51 区
		}
		if !okPreReportOK { // 0xe05328（[0x19e] 门——编译器重载形态，行为面恒真）
			continue
		}
		if ok21 { // 2-1 → S12 向量白答案（0xe05344 JNZ 0xe05971）
			break
		}
		if !ok22 { // 0xe05363 JZ → 续轮询
			continue
		}
		if ok31 { // 2-2 && 3-1 → S12 敏感白答案（0xe05371 JNZ 0xe05985）
			break
		}
		if ok34 { // —— S9 敏感问题拒绝路（0xe05399 JNZ 0xe05414）——
			cCopy.Set("reply_rst_source", "RiskQuestionReject") // 0xe0543a（键 16B@0x10fe758；值 hdr 0x1af3f60）
			go func() {                                         // FUNC-0xe05de0 func6（21 指令 streamServerRun 包装模板）
				defer func() { // func6.1（0xe2a260，静态 funcval 0x19c0a10）
					if r := recover(); r != nil {
						logger.S().Error("panic recover. err:", r, string(debug.Stack()))
					}
				}()
				s.streamServerRun(cReq) // 0xe05de0 body 单调用 0xe06ec0
			}()
			s.doProcessSensitiveInputReject(cCopy, streamId, paramCopy, *whiteAnswerSensitive) // 0xe05520（0xe00e00；rstContent=*whiteAnswerSensitive 头注勘误）
			return nil, nil, 0                                                                 // 0xe05525-0xe0553c 零值信封
		}
		// 2-2 && !3-4 && !3-1
		if ok33 { // —— S10 模型生成路（selectnbrecv 0xe053c7 非阻塞）——
			select {
			case <-replySig: // 0xe053cc TEST AL JNZ 0xe0553d
				cCopy.Set("reply_rst_source", "ModelGenerate") // 0xe05563（值 hdr 0x1af3f70）
				go func() {                                    // FUNC-0xe05d80 func7（21 指令模板）
					defer func() { // func7.1（0xe2a380，静态 funcval 0x19c0a18）
						if r := recover(); r != nil {
							logger.S().Error("panic recover. err:", r, string(debug.Stack()))
						}
					}()
					s.streamServerRun(cReq)
				}()
				s.processMain(cCopy, paramCopy, replySig, replyChan, streamId) // 0xe0564a（0xe07040）
				return nil, nil, 0                                             // 零值信封
			default: // miss → 续轮询（0xe053d4 [0x19e] → 0xe051c4）
			}
			continue
		}
		if ok32 { // —— S11 安全模型路（0xe05408 JMP 0xe05667；2-2 && !3-4 && !3-3 && 3-2）——
			tmpErrSafeModel := new(error)               // 0xe05667（0xfa6920）
			tmpErrCodeSafeModel := new(int)             // 0xe0567f（0xf3a640）
			replySigSafeError := make(chan struct{}, 1) // 0xe056a0（0xf3d400，1）
			go func() {                                 // FUNC-0xe05c20 func8（63 指令，safe_model worker）
				defer func() { // func8.1（0xe2a4a0，静态 funcval 0x19c0a20）
					if r := recover(); r != nil {
						logger.S().Error("panic recover. err:", r, string(debug.Stack()))
					}
				}()
				err, errCode := s.processModelGenerate(cCopy, dispatchMap, paramCopy, replySigSafe, replyChanSafe) // 0xe05ce0（0xe034e0）
				*tmpErrSafeModel = err                                                                             // 0xe05ce5-0xe05d09
				*tmpErrCodeSafeModel = errCode                                                                     // 0xe05d0d-0xe05d15
				if err != nil {                                                                                    // 0xe05d18（CMP [tmpErr],0）
					replySigSafeError <- struct{}{} // 0xe05d2e chansend1（勘误见头注：仅错误路发送）
				}
			}()
			select { // 0xe05804 selectgo（scase0=replySigSafeError/scase1=replySigSafe）
			case <-replySigSafeError: // 0xe05809 TEST RAX JZ 0xe05947 → 错误信封直返
				return nil, *tmpErrSafeModel, *tmpErrCodeSafeModel // 0xe05947-0xe05970
			case <-replySigSafe: // → RiskQuestionSafeModel 路
				cCopy.Set("reply_rst_source", "RiskQuestionSafeModel") // 0xe05838（值 hdr 0x1af3f80）
				go func() {                                            // FUNC-0xe05bc0 func9（21 指令模板）
					defer func() { // func9.1（0xe2a5c0，静态 funcval 0x19c0a28）
						if r := recover(); r != nil {
							logger.S().Error("panic recover. err:", r, string(debug.Stack()))
						}
					}()
					s.streamServerRun(cReq)
				}()
				s.processMain(cCopy, paramCopy, replySigSafe, replyChanSafe, streamId) // 0xe0592a（Safe 通道）
				return nil, nil, 0
			}
		}
	}
	// —— S12 白答案收尾（0xe05971-0xe05b4f）——
	tmpWhiteAnswer := ""
	if ok21 { // 0xe05987（R8B=[0x196] 门）→ VectorWhiteAnswer
		cCopy.Set("reply_rst_source", "VectorWhiteAnswer") // 0xe059c1（值 hdr 0x1af3f40）
		tmpWhiteAnswer = *whiteAnswerVector                // 0xe059c6-0xe059d1
	}
	if ok22 && ok31 { // 0xe05a00-0xe05a0a（三门与）→ RiskQuestionWhiteAnswer 覆写
		cCopy.Set("reply_rst_source", "RiskQuestionWhiteAnswer") // 0xe05a32（值 hdr 0x1af3f50）
		tmpWhiteAnswer = *whiteAnswerSensitive                   // 0xe05a37-0xe05a42
	}
	go func() { // FUNC-0xe05e40 func5（21 指令模板；白答案收尾路 SSE 泵）
		defer func() { // func5.1（0xe2a140，静态 funcval 0x19c0a08）
			if r := recover(); r != nil {
				logger.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		s.streamServerRun(cReq)
	}()
	s.doProcessWhiteAnswer(cCopy, streamId, paramCopy, tmpWhiteAnswer) // 0xe05b34（0xdffe60）
	return nil, nil, 0                                                 // 0xe05b39-0xe05b4f 零值信封
}
