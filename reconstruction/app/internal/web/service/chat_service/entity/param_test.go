package entity

// 白盒测试面（P07-B38 实施轮）。断言坐标全部来自本批独立提取：三份 FUNC 报告 asm 坐标 +
// DWARF DIE（readelf/pyelftools 直读 original/app）+ goresym Types Reconstructed（JSON tag
// 唯一权威源）+ ELF .rodata 字面量直读。类型面 zero-JSON 期望串由 DWARF 字段序 × goresym
// tag 双源机器合成（/tmp 生成器，非手抄），测试断言即双源比对面。

import (
	"encoding/json"
	"strings"
	"testing"
	"unsafe"
)

// TestNormalizeSecurityAction — 归一助手行为钉扎（param.go:268，FUNC-0xd323a0）。
// 调用序证据：TrimSpace CALL 0x514780 @0xd323b3 先于 ToUpper CALL 0x512c80 @0xd323b8
// （内层实参先求值）。注：Trim→Upper 与 Upper→Trim 对全部 ASCII 输入行为不可分辨，次序
// 仅由 asm 调用序钉扎、无法用行为断言区分——本测试钉行为面，次序证据在坐标注释。
func TestNormalizeSecurityAction(t *testing.T) {
	cases := []struct{ in, want string }{
		{" reject ", "REJECT"}, // TrimSpace 去首尾空白 → ToUpper
		{"block", "BLOCK"},     // 纯小写 → 大写
		{"DaTaMaSk", "DATAMASK"},
		{"obsERVE ", "OBSERVE"},
		{"\tPASS\n", "PASS"}, // 制表/换行亦属空白（unicode.IsSpace 语义）
		{"", ""},             // 空串恒等
		{"   ", ""},          // 全空白 Trim 后为空串
	}
	for _, c := range cases {
		if got := normalizeSecurityAction(c.in); got != c.want {
			t.Fatalf("normalizeSecurityAction(%q) = %q, want %q", c.in, got, c.want)
		}
	}
}

// TestSelectSecurityAction_Priority — 候选序优先于 actions 序（param.go:197，FUNC-0xd321c0）。
// 外层循环遍历 candidates（0xd322b3 CMP RDX,6），内层遍历 actions（0xd32320 CMP RBX,R9）：
// 首个命中的候选胜出，与 actions 内出现顺序无关。["pass","reject"] → REJECT（候选[0]）而非
// PASS（候选[5]，虽在 actions 中先出现）。
func TestSelectSecurityAction_Priority(t *testing.T) {
	if got := selectSecurityAction([]string{"pass", "reject"}); got != "REJECT" {
		t.Fatalf("selectSecurityAction([pass reject]) = %q, want REJECT (candidate order wins over actions order)", got)
	}
	// 六候选全部出现在 actions 中（乱序）：仍返回候选序最前的 REJECT
	all := []string{"pass", "observe", "datamask", "review", "block", "reject"}
	if got := selectSecurityAction(all); got != "REJECT" {
		t.Fatalf("selectSecurityAction(all six shuffled) = %q, want REJECT", got)
	}
	// 剔除 REJECT 后次优 BLOCK 胜出
	if got := selectSecurityAction([]string{"pass", "block", "observe"}); got != "BLOCK" {
		t.Fatalf("selectSecurityAction([pass block observe]) = %q, want BLOCK", got)
	}
}

// TestSelectSecurityAction_NormalizedHit — 归一命中（0xd32339 CALL normalizeSecurityAction →
// 0xd32343 len CMP → 0xd32350 CALL memequal 0x407780）。带空白/小写的 action 命中候选原样
// 大写形态（返回值 = 候选串，非 action 原文）。
func TestSelectSecurityAction_NormalizedHit(t *testing.T) {
	if got := selectSecurityAction([]string{" reject "}); got != "REJECT" {
		t.Fatalf(`selectSecurityAction([" reject "]) = %q, want REJECT (normalized hit, candidate literal returned)`, got)
	}
	if got := selectSecurityAction([]string{"Block"}); got != "BLOCK" {
		t.Fatalf("selectSecurityAction([Block]) = %q, want BLOCK", got)
	}
}

// TestSelectSecurityAction_Miss — 六候选全不命中返回 ""（0xd322dc XOR EAX/XOR EBX → RET
// 0xd322e8）；nil/空 actions 直接耗尽外层循环同返 ""。
func TestSelectSecurityAction_Miss(t *testing.T) {
	for _, actions := range [][]string{
		{"CONTINUE", "deny"},
		{"", ""},    // 空串 action 不命中任何非空候选
		{"rejectx"}, // 超集串不命中（memequal 前有 len 前置门 0xd32343）
		nil,
		{},
	} {
		if got := selectSecurityAction(actions); got != "" {
			t.Fatalf("selectSecurityAction(%q) = %q, want \"\"", actions, got)
		}
	}
}

// TestSelectSecurityAction_CandidateLiterals — 六候选逐一直返自身（ELF .rodata 直读钉扎：
// REJECT@0x10f298c(6B)/BLOCK@0x10ef2d7(5B)/REVIEW@0x10f2992(6B)/DATAMASK@0x10f5b6f(8B)/
// OBSERVE@0x10f4262(7B)/PASS@0x10ea9fb(4B)，本批逐串读回含前后边界字节验证）。
func TestSelectSecurityAction_CandidateLiterals(t *testing.T) {
	for _, c := range []string{"REJECT", "BLOCK", "REVIEW", "DATAMASK", "OBSERVE", "PASS"} {
		if got := selectSecurityAction([]string{c}); got != c {
			t.Fatalf("selectSecurityAction([%s]) = %q, want identity", c, got)
		}
	}
}

// TestBuildSecurityTrace_NilGuards — 四 nil 分支（param.go:182，FUNC-0xd31fa0）。
// content nil：TEST RAX,RAX @0xd31fb2 → JZ 清零（sens=""）；behavior nil：TEST RBX,RBX
// @0xd31fc6/0xd3200a → pre/post=""；PreTool nil：TEST RDI @0xd31fce；PostTool nil：TEST R9
// @0xd32010。全空候选无命中 → finalAction="" → 早退 nil（TEST RBX @0xd3206e → JZ 0xd32102
// XOR EAX → RET 0xd32109）。
func TestBuildSecurityTrace_NilGuards(t *testing.T) {
	if got := BuildSecurityTrace(nil, nil); got != nil {
		t.Fatalf("BuildSecurityTrace(nil, nil) = %+v, want nil (empty finalAction early-exit)", got)
	}
	// PreTool/PostTool 双 nil 的非 nil behavior：候选全空 → nil
	if got := BuildSecurityTrace(nil, &BehaviorSecurityTraceStruct{}); got != nil {
		t.Fatalf("BuildSecurityTrace(nil, &{}) = %+v, want nil", got)
	}
	// content 有值（命中 PASS），behavior nil：RiskLevel 走 [content+0x30] @0xd32085，
	// PreTool/PostTool 级被 nil 守卫跳过
	got := BuildSecurityTrace(&ContentSecurityTraceStruct{SensitiveSuggest: "PASS", RiskLevel: 7}, nil)
	if got == nil || got.FinalAction != "PASS" || got.FinalRiskLevel != 7 {
		t.Fatalf("BuildSecurityTrace(content{PASS,7}, nil) = %+v, want {PASS 7}", got)
	}
	// content nil，仅 PreTool（Action 小写，归一后命中 OBSERVE）：[RBX] @0xd31fcb 取 PreTool，
	// [RBX+0x8] @0xd3200c 取 PostTool → TEST R9 JZ → post=""
	got = BuildSecurityTrace(nil, &BehaviorSecurityTraceStruct{PreTool: &BehaviorSecurityItemTraceStruct{Action: "observe", RiskLevel: 3}})
	if got == nil || got.FinalAction != "OBSERVE" || got.FinalRiskLevel != 3 {
		t.Fatalf("BuildSecurityTrace(nil, behavior{Pre:observe,3}) = %+v, want {OBSERVE 3}", got)
	}
	// content nil，仅 PostTool：PreTool nil（TEST RDI @0xd31fce JZ）不参与候选
	got = BuildSecurityTrace(nil, &BehaviorSecurityTraceStruct{PostTool: &BehaviorSecurityItemTraceStruct{Action: " reject ", RiskLevel: 5}})
	if got == nil || got.FinalAction != "REJECT" || got.FinalRiskLevel != 5 {
		t.Fatalf("BuildSecurityTrace(nil, behavior{Post:reject,5}) = %+v, want {REJECT 5}", got)
	}
}

// TestBuildSecurityTrace_MinLevel — 三级非零最小（minSecurityRiskLevel 内联 0xd3210a-0xd32137；
// levels[3] 栈数组 @0xd320eb-0xd320f5）。0 值跳过（TEST RSI @0xd32120 JNZ @0xd32123）；
// min==0 直取（TEST RDX @0xd3212a JZ @0xd3212d）；min>level 取 level（CMP RDX,RSI @0xd3212f
// JG @0xd32132）；全零得 0。
func TestBuildSecurityTrace_MinLevel(t *testing.T) {
	mk := func(level int) *ContentSecurityTraceStruct {
		return &ContentSecurityTraceStruct{SensitiveSuggest: "PASS", RiskLevel: level}
	}
	cases := []struct {
		name      string
		content   *ContentSecurityTraceStruct
		pre, post int
		preSet    bool
		postSet   bool
		wantLevel int
	}{
		{"zero skipped", mk(0), 8, 2, true, true, 2},    // content 级 0 被跳过
		{"nonzero minimum", mk(8), 2, 5, true, true, 2}, // 取最小 2
		{"all zero", mk(0), 0, 0, true, true, 0},        // 全零 → 0（t 非 nil，早退不触发）
		{"tie keeps", mk(4), 4, 4, true, true, 4},       // 相等不更新（JG 不触发）
		{"descending", mk(9), 1, 3, true, true, 1},      // 乱序输入取 1
	}
	for _, c := range cases {
		behavior := &BehaviorSecurityTraceStruct{}
		if c.preSet {
			behavior.PreTool = &BehaviorSecurityItemTraceStruct{Action: "PASS", RiskLevel: c.pre}
		}
		if c.postSet {
			behavior.PostTool = &BehaviorSecurityItemTraceStruct{Action: "PASS", RiskLevel: c.post}
		}
		got := BuildSecurityTrace(c.content, behavior)
		if got == nil {
			t.Fatalf("%s: BuildSecurityTrace = nil, want non-nil", c.name)
		}
		if got.FinalRiskLevel != c.wantLevel {
			t.Fatalf("%s: FinalRiskLevel = %d, want %d", c.name, got.FinalRiskLevel, c.wantLevel)
		}
	}
	// 全零情形非 nil 断言（区别于空 finalAction 早退）
	got := BuildSecurityTrace(mk(0), &BehaviorSecurityTraceStruct{
		PreTool:  &BehaviorSecurityItemTraceStruct{Action: "PASS"},
		PostTool: &BehaviorSecurityItemTraceStruct{Action: "PASS"},
	})
	if got == nil || got.FinalAction != "PASS" || got.FinalRiskLevel != 0 {
		t.Fatalf("all-zero levels: got %+v, want {PASS 0} non-nil", got)
	}
}

// TestBuildSecurityTrace_PriorityAndFields — 候选序优先级在 BuildSecurityTrace 组合面成立；
// SecurityTraceStruct 字段断言（FinalAction @+0x0 / FinalRiskLevel @+0x10，写屏障
// 0xd3215d-0xd3217a / 0xd32182）。
func TestBuildSecurityTrace_PriorityAndFields(t *testing.T) {
	got := BuildSecurityTrace(
		&ContentSecurityTraceStruct{SensitiveSuggest: "pass", RiskLevel: 1},
		&BehaviorSecurityTraceStruct{PreTool: &BehaviorSecurityItemTraceStruct{Action: "reject", RiskLevel: 9}},
	)
	if got == nil {
		t.Fatal("BuildSecurityTrace = nil, want non-nil")
	}
	// 候选序优先：actions 序 [pass, reject] 但 REJECT 为候选[0] → FinalAction=REJECT 而非 PASS
	if got.FinalAction != "REJECT" {
		t.Fatalf("FinalAction = %q, want REJECT (candidate priority over actions order)", got.FinalAction)
	}
	if got.FinalRiskLevel != 1 {
		t.Fatalf("FinalRiskLevel = %d, want 1 (min of [1,9,0])", got.FinalRiskLevel)
	}
}

// TestTypeSurface — 类型面钉扎：六类型总尺寸（DWARF DW_AT_byte_size 直读 24/120/16/88/1336/24）
// + 零值 JSON 全键序/tag（DWARF 字段序 × goresym tag 双源机器合成期望串）。
// BehaviorSecurityTraceStruct 零值序列化为 {}（两指针 omitempty——goresym tag 直证，nil 指针
// 被省略）；CompletionTraceStruct 三指针 omitempty 字段从零值 JSON 中缺席（109-3=106 键）。
func TestTypeSurface(t *testing.T) {
	if got := unsafe.Sizeof(SecurityTraceStruct{}); got != 24 {
		t.Fatalf("sizeof(SecurityTraceStruct) = %d, want 24", got)
	}
	if got := unsafe.Sizeof(ContentSecurityTraceStruct{}); got != 120 {
		t.Fatalf("sizeof(ContentSecurityTraceStruct) = %d, want 120", got)
	}
	if got := unsafe.Sizeof(BehaviorSecurityTraceStruct{}); got != 16 {
		t.Fatalf("sizeof(BehaviorSecurityTraceStruct) = %d, want 16", got)
	}
	if got := unsafe.Sizeof(BehaviorSecurityItemTraceStruct{}); got != 88 {
		t.Fatalf("sizeof(BehaviorSecurityItemTraceStruct) = %d, want 88", got)
	}
	if got := unsafe.Sizeof(CompletionTraceStruct{}); got != 1336 {
		t.Fatalf("sizeof(CompletionTraceStruct) = %d, want 1336", got)
	}
	if got := unsafe.Sizeof(ReplyResponse{}); got != 24 {
		t.Fatalf("sizeof(ReplyResponse) = %d, want 24", got)
	}

	pin := func(name string, v interface{}, want string) {
		t.Helper()
		b, err := json.Marshal(v)
		if err != nil {
			t.Fatalf("%s: marshal: %v", name, err)
		}
		if string(b) != want {
			t.Fatalf("%s zero-JSON mismatch:\n got  %s\n want %s", name, b, want)
		}
	}

	pin("SecurityTraceStruct", SecurityTraceStruct{},
		`{"final_action":"","final_risk_level":0}`)
	pin("ContentSecurityTraceStruct", ContentSecurityTraceStruct{},
		`{"sensitive_pos":"","sensitive_word":"","sensitive_suggest":"","risk_level":0,"sensitive_input":"","sensitive_input_mask":"","sensitive_strategy":"","sensitive_label":""}`)
	pin("BehaviorSecurityTraceStruct", BehaviorSecurityTraceStruct{}, `{}`)
	pin("BehaviorSecurityItemTraceStruct", BehaviorSecurityItemTraceStruct{},
		`{"action":"","hit_info":"","risk_type":null,"risk_level":0,"payload":null}`)
	pin("ReplyResponse", ReplyResponse{}, `{"code":0,"message":""}`)

	// 非零值 omitempty 行为：任一轨迹指针非 nil 时对应键出现（与零值 {} 互补）
	if b, _ := json.Marshal(BehaviorSecurityTraceStruct{PreTool: &BehaviorSecurityItemTraceStruct{}}); string(b) != `{"pre_tool":{"action":"","hit_info":"","risk_type":null,"risk_level":0,"payload":null}}` {
		t.Fatalf("BehaviorSecurityTraceStruct{PreTool set} = %s, want pre_tool present/post_tool omitted", b)
	}
}

// TestCompletionTraceStructZeroJSON — 1336B 大实体零值 JSON 全键序钉扎（106 键 = 109 字段 −
// 3 个 omitempty 指针）。期望串由 DWARF 字段序 × goresym tag 双源机器合成，覆盖全部 106 个
// json tag 的拼写与顺序（含 float64/model_usage 的 0 形态、bool 串的 false 形态、slice 的
// null 形态）。
func TestCompletionTraceStructZeroJSON(t *testing.T) {
	const want = `{"log_scene":"","original_params":"","params":"","reasoning_content":"","reply":"","reply_rst":"","status":"","sensitive_pos":"","sensitive_word":"","sensitive_suggest":"","prompt_tokens":0,"prompt_cache_hit_tokens":0,"prompt_prefix_tokens":0,"completion_tokens":0,"total_tokens":0,"api_key":"","real_model":"","path":"","model":"","messages":"","request_id":"","trace_id":"","ip":"","time":"","user":"","app":"","external_app":"","app_name":"","location":"","qid":"","sid":"","request_model":"","prompt_id":"","prompt_template_params":"","org":0,"real_org":0,"org_id":"","prompt_id_version":"","sensitive_input":"","sensitive_input_mask":"","sensitive_strategy":"","sensitive_label":"","interface_first_word_cost":0,"whitelist_cost":0,"process_prompt_cost":0,"process_web_search_cost":0,"process_web_search_intent_cost":0,"process_web_search_split_word_cost":0,"process_web_search_search_cost":0,"process_retrieval_cost":0,"process_web_search_and_retrieval_cost":0,"freq_limit_cost":0,"model_redirect_cost":0,"param_validate_cost":0,"model_dispatch_cost":0,"pre_report_cost":0,"report_cost":0,"vector_cost":0,"sensitive_input_cost":0,"model_first_word_cost":0,"model_word_max_interval_cost":0,"interface_cost":0,"model_cost":0,"web_search_auto_intent":"","web_search_auto_intent_category":"","web_search_search_keywords":"","interface_model_first_word_cost_diff":0,"interface_model_cost_diff":0,"reply_rst_source":"","host_name":"","proxy_model":"","demote_level":0,"idc":"","model_usage":0,"stream":false,"content_filter":false,"http_code":0,"get_model_param_cost":0,"output_delay_cost":0,"err_msg":"","model_first_word_cost_per_k_token":0,"model_cost_per_token":0,"infer_pod_ip":"","third_risk":false,"id":"","occur_time":0,"http_url_path":"","http_res":"","http_req_header":"","http_req":"","http_status":0,"http_content_type":"","http_method":"","dst_address":"","dst_port":"","src_address":"","src_port":"","domain_name":"","flow_req_size":0,"flow_res_size":0,"current_rpm":0,"current_tpm":0,"freq_limit_rule":"","freq_limit_rule_id":"","freq_limit_hit_metrics":"","safety_model_prompt_oversized":false}`
	b, err := json.Marshal(CompletionTraceStruct{})
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	if string(b) != want {
		t.Fatalf("CompletionTraceStruct zero-JSON mismatch:\n got  %s\n want %s", b, want)
	}
	// 三轨迹指针回指本包类型（+0x268/+0x270/@0x278）：非 nil 时以 omitempty 键出现
	c := CompletionTraceStruct{Security: &SecurityTraceStruct{FinalAction: "REJECT", FinalRiskLevel: 2}}
	b, _ = json.Marshal(c)
	if !strings.Contains(string(b), `"security":{"final_action":"REJECT","final_risk_level":2}`) {
		t.Fatalf("CompletionTraceStruct{Security} missing security key: %s", b)
	}
}
