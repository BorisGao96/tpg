// P07-B40 W2 测试面（service_pre_report.go preReportUse 语义测试，同包白盒）。
// 覆盖：err 直通 360 绕过/非 360 (500,errCode,codeText)/errno 四分支 (401,100x)/
// 成功 Set(pid)+"1-1"/未知 errno 非 360 (500,1003)/未知 errno 360 族 (200,0,"")/
// Swap 状态键 "1-0"/"1-1" 断面/PreReportUseParam 字段装配断言（KeyVal/Model/UseTokensReq/
// UseTokensRep=n×defaultMaxTokens/ReqId/UserId；Images/ImgW/ImgH/Action/Quality/OrgId 零值）。
//
// 断言期望值来自报告/asm 证据（errno→(http,code) 映射表、Swap 键 0x1af3e80/0x1af3e90、
// Set 键 0x1105cac、codeText 文案字节），不复述实现；asm 坐标注释沿 W1 风格。
// 语义依据：FUNC-0xdff2e0 五件套 + service_pre_report.go 头注勘误段。
//
// 测试纪律：admManageApi 经同包白盒换桩（service 字段非导出，New 装配后覆写）；
// dispatchMap 每用例新建 sync.Map，Swap 后 Load 断面（Swap 语义=存新返旧）。
//
// §12 注记：本文件不含真实凭据/内网地址。
package chat_service

import (
	"sync"
	"testing"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// preReportAdmStub — PreReportUse/ReportUse 槽桩（捕获实参）。
type preReportAdmStub struct {
	adm_manage_api_repo.Repo
	rsp      adm_manage_api_entity.PreReportUseResponse
	err      error
	code     int
	gotParam adm_manage_api_entity.PreReportUseParam
}

func (p *preReportAdmStub) PreReportUse(c gin_core.Context, params adm_manage_api_entity.PreReportUseParam) (adm_manage_api_entity.PreReportUseResponse, error, int) {
	p.gotParam = params
	return p.rsp, p.err, p.code
}

func newPreReportService(adm *preReportAdmStub) *service {
	svc := New(&paramStubCache{}, nil)
	s := svc.(*service)
	s.admManageApi = adm
	return s
}

func preReportContext(n, maxTokens int, model string) *paramStubContext {
	c := newParamStubContext()
	c.store["api-key"] = "test-key-abc"
	c.store["prompt_tokens"] = 11
	c.store["completions_param_n"] = n
	c.store["user"] = "u-42"
	c.store["default_max_tokens"] = maxTokens
	c.store["request_model"] = model
	c.store["request_id"] = "req-7"
	return c
}

// TestPreReportUseErrPassthrough — err!=nil 面（asm 0xdff511-0xdff6d4）：非 360 →
// (500, errCode, codeText[errCode]) + Swap("1-0")；360 前缀/包含 → (200,0,"") + Swap("1-1")。
func TestPreReportUseErrPassthrough(t *testing.T) {
	adm := &preReportAdmStub{err: &paramStubError{srvErr}, code: 1003}
	s := newPreReportService(adm)

	// ① 非 360 模型：500/errCode/codeText（0xdff6fe-0xdff735 codeText mapaccess）
	m := &sync.Map{}
	httpCode, errCode, text := s.preReportUse(preReportContext(2, 128, "some-model"), m)
	if httpCode != 500 || errCode != 1003 || text != "服务异常" { // codeText[1003]="服务异常"（MOD-012）
		t.Fatalf("non-360 err: (%v,%v,%q)", httpCode, errCode, text)
	}
	if v, ok := m.Load("1-0"); !ok || v != true { // 键 3B@0x1af3e90
		t.Fatalf("swap 1-0: %v %v", v, ok)
	}
	if _, ok := m.Load("1-1"); ok {
		t.Fatalf("1-1 must not be set on non-360 err")
	}
	// 参数装配断面（0xdff433-0xdff4b3 逐槽）：UseTokensRep=n×defaultMaxTokens（IMUL 0xdff3fe）
	if adm.gotParam.KeyVal != "test-key-abc" || adm.gotParam.Model != "some-model" ||
		adm.gotParam.UseTokensReq != 11 || adm.gotParam.UseTokensRep != 2*128 ||
		adm.gotParam.ReqId != "req-7" || adm.gotParam.UserId != "u-42" {
		t.Fatalf("param assembly mismatch: %+v", adm.gotParam)
	}
	if adm.gotParam.Images != 0 || adm.gotParam.ImgW != 0 || adm.gotParam.ImgH != 0 ||
		adm.gotParam.Action != "" || adm.gotParam.Quality != "" || adm.gotParam.OrgId != 0 {
		t.Fatalf("zero fields must stay zero: %+v", adm.gotParam)
	}

	// ② HasPrefix "360GPT" → 绕过放行（0xdff54d JNZ→fallback）
	m = &sync.Map{}
	httpCode, errCode, text = s.preReportUse(preReportContext(1, 1, "360GPT2"), m)
	if httpCode != 200 || errCode != 0 || text != "" {
		t.Fatalf("360GPT bypass: (%v,%v,%q)", httpCode, errCode, text)
	}
	if _, ok := m.Load("1-1"); !ok {
		t.Fatalf("swap 1-1 missing")
	}

	// ③ Contains "360gpt" → 绕过放行（strings.Index 0x515200 @0xdff56d）
	m = &sync.Map{}
	httpCode, errCode, text = s.preReportUse(preReportContext(1, 1, "vendor-360gpt-lite"), m)
	if httpCode != 200 || errCode != 0 || text != "" {
		t.Fatalf("360gpt contains bypass: (%v,%v,%q)", httpCode, errCode, text)
	}
}

// TestPreReportUseErrnoDispatch — err==nil 面（asm 0xdff740-0xdffa24）：30104/30103/30101/
// 30102 → (401,1004/1006/1007/1008,codeText)；0 → Set(pid)+（200,0,"")；未知 → 非 360
// (500,1003,codeText[1003])、360 族 (200,0,"")（报告面漏分叉勘误段）。
func TestPreReportUseErrnoDispatch(t *testing.T) {
	cases := []struct {
		errno      int
		wantHTTP   int
		wantCode   int
		wantText   string
		wantSwap   string
		wantPIDSet bool
	}{
		{30104, 401, 1004, "余额不足", "1-0", false},      // 0x7598 @0xdff740
		{30103, 401, 1006, "单日限额已满", "1-0", false},    // 0x7597 @0xdff74c
		{30101, 401, 1007, "apikey不存在", "1-0", false}, // 0x7595 @0xdff760
		{30102, 401, 1008, "apikey失效", "1-0", false},  // 0x7596 @0xdff76c
		{0, 200, 0, "", "1-1", true},                  // TEST RAX @0xdff780
		{31415, 500, 1003, "服务异常", "1-0", false},      // default 非 360（0xdff789-0xdffa24）
	}
	for _, tc := range cases {
		adm := &preReportAdmStub{rsp: adm_manage_api_entity.PreReportUseResponse{
			Errno: tc.errno, Data: adm_manage_api_entity.PreReportUseData{Pid: 777},
		}}
		s := newPreReportService(adm)
		c := preReportContext(3, 64, "some-model")
		m := &sync.Map{}
		httpCode, errCode, text := s.preReportUse(c, m)
		if httpCode != tc.wantHTTP || errCode != tc.wantCode || text != tc.wantText {
			t.Fatalf("errno %d: got (%v,%v,%q) want (%v,%v,%q)", tc.errno, httpCode, errCode, text, tc.wantHTTP, tc.wantCode, tc.wantText)
		}
		if v, ok := m.Load(tc.wantSwap); !ok || v != true {
			t.Fatalf("errno %d: swap %q missing", tc.errno, tc.wantSwap)
		}
		if tc.wantPIDSet {
			if v := c.store["adm_pre_report_use_pid"]; v != 777 { // 键 22B@0x1105cac；convT64(RDI=Pid)
				t.Fatalf("errno 0: pid set = %v", v)
			}
		} else if _, ok := c.store["adm_pre_report_use_pid"]; ok {
			t.Fatalf("errno %d: pid must not be set", tc.errno)
		}
	}

	// 未知 errno + 360 族 → fallback 放行（0xdff817-0xdff9c8 第二副本）
	adm := &preReportAdmStub{rsp: adm_manage_api_entity.PreReportUseResponse{Errno: 555}}
	s := newPreReportService(adm)
	m := &sync.Map{}
	httpCode, errCode, text := s.preReportUse(preReportContext(1, 1, "360gpt2"), m)
	if httpCode != 200 || errCode != 0 || text != "" {
		t.Fatalf("unknown errno 360 bypass: (%v,%v,%q)", httpCode, errCode, text)
	}
	if _, ok := m.Load("1-1"); !ok {
		t.Fatalf("unknown errno 360: swap 1-1 missing")
	}
}

const srvErr = "pre-report-down"
