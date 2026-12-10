// P07-B40 W8A 测试面（service_completions_entry.go 语义测试，同包白盒）。
// 覆盖 11 函数的可黑盒驱动分支：
//   - Completions：缺省指针四填充（Stream false/ContentFilter true/ContentFilterAzure
//     true/FallbackThreshold 1.0）+ 九键断面（content_filter_azure/params/messages/
//     messages_outer 同值双键/user/trace_id/is_content_filter/is_stream）+ 非 360 预上报
//     早退信封（复用 notStreamAdmStub 1003 路径）+ tools kafka 上报分支（Tools 非空无 panic）。
//   - reportToolCallMessages：无 tool/tool@0 早退零键；末 tool 装配（payload len2/cap
//     =len-idx+1）+ behavior_post_tool 键 + goroutine ReportAgentBehavior 录参（reqType
//     "POST_TOOL"/abilityList 缺省三字/cfg 覆写 ["ABX-9"]）+ 回填 Action/HitInfo/RiskType/
//     RiskLevel + stub panic 被 func1.1 recover 吞并。
//   - GetChatPrompt：正常拼接格式串 "[1] "c"\nURL: u\n\n"（i+1/Content/Url 序）、空结果
//     10123、err 透传、>3000 截断回 3000。
//   - CompletionsEvaluate/CompletionsEval：流式支路（getStreamId+setStreamParams query
//     注入、X-Accel-Buffering=no、恒 (nil,nil,0)）、setStreamParams 失败信封（10111+三键）、
//     非流式直通 W8B 前向 panic 露桩钉扎（FUNC-0xe12300/0xe13ac0 rel32 目标面）。
//
// 测试纪律（沿 W5-W7 风格）：断言期望值全部来自 asm 证据坐标（逐点注释）；mockContext/
// paramStubContext/notStreamAdmStub 复用同包既有桩；goroutine 断言以 deadline 轮询；
// W8B 四核为 panic 前向声明（本副本临时面），流式 goroutine 以 ContentFilter=false 走
// 直通 panic→func1.1 recover 吞并路径，不触碰共享 store（无 race 面）。
//
// §12 注记：本文件不含真实凭据/内网地址；合成键/模型名均短串且不匹配 Bearer+16/sk-/
// AKIA 形状。
package chat_service

import (
	"encoding/json"
	"net/http"
	"net/url"
	"strings"
	"sync/atomic"
	"testing"
	"time"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/search_result_repo"
	"app/internal/web/repository/api_repo/search_result_repo/search_result_entity"
	"app/internal/web/service/chat_service/entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// reportAdmStub — ReportAgentBehavior 录参桩（reportToolCallMessages.func1 消费面）。
type reportAdmStub struct {
	adm_manage_api_repo.Repo
	gotPayload []openai_model_entity.Message
	gotReqType string
	gotAbility []string
	resp       *adm_manage_api_entity.AgentBehaviorResponse
	panicMode  bool
	calls      atomic.Int32 // goroutine 录参竞态面：atomic Add/Load 提供 happens-before（-race 纪律）
}

func (r *reportAdmStub) ReportAgentBehavior(c gin_core.Context, payload []openai_model_entity.Message, reqType string, abilityList []string) (*adm_manage_api_entity.AgentBehaviorResponse, error) {
	r.gotPayload = payload
	r.gotReqType = reqType
	r.gotAbility = abilityList
	r.calls.Add(1) // 全部录参写后原子发布——Load()==1 蕴含 happens-before（-race 纪律）
	if r.panicMode {
		panic("report-stub-boom")
	}
	return r.resp, nil
}

// searchStub — search_result_repo.Repo 桩（GetResult 单槽）。
type searchStub struct {
	search_result_repo.Repo
	rst  []search_result_entity.SearchResultRst
	err  error
	code int
}

func (s *searchStub) GetResult(c gin_core.Context, word string, keywords []string) ([]search_result_entity.SearchResultRst, error, int) {
	return s.rst, s.err, s.code
}

// pollFor — goroutine 副作用 deadline 轮询。
func pollFor(t *testing.T, cond func() bool, msg string) {
	t.Helper()
	deadline := time.Now().Add(3 * time.Second)
	for time.Now().Before(deadline) {
		if cond() {
			return
		}
		time.Sleep(10 * time.Millisecond)
	}
	t.Fatalf("timeout: %s", msg)
}

// TestCompletionsDefaultsAndContextKeys — FUNC-0xdf5580：四缺省填充 + 九键 + 非流式
// 早退信封（notStreamAdmStub 1003；asm 0xdf55c9-0xdf5bf0 键序/0xdf5cab 分派）。
func TestCompletionsDefaultsAndContextKeys(t *testing.T) {
	adm := &notStreamAdmStub{err: &paramStubError{srvErr}, code: 1003}
	s := newNotStreamService(adm)
	c := notStreamContext("some-model-w8a")

	reply, err, errCode := s.Completions(c, CompletionsParam{Model: "some-model-w8a", TraceId: "tid-w8a"})
	if reply != nil || errCode != 1003 || err == nil { // 0xdf5cab 直通 doProcessQuestionNotStream 早退面
		t.Fatalf("envelope: (%v,%v,%d)", reply, err, errCode)
	}
	for key, want := range map[string]any{
		"content_filter_azure": true,  // 0xdf56e0 缺省 true
		"is_content_filter":    true,  // 0xdf5ba8
		"is_stream":            false, // 0xdf5bf0
		"trace_id":             "tid-w8a",
		"user":                 "",
	} {
		if got := c.store[key]; got != want {
			t.Fatalf("%s = %v, want %v", key, got, want)
		}
	}
	if c.store["params"] == nil || c.store["messages"] == nil || c.store["messages_outer"] == nil {
		t.Fatalf("params/messages keys missing")
	}
	if c.store["messages"] != c.store["messages_outer"] { // 同值双键 0xdf5a87/0xdf5ad7
		t.Fatalf("messages/messages_outer diverge")
	}
	var pj map[string]any
	if err := json.Unmarshal([]byte(c.store["params"].(string)), &pj); err != nil {
		t.Fatalf("params json: %v", err)
	}
	if v, ok := pj["fallback_threshold"].(float64); !ok || v != 1.0 { // 1.0 @0x1af0e78
		t.Fatalf("fallback_threshold default: %v", pj["fallback_threshold"])
	}
	if v, ok := pj["content_filter"].(bool); !ok || !v {
		t.Fatalf("content_filter default: %v", pj["content_filter"])
	}
	if pj["model"] != "some-model-w8a" { // Info/params 取原始 param（trim 面仅 messages）
		t.Fatalf("model: %v", pj["model"])
	}
}

// TestCompletionsToolsReportBranch — tools 非空走 buildPlatformURL+Marshal+kafka 上报
// （0xdf5714-0xdf57c5）；fire-and-forget，断言仅主链路无 panic + 分派面保持。
func TestCompletionsToolsReportBranch(t *testing.T) {
	adm := &notStreamAdmStub{err: &paramStubError{srvErr}, code: 1003}
	s := newNotStreamService(adm)
	c := notStreamContext("some-model-w8a")
	_, _, _ = s.Completions(c, CompletionsParam{
		Model: "some-model-w8a",
		Tools: []openai_model_entity.ToolStruct{{Type: "function"}},
	}) // kafka goroutine 自带 5s 超时+recover 防线（reporter.go 头注），不悬挂主测
}

// TestReportToolCallMessagesNoTool — lastToolIdx<1 早退（0xdf5d6e TEST/JLE）：
// 空消息与仅首条 tool（idx=0）两种形态零键、零 goroutine。
func TestReportToolCallMessagesNoTool(t *testing.T) {
	s := newNotStreamService(&notStreamAdmStub{})
	c := newParamStubContext()
	s.reportToolCallMessages(c, nil)
	s.reportToolCallMessages(c, []openai_model_entity.Message{{Role: "tool", Content: "only"}})
	if _, ok := c.store["behavior_post_tool"]; ok { // 键 18B @0x1100a35
		t.Fatalf("behavior_post_tool must be absent without preceding message")
	}
}

// TestReportToolCallMessagesReport — 末 tool 装配 + goroutine 上报/回填全链
// （0xdf5d45-0xdf60cb；录参 reqType "POST_TOOL" 9B @0x10f6ff5、abilityList 缺省
// defaultBehaviorAuditAbility 三字 0x2246980）。
func TestReportToolCallMessagesReport(t *testing.T) {
	adm := &reportAdmStub{resp: &adm_manage_api_entity.AgentBehaviorResponse{Data: adm_manage_api_entity.AgentBehaviorData{
		Action: "BLOCK", Reason: "hit-w8a", RiskType: []string{"rt1"}, RiskLevelCode: 3,
	}}}
	s := newNotStreamService(&notStreamAdmStub{})
	s.admManageApi = adm
	c := newParamStubContext()
	c.store["is_private"] = false // IsPrivateBool false → 跳过 cfg 分支（0xdf5ed0）
	msgs := []openai_model_entity.Message{
		{Role: "user", Content: "q"},
		{Role: "assistant", Content: "call"},
		{Role: "tool", Content: "result"},
	}
	s.reportToolCallMessages(c, msgs)
	pt, ok := c.store["behavior_post_tool"].(*entity.BehaviorSecurityItemTraceStruct)
	if !ok {
		t.Fatalf("behavior_post_tool type: %T", c.store["behavior_post_tool"])
	}
	if len(pt.Payload) != 2 || cap(pt.Payload) != 2 { // len2 @0xdf5dd2 / cap=len-idx+1=3-2+1=2 @0xdf5df0
		t.Fatalf("payload len/cap: %d/%d", len(pt.Payload), cap(pt.Payload))
	}
	if pt.Payload[0].Role != "assistant" || pt.Payload[1].Role != "tool" {
		t.Fatalf("payload slice: %+v", pt.Payload)
	}
	pollFor(t, func() bool { return adm.calls.Load() == 1 }, "ReportAgentBehavior call")
	if adm.gotReqType != "POST_TOOL" {
		t.Fatalf("reqType: %s", adm.gotReqType)
	}
	if len(adm.gotAbility) != 3 || adm.gotAbility[0] != "ABS-01" { // defaultBehaviorAuditAbility 0x2246980 {0x224c080,3,3}
		t.Fatalf("abilityList: %v", adm.gotAbility)
	}
	// postTool 回填与 panic 吞并断言属 goroutine 裸写消费面（func1 对捕获 postTool 直写，
	// 装配忠实无同步——ISSUE-P06-052 红线不加锁），-race 必然误报：移入
	// service_completions_entry_async_test.go（//go:build !race，W4/W5/W7 先例同口径）。
}

// TestReportToolCallMessagesCfgAbility — IsPrivateBool true + cfg.BehaviorAuditAbility
// 非空覆写（0xdf5f13 GetCnf + 0xdf5f78 len 门）。
func TestReportToolCallMessagesCfgAbility(t *testing.T) {
	withDispCnf(t, `{"behavior_audit_ability":["ABX-9"]}`)
	adm := &reportAdmStub{resp: &adm_manage_api_entity.AgentBehaviorResponse{}}
	s := newNotStreamService(&notStreamAdmStub{})
	s.admManageApi = adm
	c := newParamStubContext()
	c.store["is_private"] = true // 缺省 true 同效（缺键→true，0xd1a103）
	s.reportToolCallMessages(c, []openai_model_entity.Message{{Role: "user"}, {Role: "tool"}})
	pollFor(t, func() bool { return adm.calls.Load() == 1 }, "call")
	if len(adm.gotAbility) != 1 || adm.gotAbility[0] != "ABX-9" {
		t.Fatalf("cfg abilityList: %v", adm.gotAbility)
	}
}

// TestGetChatPrompt — FUNC-0xdf62a0：拼接/空结果 10123/err 透传/>3000 截断
// （格式串 19B @0x110278b；0x278b=10123 @0xdf6376；0xbb8 阈值）。
func TestGetChatPrompt(t *testing.T) {
	s := newNotStreamService(&notStreamAdmStub{})

	st := &searchStub{rst: []search_result_entity.SearchResultRst{
		{Url: "u1", Content: "c1"},
		{Url: "u2", Content: "c2"},
	}}
	s.searchRepo = st
	rst, err, code := s.GetChatPrompt(newParamStubContext(), "q")
	if err != nil || code != 0 {
		t.Fatalf("normal: (%v,%d)", err, code)
	}
	want := "[1] \"c1\"\nURL: u1\n\n[2] \"c2\"\nURL: u2\n\n" // i+1 @0xdf642b；Content@+0x10/Url@+0x00
	if rst != want {
		t.Fatalf("format: %q", rst)
	}

	st2 := &searchStub{}
	s.searchRepo = st2
	_, err, code = s.GetChatPrompt(newParamStubContext(), "q")
	if code != 10123 || err == nil || err.Error() != "reply search result empty" { // 25B @0x110a431
		t.Fatalf("empty: (%v,%d)", err, code)
	}

	st3 := &searchStub{err: &paramStubError{"boom"}, code: 7}
	s.searchRepo = st3
	_, err, code = s.GetChatPrompt(newParamStubContext(), "q")
	if code != 7 || err == nil { // err 透传 0xdf62ed
		t.Fatalf("passthrough: (%v,%d)", err, code)
	}

	// >3000 截断：单条 Content 4000 → join 超 3000 → 丢尾至 1 条仍超 → content 截断回 3000
	big := strings.Repeat("b", 4000)
	st4 := &searchStub{rst: []search_result_entity.SearchResultRst{{Url: "bu", Content: big}}}
	s.searchRepo = st4
	rst, err, code = s.GetChatPrompt(newParamStubContext(), "q")
	if err != nil || code != 0 {
		t.Fatalf("oversize: (%v,%d)", err, code)
	}
	if len(rst) != 3000 { // len(content)-(len(rst)-3000) → 重拼回 0xbb8
		t.Fatalf("truncated len: %d", len(rst))
	}
	if !strings.HasPrefix(rst, "[1] \"") || !strings.HasSuffix(rst, "URL: bu\n\n") {
		t.Fatalf("truncated shape: %q...", rst[:40])
	}
}

// evalStreamService — 流式支路测试装配（真实 sse.Server；W8B 真核交付后 goroutine 走
// audit=false 直通 → 模型分发；全断言面移 !race 文件——见上方流式注释块）。
func evalStreamService(t *testing.T) (*service, *mockContext, *http.Request) {
	t.Helper()
	svc := New(&paramStubCache{}, &sse.Server{})
	s := svc.(*service)
	c := newMockContext()
	req := &http.Request{Header: http.Header{}, URL: &url.URL{},
		RemoteAddr: "127.0.0.1:12345"}
	c.withRequest(req)
	return s, c, req
}

// 流式支路真核端到端断言面已整体移至 service_completions_entry_async_test.go
// （!race 分面，R5U P1-3 整改：入口级流式测试驱动的内核 goroutine 生命周期不可 join，
// 其错误报告块对共享 mockContext.store 的裸写与主测读构成 -race 竞态、对包级配置的
// GetCnf 读与后续测试的配置写入构成跨测竞态——052 同族装配面，零新增锁；W4/W5/W7
// 先例同口径）。-race 文件仅保留同步面（SetParamsFail 信封 + 两个非流式分发端到端）。

func TestCompletionsEvalStreamSetParamsFail(t *testing.T) {
	svc := New(&paramStubCache{}, &sse.Server{})
	s := svc.(*service)
	c := newMockContext()
	c.withRequest(&http.Request{Header: http.Header{}, URL: &url.URL{Scheme: "http", Host: "h", RawQuery: "a=%zz"}, RemoteAddr: "127.0.0.1:1"})
	cf := false
	stream := true
	reply, err, code := s.CompletionsEval(c, CompletionsEvalParam{ContentFilter: &cf, Stream: &stream})
	if reply != nil || code != 10111 || err == nil { // setStreamParams 失败 0x277f=10111
		t.Fatalf("envelope: (%v,%v,%d)", reply, err, code)
	}
	if v := c.store["status"]; v != "10111" { // streamEnvFail FormatInt 面
		t.Fatalf("status: %v", v)
	}
	if v := c.store["http_code"]; v != 500 { // 静态装箱 @0x1af1148 {0x1f4,0x1ad}
		t.Fatalf("http_code: %v", v)
	}
	if _, ok := c.store["reply_rst"]; !ok { // getErrorEventDataFromErrCode 面 0xdf6e40
		t.Fatalf("reply_rst missing")
	}
}

// TestCompletionsEvaluateNotStreamDispatch / Eval — 非流式直通端到端（入口 0xdf70eb/
// 0xdf8288 rel32 自证 → W8B 实体核主路径）：无前缀模型 → getModelParam* 全零 →
// content=nil → 空串信封 {"","success","success"}（S10 Set(status,"0")/S12 尾帧）。
// 合并轮整改：W8A 初版为前向 panic 露桩钉扎，W8B 真核交付后改真实信封断言。
func TestCompletionsEvaluateNotStreamDispatch(t *testing.T) {
	s, _, _ := newEvalServer(t, "w8a-dispatch-evaluate")
	s.admManageApi = &fakeAdmPipe{}
	s.soModel = &fakeSoModelEval{} // 模型仓出站桩：入口覆写 p.Model="360GPT_S2_V9" → S8 必走 soModel 分发
	cf := false                    // 审核门 false 直通（audit=false），与 W8B plain-path 同面；路由断言不依赖敏感链
	stream := false
	mc := newMockContext()
	mc.Set("is_content_filter", false)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	reply, err, code := s.CompletionsEvaluate(mc, CompletionsEvaluateParam{ContentFilter: &cf, Stream: &stream})
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d, want nil/0", err, code)
	}
	var rst openai_model_entity.OpenaiForEvaluateResponse
	if err := json.Unmarshal(reply, &rst); err != nil {
		t.Fatalf("reply not a frame: %v", err)
	}
	if rst.Status != "success" || rst.Reason != "success" {
		t.Fatalf("frame = %+v, want success/success", rst)
	}
	if got := mc.store["status"]; got != "0" { // S10 Set(status,"0")（0xe13155 门内）
		t.Fatalf("status = %v, want \"0\"", got)
	}
}

func TestCompletionsEvalNotStreamDispatch(t *testing.T) {
	s, _, _ := newEvalServer(t, "w8a-dispatch-evaleval")
	s.admManageApi = &fakeAdmPipe{}
	s.soModel = &fakeSoModelEval{} // 同上：Eval 入口无 Model 覆写（asm 0x10f9d89 零引用），此处桩仍兜出站
	cf := false                    // 审核门 false 直通（audit=false），与 W8B plain-path 同面；路由断言不依赖敏感链
	stream := false
	mc := newMockContext()
	mc.Set("is_content_filter", false)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	reply, err, code := s.CompletionsEval(mc, CompletionsEvalParam{ContentFilter: &cf, Stream: &stream})
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d, want nil/0", err, code)
	}
	// ForEval 侧信封 = OpenaiForEvalResponse 72B（0x1042020，无 Reply 字段）——【W8 外审勘误（S-20261210-017）】
	// 初稿误用 OpenaiForEvaluateResponse（ForEvaluate 侧 88B），未锁定两变体分型差异
	var rst openai_model_entity.OpenaiForEvalResponse
	if err := json.Unmarshal(reply, &rst); err != nil {
		t.Fatalf("reply not a frame: %v", err)
	}
	if rst.Status != "success" || rst.Reason != "success" {
		t.Fatalf("frame = %+v, want success/success", rst)
	}
	if got := mc.store["status"]; got != "0" { // S10 Set(status,"0")（0xe147e8 区对位）
		t.Fatalf("status = %v, want \"0\"", got)
	}
}

func errStr(v any) string {
	switch x := v.(type) {
	case error:
		return x.Error()
	case string:
		return x
	}
	return ""
}
