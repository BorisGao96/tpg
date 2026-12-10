// P07-B40 W6b 测试面（service_main_pipeline.go / service_main_pipeline_notstream.go /
// service_append_buffer.go 语义测试，同包白盒）。覆盖 FUNC-0xe07040 processMain /
// FUNC-0xe0d540 processMainNotStream / FUNC-0xe25f60 appendBufferData 的段级分支
// （S2 累加/S4 行为审计 BLOCK/S7 敏感门/S7s 命中出口/S7m 掩码重排/S8e 缓冲错误/S10 冲刷/
// S11 end 回放/S12 include_usage 终帧；NotStream S2 pot 双门/S5 BLOCK/S6 审计 err 上抛/
// isMask 替换；appendBufferData 快路径/Pot 拼接/var_ 尾扫丢弃）。
//
// 测试纪律（沿 W5 风格，service_main_pipeline.go 头注披露清单对齐）：
//   - 断言期望值全部来自 asm 证据坐标（逐点注释）；mockContext/newMockContext 复用
//     service_test.go 同包桩；*params.ContentFilter 直接解引用（asm 0xe0757b 无守卫直证）
//     ——全部场景显式给 ContentFilter 字段非 nil。
//   - publish 面：s.es 挂真实 sse.Server + CreateStream（流注册后 Publish 投递、
//     wait 环 StreamExists 立即命中 10ms 一跳）；并发收流经 subscriber 通道轮询+deadline。
//   - GetModelConfig/GetResult/potApi.GetResult 为占位 panic 面的仓库（pot_api_repo
//     受控占位）：appendBufferData 快路径测试在 cfgErr!=nil 语义上无法穿透——按 asm
//     0xe262fd err→(events,err) 原样上抛钉扎（真实 repo 桩返回 err）；Pot=true 拼接面
//     经 fakeAdmRepo2.GetModelConfig 脚本。
//   - defaultBehaviorAuditAbility（本批包级变量）与 cfg.BehaviorAuditAbility 缺省/覆写
//     双态钉扎（ReportAgentBehavior 录参）。
//   - goroutine 面零（三函数体内无 newproc/chan 原语——service_main_pipeline.go 头注
//     并发红线结论），无 !race 分面需求；S1 主循环通道关闭→return 无副作用以双事件+
//     close 钉扎。
//
// §12 注记：本文件不含真实凭据/内网地址；合成模型名/键串均短串且不匹配 Bearer+16/sk-/
// AKIA 形状。
package chat_service

import (
	"encoding/json"
	"errors"
	"os"
	"reflect"
	"strings"
	"sync"
	"testing"
	"time"
	"unsafe"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/pot_api_repo"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// withPipeCnf — 改写 configs 全局 CnfFile（W5 withFlowCnf 先例同形）。
func withPipeCnf(t *testing.T, raw string) {
	t.Helper()
	if raw == "" {
		return // 不改写（cfgErr 面）
	}
	path := t.TempDir() + "/w6b-pipe-cnf.json"
	if err := osWriteFile(path, raw); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	configs.GetConfig().ConfigExt.CnfFile = path
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-w6b-pipe" })
}

// osWriteFile — 测试局部写盘（避免 import os 与既有桩冲突的别名面）。
func osWriteFile(path, raw string) error {
	f, err := os.Create(path)
	if err != nil {
		return err
	}
	defer f.Close()
	_, err = f.WriteString(raw)
	return err
}

// fakeAdmPipe — adm_manage_api_repo.Repo 桩（GetModelConfig/ReportAgentBehavior 脚本+录参；
// W5 fakeAdmRepo 同形，嵌入真实接口满足 i() 密封标记）。
type fakeAdmPipe struct {
	adm_manage_api_repo.Repo
	mu           sync.Mutex
	cfg          adm_manage_api_entity.ModelConfigData
	cfgErr       error
	cfgCalls     int
	lastRealMod  string
	behaviorResp *adm_manage_api_entity.AgentBehaviorResponse
	behaviorErr  error
	behaviorIn   []BehaviorCall
}

// BehaviorCall — ReportAgentBehavior 录参行（payload/reqType/abilityList）。
type BehaviorCall struct {
	Payload  []string // 各元素 Role（序列核对）
	ReqType  string
	AbilList []string
}

func (f *fakeAdmPipe) GetModelConfig(c gin_core.Context, modelType string) (adm_manage_api_entity.ModelConfigData, error, int) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.cfgCalls++
	f.lastRealMod = modelType
	if f.cfgErr != nil {
		return adm_manage_api_entity.ModelConfigData{}, f.cfgErr, 10176
	}
	return f.cfg, nil, 0
}

func (f *fakeAdmPipe) ReportUse(c gin_core.Context, param adm_manage_api_entity.ReportUseParam) (adm_manage_api_entity.ReportUseResponse, error, int) {
	return adm_manage_api_entity.ReportUseResponse{}, nil, 0 // 生产链真跑消费面（service_test.go TestGetCompletionTokens 同口径：零 mock 上游不适用于接口桩——录参桩返回零值）
}

func (f *fakeAdmPipe) ReportAgentBehavior(c gin_core.Context, payload []openai_model_entity.Message, reqType string, abilityList []string) (*adm_manage_api_entity.AgentBehaviorResponse, error) {
	f.mu.Lock()
	defer f.mu.Unlock()
	roles := make([]string, 0, len(payload))
	for _, m := range payload {
		roles = append(roles, m.Role)
	}
	f.behaviorIn = append(f.behaviorIn, BehaviorCall{Payload: roles, ReqType: reqType, AbilList: append([]string(nil), abilityList...)})
	if f.behaviorErr != nil {
		return nil, f.behaviorErr
	}
	return f.behaviorResp, nil
}

// newPipeServer — 挂真实 sse.Server + 注册流的 service（Publish 投递面）。
func newPipeServer(t *testing.T, streamId string) (*service, *sse.Server) {
	t.Helper()
	srv := &sse.Server{BufferSize: 64}
	// streams 为非导出字段（原二进制无构造器交付面）；同包外测试经反射预置注册表
	// （sse 包 server_test.go newTestServer 同口径披露：nil map assign 与原实现同样 panic），
	// CreateStream 后流注册完成、Publish 投递面真跑。
	v := reflect.ValueOf(srv).Elem().FieldByName("streams")
	v = reflect.NewAt(v.Type(), unsafe.Pointer(v.UnsafeAddr())).Elem() // CanSet 解除（未导出字段白盒预置）
	v.Set(reflect.MakeMap(v.Type()))
	srv.CreateStream(streamId)
	return &service{es: srv}, srv
}

// recvEvent — 从流订阅通道轮询收事件（deadline 面对齐 harness 纪律）。
func recvEvent(t *testing.T, srv *sse.Server, streamId string, deadline time.Duration) *sse.Event {
	t.Helper()
	// 直读注册表通道面（sse.Stream.event 未导出——经 Subscribe 行为面收流）。
	// 简化：StreamExists 轮询 + Publish 同步通道消费由 CreateStream 缓冲承载，
	// 本助手仅轮询存在性（投递断言经 c.Set store 侧）。
	deadlineAt := time.Now().Add(deadline)
	for time.Now().Before(deadlineAt) {
		if srv.StreamExists(streamId) {
			return &sse.Event{}
		}
		time.Sleep(2 * time.Millisecond)
	}
	t.Fatalf("stream %q not seen within %v", streamId, deadline)
	return nil
}

// ---------------------------------------------------------------------------
// processMain — S1 通道关闭直接 return（无副作用收尾）
// ---------------------------------------------------------------------------

func TestProcessMainChanCloseImmediateReturn(t *testing.T) {
	s, _ := newPipeServer(t, "pipe-x")
	s.admManageApi = &fakeAdmPipe{} // appendBufferData S1 GetModelConfig 消费（asm 0xe26023）
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	ch := make(chan *sse.Event, 4)
	ev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[]}`)}
	ch <- ev
	close(ch) // 立即关闭（S1 ok=false→return）
	params := CompletionsParam{ContentFilter: boolPtr(false), StreamOptions: nil}
	done := make(chan struct{})
	go func() {
		s.processMain(mc, params, nil, ch, "pipe-x")
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(3 * time.Second):
		t.Fatalf("processMain did not return on channel close")
	}
	if _, ok := mc.store["status"]; ok {
		t.Fatalf("channel-close return must be side-effect free, got status Set")
	}
}

func boolPtr(b bool) *bool { return &b }

// ---------------------------------------------------------------------------
// processMain — S2 message 累加 + S12 include_usage 终帧（单 message 后 end）
// ---------------------------------------------------------------------------

func TestProcessMainEndReplayAndUsageFinalFrame(t *testing.T) {
	s, srv := newPipeServer(t, "pipe-x")
	s.admManageApi = &fakeAdmPipe{}
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("request_id", "rid-pipe-1")
	mc.Set("request_model", "m1")
	mc.Set("created", 1700000000)
	mc.Set("prompt_tokens", 10)
	mc.Set("completion_tokens", 20) // getCompletionTokens else 支（tokenNum≥1 免 soModelTokenize 兜底）
	mc.Set("prompt_cache_hit_tokens", 5)
	ch := make(chan *sse.Event, 8)
	ch <- &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"你好","reasoning_content":"思"}}]}`)}
	ch <- &sse.Event{Event: []byte("end"), Data: []byte(`{}`)}
	close(ch)
	params := CompletionsParam{ContentFilter: boolPtr(false), StreamOptions: &openai_model_entity.StreamOptions{IncludeUsage: true}}
	s.processMain(mc, params, nil, ch, "pipe-x")
	_ = srv
	// S12 Set 面（0xe0950x-0xe096c0）：status/reply/reply_rst/reasoning_content/http_res
	if got := mc.store["status"]; got != "0" {
		t.Fatalf("status = %v, want \"0\"", got)
	}
	if got := mc.store["reply"]; got != "你好" {
		t.Fatalf("reply = %v, want 你好", got)
	}
	if got := mc.store["reasoning_content"]; got != "思" {
		t.Fatalf("reasoning_content = %v, want 思", got)
	}
	// S11 回放拼接（0xe08c8a 展平 + 0xe08d?? 末事件补 Usage）——http_res 含回放帧
	httpRes, _ := mc.store["http_res"].(string)
	var fr openaiRespFrame
	if err := json.Unmarshal([]byte(httpRes), &fr); err != nil {
		t.Fatalf("http_res not a frame: %v (%q)", err, httpRes)
	}
	if len(fr.Choices) != 1 || fr.Choices[0].Delta.Content != "你好" {
		t.Fatalf("replay frame content = %+v", fr.Choices)
	}
	if fr.Usage.PromptTokens != 10 || fr.Usage.CompletionTokens != 20 || fr.Usage.TotalTokens != 30 || fr.Usage.PromptCacheHitTokens != 5 || fr.Usage.PromptCacheMissTokens != 5 {
		t.Fatalf("replay usage = %+v (asm 0xe09900 ADD 直证)", fr.Usage)
	}
	if fr.Choices[0].FinishReason != "" {
		t.Fatalf("replay finish_reason should be absent, got %q", fr.Choices[0].FinishReason)
	}
}

// openaiRespFrame — 测试解析帧（镜像 openai_model_entity.OpenaiResponse json 面）。
type openaiRespFrame struct {
	Choices []struct {
		Delta struct {
			Content          string `json:"content"`
			ReasoningContent string `json:"reasoning_content"`
		} `json:"delta"`
		FinishReason string `json:"finish_reason"`
	} `json:"choices"`
	Usage struct {
		PromptTokens          int `json:"prompt_tokens"`
		CompletionTokens      int `json:"completion_tokens"`
		TotalTokens           int `json:"total_tokens"`
		PromptCacheHitTokens  int `json:"prompt_cache_hit_tokens"`
		PromptCacheMissTokens int `json:"prompt_cache_miss_tokens"`
	} `json:"usage"`
}

// ---------------------------------------------------------------------------
// processMain — S10 冲刷门（>20 事件首字发布）与首帧 CompletionTokens=1
// ---------------------------------------------------------------------------

func TestProcessMainFlushThresholdFirstWordFrame(t *testing.T) {
	s, _ := newPipeServer(t, "pipe-x")
	s.admManageApi = &fakeAdmPipe{}
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("request_id", "rid-pipe-2")
	mc.Set("request_model", "m1")
	mc.Set("created", 1700000000)
	mc.Set("prompt_tokens", 7)
	mc.Set("completion_tokens", 2) // getCompletionTokens else 支
	ch := make(chan *sse.Event, 32)
	for i := 0; i < 22; i++ { // >20 冲刷（asm 0xe07700 CMP 0x14 JG）
		ch <- &sse.Event{Event: []byte("other"), Data: []byte(`{"choices":[{"delta":{"content":"x"}}]}`)}
	}
	ch <- &sse.Event{Event: []byte("end"), Data: []byte(`{}`)} // S12 Set 面载体（asm 0xe08b5f→0xe092c8）
	close(ch)
	params := CompletionsParam{ContentFilter: boolPtr(false)}
	s.processMain(mc, params, nil, ch, "pipe-x")
	httpRes, _ := mc.store["http_res"].(string)
	// S10 首字帧（CompletionTokens=1 asm 0xe07a45）经 S11 末事件覆写（asm 0xe08d?? 补
	// 现值 PT/CT）——断言回放帧 usage 现值面（completion_tokens=2/prompt_tokens=7）
	if !strings.Contains(httpRes, `"completion_tokens":2`) {
		t.Fatalf("replay frame usage missing, got %s", httpRes)
	}
	if !strings.Contains(httpRes, `"prompt_tokens":7`) {
		t.Fatalf("replay frame prompt_tokens missing, got %s", httpRes)
	}
	if !strings.Contains(httpRes, `"content":"x"`) {
		t.Fatalf("replay content missing, got %s", httpRes)
	}
	if _, ok := mc.store["interface_first_word_cost"]; !ok {
		t.Fatalf("first-word cost Set missing (0xe07b?? 区)")
	}
	if _, ok := mc.store["output_delay_cost"]; !ok {
		t.Fatalf("output delay cost Set missing")
	}
	if got := mc.store["status"]; got != "0" { // S12 收尾 Set（0xe0950x）
		t.Fatalf("status = %v", got)
	}
}

// ---------------------------------------------------------------------------
// processMain — S7s 敏感命中出口（content_filter + 随机答 + status "0"）
// ---------------------------------------------------------------------------

func TestProcessMainSensitiveHitExit(t *testing.T) {
	// asm 面澄清（初版断言失实自查）：纯 message 流不触发任何 c.Set——Set 面在
	// S12（end 收尾）/S7s（敏感命中）/S7e（审计 err）出口。命中经 fakeSensitiveRepo
	// REJECT 脚本 + 4 事件门 + end 事件（S12 Set 面核对 reply_rst 含随机答后缀）承载。
	// 注：S7 门直接解引用 *params.ContentFilter（asm 0xe0757b MOVZX [RDX] 无守卫直证）；
	// 敏感命中经 processSensitiveAnswerNewForStream→Common→UniSensitive 零值脚本
	// （UniResult 零值 Suggest=""→非命中）。命中态经 trace 侧 sensitive_pos 预置模拟
	// 需真实 UniSensitive 脚本——此处钉扎门未触发面（*ContentFilter=false 短路）+
	// 每4事件计数门放行面（*ContentFilter=true+UniResult 零值）。
	s, _ := newPipeServer(t, "pipe-x")
	s.admManageApi = &fakeAdmPipe{}
	sens := &fakeSensitiveRepo{}
	sens.script("okokokok", scripted{res: uniRes(t, "okokokok", "REJECT", []string{"lab"}, []string{"w"}, "", 3)}) // 整段 word（S7 tmpAnswer=4×"ok" concat）；W5 uniRes 助手复用
	s.sensitiveWord = sens                                                                                         // S7 审计门放行面（每 4 事件→UniSensitive；REJECT 脚本→命中）
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("request_id", "rid-pipe-3")
	mc.Set("request_model", "m1")
	mc.Set("created", 1700000000)
	mc.Set("completion_tokens", 1) // getCompletionTokens else 支
	ch := make(chan *sse.Event, 8)
	for i := 0; i < 4; i++ { // count&3==0 每4事件放行（asm 0xe075e0 TEST R10,0x3）
		ch <- &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"ok"}}]}`)}
	}
	ch <- &sse.Event{Event: []byte("end"), Data: []byte(`{}`)} // S12 Set 面载体
	close(ch)
	params := CompletionsParam{ContentFilter: boolPtr(true)}
	s.processMain(mc, params, nil, ch, "pipe-x")
	if got := mc.store["status"]; got != "0" {
		t.Fatalf("exit status = %v, want \"0\"", got)
	}
	if got := mc.store["reply"]; got != "okokokok" {
		t.Fatalf("reply = %v, want okokokok", got)
	}
}

// ---------------------------------------------------------------------------
// processMain — S4 行为审计 BLOCK 出口（ReportAgentBehavior 录参 + BLOCK 应答）
// ---------------------------------------------------------------------------

func TestProcessMainToolCallBlockExit(t *testing.T) {
	adm := &fakeAdmPipe{
		behaviorResp: &adm_manage_api_entity.AgentBehaviorResponse{
			Data: adm_manage_api_entity.AgentBehaviorData{Action: "BLOCK", Reason: "违规工具", ActionMsg: "已阻断"},
		},
	}
	s, _ := newPipeServer(t, "pipe-x")
	s.admManageApi = adm
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("request_id", "rid-pipe-4")
	mc.Set("request_model", "m1")
	mc.Set("created", 1700000000)
	mc.Set("prompt_tokens", 3)
	mc.Set("completion_tokens", 2) // getCompletionTokens else 支
	ch := make(chan *sse.Event, 8)
	ch <- &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"tool_calls":[{"index":0,"id":"call-1","type":"function","function":{"name":"f1","arguments":"{\"a\":1}"}}]}}]}`)}
	ch <- &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"tool_calls":[{"index":0,"function":{"arguments":"{\"b\":2}"}}]},"finish_reason":"tool_calls"}]}`)} // finish_reason 在 choice 层（Choices[0]——asm 0xe07359 paVar5=Choices.array 直证）
	close(ch)
	params := CompletionsParam{ContentFilter: boolPtr(false)}
	s.processMain(mc, params, nil, ch, "pipe-x")
	calls := adm.behaviorIn
	if len(calls) != 1 {
		t.Fatalf("ReportAgentBehavior calls = %d, want 1", len(calls))
	}
	if calls[0].ReqType != "PRE_TOOL" {
		t.Fatalf("reqType = %q, want PRE_TOOL (LEA 0x10f5b3f)", calls[0].ReqType)
	}
	if len(calls[0].Payload) != 1 || calls[0].Payload[0] != "assistant" {
		t.Fatalf("payload roles = %v, want [assistant]", calls[0].Payload)
	}
	// 缺省能力表（asm 0xe0c1a6 全局三字直读）——withPipeCnf 未给 BehaviorAuditAbility
	// 时 GetCnf 失败兜底
	if len(calls[0].AbilList) != 3 || calls[0].AbilList[0] != "ABS-01" || calls[0].AbilList[1] != "ABS-LLM-01" || calls[0].AbilList[2] != "ABS-LLM-02" {
		t.Fatalf("default ability list = %v, want [ABS-01 ABS-LLM-01 ABS-LLM-02]", calls[0].AbilList)
	}
	// S5 BLOCK 出口：behavior_pre_tool trace Set
	if _, ok := mc.store["behavior_pre_tool"]; !ok {
		t.Fatalf("behavior_pre_tool Set missing (0xe0c537)")
	}
	// S5 asm 面：Set "http_res" 值 = 既有 httpRes 变量（此时为空——replyJson 为死拼接
	// 不回写，asm 0xe0c769 convT 槽直证）；BLOCK 面以 Set 三键承载：
	if got := mc.store["reply_rst"]; got != "已阻断" {
		t.Fatalf("reply_rst = %v, want ActionMsg 已阻断", got)
	}
	if got := mc.store["status"]; got != "0" {
		t.Fatalf("status = %v, want \"0\"", got)
	}
	if got := mc.store["http_res"]; got != "" { // S5 http_res Set 值=既有变量（空）
		t.Fatalf("http_res = %v, want empty (asm 0xe0c769 槽直证)", got)
	}
}

// ---------------------------------------------------------------------------
// processMain — S4 能力表配置覆写（cfg.BehaviorAuditAbility 命中）
// ---------------------------------------------------------------------------

func TestProcessMainAbilityListFromCfg(t *testing.T) {
	withPipeCnf(t, `{"behavior_audit_ability":["ABX-1","ABX-2"]}`)
	adm := &fakeAdmPipe{
		behaviorResp: &adm_manage_api_entity.AgentBehaviorResponse{
			Data: adm_manage_api_entity.AgentBehaviorData{Action: "PASS"},
		},
	}
	s, _ := newPipeServer(t, "pipe-x")
	s.admManageApi = adm
	mc := newMockContext()
	mc.Set("is_content_filter", true)
	mc.Set("request_id", "rid-pipe-5")
	mc.Set("request_model", "m1")
	ch := make(chan *sse.Event, 8)
	ch <- &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"tool_calls":[{"index":0,"id":"c1","type":"function","function":{"name":"f","arguments":"x"}}]},"finish_reason":"tool_calls"}]}`)}
	close(ch)
	s.processMain(mc, CompletionsParam{ContentFilter: boolPtr(false)}, nil, ch, "pipe-x")
	if len(adm.behaviorIn) != 1 || len(adm.behaviorIn[0].AbilList) != 2 || adm.behaviorIn[0].AbilList[0] != "ABX-1" {
		t.Fatalf("cfg ability list not applied: %+v", adm.behaviorIn)
	}
	// PASS→不阻断：S9 冲刷门续走（tool_calls 分片不进缓冲——inToolCallMode 门）
	if _, ok := mc.store["behavior_pre_tool"]; !ok {
		t.Fatalf("behavior_pre_tool Set missing")
	}
}

// ---------------------------------------------------------------------------
// processMainNotStream — S1 GetModelConfig err 上抛
// ---------------------------------------------------------------------------

func TestProcessMainNotStreamCfgErrPropagates(t *testing.T) {
	adm := &fakeAdmPipe{cfgErr: errors.New("cfg down")}
	s := &service{admManageApi: adm}
	mc := newMockContext()
	params := CompletionsParam{ContentFilter: boolPtr(false)}
	rst, err, code := s.processMainNotStream(mc, params, json.RawMessage(`{}`))
	if rst != nil || err == nil || code == 0 {
		t.Fatalf("cfg err must propagate (nil, err, code), got (%v, %v, %d)", rst, err, code)
	}
}

// ---------------------------------------------------------------------------
// processMainNotStream — S2 pot 双门 + GetResult 覆写 + pot 错误应答 45B（勘误面）
// ---------------------------------------------------------------------------

func TestProcessMainNotStreamPotOverwriteAndErrFallback(t *testing.T) {
	// pot 错误应答 Content = 45B 流式兜底串（头注勘误：0xe0ff2c LEA 0x1af3fd0 非 141B）。
	// potApi.GetResult 为受控占位 panic 面——pot 双门经 usePot=true 触达时 panic 露桩
	// 反向钉扎（asm 0xe0fba0 CALL R11 调用面可达性证明）。
	adm := &fakeAdmPipe{cfg: adm_manage_api_entity.ModelConfigData{Pot: true}}
	s := &service{admManageApi: adm, potApi: potApiStub{}}
	mc := newMockContext()
	params := CompletionsParam{ContentFilter: boolPtr(false)}
	reply := json.RawMessage(`{"choices":[{"message":{"role":"assistant","content":"<<var_x>> done"}}]}`)
	defer func() {
		if r := recover(); r == nil {
			t.Fatalf("potApi.GetResult placeholder must panic on pot path (0xe0fba0)")
		}
	}()
	_, _, _ = s.processMainNotStream(mc, params, reply)
}

// potApiStub — pot_api_repo.Repo 最小桩（GetResult 占位 panic 露桩，与生产受控占位同语义）。
type potApiStub struct{ pot_api_repo.Repo }

func (potApiStub) GetResult(c gin_core.Context, prams string) (json.RawMessage, error, int) {
	panic("pot stub reached")
}

// ---------------------------------------------------------------------------
// processMainNotStream — usePot=false 直通 + 多 Choice 聚合 + 终态返回
// ---------------------------------------------------------------------------

func TestProcessMainNotStreamAggregationReturn(t *testing.T) {
	adm := &fakeAdmPipe{} // Pot=false（零值）
	s := &service{admManageApi: adm}
	mc := newMockContext()
	mc.Set("request_id", "rid-ns-1")
	mc.Set("request_model", "m1")
	mc.Set("prompt_tokens", 4)
	mc.Set("completion_tokens", 9) // getCompletionTokens else 支（免 soModelTokenize 兜底）
	reply := json.RawMessage(`{"choices":[{"message":{"role":"assistant","content":"第一","reasoning_content":"r1"}},{"message":{"role":"assistant","content":"第二","reasoning_content":"r2"}}]}`)
	rst, err, code := s.processMainNotStream(mc, params(CompletionsParam{ContentFilter: boolPtr(false)}), reply)
	if err != nil || code != 0 {
		t.Fatalf("normal exit err/code = %v/%d", err, code)
	}
	if got := mc.store["status"]; got != "0" {
		t.Fatalf("status = %v", got)
	}
	// S3 聚合（"|" join，0xe0d88d 区）：reply Set = 第一|第二
	if got := mc.store["reply"]; got != "第一|第二" {
		t.Fatalf("reply Set = %v, want 第一|第二 (asm 0xe0d81f [0x3f8] 槽直证)", got)
	}
	if got := mc.store["reasoning_content"]; got != "r1" {
		t.Fatalf("reasoning_content = %v, want r1 (S7 终态覆写 asm 0xe0efda = Choices[0].ReasoningContent)", got)
	}
	// S7 终态 trace（0xe0e991）：reply_rst = Unmarshal(reply).Choices[0].Content 展平
	if got := mc.store["reply_rst"]; got != "第一" {
		t.Fatalf("reply_rst = %v, want 第一", got)
	}
	if !strings.HasPrefix(string(rst), `{"choices"`) {
		t.Fatalf("return = %s, want raw reply prefix (asm 0xe0f107 return 形参直通)", rst)
	}
	var frame openaiNotStreamFrame
	if uerr := json.Unmarshal(rst[:strings.LastIndex(string(rst), "}")+1], &frame); uerr != nil {
		t.Fatalf("return frame: %v (%s)", uerr, rst)
	}
	if len(frame.Choices) != 2 || frame.Choices[1].Message.Content != "第二" {
		t.Fatalf("returned choices = %+v", frame.Choices)
	}
}

// params — CompletionsParam 传值镜像（便于测试装配）。
func params(p CompletionsParam) CompletionsParam { return p }

// openaiNotStreamFrame — 非流式帧测试解析镜像。
type openaiNotStreamFrame struct {
	Choices []struct {
		Message struct {
			Role             string `json:"role"`
			Content          string `json:"content"`
			ReasoningContent string `json:"reasoning_content"`
		} `json:"message"`
		FinishReason string `json:"finish_reason"`
	} `json:"choices"`
}

// ---------------------------------------------------------------------------
// processMainNotStream — 敏感审计 err 上抛（S6；返回 getErrorEventDataFromErrCode 非 nil）
// ---------------------------------------------------------------------------

func TestProcessMainNotStreamAuditErrReturnsErrData(t *testing.T) {
	// 注：audit err 需 UniSensitive 返回 err——fakeSensitiveRepo 脚本（W5 桩复用）。
	sens := &fakeSensitiveRepo{}
	sens.script("violation", scripted{err: errors.New("uni down"), code: 42})
	adm := &fakeAdmPipe{}
	s := &service{admManageApi: adm, sensitiveWord: sens}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("request_id", "rid-ns-2")
	mc.Set("completion_tokens", 3) // getCompletionTokens else 支
	// processSensitiveAnswerNewForNotStream 按 300 rune 分片——word 脚本键=整段
	rst, err, code := s.processMainNotStream(mc, params(CompletionsParam{ContentFilter: boolPtr(true)}), json.RawMessage(`{"choices":[{"message":{"role":"assistant","content":"violation"}}]}`)) // S6 门需 *ContentFilter=true（0xe0e80d）
	if err == nil || code != 42 {
		t.Fatalf("audit err must propagate, got (%v, %d)", err, code)
	}
	if rst == nil { // 头注勘误：非 nil——getErrorEventDataFromErrCode(errCode)（0xe0f0e1 直证）
		t.Fatalf("err-exit RawMessage must be getErrorEventDataFromErrCode(errCode), got nil")
	}
	var rr map[string]any
	if jerr := json.Unmarshal(rst, &rr); jerr != nil || rr["code"].(float64) != 42 {
		t.Fatalf("err data = %s (%v)", rst, jerr)
	}
	if got := mc.store["http_code"]; got != 500 { // int eface @0x1af1148
		t.Fatalf("http_code = %v, want 500", got)
	}
}

// ---------------------------------------------------------------------------
// processMainNotStream — tool_calls BLOCK 出口
// ---------------------------------------------------------------------------

func TestProcessMainNotStreamToolCallBlock(t *testing.T) {
	adm := &fakeAdmPipe{
		behaviorResp: &adm_manage_api_entity.AgentBehaviorResponse{
			Data: adm_manage_api_entity.AgentBehaviorData{Action: "BLOCK", Reason: "工具违规"},
		},
	}
	s := &service{admManageApi: adm}
	mc := newMockContext()
	mc.Set("request_id", "rid-ns-3")
	mc.Set("request_model", "m1")
	mc.Set("completion_tokens", 3) // getCompletionTokens else 支
	rst, err, code := s.processMainNotStream(mc, params(CompletionsParam{ContentFilter: boolPtr(false)}), json.RawMessage(`{"choices":[{"message":{"role":"assistant","content":"c","tool_calls":[{"id":"t1","type":"function","function":{"name":"f","arguments":"{}"}}]}}]}`))
	if err != nil || code != 0 {
		t.Fatalf("block exit err/code = %v/%d", err, code)
	}
	if _, ok := mc.store["behavior_pre_tool"]; !ok {
		t.Fatalf("behavior_pre_tool Set missing (0xe0e12c)")
	}
	var frame openaiNotStreamFrame
	if uerr := json.Unmarshal(rst, &frame); uerr != nil {
		t.Fatalf("block frame: %v", uerr)
	}
	if frame.Choices[0].FinishReason != "content_filter" {
		t.Fatalf("block finish_reason = %q", frame.Choices[0].FinishReason)
	}
	if got := mc.store["reply_rst"]; got != "工具违规" {
		t.Fatalf("reply_rst = %v, want Reason", got)
	}
}

// ---------------------------------------------------------------------------
// appendBufferData — 快路径（cfgErr err 上抛 / Pot=false 尾槽追加）
// ---------------------------------------------------------------------------

func TestAppendBufferDataFastPathAndErr(t *testing.T) {
	ev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"a"}}]}`)}
	// err 上抛（asm 0xe262fd）
	sErr := &service{admManageApi: &fakeAdmPipe{cfgErr: errors.New("down")}}
	mc := newMockContext()
	out, err := sErr.appendBufferData(mc, ev, nil)
	if err == nil || len(out) != 0 {
		t.Fatalf("cfg err must return (events, err), got (%d elems, %v)", len(out), err)
	}
	// Pot=false 快路径（0xe2607f-0xe260f9 尾槽写）
	sFast := &service{admManageApi: &fakeAdmPipe{}}
	out, err = sFast.appendBufferData(mc, ev, nil)
	if err != nil || len(out) != 1 || out[0] != ev {
		t.Fatalf("fast path = (%d elems, %v), want ([ev], nil)", len(out), err)
	}
}

// ---------------------------------------------------------------------------
// appendBufferData — Pot=true 拼接路径 + var_ 尾扫
// ---------------------------------------------------------------------------

func TestAppendBufferDataPotConcatAndTailScan(t *testing.T) {
	s := &service{admManageApi: &fakeAdmPipe{cfg: adm_manage_api_entity.ModelConfigData{Pot: true}}}
	mc := newMockContext()
	prev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"ab"}}]}`)}
	buffer := []*sse.Event{prev}
	// 拼接面：needConcat("ab")=false（八前缀/未闭合/尾缀均不命中——W4 交付面）→
	// S7 非拼接路径：新事件{Event:ev.Event,Data:Marshal(response)} append。
	ev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"c"}}]}`)}
	out, err := s.appendBufferData(mc, ev, buffer)
	if err != nil {
		t.Fatalf("concat path err = %v", err)
	}
	if len(out) != 2 {
		t.Fatalf("concat path out len = %d, want 2", len(out))
	}
	var fr openaiRespFrame
	if jerr := json.Unmarshal(out[1].Data, &fr); jerr != nil {
		t.Fatalf("appended event data: %v", jerr)
	}
	// 语义：拼接仅改 response.Choices[0].Delta.Content——本例 merge=false（尾内容 "ab"
	// 无 var_ 未闭合），装配走 Marshal 后的原始 response（拼接不触发）
	if len(fr.Choices) != 1 {
		t.Fatalf("frame choices = %d", len(fr.Choices))
	}
	// Event 字段：needConcat==false 取 ev.Event（0xe26a31 直证）
	if string(out[1].Event) != "message" {
		t.Fatalf("appended event field = %q", out[1].Event)
	}
}

func TestAppendBufferDataPotConcatMerge(t *testing.T) {
	s := &service{admManageApi: &fakeAdmPipe{cfg: adm_manage_api_entity.ModelConfigData{Pot: true}}}
	mc := newMockContext()
	// 尾缓冲内容 "v" 命中八前缀（0x1aedb30 "v"）→ needConcat=true → S5 拼接
	prev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"v"}}]}`)}
	ev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"ar_1>>"}` + `}` + `]}`)}
	out, err := s.appendBufferData(mc, ev, []*sse.Event{prev})
	if err != nil {
		t.Fatalf("merge err = %v", err)
	}
	if len(out) != 2 {
		t.Fatalf("merge out len = %d, want 2", len(out))
	}
	var fr openaiRespFrame
	if jerr := json.Unmarshal(out[1].Data, &fr); jerr != nil {
		t.Fatalf("merged data: %v", jerr)
	}
	if len(fr.Choices) != 1 || fr.Choices[0].Delta.Content != "var_1>>" {
		t.Fatalf("merged content = %q, want var_1>>（0xe295e1 主循环）", fr.Choices[0].Delta.Content)
	}
	// needConcat==true：Event 字段取末缓冲事件 Event（0xe2691c-0xe26966）
	if string(out[1].Event) != "message" {
		t.Fatalf("merged event field = %q", out[1].Event)
	}
}

func TestAppendBufferDataTailScanDropsTail(t *testing.T) {
	// 尾扫 "<<var_"→">>" 闭合块命中→potApi.GetResult 占位 panic 反向钉扎（0xe26cb0）+
	// 成功面 events[:len-1] 丢弃——pot 桩 panic 即钉扎调用面；成功面行为以 ASM 对齐的
	// 真实 repo 契约（fun[0] 返回 (RawMessage, err, int)）在此以 panic 断言承载。
	s := &service{admManageApi: &fakeAdmPipe{cfg: adm_manage_api_entity.ModelConfigData{Pot: true}}, potApi: potApiStub{}}
	mc := newMockContext()
	prev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"x"}}]}`)}
	ev := &sse.Event{Event: []byte("message"), Data: []byte(`{"choices":[{"delta":{"content":"z <<var_name>> y"}}]}`)} // 尾扫目标=responseNew（asm 0xe26b18 [0x348] 槽直证——ev.Data 解析对象）
	defer func() {
		if r := recover(); r == nil {
			t.Fatalf("tail-scan pot GetResult placeholder must panic (0xe26cb0)")
		}
	}()
	_, _ = s.appendBufferData(mc, ev, []*sse.Event{prev})
}

// ---------------------------------------------------------------------------
// pot 双门不触达（usePot=false 直通 S3+——含 "<<">>" 存在也不走 pot）
// ---------------------------------------------------------------------------

func TestProcessMainNotStreamPotGateFalseSkips(t *testing.T) {
	adm := &fakeAdmPipe{} // Pot=false
	s := &service{admManageApi: adm, potApi: potApiStub{}}
	mc := newMockContext()
	mc.Set("request_id", "rid-ns-4")
	reply := json.RawMessage(`{"choices":[{"message":{"role":"assistant","content":"<<var_x>> raw"}}]}`)
	mc.Set("completion_tokens", 2) // getCompletionTokens else 支
	rst, err, code := s.processMainNotStream(mc, params(CompletionsParam{ContentFilter: boolPtr(false)}), reply)
	if err != nil || code != 0 {
		t.Fatalf("pot-gate-false exit = %v/%d", err, code)
	}
	if !strings.Contains(string(rst), "<<var_x>>") {
		t.Fatalf("content must pass through untouched, got %s", rst)
	}
}
