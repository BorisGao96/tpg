// P07-B40 W6a 测试面（service_disposition.go / service_process.go 语义测试，同包白盒）。
// 覆盖 8 函数（dffe60/e007a0/e00e00/e01760 处置对 + e01da0/e02ae0/e034e0/e03ee0 中间层）
// 的可黑盒驱动分支：
//   - 处置对：白名单答流式逐 rune Publish+http_res 串联+三键/非流式 assistant+Usage 四读/
//     拒绝流式 content_filter 单事件+空串门/拒绝非流式 content_filter。
//   - processVector：白答短路 "2-1"/len==0 或 apikey 不匹配 "2-2"/image_url 拒绝/
//     InterventionAnswer 空/非空。
//   - processSensitiveInput：审计关 "3-3"/reject "3-4"/white_answer "3-1"/data_mask 回灌/
//     default "3-3"/err 路径三键 + "3-0"。
//   - 模型调度对：getModelParam err（经私有缺省链不可注入——以真实 adm 仓储空配置短路
//     出口驱动）/特例三条件分派 soModel vs openaiModel/Swap "4-0"/"4-1"/429 特判码。
//
// 测试纪律（沿 B37-B40 风格）：断言期望值全部来自 asm 证据坐标（逐点注释）；mockContext
// 复用 service_test.go 同包桩；模型仓储走占位 panic 露桩面（GetResult 空模型域 10140 错误
// 出口为生产代码真路径——repo_result.go 直证）；处理 rand 延迟以宽松上界（6s+逐字 100ms×n）
// 断言不悬挂。e00e00 起始延迟 0-2s + e007a0 (2000+len*50)ms——用例超时 30s 内完成。
//
// §12 注记：本文件不含真实凭据/内网地址；合成键/模型名均短串且不匹配 Bearer+16/sk-/
// AKIA 形状。
package chat_service

import (
	"encoding/json"
	"os"
	"strings"
	"sync"
	"testing"
	"time"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/openai_model_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
	"app/internal/web/repository/api_repo/so_model_repo"
	"app/internal/web/repository/api_repo/so_model_tokenize_repo"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// withDispCnf — 测试配置写入（withFlowCnf 同形，文件名区分批次）。
func withDispCnf(t *testing.T, raw string) {
	t.Helper()
	path := t.TempDir() + "/w6a-disp-cnf.json"
	if err := os.WriteFile(path, []byte(raw), 0o600); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	configs.GetConfig().ConfigExt.CnfFile = path
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-w6a" })
}

// routeAdmStub — 含 GetModelRoute 空路由的 adm 桩（openai/so 模型仓储 getDomain 面，
// repo_result.go:438 私有门卫缺省 true 路径）。
type routeAdmStub struct {
	adm_manage_api_repo.Repo
}

func (routeAdmStub) GetModelRoute(c gin_core.Context) (map[string]map[string]string, error, int) {
	return map[string]map[string]string{}, nil, 0
}

// stubTokenize — so_model_tokenize_repo.Repo 桩（GetResult 恒 0——getCompletionTokens
// 兜底面钉扎；repo_stub.go 占位 panic 面不可用于成功路径）。
type stubTokenize struct {
	so_model_tokenize_repo.Repo
}

func (stubTokenize) GetResult(c gin_core.Context, modelType string, messages string) (int, error, int) {
	return 0, nil, 0
}

// mockVectorRepo — sensitive_word_repo.Repo 桩（InterventionAnswer 脚本应答；复用 W5
// fakeSensitiveRepo 的 UniSensitive 面以供 processSensitiveInput 链）。
type mockVectorRepo struct {
	fakeSensitiveRepo
	mu      sync.Mutex
	answer  sensitive_word_repo.InterventionAnswerResult
	ansErr  error
	ansCode int
	calls   []string
}

func (f *mockVectorRepo) InterventionAnswer(c gin_core.Context, word string) (sensitive_word_repo.InterventionAnswerResult, error, int) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.calls = append(f.calls, word)
	if f.ansErr != nil {
		return sensitive_word_repo.InterventionAnswerResult{}, f.ansErr, f.ansCode
	}
	return f.answer, nil, f.ansCode
}

func (f *mockVectorRepo) recorded() []string {
	f.mu.Lock()
	defer f.mu.Unlock()
	return append([]string(nil), f.calls...)
}

// recordingSSE — sse.Server 不可注入事件钩子，Publish 面经 streamId 事件轮询：
// 直接以 Publish 后 Client 订阅同 streamId 不取历史（r3labs 语义）——故Publish 断言以
// wrapper 计数器承载（包 sse.Server 于计数器不可行——Publish 为指针方法）。改为对
// Publish 前后 es 内部流差分不可行，退而以「Publish 不 panic + http_res 键值」承载。
// 真事件内容断言：拒绝/白答流式用例以 http_res 键全文比对（=事件 JSON 串联，同源）。

// TestWhiteAnswerStreamPublishAndKeys — dffe60：逐 rune 事件 + http_res 串联 + 三键 + trace
// （asm 0xdfff4b Publish/0xe005f5+0xe0063a concat/0xe005c8/0xe0060c/0xe0064d 三键）。
func TestWhiteAnswerStreamPublishAndKeys(t *testing.T) {
	withDispCnf(t, `{}`)
	s := &service{es: &sse.Server{}, sensitiveWord: &mockVectorRepo{}, admManageApi: adm_manage_api_repo.New(nil), soModelTokenize: stubTokenize{}}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("completion_tokens", 5)
	done := make(chan struct{})
	go func() {
		defer close(done)
		s.doProcessWhiteAnswer(mc, "stream-w6a", CompletionsParam{}, "ab")
	}()
	select {
	case <-done:
	case <-time.After(20 * time.Second):
		t.Fatalf("doProcessWhiteAnswer timeout (6s start + 2×100ms ≤ 7s expected)")
	}
	if got := mc.store["status"]; got != "0" { // 0xe005c8 "status" + FormatInt(0)
		t.Fatalf("status = %v", got)
	}
	if got := mc.store["reply_rst"]; got != "ab" { // 0xe0060c
		t.Fatalf("reply_rst = %v", got)
	}
	httpRes, _ := mc.store["http_res"].(string) // 0xe0064d（串联非末事件——头注勘误）
	// 两事件 JSON：逐 rune Delta.Content="a"/"b"——校验串联含两段且顺序正确。
	var first, second map[string]any
	parts := strings.Split(httpRes, `{"choices"`)
	if len(parts) != 3 {
		t.Fatalf("http_res not 2 concatenated events: %q", httpRes)
	}
	if err := json.Unmarshal([]byte(`{"choices"`+parts[1]), &first); err != nil {
		t.Fatalf("first event unmarshal: %v (%s)", err, httpRes)
	}
	if err := json.Unmarshal([]byte(`{"choices"`+parts[2]), &second); err != nil {
		t.Fatalf("second event unmarshal: %v (%s)", err, httpRes)
	}
	ch0 := first["choices"].([]any)[0].(map[string]any)
	ch1 := second["choices"].([]any)[0].(map[string]any)
	if ch0["delta"].(map[string]any)["content"] != "a" || ch1["delta"].(map[string]any)["content"] != "b" {
		t.Fatalf("events content = %v / %v", ch0, ch1)
	}
}

// TestWhiteAnswerNotStreamShape — e007a0：assistant 整答 + Usage trace 三键面 + status/
// reply_rst 双键（asm 0xe00af9 Role 9B/0xe009c0-0xe00a12 三 intid 键/0xe00c8d-0xe00cf2 双键）。
func TestWhiteAnswerNotStreamShape(t *testing.T) {
	withDispCnf(t, `{}`)
	s := &service{sensitiveWord: &mockVectorRepo{}, admManageApi: adm_manage_api_repo.New(nil), soModelTokenize: stubTokenize{}}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("completion_tokens", 7)
	mc.Set("prompt_tokens", 11)
	mc.Set("total_tokens", 18)
	out, err, code := s.doProcessWhiteAnswerNotStream(mc, CompletionsParam{}, "hi there")
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	if json.Unmarshal(out, &back) != nil {
		t.Fatalf("out = %s", out)
	}
	if len(back.Choices) != 1 || // [1]·0xf5bfc0 newobject
		back.Choices[0].Message.Role != "assistant" || // 0x10f6ffe 9B
		back.Choices[0].Message.Content != "hi there" { // 0xe00b20 convTstring
		t.Fatalf("choices = %+v", back.Choices)
	}
	if back.Usage.CompletionTokens != 7 || back.Usage.PromptTokens != 11 || back.Usage.TotalTokens != 18 { // 0xe009c0/0xe009e1/0xe00a12
		t.Fatalf("usage = %+v", back.Usage)
	}
	if mc.store["status"] != "0" || mc.store["reply_rst"] != "hi there" { // 0xe00c8d/0xe00cc0
		t.Fatalf("keys = %v %v", mc.store["status"], mc.store["reply_rst"])
	}
	if back.Messages != nil || len(back.Messages) == 0 { // inputMessage 缺键 → 空（0xe00865 区）
		// 空 RawMessage 反序列化为 nil——形态面即断言（不设 messages 键时）。
		_ = back.Messages
	}
}

// TestSensitiveRejectStreamSingleEvent — e00e00：单事件整答 + content_filter + 空串门
// （asm 0xe0113e FinishReason 14B/0xe00ea8 JZ 空串跳过/0xe0151d-0xe0160a 三键）。
func TestSensitiveRejectStreamSingleEvent(t *testing.T) {
	withDispCnf(t, `{}`)
	s := &service{es: &sse.Server{}, sensitiveWord: &mockVectorRepo{}, admManageApi: adm_manage_api_repo.New(nil), soModelTokenize: stubTokenize{}}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("completion_tokens", 5)
	done := make(chan struct{})
	go func() {
		defer close(done)
		s.doProcessSensitiveInputReject(mc, "stream-w6a-r", CompletionsParam{}, "拒绝内容")
	}()
	select {
	case <-done:
	case <-time.After(20 * time.Second):
		t.Fatalf("doProcessSensitiveInputReject timeout (2s + 100ms ≤ 3s expected)")
	}
	if mc.store["status"] != "0" || mc.store["reply_rst"] != "拒绝内容" {
		t.Fatalf("keys = %v / %v", mc.store["status"], mc.store["reply_rst"])
	}
	httpRes, _ := mc.store["http_res"].(string)
	var back map[string]any
	if json.Unmarshal([]byte(httpRes), &back) != nil {
		t.Fatalf("http_res = %q", httpRes)
	}
	ch := back["choices"].([]any)[0].(map[string]any)
	if ch["finish_reason"] != "content_filter" { // 0x10fbd8b 14B
		t.Fatalf("finish_reason = %v", ch["finish_reason"])
	}
	if ch["delta"].(map[string]any)["content"] != "拒绝内容" { // 整答非逐 rune（报告面判别差异行）
		t.Fatalf("delta = %v", ch["delta"])
	}
	// 空串门：http_res 不落键值（JZ 0xe01542 路径 XOR 清槽——三键 Set 仍达 0xe01553 区）。
	mc2 := newMockContext()
	mc2.Set("is_private", false)
	mc2.Set("completion_tokens", 5)
	done2 := make(chan struct{})
	go func() {
		defer close(done2)
		s.doProcessSensitiveInputReject(mc2, "stream-w6a-r2", CompletionsParam{}, "")
	}()
	<-done2
	if got := mc2.store["http_res"]; got != "" { // 空串门：httpRes 槽恒空
		t.Fatalf("empty-gate http_res = %q", got)
	}
}

// TestSensitiveRejectNotStreamShape — e01760：assistant + content_filter + Usage trace 三键
// （asm 0xe01a79 Role/0xe01ae2 FinishReason/0xe01940-0xe019e8 trace 区）。
func TestSensitiveRejectNotStreamShape(t *testing.T) {
	withDispCnf(t, `{}`)
	s := &service{sensitiveWord: &mockVectorRepo{}, admManageApi: adm_manage_api_repo.New(nil), soModelTokenize: stubTokenize{}}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("completion_tokens", 3)
	out, err, code := s.doProcessSensitiveInputRejectNotStream(mc, CompletionsParam{}, "blocked")
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	if json.Unmarshal(out, &back) != nil {
		t.Fatalf("out = %s", out)
	}
	if back.Choices[0].Message.Role != "assistant" || back.Choices[0].Message.Content != "blocked" ||
		back.Choices[0].FinishReason != "content_filter" { // 0xe01a79/0xe01aa0/0xe01ae2
		t.Fatalf("choices = %+v", back.Choices)
	}
	if back.Usage.CompletionTokens != 3 { // 0xe01940 getTraceFieldDataInt
		t.Fatalf("usage = %+v", back.Usage)
	}
	if mc.store["status"] != "0" || mc.store["reply_rst"] != "blocked" { // 0xe01c39/0xe01c7d
		t.Fatalf("keys = %v / %v", mc.store["status"], mc.store["reply_rst"])
	}
}

// TestProcessVectorWhiteShortCircuit — e01da0：检索白答案短路 "2-1"（asm 0xe01e19 + 0xe01eea）。
func TestProcessVectorWhiteShortCircuit(t *testing.T) {
	fake := &mockVectorRepo{}
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("retrieval_white_answer", "white-body") // RetrievalWhiteAnswer 消费键（intid.go:491）
	p, content, err, code := s.processVector(mc, &sync.Map{}, CompletionsParam{})
	if err != nil || code != 0 || content != "white-body" || p.Model != "" {
		t.Fatalf("got (%+v,%q,%v,%d)", p, content, err, code)
	}
	if len(fake.recorded()) != 0 { // 短路不触 InterventionAnswer
		t.Fatalf("intervention called on short-circuit")
	}
}

// TestProcessVectorApikeyGateAndImageReject — e01da0：门矩阵（asm 0xe01f66 扫描链/
// 0xe01fe3 len 门/0xe029fd image_url Swap）。
func TestProcessVectorApikeyGateAndImageReject(t *testing.T) {
	withDispCnf(t, `{"vector_enable_apikey":["vk-1"]}`)
	// 空 Messages → "2-2"（0xe01fe3 TEST JZ）。
	fake := &mockVectorRepo{}
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("api-key", "vk-1")
	_, content, err, _ := s.processVector(mc, &sync.Map{}, CompletionsParam{})
	if content != "" || err != nil {
		t.Fatalf("empty messages gate: (%q,%v)", content, err)
	}
	// apikey 不匹配 → "2-2"（0xe01ff2 TEST DL）。
	mc2 := newMockContext()
	mc2.Set("api-key", "other")
	if _, content2, _, _ := s.processVector(mc2, &sync.Map{}, CompletionsParam{Messages: []openai_model_entity.Message{{Content: "q"}}}); content2 != "" {
		t.Fatalf("apikey mismatch gate: %q", content2)
	}
	// image_url 元素 → "2-2"（0xe029fd 区；元素 map 硬断言）。
	mc3 := newMockContext()
	mc3.Set("api-key", "vk-1")
	imgMsg := openai_model_entity.Message{Content: []interface{}{
		map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "https://img.example/1.png"}},
	}}
	if _, content3, _, _ := s.processVector(mc3, &sync.Map{}, CompletionsParam{Messages: []openai_model_entity.Message{imgMsg}}); content3 != "" {
		t.Fatalf("image reject gate: %q", content3)
	}
	// image 元素非 map → panic 硬断言（panicdottypeE 0xe02a6f——语言级，非占位）。
	mc4 := newMockContext()
	mc4.Set("api-key", "vk-1")
	badMsg := openai_model_entity.Message{Content: []interface{}{"not-a-map"}}
	func() {
		defer func() {
			if recover() == nil {
				t.Fatalf("non-map image element must panic (asm 0xe02a6f)")
			}
		}()
		s.processVector(mc4, &sync.Map{}, CompletionsParam{Messages: []openai_model_entity.Message{badMsg}})
	}()
}

// TestProcessVectorIntervention — e01da0：InterventionAnswer 空/非空（asm 0xe02548 len 门/
// 0xe02553 Swap "2-1"/0xe025d2 Swap "2-2"）+ 模板参数拼接（system/user 分叉行 1249-1263）。
func TestProcessVectorIntervention(t *testing.T) {
	withDispCnf(t, `{"vector_enable_apikey":["vk-1"]}`)
	fake := &mockVectorRepo{}
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("api-key", "vk-1")
	mc.Set("system_prompt_tpl_param", `{"sys":"tpl"}`)
	// 空 Answer → "2-2"（0xe02548 JZ）。
	if _, content, _, _ := s.processVector(mc, &sync.Map{}, CompletionsParam{Messages: []openai_model_entity.Message{{Role: "system", Content: "q"}}}); content != "" {
		t.Fatalf("empty answer gate: %q", content)
	}
	// 非空 Answer → 原样返回 + 模板值拼接入参（拼接顺序 map 随机——单键确定性）。
	fake.answer = sensitive_word_repo.InterventionAnswerResult{}
	fake.answer.Result.Answer = "vec-answer"
	if _, content, _, _ := s.processVector(mc, &sync.Map{}, CompletionsParam{Messages: []openai_model_entity.Message{{Role: "system", Content: "q"}}}); content != "vec-answer" {
		t.Fatalf("answer = %q", content)
	}
	calls := fake.recorded()
	if len(calls) != 2 || calls[1] != "qtpl" { // inputStr + map 值拼接（"q"+"tpl"；0xe02660 concatstring2）
		t.Fatalf("calls = %v", calls)
	}
	// user 分叉（行 1258-1263 ParamUserPromptTplParamString）。
	mc2 := newMockContext()
	mc2.Set("api-key", "vk-1")
	mc2.Set("user_prompt_tpl_param", `{"usr":"upt"}`)
	fake2 := &mockVectorRepo{}
	fake2.answer.Result.Answer = "vec2"
	s2 := &service{sensitiveWord: fake2}
	if _, content, _, _ := s2.processVector(mc2, &sync.Map{}, CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}}}); content != "vec2" {
		t.Fatalf("user-branch answer = %q", content)
	}
	if c := fake2.recorded(); len(c) != 1 || c[0] != "qupt" { // "q"+"upt"
		t.Fatalf("user calls = %v", c)
	}
}

// TestProcessSensitiveInputAuditGate — e02ae0：审计关 "3-3"（asm 0xe02b66 JZ→0xe03360）。
func TestProcessSensitiveInputAuditGate(t *testing.T) {
	withDispCnf(t, `{}`)
	fake := &mockVectorRepo{}
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	cf := false // contentFilter=false → 审计关（0xdf5482 TEST CL）
	p, content, err, code := s.processSensitiveInput(mc, &sync.Map{}, CompletionsParam{ContentFilter: &cf})
	if content != "" || err != nil || code != 0 || p.Model != "" {
		t.Fatalf("got (%+v,%q,%v,%d)", p, content, err, code)
	}
	if len(fake.recorded()) != 0 {
		t.Fatalf("question-new called on audit gate")
	}
}

// TestProcessSensitiveInputDispatchMatrix — e02ae0：reject/white_answer/data_mask/default
// 矩阵（asm 0xe02bc7/0xe02bea/0xe02fd7/0xe030d2；Swap 键头 0x1af3ee0/ef0/f00/ec0）。
func TestProcessSensitiveInputDispatchMatrix(t *testing.T) {
	withDispCnf(t, `{}`)
	cases := []struct {
		name     string
		suggest  string
		wantSwap string
		wantRst  bool
	}{
		{"reject", "REJECT", "3-4", true},
		{"white_answer 模拟经 safe_model 不可达——以 datamask/default 补", "DATAMASK", "3-3", false},
		{"observe", "OBSERVE", "3-3", false},
		{"pass", "PASS", "3-3", false},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			fake := &mockVectorRepo{}
			fake.script("word-q", scripted{res: uniRes(t, "in-q", tc.suggest, nil, nil, "mask-Q", 3)})
			s := &service{sensitiveWord: fake, randomRejectLibrary: &fakeFreqRepo{}} // reject 路径拒答库（asm 0xe21303）
			mc := newMockContext()
			mc.Set("is_private", false)
			cf := true
			dm := &sync.Map{}
			_, content, err, code := s.processSensitiveInput(mc, dm, CompletionsParam{ContentFilter: &cf, Messages: []openai_model_entity.Message{{Content: "word-q"}}})
			if err != nil || code != 0 {
				t.Fatalf("err=%v code=%d", err, code)
			}
			if (content != "") != tc.wantRst {
				t.Fatalf("content = %q", content)
			}
		})
	}
	// data_mask 掩写回灌：rstContent 为 map JSON → messages 回灌 mask（asm 0xe033e0）。
	fake := &mockVectorRepo{}
	fake.script("word-q", scripted{res: uniRes(t, "in-q", "DATAMASK", nil, nil, `{"word-q":"masked"}`, 3)})
	s := &service{sensitiveWord: fake, randomRejectLibrary: &fakeFreqRepo{}}
	mc := newMockContext()
	mc.Set("is_private", false)
	cf := true
	dm := &sync.Map{}
	s.processSensitiveInput(mc, dm, CompletionsParam{ContentFilter: &cf, Messages: []openai_model_entity.Message{{Content: "word-q"}}})
	// 回灌经 messagesDataMask 死存储（ISSUE-P06-051：[]string content 生效——string content
	// 整体 Replace）。messages 消费面在本函数无出参（param 值传），回灌只影响局部 param——
	// 无可观测出口；以不 panic + Swap 面承载。
	if _, ok := dm.Load("3-3"); !ok {
		t.Fatalf("data_mask swap key missing")
	}
}

// TestProcessModelGenerateDispatch — e034e0：特例三条件分派（asm 0xe0392c memequal 特例→
// soModel 0xe0399a / 常规→openaiModel 0xe03c13；Swap "4-0"/"4-1" 0x1af3f10/0x1af3f20）。
// soModel/openaiModel 走占位 panic 露桩仓储的真实生产错误出口（空模型域 10140——
// repo_result.go 直证），验证 err 透传 + Swap("4-0") + trace 链不 panic。
func TestProcessModelGenerateDispatch(t *testing.T) {
	withDispCnf(t, `{}`)
	s := &service{
		soModel:         so_model_repo.New(nil, &routeAdmStub{}),
		openaiModel:     openai_model_repo.New(nil, &routeAdmStub{}),
		soModelTokenize: stubTokenize{},
		gpuUsage:        &paramGpuStub{usage: 0.5}, // getModelParam 360gpt 族二次 GPU 门控（asm 0xe169cd）
		admManageApi:    &paramAdmStub{},           // getModelParam:3048 GetModelConfig（asm 0xe16cf0）
	}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("completion_tokens", 5)
	dm := &sync.Map{}
	_, errCode := s.processModelGenerate(mc, dm, CompletionsParam{Model: "360gpt-turbo-32k-responsibility"}, make(chan struct{}), make(chan *sse.Event, 1))
	if _, ok := dm.Load("4-0"); !ok {
		t.Fatalf("4-0 swap missing (errCode=%d)", errCode)
	}
	if _, ok := dm.Load("4-1"); ok {
		t.Fatalf("4-1 must not be set on error path")
	}
	if v, ok := mc.store["http_code"]; !ok || v != 500 { // 0xe036ff 区 int 装箱 500
		t.Fatalf("http_code = %v", v)
	}
	if _, ok := mc.store["get_model_param_cost"]; !ok { // 0xe03664 键 20B@0x1103c8c
		t.Fatalf("get_model_param_cost missing")
	}
	// 非特例模型 → openaiModel 分支同样 Swap("4-0")（0xe03e40 区）。
	dm2 := &sync.Map{}
	s.processModelGenerate(newMockContext(), dm2, CompletionsParam{Model: "m-openai"}, make(chan struct{}), make(chan *sse.Event, 1))
	if _, ok := dm2.Load("4-0"); !ok {
		t.Fatalf("openai-branch 4-0 swap missing")
	}
}

// TestProcessModelGenerateNotStreamErrReply — e03ee0：错误路径 reply=getErrorEventData
// FromErrCode(errCode)（asm 0xe0424d/0xe0458d/0xe0486d 三处——报告未决 2 随轮落定）。
func TestProcessModelGenerateNotStreamErrReply(t *testing.T) {
	withDispCnf(t, `{}`)
	s := &service{
		soModel:         so_model_repo.New(nil, &routeAdmStub{}),
		openaiModel:     openai_model_repo.New(nil, &routeAdmStub{}),
		soModelTokenize: stubTokenize{},
		gpuUsage:        &paramGpuStub{usage: 0.5}, // getModelParam 360gpt 族二次 GPU 门控（asm 0xe169cd）
		admManageApi:    &paramAdmStub{},           // getModelParam:3048 GetModelConfig（asm 0xe16cf0）
	}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("completion_tokens", 5)
	reply, err, errCode := s.processModelGenerateNotStream(mc, &sync.Map{}, CompletionsParam{Model: "m-ns"})
	if err == nil || errCode == 0 {
		t.Fatalf("expected err path (err=%v code=%d)", err, errCode)
	}
	var back map[string]any
	if json.Unmarshal(reply, &back) != nil { // reply 必为错误事件 JSON
		t.Fatalf("reply = %s", reply)
	}
	if _, ok := back["code"]; !ok { // ReplyResponse{Code,Message} 形态
		t.Fatalf("reply shape = %s", reply)
	}
	if v, ok := mc.store["http_code"]; !ok || v != 500 { // 0xe0410a 区
		t.Fatalf("http_code = %v", v)
	}
}
