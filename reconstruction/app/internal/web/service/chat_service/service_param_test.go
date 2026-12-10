// P07-B40 W2 测试面（service_param.go 四函数语义测试，同包白盒）。覆盖：
// getModelRedirect（Errno 门四路径 + Bearer 剥离断言）/ getModelParamForEvaluate（360 门/
// role 重写缺键置空/六参数门边界含闭区间端点/V9.3 缺省/Marshal 面）/ getModelParamForEval
// （GetModelConfig err 直通/B10Param 分叉/特型前缀匹配（含长于字面量的串）/Stop 缺省与覆盖/
// MaxTokens 门位分叉）/ getModelParam（GetCnf 失败默认集/GPU 超限 10146 契约 + model_usage
// Set/FallbackThreshold 与 isVip 门链/perf 切换链/360gpt-pro-2k token+function 回退/
// B10Param 特型面含 Stop 归一化与超参缺省/V10.2.72 谢邀改写/zhinao 系统提示合并+追加/
// no_think/chat_template_kwargs/工具过滤/字段装配 Marshal 面）。
//
// 断言期望值全部来自报告/asm 证据（错误码 10146/10120/1003-1008、门区间端点、缺省常量
// 0.7/1.0/0.1/0.2/0.0001/-1/100、文案字节），不复述实现；asm 坐标注释沿 B37/B38/B39/W1 风格。
// 语义依据：FUNC-0xe15000/0xe156c0/0xe16060/0xe16380 五件套 + service_param.go 头注勘误段。
//
// 测试纪律：
//   - 本文件自带 stubContext/paramStubAdm/paramStubGpu/paramStubTokenize（W1 mockContext
//     不覆写 Header，getModelRedirect 需独立桩；命名加 param 前缀防与 service_test.go 面撞名）。
//   - GetCnf 经 configs.GetConfig() 存活指针改写 ConfigExt.CnfFile 指向 /tmp 测试文件
//     （每次调用重读盘，config.go:27 语义）；失败路径用不存在路径触发。
//   - marshal 失败分支（10120）在本族类型的可构造输入下不可达（全字段可序列化），
//     如实不测，不伪造触发面。
//
// §12 注记：本文件不含真实凭据/内网地址；测试键值均为合成串。
package chat_service

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"testing"

	"app/configs"
	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/so_model_tokenize_repo"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// paramStubContext — W2 测试桩（gin_core.Context 七方法面全量覆写；与 W1 mockContext
// 独立命名防方法集冲突）。
type paramStubContext struct {
	store map[string]any
	hdr   http.Header
}

func newParamStubContext() *paramStubContext {
	return &paramStubContext{store: map[string]any{}, hdr: http.Header{}}
}

func (m *paramStubContext) Get(key string) (any, bool) { return m.store[key], m.store[key] != nil }
func (m *paramStubContext) Set(key string, value any)  { m.store[key] = value }
func (m *paramStubContext) Path() string               { return "/test" }
func (m *paramStubContext) Request() *http.Request     { return &http.Request{Header: m.hdr} }
func (m *paramStubContext) ClientIP() string           { return "127.0.0.1" }
func (m *paramStubContext) Header() http.Header        { return m.hdr }
func (m *paramStubContext) ResponseWriter() http.ResponseWriter {
	return httptest.NewRecorder()
}

// Copy — B40 W7b 增补（gin-core 桩接口 Copy 槽）：浅拷贝共享 store/hdr——拷贝上下文的
// Set 断言可在原桩同槽观测（测试桩形态选择，非 gin 真语义复刻）。
func (m *paramStubContext) Copy() gin_core.Context {
	return &paramStubContext{store: m.store, hdr: m.hdr}
}

// paramAdmStub — adm_manage_api_repo.Repo 桩（GetKeyInfo/GetModelConfig/PreReportUse/
// ReportUse 四槽 + i()；嵌入接口兜底其余方法）。
type paramAdmStub struct {
	adm_manage_api_repo.Repo
	keyInfoRsp adm_manage_api_entity.KeyInfoResponse
	keyInfoErr error
	keyInfoCod int
	keyInfoGot string // 捕获 GetKeyInfo 实参（Bearer 剥离断言）

	cfgRsp adm_manage_api_entity.ModelConfigData
	cfgErr error
	cfgCod int
	cfgGot string // 捕获 GetModelConfig 实参（回退模型断言）
}

func (p *paramAdmStub) GetKeyInfo(c gin_core.Context, apiKey string) (adm_manage_api_entity.KeyInfoResponse, error, int) {
	p.keyInfoGot = apiKey
	return p.keyInfoRsp, p.keyInfoErr, p.keyInfoCod
}

func (p *paramAdmStub) GetModelConfig(c gin_core.Context, modelType string) (adm_manage_api_entity.ModelConfigData, error, int) {
	p.cfgGot = modelType
	return p.cfgRsp, p.cfgErr, p.cfgCod
}

// paramGpuStub — gpu_usage_api_repo.Repo 桩（GetGpuUsage 单业务槽）。
type paramGpuStub struct {
	gpu_usage_api_repo.Repo
	usage float64
}

func (p *paramGpuStub) GetGpuUsage(c gin_core.Context, modelType string) (gpu_usage_api_entity.GpuUsageResponse, error, int) {
	return gpu_usage_api_entity.GpuUsageResponse{Model: modelType, Usage: p.usage}, nil, 0
}

// paramTokenizeStub — so_model_tokenize_repo.Repo 桩（GetResultTokenize360 槽）。
type paramTokenizeStub struct {
	so_model_tokenize_repo.Repo
	tokens int
	msgGot json.RawMessage
}

func (p *paramTokenizeStub) GetResultTokenize360(c gin_core.Context, modelType string, messages json.RawMessage) (int, error, int) {
	p.msgGot = messages
	return p.tokens, nil, 0
}

func newParamService(adm *paramAdmStub, gpu *paramGpuStub, tok *paramTokenizeStub) *service {
	svc := New(&paramStubCache{}, nil)
	s := svc.(*service)
	if adm != nil {
		s.admManageApi = adm
	}
	if gpu == nil {
		gpu = &paramGpuStub{} // 零 usage（0 < 任何正阈值，永不触超限出口）
	}
	s.gpuUsage = gpu
	if tok != nil {
		s.soModelTokenize = tok
	}
	return s
}

// paramStubCache — cache.Repo 桩（New 装配透传面，零方法消费；与 W1 mockCache 同形独立命名）。
type paramStubCache struct {
	cache.Repo
}

func writeParamCnfFile(t *testing.T, body string) string {
	t.Helper()
	f := filepath.Join(t.TempDir(), "cnf.json")
	if err := os.WriteFile(f, []byte(body), 0o600); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	return f
}

// withParamCnf — 改写 configs 全局 CnfFile 指向测试文件，返回恢复函数。
func withParamCnf(t *testing.T, path string) {
	t.Helper()
	configs.GetConfig().ConfigExt.CnfFile = path
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-param-w2" })
}

// TestGetModelRedirect — FUNC-0xe16060 四路径 + Bearer 剥离（asm 0xe160c5-0xe16121
// TrimPrefix；0xe161f3 err 直通；0xe161f8 Errno 门；0xe162c3-0xe16300 映射命中）。
func TestGetModelRedirect(t *testing.T) {
	adm := &paramAdmStub{}
	s := newParamService(adm, nil, nil)

	// ① err 直通：原模型+err+errCode（0xe1625b-0xe16274）
	adm.keyInfoErr = errParamStub("boom")
	adm.keyInfoCod = 7
	m, err, code := s.getModelRedirect(newParamStubContext(), "360GPT2")
	if m != "360GPT2" || err == nil || code != 7 {
		t.Fatalf("err passthrough: got (%v,%v,%v)", m, err, code)
	}

	// ② Bearer 剥离 + GetKeyInfo 实参断言（TrimPrefix "Bearer " 7B）
	adm.keyInfoErr = nil
	adm.keyInfoRsp = adm_manage_api_entity.KeyInfoResponse{Errno: 0}
	c := newParamStubContext()
	c.hdr.Set("Authorization", "Bearer w2-fixture")
	m, err, code = s.getModelRedirect(c, "360GPT2")
	if adm.keyInfoGot != "w2-fixture" { // 0xe16106-0xe16121 ptr+7
		t.Fatalf("bearer strip: got %q", adm.keyInfoGot)
	}

	// ③ Errno!=0 → 不应用映射（0xe161f8 CMP [RSP+0x130] JNZ）
	adm.keyInfoRsp = adm_manage_api_entity.KeyInfoResponse{Errno: 5, Data: adm_manage_api_entity.KeyInfoData{
		ModelMapping: map[string]string{"360GPT2": "mapped-model"},
	}}
	m, err, code = s.getModelRedirect(newParamStubContext(), "360GPT2")
	if m != "360GPT2" || err != nil || code != 0 {
		t.Fatalf("errno gate: got (%v,%v,%v)", m, err, code)
	}

	// ④ Errno==0 + 命中 → model=val（0xe162ed）；未命中 → 原样（0xe16305）
	adm.keyInfoRsp = adm_manage_api_entity.KeyInfoResponse{Errno: 0, Data: adm_manage_api_entity.KeyInfoData{
		ModelMapping: map[string]string{"other": "x", "360GPT2": "inner-model"},
	}}
	m, _, _ = s.getModelRedirect(newParamStubContext(), "360GPT2")
	if m != "inner-model" {
		t.Fatalf("mapping hit: got %q", m)
	}
	m, _, _ = s.getModelRedirect(newParamStubContext(), "unmapped")
	if m != "unmapped" {
		t.Fatalf("mapping miss: got %q", m)
	}
}

// TestGetModelParamForEvaluate — FUNC-0xe15000：360 门（0xe1502d-0xe15085）、role 重写
// （0xe15285 缺键置空）、六门边界（0xe1542a-0xe15512 闭区间端点）、V9.3 缺省
// （0xe153fe-0xe15422）、Marshal JSON 面。
func TestGetModelParamForEvaluate(t *testing.T) {
	s := newParamService(nil, nil, nil)

	// ① 非 360 模型全零返回（0xe151a4）
	b, err, code := s.getModelParamForEvaluate(newParamStubContext(), CompletionsEvaluateParam{Model: "gpt-4"})
	if b != nil || err != nil || code != 0 {
		t.Fatalf("non-360 gate: got (%v,%v,%v)", b, err, code)
	}

	// ② role 重写：USER→user / BOT→system / 未知键→""（mapaccess1 缺键零值）
	b, _, _ = s.getModelParamForEvaluate(newParamStubContext(), CompletionsEvaluateParam{
		Model: "360GPT2",
		Messages: []openai_model_entity.MessageForEvaluate{
			{SenderType: "USER", Text: "u1"},
			{SenderType: "BOT", Text: "b1"},
			{SenderType: "WEIRD", Text: "w1"},
		},
	})
	var decoded struct {
		Message []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"message"`
		MaxTokens         int     `json:"max_tokens"`
		Temperature       float64 `json:"temperature"`
		TopP              float64 `json:"top_p"`
		TopK              int     `json:"top_k"`
		RepetitionPenalty float64 `json:"repetition_penalty"`
		NumBeams          int     `json:"num_beams"`
	}
	if err := json.Unmarshal(b, &decoded); err != nil {
		t.Fatalf("unmarshal: %v", err)
	}
	if len(decoded.Message) != 3 ||
		decoded.Message[0].Role != "user" || decoded.Message[0].Content != "u1" ||
		decoded.Message[1].Role != "system" || decoded.Message[1].Content != "b1" ||
		decoded.Message[2].Role != "" || decoded.Message[2].Content != "w1" {
		t.Fatalf("role rewrite mismatch: %+v", decoded.Message)
	}
	// R5L P1 整改后②断言：模板缺省（2048/0.9/0.5/1.05/1，TopK=0）+ else 路径无覆盖
	if decoded.MaxTokens != 2048 || decoded.Temperature != 0.9 || decoded.TopP != 0.5 ||
		decoded.TopK != 0 || decoded.RepetitionPenalty != 1.05 || decoded.NumBeams != 1 {
		t.Fatalf("template defaults mismatch: %+v", decoded)
	}

	// ③ V9.3：TopP 缺省 0.7（0x1af0fe0）
	b, _, _ = s.getModelParamForEvaluate(newParamStubContext(), CompletionsEvaluateParam{Model: "360GPT_S_V9.3"})
	decoded = struct {
		Message []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"message"`
		MaxTokens         int     `json:"max_tokens"`
		Temperature       float64 `json:"temperature"`
		TopP              float64 `json:"top_p"`
		TopK              int     `json:"top_k"`
		RepetitionPenalty float64 `json:"repetition_penalty"`
		NumBeams          int     `json:"num_beams"`
	}{}
	if err := json.Unmarshal(b, &decoded); err != nil {
		t.Fatalf("v93 unmarshal: %v", err)
	}
	if decoded.TopP != 0.7 {
		t.Fatalf("v9.3 topP = %v, want 0.7", decoded.TopP)
	}
	// V9.3 显式 RepPen=1.0 覆盖模板 1.05（store 0x198 @0xe15417——R5L 勘误段）
	if decoded.RepetitionPenalty != 1.0 {
		t.Fatalf("v9.3 repPen = %v, want 1.0", decoded.RepetitionPenalty)
	}

	// ④ 门边界（asm 闭区间直证，端点均应赋值）：
	pf := func(v float64) *float64 { return &v }
	pi := func(v int) *int { return &v }
	b, _, _ = s.getModelParamForEvaluate(newParamStubContext(), CompletionsEvaluateParam{
		Model:             "360GPT2",
		MaxTokens:         pi(1), // 下端点 [1,2048]
		Temperature:       pf(0), // 下端点 [0,1.0]（0.0 合法——UCOMISD CF 判，勘误段）
		TopP:              pf(1), // 上端点
		TopK:              pi(0), // 下端点 [0,1024]（无 v-1 技巧）
		RepetitionPenalty: pf(2), // 上端点 [1.0,2.0]
		NumBeams:          pi(5), // 上端点 [1,5]
	})
	if err := json.Unmarshal(b, &decoded); err != nil {
		t.Fatalf("bounds unmarshal: %v", err)
	}
	if decoded.MaxTokens != 1 || decoded.Temperature != 0 || decoded.TopP != 1 ||
		decoded.TopK != 0 || decoded.RepetitionPenalty != 2 || decoded.NumBeams != 5 {
		t.Fatalf("lower/upper bounds mismatch: %+v", decoded)
	}

	// ⑤ 上越界拒绝：MaxTokens 2049 / Temperature -0.5 / TopK -1 / NumBeams 6 / RepPen 2.5
	b, _, _ = s.getModelParamForEvaluate(newParamStubContext(), CompletionsEvaluateParam{
		Model: "360GPT2", MaxTokens: pi(2049), Temperature: pf(-0.5), TopP: pf(1.5),
		TopK: pi(-1), RepetitionPenalty: pf(2.5), NumBeams: pi(6),
	})
	decoded = struct {
		Message []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"message"`
		MaxTokens         int     `json:"max_tokens"`
		Temperature       float64 `json:"temperature"`
		TopP              float64 `json:"top_p"`
		TopK              int     `json:"top_k"`
		RepetitionPenalty float64 `json:"repetition_penalty"`
		NumBeams          int     `json:"num_beams"`
	}{}
	if err := json.Unmarshal(b, &decoded); err != nil {
		t.Fatalf("reject unmarshal: %v", err)
	}
	// R5L P1 整改后⑤断言：越界拒绝 → 回落静态模板缺省（非零值 2048/0.9/0.5/1/1.05）
	if decoded.MaxTokens != 2048 || decoded.Temperature != 0.9 || decoded.TopP != 0.5 ||
		decoded.TopK != 0 || decoded.RepetitionPenalty != 1.05 || decoded.NumBeams != 1 {
		t.Fatalf("out-of-range must fall back to template defaults: %+v", decoded)
	}

	// ⑥ R5L P3-3 补强：上端点（MaxTokens 2048/Temperature 1.0/TopK 1024）与下端点
	//（RepPen 1.0/NumBeams 1）均应赋值（UCOMISD/v-1 闭区间端点直证面）
	b, _, _ = s.getModelParamForEvaluate(newParamStubContext(), CompletionsEvaluateParam{
		Model:             "360GPT2",
		MaxTokens:         pi(2048), // 上端点
		Temperature:       pf(1),    // 上端点 [0,1.0]
		TopK:              pi(1024), // 上端点 [0,1024]
		RepetitionPenalty: pf(1),    // 下端点 [1.0,2.0]
		NumBeams:          pi(1),    // 下端点 [1,5]
	})
	if err := json.Unmarshal(b, &decoded); err != nil {
		t.Fatalf("upper bounds unmarshal: %v", err)
	}
	if decoded.MaxTokens != 2048 || decoded.Temperature != 1 || decoded.TopK != 1024 ||
		decoded.RepetitionPenalty != 1 || decoded.NumBeams != 1 {
		t.Fatalf("upper/lower endpoint assignment mismatch: %+v", decoded)
	}
}

// TestGetModelParamForEval — FUNC-0xe156c0：err 直通（0xe15c31）、B10Param 分叉
// （0xe1577f）、特型前缀匹配+常量（0xe159a7-0xe15a63）、Stop 缺省/覆盖（0xe15a6c-0xe15aa9）、
// MaxTokens/Stream 无门直解（0xe15ab1-0xe15ae0）、常规路径门（0xe15ea5-0xe15eb5）。
func TestGetModelParamForEval(t *testing.T) {
	adm := &paramAdmStub{}
	s := newParamService(adm, nil, nil)

	// ① GetModelConfig err 直通（nil,err,errCode）
	adm.cfgErr = errParamStub("cfg-down")
	adm.cfgCod = 9
	b, err, code := s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{Model: "m1"})
	if b != nil || err == nil || code != 9 {
		t.Fatalf("cfg err passthrough: (%v,%v,%v)", b, err, code)
	}

	// ② B10Param=0 + 非 360 → 全零（0xe15907）
	adm.cfgErr = nil
	b, err, code = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{Model: "claude"})
	if b != nil || err != nil || code != 0 {
		t.Fatalf("b10=0 non-360: (%v,%v,%v)", b, err, code)
	}

	// ③ B10Param=0 + 360 → role 重写 {user→user, model→system} + MaxTokens [1,2048] 门
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: false}
	b, _, _ = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{
		Model: "360gpt2",
		Dialogue: []openai_model_entity.Message{
			{Role: "user", Content: "u"},
			{Role: "model", Content: "m"},
			{Role: "other", Content: "o"},
		},
		MaxTokens: funcPtr(1),
	})
	var dec1 struct {
		Message []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"message"`
		MaxTokens int `json:"max_tokens"`
	}
	if err := json.Unmarshal(b, &dec1); err != nil {
		t.Fatalf("b10=0 unmarshal: %v", err)
	}
	if len(dec1.Message) != 3 || dec1.Message[0].Role != "user" || dec1.Message[1].Role != "system" || dec1.Message[2].Role != "" {
		t.Fatalf("b10=0 role map mismatch: %+v", dec1.Message)
	}
	if dec1.MaxTokens != 1 {
		t.Fatalf("b10=0 maxTokens = %v", dec1.MaxTokens)
	}
	// 门下界拒绝：MaxTokens=0（v-1≤0x7ff 无符号技巧拒绝 0）→ 回落模板缺省 2048（R5L P1：
	// 原断言 MaxTokens==0 与原二进制矛盾——模板 +0x18 缺省随拷）
	b, _, _ = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{Model: "360gpt2", MaxTokens: funcPtr(0)})
	dec1 = struct {
		Message []struct {
			Role    string `json:"role"`
			Content string `json:"content"`
		} `json:"message"`
		MaxTokens int `json:"max_tokens"`
	}{}
	_ = json.Unmarshal(b, &dec1)
	if dec1.MaxTokens != 2048 {
		t.Fatalf("b10=0 maxTokens=0 rejected must fall back to template 2048, got %v", dec1.MaxTokens)
	}

	// ④ B10Param=1 非特型模型：cfg.Stop=="[]" → Stop 缺省 `<eod>` 存活（nil cfg.Stop 会被
	// != "[]" 门用空 RawMessage 覆盖→json null——与 asm 0xe15a6c JNZ 行为一致）；MaxTokens=0
	// 直解（无门——勘误段）；Stream 直解
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true, Stop: json.RawMessage(`[]`)}
	b, _, _ = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{
		Model: "plain-model", Dialogue: []openai_model_entity.Message{{Role: "u", Content: "c"}},
		MaxTokens: funcPtr(0), Stream: funcBool(true),
	})
	var dec2 struct {
		Message           []openai_model_entity.Message `json:"message"`
		MaxTokens         int                           `json:"max_tokens"`
		Stream            bool                          `json:"stream"`
		Stop              json.RawMessage               `json:"stop"`
		N                 int                           `json:"n"`
		BestOf            int                           `json:"best_of"`
		Temperature       float64                       `json:"temperature"`
		TopP              float64                       `json:"top_p"`
		TopK              int                           `json:"top_k"`
		RepetitionPenalty float64                       `json:"repetition_penalty"`
	}
	if err := json.Unmarshal(b, &dec2); err != nil {
		t.Fatalf("b10=1 unmarshal: %v", err)
	}
	if len(dec2.Message) != 1 || dec2.Message[0].Role != "u" { // 原样不重写（0xe15953）
		t.Fatalf("b10=1 message passthrough mismatch: %+v", dec2.Message)
	}
	if dec2.MaxTokens != 0 { // 无门：0 直解（0xe15ab1-0xe15ac9）——显式覆盖模板 2048
		t.Fatalf("b10=1 maxTokens no gate: got %v", dec2.MaxTokens)
	}
	if dec2.Stream != true {
		t.Fatalf("b10=1 stream: got %v", dec2.Stream)
	}
	// R5L P1 整改后④补强：未覆盖槽位保持模板缺省（N=1/BestOf=1/Temp 0.9/TopP 0.5/TopK -1/RepPen 1.0）
	if dec2.N != 1 || dec2.BestOf != 1 || dec2.Temperature != 0.9 || dec2.TopP != 0.5 ||
		dec2.TopK != -1 || dec2.RepetitionPenalty != 1.0 {
		t.Fatalf("b10=1 template leftovers mismatch: n=%v bestOf=%v temp=%v topP=%v topK=%v repPen=%v",
			dec2.N, dec2.BestOf, dec2.Temperature, dec2.TopP, dec2.TopK, dec2.RepetitionPenalty)
	}
	if string(dec2.Stop) != `["\u003ceod\u003e"]` { // 9B 字面量经 json.Marshal 默认 HTML 转义（<→\u003c，原二进制同款编码器行为）
		t.Fatalf("b10=1 stop default = %s", string(dec2.Stop))
	}

	// ⑤ 特型前缀匹配：HasPrefix（非全名——比字面量长的串也命中，勘误段）
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true}
	b, _, _ = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{
		Model: "text-360gpt-turbo-safegen-2k-231113-suffix", // 前缀命中
	})
	var dec3 struct {
		Temperature float64 `json:"temperature"`
		TopP        float64 `json:"top_p"`
	}
	_ = json.Unmarshal(b, &dec3)
	if dec3.Temperature != 0.1 || dec3.TopP != 0.2 { // 0x1af0e68/0x1af1158
		t.Fatalf("special prefix consts: temp=%v topP=%v", dec3.Temperature, dec3.TopP)
	}

	// ⑥ cfg.Stop 覆盖："[]" 视为空保持缺省；非 "[]" 覆盖（0xe15a6c-0xe15aa9）
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true, Stop: json.RawMessage(`[]`)}
	b, _, _ = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{Model: "plain"})
	var dec4 struct {
		Stop json.RawMessage `json:"stop"`
	}
	_ = json.Unmarshal(b, &dec4)
	if string(dec4.Stop) != `["\u003ceod\u003e"]` { // 同上转义
		t.Fatalf("cfg.Stop==[] keep default, got %s", string(dec4.Stop))
	}
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true, Stop: json.RawMessage(`["END"]`)}
	b, _, _ = s.getModelParamForEval(newParamStubContext(), CompletionsEvalParam{Model: "plain"})
	dec4 = struct {
		Stop json.RawMessage `json:"stop"`
	}{}
	_ = json.Unmarshal(b, &dec4)
	if string(dec4.Stop) != `["END"]` {
		t.Fatalf("cfg.Stop override, got %s", string(dec4.Stop))
	}
}

// TestGetModelParamCfgFailDefaults — FUNC-0xe16380 GetCnf 失败默认集（0xe1641e-0xe16438：
// currentLevel=5/perfLevel=7/fallbackLevelVal=1.0/旗标 false）+ 常规路径 Marshal 面 +
// 工具过滤（0xe177a0-0xe179a0）+ FunctionCall/ToolChoice 空串门（efaceeq 0x4088c0）。
func TestGetModelParamCfgFailDefaults(t *testing.T) {
	withParamCnf(t, "/nonexistent-param-w2-cnf") // GetCnf 读盘失败 → 默认集
	adm := &paramAdmStub{}
	s := newParamService(adm, nil, nil)
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: false}

	f := func(v float64) *float64 { return &v }
	c := newParamStubContext()
	c.store["api-key"] = "k"
	c.store["request_model"] = "not-360gpt-pro"
	params := CompletionsParam{
		Model:        "360GPT2",
		Functions:    []openai_model_entity.FunctionStruct{{Name: "f1"}},
		FunctionCall: "", // 空串 → 不装配（efaceeq 命中）
		Tools: []openai_model_entity.ToolStruct{
			{Type: "function"}, {Type: "web_search"}, {Type: "retrieval"}, {Type: "open_url"},
		},
		ToolChoice:        "auto", // 非空 → 装配
		MaxTokens:         funcPtr(99),
		Temperature:       f(0.3), // *float64 指针直拷
		TopP:              f(0.9), // 值解引用
		FrequencyPenalty:  f(0.5), // +0x98 FrequencyPenalty（asm 0xe17505）
		PresencePenalty:   f(0.2), // +0xa0 PresencePenalty（asm 0xe1751f）
		Stream:            funcBool(true),
		Stop:              funcIface("STOP"),
		N:                 funcPtr(2),
		Logprobs:          funcBool(true),
		TopLogprobs:       funcPtr(3),
		Seed:              funcPtr(42),
		ExtraBody:         map[string]any{"k": "v"},
		User:              funcStr("u1"),
		FallbackThreshold: f(999), // 高阈值 → GPU 门不触发出错
	}
	model, b, err, code := s.getModelParam(c, params)
	if err != nil || code != 0 || model != "360GPT2" {
		t.Fatalf("regular path: model=%v err=%v code=%v", model, err, code)
	}
	var dec map[string]any
	if jsonErr := json.Unmarshal(b, &dec); jsonErr != nil {
		t.Fatalf("marshal: %v", jsonErr)
	}
	if dec["model"] != "360GPT2" {
		t.Fatalf("model field = %v", dec["model"])
	}
	msgs, _ := dec["messages"].([]any)
	if len(msgs) != 0 { // Messages 空 → 无 zhinao 注入（非 zhinao 模型双保险）
		t.Fatalf("messages = %v", msgs)
	}
	fns, _ := dec["functions"].([]any)
	if len(fns) != 1 { // Functions 非 nil 直拷（0xe17395）
		t.Fatalf("functions = %v", fns)
	}
	tools, _ := dec["tools"].([]any)
	if len(tools) != 2 { // 只留 function/web_search（0xe177e0-0xe17825）
		t.Fatalf("tools filter = %v", tools)
	}
	if _, ok := dec["function_call"]; ok { // "" → 不装配
		t.Fatalf("function_call must be absent for empty string")
	}
	if dec["tool_choice"] != "auto" {
		t.Fatalf("tool_choice = %v", dec["tool_choice"])
	}
	// P3-1 整改（R5L）：原尾子句 `dec["top_k"] == nil && false` 因优先级恒假、断言落空；
	// 修正为显式缺席断言——OpenaiModelParams.TopK 带 omitempty（types.go:139），TopK 未
	// 提供时 JSON 无 top_k 键（dec 取缺席键即 nil）
	if dec["max_tokens"] != float64(99) || dec["top_k"] != nil {
		t.Fatalf("max_tokens/top_k = %v %v", dec["max_tokens"], dec["top_k"])
	}
	if dec["top_p"] != 0.9 || dec["frequency_penalty"] != 0.5 || dec["presence_penalty"] != 0.2 {
		t.Fatalf("float fields mismatch: topP=%v freq=%v pres=%v", dec["top_p"], dec["frequency_penalty"], dec["presence_penalty"])
	}
	if dec["stream"] != true || dec["n"] != float64(2) || dec["seed"] != float64(42) {
		t.Fatalf("stream/n/seed mismatch")
	}
	if dec["stop"] != "STOP" || dec["user"] != "u1" {
		t.Fatalf("stop/user mismatch: %v %v", dec["stop"], dec["user"])
	}
	if _, ok := dec["temperature"]; !ok { // *float64 指针直拷（asm 0xe174b0 存指针）
		t.Fatalf("temperature pointer must marshal")
	}
}

// TestGetModelParamGpuExceed — FUNC-0xe16380 GPU 超限 10146 契约（0xe16a46-0xe16cc1）：
// 360 族 + usage>fallbackLevelVal(默认 1.0) → errors.New(codeText[10146])+10146 +
// model_usage Set；FallbackThreshold（0xe16a5c-0xe16a71）与 isVip 门链放行面。
func TestGetModelParamGpuExceed(t *testing.T) {
	withParamCnf(t, "/nonexistent-param-w2-cnf")
	gpu := &paramGpuStub{usage: 2.0} // > 默认 fallbackLevelVal 1.0
	adm := &paramAdmStub{}
	s := newParamService(adm, gpu, nil)

	c := newParamStubContext()
	c.store["request_model"] = "not-360gpt-pro"
	model, b, err, code := s.getModelParam(c, CompletionsParam{Model: "360GPT2"})
	if code != 10146 || err == nil || b != nil || model != "360GPT2" { // R10=0x27a2（asm 0xe16cb0）
		t.Fatalf("gpu exceed: (%v,%v,%v,%v)", model, b, err, code)
	}
	if err.Error() != "当前使用人数过多，资源不足，请稍后再试" { // codeText[10146]（code.go:65）
		t.Fatalf("10146 text = %q", err.Error())
	}
	if v, ok := c.store["model_usage"].(float64); !ok || v != 2.0 { // 0xe16836/0xe16a32 Set 键 11B
		t.Fatalf("model_usage set = %v %v", c.store["model_usage"], ok)
	}
	if adm.cfgGot != "" { // 超限出口不得触达 GetModelConfig（0xe16b6a JZA 直接返回）
		t.Fatalf("GetModelConfig must not run on exceed, got %q", adm.cfgGot)
	}

	// 门链次序（asm 0xe16a46→0xe16a5c）：fallbackLevelVal 先判，FallbackThreshold 是
	// gpu≤fallbackLevelVal 时的第二道非 Vip 钳制。放行面：usage 0.5≤1.0 且 ≤1.5。
	gpu.usage = 0.5
	adm.cfgGot = ""
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: false}
	_, _, err, code = s.getModelParam(c, CompletionsParam{Model: "360GPT2", FallbackThreshold: funcFloat(1.5)})
	if err != nil || code != 0 || adm.cfgGot != "360GPT2" {
		t.Fatalf("threshold pass: err=%v code=%v cfgGot=%q", err, code, adm.cfgGot)
	}

	// 第二道超限回落 10146：usage 0.9 ≤1.0 但 >0.8
	gpu.usage = 0.9
	_, _, err, code = s.getModelParam(c, CompletionsParam{Model: "360GPT2", FallbackThreshold: funcFloat(0.8)})
	if code != 10146 {
		t.Fatalf("threshold exceed: code=%v", code)
	}
}

// TestGetModelParamZhinao — FUNC-0xe16380 zhinao 注入（0xe16e30-0xe17340 PARTIAL 区 1a/
// 0xe179a5-0xe17aaa 区 1b）：system 合并分隔 "。" / 空 messages 追加 system / 末条 user
// " /no_think" / 非 user → ChatTemplateKwargs enable_thinking=false。
func TestGetModelParamZhinao(t *testing.T) {
	withParamCnf(t, "/nonexistent-param-w2-cnf")
	adm := &paramAdmStub{cfgRsp: adm_manage_api_entity.ModelConfigData{B10Param: false}}
	s := newParamService(adm, nil, nil)

	// ① 空 messages + zhinao 模型 → 追加 system 提示（0xe171e5-0xe17340 messageTmp 面）
	model, b, err, code := s.getModelParam(newParamStubContext(), CompletionsParam{Model: "zhinao"})
	if err != nil || code != 0 || model != "zhinao" {
		t.Fatalf("zhinao append: (%v,%v,%v)", model, err, code)
	}
	var dec1 struct {
		Messages []openai_model_entity.Message `json:"messages"`
	}
	if jerr := json.Unmarshal(b, &dec1); jerr != nil {
		t.Fatalf("zhinao unmarshal: %v", jerr)
	}
	if len(dec1.Messages) != 1 || dec1.Messages[0].Role != "system" {
		t.Fatalf("zhinao append messages = %+v", dec1.Messages)
	}
	if dec1.Messages[0].Content != zhinaoPromptPrefix { // 64B@0x1132af9（util.String 直通）
		t.Fatalf("prompt content = %q", dec1.Messages[0].Content)
	}

	// ② messages[0]=system → 合并 promptPrefix+"。"+旧内容（0xe17d45 concatstring3）
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model:    "zhinao",
		Messages: []openai_model_entity.Message{{Role: "system", Content: "old"}},
	})
	var dec2 struct {
		Messages []openai_model_entity.Message `json:"messages"`
	}
	_ = json.Unmarshal(b, &dec2)
	if len(dec2.Messages) != 1 || dec2.Messages[0].Content != zhinaoPromptPrefix+"。old" {
		t.Fatalf("merge = %q", dec2.Messages[0].Content)
	}

	// ③ 末条 user → 追加 " /no_think"（0xe17ab7-0xe17ac3）
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model:    "zhinao",
		Messages: []openai_model_entity.Message{{Role: "system", Content: "s"}, {Role: "user", Content: "hi"}},
	})
	dec2 = struct {
		Messages []openai_model_entity.Message `json:"messages"`
	}{}
	_ = json.Unmarshal(b, &dec2)
	if len(dec2.Messages) != 2 || dec2.Messages[1].Content != "hi /no_think" {
		t.Fatalf("no_think append = %+v", dec2.Messages)
	}

	// ④ 非 user 末消息 → ChatTemplateKwargs enable_thinking=false（0xe17a5c-0xe17aa2）
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model:    "zhinao",
		Messages: []openai_model_entity.Message{{Role: "assistant", Content: "a"}},
	})
	var dec3 struct {
		ChatTemplateKwargs map[string]bool `json:"chat_template_kwargs"`
	}
	_ = json.Unmarshal(b, &dec3)
	if dec3.ChatTemplateKwargs == nil || dec3.ChatTemplateKwargs["enable_thinking"] != false {
		t.Fatalf("chat_template_kwargs = %v", dec3.ChatTemplateKwargs)
	}
	if len(dec3.ChatTemplateKwargs) != 1 {
		t.Fatalf("kwargs keys = %v", dec3.ChatTemplateKwargs)
	}

	// ⑤ 非 zhinao 模型 → 双块均跳过（0xe170ed/0xe17101/0xe1710d JNZ 0xe17374）
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model:    "360GPT2",
		Messages: []openai_model_entity.Message{{Role: "user", Content: "q"}},
	})
	var dec4 struct {
		Messages           []openai_model_entity.Message `json:"messages"`
		ChatTemplateKwargs map[string]bool               `json:"chat_template_kwargs"`
	}
	_ = json.Unmarshal(b, &dec4)
	if len(dec4.Messages) != 1 || dec4.Messages[0].Content != "q" || dec4.ChatTemplateKwargs != nil {
		t.Fatalf("non-zhinao bypass mismatch: %+v %v", dec4.Messages, dec4.ChatTemplateKwargs)
	}
}

// TestGetModelParamB10 — FUNC-0xe16380 B10 特型面：Stop 归一化（0xe1835e-0xe18963）、
// beam/greedy/默认三块（0xe180ef-0xe1821f）、TopP 0.0001（0xe181ce）、TopK 钳制 100
// （0xe18208-0xe18213）、BestOf（0xe1821f-0xe1822f）、超参缺省门（0xe184b5-0xe185fa）、
// V10.2.72 谢邀改写（0xe18ab5-0xe18e34）。
func TestGetModelParamB10(t *testing.T) {
	withParamCnf(t, "/nonexistent-param-w2-cnf")
	adm := &paramAdmStub{}
	s := newParamService(adm, nil, nil)
	pi := func(v int) *int { return &v }
	pf := func(v float64) *float64 { return &v }

	// ① 基面：Stop 缺省 `<eod>`；NumBeams=nil → Temperature/TopP/TopK else 块；
	// TopP=nil→0；TopK=nil→0；PrefixCacheLength=PromptPrefixTokensInt
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true, Stop: json.RawMessage(`[]`)}
	c := newParamStubContext()
	c.store["prompt_prefix_tokens"] = 7
	_, b, err, code := s.getModelParam(c, CompletionsParam{Model: "plain-x", Messages: []openai_model_entity.Message{{Role: "u", Content: "c"}}})
	if err != nil || code != 0 {
		t.Fatalf("b10 base: %v %v", err, code)
	}
	var dec1 struct {
		Message           []openai_model_entity.Message `json:"message"`
		Stop              json.RawMessage               `json:"stop"`
		UseBeamSearch     bool                          `json:"use_beam_search"`
		Temperature       float64                       `json:"temperature"`
		TopP              float64                       `json:"top_p"`
		TopK              int                           `json:"top_k"`
		BestOf            int                           `json:"best_of"`
		MaxTokens         int                           `json:"max_tokens"`
		Stream            bool                          `json:"stream"`
		PrefixCacheLength int                           `json:"prefix_cache_length"`
		N                 int                           `json:"n"`
		RepetitionPenalty float64                       `json:"repetition_penalty"`
		PresencePenalty   float64                       `json:"presence_penalty"`
		FrequencyPenalty  float64                       `json:"frequency_penalty"`
	}
	if jerr := json.Unmarshal(b, &dec1); jerr != nil {
		t.Fatalf("b10 unmarshal: %v", jerr)
	}
	if len(dec1.Message) != 1 || dec1.Message[0].Role != "u" {
		t.Fatalf("b10 message mismatch: %+v", dec1.Message)
	}
	if string(dec1.Stop) != `["\u003ceod\u003e"]` { // json.Marshal 默认 HTML 转义（原二进制同款编码器行为）
		t.Fatalf("b10 stop default = %s", dec1.Stop)
	}
	// R5L P1 整改后①断言：else 块未覆盖槽位保持静态模板缺省（0x1b0b770 九项非零缺省，
	// 模板字节 ELF 双重直读）——N=1/BestOf=1/Temp 0.9/TopP 0.5/TopK -1/MaxTokens 2048/
	// RepPen 1.0/PresencePenalty 0.05/FrequencyPenalty 0.05
	if dec1.UseBeamSearch || dec1.Temperature != 0.9 || dec1.TopP != 0.5 || dec1.TopK != -1 ||
		dec1.BestOf != 1 || dec1.MaxTokens != 2048 || dec1.N != 1 ||
		dec1.RepetitionPenalty != 1.0 || dec1.PresencePenalty != 0.05 || dec1.FrequencyPenalty != 0.05 {
		t.Fatalf("b10 else-block template defaults mismatch: %+v", dec1)
	}
	if dec1.PrefixCacheLength != 7 { // PromptPrefixTokensInt（0xd1a6a0）
		t.Fatalf("prefix_cache_length = %v", dec1.PrefixCacheLength)
	}

	// ② greedy 块：*Temperature==0 → UseBeamSearch=false/TopK=-1（0xe18138-0xe18182）
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model: "plain-x", Temperature: pf(0), TopK: pi(0),
	})
	var dec2 struct {
		UseBeamSearch bool    `json:"use_beam_search"`
		TopK          int     `json:"top_k"`
		TopP          float64 `json:"top_p"`
	}
	_ = json.Unmarshal(b, &dec2)
	if dec2.UseBeamSearch || dec2.TopK != -1 {
		t.Fatalf("greedy block: beam=%v topK=%v", dec2.UseBeamSearch, dec2.TopK)
	}
	if dec2.TopP != 0.5 { // greedy 块不触碰 TopP → 模板缺省 0.5 存活（R5L P1 补断言）
		t.Fatalf("greedy block topP = %v, want template 0.5", dec2.TopP)
	}

	// ③ 默认块：TopP=0 → 0.0001（0x1af0f58）；TopK 0→-1、201→钳 100（0xe18208-0xe18213）
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model: "plain-x", Temperature: pf(0.7), TopP: pf(0), TopK: pi(201),
	})
	dec2 = struct {
		UseBeamSearch bool    `json:"use_beam_search"`
		TopK          int     `json:"top_k"`
		TopP          float64 `json:"top_p"`
	}{}
	_ = json.Unmarshal(b, &dec2)
	if dec2.TopP != 0.0001 || dec2.TopK != 100 {
		t.Fatalf("default block: topP=%v topK=%v", dec2.TopP, dec2.TopK)
	}

	// ④ beam 块：NumBeams!=1 → UseBeamSearch=true/TopK=-1/Temp=0/RepPen=1.0 + BestOf=*NumBeams
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model: "plain-x", NumBeams: pi(4),
	})
	var dec3 struct {
		UseBeamSearch     bool    `json:"use_beam_search"`
		TopK              int     `json:"top_k"`
		Temperature       float64 `json:"temperature"`
		RepetitionPenalty float64 `json:"repetition_penalty"`
		BestOf            int     `json:"best_of"`
	}
	_ = json.Unmarshal(b, &dec3)
	if !dec3.UseBeamSearch || dec3.TopK != -1 || dec3.Temperature != 0 || dec3.RepetitionPenalty != 1.0 || dec3.BestOf != 4 {
		t.Fatalf("beam block mismatch: %+v", dec3)
	}

	// ⑤ Stop 归一化：RawMessage JSON 数组 → Unmarshal 后回填；string → 单元素；iface 其他 → Unmarshal 结果
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true, Stop: json.RawMessage(`[]`)} // "[]" 保持缺省 → 走 params.Stop 块
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model: "plain-x", Stop: funcIface(json.RawMessage(`["a","b"]`)),
	})
	var dec4 struct {
		Stop []string `json:"stop"`
	}
	_ = json.Unmarshal(b, &dec4)
	if len(dec4.Stop) != 2 || dec4.Stop[0] != "a" || dec4.Stop[1] != "b" {
		t.Fatalf("stop rawmessage normalize: %v", dec4.Stop)
	}
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model: "plain-x", Stop: funcIface("ONE"),
	})
	dec4 = struct {
		Stop []string `json:"stop"`
	}{}
	_ = json.Unmarshal(b, &dec4)
	if len(dec4.Stop) != 1 || dec4.Stop[0] != "ONE" {
		t.Fatalf("stop string normalize: %v", dec4.Stop)
	}

	// ⑥ 特型三前缀（3174-3176）+ cfg.Stop=="[]" 未覆盖 → 超参缺省（super_params default）
	adm.cfgRsp = adm_manage_api_entity.ModelConfigData{B10Param: true, Stop: json.RawMessage(`[]`)}
	cfgJSON := `{"b10_param":true,"stop":"[]","super_params":{"default":{"max_tokens":555,"temperature":0.55,"top_p":0.66,"top_k":33,"repetition_penalty":1.25,"presence_penalty":0.11,"frequency_penalty":0.22}}}`
	var cfgData adm_manage_api_entity.ModelConfigData
	if jerr := json.Unmarshal([]byte(cfgJSON), &cfgData); jerr != nil {
		t.Fatalf("cfg json: %v", jerr)
	}
	adm.cfgRsp = cfgData
	_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{Model: "360gpt-turbo-32k-responsibility-extra"})
	var dec5 struct {
		UseBeamSearch     bool    `json:"use_beam_search"`
		Temperature       float64 `json:"temperature"`
		TopP              float64 `json:"top_p"`
		TopK              int     `json:"top_k"`
		RepetitionPenalty float64 `json:"repetition_penalty"`
		PresencePenalty   float64 `json:"presence_penalty"`
		FrequencyPenalty  float64 `json:"frequency_penalty"`
		BestOf            int     `json:"best_of"`
		MaxTokens         int     `json:"max_tokens"`
	}
	_ = json.Unmarshal(b, &dec5)
	if dec5.UseBeamSearch || dec5.Temperature != 0.55 || dec5.TopP != 0.66 || dec5.TopK != 33 ||
		dec5.RepetitionPenalty != 1.25 || dec5.PresencePenalty != 0.11 || dec5.FrequencyPenalty != 0.22 ||
		dec5.BestOf != 1 || dec5.MaxTokens != 555 {
		t.Fatalf("super params default mismatch: %+v", dec5)
	}

	// ⑦ flagUseDefaultParam 门：UseDefaultParam[模型] 含 ApiKeyShortString → 同超参缺省
	// （cfg 文件路径 + api-key 8B 短视图）
	cnf := writeParamCnfFile(t, `{"use_default_param":{"some-model":["shortkey12345678"]}}`)
	withParamCnf(t, cnf)
	c2 := newParamStubContext()
	c2.store["api-key"] = "shortkey1234567890abcdef" // ApiKeyShortString 截 16B = "shortkey12345678"
	c2.store["request_model"] = "not-360gpt-pro"
	adm.cfgRsp = cfgData
	_, b, _, _ = s.getModelParam(c2, CompletionsParam{Model: "some-model"})
	dec5 = struct {
		UseBeamSearch     bool    `json:"use_beam_search"`
		Temperature       float64 `json:"temperature"`
		TopP              float64 `json:"top_p"`
		TopK              int     `json:"top_k"`
		RepetitionPenalty float64 `json:"repetition_penalty"`
		PresencePenalty   float64 `json:"presence_penalty"`
		FrequencyPenalty  float64 `json:"frequency_penalty"`
		BestOf            int     `json:"best_of"`
		MaxTokens         int     `json:"max_tokens"`
	}{}
	_ = json.Unmarshal(b, &dec5)
	if dec5.MaxTokens != 555 || dec5.BestOf != 1 {
		t.Fatalf("flagUseDefaultParam default-params mismatch: %+v", dec5)
	}

	// ⑧ R5L P3-3 补强：特型三前缀其余两支（3174 text-360gpt-turbo-safegen-2k-231113 /
	// 3176 360gpt-pro-360k-240731，前缀命中比字面量长的串）同门生效
	for _, m := range []string{"text-360gpt-turbo-safegen-2k-231113-x", "360gpt-pro-360k-240731-x"} {
		_, b, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{Model: m})
		dec5 = struct {
			UseBeamSearch     bool    `json:"use_beam_search"`
			Temperature       float64 `json:"temperature"`
			TopP              float64 `json:"top_p"`
			TopK              int     `json:"top_k"`
			RepetitionPenalty float64 `json:"repetition_penalty"`
			PresencePenalty   float64 `json:"presence_penalty"`
			FrequencyPenalty  float64 `json:"frequency_penalty"`
			BestOf            int     `json:"best_of"`
			MaxTokens         int     `json:"max_tokens"`
		}{}
		_ = json.Unmarshal(b, &dec5)
		if dec5.MaxTokens != 555 || dec5.BestOf != 1 || dec5.Temperature != 0.55 {
			t.Fatalf("super prefix %s mismatch: %+v", m, dec5)
		}
	}
}

// TestGetModelParamB10SpecialModel — FUNC-0xe16380 V10.2.x 特型区（0xe18ab5-0xe18e34）：
// Content 统一 ReplaceAll(util.String(·),"谢邀","谢邀请")；string/[]interface{}/其他 三形态。
func TestGetModelParamB10SpecialModel(t *testing.T) {
	withParamCnf(t, "/nonexistent-param-w2-cnf")
	adm := &paramAdmStub{cfgRsp: adm_manage_api_entity.ModelConfigData{B10Param: true}}
	s := newParamService(adm, nil, nil)

	_, b, err, code := s.getModelParam(newParamStubContext(), CompletionsParam{
		Model: "360GPT_S2_V10.2.72",
		Messages: []openai_model_entity.Message{
			{Role: "user", Content: "谢邀，请问"},                                 // string 直通
			{Role: "user", Content: []any{"谢邀", map[string]any{"k": "谢邀x"}}}, // []interface{} 连接 + map 值
			{Role: "user", Content: 123},                                     // 其他类型 → ""（util.String 零值）
		},
	})
	if err != nil || code != 0 {
		t.Fatalf("special model: %v %v", err, code)
	}
	var dec struct {
		Message []openai_model_entity.Message `json:"message"`
	}
	if jerr := json.Unmarshal(b, &dec); jerr != nil {
		t.Fatalf("unmarshal: %v", jerr)
	}
	if len(dec.Message) != 3 {
		t.Fatalf("messages = %+v", dec.Message)
	}
	if dec.Message[0].Content != "谢邀请，请问" {
		t.Fatalf("string case = %q", dec.Message[0].Content)
	}
	if dec.Message[1].Content != "谢邀请谢邀请x" { // 先连接后统一 ReplaceAll（0xe18d51 JMP 0xe18b85 次序）
		t.Fatalf("slice case = %q", dec.Message[1].Content)
	}
	if dec.Message[2].Content != "" {
		t.Fatalf("other case = %q", dec.Message[2].Content)
	}
}

// TestGetModelParamPerfSwitchAnd2K — FUNC-0xe16380 perf 切换链（0xe16676-0xe1691c）与
// "360gpt-pro-2k" 回退（0xe16a77-0xe18eb5）：token>2048 / function 工具 → AGENT 回退，
// GetModelConfig 收到回退后模型。
func TestGetModelParamPerfSwitchAnd2K(t *testing.T) {
	cnf := writeParamCnfFile(t, `{"perf_level":3,"model_fallback_level":{"5":1.0}}`)
	withParamCnf(t, cnf)
	adm := &paramAdmStub{cfgRsp: adm_manage_api_entity.ModelConfigData{B10Param: false}}
	gpu := &paramGpuStub{usage: 0.5} // 低于 fallbackLevelVal → 不超限
	tok := &paramTokenizeStub{tokens: 3000}
	s := newParamService(adm, gpu, tok)

	c := newParamStubContext()
	c.store["request_model"] = "360gpt-pro"
	c.store["qid"] = 5
	// params.Model == redirect("360gpt-pro") 才进入 perf 二段（0xe1670e 相等门）：
	// GetKeyInfo 无映射 → redirect 恒等返回 → 相等成立 → 二段 redirect("360gpt-pro-perf")
	// 亦恒等 → params.Model 被覆写为 "360gpt-pro-perf"
	_, _, err, code := s.getModelParam(c, CompletionsParam{Model: "360gpt-pro"})
	if err != nil || code != 0 {
		t.Fatalf("perf switch: %v %v", err, code)
	}
	if adm.cfgGot != "360gpt-pro-perf" { // 0xe168b4 回写
		t.Fatalf("perf model = %q", adm.cfgGot)
	}

	// 2k 特判：token 3000 > 2048 → 模型回退 AGENT（0xe18eb5-0xe18ec4）
	adm.cfgGot = ""
	_, _, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{Model: "360gpt-pro-2k", Messages: []openai_model_entity.Message{{Role: "user", Content: "x"}}})
	if adm.cfgGot != "360GPT_S2_V10.1_AGENT" {
		t.Fatalf("2k token fallback cfg model = %q", adm.cfgGot)
	}

	// function 工具命中 → 回退（token 300 未超限，短路取 existToolsFunction）
	tok.tokens = 300
	adm.cfgGot = ""
	_, _, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model:    "360gpt-pro-2k",
		Messages: []openai_model_entity.Message{{Role: "user", Content: "x"}}, // len 门 0xe16ac6
		Tools:    []openai_model_entity.ToolStruct{{Type: "function"}},
	})
	if adm.cfgGot != "360GPT_S2_V10.1_AGENT" {
		t.Fatalf("2k function fallback cfg model = %q", adm.cfgGot)
	}

	// 无 function 工具 + token 未超 → 不回退
	tok.tokens = 300
	adm.cfgGot = ""
	_, _, _, _ = s.getModelParam(newParamStubContext(), CompletionsParam{
		Model:    "360gpt-pro-2k",
		Messages: []openai_model_entity.Message{{Role: "user", Content: "x"}},
		Tools:    []openai_model_entity.ToolStruct{{Type: "web_search"}},
	})
	if adm.cfgGot != "360gpt-pro-2k" {
		t.Fatalf("2k no-fallback cfg model = %q", adm.cfgGot)
	}
}

// —— 小工具（本文件内自含，避免与 W1 面撞名）——

func errParamStub(msg string) error { return &paramStubError{msg} }

type paramStubError struct{ s string }

func (e *paramStubError) Error() string { return e.s }

func funcPtr(v int) *int           { return &v }
func funcFloat(v float64) *float64 { return &v }
func funcBool(v bool) *bool        { return &v }
func funcStr(v string) *string     { return &v }
func funcIface(v any) *any         { return &v }
