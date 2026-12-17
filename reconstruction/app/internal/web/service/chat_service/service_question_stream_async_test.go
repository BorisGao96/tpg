//go:build !race

// P07-B40 W7a 异步并发写面测试（!race 限定文件，service_sensitive_flow_async_test.go
// 同款纪律）。doProcessQuestionStream 的 goroutine 编排为装配忠实面，产品码不加 asm
// 不存在的锁（披露）：
//   - func1/func2 并发写共享 paramCopy（asm 0xe069cd/func2 同构区直证）与共享
//     cCopy.Set（mockContext.store / 真 gin Context map 同形无锁）——-race 必然误报，
//     本文件隔离。
//   - 白答案路经 intid.RetrievalWhiteAnswer 上下文键（0x1105d72 22B）短路 processVector
//     → S12 VectorWhiteAnswer 收尾路端到端钉扎。
package chat_service

import (
	"testing"

	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"

	"app/pkg/r3labs/sse"
)

// TestDoProcessQuestionStreamVectorWhiteAnswer — S12 白答案收尾路（asm 0xe05971-0xe05b4f）：
// RetrievalWhiteAnswer 命中 → func1 Swap("2-1") + *whiteAnswerVector；轮询 break →
// Set("reply_rst_source","VectorWhiteAnswer") + doProcessWhiteAnswer(param, 白答) → 零值信封。
// 真 Copy 语义下键面落在 preReportUse 捕获的拷贝上下文上（"retrieval_white_answer" 须于
// Copy 前落真上下文键，拷贝深拷贝键面后 func1 可读）。
func TestDoProcessQuestionStreamVectorWhiteAnswer(t *testing.T) {
	rc := newRealCtx(t)
	rc.Set("retrieval_white_answer", "白答") // intid.RetrievalWhiteAnswer 键 22B@0x1105d72
	adm := &fakePreReportAdm{rsp: adm_manage_api_entity.PreReportUseResponse{Data: adm_manage_api_entity.PreReportUseData{Pid: 1}}}
	s := &service{es: &sse.Server{}, admManageApi: adm, soModelTokenize: stubTokenize{}}
	raw, err, errCode := s.doProcessQuestionStream(rc, CompletionsParam{})
	if raw != nil || err != nil || errCode != 0 { // 0xe05b39 零值信封
		t.Fatalf("envelope = (%v, %v, %d), want (nil, nil, 0)", raw, err, errCode)
	}
	if adm.gotC == nil {
		t.Fatalf("PreReportUse copy context not captured")
	}
	if v, _ := adm.gotC.Get("reply_rst_source"); v != "VectorWhiteAnswer" { // 0xe059c1（值 hdr 0x1af3f40）
		t.Fatalf("reply_rst_source = %v, want VectorWhiteAnswer", v)
	}
	if v, _ := adm.gotC.Get("reply_rst"); v != "白答" { // doProcessWhiteAnswer 1065 行 reply_rst=白答透传
		t.Fatalf("reply_rst = %v, want 白答", v)
	}
}
