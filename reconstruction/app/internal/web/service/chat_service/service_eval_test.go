// Reconstruction tests — chat_service 评测编排核族（P07-B40 W8B）。
// 断言打在恢复出的语义上（asm 坐标见各断言行注）：
//
//   - NotStreamForEvaluate 主路径（模型不命中任何前缀 → content=nil → Unmarshal(nil) err 丢弃
//     → 空串信封 {Reply:"",Status:"success",Reason:"success"}；S10 Set(status,"0")/
//     Set(reply)/getCompletionTokens；S12 Set(reply_rst)+双 Info）——0xe13135-0xe134b4。
//   - NotStreamForEvaluate gpt 分发 + 错误信封（openaiModel fun[4] itab 0x1b06ae8）——
//     0xe129ce/0xe12c47；错误块 0xe12ad2 区三 Set+信封 (getErrorEventDataFromErrCode, err, code)。
//   - NotStreamForEval 发送方映射（{"user":"user","model":"system"} 0x10ea553/0x10eeec2→
//     0x10f2512）+ soModel 分发参数（getModelParamForEval 常规路径二次映射语义衔接）——
//     0xe13bde-0xe14228。
//   - NotStreamForEvaluate 敏感 reject 命中信封（Reply=静态 141B 0x113a986）——0xe128a6 区。
//   - ForEvaluate 流式核端到端：func1（360 门 → soModel.GetResult 桩）→ select 信号 →
//     message 入队 → 阈值 5 出队发布 → end 回放（末帧 usage+finish_reason="stop"）→
//     Sleep 100ms + 汇总日志——0xdf9040 S2-S13。
//
// 出站纪律（ISSUE-P06-060）：全部经同包白盒桩（嵌入接口零值+覆写方法），无真实上游出站。
package chat_service

import (
	"encoding/json"
	"errors"
	"reflect"
	"sync"
	"testing"
	"time"
	"unsafe"

	"app/internal/web/repository/api_repo/freq_limit_info_repo"
	"app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity"
	"app/internal/web/repository/api_repo/openai_model_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
	"app/internal/web/repository/api_repo/so_model_repo"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// fakeOpenaiModelEval — openai_model_repo.Repo 桩（GetResultNotStream 脚本；嵌入真实接口
// 满足 i() 密封标记）。
type fakeOpenaiModelEval struct {
	openai_model_repo.Repo
	reply    json.RawMessage
	err      error
	errCode  int
	lastArgs [3]string // modelType / modelParam / caller
}

func (f *fakeOpenaiModelEval) GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
	f.lastArgs[0], f.lastArgs[1] = modelType, string(modelParam)
	if f.err != nil {
		return nil, f.err, f.errCode
	}
	return f.reply, nil, 0
}

// fakeSoModelEval — so_model_repo.Repo 桩（GetResultNotStream 录参；GetResult 流式脚本：
// 预灌 message 事件 + 一次性 unbuffered sig 信号 + end 事件，对齐 GetResult 生产序——
// replyChan 先灌（4096 缓冲不阻塞）、sig 阻塞至父核 select 接收、end 后返回）。
type fakeSoModelEval struct {
	so_model_repo.Repo
	reply     json.RawMessage
	err       error
	errCode   int
	events    []*sse.Event
	lastType  string
	lastParam string
	mu        sync.Mutex
}

func (f *fakeSoModelEval) GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int) {
	f.mu.Lock()
	f.lastType, f.lastParam = modelType, string(modelParam)
	events := append([]*sse.Event(nil), f.events...)
	f.mu.Unlock()
	for _, ev := range events {
		replyChan <- ev
	}
	replySig <- struct{}{} // 一次性流结束信号（func1.2 0xd51b20 同语义）
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.err != nil {
		return f.err, f.errCode
	}
	replyChan <- &sse.Event{Event: []byte("end"), Data: []byte("ok")}
	return nil, 0
}

func (f *fakeSoModelEval) GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
	f.mu.Lock()
	f.lastType, f.lastParam = modelType, string(modelParam)
	f.mu.Unlock()
	if f.err != nil {
		return nil, f.err, f.errCode
	}
	return f.reply, nil, 0
}

// newEvalServer — 挂真实 sse.Server + 注册流 + 预取事件通道（ Publish 投递面直读：
// Stream.event 未导出字段经反射取通道，Publish 投递的帧逐一收集）。
func newEvalServer(t *testing.T, streamId string) (*service, *sse.Server, <-chan *sse.Event) {
	t.Helper()
	srv := &sse.Server{BufferSize: 256}
	v := reflect.ValueOf(srv).Elem().FieldByName("streams")
	v = reflect.NewAt(v.Type(), unsafe.Pointer(v.UnsafeAddr())).Elem()
	v.Set(reflect.MakeMap(v.Type()))
	stream := srv.CreateStream(streamId)
	// addSubscriber 未导出方法不可反射直调（MethodByName 对未导出方法返回零值）——手工装配
	// Subscriber 并注入 subscribers 切片（泵 run 循环按 str.subscribers 广播，帧断言走
	// Subscriber.connection 投递面；直接读 stream.event 会与泵竞争丢帧）
	sub := &sse.Subscriber{} // 导出类型+未导出字段：NewAt 白盒填充
	subV := reflect.ValueOf(sub).Elem()
	connF, _ := subV.Type().FieldByName("connection")
	quitF, _ := subV.Type().FieldByName("quit")
	remF, _ := subV.Type().FieldByName("removed")
	conn := reflect.MakeChan(connF.Type, 256)
	connLoc := subV.FieldByName("connection")
	reflect.NewAt(connF.Type, unsafe.Pointer(connLoc.UnsafeAddr())).Elem().Set(conn)
	quitLoc := subV.FieldByName("quit")
	reflect.NewAt(quitF.Type, unsafe.Pointer(quitLoc.UnsafeAddr())).Elem().Set(reflect.MakeChan(quitF.Type, 0))
	remLoc := subV.FieldByName("removed")
	reflect.NewAt(remF.Type, unsafe.Pointer(remLoc.UnsafeAddr())).Elem().Set(reflect.MakeChan(remF.Type, 0))
	subsF := reflect.ValueOf(stream).Elem().FieldByName("subscribers")
	reflect.NewAt(subsF.Type(), unsafe.Pointer(subsF.UnsafeAddr())).Elem().
		Set(reflect.ValueOf([]*sse.Subscriber{sub}))
	return &service{es: srv}, srv, conn.Interface().(chan *sse.Event)
}

// recvEvalFrames — 非阻塞收流通道全部已投递帧。
func recvEvalFrames(ch <-chan *sse.Event) []*sse.Event {
	var frames []*sse.Event
	for {
		select {
		case ev := <-ch:
			frames = append(frames, ev)
		case <-time.After(50 * time.Millisecond):
			return frames
		}
	}
}

// ---------------------------------------------------------------------------
// doProcessQuestionNotStreamForEvaluate — 主路径（无审核/无模型前缀）
// ---------------------------------------------------------------------------

func TestNotStreamForEvaluatePlainPath(t *testing.T) {
	s, _, _ := newEvalServer(t, "nse-plain")
	s.admManageApi = &fakeAdmPipe{}
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	params := CompletionsEvaluateParam{Model: "no-prefix-model", ContentFilter: boolPtr(false)}
	reply, err, code := s.doProcessQuestionNotStreamForEvaluate(mc, params)
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d, want nil/0", err, code)
	}
	var rst openai_model_entity.OpenaiForEvaluateResponse
	if err := json.Unmarshal(reply, &rst); err != nil {
		t.Fatalf("reply not a frame: %v", err)
	}
	if rst.Reply != "" || rst.Status != "success" || rst.Reason != "success" {
		t.Fatalf("plain frame = %+v, want {Reply:\"\",success,success}", rst)
	}
	// S10 打点（0xe13155 门内三消费；asm 0xe131cc 键 "reply"）
	if got := mc.store["status"]; got != "0" {
		t.Fatalf("status = %v, want \"0\"", got)
	}
	if got := mc.store["reply"]; got != "" {
		t.Fatalf("reply = %v, want \"\"", got)
	}
	if got, ok := mc.store["completion_tokens"]; !ok || got != 20 {
		t.Fatalf("completion_tokens = %v (getCompletionTokens 消费面 0xe13224)", got)
	}
	// S12 尾段（0xe132d7 键 "reply_rst"）
	if got := mc.store["reply_rst"]; got != "" {
		t.Fatalf("reply_rst = %v, want \"\"", got)
	}
}

// ---------------------------------------------------------------------------
// doProcessQuestionNotStreamForEvaluate — gpt 分发 + 成功解析 / 模型错误信封
// ---------------------------------------------------------------------------

func TestNotStreamForEvaluateGptDispatchAndParse(t *testing.T) {
	s, _, _ := newEvalServer(t, "nse-gpt")
	s.admManageApi = &fakeAdmPipe{}
	om := &fakeOpenaiModelEval{reply: json.RawMessage(`{"choices":[{"message":{"content":"你好"}}]}`)}
	s.openaiModel = om
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	params := CompletionsEvaluateParam{Model: "gpt-4", ContentFilter: boolPtr(false)}
	reply, err, code := s.doProcessQuestionNotStreamForEvaluate(mc, params)
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	if om.lastArgs[0] != "gpt-4" {
		t.Fatalf("openaiModel modelType = %q, want gpt-4（0xe12c47 fun[4] 间接）", om.lastArgs[0])
	}
	var rst openai_model_entity.OpenaiForEvaluateResponse
	if err := json.Unmarshal(reply, &rst); err != nil {
		t.Fatalf("reply not a frame: %v", err)
	}
	if rst.Reply != "你好" || rst.Status != "success" || rst.Reason != "success" {
		t.Fatalf("frame = %+v（S12 Reply=inputStr 直证）", rst)
	}
	if got := mc.store["reply_rst"]; got != "你好" {
		t.Fatalf("reply_rst = %v, want 你好（0xe132d7）", got)
	}
}

func TestNotStreamForEvaluateModelErrorEnvelope(t *testing.T) {
	s, _, _ := newEvalServer(t, "nse-err")
	s.admManageApi = &fakeAdmPipe{}
	omErr := errors.New("model down")
	s.openaiModel = &fakeOpenaiModelEval{err: omErr, errCode: 10140}
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	params := CompletionsEvaluateParam{Model: "gpt-4", ContentFilter: boolPtr(false)}
	reply, err, code := s.doProcessQuestionNotStreamForEvaluate(mc, params)
	if err != omErr || code != 10140 {
		t.Fatalf("err=%v code=%d, want omErr/10140（报告块② 0xe12ad2 区信封）", err, code)
	}
	var want json.RawMessage = getErrorEventDataFromErrCode(10140)
	if string(reply) != string(want) {
		t.Fatalf("reply = %s, want %s（信封回读 getErrorEventDataFromErrCode 第二次调用）", reply, want)
	}
	if got := mc.store["status"]; got != "10140" {
		t.Fatalf("status = %v, want \"10140\"（FormatInt errCode）", got)
	}
	if got := mc.store["http_code"]; got != 500 {
		t.Fatalf("http_code = %v, want 500（箱 0x1af1148）", got)
	}
}

// ---------------------------------------------------------------------------
// doProcessQuestionNotStreamForEval — 发送方映射 + soModel 分发
// ---------------------------------------------------------------------------

func TestNotStreamForEvalSenderRemap(t *testing.T) {
	s, _, _ := newEvalServer(t, "nse-eval")
	adm := &fakeAdmPipe{}
	s.admManageApi = adm
	sm := &fakeSoModelEval{reply: json.RawMessage(`{"choices":[{"message":{"content":"ok"}}]}`)}
	s.soModel = sm
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	params := CompletionsEvalParam{
		Model: "360GPT-pro",
		Dialogue: []openai_model_entity.Message{
			{Role: "user", Content: "q"},
			{Role: "model", Content: "a"},
		},
		ContentFilter: boolPtr(false),
	}
	reply, err, code := s.doProcessQuestionNotStreamForEval(mc, params)
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	if sm.lastType != "360GPT-pro" {
		t.Fatalf("soModel modelType = %q（0xe14216 fun[2] 间接）", sm.lastType)
	}
	// S5 重映射面（0xe13f20 mapaccess）：Role "model"→"system" 全字段透传；二次映射在
	// getModelParamForEval 常规路径（{"user":"user","model":"system"}——"system" 缺键静默
	// 置空，装配忠实面）。modelParam 断言打在核侧透传 + 二次映射的合成结果。
	var mp struct {
		Message []openai_model_entity.Message `json:"message"`
	}
	if err := json.Unmarshal([]byte(sm.lastParam), &mp); err != nil {
		t.Fatalf("modelParam not json: %v (%s)", err, sm.lastParam)
	}
	if len(mp.Message) != 2 {
		t.Fatalf("modelParam messages = %d, want 2", len(mp.Message))
	}
	if mp.Message[0].Role != "user" {
		t.Fatalf("msg0 role = %q, want user（user→user→user 双映射）", mp.Message[0].Role)
	}
	if mp.Message[1].Role != "system" {
		t.Fatalf("msg1 role = %q, want system（model→system 单映射——核侧重映射仅入敏感问流，modelParam 由 getModelParamForEval 自 map 产出）", mp.Message[1].Role)
	}
	// R5U P1-1 分型勘误：ForEval 侧信封 = OpenaiForEvalResponse（0x1042020，Content@0，
	// json 无 "reply" 键）
	var rst openai_model_entity.OpenaiForEvalResponse
	if err := json.Unmarshal(reply, &rst); err != nil {
		t.Fatalf("reply not a frame: %v", err)
	}
	if rst.Content != "ok" {
		t.Fatalf("frame Content = %q, want ok", rst.Content)
	}
}

// fakeRandomRejectEval — freq_limit_info_repo.Repo 桩（GetRandomRejectLibrary 零值应答；
// processSensitiveQuestionNew 拒答分支 0xe21303 消费面）。
type fakeRandomRejectEval struct {
	freq_limit_info_repo.Repo
}

func (f *fakeRandomRejectEval) GetRandomRejectLibrary(c gin_core.Context, param freq_limit_info_entity.GetRandomRejectLibraryParam) (freq_limit_info_entity.GetRandomRejectLibraryResponse, error, int) {
	return freq_limit_info_entity.GetRandomRejectLibraryResponse{}, nil, 0
}

// ---------------------------------------------------------------------------
// doProcessQuestionNotStreamForEvaluate — 敏感 reject 命中信封
// ---------------------------------------------------------------------------

func TestNotStreamForEvaluateRejectHit(t *testing.T) {
	s, _, _ := newEvalServer(t, "nse-reject")
	adm := &fakeAdmPipe{}
	s.admManageApi = adm
	sens := &fakeSensitiveRepo{}
	rejectRes := sensitive_word_repo.UniResult{}
	rejectRes.Result.Suggest = "REJECT"
	sens.script("敏感问题文本", scripted{res: rejectRes})
	s.randomRejectLibrary = &fakeRandomRejectEval{}
	s.sensitiveWord = sens
	mc := newMockContext()
	mc.Set("is_content_filter", true) // 审核门缺省关闭路（contentFilter=false）——本测试走 true 门
	mc.Set("is_private", false)       // 跳过 GetCnf 配置路径（0xe21cb9 JNZ）
	mc.Set("completion_tokens", 20)
	params := CompletionsEvaluateParam{
		Model: "m1",
		Messages: []openai_model_entity.MessageForEvaluate{
			{SenderType: "USER", Text: "敏感问题文本"},
		},
		ContentFilter: boolPtr(true),
	}
	reply, err, code := s.doProcessQuestionNotStreamForEvaluate(mc, params)
	if err != nil || code != 0 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	var rst openai_model_entity.OpenaiForEvaluateResponse
	if err := json.Unmarshal(reply, &rst); err != nil {
		t.Fatalf("reply not a frame: %v", err)
	}
	if rst.Reply != rejectReplyStatic {
		t.Fatalf("frame Reply = %q, want 静态 141B（0x113a986）", rst.Reply)
	}
	if rst.Status != "success" || rst.Reason != "success" || len(rst.Choices) != 0 {
		t.Fatalf("frame = %+v（reject 命中无 Choices）", rst)
	}
}

// ---------------------------------------------------------------------------
// doProcessQuestionForEvaluate — 流式端到端（func1→select→队列→回放）
// ---------------------------------------------------------------------------

func TestForEvaluateStreamReplayAndUsage(t *testing.T) {
	s, _, framesCh := newEvalServer(t, "ev-stream")
	adm := &fakeAdmPipe{}
	s.admManageApi = adm
	sm := &fakeSoModelEval{}
	for i := 0; i < 7; i++ {
		content := string(rune('a' + i))
		raw, _ := json.Marshal(map[string]interface{}{
			"choices": []map[string]interface{}{{"delta": map[string]interface{}{"content": content}}},
		})
		sm.events = append(sm.events, &sse.Event{Event: []byte("message"), Data: raw})
	}
	s.soModel = sm
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	params := CompletionsEvaluateParam{Model: "360GPT-pro", ContentFilter: boolPtr(false)}
	done := make(chan struct{})
	go func() {
		s.doProcessQuestionForEvaluate(mc, "ev-stream", params)
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		t.Fatalf("stream core did not return")
	}
	if got := mc.store["reply"]; got != "abcdefg" {
		t.Fatalf("reply = %v, want abcdefg（7 message 累加）", got)
	}
	// S10 Set 时点在 end 分支入口（0xdfa134）——早于回放累加，故只含已出队部分（装配忠实面；
	// 回放累加后的终值仅进汇总日志 0xdfa8eb Info 实参）
	if got := mc.store["reply_rst"]; got != "ab" {
		t.Fatalf("reply_rst = %v, want ab（end 分支入口 Set 早于回放累加）", got)
	}
	frames := recvEvalFrames(framesCh)
	if len(frames) != 7 {
		t.Fatalf("published frames = %d, want 7（1 出队 @len>5 ×2 + end 回放 ×5）", len(frames))
	}
	// 出队两帧 = 队首 e0/e1（lag-5 流式）
	if string(frames[0].Data) == "" || frames[0].Data[0] != '{' {
		t.Fatalf("frame0 not json")
	}
	var f0 openai_model_entity.OpenaiForEvaluateResponse
	if err := json.Unmarshal(frames[0].Data, &f0); err != nil {
		t.Fatalf("frame0 not a frame: %v", err)
	}
	if len(f0.Choices) != 1 || f0.Choices[0].Delta != "a" || f0.Choices[0].FinishReason != "" {
		t.Fatalf("frame0 = %+v, want delta=a lag-5 出队", f0.Choices)
	}
	// 末帧 = usage + finish_reason=stop
	var fl openai_model_entity.OpenaiForEvaluateResponse
	if err := json.Unmarshal(frames[6].Data, &fl); err != nil {
		t.Fatalf("frame6 not a frame: %v", err)
	}
	if fl.Choices[0].Delta != "g" || fl.Choices[0].FinishReason != "stop" {
		t.Fatalf("frame6 choices = %+v, want delta=g/stop（0x10ea9ef 覆写）", fl.Choices)
	}
	if fl.Status != "success" || fl.Reason != "success" {
		t.Fatalf("frame6 status/reason = %q/%q", fl.Status, fl.Reason)
	}
	// 末帧 usage 死存储披露：intid 七连调写入 response.Usage（0xdfac78 [RDX+0x50]）但发布帧为
	// OpenaiForEvaluateResponse（无 usage 字段）——asm 语义照录，帧面无 usage 键。
	var rawFrame struct {
		Choices []struct {
			Delta        string `json:"delta"`
			FinishReason string `json:"finish_reason"`
		} `json:"choices"`
		Status string          `json:"status"`
		Reason string          `json:"reason"`
		Usage  json.RawMessage `json:"usage"`
	}
	if err := json.Unmarshal(frames[6].Data, &rawFrame); err != nil {
		t.Fatalf("frame6 raw: %v", err)
	}
	if len(rawFrame.Usage) != 0 {
		t.Fatalf("frame6 usage = %s, want absent（发布帧无 usage 字段——死存储照录）", rawFrame.Usage)
	}
}

// ---------------------------------------------------------------------------
// doProcessQuestionForEval — 流式端到端（Eval 变体；死通道形态编译面）
// ---------------------------------------------------------------------------

func TestForEvalStreamReplay(t *testing.T) {
	s, _, framesCh := newEvalServer(t, "ev-stream-eval")
	adm := &fakeAdmPipe{}
	s.admManageApi = adm
	sm := &fakeSoModelEval{}
	for i := 0; i < 3; i++ {
		raw, _ := json.Marshal(map[string]interface{}{
			"choices": []map[string]interface{}{{"delta": map[string]interface{}{"content": "x"}}},
		})
		sm.events = append(sm.events, &sse.Event{Event: []byte("message"), Data: raw})
	}
	s.soModel = sm
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("completion_tokens", 20)
	mc.Set("prompt_tokens", 10)
	mc.Set("prompt_cache_hit_tokens", 5)
	params := CompletionsEvalParam{Model: "360GPT-pro", ContentFilter: boolPtr(false)}
	done := make(chan struct{})
	go func() {
		s.doProcessQuestionForEval(mc, "ev-stream-eval", params)
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		t.Fatalf("stream core did not return")
	}
	if got := mc.store["reply"]; got != "xxx" {
		t.Fatalf("reply = %v, want xxx", got)
	}
	frames := recvEvalFrames(framesCh)
	if len(frames) != 3 {
		t.Fatalf("frames = %d, want 3（阈值未触发出队 ×0 + 回放 ×3）", len(frames))
	}
	var f2 struct {
		Choices []struct {
			Delta        string `json:"delta"`
			FinishReason string `json:"finish_reason"`
		} `json:"choices"`
	}
	if err := json.Unmarshal(frames[2].Data, &f2); err != nil {
		t.Fatalf("frame2: %v", err)
	}
	if f2.Choices[0].FinishReason != "stop" {
		t.Fatalf("frame2 = %+v, want finish_reason=stop（末帧覆写 0xdfdf3c）", f2)
	}
}
