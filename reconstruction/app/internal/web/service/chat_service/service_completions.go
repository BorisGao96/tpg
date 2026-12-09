// Reconstruction of app/internal/web/service/chat_service — service_completions.go 基元族
// — MOD-033（P07-B40 实施轮，94 函数波次第一波：10 函数源码重建）。
//
// 语义依据（P06-B13 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xdf5440, FUNC-0xdf8b60, FUNC-0xdf8d40, FUNC-0xe06b60,
//	FUNC-0xe06ec0, FUNC-0xe18fe0, FUNC-0xe19080, FUNC-0xe19120, FUNC-0xe191c0,
//	FUNC-0xe25480/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//	+ analysis/disassembly/goresym_app_full.json + original/app ELF 直读复核
//	（常量/errno/键串逐个 objdump/readdr 直读，坐标见注记）。
//
// 函数序（DWARF decl_line 序，与原源文件布局一致）：contentAuditEnabledForContext:154 /
// getStreamId:622 / setStreamParams:633 / streamInit:1688 / streamServerRun:1708 /
// getErrorEventDataFromErrCode:3301 / getTraceFieldData:3309 / getTraceFieldDataInt:3321 /
// ParseEndpoint:3332 / getCompletionTokens:4423。
//
// 与 middleware 同族分叉点独立裁定（非模板转抄）：getTraceFieldData/Int 与 B12 组
// 0xe5b6a0 同构镜像但包属不同、互不引用；setStreamParams 与 ParamValidate 族无同名函数。
//
// 报告面勘误（本批独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xe25480 报告伪代码 `resp.<code 字段@+24> != 0`（上报失败判定）——asm/ABI
//     双证为 err != nil：ReportUse 返回 (ReportUseResponse 24B=3 词, error, int) 寄存器
//     返回 RAX/RBX/RCX+RDI/RSI+R8（ReportUse 自身返回段 0xd20ea5-0xd20ebc 三寄存器装载
//     +XOR EDI/ESI/R8 直证），getCompletionTokens 侧 TEST RDI,RDI @0xe257c6 判 err.tab；
//     asm 全文无 resp.Errno（RAX）判定。
//   - FUNC-0xe25480 报告伪代码 With("request_param", string(b))——asm 0xe25865 convTslice
//     +0xe2586a 装箱 []uint8 类型 0xf293e0 直证：实参为 []byte 原值非 string 转换。
//   - FUNC-0xe25480 报告未决 1/2 随轮落定：双 string 形参名 model/message（DWARF
//     FUNC-0xe25480 原型直证）；ReportUseParam 字段配对表（asm 0xe25723-0xe2575f 逐槽）：
//     Pid=AdmPreReportUsePidInt / UseTokensReq=getTraceFieldDataInt("prompt_tokens") /
//     UseTokensRep=tokenNum / PromptCacheHitTokens=PromptCacheHitTokensInt / Images=零值
//     （asm 零写） / IP=IpString。
//   - FUNC-0xdf8b60 报告未决 1 随轮落定：uuid 文本化 = uuid.UUID.String()（36 字符连字
//     格式；encodeHex 0xdf2700 为 String() 内联体的被调、dst=36 与 uuid.go encodeHex
//     语义一致）。
//   - FUNC-0xdf4ca0 装配表勘误见 service.go 头注（14 仓库 New 构造器 DWARF 直证）。
//
// 前置声明面（受控占位，如实标注）：getCompletionTraceLogData（FUNC-0xe19380，15232B，
// service_completions.go:3363）属后续波次——本波唯一直呼方=streamInit 双镜像失败块
// 0xe06cc8/0xe06e35 各一处（全二进制 55 个 E8 位点，其余调用方属后续波次函数——R5J
// 复核勘误：初版"唯一直呼"措辞仅在本波范围成立），本波以零值前向声明收口编译面
// （签名 = DWARF 原型 (s, c) string；实现批以报告为准全量重建，本面非其最终语义）。
//
// §12 注记：本文件不含凭据/内网地址；错误码/键串/日志文案全量 ELF 直读入源。
package chat_service

import (
	"encoding/json"
	"net"
	"net/http"
	"net/textproto"
	"net/url"
	"strconv"
	"strings"
	"time"

	"github.com/google/uuid" // DEP-026 v1.6.0（buildinfo 在册版本；NewUUID/encodeHex 0xdf2a40/0xdf2700 直证）
	"github.com/pkg/errors"  // DEP-039 v0.9.1（Wrap 0xa57240 直证）

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/service/chat_service/entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/md5"
)

// getCompletionTraceLogData — 受控前置声明（FUNC-0xe19380，后续波次重建；见头注）。
// streamInit 失败路径 0xe06e35 唯一直呼；签名 = DWARF 原型 (s, c) 单返回 string
// （15232B，decl_line 3363）。
func (s *service) getCompletionTraceLogData(c gin_core.Context) string {
	return "" // TODO(P07-B4x)：以 FUNC-0xe19380 报告全量重建替换本零值前向声明
}

// Reconstruction of FUNC-0xdf5440 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:154。内容审核启用判定（75 指令；内联折叠披露——R5J 复核：
// DWARF 直证原源码为双函数——本函数外层 decl_line 154 + 内层 contentAuditEnabled
// （abstract DIE 0x316882，DW_AT_inline=1，decl_line 158，唯一内联副本于本函数
// call_line 155），按 B38 内联助手先例折叠为单函数落码，行为逐坐标等价）：
// contentFilter 显式关闭 → false；ContextKeyInfo 缺失（无 key 信息）→ true 缺省开启；
// 否则扫描 KeyInfoData.BasicAuthorizations 白名单，恰含 "content_audit"（13B）→ true，
// 否则 false。
func contentAuditEnabledForContext(c gin_core.Context, contentFilter bool) bool {
	keyInfo := adm_manage_api_repo.ContextKeyInfo(c) // 0xdf5471 CALL 0x00d1e680（DB 直呼）
	if !contentFilter {                              // 0xdf5476-0xdf5482 TEST CL → JZ false
		return false // 0xdf54fc XOR EAX
	}
	if keyInfo == nil { // 0xdf5484 TEST RAX → JZ true（无 KeyInfo 缺省开启）
		return true // 0xdf54f5 MOV EAX,0x1
	}
	for _, item := range keyInfo.Data.BasicAuthorizations { // 副本 [RSP+0x90]（0x4746ec 48B duffcopy @0xdf54aa/0xdf54ca）+ BasicAuthorizations@+0x48；循环体 0xdf5507-0xdf5554
		if len(item) == 13 && item == "content_audit" { // len 门 CMP [RDX+8],0xd @0xdf5513；memequal 0x407780 @0xdf5533（"content_audit" 13B @0x10fb3c3 ELF 直读）
			return true // 0xdf554d
		}
	}
	return false // 0xdf5554 白名单耗尽
}

// Reconstruction of FUNC-0xdf8b60 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:622。流式会话 ID 生成（93 指令）：uuid.NewUUID（v1 时间戳 UUID，
// DEP-026）→ 36 字符连字文本（String() 内联体：dst [36]byte + encodeHex 0xdf2700——报告
// 未决 1 随轮落定）→ md5.Encrypt（go-lego DEP-082，FUNC-0xdf4940；接收者为零值局部、
// Encrypt 体不读接收者状态）→ (streamId, nil, 0)。失败路径（asm 0xdf8ba9-0xdf8c86）：
// log.Error("completion streamId uuid generate error:", err.Error())（双参；日志串 40B
// @0x111fd3f 头 0x1af3e20 ELF 直读）+ errors.Wrap("completion streamId uuid generate
// error"，39B @0x111e941) + 0x277e=10110。
func (s *service) getStreamId(c gin_core.Context) (string, error, int) {
	uid, err := uuid.NewUUID() // 0xdf8b8a CALL 0x00df2a40（err RAX 判 0xdf8ba0）
	if err != nil {            // 0xdf8ba3 JNZ 错误路径
		log.Error(c, "completion streamId uuid generate error:", err.Error())         // args[0]=静态串头 0x1af3e20（40B 含尾冒号）；args[1]=err.Error()（fun[0] 间接 0xdf8bbd）
		return "", errors.Wrap(err, "completion streamId uuid generate error"), 10110 // Wrap 0xa57240 @0xdf8c70（msg 39B @0x111e941）；0x277e @0xdf8c7b
	}
	var hasher md5.Md5                       // 接收者零值局部 [RSP+0x28]（0xdf8ce4 LEA；Encrypt 体不读接收者——0xdf4940 全文直证）
	streamId := hasher.Encrypt(uid.String()) // String() 内联（encodeHex 0xdf2700 dst 36 @0xdf8cc5 + slicebytetostring 0x459800 @0xdf8cd9）→ Encrypt 0xdf4940 @0xdf8ce9
	return streamId, nil, 0                  // 0xdf8cee-0xdf8cf4：RCX/RDI/RSI 全零
}

// Reconstruction of FUNC-0xdf8d40 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:633。流式参数注入（157 指令）：取当前请求 query → url.ParseQuery
// → 以 "stream"=streamId 覆写 → Encode 回写 req.URL.RawQuery；失败路径 log.Error
// （"completion parse query error:" 29B @0x110fdef 头 0x1af3e30）+ errors.Wrap
// （28B @0x110e793）+ 0x277f=10111。string 返回恒空（asm 返回点 RAX/RBX 全零——报告面
// 推断随轮证实）。
func (s *service) setStreamParams(c gin_core.Context, streamId string) (string, error, int) {
	req := c.Request()                              // fun[37]@0x140 间接 0xdf8d87（[RBX+0x140]）
	params, err := url.ParseQuery(req.URL.RawQuery) // make(url.Values) 内联 makemap_small（duffzero 0x474334 + fastrand 0x45a600）+ parseQuery 0x58df80 @0xdf8e00（Ghidra 符号形态）
	if err != nil {                                 // 0xdf8e05 TEST RAX
		log.Error(c, "completion parse query error:", err.Error())         // Error() fun[0] 间接 0xdf8e20；串头 0x1af3e30→29B（含尾冒号）
		return "", errors.Wrap(err, "completion parse query error"), 10111 // Wrap @0xdf8eca（28B @0x110e793）；0x277f @0xdf8ed5
	}
	params["stream"] = []string{streamId} // mapassign_faststr 0x417e60 @0xdf8f43（"stream" 6B @0x10efff2；[1]string 0xf4d800 newobject @0xdf8eef）
	req.URL.RawQuery = params.Encode()    // Encode 0x58e200 @0xdf8fa3 → RawQuery 双字写 @0xdf8fb1/0xdf8fd0（[URL+0x60/0x68]）
	return "", nil, 0                     // 0xdf8fd4-0xdf8fdd：全零
}

// Reconstruction of FUNC-0xe06b60 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:1688。流式会话初始化（169 指令；doProcessQuestionStream 0xe048e0
// DB 唯一入边）：getStreamId → setStreamParams 双失败门同构出口——c.Set("status",
// FormatInt(errCode))（键 6B @0x10efff8）+ c.Set("http_code", 500)（int eface 0xf3a640；
// 500 静态装箱 @0x1af1148 ELF 直读）+ c.Set("reply_rst",
// string(getErrorEventDataFromErrCode(errCode)))（键 9B @0x10f6947）+
// log.NewLogger(c).Info(s.getCompletionTraceLogData())（0xe19380，前置声明面）→
// ("", err, errCode)。成功路径 (streamId, nil, 0)。
func (s *service) streamInit(c gin_core.Context) (string, error, int) {
	streamId, err, errCode := s.getStreamId(c) // 0xe06b87 CALL 0x00df8b60；0xe06b8c TEST RCX
	if err != nil {                            // 0xe06b8f JNZ fail
		s.streamInitFail(c, errCode, err) // asm 镜像块 0xe06d34-0xe06e40（与 setStreamParams 失败块同构）
		return "", err, errCode           // 0xe06e6d-0xe06e7b：RAX/RBX 零 + err/errCode 回传
	}
	_, err, errCode = s.setStreamParams(c, streamId) // 0xe06bba CALL 0x00df8d40；0xe06bc0 TEST RCX（string 返回恒空弃）
	if err != nil {                                  // 0xe06bc3 JNZ fail
		s.streamInitFail(c, errCode, err)
		return "", err, errCode
	}
	return streamId, nil, 0 // 0xe06d1e-0xe06d33
}

// streamInitFail — streamInit 双失败路径共享出口（asm 两镜像块 0xe06bd8-0xe06e40 /
// 0xe06d46-0xe06e40 逐指令同构——源码级折叠为单函数，Go 编译器以同一机器块两入口
// 对应；行为逐坐标等价）。Set 全走 Context fun[43]@0x170（ART-P06-094 slot43）。
func (s *service) streamInitFail(c gin_core.Context, errCode int, err error) {
	c.Set("status", strconv.FormatInt(int64(errCode), 10))            // FormatInt 0x48d160 @0xe06d4b（rax=errCode ebx=10）
	c.Set("http_code", 500)                                           // int eface{0xf3a640, &rodata 500 @0x1af1148} @0xe06da2-0xe06db5
	c.Set("reply_rst", string(getErrorEventDataFromErrCode(errCode))) // 0xe18fe0 @0xe06dc0 + slicebytetostring 0x459800 @0xe06dcd
	log.NewLogger(c).Info(s.getCompletionTraceLogData(c))             // NewLogger 0xd1b960 @0xe06e16；getCompletionTraceLogData 0xe19380 @0xe06e35（前置声明面）；Info 0xad4940 @0xe06e68
}

// Reconstruction of FUNC-0xe06ec0 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:1708。SSE 会话运行（80 指令；C 组 4 个 96B goroutine 包装
// 0xe05bc0/0xe05d80/0xe05de0/0xe05e40 `go s.streamServerRun(c)` 形态入边）：响应头
// X-Accel-Buffering=no 显式禁用反代缓冲（Canonical 0x741300 @0xe06f08；"no" 2B
// @0x10e9162；mapassign 0x417e60 @0xe06f52）→ c.Request() → convI2I http.ResponseWriter
// （0x40fe80 @0xe06fde；第二次 c.ResponseWriter() 调用 0xe06fa0——源码双表达式直证）→
// s.es.ServeHTTP（r3labs/sse MOD-038 交付面 0xd2f980 @0xe06ff7）。
func (s *service) streamServerRun(c gin_core.Context) {
	h := c.ResponseWriter().Header()                                          // fun[42]@0x168 0xe06ee1 + fun[2]@0x28 0xe06ef4（Header）
	h[textproto.CanonicalMIMEHeaderKey("X-Accel-Buffering")] = []string{"no"} // Canonical @0xe06f08（17B @0x10ffc2c）；mapassign @0xe06f52
	req := c.Request()                                                        // fun[37]@0x140 @0xe06fbd
	s.es.ServeHTTP(http.ResponseWriter(c.ResponseWriter()), req)              // 第二次 fun[42] @0xe06fa0 + convI2I @0xe06fde + ServeHTTP 0xd2f980 @0xe06ff7（实参序：ResponseWriter→Request，左到右）
}

// Reconstruction of FUNC-0xe18fe0 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:3301。错误码 → reply_rst JSON（30 指令；DB 13 直呼方 43 个 E8
// 调用点——objdump 全量解码实测，报告面 38 为 P06-B13 冻结面列举失真、R5J 复核勘误随轮
// 纠正；多出位点=processModelGenerate×3/CompletionsEvaluate×2/CompletionsEval×2/
// processSensitiveInput×1/doProcessQuestionForEvaluate.func1×3/doProcessQuestionForEval.func1×2）：
// codeText[errCode] 经 code.Text（全量内联访问器，DWARF 0x3169d7 abstract、call_line 3304
// 内联副本直证）缺键空串 → entity.ReplyResponse{Code, Message}（rtype 0xfee880 与
// entity.ReplyResponse 同一描述符）→ json.Marshal。
func getErrorEventDataFromErrCode(errCode int) []byte {
	rst := entity.ReplyResponse{ // 栈 [RSP+0x18..0x30]：Code=errCode @0xe18ffd + Message=code.Text @0xe19018-0xe19024
		Code:    errCode,
		Message: code.Text(errCode), // mapaccess1_fast64 0x416540 @0xe19013（hmap 0x2262398；内联展开形态）
	}
	b, _ := json.Marshal(rst) // convT 0x40fac0 @0xe19035 + Marshal 0x521c60 @0xe19044（err 丢弃——报告面一致）
	return b
}

// Reconstruction of FUNC-0xe19080 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:3309。trace 字符串字段读取（41 指令；与 B12 组 middleware
// 0xe5b6a0 同构镜像、包属不同互不引用——分叉点独立裁定）。Get itab fun[12]@0x78
// （ART-P06-094 slot12）→ string 判型（0xf3a4c0）。
func getTraceFieldData(c gin_core.Context, field string) string {
	v, ok := c.Get(field) // fun[12] 间接 @0xe190aa
	if !ok {              // 0xe190ac TEST CL
		return "" // 0xe190cb-0xe190cd
	}
	if s, ok := v.(string); ok { // CMP tab,0xf3a4c0 @0xe190b7
		return s // @0xe190bc-0xe190c3
	}
	return "" // @0xe190c5
}

// Reconstruction of FUNC-0xe19120 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:3321。trace 整数字段读取（39 指令；同构镜像裁定同上）。
// int 判型（0xf3a640，E1 实读 size8/ptr0）。
func getTraceFieldDataInt(c gin_core.Context, field string) int {
	v, ok := c.Get(field) // fun[12] 间接 @0xe1914a
	if !ok {              // 0xe1914c TEST CL
		return 0 // 0xe19166
	}
	if i, ok := v.(int); ok { // CMP tab,0xf3a640 @0xe19157
		return i // @0xe1915c
	}
	return 0 // @0xe19162
}

// Reconstruction of FUNC-0xe191c0 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:3332。端点解析（114 指令；自递归补 :80 直证 @0xe19270）：url.Parse
// 成功且 Host 非空则取 Host → net.SplitHostPort → 错误文案含 "missing port"（12B
// @0x10fa395）则补 ":80"（3B @0x10e9ae4）递归 → ParseIP 直连命中 → LookupIP DNS 首地址
// → IP.String。任何解析失败返回 ("","")。
func ParseEndpoint(endpoint string) (string, string) {
	if u, err := url.Parse(endpoint); err == nil && u.Host != "" { // 0xe191e2 CALL 0x58b6c0；Host@+0x28/+0x30 判 0xe191fe-0xe1920b
		endpoint = u.Host // 0xe19207
	}
	host, port, err := net.SplitHostPort(endpoint) // 0xe1922a CALL 0x571620
	if err != nil {                                // 0xe1922f TEST RSI
		if !strings.Contains(err.Error(), "missing port") { // err.Error() fun[0] 0xe1923b + Index 0x515200 @0xe19249（12B @0x10fa395）
			return "", "" // 0xe1927b-0xe1928a
		}
		return ParseEndpoint(endpoint + ":80") // concatstring2 0x459480 @0xe1926b（":80" 3B @0x10e9ae4）+ 自递归 0xe19270
	}
	if net.ParseIP(host) != nil { // 0xe192a0 CALL 0x56e940
		return host, port // 0xe19328-0xe19341
	}
	ips, err := net.LookupIP(host)   // 0xe192d4 CALL 0x573c60；err 判 RDI 0xe192d9
	if err != nil || len(ips) == 0 { // 0xe192dc JNZ / 0xe192e0 TEST RBX
		return "", "" // 0xe19318-0xe19327
	}
	return ips[0].String(), port // IP.String 0x56d780 @0xe19303
}

// Reconstruction of FUNC-0xe25480 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// service_completions.go:4423。token 结算（220 指令；DB 10 直呼 15 调用点）：
// CompletionTokensInt 上下文读取（<1 走 soModelTokenize.GetResult tokenize 兜底，else
// 二次读取——asm 0xe254e0/0xe254fa 双调用直证）→ completion_tokens/total_tokens/report_cost
// 三键落上下文 → ReportUse 用量上报（fun[6]@0x48；失败经 err != nil 判定——头注勘误 1）
// → 返回结算值。
func (s *service) getCompletionTokens(c gin_core.Context, model string, message string) int {
	tokenNum := intid.CompletionTokensInt(c) // 0xe254e0 CALL 0x00d1a8e0（0xe254d5 寄存器腾挪）
	if tokenNum < 1 {                        // 0xe254e5 TEST/JLE
		tokenNum, _, _ = s.soModelTokenize.GetResult(c, model, message) // fun[0]@0x18 间接 0xe2554c（itab [s+0x88]/data [s+0x90]；err/errCode 丢弃）
	} else {
		tokenNum = intid.CompletionTokensInt(c) // 0xe254ea-0xe254fa 二次调用（asm 直证）
	}
	c.Set("completion_tokens", tokenNum)                        // fun[43] @0xe25586（键 17B @0x10ff599；convT64 @0xe25554）
	prompt := getTraceFieldDataInt(c, "prompt_tokens")          // 0xe19120 @0xe255a4（键 13B @0x10faed6）
	c.Set("total_tokens", prompt+tokenNum)                      // LEA ADD @0xe255ae；键 12B @0x10f9d71
	log.NewLogger(c).Info("get completion tokenize:", tokenNum) // NewLogger 0xd1b960 @0xe255f5；zap Info 0xad4940 @0xe2566b（前缀 24B @0x1108f84 头 0x1af40d0；int 装箱 0xf3a640）
	start := time.Now()                                         // 0x4d8300 @0xe25670（report_cost 基准）
	reportUseParams := adm_manage_api_entity.ReportUseParam{    // 栈装配 [RSP+0xd8..0x110] @0xe25723-0xe2575f（头注勘误 3 字段配对表）
		Pid:                  intid.AdmPreReportUsePidInt(c),           // 0xd1a9a0 @0xe256a0
		UseTokensReq:         getTraceFieldDataInt(c, "prompt_tokens"), // 0xe19120 @0xe256c6（第二次独立调用）
		UseTokensRep:         tokenNum,                                 // [RSP+0x50]
		PromptCacheHitTokens: intid.PromptCacheHitTokensInt(c),         // 0xd1a5e0 @0xe256e0
		IP:                   intid.IpString(c),                        // 0xd177e0 @0xe256fa（Images 零值不写——asm 零写直证）
	}
	_, err, _ := s.admManageApi.ReportUse(c, reportUseParams) // fun[6]@0x48 间接 0xe257c4（itab [s+0x78]/data [s+0x80]；param 56B 值传栈 [RSP+0x00..0x38]；resp 以空标识丢弃（DWARF 无 resp 局部——blank 面）、err 判定见头注勘误 1）
	if err != nil {                                           // TEST RDI,RDI @0xe257c6
		tmpReportParamJson, _ := json.Marshal(reportUseParams)                                // convT 0x40fac0 @0xe257e0（rtype 0x1068520）+ Marshal 0x521c60 @0xe257ef
		log.NewLogger(c).With("request_param", tmpReportParamJson).Info("ReportUse fallback") // With 0xad47c0 @0xe25899（"request_param" 13B @0x10fb3d0 头 0x1af3e60；[]byte 装箱 0xf293e0——头注勘误 2）+ Info @0xe258d5（"ReportUse fallback" 18B @0x110100b 头 0x1af40e0）
	}
	c.Set("report_cost", int64(time.Since(start).Milliseconds())) // time.Since 内联（call_line 4446）+ Sub 0x4d7c40 @0xe258f7 + 魔除 1e6；int64 装箱 0xf3a700（键 11B @0x10f92cd）
	return tokenNum                                               // [RSP+0x50] @0xe25957
}
