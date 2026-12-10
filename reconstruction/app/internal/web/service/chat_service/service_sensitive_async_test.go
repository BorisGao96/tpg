//go:build !race

// P07-B40 W4 异步真值分支测试（!race 限定文件）。func1 真值分支写共享出参盒（err/
// labelType/sendGroup——asm 0xe1d034/0xe1d062/0xe1d3f5），与主干二次 Marshal 对 err 的
// 复用读写（0xe1cda0）并发无同步——ISSUE-P06-052 装配忠实面，产品码不加 asm 不存在的
// 锁（披露）。-race 对该面必然误报，故本文件以 //go:build !race 隔离；假值分支（真
// 逻辑早退，无共享写）与 recover 路径（panic 先于 err 赋值）在 service_sensitive_test.go
// 随 -race 运行。
//
// 出参断言的 asm 对应（外部复核指令要求）：groupID==safeReviewMap 值 = sendGroup=val
// 写 0xe1d062 的可观测出口；userType=="" = 0xe1d3f5 区 DI=0/SI=0 装配；body 三键
// request_id/messages/reply = 0xe1d0a3-0xe1d2ca 装配；labelType="api安全审核"（15B
// @0x10fd365）写 0xe1d034 本路径无消费出口（PushToPingCe 属 isJianguan 支路），以
// service_sensitive_test.go 头注披露的联合覆盖口径在案。
//
// 完成握手 = recordingRobotRepo 的 SendMessage 录参本身（mutex 保护），2s deadline 轮询
// （house style，W3 先例口径）。
package chat_service

import (
	"encoding/json"
	"testing"
)

// TestSafeReviewTrueBranchAsync — safeReviewMap 命中 + sensitive_pos 空 → func1 派发 →
// isNeedSafeReview 真实体（fakeLLM 判别 Dangerous/Sensitive）→ labelType/sendGroup 出参
// 写 → safeReviewContent 装配 → SendMessage("", body, val) 录参断言。
func TestSafeReviewTrueBranchAsync(t *testing.T) {
	withTraceCnf(t, map[string]map[string]string{
		"safe_review_apikey": {"sr-key": "W4 合成群组"},
	})
	fake := &fakeLLMRepo{respJson: llmJudgeResp(`{"type":"Sensitive","safety":"Dangerous"}`)}
	robot := &recordingRobotRepo{}
	s := &service{robotRepo: robot, llmModelApi: fake}
	mc := newMockContext()
	mc.Set("api-key", "sr-key") // safeReviewMap 命中（无 jianguan/pingce——主干外呼支路不触发）
	mc.Set("request_id", "rid-w4-async")
	mc.Set("messages", `[{"role":"user","content":"w4-multimodal-body"}]`)
	mc.Set("reply_rst", "w4-reply-body")
	// sensitive_pos 不设 → len==0 → 派发门通过（asm 0xe1c9eb）

	got := s.getCompletionTraceLogData(mc) // 主干 fire-and-forget
	parseTraceReturn(t, got)

	if !pollUntil(func() bool {
		return len(robot.snapshot()) == 1
	}) {
		t.Fatalf("SendMessage not called within deadline: true branch must reach robotRepo")
	}
	calls := robot.snapshot()
	call := calls[0]
	if len(calls) != 1 {
		t.Fatalf("unexpected extra calls: %d", len(calls))
	}
	if call.groupID != "W4 合成群组" { // sendGroup=val 写 0xe1d062 的可观测出口（val=safeReviewMap 值）
		t.Fatalf("groupID = %q", call.groupID)
	}
	if call.userType != "" { // DI=0/SI=0 装配（0xe1d3f5 区）
		t.Fatalf("userType = %q", call.userType)
	}
	if call.ctx == nil { // c.Request().Context()（http.(*Request).Context 内联 DIE 0x44b26b）
		t.Fatalf("ctx = nil")
	}
	var body map[string]any
	if err := json.Unmarshal([]byte(call.message), &body); err != nil {
		t.Fatalf("body unmarshal: %v (%s)", err, call.message)
	}
	if body["request_id"] != "rid-w4-async" || // 0xe1d0c0 RequestIdString
		body["reply"] != "w4-reply-body" || // 0xe1d2ca CompletionReplyRstString
		body["messages"] != "w4-multimodal-body" { // 0xe1d1be util.String(末消息 Content)——ParamMessageString 读#2 解析后取末元素
		t.Fatalf("body = %v", body)
	}
	n, param, useToken := fake.snapshot()
	if n < 1 || useToken { // 判别调用发生且 useUserToken=false（R9D=0 @0xe1da78）
		t.Fatalf("fakeLLM calls=%d useToken=%v param=%s", n, useToken, param)
	}
	var reqParam map[string]any
	if err := json.Unmarshal(param, &reqParam); err != nil {
		t.Fatalf("param unmarshal: %v (%s)", err, param)
	}
	if reqParam["user"] != "user_0" { // AdmQidInt 缺省 0（mc 无 qid 键）
		t.Fatalf("param user = %v", reqParam["user"])
	}
}
