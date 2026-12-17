// chat_handler 单元测试 — 针对恢复语义（func1 三闭包：绑定失败/错误码分流/非流式写回）。
// 测试替身均为本文件内最小 fake（嵌入 gin_core.Context 仅覆写被测路径触达的方法；
// Copy 返回未导出 *context、ResponseWriter 返回 gin.ResponseWriter，均不覆写/由垫面承接；
// chat_service.Service 经接口内嵌伪造——其含 unexported 方法 i()，外包裹嵌不可实现）。
package chat_handler

import (
	"encoding/json"
	"errors"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/gin-gonic/gin"

	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

type recordedCall struct {
	status int
	obj    any
}

type fakeContext struct {
	gin_core.Context
	body  string
	gets  map[string]any
	abort []recordedCall
	jsons []recordedCall
}

func (f *fakeContext) ClientIP() string { return "" }
func (f *fakeContext) Get(key string) (any, bool) {
	v, ok := f.gets[key]
	return v, ok
}
func (f *fakeContext) Header() http.Header { return http.Header{} }
func (f *fakeContext) Path() string        { return "/v1/chat/completions" }
func (f *fakeContext) Request() *http.Request {
	req := httptest.NewRequest("POST", "/v1/chat/completions", strings.NewReader(f.body))
	return req
}
func (f *fakeContext) ResponseWriter() gin.ResponseWriter {
	gc, _ := gin.CreateTestContext(httptest.NewRecorder())
	return gc.Writer
}
func (f *fakeContext) Set(key string, value any) {}
func (f *fakeContext) ShouldBindJSON(obj any) error {
	return json.NewDecoder(strings.NewReader(f.body)).Decode(obj)
}
func (f *fakeContext) Mid() string { return "" }
func (f *fakeContext) AbortWithStatusJSON(code int, obj any) {
	f.abort = append(f.abort, recordedCall{code, obj})
}
func (f *fakeContext) JSON(code int, obj any) { f.jsons = append(f.jsons, recordedCall{code, obj}) }

type fakeService struct {
	chat_service.Service // 内嵌接口：补齐 unexported i() 方法集
	gotModel             string
	gotC                 gin_core.Context
	retRaw               []byte
	retErr               error
	retCode              int
}

func (f *fakeService) Completions(c gin_core.Context, p chat_service.CompletionsParam) (json.RawMessage, error, int) {
	f.gotC = c
	f.gotModel = p.Model
	return f.retRaw, f.retErr, f.retCode
}
func (f *fakeService) CompletionsEval(c gin_core.Context, p chat_service.CompletionsEvalParam) (json.RawMessage, error, int) {
	f.gotC = c
	f.gotModel = p.Model
	return f.retRaw, f.retErr, f.retCode
}
func (f *fakeService) CompletionsEvaluate(c gin_core.Context, p chat_service.CompletionsEvaluateParam) (json.RawMessage, error, int) {
	f.gotC = c
	f.gotModel = p.Model
	return f.retRaw, f.retErr, f.retCode
}

func newTestHandler(svc chat_service.Service) *handler {
	return New(nil, nil, svc)
}

func TestCompletionsBindError(t *testing.T) {
	svc := &fakeService{}
	h := newTestHandler(svc)
	c := &fakeContext{body: "{invalid"}
	h.Completions()(c)
	if svc.gotC != nil {
		t.Fatalf("service must not be called on bind error")
	}
	if len(c.abort) != 1 || c.abort[0].status != 400 {
		t.Fatalf("abort = %+v, want one 400", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiNotStreamErrorResponse)
	if resp.Error.Code != "1001" || resp.Error.Message != "参数错误" {
		t.Fatalf("error body = %+v", resp.Error)
	}
}

func TestCompletionsSuccessNonStream(t *testing.T) {
	svc := &fakeService{retRaw: []byte(`{"ok":true}`)}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"m1","messages":[{"role":"user","content":"hi"}]}`}
	h.Completions()(c)
	if svc.gotModel != "m1" {
		t.Fatalf("model = %q", svc.gotModel)
	}
	if len(c.jsons) != 1 || c.jsons[0].status != 200 {
		t.Fatalf("json = %+v", c.jsons)
	}
	if string(c.jsons[0].obj.(json.RawMessage)) != `{"ok":true}` {
		t.Fatalf("raw = %v", c.jsons[0].obj)
	}
}

func TestCompletionsStreamSkipsResponse(t *testing.T) {
	svc := &fakeService{retRaw: []byte(`{"ok":true}`)}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"m1","stream":true}`}
	h.Completions()(c)
	if len(c.jsons) != 0 {
		t.Fatalf("stream request must not write response, got %+v", c.jsons)
	}
}

func TestCompletionsErrorRateLimit(t *testing.T) {
	svc := &fakeService{retErr: errors.New("boom"), retCode: 10101}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"m1"}`}
	h.Completions()(c)
	if len(c.abort) != 1 || c.abort[0].status != 429 {
		t.Fatalf("abort = %+v, want 429", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiNotStreamErrorResponse)
	if resp.Error.Code != "10101" || resp.Error.Message != "boom" {
		t.Fatalf("error body = %+v", resp.Error)
	}
}

func TestCompletionsErrorAuthUsesCodeText(t *testing.T) {
	svc := &fakeService{retErr: errors.New("secret"), retCode: 1004}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"m1"}`}
	h.Completions()(c)
	if len(c.abort) != 1 || c.abort[0].status != 401 {
		t.Fatalf("abort = %+v, want 401", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiNotStreamErrorResponse)
	if resp.Error.Message != "余额不足" {
		t.Fatalf("auth path must use codeText, got %q", resp.Error.Message)
	}
}

func TestCompletionsErrorDefault500(t *testing.T) {
	svc := &fakeService{retErr: errors.New("x"), retCode: 9999}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"m1"}`}
	h.Completions()(c)
	if len(c.abort) != 1 || c.abort[0].status != 500 {
		t.Fatalf("abort = %+v, want 500", c.abort)
	}
}

func TestCompletionsEvaluateBindError(t *testing.T) {
	svc := &fakeService{}
	h := newTestHandler(svc)
	c := &fakeContext{body: "{invalid"}
	h.CompletionsEvaluate()(c)
	if len(c.abort) != 1 || c.abort[0].status != 200 {
		t.Fatalf("abort = %+v, want one 200", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiForEvaluateResponse)
	if resp.Status != "failed" || resp.Reason != "参数错误" {
		t.Fatalf("body = %+v", resp)
	}
}

func TestCompletionsEvaluateSuccess(t *testing.T) {
	svc := &fakeService{retRaw: []byte(`{"content":"c"}`)}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"ev","messages":[{"role":"user","content":"q"}]}`}
	h.CompletionsEvaluate()(c)
	if svc.gotModel != "ev" || len(c.jsons) != 1 || c.jsons[0].status != 200 {
		t.Fatalf("svc.model=%q jsons=%+v", svc.gotModel, c.jsons)
	}
}

func TestCompletionsEvaluateErrorWrapped200(t *testing.T) {
	svc := &fakeService{retErr: errors.New("e"), retCode: 10110}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"ev"}`}
	h.CompletionsEvaluate()(c)
	if len(c.abort) != 1 || c.abort[0].status != 200 {
		t.Fatalf("abort = %+v, want 200", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiForEvaluateResponse)
	if resp.Status != "failed" || resp.Reason != "服务异常" {
		t.Fatalf("body = %+v", resp)
	}
}

func TestCompletionsEvalBindError(t *testing.T) {
	svc := &fakeService{}
	h := newTestHandler(svc)
	c := &fakeContext{body: "{invalid"}
	h.CompletionsEval()(c)
	if len(c.abort) != 1 || c.abort[0].status != 200 {
		t.Fatalf("abort = %+v, want one 200", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiForEvalResponse)
	if resp.Status != "failed" || resp.Reason != "参数错误" {
		t.Fatalf("body = %+v", resp)
	}
}

func TestCompletionsEvalSuccess(t *testing.T) {
	svc := &fakeService{retRaw: []byte(`{"content":"e"}`)}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"ev2"}`}
	h.CompletionsEval()(c)
	if svc.gotModel != "ev2" || len(c.jsons) != 1 || c.jsons[0].status != 200 {
		t.Fatalf("svc.model=%q jsons=%+v", svc.gotModel, c.jsons)
	}
}

func TestCompletionsEvalErrorWrapped200(t *testing.T) {
	svc := &fakeService{retErr: errors.New("e"), retCode: 10102}
	h := newTestHandler(svc)
	c := &fakeContext{body: `{"model":"ev2"}`}
	h.CompletionsEval()(c)
	if len(c.abort) != 1 || c.abort[0].status != 200 {
		t.Fatalf("abort = %+v, want 200", c.abort)
	}
	resp := c.abort[0].obj.(openai_model_entity.OpenaiForEvalResponse)
	if resp.Status != "failed" || resp.Reason != "服务异常" {
		t.Fatalf("body = %+v", resp)
	}
}
