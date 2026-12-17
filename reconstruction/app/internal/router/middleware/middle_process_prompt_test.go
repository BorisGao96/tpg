// Reconstruction tests — P07-B44 W12 波2a prompt 族（middle_process_prompt.go 六函数）。
// 真实生产函数直测（无 mock 业务面；promptTemplate 仓库用同包嵌入桩替换，仅改数据源）。
//
// ELF 常量断言：哨兵字面量定长双向核对（16B/18B/13B/9B）、错误码 10128/10112/1001、
// Set 键矩阵、Send 键 user_prompt_id_version 在 system 分支亦落（asm 0xe8cabd 实锚）。
package middleware

import (
	"encoding/json"
	"io"
	"net/http"
	"net/url"
	"strings"
	"testing"

	"github.com/pkg/errors"
	"go.uber.org/zap"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/service/chat_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// promptTplStub — promptTemplate 数据源桩（嵌入接口收口收 i()；仅 GetPromptTemplate 可脚本化）。
type promptTplStub struct {
	adm_manage_api_repo.Repo
	tpl       []adm_manage_api_entity.PromptTemplateMessage
	modelType string
	paramTpl  adm_manage_api_entity.PromptTemplateModelParams
	varParam  adm_manage_api_entity.PromptTemplateVarParams
	tools     []openai_model_entity.ToolStruct
	version   string
	err       error
	errCode   int
}

func (s *promptTplStub) GetPromptTemplate(_ gin_core.Context, _ string) ([]adm_manage_api_entity.PromptTemplateMessage, string, adm_manage_api_entity.PromptTemplateModelParams, adm_manage_api_entity.PromptTemplateVarParams, adm_manage_api_entity.PromptTemplateDatasetsParams, []openai_model_entity.ToolStruct, string, error, int) {
	return s.tpl, s.modelType, s.paramTpl, s.varParam, adm_manage_api_entity.PromptTemplateDatasetsParams{}, s.tools, s.version, s.err, s.errCode
}

// newPromptCtx — 独立 mux 链上捕获一个未消费 Body 的 Context（直调 do/update 层用）。
func newPromptCtx(t *testing.T, body string) gin_core.Context {
	t.Helper()
	mux, err := gin_core.New(zap.NewNop(), gin_core.WithDisablePrometheus())
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	gate := newW12HoldGate(t)
	var captured gin_core.Context
	g := mux.Group("/w13p")
	g.POST("/capture", func(c gin_core.Context) {
		captured = c
		gate.park(c)
	})
	req := &http.Request{Method: http.MethodPost, URL: &url.URL{Path: "/w13p/capture"}, Header: http.Header{}}
	if body != "" {
		req.Body = io.NopCloser(strings.NewReader(body))
	}
	gate.serve(t, mux, req)
	if captured == nil {
		t.Fatalf("ctx not captured")
	}
	return captured
}

// sentinelLenAssertions — 哨兵字面量定长双向核对（asm len 门 0x10/0x12/0xd/0x9）。
func TestPromptSentinelLiteralLengths(t *testing.T) {
	if len("user（prompt）") != 16 { // 0xe8e6ed CMP RSI,0x10
		t.Fatalf("user sentinel len = %d", len("user（prompt）"))
	}
	if len("system（prompt）") != 18 { // 0xe8e7e0 CMP RSI,0x12
		t.Fatalf("system sentinel len = %d", len("system（prompt）"))
	}
	if len("{{#context#}}") != 13 { // 0x10faf58 13B（len 置 0xd @0xe8c25b）
		t.Fatalf("context marker len = %d", len("{{#context#}}"))
	}
	if len("#context#") != 9 { // 0xe8c240 CMP $0x9
		t.Fatalf("context key len = %d", len("#context#"))
	}
}

// TestProcessPromptBindError — 非法 JSON 体：400 + 信封 Code="1001"（errCode 恒 1001
// 特判 @0xe89fb5/0xe89fba），Message = codeText[1001]+":"+reason（concatstring3 中段 ":"）。
func TestProcessPromptBindError(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.ProcessPrompt()}, "/w12/echo", "{invalid", w12Headers())
	if w.Code != http.StatusBadRequest {
		t.Fatalf("code = %d body=%s", w.Code, w.Body.String())
	}
	if ct := w.Header().Get("Content-Type"); ct != "application/json; charset=utf-8" {
		t.Fatalf("content-type = %q", ct)
	}
	var env struct {
		Error struct {
			Code    string `json:"code"`
			Message string `json:"message"`
		} `json:"error"`
	}
	if err := json.Unmarshal(w.Body.Bytes(), &env); err != nil {
		t.Fatalf("envelope: %v body=%s", err, w.Body.String())
	}
	if env.Error.Code != "1001" {
		t.Fatalf("code = %q", env.Error.Code)
	}
	if !strings.Contains(env.Error.Message, "请检查参数类型和必传参数") { // 36B@0x11199dc
		t.Fatalf("message = %q", env.Error.Message)
	}
}

// TestProcessPromptTemplateParamError10128 — system 消息模板参数 Unmarshal 失败：
// doProcessPrompt 特判集 {10128,10112,10113} → (400,1001,codeText[10128])；信封 Message
// 含 "prompt模板参数错误"（code.go 10128 文案）。
func TestProcessPromptTemplateParamError10128(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	body := `{"messages":[{"role":"system","content":"{\"prompt_id\":\"p1\",\"prompt_template_params\":\"{bad\"}"}]}`
	w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{m.ProcessPrompt()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusBadRequest {
		t.Fatalf("code = %d body=%s", w.Code, w.Body.String())
	}
	if !strings.Contains(w.Body.String(), "prompt模板参数错误") {
		t.Fatalf("body = %s", w.Body.String())
	}
}

// TestUpdateParamByPrompt10112Miss — 模板 vars 缺参数：errors.New("prompt template params
// miss")（27B@0x1af1b40）+ errCode 10112 直返（0xe8bcf6 段）。
func TestUpdateParamByPrompt10112Miss(t *testing.T) {
	m := New(zap.NewNop(), newTestCache()).(*middleware)
	m.promptTemplate = &promptTplStub{tpl: []adm_manage_api_entity.PromptTemplateMessage{{Role: "system", Content: "hello {{missing}}"}}}
	c := newPromptCtx(t, "")
	body := `{"prompt_id":"p1","prompt_template_params":{}}`
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "system", Content: body}}}
	_, err, errCode := m.updateParamByPrompt(c, param, false)
	if errCode != 10112 {
		t.Fatalf("errCode = %d", errCode)
	}
	if err == nil || err.Error() != "prompt template params miss" {
		t.Fatalf("err = %v", err)
	}
}

// TestUpdateParamByPromptRenderOK — 正向渲染：{{name}}→值、{{#context#}} 保留、
// messages[0].Content 写回、request_model/messages_outer/prompt_prefix_tokens 落 ctx、
// Model 缺省合并（modelTypeTpl）。
func TestUpdateParamByPromptRenderOK(t *testing.T) {
	m := New(zap.NewNop(), newTestCache()).(*middleware)
	m.promptTemplate = &promptTplStub{
		tpl:       []adm_manage_api_entity.PromptTemplateMessage{{Role: "system", Content: "你好 {{name}} {{#context#}}"}},
		modelType: "tpl-model-x",
	}
	c := newPromptCtx(t, "")
	body := `{"prompt_id":"p1","prompt_template_params":{"name":"世界"}}`
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "system", Content: body}}}
	out, err, errCode := m.updateParamByPrompt(c, param, false)
	if err != nil || errCode != 0 {
		t.Fatalf("err=%v code=%d", err, errCode)
	}
	if got, ok := out.Messages[0].Content.(string); !ok || got != "你好 世界 {{#context#}}" {
		t.Fatalf("content = %#v", out.Messages[0].Content)
	}
	if out.Model != "tpl-model-x" {
		t.Fatalf("model = %q", out.Model)
	}
	if v, ok := c.Get("prompt_prefix_tokens"); !ok || v.(int) != 3 { // countrunes("你好 ")=3
		t.Fatalf("prompt_prefix_tokens = %#v", v)
	}
	if _, ok := c.Get("system_prompt_id"); !ok {
		t.Fatalf("system_prompt_id not set")
	}
	if v, ok := c.Get("system_prompt_tpl_param"); !ok || !strings.Contains(v.(string), `"name":"世界"`) {
		t.Fatalf("system_prompt_tpl_param = %#v", v)
	}
}

// TestUpdateParamByPromptUserBranch — user 分支：尾消息渲染写回、user_prompt_id_version
// 与 is_risk_control_pre_<key>=false（RiskControl 零值）落 ctx；isDispatch=true 不落。
func TestUpdateParamByPromptUserBranch(t *testing.T) {
	zero := 0
	m := New(zap.NewNop(), newTestCache()).(*middleware)
	m.promptTemplate = &promptTplStub{
		tpl:      []adm_manage_api_entity.PromptTemplateMessage{{Role: "user", Content: "hi {{name}}"}},
		version:  "v9",
		varParam: adm_manage_api_entity.PromptTemplateVarParams{VarsData: []adm_manage_api_entity.VarsDataStruct{{RiskControl: &zero, Value: "vx"}}},
	}
	c := newPromptCtx(t, "")
	body := `{"prompt_id":"p2","prompt_template_params":{"name":"朋友"}}`
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "user", Content: body}}}
	out, err, errCode := m.updateParamByPrompt(c, param, false)
	if err != nil || errCode != 0 {
		t.Fatalf("err=%v code=%d", err, errCode)
	}
	if got, ok := out.Messages[0].Content.(string); !ok || got != "hi 朋友" {
		t.Fatalf("content = %#v", out.Messages[0].Content)
	}
	if v, ok := c.Get("user_prompt_id_version"); !ok || v.(string) != "v9" {
		t.Fatalf("version = %#v", v)
	}
	if v, ok := c.Get("is_risk_control_pre_vx"); !ok || v.(bool) != false {
		t.Fatalf("risk flag = %#v", v)
	}
	if _, ok := c.Get("user_prompt_id"); !ok {
		t.Fatalf("user_prompt_id not set")
	}

	// isDispatch=true：Set 键对面静默（in_DIL 判定）。
	c2 := newPromptCtx(t, "")
	if _, err, code := m.updateParamByPrompt(c2, param, true); err != nil || code != 0 {
		t.Fatalf("dispatch err=%v code=%d", err, code)
	}
	if _, ok := c2.Get("user_prompt_id"); ok {
		t.Fatalf("dispatch should not set user_prompt_id")
	}
}

// TestDoProcessPromptSuccess — 正向体：200 + 回卷③ + original_params/request_model/
// messages_outer 三键落 ctx（asm 0xe89b1a/0xe8a0b9/0xe8a0e6）。
func TestDoProcessPromptSuccess(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	body := `{"model":"m0","messages":[]}`
	w := w12ChainHold(t, logger, tc, []gin_core.HandlerFunc{m.ProcessPrompt()}, "/w12/echo", body, w12Headers())
	if w.Code != http.StatusOK {
		t.Fatalf("code = %d body=%s", w.Code, w.Body.String())
	}
	if v, ok := w12Captured.Get("request_model"); !ok || v.(string) != "m0" {
		t.Fatalf("request_model = %#v", v)
	}
	if v, ok := w12Captured.Get("messages_outer"); !ok || v.(string) != "[]" {
		t.Fatalf("messages_outer = %#v", v)
	}
	v, _ := w12Captured.Get("original_params")
	if !strings.Contains(v.(string), `"model":"m0"`) {
		t.Fatalf("original_params = %#v", v)
	}
	if _, ok := w12Captured.Get("process_prompt_cost"); !ok {
		t.Fatalf("process_prompt_cost not set")
	}
}

// TestReplaceToolsQueryValue — web_search→SearchQuery(+0x10)、retrieval→SearchQuery(+0x20)
// 改写；哨兵渲染失败（query 非 map 键且非哨兵命中）→ 10112 提前返回。
func TestReplaceToolsQueryValue(t *testing.T) {
	m := New(zap.NewNop(), newTestCache()).(*middleware)
	c := newPromptCtx(t, "")
	tpl := []adm_manage_api_entity.PromptTemplateMessage{
		{Role: "system", Content: "sys {{k}}"},
		{Role: "user", Content: "usr {{k}}"},
	}
	tools := []openai_model_entity.ToolStruct{
		{Type: "web_search", WebSearch: &openai_model_entity.WebSearchStruct{SearchQuery: "user（prompt）"}},
		{Type: "retrieval", Retrieval: &openai_model_entity.RetrievalStruct{SearchQuery: "system（prompt）"}},
	}
	out, errCode := m.replaceToolsQueryValue(c, tools, map[string]string{"k": "V"}, tpl)
	if errCode != 0 {
		t.Fatalf("errCode = %d", errCode)
	}
	if out[0].WebSearch.SearchQuery != "usr V" {
		t.Fatalf("web_search query = %q", out[0].WebSearch.SearchQuery)
	}
	if out[1].Retrieval.SearchQuery != "sys V" {
		t.Fatalf("retrieval query = %q", out[1].Retrieval.SearchQuery)
	}

	// miss：哨兵未命中尾元素 Role==user（模板首元素为 system）→ 空串 → 10112。
	badTpl := []adm_manage_api_entity.PromptTemplateMessage{{Role: "system", Content: "x"}}
	_, errCode = m.replaceToolsQueryValue(c, tools, map[string]string{}, badTpl)
	if errCode != 10112 { // 0x2780
		t.Fatalf("miss errCode = %d", errCode)
	}
}

// TestGetToolsQueryValue — 哨兵三岔 + mapaccess2 回退（0xe8eb30 段）+ 空串降级。
func TestGetToolsQueryValue(t *testing.T) {
	m := New(zap.NewNop(), newTestCache()).(*middleware)
	c := newPromptCtx(t, "")
	tpl := []adm_manage_api_entity.PromptTemplateMessage{
		{Role: "system", Content: "S {{a}} {{#context#}}"},
		{Role: "user", Content: "U {{a}}"},
	}
	pm := map[string]string{"a": "A"}
	if got := m.getToolsQueryValue(c, "user（prompt）", pm, tpl); got != "U A" {
		t.Fatalf("user = %q", got)
	}
	if got := m.getToolsQueryValue(c, "system（prompt）", pm, tpl); got != "S A " { // {{#context#}} 13B 剥除（getToolsQueryValue 尾段 Replace→""）
		t.Fatalf("system = %q", got)
	}
	if got := m.getToolsQueryValue(c, "a", pm, tpl); got != "A" { // mapaccess2 回退（0xe8eb30 段）
		t.Fatalf("fallback = %q", got)
	}
	if got := m.getToolsQueryValue(c, "absent", pm, tpl); got != "" {
		t.Fatalf("absent = %q", got)
	}
	if got := m.getToolsQueryValue(c, "absent", pm, tpl); got != "" {
		t.Fatalf("absent = %q", got)
	}
	if got := m.getToolsQueryValue(c, "user（prompt）", pm, nil); got != "" { // 空模板降级
		t.Fatalf("nil tpl = %q", got)
	}
}

// TestUpdateParamByPromptTplRepoError — GetPromptTemplate err 直透（0xe8b52b 段）。
func TestUpdateParamByPromptTplRepoError(t *testing.T) {
	m := New(zap.NewNop(), newTestCache()).(*middleware)
	m.promptTemplate = &promptTplStub{err: errors.New("tpl down"), errCode: 50001}
	c := newPromptCtx(t, "")
	body := `{"prompt_id":"p1","prompt_template_params":{}}`
	param := chat_service.CompletionsParam{Messages: []openai_model_entity.Message{{Role: "system", Content: body}}}
	_, err, errCode := m.updateParamByPrompt(c, param, false)
	if errCode != 50001 || err == nil || err.Error() != "tpl down" {
		t.Fatalf("err=%v code=%d", err, errCode)
	}
}
