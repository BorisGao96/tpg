// P07-B40 W8A 测试面（//go:build !race 承载）。reportToolCallMessages.func1 对捕获的
// postTool 直写为装配忠实裸写（asm 0xdf61e5-0xdf6269 无同步——ISSUE-P06-052 红线禁止
// 添加不存在的锁），主测 goroutine 轮询读必然 -race 误报：回填断言与 recover 零值断言
// 移本文件（W4/W5/W7 notstream/stream async 先例同口径披露）。
//
// §12 注记：本文件不含真实凭据/内网地址。
//go:build !race

package chat_service

import (
	"encoding/json"
	"strings"
	"testing"
	"time"

	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service/entity"
)

// TestReportToolCallMessagesFillAsync — postTool 回填面（func1 0xdf61e5-0xdf6269：
// Action←Data.Action / HitInfo←Data.Reason / RiskType←Data.RiskType / RiskLevel←
// Data.RiskLevelCode，err==nil && resp!=nil 双门）。
func TestReportToolCallMessagesFillAsync(t *testing.T) {
	adm := &reportAdmStub{resp: &adm_manage_api_entity.AgentBehaviorResponse{Data: adm_manage_api_entity.AgentBehaviorData{
		Action: "BLOCK", Reason: "hit-w8a", RiskType: []string{"rt1"}, RiskLevelCode: 3,
	}}}
	s := newNotStreamService(&notStreamAdmStub{})
	s.admManageApi = adm
	c := newParamStubContext()
	c.store["is_private"] = false // IsPrivateBool false → 缺省能力表（0xdf5ed0）
	s.reportToolCallMessages(c, []openai_model_entity.Message{
		{Role: "user", Content: "q"},
		{Role: "assistant", Content: "call"},
		{Role: "tool", Content: "result"},
	})
	pt := c.store["behavior_post_tool"].(*entity.BehaviorSecurityItemTraceStruct) // 值型 0xf160e0 @0xdf5e7a
	deadline := time.Now().Add(3 * time.Second)
	for time.Now().Before(deadline) && pt.Action != "BLOCK" { // 回填轮询（裸写消费面）
		time.Sleep(10 * time.Millisecond)
	}
	if pt.Action != "BLOCK" || pt.HitInfo != "hit-w8a" || pt.RiskLevel != 3 { // 0xdf61dd/0xdf61e1/0xdf6269
		t.Fatalf("postTool fill: %+v", pt)
	}
	if len(pt.RiskType) != 1 || pt.RiskType[0] != "rt1" { // 0xdf6209-0xdf6230 切片三字
		t.Fatalf("riskType: %v", pt.RiskType)
	}
	if len(pt.Payload) != 2 || cap(pt.Payload) != 2 { // len2 @0xdf5dd2 / cap=len-idx+1 @0xdf5df0
		t.Fatalf("payload: %d/%d", len(pt.Payload), cap(pt.Payload))
	}
}

// TestReportToolCallMessagesPanicRecoveredAsync — func1.1 recover 防线（FUNC-0xe2ab60）：
// stub panic 被吞并，postTool 保持零值、进程不崩。
func TestReportToolCallMessagesPanicRecoveredAsync(t *testing.T) {
	adm := &reportAdmStub{panicMode: true}
	s := newNotStreamService(&notStreamAdmStub{})
	s.admManageApi = adm
	c := newParamStubContext()
	s.reportToolCallMessages(c, []openai_model_entity.Message{{Role: "user"}, {Role: "tool"}})
	deadline := time.Now().Add(3 * time.Second)
	for time.Now().Before(deadline) && adm.calls.Load() == 0 {
		time.Sleep(10 * time.Millisecond)
	}
	time.Sleep(50 * time.Millisecond) // recover 已落 zap
	if pt, ok := c.store["behavior_post_tool"].(*entity.BehaviorSecurityItemTraceStruct); ok && pt.Action != "" {
		t.Fatalf("postTool must stay zero after panic: %+v", pt)
	}
}

// TestCompletionsEvaluateStreamFull / Eval —— 流式支路真核端到端（!race 分面；合并轮整改：
// W8A 初版两测位于 race 文件，W8B 真核交付后 func1 goroutine 的错误报告块 Set 与主测
// store 读构成真实竞态（052 同族装配面，零新增锁）——全断言版移本文件。-race 同步面
// 见 TestCompletionsEvaluateStreamRaceFace / TestCompletionsEvalStreamRaceFace；goroutine
// 内部语义另由 W8B 核级测试覆盖（TestForEvaluateStreamReplayAndUsage 等）。
// TestCompletionsEvalStreamFull 驱动真实 GetModelConfig 错误面（func1 →
// getModelParamForEval err → reportStreamErrBlock 共享 store 写）。
func TestCompletionsEvaluateStreamFull(t *testing.T) {
	s, c, req := evalStreamService(t)
	cf := false
	stream := true
	param := CompletionsEvaluateParam{Model: "evaluate-model-w8a", ContentFilter: &cf, Stream: &stream,
		Messages: []openai_model_entity.MessageForEvaluate{{SenderType: "USER", Text: "hi"}}}

	reply, err, code := s.CompletionsEvaluate(c, param)
	if reply != nil || err != nil || code != 0 { // 恒 200 信封 0xdf6d94-0xdf6da0
		t.Fatalf("envelope: (%v,%v,%d)", reply, err, code)
	}
	if got := c.rw.Header().Get("X-Accel-Buffering"); got != "no" { // 17B @0x10ffc2c/"no" @0x10e9162
		t.Fatalf("X-Accel-Buffering: %q", got)
	}
	if !strings.Contains(req.URL.RawQuery, "stream=") { // setStreamParams 0xdf8f43 覆写
		t.Fatalf("rawQuery: %q", req.URL.RawQuery)
	}
	var pj map[string]any
	if err := json.Unmarshal([]byte(c.store["params"].(string)), &pj); err != nil || pj["model"] != "evaluate-model-w8a" {
		t.Fatalf("params model (覆写前原值，0xdf6adc 在 Set 后): %v %v", pj["model"], err)
	}
	if _, ok := c.store["messages"]; !ok {
		t.Fatalf("messages key missing")
	}
}

func TestCompletionsEvalStreamFull(t *testing.T) {
	s, c, _ := evalStreamService(t)
	cf := false
	stream := true
	param := CompletionsEvalParam{Model: "eval-model-w8a", ContentFilter: &cf, Stream: &stream,
		Dialogue: []openai_model_entity.Message{{Role: "user", Content: "hi"}}}

	reply, err, code := s.CompletionsEval(c, param)
	if reply != nil || err != nil || code != 0 {
		t.Fatalf("envelope: (%v,%v,%d)", reply, err, code)
	}
	var pj map[string]any
	if err := json.Unmarshal([]byte(c.store["params"].(string)), &pj); err != nil || pj["model"] != "eval-model-w8a" {
		t.Fatalf("params: %v %v", pj["model"], err) // 无 Model 覆写（asm 无 0x10f9d89）
	}
	if _, ok := pj["dialogue"]; !ok {
		t.Fatalf("dialogue key missing in params json")
	}
}
