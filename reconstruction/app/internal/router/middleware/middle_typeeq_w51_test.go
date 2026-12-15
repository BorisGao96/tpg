// P07-B44 W12 收口波（S-20261214-010）：11 个 GENERATED type:.eq 函数族的
// 编译器再生等式语义钉扎（asm-first 收口，函数清单 FUNC-0xea21a0..0xea2c20）。
//
// 原始 .eq 函数体即类型布局的权威记录（各函数 asm 亲读 + ELF structType 直读 +
// goresym Types 三源互证）：本文件对每个原始形状经由其交付面再生锚（同名同布局
// 的交付类型 / 匿名结构就地构造）做表驱动等式断言 + map 键往返 —— 编译器据这些
// 类型再生 type:.eq.*，等式语义（逐字段比较、40B int 块、嵌套 .eq 调用、[1] 数组
// 单元素内联）与原始函数体逐形状对齐；unsafe.Sizeof/Offsetof 钉扎原始尺寸与
// 关键偏移（0xd8/0xa8/0x50/0x40/0x20/0x30/0x30）。
//
// 再生锚映射（原始 .eq → 交付锚）：
//
//	·middleware(0xea21a0, 216B)         → middleware{}（New 装配面）
//	·MultiModelApiTraceStruct(0xea24a0, 168B) → multiModelApiTraceStruct（UpdateLog Marshal）
//	·PromptTemplateParam·11(0xea26c0, 64B)    → searchKeywordPromptTemplateParam
//	·PromptJsonStruct·12(0xea27c0, 80B)       → searchKeywordPromptParam
//	·PromptJsonStruct·3/6/9(0xea2840/28e0/2980, 32B×3) → intentPromptParam（三副本折叠单型，
//	  再生 1 份 vs 原始 3 份同构副本——折叠披露随轮）
//	·ToolStruct·1(0xea2a20, 32B)        → toolChoiceStruct（S-20261214-011 裁决轮翻值形，
//	  与原始 32B 值形同构——原指针形披露已闭合）
//	·appInfo(0xea2ac0, 48B)             → appInfo（resolveAppMetadata Unmarshal）
//	·struct{Intent;Category}(0xea2b80, 32B)   → 匿名结构就地构造（GetIntentResult 族）
//	·[1]BatchInsertParamSegments(0xea2c20, 48B) → [1] 元素内联比较（GetIntentResultNew.func1
//	  原始 [1] 数组 newobject 0xe9b91c；交付面切片字面量建模——折叠披露随轮）
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"testing"
	"unsafe"

	"app/internal/pkg/cache"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/browser_result_repo"
	"app/internal/web/repository/api_repo/datasets_repo"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"
	"app/internal/web/repository/api_repo/freq_limit_info_repo"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo"
	"app/internal/web/repository/api_repo/llm_model_repo"
	"app/internal/web/repository/api_repo/location_info_repo"
	"app/internal/web/repository/api_repo/openai_tokenize_repo"
	"app/internal/web/repository/api_repo/search_result_repo"
	"app/internal/web/repository/api_repo/so_model_repo"
	"app/internal/web/repository/api_repo/so_model_tokenize_repo"

	"go.uber.org/zap"
)

// --- 再生锚存根（各接口槽零尺寸实现：同型同零值即 ifaceeq 相等，nil 即不等） ---

type w51C struct{ cache.Repo }
type w51A struct{ adm_manage_api_repo.Repo }
type w51T struct{ so_model_tokenize_repo.Repo }
type w51O struct{ openai_tokenize_repo.Repo }
type w51G struct{ gpu_usage_api_repo.Repo }
type w51S struct{ so_model_repo.Repo }
type w51D struct{ datasets_repo.Repo }
type w51SR struct{ search_result_repo.Repo }
type w51L struct{ llm_model_repo.Repo }
type w51LO struct{ location_info_repo.Repo }
type w51B struct{ browser_result_repo.Repo }
type w51F struct{ freq_limit_info_repo.Repo }

func w51MiddlewareFull() middleware {
	return middleware{
		logger:           nil,
		cache:            w51C{},
		admManageApi:     w51A{},
		soModelTokenize:  w51T{},
		openaiTokenize:   w51O{},
		gpuUsage:         w51G{},
		promptTemplate:   w51A{},
		soModel:          w51S{},
		datasets:         w51D{},
		searchApi:        w51SR{},
		llmModelApi:      w51L{},
		locationApi:      w51LO{},
		browserApi:       w51B{},
		freqLimitInfoApi: w51F{},
	}
}

// --- 1. type:.eq.middleware（0xea21a0；216B；logger 直比 + 13 接口 tab 直比/ifaceeq 深比） ---

func TestTypeEqMiddlewareLayout(t *testing.T) {
	if got := unsafe.Sizeof(middleware{}); got != 216 { // 0xd8 ELF desc 0x10a6620
		t.Fatalf("middleware size = %d, want 216", got)
	}
}

func TestTypeEqMiddlewareEqual(t *testing.T) {
	a, b := w51MiddlewareFull(), w51MiddlewareFull()
	if a != b { // 全 tab 同指针 + logger 同 nil → ifaceeq 全深比通过
		t.Fatal("identical middleware values must be equal")
	}
	m := map[middleware]string{a: "hit"}
	if v, ok := m[b]; !ok || v != "hit" {
		t.Fatal("map round-trip with equal key failed")
	}
}

func TestTypeEqMiddlewareFieldPerturbation(t *testing.T) {
	base := w51MiddlewareFull()
	perturbs := map[string]func(*middleware){
		"logger":           func(m *middleware) { m.logger = new(zap.Logger) },
		"cache":            func(m *middleware) { m.cache = nil },
		"admManageApi":     func(m *middleware) { m.admManageApi = nil },
		"soModelTokenize":  func(m *middleware) { m.soModelTokenize = nil },
		"openaiTokenize":   func(m *middleware) { m.openaiTokenize = nil },
		"gpuUsage":         func(m *middleware) { m.gpuUsage = nil },
		"promptTemplate":   func(m *middleware) { m.promptTemplate = nil },
		"soModel":          func(m *middleware) { m.soModel = nil },
		"datasets":         func(m *middleware) { m.datasets = nil },
		"searchApi":        func(m *middleware) { m.searchApi = nil },
		"llmModelApi":      func(m *middleware) { m.llmModelApi = nil },
		"locationApi":      func(m *middleware) { m.locationApi = nil },
		"browserApi":       func(m *middleware) { m.browserApi = nil },
		"freqLimitInfoApi": func(m *middleware) { m.freqLimitInfoApi = nil },
	}
	for name, mut := range perturbs {
		got := w51MiddlewareFull()
		mut(&got)
		if got == base {
			t.Errorf("%s: perturbed value must be unequal", name)
		}
	}
}

// --- 2. type:.eq.MultiModelApiTraceStruct（0xea24a0；168B；8 串 + 0x60 处 40B 五 int 块单 memequal） ---

func TestTypeEqMultiModelApiTraceLayout(t *testing.T) {
	if got := unsafe.Sizeof(multiModelApiTraceStruct{}); got != 168 { // 0xa8
		t.Fatalf("multiModelApiTraceStruct size = %d, want 168", got)
	}
	if got := unsafe.Offsetof(multiModelApiTraceStruct{}.MMApiTextSensiCost); got != 0x60 {
		t.Fatalf("MMApiTextSensiCost offset = %#x, want 0x60", got)
	}
	if got := unsafe.Offsetof(multiModelApiTraceStruct{}.MMApiKeyName); got != 0x98 {
		t.Fatalf("MMApiKeyName offset = %#x, want 0x98", got)
	}
}

func TestTypeEqMultiModelApiTraceFields(t *testing.T) {
	base := multiModelApiTraceStruct{
		LogScene: "image_and_audio_api", RequestId: "rid", ApiKey: "ak", ApiUser: "au",
		Qid: "q", Mid: "mid",
		MMApiTextSensiCost: 1, MMApiImgSensiCost: 2, MMApiModelCost: 3, MMApiS3Cost: 4, MMApiTotalCost: 5,
		MMApiModelName: "mn", MMApiKeyName: "kn",
	}
	if base != base {
		t.Fatal("self equality failed")
	}
	cases := []struct {
		name string
		mut  func(*multiModelApiTraceStruct)
	}{
		{"LogScene", func(s *multiModelApiTraceStruct) { s.LogScene = "x" }},
		{"RequestId", func(s *multiModelApiTraceStruct) { s.RequestId = "x" }},
		{"ApiKey", func(s *multiModelApiTraceStruct) { s.ApiKey = "x" }},
		{"ApiUser", func(s *multiModelApiTraceStruct) { s.ApiUser = "x" }},
		{"Qid", func(s *multiModelApiTraceStruct) { s.Qid = "x" }},
		{"Mid", func(s *multiModelApiTraceStruct) { s.Mid = "x" }},
		{"MMApiTextSensiCost", func(s *multiModelApiTraceStruct) { s.MMApiTextSensiCost = 9 }}, // 40B 块逐 int
		{"MMApiImgSensiCost", func(s *multiModelApiTraceStruct) { s.MMApiImgSensiCost = 9 }},
		{"MMApiModelCost", func(s *multiModelApiTraceStruct) { s.MMApiModelCost = 9 }},
		{"MMApiS3Cost", func(s *multiModelApiTraceStruct) { s.MMApiS3Cost = 9 }},
		{"MMApiTotalCost", func(s *multiModelApiTraceStruct) { s.MMApiTotalCost = 9 }},
		{"MMApiModelName", func(s *multiModelApiTraceStruct) { s.MMApiModelName = "x" }},
		{"MMApiKeyName", func(s *multiModelApiTraceStruct) { s.MMApiKeyName = "x" }},
	}
	for _, tc := range cases {
		got := base
		tc.mut(&got)
		if got == base {
			t.Errorf("%s: perturbed value must be unequal", tc.name)
		}
	}
	m := map[multiModelApiTraceStruct]int{base: 1}
	if v, ok := m[base]; !ok || v != 1 {
		t.Fatal("map round-trip failed")
	}
}

// --- 3/4. type:.eq.PromptJsonStruct·12 + PromptTemplateParam·11（0xea27c0/0xea26c0；
//     80B {PromptId, 64B 四串模板}——嵌套 .eq 调用形态） ---

func TestTypeEqSearchKeywordPromptLayout(t *testing.T) {
	if got := unsafe.Sizeof(searchKeywordPromptParam{}); got != 80 { // 0x50 desc 0xfe6f40
		t.Fatalf("searchKeywordPromptParam size = %d, want 80", got)
	}
	if got := unsafe.Sizeof(searchKeywordPromptTemplateParam{}); got != 64 { // 0x40 desc 0x103e4e0
		t.Fatalf("searchKeywordPromptTemplateParam size = %d, want 64", got)
	}
}

func TestTypeEqSearchKeywordPromptFields(t *testing.T) {
	base := searchKeywordPromptParam{
		PromptId: "a581812506905804800",
		PromptTemplateParams: searchKeywordPromptTemplateParam{
			Time: "t", Question: "q", Location: "l", History: "h",
		},
	}
	if base != base {
		t.Fatal("self equality failed")
	}
	cases := []struct {
		name string
		mut  func(*searchKeywordPromptParam)
	}{
		{"PromptId", func(s *searchKeywordPromptParam) { s.PromptId = "x" }},
		{"Time", func(s *searchKeywordPromptParam) { s.PromptTemplateParams.Time = "x" }},
		{"Question", func(s *searchKeywordPromptParam) { s.PromptTemplateParams.Question = "x" }},
		{"Location", func(s *searchKeywordPromptParam) { s.PromptTemplateParams.Location = "x" }},
		{"History", func(s *searchKeywordPromptParam) { s.PromptTemplateParams.History = "x" }},
	}
	for _, tc := range cases {
		got := base
		tc.mut(&got)
		if got == base {
			t.Errorf("%s: perturbed value must be unequal", tc.name)
		}
	}
	m := map[searchKeywordPromptParam]int{base: 1}
	if v, ok := m[base]; !ok || v != 1 {
		t.Fatal("map round-trip failed")
	}
}

// --- 5. type:.eq.PromptJsonStruct·3/6/9（0xea2840/0xea28e0/0xea2980；32B {PromptId,
//     PromptTemplateParam{History}} 双串直比；三原始副本折叠为交付单型再生锚） ---

func TestTypeEqIntentPromptLayout(t *testing.T) {
	if got := unsafe.Sizeof(intentPromptParam{}); got != 32 { // 0x20 desc 0xfe6fe0 族
		t.Fatalf("intentPromptParam size = %d, want 32", got)
	}
	if got := unsafe.Sizeof(intentPromptTplParam{}); got != 16 { // 0x10 desc 0xfc16xx 族
		t.Fatalf("intentPromptTplParam size = %d, want 16", got)
	}
}

func TestTypeEqIntentPromptFields(t *testing.T) {
	base := intentPromptParam{
		PromptId:             "a556529166598537216",
		PromptTemplateParams: intentPromptTplParam{History: "h"},
	}
	if base != base {
		t.Fatal("self equality failed")
	}
	for name, mut := range map[string]func(*intentPromptParam){
		"PromptId": func(s *intentPromptParam) { s.PromptId = "x" },
		"History":  func(s *intentPromptParam) { s.PromptTemplateParams.History = "x" },
	} {
		got := base
		mut(&got)
		if got == base {
			t.Errorf("%s: perturbed value must be unequal", name)
		}
	}
	m := map[intentPromptParam]int{base: 1}
	if v, ok := m[base]; !ok || v != 1 {
		t.Fatal("map round-trip failed")
	}
}

// --- 6. type:.eq.ToolStruct·1（0xea2a20；32B {Type, Function struct{Name}}；交付面
//     toolChoiceStruct 经 S-20261214-011 裁决轮翻值形（ELF desc 0xfe7300 kind=25 +
//     使用点 0xe6583a LEA 直证）——等式含 Type + 嵌套 Name 两串值语义比较 ---

func TestTypeEqToolChoiceLayout(t *testing.T) {
	if got := unsafe.Sizeof(toolChoiceStruct{}); got != 32 { // 0x20 desc 0xfe7300
		t.Fatalf("toolChoiceStruct size = %d, want 32", got)
	}
	if got := unsafe.Offsetof(toolChoiceStruct{}.Function); got != 0x10 {
		t.Fatalf("Function offset = %#x, want 0x10", got)
	}
}

func TestTypeEqToolChoiceFields(t *testing.T) {
	base := toolChoiceStruct{Type: "function"}
	base.Function.Name = "n"
	if base != base {
		t.Fatal("self equality failed")
	}
	// 值语义（原始 ToolStruct·1 同形）：同名异值即相等——两独立构造的同内容值必须相等，
	// 比较的是 Type 串 + 嵌套 Name 串内容（160B eq：len 直比 + memequal），非指针身份。
	other := toolChoiceStruct{Type: "function"}
	other.Function.Name = "n"
	if other != base {
		t.Fatal("equal value constructions must be equal (value-form semantics)")
	}
	got := base
	got.Type = "x"
	if got == base {
		t.Fatal("perturbed Type must be unequal")
	}
	got = base
	got.Function.Name = "x" // 值形：嵌套 Name 改写即不等（原指针形经共享指针改写仍相等——已废弃语义）
	if got == base {
		t.Fatal("perturbed nested Function.Name must be unequal (value-form semantics)")
	}
	zero := toolChoiceStruct{} // ToolChoice 缺 function 键 → 值形零串（原指针形为 nil 指针——已废弃语义）
	if zero == base {
		t.Fatal("zero value must differ from populated value")
	}
	m := map[toolChoiceStruct]int{base: 1}
	if v, ok := m[other]; !ok || v != 1 {
		t.Fatal("map round-trip with equal-valued key failed")
	}
}

// --- 7. type:.eq.appInfo（0xea2ac0；48B 三串直比） ---

func TestTypeEqAppInfoLayout(t *testing.T) {
	if got := unsafe.Sizeof(appInfo{}); got != 48 { // 0x30 desc 0x10096a0
		t.Fatalf("appInfo size = %d, want 48", got)
	}
}

func TestTypeEqAppInfoFields(t *testing.T) {
	base := appInfo{AppId: "a", ExternalId: "e", AppName: "n"}
	if base != base {
		t.Fatal("self equality failed")
	}
	for name, mut := range map[string]func(*appInfo){
		"AppId":      func(s *appInfo) { s.AppId = "x" },
		"ExternalId": func(s *appInfo) { s.ExternalId = "x" },
		"AppName":    func(s *appInfo) { s.AppName = "x" },
	} {
		got := base
		mut(&got)
		if got == base {
			t.Errorf("%s: perturbed value must be unequal", name)
		}
	}
	m := map[appInfo]int{base: 1}
	if v, ok := m[base]; !ok || v != 1 {
		t.Fatal("map round-trip failed")
	}
}

// --- 8. type:.eq.struct{Intent;Category}（0xea2b80；32B 双串直比；匿名结构就地构造同型） ---

func TestTypeEqAnonIntentCategory(t *testing.T) {
	a := struct {
		Intent   string `json:"意图识别"`
		Category string `json:"类别"`
	}{Intent: "i", Category: "c"}
	b := a
	if a != b {
		t.Fatal("identical anon values must be equal")
	}
	b.Intent = "x"
	if a == b {
		t.Fatal("perturbed anon value must be unequal")
	}
	m := map[struct {
		Intent   string `json:"意图识别"`
		Category string `json:"类别"`
	}]string{a: "hit"}
	if v, ok := m[a]; !ok || v != "hit" {
		t.Fatal("map round-trip failed")
	}
}

// --- 9. type:.eq.[1]BatchInsertParamSegments（0xea2c20；48B 单元素内联三串比较；
//     原始 [1] 数组 newobject 0xe9b91c——交付面切片建模，数组等式语义经本表钉扎） ---

func TestTypeEqBatchInsertParamSegments(t *testing.T) {
	if got := unsafe.Sizeof(datasets_entity.BatchInsertParamSegments{}); got != 48 { // 0x30 elem desc 0x100fb20
		t.Fatalf("BatchInsertParamSegments size = %d, want 48", got)
	}
	if got := unsafe.Sizeof([1]datasets_entity.BatchInsertParamSegments{}); got != 48 { // [1] desc 0xf52220
		t.Fatalf("[1]BatchInsertParamSegments size = %d, want 48", got)
	}
	base := [1]datasets_entity.BatchInsertParamSegments{{
		Content: "c", Answer: "a", Expires: "e",
	}}
	if base != base {
		t.Fatal("self equality failed")
	}
	for name, mut := range map[string]func(*[1]datasets_entity.BatchInsertParamSegments){
		"Content": func(s *[1]datasets_entity.BatchInsertParamSegments) { s[0].Content = "x" },
		"Answer":  func(s *[1]datasets_entity.BatchInsertParamSegments) { s[0].Answer = "x" },
		"Expires": func(s *[1]datasets_entity.BatchInsertParamSegments) { s[0].Expires = "x" },
	} {
		got := base
		mut(&got)
		if got == base {
			t.Errorf("%s: perturbed value must be unequal", name)
		}
	}
	m := map[[1]datasets_entity.BatchInsertParamSegments]int{base: 1}
	if v, ok := m[base]; !ok || v != 1 {
		t.Fatal("map round-trip failed")
	}
}
