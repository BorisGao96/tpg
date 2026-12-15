// Reconstruction of app/internal/router/middleware — 五链 func1 中间件体真实现
// （B42 二次外审整改轮 w42c：既有 middleware.go 五 getter 构造面零语义改动，
// func1 体自本文件承载。逐函数依据 analysis/function_reports/ 五件套 asm-first：
//
//	InitParam.func1      FUNC-0xea1740（2560B 槽位）
//	Whitelist.func1      FUNC-0xe9e800（4000B）
//	FreqLimit.func1      FUNC-0xe443a0（928B）
//	ModelRedirect.func1  FUNC-0xe5d2e0（928B）
//	ParamValidate.func1  FUNC-0xe5ed00（928B）
//
// 直呼依赖同包落码（各函数报告 asm-first）：
//
//	checkApikeyLimit FUNC-0xe45320 / checkParam FUNC-0xe5f600 / checkParamRange
//	FUNC-0xe64ce0 / checkFunctionParamExist FUNC-0xe65820 / freqLimitFunc
//	FUNC-0xe46680 / doModelRedirect FUNC-0xe5d680 / getModelRedirect FUNC-0xe5e960 /
//	resolveAppMetadata FUNC-0xe44160 / getPromptTokens FUNC-0xe64460 /
//	getMultiModalText FUNC-0xe646c0 / trimMessagesImgBase64 FUNC-0xe449e0 /
//	getCompletionTraceLogData FUNC-0xe592a0 / getTraceFieldData FUNC-0xe5b6a0 /
//	getTraceFieldDataInt FUNC-0xe5b740。
//
// 受控披露（不可考面，落码语义等价并逐条标注）：
//
//	1.（w42d 勘误消除）w42c 曾披露「freq_limit_new 开关与 cnf 模型覆盖表字段名不可考」——
//	   经主仓 ELF 复核已追实并落码：开关真实来源=configs.ConfigExtCnfFile.ModuleSkipConfig
//	   （offset 176=0xb0→[RSP+0x680]，map[string]bool 型 0xf8c4a0 与 ModelUseProxy 共享类型，
//	   键 "freq_limit_new" 14B@0x10fbd6f，0xe45cc4 mapaccess1_faststr 缺键=false；GetCnf err
//	   分支 0xe45ca5 XOR EDX,EDX=false；P06 FUNC-0xe45320 报告伪代码 MapStrBool 为字段名
//	   误记，勘误随本轮登记）。模型覆盖表真实来源=keyInfo.Data.RateLimit（GetKeyInfo 栈返回
//	   结构 [RSP+0x4f0]=KeyInfoResponse+0x30=Data+0x10，元素 32B 与 KeyInfoRateLimit
//	   Model/Rpm/Tpm 字段表吻合，0xe45d41-0xe45e13 步长 0x20 memequal 逐元素比 p2.Model），
//	   非 cnf 字段——w42c「恒取缺省 rpm/tpm」落码一并消除。
//	2. freqLimitFunc 的 ZIncrBy member 串（FUNC-0xe46680 报告未决 1，置信 B）——以 model
//	   承载（按 key+model 分桶计数语义）。
//	3. checkParam 模型白名单字段——asm 裁决=Data.RateLimit（0xe5fc08/0xe5fc5c/0xe5fc7c；
//	   S-20261214-009 erratum 修复：首版取 BasicAuthorizations 系报告面「语义同位」臆测，
//	   wave2 简报 §6 披露后随整改轮翻正；测试面 keyInfoJSON 同步重锚防同错互证假绿）。
//	4. checkParamRange 六项范围上下界取 SuperParams.From/To（FUNC-0xe64ce0 报告置信 B：
//	   min/max 数值语义=实体默认表；From/To 为实体内唯一下界/上界形态字段对）。
//	5. GetFreqInfo Data 命中时限值覆盖的文案/限值二次覆盖细节（FUNC-0xe45320 报告置信 B：
//	   CMOV 区）——落文案覆盖（ResponseStr），限值保留默认 30/32（freqLimitFunc 内不消费，
//	   报告未决 3）。
//
// zap (*SugaredLogger).log（0xad58c0）为非导出方法，源级经 .Info 表达（chat_service
// 先例同形）。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"strconv"
	"strings"
	"time"
	"unicode/utf8"

	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"
	"app/internal/web/service/chat_service/entity"

	"github.com/google/uuid"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

const contentTypeJSON = "application/json; charset=utf-8"

// notStreamErrRes — OpenaiNotStreamErrorResponse 组装（FUNC-0xe443a0 报告信封形态；
// 类型字 0xfc75a0/32B）。
func notStreamErrRes(errCode int, msg string) openai_model_entity.OpenaiNotStreamErrorResponse {
	return openai_model_entity.OpenaiNotStreamErrorResponse{Error: openai_model_entity.OpenaiNotStreamError{
		Code: strconv.FormatInt(int64(errCode), 10), Message: msg,
	}}
}

// writeJSONContentType — 拒绝路径 Content-Type 信封（CanonicalMIMEHeaderKey 内联语义，
// 0xe444e5 段 map 直写形态）。
func writeJSONContentType(c gin_core.Context) {
	c.ResponseWriter().Header()["Content-Type"] = []string{contentTypeJSON}
}

// ---------------------------------------------------------------------------
// InitParam.func1 — FUNC-0xea1740（P05 链位1：请求参数初始化，静态 funcval 无捕获）
// ---------------------------------------------------------------------------

// initParamHandler — FUNC-0xea1740 体（middle_init_param.go:26；450 指令伪源码全量，
// Set 键矩阵 10 键报告直证）。无捕获：全函数不使用 m。
func initParamHandler(c gin_core.Context) {
	h := c.Header()
	requestId := h.Get("X-Request-ID") // 12B@0x10f9d7d
	if requestId == "" {
		requestId = h.Get("TRACE-ID") // 8B@0x10f5697
		if requestId == "" {
			u, _ := uuid.NewUUID() // 0xdf2a40@0xea17c5
			requestId = u.String()
		}
	}
	req := c.Request()
	realIp := h.Get("X-Real-IP")
	clientIp := c.ClientIP() // slot5@+0x40
	ip := realIp
	if ip == "" {
		ip = clientIp
	}
	reqH := req.Header
	reqH.Set("X-Real-IP", ip) // 0xea1789 段
	reqH.Set("X-Request-ID", requestId)
	c.Set("ip", ip)                     // 键 2B
	c.Set("request_id", requestId)      // 键 10B
	c.Set("created", time.Now().Unix()) // 0x4d8300 内联历法换算
	c.Set("init_time", time.Now())      // time.Time 整体 eface
	c.Set("path", req.URL.String())     // url.URL.String 0x58cdc0
	apiKey := h.Get("Authorization")
	if len(apiKey) >= 7 && apiKey[:7] == "Bearer " { // memequal "Bearer " 0xea2110 helper 块
		apiKey = apiKey[7:]
	}
	c.Set("api-key", apiKey)                        // 键 7B
	c.Set("aisg-api-key", h.Get("x-aisg-api-key"))  // 14B 键 12B
	if v := h.Get("360GPT-Organization"); v != "" { // 19B
		if n, err := strconv.Atoi(v); err == nil { // Atoi 0x488980；360GPT 先
			c.Set("org", n) // 键 3B@0x10e9967
		}
	}
	if v := h.Get("OpenAI-Organization"); v != "" { // 19B；OpenAI 后（覆盖）
		if n, err := strconv.Atoi(v); err == nil {
			c.Set("org", n)
		}
	}
	if v := h.Get("X-Forwarded-For"); v != "" { // 15B
		c.Set("X-Forwarded-For", v)
	}
	cnf, _ := config.GetCnf() // 0xd17160@0xea1ef3；err 分支=零值 cnf（nil-map 回退 0xea1faf-0xea1fc6）
	found := false
	for key := range cnf.JianguanApikey { // mapiterinit 0x4141c0@0xea2005
		if strings.Index(intid.ApiKeyString(c), key) >= 0 { // Index 0x515200@0xea2055；ApiKeyString 0xd1ab20
			found = true // 累计 OR@0xea2085
		}
	}
	c.Set("is_jianguan", found) // 键 11B@0x10f8d2c
	c.Set("is_private", true)   // 常量 true（staticuint64s[1]=0x2212ac8，0xea20fe 实锚）
	// 无 c.Next、无 abort（恒放行初始化器——报告链语义要点）
}

// ---------------------------------------------------------------------------
// Whitelist.func1 — FUNC-0xe9e800（链位2：GetKeyInfo 驱动白名单核验）
// ---------------------------------------------------------------------------

// whitelistBody — FUNC-0xe9e800 体（middle_whitelist.go:18；错误三元组矩阵报告直证）。
func (m *middleware) whitelistBody(c gin_core.Context) {
	aisgApiKey := intid.AisgApiKeyString(c)                           // 0xd1abe0@0xe9e839
	t0 := time.Now()                                                  // 0x4d8300@0xe9e84e
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, aisgApiKey) // fun[0]@+0x18
	c.Set("whitelist_cost", time.Since(t0).Milliseconds())            // slot43@+0x170（0xe9e9c5）
	if err != nil {                                                   // JNZ 0xe9f51f
		writeJSONContentType(c)                                // 0xe9f527-0xe9f538 段
		errRes := notStreamErrRes(errCode, code.Text(errCode)) // FormatInt 0x48d160 + codeText
		getCompletionTraceLogData(c, 500, errCode, errRes)     // 0xd1b960 + 0xe592a0；HTTP 500（0x1f4 实锚 0xe9f752）
		c.AbortWithStatusJSON(500, errRes)                     // slot2@+0x28
		return
	}
	if errCode == 0 { // CMP [0x300],0 JZ 0xe9f48b
		c.Set("org_id", keyInfo.Data.OrgId)                                     // 6B@0x10f2554
		c.Set("is_open_location_suffix", keyInfo.Data.EnableAddLocationPostfix) // 23B@0x1107345（披露 3 语义同位）
		return                                                                  // 放行（无 c.Next——mux 顺序执行续链）
	}
	logger := log.NewLogger(c)                           // 0xd1b960
	xff := c.Request().Header.Get("X-Forwarded-For")     // 15B@0x10fcde3
	logger.Info("invalid api key request", errCode, xff) // zap.log 0xad58c0@0xe9eb00（fmtArgs=3）
	bizCode := 1002                                      // default 0x3ea
	switch errCode {                                     // 0xe9eb05 RCX=[0x300]（cmp 0x7595/0x7597/0x7598=30101/30103/30104；0x7595 空支与 default 同落 0x3ea）
	case 30101: // 0x7595
	case 30103: // 0x7597
		bizCode = 1006 // 0x3ee
	case 30104: // 0x7598
		bizCode = 1004 // 0x3ec
	}
	writeJSONContentType(c)
	errRes := notStreamErrRes(bizCode, code.Text(bizCode))
	getCompletionTraceLogData(c, 401, errCode, errRes)
	c.AbortWithStatusJSON(401, errRes)
}

// ---------------------------------------------------------------------------
// FreqLimit / ModelRedirect / ParamValidate 三 func1 同构骨架
// （FUNC-0xe443a0 报告家族对比表：计时→check→Set(cost)→200 短路→信封→日志→中止）
// ---------------------------------------------------------------------------

// rejectWithEnvelope — 三闭包共有的拒绝尾段（0xe444c5-0xe4470c 段逐坐标）。
func (m *middleware) rejectWithEnvelope(c gin_core.Context, httpCode int, errCode int, reason string) {
	writeJSONContentType(c)
	msg := code.Text(errCode) + ":" + reason // mapaccess1(codeText@0x2262398) + concatstring3
	errRes := notStreamErrRes(errCode, msg)
	logger := log.NewLogger(c)                                       // 0xd1b960
	trace := getCompletionTraceLogData(c, httpCode, errCode, errRes) // 0xe592a0
	logger.Info(trace)                                               // zap.log 0xad58c0
	c.AbortWithStatusJSON(httpCode, errRes)                          // fun[2]@+0x28
}

// freqLimitBody — FUNC-0xe443a0 体（middle_freq_limit.go:29）。
func (m *middleware) freqLimitBody(c gin_core.Context) {
	t0 := time.Now()                                   // 0xe443d6
	httpCode, errCode, reason := m.checkApikeyLimit(c) // 0xe44408 → 0xe45320
	ms := time.Since(t0).Milliseconds()                // 0xe44424/0xe44440；/1e6
	c.Set("freq_limit_cost", ms)                       // 常量 15B@0x10fcdd4；convT64
	if httpCode == 200 {                               // 0xe444a2 CMP 0xc8
		return // 放行（无显式 Next）
	}
	m.rejectWithEnvelope(c, httpCode, errCode, reason)
}

// modelRedirectBody — FUNC-0xe5d2e0 体（middle_model_redirect.go:21；与 e5c020 同构，
// do 核心=0xe5d680、cost 键 "model_redirect_cost" 0x1101f02）。
func (m *middleware) modelRedirectBody(c gin_core.Context) {
	t0 := time.Now()
	httpCode, errCode, reason := m.doModelRedirect(c) // 0xe5d348
	ms := time.Since(t0).Milliseconds()
	c.Set("model_redirect_cost", ms) // LEA 0xe5d3bd；键 0x1101f02
	if httpCode == 200 {             // CMP 0xc8 0xe5d3f2
		return
	}
	m.rejectWithEnvelope(c, httpCode, errCode, reason)
}

// paramValidateBody — FUNC-0xe5ed00 体（middle_param_validate.go:39；与 FreqLimit.func1
// 完全同构，check 依赖=checkParam 0xe5f600，打点键 "param_validate_cost" 19B@0x1101f15）。
func (m *middleware) paramValidateBody(c gin_core.Context) {
	t0 := time.Now()
	httpCode, errCode, reason := m.checkParam(c) // 0xe5ed68 → 0xe5f600
	ms := time.Since(t0).Milliseconds()
	c.Set("param_validate_cost", ms) // fun[43]@+0x170 @0xe5edfb
	if httpCode == 200 {
		return
	}
	m.rejectWithEnvelope(c, httpCode, errCode, reason)
}

// ---------------------------------------------------------------------------
// checkApikeyLimit — FUNC-0xe45320（871 指令伪源码全量）
// ---------------------------------------------------------------------------

// checkApikeyLimit — middle_freq_limit.go:89。披露 1/2/5 见文件头注。
func (m *middleware) checkApikeyLimit(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@+0x140
	var body []byte
	if req.Body != nil { // 0xe45362 CMP [RAX+0x40],0
		body, _ = io.ReadAll(req.Body) // 0xe453ae io.ReadAll
	}
	p1 := &chat_service.CompletionsParam{} // 0xe453cb newobject(0x10c59e0)
	_ = json.Unmarshal(body, p1)           // 0xe45401；错误忽略
	p1.Messages = trimMessagesImgBase64(p1.Messages)
	p1Json, _ := json.Marshal(p1)                  // 0xe4546f
	c.Set("http_req", string(p1Json))              // fun[43]；键 8B@0x10f563f
	req.Body = io.NopCloser(bytes.NewBuffer(body)) // 0xe4554a 二态 nopCloser
	p2 := &chat_service.CompletionsParam{}
	if err := c.ShouldBindJSON(p2); err != nil { // 0xe45633 fun[50]@+0x1a8
		log.Error(c, err.Error(), c.Mid()) // 0xe45738 变长 2 参
		return 400, 1001, "请检查参数类型和必传参数"   // (0x190,0x3e9,0x24@0x11199dc)
	}
	p2Json, _ := json.Marshal(p2) // 0xe4575c 段规范化回写
	req.Body = io.NopCloser(bytes.NewBuffer(p2Json))
	if v, _ := m.cache.Get("license_status"); v != "1" { // fun[6]@+0x48；键 14B@0x10fbd61
		return 403, 1002, "license失效" // (0x193,0x3ea,0xd@0x10faec9)
	}
	c.Set("model", p2.Model)                                         // 5B@0x10eeec2
	c.Set("app", p2.App)                                             // 3B@0x10e9940
	app, externalApp, appName := resolveAppMetadata(m.cache, p2.App) // 0xe459e7 → 0xe44160
	c.Set("app", app)
	if externalApp != "" {
		c.Set("external_app", externalApp) // 12B@0x10f9d59
	}
	if appName != "" {
		c.Set("app_name", appName) // 8B@0x10f5647
	}
	c.Set("location", p2.Location)                                // 8B@0x10f545f
	apiKey := intid.ApiKeyString(c)                               // 0xe45b2e
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]；[m+0x18]
	if err != nil {                                               // 0xe45c33 TEST RAX
		return 500, errCode, code.Text(errCode) // 0xe45d02-0xe45d39
	}
	cnf, cnfErr := config.GetCnf() // 0xe45c57；err 分支=零值 cnf
	freqNew := false
	if cnfErr == nil { // 0xe45ca0 TEST RAX；err→0xe45ca5 XOR EDX,EDX=false
		freqNew = cnf.ModuleSkipConfig["freq_limit_new"] // offset 176=0xb0→[RSP+0x680]；map 0xf8c4a0；mapaccess1_faststr 0xe45cc4 缺键=false
	}
	// 模型覆盖表 = keyInfo.Data.RateLimit（[RSP+0x4f0/0x4f8] slice 头=GetKeyInfo 栈返回
	// KeyInfoResponse+0x30；元素步长 0x20）。顺序扫描、命中改写现值否则保持（0xe45d41
	// 循环头每轮暂存现值、未命中分支回载同值）。
	rpm, tpm := 100, 120000                     // 0xe45cfa EBX=0x64 / 0xe45cf5 ECX=0x1d4c0
	for _, rl := range keyInfo.Data.RateLimit { // 0xe45d41-0xe45e13
		if rl.Model == p2.Model { // 0xe45d66 len 比较 + 0xe45d95 memequal（p2=[RSP+0x378]，Model@+0x0）
			rpm, tpm = rl.Rpm, rl.Tpm // 0xe45d9e 命中分支 [rsi+0x10]/[rsi+0x18]
		}
	}
	xff := req.Header.Get("X-Forwarded-For") // 0xe45e72；键 15B@0x10fcde3
	user := ""
	if p2.User != nil {
		user = *p2.User // 0xe45b3b-0xe45b4e 解引用
	}
	fr, errObj, _ := m.freqLimitInfoApi.GetFreqInfo(c, freq_limit_info_entity.GetFreqInfoParam{ // 0xe45f37/0xe45f8c
		Model: p2.Model, SrcIp: xff, User: user, ApiKey: apiKey, // 64B 参数结构 [RSP+0x420..0x458]
	})
	key := strconv.FormatInt(int64(intid.RealOrgIdInt(c)), 10) // 默认限流键
	reqMsg, tokMsg := "请求次数超出分钟限制", "请求token数超出分钟限制"           // 0x1110dc1/0x1113965
	reqLimit, tokLimit := 30, 32                               // 0xe46025/0xe4602b：0x1e/0x20
	if errObj == nil && fr.Data != nil {                       // 0xe461ef-0xe4623f CMOV 区
		key = strings.Join([]string{intid.OrgId(c), xff, "|", user, "|", apiKey}, "") // 0xe461ea concatstrings n=6
		rpm, tpm = fr.Data.RPM, fr.Data.TPM
		ruleName, ruleId := fr.Data.FrequencyName, fr.Data.ID
		c.Set("freq_limit_rule", ruleName)  // 15B@0x10fcdf2（0xe462cb）
		c.Set("freq_limit_rule_id", ruleId) // 18B@0x1100a11（0xe46312）
		if fr.Data.ResponseStr != "" {      // 披露 5：文案覆盖（限值二次覆盖细节不可考——保留默认）
			reqMsg, tokMsg = fr.Data.ResponseStr, fr.Data.ResponseStr
		}
	}
	promptTokens := m.getPromptTokens(c, p2.Model, p2.Messages, p2.Functions) // 0xe46361 → 0xe64460
	budget := 0
	if strings.HasPrefix(p2.Model, "360GPT") || strings.Contains(p2.Model, "360gpt") { // 0xe4636e-0xe4641b（6B@0x10f2506/Index 0x515200）
		budget = 1024 // 0x400
	} else if len(p2.Model) >= 3 && strings.HasPrefix(p2.Model, "gpt") { // len<3 短路；3B@0x10e9943
		budget = 4000
	}
	if p2.MaxTokens != nil { // 0xe4641d-0xe46429（@0xa0）
		budget = *p2.MaxTokens
	}
	n := 1
	if p2.N != nil { // 0xe46434-0xe4644f（@0x88）
		n = *p2.N
	}
	logger := log.NewLogger(c) // 0xe46467
	budget *= n                // 0xe46484 IMUL
	budget += promptTokens
	flagKey := p2.Model + "_" + key + "_flag"                          // 0xe464d6 concatstring4（"_"@0x1af0ef8/"_flag" 5B@0x10eeec7）
	logger.Info(fmt.Sprintf("freq limit check start key:%s", flagKey)) // Sprintf 0xe46518（29B@0x110f5e4）+ zap 0xe4658a
	if freqNew {                                                       // 0xe4658f MOVZX CL,[RSP+0x207]+0xe46599 TEST/JZ→0xe465b0；直通 0xe4659b 返回 0xc8/0/0
		return 200, 0, ""
	}
	return m.freqLimitFunc(c, key, p2.Model, budget, rpm, tpm, reqMsg, reqLimit, tokMsg, tokLimit) // 0xe46637 → 0xe46680
}

// freqLimitFunc — FUNC-0xe46680（382 指令；分钟窗限流执行器）。reqLimit/tokLimit 入参
// 在本函数内不参与判定（报告未决 3，置信 B）——保留参数位（11 参契约）。
func (m *middleware) freqLimitFunc(c gin_core.Context, key, model string, totalTokens int, rpm int, tpm int, reqMsg string, reqLimit int, tokMsg string, tokLimit int) (int, int, string) {
	rpmKey := "freq_limit_new_" + key + "_rpm"                    // concatstring2 ×12（前缀 15B/后缀 4B）
	rpmCur, _ := m.cache.ZIncrBy(rpmKey, 1.0, model)              // fun[17]@+0xa0（0xe4675a；披露 2：member=model）
	if ttl, err := m.cache.TTL(rpmKey); err == nil && ttl == -1 { // fun[13]@+0x80（0xe467a6）
		m.cache.Expire(rpmKey, 60*time.Second) // 0xe467ee MOV 0xdf8475800
	}
	tpmKey := "freq_limit_new_" + key + "_tpm"
	tpmCur, _ := m.cache.ZIncrBy(tpmKey, float64(totalTokens), model) // 0xe46876/0xe468a6
	if ttl, err := m.cache.TTL(tpmKey); err == nil && ttl == -1 {
		m.cache.Expire(tpmKey, 60*time.Second) // 0xe46960
	}
	c.Set("current_rpm", int(rpmCur)) // 0xe469c5 区段；convT64
	c.Set("current_tpm", int(tpmCur)) // 0xe46a20 区段
	if rpm < int(rpmCur) || tpm < int(tpmCur) {
		m.cache.ZIncrBy(rpmKey, -1.0, model)                  // 回滚 0xe46aad
		m.cache.ZIncrBy(tpmKey, -float64(totalTokens), model) // 0xe46b38
		logger := log.NewLogger(c)                            // 0xe46be3
		if rpm < int(rpmCur) {
			c.Set("freq_limit_hit_metrics", "rpm")
			logger.Info(fmt.Sprintf("hit minute req limit new %d %d", int(rpmCur), rpm)) // 0xe46c60（30B）
			return 429, 1005, reqMsg                                                     // (0x1ad,0x3ed)
		}
		c.Set("freq_limit_hit_metrics", "tpm")
		logger.Info(fmt.Sprintf("hit minute token limit new %d %d", int(tpmCur), tpm)) // 32B
		return 429, 1005, tokMsg
	}
	return 200, 0, "" // 0xc8 尾段
}

// ---------------------------------------------------------------------------
// getPromptTokens / getMultiModalText / trimMessagesImgBase64（多模态消息处理对）
// ---------------------------------------------------------------------------

// getPromptTokens — FUNC-0xe64460（114 指令；middle_param_validate.go:554）。第二条 zap
// 格式串渲染不全（报告未决 2，置信 B）——以单条 Info+双值承载同信息量。
func (m *middleware) getPromptTokens(c gin_core.Context, model string, messages []openai_model_entity.Message, functions []openai_model_entity.FunctionStruct) int {
	_ = model
	_ = functions
	tokens := 0
	if intid.IsPrivateBool(c) { // 0xe644a8 → 0xd1a0a0
		texts := getMultiModalText(messages)                     // 0xe644cd → 0xe646c0
		tokens = utf8.RuneCountInString(strings.Join(texts, "")) // Join 0x511f40 + countrunes 0x468f20
	}
	c.Set("prompt_tokens", tokens) // 0xe6451c 区段
	c.Set("total_tokens", tokens)
	log.NewLogger(c).Info("get request tokenize:", tokens) // 0xe64567/0xe645e3
	return tokens
}

// getMultiModalText — FUNC-0xe646c0（331 指令；middle_param_validate.go:643；v2 修正
// type=="text" 值比较——efaceeq 语义）。
func getMultiModalText(messages []openai_model_entity.Message) []string {
	out := make([]string, 0)
	for _, msg := range messages {
		switch content := msg.Content.(type) { // Content any @Message+0x10
		case string: // hash 0x778cdb8
			out = append(out, content)
		case []any: // hash 0xd99de76
			for _, part := range content {
				part, ok := part.(map[string]any)
				if !ok {
					continue // asm 强断言为 panic（panicdottypeE 0xe64cac）——eeface 分片由
					// 上游 JSON 解码保证 map 形态；测试面恒合法，fail-closed 跳过等价
				}
				t, ok := part["type"].(string) // 键 "type" 4B@0x10ea543
				if !ok || t != "text" {        // 0xe64940 + efaceeq 0xe6496a（"text" 静态头 0x1af1ae0）
					continue
				}
				if v, ok := part["text"]; ok { // 键 "text" 4B@0x10ea55f
					if s, ok := v.(string); ok { // hash 0xe649c1
						out = append(out, s)
					}
				}
			}
		}
	}
	return out
}

// flattenString — FUNC-0xe449e0 报告伪代码 url 平铺（string 直取/[]any 元素 string 拼/
// map 值 string 拼——三型 hash 分派；Go 形态未命名（报告未决 2），行为已证）。
func flattenString(v any) string {
	switch t := v.(type) {
	case string:
		return t
	case []any:
		var b strings.Builder
		for _, e := range t {
			b.WriteString(flattenString(e))
		}
		return b.String()
	case map[string]any:
		var b strings.Builder
		for _, e := range t { // map 值 string 拼（asm 三型递归形态）
			b.WriteString(flattenString(e))
		}
		return b.String()
	}
	return ""
}

// trimMessagesImgBase64 — FUNC-0xe449e0（495 指令；middle_freq_limit.go:63；就地修改并返回）。
func trimMessagesImgBase64(messages []openai_model_entity.Message) []openai_model_entity.Message {
	for i := range messages {
		content, ok := messages[i].Content.([]any)
		if !ok {
			continue // asm 为强断言 panic（0xe452e8）——非 []any 内容（纯文本）由 JSON 解码面
			// 保证形态；此处 fail-open 跳过与上游行为在合法输入域等价
		}
		for j := range content {
			m, ok := content[j].(map[string]any)
			if !ok {
				continue
			}
			if m["type"] == "image_url" { // efaceeq 0xe44bf7
				if imageUrl, ok := m["image_url"].(map[string]any); ok { // 键 9B@0x10f692c
					u := flattenString(imageUrl["url"])       // 键 3B@0x10e98fe
					if strings.Index(u, "data:image/") >= 0 { // 0xe44cfa；11B@0x10f8cea
						u2 := flattenString(imageUrl["url"])
						parts := strings.Split(u2, ";base64,") // genSplit 0xe44dc3；8B@0x10f5637
						if len(parts) == 2 {
							imageUrl["url"] = parts[0] + ";base64," // 0xe44de7——丢弃 base64 载荷
							m["image_url"] = imageUrl               // 0xe44e14 回写
						}
					}
				}
			}
			content[j] = m
		}
		messages[i].Content = content // convTslice 0xe44ae4 重装箱
	}
	return messages
}

// ---------------------------------------------------------------------------
// resolveAppMetadata — FUNC-0xe44160（102 指令；app_info.go:15）
// ---------------------------------------------------------------------------

// appInfoGetter — cache.Repo 经 convI2I 窄化的 fun[0]=Get 单方法接口（B3 已证）。
type appInfoGetter interface {
	Get(key string) (string, error)
}

// appInfo — 三字段结构（ELF structType desc 0x10096a0 直读：48B/3 串字段，tag 区
// =appId/externalId/appName；S-20261215-001 勘误轮由 app_id 族翻正——tag 错时缓存值
// 解析落空，ExternalId/AppName 丢失、AppId 回退 rawApp）。
type appInfo struct {
	AppId      string `json:"appId"`
	ExternalId string `json:"externalId"`
	AppName    string `json:"appName"`
}

// resolveAppMetadata — (app, externalApp, appName)；失败五路均 (rawApp,"","")。
func resolveAppMetadata(r appInfoGetter, rawApp string) (string, string, string) {
	if r == nil || rawApp == "" {
		return rawApp, "", ""
	}
	v, err := r.Get("llmsec.cache.app_info:" + rawApp) // fun[0]（0xe441d9）；前缀 22B@0x1105c54
	if err != nil || v == "" {
		return rawApp, "", ""
	}
	info := &appInfo{}                          // 0xe44215
	if json.Unmarshal([]byte(v), info) != nil { // 0xe44240
		return rawApp, "", ""
	}
	app := rawApp
	if info.AppId != "" {
		app = info.AppId
	}
	return app, info.ExternalId, info.AppName
}

// ---------------------------------------------------------------------------
// doModelRedirect — FUNC-0xe5d680（426 指令；middle_model_redirect.go:39）
// ---------------------------------------------------------------------------

// doModelRedirect — 三层重定向叠加（本地常量/远程 KeyInfo map/配置别名）；Body 三次重绑
// +唯一写点 c.Set("request_model")。
func (m *middleware) doModelRedirect(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if c.Request().Body != nil { // fun[37]@+0x140 0xe5d6c0
		bodyBytes, _ = io.ReadAll(c.Request().Body) // 0xe5d7af/0xe5d7f0
	}
	c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes)) // ★ 复位①0xe5d78f
	reply := new(chat_service.CompletionsParam)                 // newobject(0x10c59e0) 0xe5d871
	if err := c.ShouldBindJSON(reply); err != nil {             // fun[50]@+0x1a8 0xe5d8a2
		log.Error(c, err.Error(), c.Mid()) // 0xe5da66/0xe5da96/0xe5db60
		return 400, 1001, "请检查参数类型和必传参数"   // 串 36B@0x11199dc（0xe5db65-0xe5db76）
	}
	c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes)) // ★ 复位②0xe5d8ce 段
	c.Set("request_model", reply.Model)                         // ★ 唯一写点（键 13B@0x10faefd，0xe5da1b）——改写前快照
	if reply.Model == "360gpt-pro" {                            // 0xe5da25 len 0xa + 内联立即数
		existToolsFunction := false
		for _, val := range reply.Tools { // @+0x50 0xe5da55
			if val.Type == "function" { // 0x6e6f6974636e7566（0xe5de9c/0xe5deb2）
				existToolsFunction = true
			}
		}
		toolChoiceIsNone := false
		if tc, ok := reply.ToolChoice.(string); ok && tc == "none" { // 0xe5dec8-0xe5def6（"none" 0x656e6f6e）
			toolChoiceIsNone = true
		}
		if existToolsFunction && !toolChoiceIsNone {
			reply.Model = "360gpt-turbo-32k-agent" // ★ 改写①（22B@0x1105c96，0xe5df06/0xe5df22）
		}
	}
	redirected, err, errCode := m.getModelRedirect(c, reply.Model) // 0xe5dba3
	if err != nil {                                                // 0xe5dba8 TEST RCX
		return 500, errCode, code.Text(errCode) // 0xe5de1f 段（改写①不回滚——报告决策表 #3）
	}
	reply.Model = redirected     // 0xe5dbb1-0xe5dbd5
	cfg, err2 := config.GetCnf() // 0xe5dbf3
	if err2 == nil {             // 0xe5dc39 TEST RAX
		if val, ok := cfg.ModelAlias[reply.Model]; ok { // aliasMap@+0x58=offset 88 ModelAlias（0xe5dc66）
			reply.Model = val // ★ 改写②0xe5dc7e
		}
	}
	replyJson, _ := json.Marshal(reply)                         // 0xe5dcc0
	c.Request().Body = io.NopCloser(bytes.NewReader(replyJson)) // ★ 复位③0xe5dcd5-0xe5df1x
	return 200, 0, ""
}

// getModelRedirect — FUNC-0xe5e960（153 指令；middle_model_redirect.go:138）。
// Authorization Bearer 剥离 → GetKeyInfo → resp 门字段==0 时 model map 重映射。
func (m *middleware) getModelRedirect(c gin_core.Context, model string) (string, error, int) {
	auth := c.Header().Get("Authorization") // fun[19]@+0xb0（0xe5e9af）；键 13B@0x10fabe4
	key := auth
	if len(auth) >= 7 && auth[:7] == "Bearer " { // 0xe5e9c5 JGE + memequal 0x10f3cdc（0xe5e9eb）
		key = auth[7:] // 0xe5ea10 ADD RBX,-7
	}
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, key) // fun[0]@+0x18（0xe5ea80）
	if err != nil {                                            // 0xe5eaf3 TEST RAX
		return model, err, errCode // 原样透传（0xe5eb5b）
	}
	if keyInfo.Errno == 0 { // 门字段 [resp word0]==0（0xe5eaf8 CMP）；≠0 跳过映射（0xe5eb49）
		if v, ok := keyInfo.Data.ModelMapping[model]; ok { // map[string]string（0xe5eb42 mapiterinit）
			model = v // 0xe5ebed-0xe5ec00
		}
	}
	return model, nil, 0 // 0xe5eb7d-0xe5eb91
}

// ---------------------------------------------------------------------------
// checkParam — FUNC-0xe5f600（1026 指令；middle_param_validate.go:90）
// ---------------------------------------------------------------------------

// checkParam — 参数校验核心（token 预算/VIP QID/规范化回写）。
func (m *middleware) checkParam(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@+0x140（0xe5f647/0xe5f66f）
	var body []byte
	if req.Body != nil {
		body, _ = io.ReadAll(req.Body) // 0xe5f695
	}
	req.Body = io.NopCloser(bytes.NewBuffer(body))
	p := &chat_service.CompletionsParam{}
	if err := c.ShouldBindJSON(p); err != nil { // 0xe5f6c9
		log.Error(c, err.Error(), c.Mid()) // 0xe5f832/0xe5f844/0xe5f937
		return 400, 1001, "请检查参数类型和必传参数"
	}
	req.Body = io.NopCloser(bytes.NewBuffer(body))                // 原始体二次还原
	apiKey := intid.ApiKeyString(c)                               // 0xe5fa99
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]（0xe5fadb/0xe5fb00）
	if err != nil {
		return 500, errCode, code.Text(errCode)
	}
	if p.ContentFilter != nil && !*p.ContentFilter { // != nil && == false
		log.Error(c, "check param part param not allow:", "content_filter") // 33B@0x1af1a10 冒号尾（0x1115440 ELF 直读；S-20261214-009 漂移修复）
		return 400, 1001, "非法参数content_filter"                              // 26B@0x110b195（0xe5fbfa）
	}
	allowed := false
	for _, mm := range keyInfo.Data.RateLimit { // 模型白名单循环（asm：副本基 0x4c0+0x30=Data.RateLimit、步长 0x20、
		// 元素首字段 Model@+0x00 比较——0xe5fc08/0xe5fc5c/0xe5fc7c+0xe5fca5 memequal；S-20261214-009 erratum 修复：
		// 原实现遍历 BasicAuthorizations（[]string 0x10 stride）与 asm 不符，30+ 同族调用点互证随 wave2 简报披露后翻正）
		if p.Model == mm.Model || intid.RequestModelString(c) == mm.Model { // RequestModelString 0xe5fd00
			allowed = true
			break
		}
	}
	if !allowed {
		log.Error(c, "check param model not allow:", p.Model)
		return 400, 1001, "model参数对应模型未授权" // 32B@0x11139c5
	}
	_, bad, reason, err2, errCode2 := m.checkParamRange(c, p) // 0xe5fdd1 → 0xe64ce0（duffcopy 参数副本 0xe5fdb0/0xe6002a）
	if err2 != nil {
		return 500, errCode2, code.Text(errCode2)
	}
	if bad {
		log.Error(c, "check param range not allow ", reason) // 28B@0x1af1a40 尾空格（0x110df97 ELF 直读；S-20261214-009 漂移修复）
		return 400, 1001, reason                             // 动态 reason；12B"非法参数"分支 0xe6020e 为入参 nil 补全路径回退值
	}
	promptTokens := intid.PromptTokensInt(c) // 0xe5ff3a
	var totalLimit, promptLimit int
	is360 := strings.HasPrefix(p.Model, "360GPT") || strings.Contains(p.Model, "360gpt") // 0xe5ff90 Index
	if is360 {
		mc, err3, errCode3 := m.admManageApi.GetModelConfig(c, p.Model) // 间接 fun[1]
		if err3 != nil {
			return 500, errCode3, code.Text(errCode3)
		}
		totalLimit, promptLimit = mc.SuperParams.Default.TotalTokens, mc.SuperParams.Default.PromptTokens // ModelConfigData 栈返回
	} else {
		cnf, _ := config.GetCnf()                           // 0xe60193
		totalMap := cnf.OpenaiModelConfig["total_tokens"]   // 12B（0xe60213 mapaccess1_faststr）
		promptMap := cnf.OpenaiModelConfig["prompt_tokens"] // 13B
		promptLimit = promptMap[p.Model]
		if promptLimit < 1 {
			promptLimit = 1024 // 0x400
		}
		totalLimit = totalMap[p.Model]
		if totalLimit < 1 {
			totalLimit = 2048 // 0x800
		}
	}
	maxTokens := totalLimit - promptTokens
	if p.MaxTokens != nil {
		maxTokens = *p.MaxTokens
	}
	n := 1
	if p.N != nil {
		n = *p.N
	}
	if is360 && promptLimit < promptTokens { // 0xe60409 FormatInt + concatstring2（前缀 49B@0x11289fa）
		return 400, 1001, "messages参数过长，消耗token长度需低于" + strconv.Itoa(promptLimit)
	}
	if orgTok := intid.PromptOrgTokensInt(c); promptLimit < orgTok { // 0xe60451
		log.NewLogger(c).Info("tokenizer update affect ", orgTok) // 24B@0x1af1a50={0x1108894,24} 尾空格 ELF 直读（S-20261214-009 漂移修复） // 0xe60479/0xe60514（convT64 0xe604cb）
	}
	if totalLimit < promptTokens+maxTokens || maxTokens < 1 {
		if is360 { // 86B@0x1137d7e
			return 400, 1001, "messages参数过长或max_tokens参数值过大，两者消耗token长度和需低于" + strconv.Itoa(totalLimit)
		}
	}
	if orgTok2 := intid.PromptOrgTokensInt(c); totalLimit < maxTokens+orgTok2 {
		log.NewLogger(c).Info("tokenizer update affect ", orgTok2) // 同上尾空格
	}
	// VIP QID 静态表（makemap hint 9 + mapassign ×9；9 串 ELF rodata 0x10f7c78 连续直读）
	vip := map[string]bool{
		"3429579045": true, "3429579046": true, "3429579047": true,
		"3429579048": true, "3429579049": true, "3429579050": true,
		"3429579051": true, "3429579052": true, "3429579053": true,
	}
	if p.User != nil && vip[*p.User] { // mapaccess2_faststr 0xe60880
		c.Set("is_vip_qid", true)
	}
	c.Set("default_max_tokens", maxTokens) // convT64
	c.Set("completions_param_n", n)        // convT64
	pJson, _ := json.Marshal(p)            // 0xe60953 规范化回写
	req.Body = io.NopCloser(bytes.NewBuffer(pJson))
	return 200, 0, "" // 0xe60a9d
}

// checkParamRange — FUNC-0xe64ce0（552 指令；middle_param_validate.go:696；v2 方向修正）。
// 返回（回填默认值后的参数, 越界 bool, 动态 reason, err, errCode）。披露 4 见文件头注。
func (m *middleware) checkParamRange(c gin_core.Context, p *chat_service.CompletionsParam) (*chat_service.CompletionsParam, bool, string, error, int) {
	is360 := strings.HasPrefix(p.Model, "360GPT") || strings.Contains(p.Model, "360gpt") // 0xe64d60/0xe64d8c
	if is360 {
		mc, err, errCode := m.admManageApi.GetModelConfig(c, p.Model) // fun[1]（0xe64dee）
		if err != nil {
			return nil, false, "", err, errCode // 0xe64e6a
		}
		sp := mc.SuperParams
		if p.MaxTokens != nil && (*p.MaxTokens <= sp.From.MaxTokens || sp.To.MaxTokens < *p.MaxTokens) { // 0xe64f27 + concatstring4 0xe64fc4
			return nil, true, "max_tokens参数应>" + strconv.Itoa(sp.From.MaxTokens) + "，<=" + strconv.Itoa(sp.To.MaxTokens), nil, 0 // 0xe64fd6
		}
		if p.Temperature != nil && (*p.Temperature <= sp.From.Temperature || sp.To.Temperature < *p.Temperature) { // 0xe6504a FormatFloat("f",-1,64)
			return nil, true, "temperature参数应>=" + strconv.FormatFloat(sp.From.Temperature, 'f', -1, 64) + "，<=" + strconv.FormatFloat(sp.To.Temperature, 'f', -1, 64), nil, 0
		}
		if p.TopP != nil && (*p.TopP <= sp.From.TopP || sp.To.TopP < *p.TopP) {
			return nil, true, "top_p参数应>=" + strconv.FormatFloat(sp.From.TopP, 'f', -1, 64) + "，<=" + strconv.FormatFloat(sp.To.TopP, 'f', -1, 64), nil, 0
		}
		if p.TopK != nil && (*p.TopK <= sp.From.TopK || sp.To.TopK < *p.TopK) {
			return nil, true, "top_k参数应>=" + strconv.Itoa(sp.From.TopK) + "，<=" + strconv.Itoa(sp.To.TopK), nil, 0
		}
		if p.RepetitionPenalty != nil && (*p.RepetitionPenalty <= sp.From.RepetitionPenalty || sp.To.RepetitionPenalty < *p.RepetitionPenalty) {
			return nil, true, "repetition_penalty参数应>=" + strconv.FormatFloat(sp.From.RepetitionPenalty, 'f', -1, 64) + "，<=" + strconv.FormatFloat(sp.To.RepetitionPenalty, 'f', -1, 64), nil, 0
		}
		// PresencePenalty/FrequencyPenalty 仅默认回填无范围校验（报告未决 3，置信 A）
		if p.PresencePenalty == nil {
			v := sp.Default.PresencePenalty
			p.PresencePenalty = &v
		}
		if p.FrequencyPenalty == nil {
			v := sp.Default.FrequencyPenalty
			p.FrequencyPenalty = &v
		}
		if p.NumBeams != nil && (*p.NumBeams <= sp.From.NumBeams || sp.To.NumBeams < *p.NumBeams) {
			return nil, true, "num_beams参数应>=" + strconv.Itoa(sp.From.NumBeams) + "，<=" + strconv.Itoa(sp.To.NumBeams), nil, 0
		}
		// tools 扫描：Type=="function" 且 ToolChoice==nil → ToolChoice="auto"（0x6e6f6974636e7566）
		if p.ToolChoice == nil {
			for _, t := range p.Tools {
				if t.Type == "function" {
					tc := "auto"
					p.ToolChoice = tc // 装箱
					break
				}
			}
		}
	}
	if !checkFunctionParamExist(*p) { // 0xe65733 CALL；false 进错误返回（0xe6573a JZ 0xe6578a，v2 方向）
		return p, true, "tool_choice指定的function在tools参数里不存在", nil, 0 // 54B@0x112c8a4（0xe657bd）
	}
	return p, false, "", nil, 0 // 0xe6573c-0xe65789 放行
}

// toolChoiceStruct — middleware 本地 ToolStruct 型（ELF structType desc 0xfe7300 直读：
// 32B {Type string `json:"type"`; Function struct{Name string `json:"name"`}
// `json:"function"` 值形嵌套}；使用点 0xe6583a LEA [0xfe7300]+newobject 直证对应本型，
// 与 openai_model_entity.ToolStruct（48B/Function *FunctionStruct）为两个不同源类型。
// S-20261215-001 裁决轮由 Function 指针形翻值形——asm 交叉证：比较循环对 toolStu 侧
// [RDX+0x10]/[RDX+0x18] 直读嵌套 Name 串头（无 nil 解引用），Tools 侧仍经指针解引用）。
type toolChoiceStruct struct {
	Type     string `json:"type"`
	Function struct {
		Name string `json:"name"`
	} `json:"function"`
}

// checkFunctionParamExist — FUNC-0xe65820（98 指令；middle_param_validate.go:801）。
// ToolChoice 非 map/JSON 无效/Type≠function → true 直通。
func checkFunctionParamExist(params chat_service.CompletionsParam) bool {
	tc, ok := params.ToolChoice.(map[string]any)
	if !ok {
		return true // 0xe659xx 尾直通
	}
	b, _ := json.Marshal(tc) // 0xe65889
	if !json.Valid(b) {      // 0xe658a0
		return true
	}
	toolStu := &toolChoiceStruct{} // newobject 0xe65841
	if json.Unmarshal(b, toolStu) != nil {
		return true
	}
	if toolStu.Type == "function" { // len==8 + 0x6e6f6974636e7566（0xe65980）
		for _, t := range params.Tools {
			// 业主裁决轮（S-20261215-002）守卫摘除：原始 asm 0xe6594c Type 检查后
			// 0xe6595d 直接解引用 [R9+0x8]（无 nil 检查）——t.Type=="function" 且
			// t.Function==nil 时按原始语义 panic，不保留防御分支。
			if t.Type == "function" && t.Function.Name == toolStu.Function.Name {
				return true // 命中 → 通过
			}
		}
		return false // 遍历尽未找到 → false（B4-R1 方向）
	}
	return true
}

// ---------------------------------------------------------------------------
// getCompletionTraceLogData / getTraceFieldData / getTraceFieldDataInt
// ---------------------------------------------------------------------------

// getTraceFieldData — FUNC-0xe5b6a0（41 指令；middle_init_param.go:265；string 断言）。
func getTraceFieldData(c gin_core.Context, field string) string {
	fieldRet, isExist := c.Get(field) // fun[12]@+0x78（0xe5b6bd）
	if !isExist {                     // 0xe5b6cc
		return ""
	}
	rst, ok := fieldRet.(string) // 类型字 0xf3a4c0（0xe5b6d0）
	if !ok {
		return ""
	}
	return rst
}

// getTraceFieldDataInt — FUNC-0xe5b740（39 指令；middle_init_param.go:277；int 断言）。
func getTraceFieldDataInt(c gin_core.Context, field string) int {
	fieldRet, isExist := c.Get(field) // 0xe5b75d
	if !isExist {
		return 0
	}
	rst, ok := fieldRet.(int) // 类型字 0xf3a640（0xe5b770）
	if !ok {
		return 0
	}
	return rst
}

// getCompletionTraceLogData — FUNC-0xe592a0（1446 指令；middle_init_param.go:87）。
// 字段来源五组（报告坐标区段 E2 级）：intid getter 群 / getTraceFieldData 11 键 /
// ~20 相位 Cost getter 群 / 两差值字段 / codeText+env.active+prom 空完成分支。
func getCompletionTraceLogData(c gin_core.Context, httpCode int, errCode int, errRes any) string {
	_, _ = json.Marshal(errRes) // 0xe59324 convT + 0xe59333（ Marshal 结果 asm 无消费——如实保留调用）
	req := c.Request()          // fun[37] 0xe59360/0xe59388
	body := ""
	if req.Body != nil {
		bb, _ := io.ReadAll(req.Body)                // convI2I 0xe593a1 + ReadAll 0xe593ae
		body = string(bb)                            // slicebytetostring 0xe59520
		req.Body = io.NopCloser(bytes.NewBuffer(bb)) // assertI2I2 0xe5944f Buffer 还原
	}
	p := &chat_service.CompletionsParam{}       // newobject 0xe595da
	if err := c.ShouldBindJSON(p); err != nil { // 0xe59612-0xe5964d
		log.Error(c, err.Error(), c.Mid()) // 失败仅记日志
	}
	traceData := entity.CompletionTraceStruct{
		LogScene:                         "chat_completion",
		OriginalParams:                   body,
		RealModel:                        intid.RealModelString(c),
		Path:                             intid.PathString(c),
		Model:                            intid.ModelString(c),
		Messages:                         getTraceFieldData(c, "messages"),
		RequestId:                        intid.RequestIdString(c),
		Ip:                               intid.IpString(c),
		User:                             getTraceFieldData(c, "user"),
		App:                              intid.AppString(c),
		ExternalApp:                      intid.ExternalAppString(c),
		AppName:                          intid.AppNameString(c),
		Location:                         intid.LocationString(c),
		RequestModel:                     intid.RequestModelString(c),
		PromptId:                         intid.ParamUserPromptIdString(c),
		PromptTemplateParams:             intid.ParamUserPromptTplParamString(c),
		OrgId:                            intid.OrgId(c),
		PromptIdVersion:                  intid.ParamUserPromptIdVersionString(c),
		SensitiveInputMask:               getTraceFieldData(c, "sensitive_input_mask"),
		SensitiveStrategy:                getTraceFieldData(c, "sensitive_strategy"),
		SensitiveLabel:                   getTraceFieldData(c, "sensitive_label"),
		InterfaceFirstWordCost:           intid.InterfaceFirstWordCostInt(c),
		WhitelistCost:                    intid.WhitelistCostInt(c),
		ProcessPromptCost:                intid.ProcessPromptCostInt(c),
		ProcessWebSearchCost:             intid.ProcessWebSearchCostInt(c),
		ProcessWebSearchIntentCost:       intid.ProcessWebSearchIntentCostInt(c),
		ProcessWebSearchSplitWordCost:    intid.ProcessWebSearchSplitWordCostInt(c),
		ProcessWebSearchSearchCost:       intid.ProcessWebSearchSearchCostInt(c),
		ProcessRetrievalCost:             intid.ProcessRetrievalCostInt(c),
		ProcessWebSearchAndRetrievalCost: intid.ProcessWebSearchAndRetrievalCostInt(c),
		FreqLimitCost:                    intid.FreqLimitCostInt(c),
		ModelRedirectCost:                intid.ModelRedirectCostInt(c),
		ParamValidateCost:                intid.ParamValidateCostInt(c),
		ModelDispatchCost:                intid.ModelDispatchCostInt(c),
		PreReportCost:                    intid.PreReportCostInt(c),
		ReportCost:                       intid.ReportCostInt(c),
		VectorCost:                       intid.VectorCostInt(c),
		SensitiveInputCost:               intid.SensitiveInputCostInt(c),
		ModelFirstWordCost:               intid.ModelFirstWordCostInt(c),
		ModelWordMaxIntervalCost:         intid.ModelIntervalCostInt(c),
		InterfaceCost:                    intid.InterfaceCostInt(c),
		ModelCost:                        intid.ModelCostInt(c),
		WebSearchAutoIntent:              getTraceFieldData(c, "web_search_auto_intent"),
		WebSearchAutoIntentCategory:      getTraceFieldData(c, "web_search_auto_intent_category"),
		WebSearchSearchKeywords:          getTraceFieldData(c, "web_search_search_keywords"),
		InterfaceModelFirstWordCostDiff:  intid.InterfaceFirstWordCostInt(c) - intid.ModelFirstWordCostInt(c), // 0xe1a9bb SUB 同型
		InterfaceModelCostDiff:           intid.InterfaceCostInt(c) - intid.ModelCostInt(c),
		ReplyRstSource:                   intid.CompletionReplyRstSourceString(c),
		ProxyModel:                       intid.ProxyModelString(c),
		DemoteLevel:                      intid.DemoteLevelInt(c),
		IDC:                              env.Active(), // env.active 全局 0x2263160
		ModelUsage:                       intid.ModelUsageFloat(c),
		Stream:                           intid.IsStreamBool(c),
		ContentFilter:                    intid.IsContentFilterBool(c),
		HttpCode:                         httpCode,
		GetModelParamCost:                intid.GetModelParamCostInt(c),
		OutputDelayCost:                  intid.OutputDelayCostInt(c),
		ErrMsg:                           code.Text(errCode), // codeText mapaccess 0xe5a77f 段
		PromptTokens:                     getTraceFieldDataInt(c, "prompt_tokens"),
		CompletionTokens:                 getTraceFieldDataInt(c, "completion_tokens"),
		TotalTokens:                      getTraceFieldDataInt(c, "total_tokens"),
		HttpReq:                          intid.HttpReqString(c),
		HttpRes:                          intid.HttpResString(c),
		CurrentRpm:                       getTraceFieldDataInt(c, "current_rpm"),
		CurrentTpm:                       getTraceFieldDataInt(c, "current_tpm"),
		FreqLimitRule:                    getTraceFieldData(c, "freq_limit_rule"),
		FreqLimitRuleId:                  getTraceFieldData(c, "freq_limit_rule_id"),
		FreqLimitHitMetrics:              getTraceFieldData(c, "freq_limit_hit_metrics"),
	}
	j, err := json.Marshal(traceData)
	if err != nil {
		log.Error(c, "marshal trace log data err:", err.Error())
		return ""
	}
	log.New("chat_completion").Info(string(j)) // 0xd1c0c0 + zap Info
	// 空完成 prom 分支（报告区段 1183-1197；chat_service 同型 0xe1c10a-0xe1c30d）
	if getTraceFieldData(c, "reply_rst") == "" {
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: strconv.Itoa(intid.AdmQidInt(c)), Module: "Completion Empty", Method: strconv.Itoa(intid.DemoteLevelInt(c)), Code: 1})
	} else {
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: strconv.Itoa(intid.AdmQidInt(c)), Module: "Completion Empty", Method: strconv.Itoa(intid.DemoteLevelInt(c))})
	}
	return "chat completion service trace log:" + string(j) // concatstring2（前缀 34B@0x1116c90）
}

var _ = http.CanonicalHeaderKey // net/http：Content-Type 信封 Canonical 语义面（textproto 0x741300 内联）
