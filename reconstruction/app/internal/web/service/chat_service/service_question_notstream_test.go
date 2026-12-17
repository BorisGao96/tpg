// P07-B40 W7b 测试面（service_question_notstream.go 语义测试，同包白盒）。
// 覆盖：S4 预上报失败早退信封（race 安全——早退先于 goroutine 派生，零并发写）+
// S2/S3/S4 键断面（pre_report_cost/status/http_code）+ ErrorInfoStr 发布；
// 白答案全流程（2-1 向量白 → S10 尾部 → doProcessWhiteAnswerNotStream 信封）在
// service_question_notstream_async_test.go（//go:build !race——func1/func2 对共享
// *params 写回为装配忠实裸写，-race 必然误报，W4/W5 先例同口径披露）。
//
// 断言期望值来自 asm/DWARF 证据（信封寄存器面 0xe10dab-0xe10dcd、状态键 6B@0x10efff8/
// 9B@0x10f69e9、pre_report_cost int64 装箱、箱 0x1af3e90 实读 "1-0"），不复述实现。
//
// §12 注记：本文件不含真实凭据/内网地址；测试串均为合成值。
package chat_service

import (
	"strconv"
	"testing"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// notStreamAdmStub — PreReportUse/ReportUse 双槽桩（捕获 ReportUse 调用；gotC 捕获生产实触的
// 拷贝上下文——doProcessQuestionNotStream 的 Copy 后全量 Set 落其上，360 绕过路经 ReportUse 捕获）。
type notStreamAdmStub struct {
	adm_manage_api_repo.Repo
	rsp      adm_manage_api_entity.PreReportUseResponse
	err      error
	code     int
	reported int
	gotC     gin_core.Context
}

func (p *notStreamAdmStub) PreReportUse(c gin_core.Context, params adm_manage_api_entity.PreReportUseParam) (adm_manage_api_entity.PreReportUseResponse, error, int) {
	p.gotC = c
	return p.rsp, p.err, p.code
}

func (p *notStreamAdmStub) ReportUse(c gin_core.Context, params adm_manage_api_entity.ReportUseParam) (adm_manage_api_entity.ReportUseResponse, error, int) {
	p.reported++
	p.gotC = c
	return adm_manage_api_entity.ReportUseResponse{}, nil, 0
}

func newNotStreamService(adm *notStreamAdmStub) *service {
	svc := New(&paramStubCache{}, nil)
	s := svc.(*service)
	s.admManageApi = adm
	return s
}

func notStreamContext(model string) *paramStubContext {
	c := newParamStubContext()
	c.store["api-key"] = "test-key-w7b"
	c.store["request_model"] = model
	c.store["prompt_tokens"] = 7
	c.store["completion_tokens"] = 5 // getCompletionTokens 免 tokenize 桩门（<1 → soModelTokenize 间接面）
	c.store["request_id"] = "req-w7b"
	c.store["default_max_tokens"] = 16
	c.store["completions_param_n"] = 1
	return c
}

// realNotStreamContext — 真 gin-core 上下文（Copy 深拷贝键面后 preReportUse/白答案路可读；
// 七键值与 notStreamContext 形态一致）。
func realNotStreamContext(t *testing.T, model string) gin_core.Context {
	c := newRealCtx(t)
	c.Set("api-key", "test-key-w7b")
	c.Set("request_model", model)
	c.Set("prompt_tokens", 7)
	c.Set("completion_tokens", 5) // getCompletionTokens 免 tokenize 桩门（<1 → soModelTokenize 间接面）
	c.Set("request_id", "req-w7b")
	c.Set("default_max_tokens", 16)
	c.Set("completions_param_n", 1)
	return c
}

// TestDoProcessQuestionNotStreamPreReportError — S2+S3+S4 面：非 360 预上报失败 →
// Swap("1-0") → 早退信封 (nil, errors.New(codeText), errCode)（0xe10dab-0xe10dcd）+
// status/http_code/pre_report_cost 三键（真 Copy 语义下落在 preReportUse 捕获的拷贝上下文上）。
func TestDoProcessQuestionNotStreamPreReportError(t *testing.T) {
	adm := &notStreamAdmStub{err: &paramStubError{srvErr}, code: 1003}
	s := newNotStreamService(adm)
	c := realNotStreamContext(t, "some-model-w7b")

	reply, err, errCode := s.doProcessQuestionNotStream(c, CompletionsParam{Model: "some-model-w7b"})
	if reply != nil {
		t.Fatalf("reply must be nil on early exit: %v", reply)
	}
	if errCode != 1003 || err == nil || err.Error() != "服务异常" { // errorInfo 发布 0xe10bc8 区（pkg/errors fundamental）
		t.Fatalf("envelope: code=%d err=%v", errCode, err)
	}
	if adm.gotC == nil {
		t.Fatalf("PreReportUse copy context not captured")
	}
	if v, _ := adm.gotC.Get("status"); v != strconv.Itoa(1003) { // strconv.Itoa 面 0xe10cb4
		t.Fatalf("status key: %v", v)
	}
	if v, _ := adm.gotC.Get("http_code"); v != 500 { // int 装箱 @0xe10d00
		t.Fatalf("http_code key: %v", v)
	}
	if _, ok := adm.gotC.Get("pre_report_cost"); !ok { // int64 装箱 @0xe10b20-0xe10b8d
		t.Fatalf("pre_report_cost missing")
	}
	if _, ok := adm.gotC.Get("reply_rst_source"); ok {
		t.Fatalf("reply_rst_source must be absent on early exit")
	}
}

// TestDoProcessQuestionNotStreamWhiteAnswerFlow — 全流程正向用例（!race 文件承载），
// 见 service_question_notstream_async_test.go。
