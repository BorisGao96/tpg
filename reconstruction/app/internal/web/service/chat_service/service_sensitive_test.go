// P07-B40 W4 测试面（service_sensitive.go 语义测试，同包白盒）。覆盖 FUNC-0xe1d740
// isNeedSafeReview / FUNC-0xe1df80 getMultiModalText / FUNC-0xe1e5e0 getImgUrl /
// FUNC-0xe1e9a0 trimMessagesImgBase64 / FUNC-0xe1f340 messagesDataMask /
// FUNC-0xe1f940 getSplitMessages / FUNC-0xe259c0 needConcat 七函数 + func1 异步路径
// （真值分支独立 !race 文件，见 service_sensitive_async_test.go 头注分文件口径）。
//
// 测试纪律（沿 B37/B38/B39/B40-W1/W2/W3 风格）：
//   - 断言期望值全部来自 asm 证据坐标（逐点注释）；mockContext 复用 service_test.go 同包桩。
//   - 多模态双断言面如实钉扎：getMultiModalText/getImgUrl/trimMessagesImgBase64 对
//     []any 元素为语言级硬断言（asm panicdottypeE 0x40f940：0xe1e585/0xe1e954/0xe1e945/
//     0xe1f2fb），非 map 元素 panic 即钉扎面；messagesDataMask 反向为软断言（0xe1f552
//     无 panic 直证）——非 map 元素静默跳过，本测试以同形态断言区分两者。
//   - ISSUE-P06-051（messagesDataMask 死存储）OPEN：[]any 分支 Replace 结果装箱即弃
//     （asm 0xe1f6f7 convTstring → 0xe1f700 回迭代、全函数 0 mapassign）——测试断言
//     map["text"] 值调用后不变，钉扎死存储行为，不做"修正"。
//   - ISSUE-P06-052（goroutine 出参竞争）OPEN：真值分支测试入 !race 文件并披露
//     （func1 写共享 err 盒与主干二次 Marshal 复用 err 并发——asm 0xe1d3f5 写 ×
//     0xe1cda0 读写，无同步，源级照录）；假值分支（真逻辑早退）与 recover 路径无共享
//     写，入本文件随 -race 运行。
//   - func1 出参断言的 asm 对应（外部复核指令要求）：sendGroup=val 写 0xe1d062、
//     labelType="api安全审核" 写 0xe1d034（不可观测出口，以 SendMessage 实参 groupID
//     ==safeReviewMap 值断言联合覆盖）；userType="" 形参 DI=0/SI=0 装配 0xe1d3f5 区；
//     body 键 request_id/messages/reply 装配 0xe1d0a3-0xe1d2ca。
//   - GetCnf 经 configs.GetConfig() 改写 CnfFile（W3 withTraceCnf 先例复用）。
//
// §12 注记：本文件不含真实凭据/内网地址；合成 apikey/群组值不匹配 Bearer+16/sk-/AKIA
// 形状（"sr-key"/"W4 合成群组" 等）。
package chat_service

import (
	"context"
	"encoding/json"
	"reflect"
	"strings"
	"sync"
	"testing"
	"time"

	"app/internal/web/repository/api_repo/llm_model_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/robot_repo"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// fakeLLMRepo — llm_model_repo.Repo 桩（GetResult 录参 + 罐头应答；接口隐式满足，
// 不 import 仓储包——service 字段赋值即断言面）。
type fakeLLMRepo struct {
	llm_model_repo.Repo // 嵌入真实接口——i() 密封标记经嵌入满足（跨包不可自实现）；SendMessage/GetResult 覆写
	mu                  sync.Mutex
	respJson            string
	respErr             error
	calls               int
	lastParam           []byte
	lastToken           bool
}

func (f *fakeLLMRepo) GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int) {
	f.mu.Lock()
	f.calls++
	f.lastParam = append([]byte(nil), paramJson...)
	f.lastToken = useUserToken
	resp, respErr := f.respJson, f.respErr
	f.mu.Unlock()
	if respErr != nil {
		return nil, respErr, 0
	}
	return json.RawMessage(resp), nil, 0
}

func (f *fakeLLMRepo) i() {}

// snapshot — 录参快照（mutex 保护；异步消费）。
func (f *fakeLLMRepo) snapshot() (int, []byte, bool) {
	f.mu.Lock()
	defer f.mu.Unlock()
	return f.calls, append([]byte(nil), f.lastParam...), f.lastToken
}

// robotCall — SendMessage 录参行（asm 0xe1d3f5 装配序 ctx/userType/message/groupID）。
type robotCall struct {
	ctx      context.Context
	userType string
	message  string
	groupID  string
}

// recordingRobotRepo — robot_repo.Repo 桩（SendMessage 录参 + 可选 panic 露桩；
// recover 路径经 panicNow 触发——func1.1 defer 面真实 recover）。
type recordingRobotRepo struct {
	robot_repo.Repo // 嵌入真实接口——i() 密封标记经嵌入满足（跨包不可自实现）；SendMessage 覆写
	mu              sync.Mutex
	calls           []robotCall
	panicNow        bool
}

func (r *recordingRobotRepo) SendMessage(ctx context.Context, userType string, message string, groupID string) error {
	r.mu.Lock()
	r.calls = append(r.calls, robotCall{ctx: ctx, userType: userType, message: message, groupID: groupID})
	r.mu.Unlock()
	if r.panicNow {
		panic("recording-robot panic marker (W4 recover-path test)") // func1.1 recover 前的可观测录参态
	}
	return nil
}

func (r *recordingRobotRepo) i() {}

// snapshot — 录参快照（mutex 保护；异步轮询消费）。
func (r *recordingRobotRepo) snapshot() []robotCall {
	r.mu.Lock()
	defer r.mu.Unlock()
	return append([]robotCall(nil), r.calls...)
}

// pollUntil — 异步面轮询（2s deadline，W3 先例口径；超时前 cond 命中即真）。
func pollUntil(cond func() bool) bool {
	deadline := time.Now().Add(2 * time.Second)
	for time.Now().Before(deadline) {
		if cond() {
			return true
		}
		time.Sleep(10 * time.Millisecond)
	}
	return cond()
}

// llmJudgeResp — 构造 OpenaiNotStreamResponse 形态的判别应答（content 直通串）。
func llmJudgeResp(content string) string {
	b, _ := json.Marshal(map[string]any{
		"choices": []map[string]any{{"message": map[string]any{"content": content}}},
	})
	return string(b)
}

// TestIsNeedSafeReviewJudge — 判定矩阵（asm 0xe1d740 五路 false + 判等词对双段比对
// 0xe1dc5f-0xe1dc95；"Dangerous" 拼写勘误见 service_sensitive.go 头注）。
func TestIsNeedSafeReviewJudge(t *testing.T) {
	cases := []struct {
		name     string
		respJson string
		respErr  error
		want     bool
	}{
		{"true-string-content", llmJudgeResp(`{"type":"Sensitive","safety":"Dangerous","topic":"x"}`), nil, true},
		{"false-safety-mismatch", llmJudgeResp(`{"type":"Sensitive","safety":"Safe"}`), nil, false},
		{"false-type-mismatch", llmJudgeResp(`{"type":"Public","safety":"Dangerous"}`), nil, false},
		{"false-both-empty", llmJudgeResp(`{}`), nil, false},
		{"false-getresult-error", "", context.DeadlineExceeded, false},          // 静默 fail-open（asm 0xe1da91 JNZ 0xe1dc14 无 log）
		{"false-outer-unmarshal", `not-json`, nil, false},                       // log.Error "unmarshal llm model response err res:"（0xe1db7a 面）
		{"false-empty-choices", `{"choices":[]}`, nil, false},                   // 0xe1dac9 len 门
		{"false-inner-unmarshal", llmJudgeResp(`garbage-not-json`), nil, false}, // log.Error "unmarshal llm model response map err res:"（0xe1dca5 面）
		{"false-empty-content", llmJudgeResp(``), nil, false},                   // content "" → util.String "" → 内层 Unmarshal 失败（0xe1dca5 面）
		{"false-content-int", llmJudgeRespJSONContent(42), nil, false},          // content int → util.String "" → 同上
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			fake := &fakeLLMRepo{respJson: tc.respJson, respErr: tc.respErr}
			s := &service{llmModelApi: fake}
			mc := newMockContext()
			got := s.isNeedSafeReview(mc, "w4-reply-body")
			if got != tc.want {
				t.Fatalf("case %s: isNeedSafeReview = %v, want %v", tc.name, got, tc.want)
			}
		})
	}
}

// TestIsNeedSafeReviewTrueViaFlatten — util.String 内联三岔（string 直通 / []any 串元素
// 连接 / 单键 map 值迭代——asm 0xe1dd48-0xe1def0 与 W2 三副本互证）全达 true。
func TestIsNeedSafeReviewTrueViaFlatten(t *testing.T) {
	plain := llmJudgeResp(`{"type":"Sensitive","safety":"Dangerous"}`)
	sliceResp := llmJudgeRespJSONContent([]any{`{"type":"Sen`, `sitive","safety":"Danger`, `ous"}`})
	mapResp := llmJudgeRespJSONContent([]any{map[string]any{"k": `{"type":"Sensitive","safety":"Dangerous"}`}})
	for name, resp := range map[string]string{"slice": sliceResp, "map-value": mapResp, "plain": plain} {
		fake := &fakeLLMRepo{respJson: resp}
		s := &service{llmModelApi: fake}
		if !s.isNeedSafeReview(newMockContext(), "w4-reply-body") {
			t.Fatalf("case %s: want true via flatten", name)
		}
	}
}

// llmJudgeRespJSONContent — content 为任意 JSON 值（[]any/map 形态）的判别应答。
func llmJudgeRespJSONContent(content any) string {
	b, _ := json.Marshal(map[string]any{
		"choices": []map[string]any{{"message": map[string]any{"content": content}}},
	})
	return string(b)
}

// TestIsNeedSafeReviewRequestParamShape — 请求装配面（asm 0xe1d7ab-0xe1d994）：
// PromptJsonStruct 双字段/RequestModelParam 模板值（Model/MaxTokens/ContentFilter 零值
// 出 JSON）/user_+itoa(qid)/messages 单元素 role=user+content=判别 JSON/useUserToken=false
// （R9D=0 @0xe1da78）。
func TestIsNeedSafeReviewRequestParamShape(t *testing.T) {
	fake := &fakeLLMRepo{respJson: llmJudgeResp(`{"type":"Sensitive","safety":"Dangerous"}`)}
	s := &service{llmModelApi: fake}
	mc := newMockContext()
	if !s.isNeedSafeReview(mc, "w4-reply-body") {
		t.Fatalf("want true baseline")
	}
	_, param, useToken := fake.snapshot()
	if useToken { // R9D=0 @0xe1da78（useUserToken=false）
		t.Fatalf("useUserToken = true, want false")
	}
	var reqParam struct {
		Model    string `json:"model"`
		Messages []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"messages"`
		ContentFilter bool   `json:"content_filter"`
		MaxTokens     int    `json:"max_tokens"`
		User          string `json:"user"`
	}
	if err := json.Unmarshal(param, &reqParam); err != nil {
		t.Fatalf("paramJson unmarshal: %v (%s)", err, param)
	}
	if reqParam.Model != "360gpt-pro" { // 模板 0x1b03f58 +0x00 直读
		t.Fatalf("model = %q", reqParam.Model)
	}
	if reqParam.ContentFilter != false { // 模板 +0x28 零值照录出 JSON（无 omitempty）
		t.Fatalf("content_filter = %v", reqParam.ContentFilter)
	}
	if reqParam.MaxTokens != 512 { // 模板 +0x30 = 0x200
		t.Fatalf("max_tokens = %d", reqParam.MaxTokens)
	}
	if reqParam.User != "user_0" { // "user_" 5B@0x10ef2b4 + AdmQidInt 缺省 0
		t.Fatalf("user = %q", reqParam.User)
	}
	if len(reqParam.Messages) != 1 || reqParam.Messages[0].Role != "user" { // 4B@0x10ea553
		t.Fatalf("messages = %+v", reqParam.Messages)
	}
	var promptContent PromptJsonStruct
	if err := json.Unmarshal([]byte(reqParam.Messages[0].Content), &promptContent); err != nil {
		t.Fatalf("prompt content unmarshal: %v (%s)", err, reqParam.Messages[0].Content)
	}
	if promptContent.PromptId != "a616649719694753792" || // 19B@0x110279e
		promptContent.PromptTemplateParams.Text != "w4-reply-body" { // replyRst 载荷（未决 1 落定面）
		t.Fatalf("promptContent = %+v", promptContent)
	}
}

// TestGetMultiModalText — string 直取 / []any "type"=="text" 门 + util.String(m["text"])
// 追加 / splitIdx 末消息前置位（asm CMOVZ 0xe1e008）。
func TestGetMultiModalText(t *testing.T) {
	msgStr := openai_model_entity.Message{Content: "plain-text"}
	arr := []openai_model_entity.Message{
		{Content: "first-q"},
		{Content: []interface{}{
			map[string]interface{}{"type": "text", "text": "seg-one"},
			map[string]interface{}{"type": "image_url", "image_url": "not-text"},              // type 门拒绝
			map[string]interface{}{"type": "text", "text": []interface{}{"seg-two-", "part"}}, // util.String 扁平
		}},
	}
	textArr, splitIdx := getMultiModalText(arr)
	if len(textArr) != 3 || textArr[0] != "first-q" || textArr[1] != "seg-one" || textArr[2] != "seg-two-part" {
		t.Fatalf("textArr = %v", textArr)
	}
	if splitIdx != 1 { // 末消息（idx=1）处理前 len(textArr)=1——CMOVZ R8,R10 @0xe1e008
		t.Fatalf("splitIdx = %d, want 1", splitIdx)
	}
	if a, _ := getMultiModalText([]openai_model_entity.Message{msgStr}); len(a) != 1 || a[0] != "plain-text" {
		t.Fatalf("string content = %v", a)
	}
	// 硬断言：[]any 非.map 元素 panic（asm panicdottypeE 0x40f940 @0xe1e585）。
	defer func() {
		if recover() == nil {
			t.Fatalf("non-map []any element must panic (hard assertion, asm 0xe1e585)")
		}
	}()
	getMultiModalText([]openai_model_entity.Message{{Content: []interface{}{42}}})
}

// TestGetImgUrl — image_url 提取面：软断言 iu（失配跳过）/url 判空/硬断言 string/
// splitIdx 口径/string content 排除（asm 0xe1e667）。
func TestGetImgUrl(t *testing.T) {
	arr := []openai_model_entity.Message{
		{Content: "not-array"}, // string content 排除（0xe1e667 tab==0xf29fe0 判定）
		{Content: []interface{}{
			map[string]interface{}{"type": "image_url", "image_url": "not-a-map"},              // 软断言失配 → 跳过（0xe1e82c）
			map[string]interface{}{"type": "text", "text": "skip-me"},                          // type 门拒绝
			map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{}}, // url 缺省 nil → 跳过（0xe1e858）
			map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "https://img.example/1.png"}},
		}},
	}
	urlArr, splitIdx := getImgUrl(arr)
	if len(urlArr) != 1 || urlArr[0] != "https://img.example/1.png" {
		t.Fatalf("urlArr = %v", urlArr)
	}
	if splitIdx != 0 { // 末消息（idx=1）处理前 len(imageUrlArr)=0——CMOVZ R8,RDX @0xe1e65c
		t.Fatalf("splitIdx = %d, want 0", splitIdx)
	}
	// 硬断言：url 非 string panic（asm panicdottypeE @0xe1e945）。
	defer func() {
		if recover() == nil {
			t.Fatalf("non-string url must panic (hard assertion, asm 0xe1e945)")
		}
	}()
	getImgUrl([]openai_model_entity.Message{{Content: []interface{}{
		map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": 42}},
	}}})
}

// TestTrimImgBase64 — base64 瘦身门（Contains "data:image/" + Split ";base64,"==2）
// 与跳过面 + 原地写回（asm 0xe1ed68/0xe1ee59/0xe1eead）。
func TestTrimImgBase64(t *testing.T) {
	mk := func(content any) []openai_model_entity.Message {
		return []openai_model_entity.Message{{Content: content}}
	}
	trimmed := trimMessagesImgBase64(mk([]interface{}{
		map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "data:image/png;base64,AAAA-BASE64-PAYLOAD"}},
	}))
	gotMap := trimmed[0].Content.([]interface{})[0].(map[string]interface{})
	gotUrl := gotMap["image_url"].(map[string]interface{})["url"]
	if gotUrl != "data:image/png;base64," { // 载荷剥除保头（0xe1ed85 concatstring2）
		t.Fatalf("trimmed url = %v", gotUrl)
	}
	for name, content := range map[string]any{
		"no-data-prefix": []interface{}{map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "https://img.example/1.png"}}},          // Index<0（0xe1eca3 JL）
		"no-base64-sep":  []interface{}{map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "data:image/png"}}},                     // Split len==1
		"three-parts":    []interface{}{map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "data:image/png;base64,AA;base64,BB"}}}, // Split len==3
		"non-map-image":  []interface{}{map[string]interface{}{"type": "image_url", "image_url": "not-a-map"}},                                                         // 软断言失配
		"plain-string":   "data:image/png;base64,SHOULD-STAY",                                                                                                          // string content 排除（0xe1ea2d）
	} {
		rst := trimMessagesImgBase64([]openai_model_entity.Message{{Content: content}})
		if !reflect.DeepEqual(rst[0].Content, content) { // 原地语义：未命中面逐字段不变（切片/map 同指针）
			t.Fatalf("case %s: content mutated: %v", name, rst[0].Content)
		}
	}
	// 硬断言：[]any 非 map 元素 panic（asm panicdottypeE @0xe1f2fb）。
	defer func() {
		if recover() == nil {
			t.Fatalf("non-map []any element must panic (hard assertion, asm 0xe1f2fb)")
		}
	}()
	trimMessagesImgBase64(mk([]interface{}{"not-a-map"}))
}

// TestMessagesDataMask — string 分支 Replace 回写（0xe1f442+0xe1f460 写屏障）与 []any
// 分支死存储钉扎（ISSUE-P06-051 OPEN：asm 0 mapassign 直证）+ 软断言跳过（0xe1f552）。
func TestMessagesDataMask(t *testing.T) {
	rst := messagesDataMask([]openai_model_entity.Message{{Content: "hello secret-A tail"}}, "secret-A", "***")
	if rst[0].Content != any("hello *** tail") {
		t.Fatalf("string branch = %v", rst[0].Content)
	}
	inner := map[string]interface{}{"type": "text", "text": "secret-A"}
	rst2 := messagesDataMask([]openai_model_entity.Message{{Content: []interface{}{inner}}}, "secret-A", "***")
	m := rst2[0].Content.([]interface{})[0].(map[string]interface{})
	if m["text"] != "secret-A" { // 死存储钉扎：[]any 分片 text 不被脱敏（asm 0 mapassign）
		t.Fatalf("dead store violated: text = %v (ISSUE-P06-051 pins NO masking here)", m["text"])
	}
	if inner["text"] != "secret-A" { // map 同指针双重确认
		t.Fatalf("inner map mutated")
	}
	rst3 := messagesDataMask([]openai_model_entity.Message{{Content: []interface{}{42, "str-elem"}}}, "secret-A", "***") // 软断言：非 map 静默跳过（0xe1f552，无 panic——与 getMultiModalText 反向）
	if len(rst3[0].Content.([]interface{})) != 2 {
		t.Fatalf("soft-skip dropped elements")
	}
}

// TestGetSplitMessages — 短片直通/断点切分（'。'@i=290 命中）/扫描耗尽恒切 300/多片/
// splitIdx 重映射（asm 0xe1fa1f CMOVZ——比对基准 splitIdxInner 不回写，头注勘误）。
func TestGetSplitMessages(t *testing.T) {
	// 双消息：splitIdx 重映射 = 末消息首片在输出数组的下标。
	arr := []openai_model_entity.Message{{Content: "history-q"}, {Content: "current-q"}}
	out, splitIdx := getSplitMessages(arr)
	if len(out) != 2 || out[0] != "history-q" || out[1] != "current-q" || splitIdx != 1 {
		t.Fatalf("two-msg out=%v splitIdx=%d", out, splitIdx)
	}
	// 断点命中：i=290 '。'（asm intstring 比对 e3 80 82）→ 切 [:291] 含句点。
	long := strings.Repeat("a", 290) + "。" + strings.Repeat("b", 50)
	out2, _ := getSplitMessages([]openai_model_entity.Message{{Content: long}})
	if len(out2) != 2 || len([]rune(out2[0])) != 291 || !strings.HasSuffix(out2[0], "。") || out2[1] != strings.Repeat("b", 50) {
		t.Fatalf("breakpoint out lens=%v", []int{len([]rune(out2[0])), len([]rune(out2[1]))})
	}
	// 扫描耗尽（无断点）恒切 300：700 rune → [300,300,100]（asm 0xe1fc7f 无条件路径）。
	out3, _ := getSplitMessages([]openai_model_entity.Message{{Content: strings.Repeat("a", 700)}})
	if len(out3) != 3 || len([]rune(out3[0])) != 300 || len([]rune(out3[1])) != 300 || len([]rune(out3[2])) != 100 {
		t.Fatalf("no-breakpoint chunks = %v", []int{len([]rune(out3[0])), len([]rune(out3[1])), len([]rune(out3[2]))})
	}
	// 边界：301 rune 无断点 → [300,1]；300 rune 短路直通。
	out4, _ := getSplitMessages([]openai_model_entity.Message{{Content: strings.Repeat("a", 301)}})
	if len(out4) != 2 || len([]rune(out4[0])) != 300 || len([]rune(out4[1])) != 1 {
		t.Fatalf("301-rune chunks = %v", []int{len([]rune(out4[0])), len([]rune(out4[1]))})
	}
	out5, _ := getSplitMessages([]openai_model_entity.Message{{Content: strings.Repeat("a", 300)}})
	if len(out5) != 1 || len([]rune(out5[0])) != 300 {
		t.Fatalf("300-rune passthrough = %v", len([]rune(out5[0])))
	}
	// 多消息多片：末消息重切后 splitIdx 仍指其首片（历史片在前）。
	arr2 := []openai_model_entity.Message{
		{Content: "history-q"},
		{Content: strings.Repeat("a", 290) + "。" + strings.Repeat("b", 50)},
	}
	out6, splitIdx2 := getSplitMessages(arr2)
	if splitIdx2 != 1 || len(out6) != 3 || !strings.HasSuffix(out6[1], "。") {
		t.Fatalf("multi out=%v splitIdx=%d", []int{len(out6[0]), len([]rune(out6[1])), len([]rune(out6[2]))}, splitIdx2)
	}
}

// TestNeedConcat — SSE 尾块拼接判定矩阵（asm 0xe259e5 len 门 / 0xe25a4d Choices 门 /
// 0xe25a5b 空串 efaceeq / 0xe25c23 八前缀 / 0xe25cf3 LastIndex 对 / 0xe25d13 正则）。
func TestNeedConcat(t *testing.T) {
	delta := func(content any) string {
		b, _ := json.Marshal(map[string]any{"choices": []map[string]any{{"delta": map[string]any{"content": content}}}})
		return string(b)
	}
	if needConcat([]*sse.Event{}) != false { // len==0 特判（0xe259e5）
		t.Fatalf("empty buffer must be false")
	}
	cases := []struct {
		name string
		data string
		want bool
	}{
		{"malformed-json", "not-json", false},                 // Unmarshal err 弃 → Choices 空（0xe25a45 面）
		{"empty-choices", `{"choices":[]}`, false},            // 0xe25a4d
		{"no-delta-content", `{"choices":[{}]}`, false},       // Content nil → util.String "" → 全门未中
		{"empty-content", delta(""), false},                   // efaceeq vs ""（0x1af1490）
		{"plain", delta("hello world"), false},                // 前缀/LastIndex/正则全未中
		{"closed-var", delta("a<<var_x>>done"), false},        // idxEnd>=idxStart + 正则不中
		{"prefix-lt", delta("<abc"), true},                    // 前缀 "<"（0x1aedc70）
		{"prefix-v", delta("v1"), true},                       // 前缀 "v"（0x1aedb30）
		{"prefix-var_", delta("var_x9"), true},                // 前缀 "var_"（0x10ea9f3）
		{"unclosed-var", delta("before <<var_na"), true},      // idxStart>=0 && idxEnd<idxStart
		{"regex-suffix", delta("abc var_x2"), true},           // ^.*var_[a-zA-Z0-9_]{1,50}$
		{"flatten-slice", delta([]any{"<<var_", "na"}), true}, // util.String 扁平后命中
	}
	for _, tc := range cases {
		if got := needConcat([]*sse.Event{{Data: []byte(tc.data)}, {Data: []byte(tc.data)}}); got != tc.want { // 仅尾事件消费（asm [RAX+RBX*8-0x8]）
			t.Fatalf("case %s: needConcat = %v, want %v", tc.name, got, tc.want)
		}
	}
}

// TestSafeReviewFalseBranchRace — func1 假值分支（isNeedSafeReview 真逻辑返 false——非
// 桩）：派发门命中 → goroutine 内真实判定（fakeLLM 录参证实）→ 0xe1d02e JZ 提前返回 →
// 无 SendMessage（0xe1d034/0xe1d062 出参写不可达）。无共享写面（假值分支不触 err/
// labelType/sendGroup 盒），-race 安全并随轮运行。
func TestSafeReviewFalseBranchRace(t *testing.T) {
	withTraceCnf(t, map[string]map[string]string{
		"safe_review_apikey": {"sr-key": "W4 合成群组"},
	})
	fake := &fakeLLMRepo{respJson: llmJudgeResp(`{"type":"Sensitive","safety":"Safe"}`)}
	robot := &recordingRobotRepo{}
	s := &service{robotRepo: robot, llmModelApi: fake}
	mc := newMockContext()
	mc.Set("api-key", "sr-key")
	mc.Set("reply_rst", "w4-reply-body")

	got := s.getCompletionTraceLogData(mc) // 主干 fire-and-forget
	parseTraceReturn(t, got)

	if !pollUntil(func() bool { // goroutine 内真实判定发生（GetResult 录参 ≥1）
		n, _, _ := fake.snapshot()
		return n >= 1
	}) {
		t.Fatalf("fakeLLM not called: real isNeedSafeReview must run inside func1 goroutine")
	}
	time.Sleep(200 * time.Millisecond) // 假值分支早退窗口（无重试/无外呼）
	if calls := robot.snapshot(); len(calls) != 0 {
		t.Fatalf("false branch must not SendMessage: %v", calls)
	}
}

// TestSafeReviewRecoverPath — func1.1 recover 面（asm 0xe29840 闭包，DWARF DIE 0x321cf7
// decl_line 3622）：SendMessage 录参后 panic（asm 0xe1d3f5 调用面占位载体）→ func1.1
// gorecover 0xe29862 捕获 → logger.S().Error → goroutine 存活退出。日志文案无测试钩子
// （W3 同口径，如实披露）——以录参态 + 进程存活钉扎；err 盒未写（panic 先于赋值），
// -race 安全随轮运行。
func TestSafeReviewRecoverPath(t *testing.T) {
	withTraceCnf(t, map[string]map[string]string{
		"safe_review_apikey": {"sr-key": "W4 合成群组"},
	})
	fake := &fakeLLMRepo{respJson: llmJudgeResp(`{"type":"Sensitive","safety":"Dangerous"}`)}
	robot := &recordingRobotRepo{panicNow: true}
	s := &service{robotRepo: robot, llmModelApi: fake}
	mc := newMockContext()
	mc.Set("api-key", "sr-key")
	mc.Set("request_id", "rid-w4-recover")
	mc.Set("messages", `[{"role":"user","content":"w4-multimodal-body"}]`)
	mc.Set("reply_rst", "w4-reply-body")

	got := s.getCompletionTraceLogData(mc)
	parseTraceReturn(t, got)

	if !pollUntil(func() bool { // panic 前录参态（SendMessage 已被进入）
		return len(robot.snapshot()) == 1
	}) {
		t.Fatalf("SendMessage not reached: true branch + out-param writes must precede panic")
	}
	time.Sleep(300 * time.Millisecond) // recover + 日志完成窗口（无钩子，披露见头注）
	if calls := robot.snapshot(); len(calls) != 1 {
		t.Fatalf("goroutine must not retry after panic: %d calls", len(calls))
	}
	call := robot.snapshot()[0]
	if call.groupID != "W4 合成群组" || call.userType != "" { // sendGroup=val（0xe1d062）/userType=""（0xe1d3f5 装配）
		t.Fatalf("recover-path call args = %+v", call)
	}
}
