// P07-B41 交付轮测试面（robot_repo 全函数同包白盒）。语义依据：FUNC-0xd438a0/0xd44240/
// 0xd442a0 五件套（E2 坐标逐断言落点见用例注释）。
//
// 出站纪律（ISSUE-P06-060）：SendMessage 经 http.DefaultTransport 换出面驱动（net/http
// DefaultClient 直连 0x2241770 → DefaultTransport 拦截面），全部走本地 httptest 环回，
// 零真实外联。
//
// 覆盖口径与如实披露：成功路径（URL/方法/头 append 形/请求体 groupRequest 序列化）/
// 5xx 三次重试（0xd43de2 CMP 3 + 0xd43e12 CMP 0x1f4 JGE——计数与阈值双断言）/非 200
// 业务错误 "send message failed, %s"（23B @0x1108063）/gResponse errno!=0 二段错误
// （28B @0x110ee3f）/§12 脱敏常量保形钉扎（62B=0x3e @0x1131d71）。IsDev=true 常量群号
// 支路不驱动（harness env 桩 IsDev 恒 false，桩面非交付面如实披露）。
//
// §12 注记：本文件不含真实凭据/内网地址。
package robot_repo

import (
	"context"
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"sync/atomic"
	"testing"
)

type rtFunc func(*http.Request) (*http.Response, error)

func (f rtFunc) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }

func rtSwap(t *testing.T, rt http.RoundTripper) {
	t.Helper()
	old := http.DefaultTransport
	http.DefaultTransport = rt
	t.Cleanup(func() { http.DefaultTransport = old })
}

// TestSendMessageSuccess — FUNC-0xd438a0 成功路径：URL（33B 格式串 0x11163fa 组装）/
// POST / Authorization=脱敏常量（0xd43c03）/ Content-Type（0xd43cda）/ 请求体
// groupRequest{Type:"text",Groups:[入参群号],Message.Content=Sprintf 模板两占位}
// （0xd43a1b/0xd43a23 len/cap=1 + 0xd43ace 90B 模板）/ gResponse errno==0 → nil。
func TestSendMessageSuccess(t *testing.T) {
	var gotReq *http.Request
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		b, _ := io.ReadAll(r.Body)
		gotReq, gotBody = r, b
		_, _ = io.WriteString(w, `{"errno":0,"message":"ok"}`)
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		u, err2 := url.Parse(srv.URL)
		if err2 != nil {
			panic(err2)
		}
		u.Path, u.RawQuery = r.URL.Path, r.URL.RawQuery
		r2.URL = u
		return srv.Client().Do(r2)
	}))
	err := New("http://unused").SendMessage(context.Background(), "modelA", "boom", "10001")
	if err != nil {
		t.Fatalf("SendMessage err = %v, want nil", err)
	}
	if gotReq.Method != "POST" || !strings.Contains(gotReq.URL.Path, "/360home/send_to_group/") {
		t.Fatalf("req = %v %v", gotReq.Method, gotReq.URL)
	}
	if gotReq.Header.Get("Authorization") != robotAuthorization {
		t.Fatalf("Authorization = %q, want 脱敏常量原值（0xd43c03）", gotReq.Header.Get("Authorization"))
	}
	if gotReq.Header.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q", gotReq.Header.Get("Content-Type"))
	}
	var reqData groupRequest
	if err := json.Unmarshal(gotBody, &reqData); err != nil {
		t.Fatalf("body unmarshal = %v", err)
	}
	if reqData.Type != "text" || len(reqData.Groups) != 1 || reqData.Groups[0] != "10001" {
		t.Fatalf("reqData = %+v", reqData)
	}
	if !strings.Contains(reqData.Message.Content, "modelA") || !strings.Contains(reqData.Message.Content, "boom") {
		t.Fatalf("Message.Content = %q, want 模板两占位", reqData.Message.Content)
	}
}

// TestSendMessageRetryThree5xx — 重试语义（0xd43de2 CMP RAX,3 / 0xd43e0a CMP 0x1f4 JGE）：
// 仅 5xx 重试且上限 3 次；3 次后非 200 → "send message failed, %s"（0xd43f27）。
func TestSendMessageRetryThree5xx(t *testing.T) {
	var calls int32
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		atomic.AddInt32(&calls, 1)
		w.WriteHeader(500)
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		u, err2 := url.Parse(srv.URL)
		if err2 != nil {
			panic(err2)
		}
		u.Path, u.RawQuery = r.URL.Path, r.URL.RawQuery
		r2.URL = u
		return srv.Client().Do(r2)
	}))
	err := New("").SendMessage(context.Background(), "m", "c", "g")
	if err == nil || !strings.Contains(err.Error(), "send message failed") {
		t.Fatalf("err = %v, want send message failed", err)
	}
	if n := atomic.LoadInt32(&calls); n != 3 {
		t.Fatalf("attempts = %d, want 3（重试上限直证）", n)
	}
}

// TestSendMessageGResponseErrnoNonZero — 业务错误路径：errno!=0 →
// "send message failed, %d - %s"（0xd44158）。
func TestSendMessageGResponseErrnoNonZero(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = io.WriteString(w, `{"errno":99,"message":"bad group"}`)
	}))
	defer srv.Close()
	rtSwap(t, rtFunc(func(r *http.Request) (*http.Response, error) {
		r2 := r.Clone(context.Background())
		u, err2 := url.Parse(srv.URL)
		if err2 != nil {
			panic(err2)
		}
		u.Path, u.RawQuery = r.URL.Path, r.URL.RawQuery
		r2.URL = u
		return srv.Client().Do(r2)
	}))
	err := New("").SendMessage(context.Background(), "m", "c", "g")
	if err == nil || !strings.Contains(err.Error(), "send message failed, 99 - bad group") {
		t.Fatalf("err = %v, want fmt.Errorf 二段格式", err)
	}
}

// TestRobotAuthorizationShape — §12 脱敏常量保形钉扎：62B（len 0x3e @0x1131d71 直证）。
func TestRobotAuthorizationShape(t *testing.T) {
	if len(robotAuthorization) != 62 {
		t.Fatalf("robotAuthorization len = %d, want 62", len(robotAuthorization))
	}
	if !strings.HasPrefix(robotAuthorization, "REDACTED_TOKEN_S12_") {
		t.Fatalf("robotAuthorization = %q, want REDACTED 前缀", robotAuthorization)
	}
}
