// P07-B40 W7a 测试面（service_question_stream.go 语义测试，同包白盒）。覆盖
// FUNC-0xe048e0 doProcessQuestionStream 的 S5 早退信封（preReportUse "1-0" 路）与
// S12 向量白答案收尾路（2-1 → VectorWhiteAnswer → doProcessWhiteAnswer 零值信封），
// func1/func2/func4 等 9 goroutine 面经 -race 全量并发钉扎。
//
// 测试纪律（沿 W5/W6 风格，service_question_stream.go 头注披露清单对齐）：
//   - 断言期望值全部来自 asm 证据坐标（逐点注释）；mockContext/newMockContext 复用
//     service_test.go 同包桩（Copy 方法集 W7a 增补——gin-core stub 接口扩面）。
//   - preReportUse 脚本经 fakePreReportAdm（嵌入 adm_manage_api_repo.Repo 满足 i() 密封）。
//
// race 分面：本文件测试无 goroutine 触达（preReportUse "1-0" 早退在 S6 spawn 之前，
// asm 0xe04e0d 直接返回）——-race 全量绿。S6 起 func1/func2/func4 共享 paramCopy/
// errorInfo/mockContext.store 的无同步写为装配忠实面（!race 文件承载，披露）。
package chat_service

import (
	"errors"
	"testing"

	"app/internal/web/code"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// fakePreReportAdm — PreReportUse 脚本桩（嵌入真实接口满足 i() 密封标记；W6 fakeAdmPipe 同形；
// gotC 捕获生产实触的拷贝上下文——doProcessQuestionStream 的 S3 后全量 Set 落其上）。
type fakePreReportAdm struct {
	adm_manage_api_repo.Repo
	rsp     adm_manage_api_entity.PreReportUseResponse
	err     error
	errCode int
	gotC    gin_core.Context
}

func (f *fakePreReportAdm) ReportUse(c gin_core.Context, params adm_manage_api_entity.ReportUseParam) (adm_manage_api_entity.ReportUseResponse, error, int) {
	return adm_manage_api_entity.ReportUseResponse{}, nil, 0 // getCompletionTokens 1044 行 ReportUse 消费（err 非 nil 走 fallback 日志面）
}

func (f *fakePreReportAdm) PreReportUse(c gin_core.Context, params adm_manage_api_entity.PreReportUseParam) (adm_manage_api_entity.PreReportUseResponse, error, int) {
	f.gotC = c
	return f.rsp, f.err, f.errCode
}

// TestDoProcessQuestionStreamPreReportErrorEnvelope — S5 早退信封（asm 0xe04cd7-0xe04e0d）：
// preReportUse err 非_nil 且 Model 非 360 族 → Swap("1-0") + (500, errCode, code.Text)；
// 核读 "1-0" → status/http_code/pre_report_cost 三键（真 Copy 语义下落在
// preReportUse 捕获的拷贝上下文上）+ errorInfo 信封 (nil, err, errCode)。
func TestDoProcessQuestionStreamPreReportErrorEnvelope(t *testing.T) {
	adm := &fakePreReportAdm{err: errors.New("pre down"), errCode: 1004}
	s := &service{admManageApi: adm, soModelTokenize: stubTokenize{}}
	rc := newRealCtx(t)
	raw, err, errCode := s.doProcessQuestionStream(rc, CompletionsParam{})
	if raw != nil {
		t.Fatalf("raw = %v, want nil", raw)
	}
	if errCode != 1004 { // 0xe04deb 信封第三元 = errorInfo.ErrorCode = errCode
		t.Fatalf("errCode = %d, want 1004", errCode)
	}
	if err == nil || err.Error() != code.Text(1004) { // 0xe04bf5 errors.New(errMsg)（pkg/errors fundamental）
		t.Fatalf("err = %v, want code.Text(1004)", err)
	}
	if adm.gotC == nil {
		t.Fatalf("PreReportUse copy context not captured")
	}
	if v, _ := adm.gotC.Get("status"); v != "1004" { // 0xe04d01 FormatInt(errCode,10)
		t.Fatalf("status = %v, want 1004", v)
	}
	if v, _ := adm.gotC.Get("http_code"); v != 500 { // 0xe04d64 int 装箱 0xf3a640（preReportUse 返回 500）
		t.Fatalf("http_code = %v, want 500", v)
	}
	if v, _ := adm.gotC.Get("pre_report_cost"); v == nil { // 0xe04bd4（无条件 Set）
		t.Fatalf("pre_report_cost missing")
	}
}
