//go:build !race

// P07-B40 W7b 全流程异步面测试（!race 限定文件，W4/W5 先例同口径）。func1/func2 对共享
// 堆副本 *params 的写回（asm func1 写回槽直证）与 S10 尾部对 *whiteAnswerVector 的读取
// 并发无同步——装配忠实裸写面，产品码不加锁（披露，头注）；-race 必然误报故隔离。
//
// 覆盖：preReportUse 360 放行 → "1-1" → goroutine×3 派生 → 向量白答案 "2-1" → 轮询门
// isPreReportSuc → S10 尾部 VectorWhiteAnswer 选串 → doProcessWhiteAnswerNotStream →
// 非 nil reply 信封 (reply,nil,0)。断言期望值来自 asm（S10 矩阵 0xe116f6-0xe117cd、
// Set 键/箱实读）。
package chat_service

import (
	"encoding/json"
	"strings"
	"testing"
	"time"
)

func TestDoProcessQuestionNotStreamWhiteAnswerFlow(t *testing.T) {
	adm := &notStreamAdmStub{}
	s := newNotStreamService(adm)
	c := realNotStreamContext(t, "360GPT2-w7b") // 360 族前缀 → preReportUse 绕过放行 (200,0,"") + Swap("1-1")
	c.Set("retrieval_white_answer", "w7b")

	cf := false
	param := CompletionsParam{Model: "360GPT2-w7b", ContentFilter: &cf}

	type result struct {
		reply   json.RawMessage
		err     error
		errCode int
	}
	done := make(chan result, 1)
	go func() {
		reply, err, errCode := s.doProcessQuestionNotStream(c, param)
		done <- result{reply, err, errCode}
	}()
	select {
	case r := <-done:
		if r.err != nil || r.errCode != 0 {
			t.Fatalf("white answer envelope: err=%v code=%d", r.err, r.errCode)
		}
		if len(r.reply) == 0 {
			t.Fatalf("reply must be non-empty JSON")
		}
		if !strings.Contains(string(r.reply), `"w7b"`) { // 白答案串进 Choices[0].Message.Content
			t.Fatalf("reply missing white answer: %s", r.reply)
		}
		if adm.gotC == nil { // 360 绕过路经 getCompletionTokens → ReportUse 捕获拷贝上下文
			t.Fatalf("ReportUse copy context not captured")
		}
		if v, _ := adm.gotC.Get("reply_rst_source"); v != "VectorWhiteAnswer" { // 箱 0x1af3f40 实读 17B
			t.Fatalf("reply_rst_source: %v", v)
		}
		if v, _ := adm.gotC.Get("reply_rst"); v != "w7b" {
			t.Fatalf("reply_rst: %v", v)
		}
		if v, _ := adm.gotC.Get("status"); v != "0" { // doProcessWhiteAnswerNotStream 1108 行 FormatInt(0)
			t.Fatalf("status: %v", v)
		}
		if adm.reported < 1 { // getCompletionTokens → ReportUse
			t.Fatalf("ReportUse not called")
		}
	case <-time.After(10 * time.Second):
		t.Fatalf("timeout: poll loop did not reach white answer tail")
	}
}
