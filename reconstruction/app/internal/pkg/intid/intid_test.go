// Behavior tests for the intid key-reader family (B22 batch-1 3/88 + B23 batch-1 9/88 + B24 string
// 放量批 25/88 + B25 int 族 9/88 + B26 int64 断言族 28/88 + B27 收尾批 14/88, cumulative 88/88).
// 语义依据（P06-B15 五件套 + GitHub 外审整改 P07-B22-R4/R5）：
//
//	B22 首批：analysis/function_reports/FUNC-0xd17720, FUNC-0xd1afa0, FUNC-0xd1b120/analysis.md
//	B23 首批：FUNC-0xd1ab20, FUNC-0xd17960, FUNC-0xd1abe0, FUNC-0xd1ad60, FUNC-0xd17ec0,
//	FUNC-0xd17de0, FUNC-0xd1a220, FUNC-0xd17a20, FUNC-0xd17c60/analysis.md
//	B24 放量批：FUNC-0xd177e0, FUNC-0xd178a0, FUNC-0xd17ae0, FUNC-0xd17ba0, FUNC-0xd17d20,
//	FUNC-0xd17f80, FUNC-0xd18040, FUNC-0xd18100, FUNC-0xd181c0, FUNC-0xd18280, FUNC-0xd18340,
//	FUNC-0xd18420, FUNC-0xd184e0, FUNC-0xd185a0, FUNC-0xd19c20, FUNC-0xd19ce0, FUNC-0xd19da0,
//	FUNC-0xd1aca0, FUNC-0xd1ae20, FUNC-0xd1b060, FUNC-0xd1b1e0, FUNC-0xd1b2a0, FUNC-0xd1b360,
//	FUNC-0xd1b420, FUNC-0xd1b4e0/analysis.md
//	B25 int 族批：FUNC-0xd18660, FUNC-0xd187e0, FUNC-0xd1a520, FUNC-0xd1a5e0, FUNC-0xd1a760,
//	FUNC-0xd1a820, FUNC-0xd1a8e0, FUNC-0xd1aa60, FUNC-0xd1aee0/analysis.md
//	FUNC-0xd18ae0, FUNC-0xd18ba0, FUNC-0xd18c60, FUNC-0xd18d20,
//	FUNC-0xd18de0, FUNC-0xd18ea0, FUNC-0xd18f60, FUNC-0xd19020,
//	FUNC-0xd190e0, FUNC-0xd191a0, FUNC-0xd19260, FUNC-0xd19320,
//	FUNC-0xd193e0, FUNC-0xd194a0, FUNC-0xd19560, FUNC-0xd19620,
//	FUNC-0xd196e0, FUNC-0xd197a0, FUNC-0xd19860, FUNC-0xd19920,
//	FUNC-0xd199e0, FUNC-0xd19aa0, FUNC-0xd19b60, FUNC-0xd1b5a0,
//	FUNC-0xd1b660, FUNC-0xd1b720, FUNC-0xd1b7e0, FUNC-0xd1b8a0
//	/analysis.md
//
// 断言语义（E5，asm 证据）：string/bool 单值断言失配 → runtime.panicdottypeE（0x40f940，
// 抛 runtime.Error，不返回）——本测试以 recover 非 nil 断言该行为，并进一步
// 断言 panic 值为 runtime.Error 且消息前缀 interface conversion（v2，外审
// P07-B22-R5 第 2 条：排除意外 panic 假阳性）；
// !exist ‖ eface==nil → 零值（string 空串 / bool false，TEST CL/TEST RAX JZ）；正常 → 原值返回。
// B23 分化覆盖：ApiKeyShortString len=min(len,16) 截断；ParamMessageOuterString 双键路由
// （IsFlagInnerBool 谓词真→"messages"／假或缺→"messages_outer"）；IsFlagInnerBool 缺省
// 路径返回 false（非"缺省 true"例外族，asm @0xd1a283/@0xd1a28b 证据）。
// B24 覆盖：24 同构成员并入 TestHomogeneousReaders（每成员 5 用例：正常取值/键缺/nil/
// ContextIsNil→传 nil 接口走 util.ContextIsNil 真分支/wrong-type panic）；
// PotVarString 专项（键拼接契约 "pot_"+potVal、键缺/nil/ContextIsNil→""、wrong-type panic）。
// B25 覆盖：8 同构 int 成员并入 TestHomogeneousReaders（每成员 5 用例：正常取值/键缺/nil/
// ContextIsNil→0/wrong-type panic；int 断言失配需存非 int 值，用 string 触发）；HttpCodeInt
// 专项（缺键/nil/ContextIsNil 三路均缺省 200 而非 0、正常取值透传、wrong-type panic）。
// B26 覆盖：28 同构 int64 成员并入 TestHomogeneousReaders int64Cases 表（每成员 5 用例：
// 正常取值存 int64(42)——int 与 int64 为不同运行时类型，存 int 会触发 int64 断言失配 panic——
// 键缺/nil/ContextIsNil→0/wrong-type panic 存 string 触发 int64 单值断言失配；零分化核验=
// 28 成员缺键/nil 与 ContextIsNil 路均返 0）。
// B27 覆盖：int 断言余量 4 并入 intCases（12 项）；boolCases 8 项表带缺省分化列 def
// （IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 缺省 true，其余 5 成员 false；
// 每成员正常 true/false 取值+键缺/nil/ContextIsNil→def+wrong-type panic 存 int 触发 bool
// 单值断言失配）；float64 专项 ModelUsageFloat（存 float64 字面量，键缺/nil/ContextIsNil→0，
// string 触发失配）；InitTime 专项（存 time.Time 值，三路失败回退 time.Now() 以回退前时间戳
// 断言新鲜度，string 触发失配）。
//
// §12 注记：本文件不含任何真实凭据/内网地址；mock 仅覆写 Get，其余接口方法
// 由嵌入接口承接（测试路径不触达）。
//
// 编译验证属 R07/P09（go.sum 未生成+DEP-082 内网模块，既有 BLOCK 口径）。
package intid

import (
	"runtime"
	"testing"
	"time"

	"strings"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// mockContext 嵌入接口仅覆写 Get；ContextIsNil 对本类型走 reflect 链
// （Kind==Struct、无 "ctx" 指针字段 → false），不触达嵌入接口的任何方法。
type mockContext struct {
	gin_core.Context
	store map[string]any
	exist map[string]bool
}

func (m mockContext) Get(key string) (any, bool) {
	v, ok := m.store[key]
	return v, ok && m.exist[key]
}

func wantPanic(t *testing.T, name string, fn func()) {
	t.Helper()
	defer func() {
		r := recover()
		if r == nil {
			t.Fatalf("%s: expected a type-assertion panic (panicdottypeE), got none", name)
		}
		te, ok := r.(runtime.Error)
		if !ok {
			t.Fatalf("%s: expected a runtime.Error (panicdottypeE), got %T: %v", name, r, r)
		}
		if msg := te.Error(); !strings.HasPrefix(msg, "interface conversion") {
			t.Fatalf("%s: expected an interface-conversion panic, got %q", name, msg)
		}
	}()
	fn()
}

func TestRequestIdString(t *testing.T) {
	if got := RequestIdString(mockContext{store: map[string]any{"request_id": "req-1"},
		exist: map[string]bool{"request_id": true}}); got != "req-1" {
		t.Fatalf("RequestIdString(string) = %q, want %q", got, "req-1")
	}
	if got := RequestIdString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("RequestIdString(!exist) = %q, want empty", got)
	}
	if got := RequestIdString(mockContext{store: map[string]any{"request_id": nil},
		exist: map[string]bool{"request_id": true}}); got != "" {
		t.Fatalf("RequestIdString(nil) = %q, want empty", got)
	}
	wantPanic(t, "RequestIdString(int)", func() {
		_ = RequestIdString(mockContext{store: map[string]any{"request_id": 42},
			exist: map[string]bool{"request_id": true}})
	})
}

func TestApiKeyNameString(t *testing.T) {
	if got := ApiKeyNameString(mockContext{store: map[string]any{"api-key-name": "k1"},
		exist: map[string]bool{"api-key-name": true}}); got != "k1" {
		t.Fatalf("ApiKeyNameString(string) = %q, want %q", got, "k1")
	}
	if got := ApiKeyNameString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ApiKeyNameString(!exist) = %q, want empty", got)
	}
	if got := ApiKeyNameString(mockContext{store: map[string]any{"api-key-name": nil},
		exist: map[string]bool{"api-key-name": true}}); got != "" {
		t.Fatalf("ApiKeyNameString(nil) = %q, want empty", got)
	}
	wantPanic(t, "ApiKeyNameString(int)", func() {
		_ = ApiKeyNameString(mockContext{store: map[string]any{"api-key-name": 42},
			exist: map[string]bool{"api-key-name": true}})
	})
}

func TestModelString(t *testing.T) {
	if got := ModelString(mockContext{store: map[string]any{"model": "gpt-x"},
		exist: map[string]bool{"model": true}}); got != "gpt-x" {
		t.Fatalf("ModelString(string) = %q, want %q", got, "gpt-x")
	}
	if got := ModelString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ModelString(!exist) = %q, want empty", got)
	}
	if got := ModelString(mockContext{store: map[string]any{"model": nil},
		exist: map[string]bool{"model": true}}); got != "" {
		t.Fatalf("ModelString(nil) = %q, want empty", got)
	}
	wantPanic(t, "ModelString(int)", func() {
		_ = ModelString(mockContext{store: map[string]any{"model": 42},
			exist: map[string]bool{"model": true}})
	})
}

func TestApiKeyShortString(t *testing.T) {
	sixteen := "0123456789abcdef" // 恰 16 字符：原样返回
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": sixteen},
		exist: map[string]bool{"api-key": true}}); got != sixteen {
		t.Fatalf("ApiKeyShortString(16 chars) = %q, want unchanged", got)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": "0123456789abcdefghij"},
		exist: map[string]bool{"api-key": true}}); got != sixteen {
		t.Fatalf("ApiKeyShortString(20 chars) = %q, want the 16-char prefix %q", got, sixteen)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": "k1"},
		exist: map[string]bool{"api-key": true}}); got != "k1" {
		t.Fatalf("ApiKeyShortString(2 chars) = %q, want unchanged", got)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ApiKeyShortString(!exist) = %q, want empty", got)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": nil},
		exist: map[string]bool{"api-key": true}}); got != "" {
		t.Fatalf("ApiKeyShortString(nil) = %q, want empty", got)
	}
	wantPanic(t, "ApiKeyShortString(int)", func() {
		_ = ApiKeyShortString(mockContext{store: map[string]any{"api-key": 42},
			exist: map[string]bool{"api-key": true}})
	})
}

func TestParamMessageOuterString(t *testing.T) {
	// IsFlagInnerBool 真 → 读 "messages"
	if got := ParamMessageOuterString(mockContext{store: map[string]any{
		"is_flag_inner": true, "messages": "inner-msg"},
		exist: map[string]bool{"is_flag_inner": true, "messages": true}}); got != "inner-msg" {
		t.Fatalf("ParamMessageOuterString(flag=true) = %q, want %q", got, "inner-msg")
	}
	// IsFlagInnerBool 假 → 读 "messages_outer"
	if got := ParamMessageOuterString(mockContext{store: map[string]any{
		"is_flag_inner": false, "messages_outer": "outer-msg"},
		exist: map[string]bool{"is_flag_inner": true, "messages_outer": true}}); got != "outer-msg" {
		t.Fatalf("ParamMessageOuterString(flag=false) = %q, want %q", got, "outer-msg")
	}
	// 谓词缺键 → false → 读 "messages_outer"
	if got := ParamMessageOuterString(mockContext{store: map[string]any{
		"messages_outer": "outer-msg"},
		exist: map[string]bool{"messages_outer": true}}); got != "outer-msg" {
		t.Fatalf("ParamMessageOuterString(flag missing) = %q, want %q", got, "outer-msg")
	}
	// 两键均缺 → ""
	if got := ParamMessageOuterString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ParamMessageOuterString(no keys) = %q, want empty", got)
	}
	wantPanic(t, "ParamMessageOuterString(int)", func() {
		_ = ParamMessageOuterString(mockContext{store: map[string]any{
			"is_flag_inner": true, "messages": 42},
			exist: map[string]bool{"is_flag_inner": true, "messages": true}})
	})
}

func TestIsFlagInnerBool(t *testing.T) {
	// 缺省路径：!exist/nil → false（零值块 @0xd1a283；非"缺省 true"例外族）
	for name, mc := range map[string]mockContext{
		"missing": {store: map[string]any{}, exist: map[string]bool{}},
		"nil":     {store: map[string]any{"is_flag_inner": nil}, exist: map[string]bool{"is_flag_inner": true}},
	} {
		if got := IsFlagInnerBool(mc); got {
			t.Fatalf("IsFlagInnerBool(%s) = %v, want false", name, got)
		}
	}
	if got := IsFlagInnerBool(mockContext{store: map[string]any{"is_flag_inner": true},
		exist: map[string]bool{"is_flag_inner": true}}); got != true {
		t.Fatalf("IsFlagInnerBool(true) = %v, want true", got)
	}
	if got := IsFlagInnerBool(mockContext{store: map[string]any{"is_flag_inner": false},
		exist: map[string]bool{"is_flag_inner": true}}); got != false {
		t.Fatalf("IsFlagInnerBool(false) = %v, want false", got)
	}
	wantPanic(t, "IsFlagInnerBool(int)", func() {
		_ = IsFlagInnerBool(mockContext{store: map[string]any{"is_flag_inner": 1},
			exist: map[string]bool{"is_flag_inner": true}})
	})
}

// TestPotVarString：家族偏差实例（键拼接，FUNC-0xd18340，60 指令）。
func TestPotVarString(t *testing.T) {
	if got := PotVarString(mockContext{store: map[string]any{"pot_x": "vx"},
		exist: map[string]bool{"pot_x": true}}, "x"); got != "vx" {
		t.Fatalf("PotVarString(pot_x) = %q, want %q", got, "vx")
	}
	if got := PotVarString(mockContext{store: map[string]any{"pot_y": "vy"},
		exist: map[string]bool{"pot_y": true}}, "y"); got != "vy" {
		t.Fatalf("PotVarString(pot_y) = %q, want %q", got, "vy")
	}
	if got := PotVarString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}, "missing"); got != "" {
		t.Fatalf("PotVarString(missing key) = %q, want empty", got)
	}
	if got := PotVarString(mockContext{store: map[string]any{"pot_k": nil},
		exist: map[string]bool{"pot_k": true}}, "k"); got != "" {
		t.Fatalf("PotVarString(nil) = %q, want empty", got)
	}
	if got := PotVarString(nil, "k"); got != "" {
		t.Fatalf("PotVarString(ContextIsNil) = %q, want empty", got)
	}
	wantPanic(t, "PotVarString(int)", func() {
		_ = PotVarString(mockContext{store: map[string]any{"pot_k": 42},
			exist: map[string]bool{"pot_k": true}}, "k")
	})
}

func TestHomogeneousReaders(t *testing.T) {
	cases := []struct {
		name string
		key  string
		fn   func(gin_core.Context) string
	}{
		{"ApiKeyString", "api-key", ApiKeyString},
		{"RequestModelString", "request_model", RequestModelString},
		{"AisgApiKeyString", "aisg-api-key", AisgApiKeyString},
		{"ResponseDatasetsInfoString", "datasets", ResponseDatasetsInfoString},
		{"AppString", "app", AppString},
		{"LocationString", "location", LocationString},
		// B24 放量批（24 同构成员，地址序）
		{"IpString", "ip", IpString},
		{"PathString", "path", PathString},
		{"ExternalAppString", "external_app", ExternalAppString},
		{"AppNameString", "app_name", AppNameString},
		{"ParamMessageString", "messages", ParamMessageString},
		{"ParamSystemPromptIdString", "system_prompt_id", ParamSystemPromptIdString},
		{"ParamUserPromptIdString", "user_prompt_id", ParamUserPromptIdString},
		{"ParamUserPromptIdVersionString", "user_prompt_id_version", ParamUserPromptIdVersionString},
		{"ParamSystemPromptTplParamString", "system_prompt_tpl_param", ParamSystemPromptTplParamString},
		{"ParamUserPromptTplParamString", "user_prompt_tpl_param", ParamUserPromptTplParamString},
		{"ParamUserString", "user", ParamUserString},
		{"CompletionReplyRstString", "reply_rst", CompletionReplyRstString},
		{"CompletionReplyRstSourceString", "reply_rst_source", CompletionReplyRstSourceString},
		{"HttpResString", "http_res", HttpResString},
		{"HttpReqString", "http_req", HttpReqString},
		{"DstUrlString", "dst_url", DstUrlString},
		{"RetrievalWhiteAnswer", "retrieval_white_answer", RetrievalWhiteAnswer},
		{"OrgId", "org_id", OrgId},
		{"ApiKeyActionString", "api-key-action", ApiKeyActionString},
		{"RealModelString", "real_model", RealModelString},
		{"ProxyModelString", "proxy_model", ProxyModelString},
		{"MMApiUserString", "mm_api_user", MMApiUserString},
		{"MMApiQidString", "mm_api_qid", MMApiQidString},
		{"MMApiMidString", "mm_api_mid", MMApiMidString},
	}
	for _, tc := range cases {
		if got := tc.fn(mockContext{store: map[string]any{tc.key: "v-" + tc.key},
			exist: map[string]bool{tc.key: true}}); got != "v-"+tc.key {
			t.Fatalf("%s(string) = %q, want %q", tc.name, got, "v-"+tc.key)
		}
		if got := tc.fn(mockContext{store: map[string]any{}, exist: map[string]bool{}}); got != "" {
			t.Fatalf("%s(!exist) = %q, want empty", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{tc.key: nil},
			exist: map[string]bool{tc.key: true}}); got != "" {
			t.Fatalf("%s(nil) = %q, want empty", tc.name, got)
		}
		if got := tc.fn(nil); got != "" {
			t.Fatalf("%s(ContextIsNil) = %q, want empty", tc.name, got)
		}
		wantPanic(t, tc.name+"(int)", func() {
			_ = tc.fn(mockContext{store: map[string]any{tc.key: 7},
				exist: map[string]bool{tc.key: true}})
		})
	}
	// B25 int 断言族（8 同构成员，地址序）：断言目标 int 描述符 0xf3a640（ELF kind=2/size=8），
	// 缺省回退返回 0；wrong-type 存 string（含数字形 "42"）触发 int 单值断言失配 panic。
	intCases := []struct {
		name string
		key  string
		fn   func(gin_core.Context) int
	}{
		{"DemoteLevelInt", "demote_level", DemoteLevelInt},
		{"CreatedInt", "created", CreatedInt},
		{"PromptTokensInt", "prompt_tokens", PromptTokensInt},
		{"PromptCacheHitTokensInt", "prompt_cache_hit_tokens", PromptCacheHitTokensInt},
		{"PromptOrgTokensInt", "prompt_org_tokens", PromptOrgTokensInt},
		{"CompletionTokensInt", "completion_tokens", CompletionTokensInt},
		{"AdmQidInt", "qid", AdmQidInt},
		{"RealOrgIdInt", "real_org", RealOrgIdInt},
		// B27 收尾批 int 断言余量 4（地址序），并入本表
		{"CompletionsParamNInt", "completions_param_n", CompletionsParamNInt},
		{"CompletionsDefaultMaxTokens", "default_max_tokens", CompletionsDefaultMaxTokens},
		{"PromptPrefixTokensInt", "prompt_prefix_tokens", PromptPrefixTokensInt},
		{"AdmPreReportUsePidInt", "adm_pre_report_use_pid", AdmPreReportUsePidInt},
	}
	for _, tc := range intCases {
		if got := tc.fn(mockContext{store: map[string]any{tc.key: 42},
			exist: map[string]bool{tc.key: true}}); got != 42 {
			t.Fatalf("%s(int) = %d, want 42", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{}, exist: map[string]bool{}}); got != 0 {
			t.Fatalf("%s(!exist) = %d, want 0", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{tc.key: nil},
			exist: map[string]bool{tc.key: true}}); got != 0 {
			t.Fatalf("%s(nil) = %d, want 0", tc.name, got)
		}
		if got := tc.fn(nil); got != 0 {
			t.Fatalf("%s(ContextIsNil) = %d, want 0", tc.name, got)
		}
		wantPanic(t, tc.name+"(string)", func() {
			_ = tc.fn(mockContext{store: map[string]any{tc.key: "42"},
				exist: map[string]bool{tc.key: true}})
		})
	}
	// B26 int64 断言族（28 同构成员，地址序）：断言目标 int64 描述符 0xf3a700（ELF kind=6/size=8），
	// DWARF 返回 int，断言后同宽转 int（amd64 零指令）；缺省回退返回 0；正常取值必须存 int64
	// （int 与 int64 为不同运行时类型，存 int 会触发断言失配 panic）；wrong-type 存 string 触发
	// int64 单值断言失配 panic；mm_api_do_prcess_cost 为原源码拼写错误（ELF 直读自证，如实保留）。
	int64Cases := []struct {
		name string
		key  string
		fn   func(gin_core.Context) int
	}{
		{"InterfaceFirstWordCostInt", "interface_first_word_cost", InterfaceFirstWordCostInt},
		{"InterfaceCostInt", "interface_cost", InterfaceCostInt},
		{"GetModelParamCostInt", "get_model_param_cost", GetModelParamCostInt},
		{"OutputDelayCostInt", "output_delay_cost", OutputDelayCostInt},
		{"WhitelistCostInt", "whitelist_cost", WhitelistCostInt},
		{"ProcessPromptCostInt", "process_prompt_cost", ProcessPromptCostInt},
		{"ProcessWebSearchCostInt", "process_web_search_cost", ProcessWebSearchCostInt},
		{"ProcessWebSearchIntentCostInt", "process_web_search_intent_cost", ProcessWebSearchIntentCostInt},
		{"ProcessWebSearchSplitWordCostInt", "process_web_search_split_word_cost", ProcessWebSearchSplitWordCostInt},
		{"ProcessWebSearchSearchCostInt", "process_web_search_search_cost", ProcessWebSearchSearchCostInt},
		{"ProcessRetrievalCostInt", "process_retrieval_cost", ProcessRetrievalCostInt},
		{"ProcessWebSearchAndRetrievalCostInt", "process_web_search_and_retrieval_cost", ProcessWebSearchAndRetrievalCostInt},
		{"FreqLimitCostInt", "freq_limit_cost", FreqLimitCostInt},
		{"ModelRedirectCostInt", "model_redirect_cost", ModelRedirectCostInt},
		{"ParamValidateCostInt", "param_validate_cost", ParamValidateCostInt},
		{"ModelDispatchCostInt", "model_dispatch_cost", ModelDispatchCostInt},
		{"PreReportCostInt", "pre_report_cost", PreReportCostInt},
		{"ReportCostInt", "report_cost", ReportCostInt},
		{"VectorCostInt", "vector_cost", VectorCostInt},
		{"SensitiveInputCostInt", "sensitive_input_cost", SensitiveInputCostInt},
		{"ModelFirstWordCostInt", "model_first_word_cost", ModelFirstWordCostInt},
		{"ModelCostInt", "model_cost", ModelCostInt},
		{"ModelIntervalCostInt", "model_interval_cost", ModelIntervalCostInt},
		{"MMApiTextSensiCostInt", "mm_api_text_sensi_cost", MMApiTextSensiCostInt},
		{"MMApiImgSensiCostInt", "mm_api_img_sensi_cost", MMApiImgSensiCostInt},
		{"MMApiModelCostInt", "mm_api_model_cost", MMApiModelCostInt},
		{"MMApiDoProcessCostInt", "mm_api_do_prcess_cost", MMApiDoProcessCostInt},
		{"MMApiTotalCostInt", "mm_api_total_cost", MMApiTotalCostInt},
	}
	for _, tc := range int64Cases {
		if got := tc.fn(mockContext{store: map[string]any{tc.key: int64(42)},
			exist: map[string]bool{tc.key: true}}); got != 42 {
			t.Fatalf("%s(int64) = %d, want 42", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{}, exist: map[string]bool{}}); got != 0 {
			t.Fatalf("%s(!exist) = %d, want 0", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{tc.key: nil},
			exist: map[string]bool{tc.key: true}}); got != 0 {
			t.Fatalf("%s(nil) = %d, want 0", tc.name, got)
		}
		if got := tc.fn(nil); got != 0 {
			t.Fatalf("%s(ContextIsNil) = %d, want 0", tc.name, got)
		}
		wantPanic(t, tc.name+"(string)", func() {
			_ = tc.fn(mockContext{store: map[string]any{tc.key: "42"},
				exist: map[string]bool{tc.key: true}})
		})
	}
	// B27 收尾批 bool 断言族（8 同构成员，地址序）：断言目标 bool 描述符 0xf3a500（ELF kind=1/size=1），
	// 正常取值存 bool；缺省分化列 def=IsRetrievalEmptyBool/IsPrivateBool/IsContentFilterBool 三成员
	// 双路零值返 true（MOV EAX,0x1，缺省语义各自落档），其余 5 成员返 false（XOR EAX,EAX）；
	// wrong-type 存 int 触发 bool 单值断言失配 panic。
	boolCases := []struct {
		name string
		key  string
		def  bool
		fn   func(gin_core.Context) bool
	}{
		{"IsRetrievalEmptyBool", "is_retrieval_empty", true, IsRetrievalEmptyBool},
		{"IsSafetyModelPromptOversizedBool", "is_safety_model_prompt_oversized", false, IsSafetyModelPromptOversizedBool},
		{"IsOpenLocationSuffixBool", "is_open_location_suffix", false, IsOpenLocationSuffixBool},
		{"IsPrivateBool", "is_private", true, IsPrivateBool},
		{"IsThirdRiskBool", "third_risk", false, IsThirdRiskBool},
		{"IsContentFilterBool", "is_content_filter", true, IsContentFilterBool},
		{"IsStreamBool", "is_stream", false, IsStreamBool},
		{"IsSafeBool", "is_safe", false, IsSafeBool},
	}
	for _, tc := range boolCases {
		if got := tc.fn(mockContext{store: map[string]any{tc.key: true},
			exist: map[string]bool{tc.key: true}}); got != true {
			t.Fatalf("%s(bool true) = %v, want true", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{tc.key: false},
			exist: map[string]bool{tc.key: true}}); got != false {
			t.Fatalf("%s(bool false) = %v, want false", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{}, exist: map[string]bool{}}); got != tc.def {
			t.Fatalf("%s(!exist) = %v, want %v", tc.name, got, tc.def)
		}
		if got := tc.fn(mockContext{store: map[string]any{tc.key: nil},
			exist: map[string]bool{tc.key: true}}); got != tc.def {
			t.Fatalf("%s(nil) = %v, want %v", tc.name, got, tc.def)
		}
		if got := tc.fn(nil); got != tc.def {
			t.Fatalf("%s(ContextIsNil) = %v, want %v", tc.name, got, tc.def)
		}
		wantPanic(t, tc.name+"(int)", func() {
			_ = tc.fn(mockContext{store: map[string]any{tc.key: 1},
				exist: map[string]bool{tc.key: true}})
		})
	}
	// B27 收尾批 float64 断言（1 成员 ModelUsageFloat）：断言目标 float64 描述符 0xf3a600，
	// 正常取值存 float64 字面量（存 int 会触发失配 panic）；缺省回退返 0（XORPS XMM0,XMM0）；
	// wrong-type 存 string 触发 float64 单值断言失配 panic。
	if got := ModelUsageFloat(mockContext{store: map[string]any{"model_usage": 3.25},
		exist: map[string]bool{"model_usage": true}}); got != 3.25 {
		t.Fatalf("ModelUsageFloat(float64) = %v, want 3.25", got)
	}
	if got := ModelUsageFloat(mockContext{store: map[string]any{}, exist: map[string]bool{}}); got != 0 {
		t.Fatalf("ModelUsageFloat(!exist) = %v, want 0", got)
	}
	if got := ModelUsageFloat(mockContext{store: map[string]any{"model_usage": nil},
		exist: map[string]bool{"model_usage": true}}); got != 0 {
		t.Fatalf("ModelUsageFloat(nil) = %v, want 0", got)
	}
	if got := ModelUsageFloat(nil); got != 0 {
		t.Fatalf("ModelUsageFloat(ContextIsNil) = %v, want 0", got)
	}
	wantPanic(t, "ModelUsageFloat(string)", func() {
		_ = ModelUsageFloat(mockContext{store: map[string]any{"model_usage": "3.25"},
			exist: map[string]bool{"model_usage": true}})
	})
	// B27 收尾批 time.Time 断言（1 成员 InitTime）：断言目标 time.Time 结构描述符 0x10c7ca0
	// （24B wall/ext/loc），正常取值存 time.Time 值（存 *time.Time 指针会触发失配 panic）；
	// 家族唯一分化=缺键/nil 与 ContextIsNil 三路均回退 time.Now()（非零值）——以回退前时间戳
	// 断言新鲜度；wrong-type 存 string 触发 time.Time 单值断言失配 panic。
	{
		before := time.Now().Add(-time.Second)
		stamp := time.Date(2026, 12, 7, 0, 0, 0, 0, time.UTC)
		if got := InitTime(mockContext{store: map[string]any{"init_time": stamp},
			exist: map[string]bool{"init_time": true}}); !got.Equal(stamp) {
			t.Fatalf("InitTime(time.Time) = %v, want %v", got, stamp)
		}
		for name, mc := range map[string]mockContext{
			"missing": {store: map[string]any{}, exist: map[string]bool{}},
			"nil":     {store: map[string]any{"init_time": nil}, exist: map[string]bool{"init_time": true}},
		} {
			if got := InitTime(mc); got.Before(before) {
				t.Fatalf("InitTime(%s) = %v, want a fresh time.Now() after %v", name, got, before)
			}
		}
		if got := InitTime(nil); got.Before(before) {
			t.Fatalf("InitTime(ContextIsNil) = %v, want a fresh time.Now() after %v", got, before)
		}
		wantPanic(t, "InitTime(string)", func() {
			_ = InitTime(mockContext{store: map[string]any{"init_time": "2026-12-07"},
				exist: map[string]bool{"init_time": true}})
		})
	}
}

// TestHttpCodeInt：int 族分化成员（FUNC-0xd1a760，45 指令）——缺键/nil 与 ContextIsNil
// 双路缺省返回 200（MOV EAX,0xc8 @0xd1a7c3/@0xd1a7ce）而非 0；断言仍单值失配 panic。
func TestHttpCodeInt(t *testing.T) {
	if got := HttpCodeInt(mockContext{store: map[string]any{"http_code": 200},
		exist: map[string]bool{"http_code": true}}); got != 200 {
		t.Fatalf("HttpCodeInt(200) = %d, want 200", got)
	}
	if got := HttpCodeInt(mockContext{store: map[string]any{"http_code": 404},
		exist: map[string]bool{"http_code": true}}); got != 404 {
		t.Fatalf("HttpCodeInt(404) = %d, want 404", got)
	}
	if got := HttpCodeInt(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != 200 {
		t.Fatalf("HttpCodeInt(!exist) = %d, want 200", got)
	}
	if got := HttpCodeInt(mockContext{store: map[string]any{"http_code": nil},
		exist: map[string]bool{"http_code": true}}); got != 200 {
		t.Fatalf("HttpCodeInt(nil) = %d, want 200", got)
	}
	if got := HttpCodeInt(nil); got != 200 {
		t.Fatalf("HttpCodeInt(ContextIsNil) = %d, want 200", got)
	}
	wantPanic(t, "HttpCodeInt(string)", func() {
		_ = HttpCodeInt(mockContext{store: map[string]any{"http_code": "200"},
			exist: map[string]bool{"http_code": true}})
	})
}
