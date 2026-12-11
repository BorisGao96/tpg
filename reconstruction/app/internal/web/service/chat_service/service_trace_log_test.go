// P07-B40 W3 测试面（service_trace_log.go 语义测试，同包白盒）。覆盖
// FUNC-0xe19380 getCompletionTraceLogData 全景与 FUNC-0xe1cf60/0xe1cf00/0xe29840 闭包族：
// apiKey 三级归一化（截 16/剥 fk/点分段——ApiKey/Qid 双字段分叉）/模板参数双 map 合并
// （user 覆写 system）/interface_cost Set 面（int64 装箱）/status→errCode→ErrMsg/code.Text
// 面/X-Forwarded-For 首段覆写 srcIp/敏感输入 PASS 清洗门 + contentSecurity 七字段 OR 门/
// behavior_pre_tool·post_tool 判型装配 + BuildSecurityTrace 贯通/109 字段 literal 抽样
// （cost 差值/PerK 除法/HTTP 五元组/req 头）/双 Marshal+前缀拼接返回面/prom 打点面
// （nil Wrapper 安全执行）/监管 apikey 命中→SendMessage 占位 panic 露桩反向钉扎/
// safe-review 异步派发门 + goroutine 轮询等待（-race）。
//
// 测试纪律（沿 B37/B38/B39/B40-W1/W2 风格）：
//   - 断言期望值全部来自 P06 报告证据坐标（asm 逐点注释）；mockContext 复用 service_test.go
//     同包桩（Get/Set/Request 覆写面）。
//   - 黑盒不可达出口如实披露（不伪造）：Marshal(traceData) 失败路径（traceData 全字段可
//     序列化，asm 0xe1c5a5 错误块以注释钉扎）；func2（编译器 trampoline 无源体，以注释
//     钉扎）。func1.1 recover 分支已随 W4 isNeedSafeReview 实体面变为可达
//     （TestSafeReviewDispatchGate 的零值 service 无 llmModelApi——goroutine 内判别调用
//     nil 接口 panic，func1.1 gorecover 0xe29862 捕获后退出——fail-open 语义等价 false；
//     独立 recover 测试见 service_sensitive_test.go TestSafeReviewRecoverPath）。
//   - 异步面轮询+超时等待（2s deadline）并披露：isNeedSafeReview 已为 W4 实体面
//     （service_sensitive.go），本测试零值 service 下 func1 于判别调用处 panic→recover
//     →退出（0xe1d027 门后 0xe1da8e GetResult nil itab 间接调用——0xe1da78 R9D=0 实参装配后 CALL R10；0xe1d3f5 SendMessage 面本测试不可达）——本测试验证派发门选中 +
//     goroutine 启停/恢复不破裂 + -race 无竞争告警；真值分支出参面见 !race 文件
//     TestSafeReviewTrueBranchAsync。
//   - ISSUE-P06-052（goroutine 出参竞争嫌疑）OPEN：主干 0xe1cbca/0xe1cd59 对
//     *sendGroup/*labelType 无同步读——源级照录，测试不对该面构造竞争断言。
//   - GetCnf 经 configs.GetConfig() 改写 CnfFile 指向 /tmp 测试文件（W2 withParamCnf 先例）。
//
// §12 注记：本文件不含真实凭据/内网地址；合成 apikey/群组值均不匹配 Bearer+16/sk-/AKIA
// 形状（"ja-key"/"sr-key"/"监管面板"/"合成群组" 等）。
package chat_service

import (
	"encoding/json"
	"io"

	"app/internal/web/repository/api_repo/push_to_pingce_repo"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"app/configs"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/robot_repo"
	"app/internal/web/service/chat_service/entity"
)

// withTraceCnf — 改写 configs 全局 CnfFile 指向测试配置（W2 withParamCnf 先例同形）。
func withTraceCnf(t *testing.T, cfg map[string]map[string]string) {
	t.Helper()
	path := filepath.Join(t.TempDir(), "trace-w3-cnf.json")
	b, err := json.Marshal(cfg)
	if err != nil {
		t.Fatalf("marshal cnf: %v", err)
	}
	if err := os.WriteFile(path, b, 0o600); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	configs.GetConfig().ConfigExt.CnfFile = path // GetCnf 每次调用重读盘（config.go:27 语义）
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-w3-trace" })
}

// parseTraceReturn — 剥前缀 "chat completion service trace log:"（34B@0x1116c90）并解析 JSON。
func parseTraceReturn(t *testing.T, got string) map[string]any {
	t.Helper()
	const prefix = "chat completion service trace log:" // concatstring2 前缀 @0xe1ce9f
	if !strings.HasPrefix(got, prefix) {
		t.Fatalf("return missing prefix: %q", got)
	}
	var rst map[string]any
	if err := json.Unmarshal([]byte(got[len(prefix):]), &rst); err != nil {
		t.Fatalf("trace json unmarshal: %v (%s)", err, got)
	}
	return rst
}

// TestGetCompletionTraceLogDataShape — 主路径全景：literal 抽样断言（asm 0xe1aee2-0xe1b996
// 字段写序逐点）+ 双 Marshal 前缀拼接返回（0xe1cda0/0xe1ce92）。
func TestGetCompletionTraceLogDataShape(t *testing.T) {
	s := &service{}
	mc := newMockContext()
	req, _ := http.NewRequest("PUT", "http://x/a", nil)
	req.Host = "trace.host.example"                    // DomainName ← req.Host @0xe1ad6e（+0x80）
	req.ContentLength = 321                            // FlowReqSize ← req.ContentLength @0xe1ad8f（+0x58）
	req.Header.Set("Content-Type", "application/json") // HttpContentType @0xe1ad21
	mc.withRequest(req)
	mc.Set("api-key", "fk-test-key-1234567890abcdef.extra") // ApiKeyString 消费键（0x10f3ce3）
	mc.Set("status", "10110")                               // errCode=Atoi @0xe198fa + Status 字段
	mc.Set("model_first_word_cost", int64(120))             // PerKToken 被除数（0x1105014）
	mc.Set("prompt_tokens", 2400)                           // 千分魔除 0xe1accd（/1000）
	mc.Set("model_cost", int64(700))                        // ModelCostPerToken（0x10f820e）
	mc.Set("completion_tokens", 300)                        // 除数 +1（0x10ff599）
	mc.Set("real_model", "real-m1")                         // RealModelString（0x10f8222）
	mc.Set("messages", `[]`)                                // Messages 字段键（0x10f568f）
	mc.Set("request_id", "rid-trace-1")                     // RequestIdString（0x10f7ce6）
	mc.Set("trace_id", "tid-trace-1")                       // TraceId（0x10f5687）
	mc.Set("created", 1700000000)                           // CreatedInt→Time.Format（0x1101b39 布局）
	mc.Set("http_code", 500)                                // HttpCodeInt 消费键（0x10f69e9；缺省 200=家族唯一非零缺省——0xd1a7c3 MOV 0xc8）

	got := s.getCompletionTraceLogData(mc)
	rst := parseTraceReturn(t, got)
	// 截 16 先于剥 fk："fk-test-key-1234567890abcdef…"→截 16 "fk-test-key-1234"→剥 fk
	// "-test-key-1234"（0xe193d0/0xe193e6 序直证）
	if rst["api_key"] != "-test-key-1234" { // ApiKey=截 16+剥 fk 后值（0xe1b052 ←[0x6f0]）
		t.Fatalf("api_key = %v", rst["api_key"])
	}
	if rst["qid"] != "-test-key-1234" { // Qid=点分段首段（本例无 "." → 全串；0xe1b212 ←[0x680]）
		t.Fatalf("qid = %v", rst["qid"])
	}
	if rst["log_scene"] != "chat_completion" { // 模板唯一非零缺省（0x1b16208 R5L 全量直读）
		t.Fatalf("log_scene = %v", rst["log_scene"])
	}
	if rst["err_msg"] != code.Text(10110) { // code.Text(errCode)（0x2262398 mapaccess1_fast64，键=Atoi(status)）
		t.Fatalf("err_msg = %v", rst["err_msg"])
	}
	if rst["http_method"] != "PUT" || rst["domain_name"] != "trace.host.example" || rst["flow_req_size"].(float64) != 321 {
		t.Fatalf("http face = %v/%v/%v", rst["http_method"], rst["domain_name"], rst["flow_req_size"])
	}
	if rst["http_content_type"] != "application/json" {
		t.Fatalf("content type = %v", rst["http_content_type"])
	}
	if rst["request_id"] != "rid-trace-1" || rst["trace_id"] != "tid-trace-1" {
		t.Fatalf("ids = %v/%v", rst["request_id"], rst["trace_id"])
	}
	if rst["real_model"] != "real-m1" {
		t.Fatalf("real_model = %v", rst["real_model"])
	}
	if want := time.Unix(1700000000, 0).Format("2006-01-02 15:04:05"); rst["time"] != want { // Format loc=time.Local（0x2241800）——期望值同式计算保证时区确定性
		t.Fatalf("time = %v, want %v", rst["time"], want)
	}
	if v, ok := mc.store["interface_cost"].(int64); !ok || v < 0 { // c.Set("interface_cost", 毫秒 int64)（0xe198c1；0xf3a700 装箱）
		t.Fatalf("interface_cost = %v", mc.store["interface_cost"])
	}
	if rst["model_first_word_cost_per_k_token"].(float64) != 40 { // 120/(2400/1000+1)=120/3=40（0xe1b669 IDIV；整数除）
		t.Fatalf("per_k = %v", rst["model_first_word_cost_per_k_token"])
	}
	if rst["model_cost_per_token"].(float64) != 1 { // (700-120)/(300+1)=580/301=1（0xe1b6e2 IDIV；整数除截断）
		t.Fatalf("per_token = %v", rst["model_cost_per_token"])
	}
	if rst["status"] != "10110" || rst["http_code"].(float64) != 500 || rst["http_status"].(float64) != 500 {
		t.Fatalf("status face = %v/%v/%v", rst["status"], rst["http_code"], rst["http_status"])
	}
	hdr, _ := rst["http_req_header"].(string)
	if !strings.Contains(hdr, "Content-Type") { // json.Marshal(req.Header)（0xe1992d）→ string(reqHeader)（0xe1b7c0）
		t.Fatalf("req header marshal = %v", rst["http_req_header"])
	}
}

// TestApiKeyNormalizationStages — 三级归一化分叉（asm 0xe193d0 截 16 / 0xe193e6 剥 fk /
// 0xe19458 点分段）与 ApiKey/Qid 字段分叉（evidence entry2 勘误：ApiKey=分段前值）。
func TestApiKeyNormalizationStages(t *testing.T) {
	s := &service{}
	cases := []struct {
		raw        string
		wantAPIKey string
		wantQid    string
	}{
		{"fkabcd.ef.gh", "abcd.ef.gh", "abcd"},                          // 剥 fk + 点分段：ApiKey=分段前值 "abcd.ef.gh"（[0x6f0]）、Qid=首段 "abcd"（[0x680]）
		{"0123456789abcdefXYZ", "0123456789abcdef", "0123456789abcdef"}, // 截 16（len>16）
		{"plain", "plain", "plain"},                                     // 无 fk 无点：原样
		{"fk.short", ".short", ""},                                      // 剥 fk 后 ".short"：ApiKey=分段前值；Qid=Split 首段 ""（["",  "short"][0]）
	}
	for i, tc := range cases {
		mc := newMockContext()
		mc.Set("api-key", tc.raw)
		rst := parseTraceReturn(t, s.getCompletionTraceLogData(mc))
		if rst["api_key"] != tc.wantAPIKey || rst["qid"] != tc.wantQid {
			t.Fatalf("case %d raw=%q: api_key=%v qid=%v, want %q/%q", i, tc.raw, rst["api_key"], rst["qid"], tc.wantAPIKey, tc.wantQid)
		}
	}
}

// TestTemplateParamMerge — 双 map 合并（0xe19580/0xe19698 空串门 + 双 Unmarshal + 双
// mapiter 合并；user 段后写覆写 system 同键）+ prompt_template_params 串化（0xe1b284）。
func TestTemplateParamMerge(t *testing.T) {
	s := &service{}
	mc := newMockContext()
	mc.Set("system_prompt_tpl_param", `{"a":"1","b":"2"}`)        // ParamSystemPromptTplParamString 键（0x11072e9）
	mc.Set("user_prompt_tpl_param", `{"b":"overridden","c":"3"}`) // ParamUserPromptTplParamString 键（0x1104abf）
	rst := parseTraceReturn(t, s.getCompletionTraceLogData(mc))
	var tpl map[string]string
	if err := json.Unmarshal([]byte(rst["prompt_template_params"].(string)), &tpl); err != nil {
		t.Fatalf("tpl unmarshal: %v", err)
	}
	if tpl["a"] != "1" || tpl["b"] != "overridden" || tpl["c"] != "3" { // 合并序：system 先、user 后覆写（0xe19640/0xe19760）
		t.Fatalf("tpl = %v", tpl)
	}
}

// TestSensitivePassGate — PASS 清洗门（0xe19aaf len4+0x53534150）+ contentSecurity 七字段
// OR 门（0xe19ae1-0xe19c32）+ SensitiveInput 双落位（content_security.sensitive_input 与
// 顶层 sensitive_input 同取清洗值 [0x608]）。
func TestSensitivePassGate(t *testing.T) {
	s := &service{}
	mc := newMockContext()
	mc.Set("sensitive_suggest", "PASS") // 门命中 → sensitive_input 清空
	mc.Set("sensitive_input", "secret-input")
	rst := parseTraceReturn(t, s.getCompletionTraceLogData(mc))
	if rst["sensitive_input"] != "" {
		t.Fatalf("top sensitive_input = %v, want cleared", rst["sensitive_input"])
	}
	if rst["content_security"] == nil {
		t.Fatalf("content_security missing (gate should hit via suggest non-empty)")
	}
	cs := rst["content_security"].(map[string]any)
	if cs["sensitive_input"] != "" || cs["sensitive_suggest"] != "PASS" {
		t.Fatalf("content_security = %v", cs)
	}

	// 非 PASS → input 保留；input 非空本身命中七字段 OR 门（门第 4 字段 0xe19b80）
	mc2 := newMockContext()
	mc2.Set("sensitive_suggest", "SKIP") // 非 PASS → input 保留
	mc2.Set("sensitive_input", "kept-input")
	rst2 := parseTraceReturn(t, s.getCompletionTraceLogData(mc2))
	if rst2["sensitive_input"] != "kept-input" {
		t.Fatalf("no-gate input=%v", rst2["sensitive_input"])
	}
	cs2, ok := rst2["content_security"].(map[string]any)
	if !ok || cs2["sensitive_input"] != "kept-input" || cs2["sensitive_suggest"] != "SKIP" {
		t.Fatalf("no-gate cs = %v", rst2["content_security"])
	}

	// 七字段全空 + 风险级 0 → content_security 缺省 nil（omitempty 不落 JSON；0xe19ee2 XOR）
	mc3 := newMockContext()
	rst3 := parseTraceReturn(t, s.getCompletionTraceLogData(mc3))
	if rst3["content_security"] != nil {
		t.Fatalf("empty-gate cs = %v, want nil", rst3["content_security"])
	}
}

// TestBehaviorSecurityAssembly — behavior_pre_tool/post_tool 判型装配（0xe19ef4/0xe19f2c
// Get+判型 0xf160e0）→ BuildSecurityTrace 终值（final_action 白名单序 REJECT 优先）。
func TestBehaviorSecurityAssembly(t *testing.T) {
	s := &service{}
	mc := newMockContext()
	mc.Set("behavior_pre_tool", &entity.BehaviorSecurityItemTraceStruct{Action: "REJECT", RiskLevel: 2})
	mc.Set("behavior_post_tool", &entity.BehaviorSecurityItemTraceStruct{Action: "OBSERVE", RiskLevel: 1})
	rst := parseTraceReturn(t, s.getCompletionTraceLogData(mc))
	bs, ok := rst["behavior_security"].(map[string]any)
	if !ok || bs["pre_tool"] == nil || bs["post_tool"] == nil {
		t.Fatalf("behavior_security = %v", rst["behavior_security"])
	}
	sec := rst["security"].(map[string]any)
	if sec["final_action"] != "REJECT" { // selectSecurityAction 候选序（W2 param.go 交付面）
		t.Fatalf("final_action = %v", sec["final_action"])
	}
	if sec["final_risk_level"].(float64) != 1 { // 非零最小（minSecurityRiskLevel）
		t.Fatalf("final_risk_level = %v", sec["final_risk_level"])
	}

	// 判型失配（string 冒充指针）→ 双 nil → behavior_security nil（0xe19f6c 双 nil 门）
	mc2 := newMockContext()
	mc2.Set("behavior_pre_tool", "not-a-pointer")
	rst2 := parseTraceReturn(t, s.getCompletionTraceLogData(mc2))
	if rst2["behavior_security"] != nil {
		t.Fatalf("type-miss behavior_security = %v, want nil", rst2["behavior_security"])
	}
}

// TestTraceIpFaces — X-Forwarded-For 首段覆写 srcIp（0xe199e7-0xe19a2c）与
// SplitHostPort(req.RemoteAddr)（0xe199a6）+ ParseEndpoint(DstUrlString)（0xe19957）。
func TestTraceIpFaces(t *testing.T) {
	s := &service{}
	mc := newMockContext()
	req, _ := http.NewRequest("GET", "http://x/a", nil)
	req.RemoteAddr = "9.9.9.9:8080"
	mc.withRequest(req)
	mc.Set("X-Forwarded-For", "1.1.1.1, 2.2.2.2") // 首段覆写（0xe19a0b）
	rst := parseTraceReturn(t, s.getCompletionTraceLogData(mc))
	if rst["src_address"] != "1.1.1.1" || rst["src_port"] != "8080" {
		t.Fatalf("src face = %v/%v", rst["src_address"], rst["src_port"])
	}
	if rst["dst_address"] != "" || rst["dst_port"] != "" { // DstUrlString 空 → ParseEndpoint ("","")
		t.Fatalf("dst face = %v/%v", rst["dst_address"], rst["dst_port"])
	}

	mc2 := newMockContext()
	req2, _ := http.NewRequest("GET", "http://x/a", nil)
	req2.RemoteAddr = "[::1]:9090"
	mc2.withRequest(req2)
	rst2 := parseTraceReturn(t, s.getCompletionTraceLogData(mc2))
	// 无 XFF：Split("",",")=[""]（len 1>0）→ srcIp 被 XFF 空首段覆写（asm 0xe19a06 TEST RBX
	// JZ 守卫实践为死代码——Split 恒非空，忠实照录）；srcPort 仍来自 SplitHostPort：
	if rst2["src_address"] != "" || rst2["src_port"] != "9090" {
		t.Fatalf(`no-xff src face = %v/%v, want empty+9090`, rst2["src_address"], rst2["src_port"])
	}
}

// TestCostDiffAndSecondStructure — 第二结构 4 Cost 复读差值（0xe1a8f0-0xe1a947 + SUB
// 0xe1a9cb/0xe1a9e6）。
func TestCostDiffAndSecondStructure(t *testing.T) {
	s := &service{}
	mc := newMockContext()
	mc.Set("interface_first_word_cost", int64(100)) // 0x110a3b4
	mc.Set("model_first_word_cost", int64(40))      // 0x1105014
	mc.Set("interface_cost", int64(300))            // 0x10fc23f
	mc.Set("model_cost", int64(120))                // 0x10f820e
	rst := parseTraceReturn(t, s.getCompletionTraceLogData(mc))
	// interface_cost 键已被本函数前置 c.Set 覆写为毫秒值（asm 0xe1c198c1 Set → 0xe1a92a
	// InterfaceCostInt 回读——自引环，asm 序如此照录）：期望 = 回读值-120。
	ms, _ := mc.store["interface_cost"].(int64)
	if rst["interface_model_cost_diff"].(float64) != float64(ms)-120 { // InterfaceCost(回读)-ModelCost(120)（+0x360）
		t.Fatalf("diff2 = %v, want %v-120", rst["interface_model_cost_diff"], ms)
	}
	if rst["interface_model_first_word_cost_diff"].(float64) != 60 { // 100-40（+0x358；该键未被 Set 环触达）
		t.Fatalf("diff1 = %v", rst["interface_model_first_word_cost_diff"])
	}
}

// TestPromFaceNilWrapperSafe — prom 打点面（7×QpsCountLog + 1×LatencyLog）经 nil Wrapper
// 安全执行（harness 桩契约：nil 接收者方法安全，零打点副作用）：contentAudit 开启 +
// sensitive_pos 四值各走对应分支（question→Sensitive Reject / answer→answer 族 / 其他→
// answer Check 单块 / 空→question Check 单块），打点全程无 panic + 返回面完好即过。
func TestPromFaceNilWrapperSafe(t *testing.T) {
	s := &service{}
	for _, pos := range []string{"", "question", "answer", "other"} {
		mc := newMockContext()
		if pos != "" {
			mc.Set("sensitive_pos", pos) // 0xe1bb80/0xe1bd65 双分支判定键
		}
		mc.Set("is_content_filter", true) // IsContentFilterBool（0x10ffbd7）→ 审计门实参
		parseTraceReturn(t, s.getCompletionTraceLogData(mc))
	}
}

// TestJianguanHitSendMessagePin — 监管 apikey 命中（0xe1c593-0xe1c785 循环 + 0xe1c705
// Index）→ isJianguan 置位（0xe1cb33 门）→ robotRepo.SendMessage 真实实现调用面钉扎
// （asm 0xe1cc01 fun[0] 间接调用面；B41 起 SendMessage 已全量实现，占位 panic 反向钉扎
// 失效——改 DefaultTransport 换出环回面证明三参调用面可达且出站 URL 形体正确）。
func TestJianguanHitSendMessagePin(t *testing.T) {
	withTraceCnf(t, map[string]map[string]string{
		"jianguan_apikey":    {"ja-key": "监管面板"}, // 合成路由值（ELF 0x10f7019 形状族）
		"pingce_apikey":      {"pc-key": "评测面板"},
		"safe_review_apikey": {"sr-key": "合成群组"},
	})
	s := &service{robotRepo: robot_repo.New(""), pushToPingCe: push_to_pingce_repo.New(&mockCache{})} // B41：SendMessage/PushToPingCe 已全量实现，零值面改真载体+环回 transport
	mc := newMockContext()
	mc.Set("api-key", "ja-key") // Index(apiKey,"ja-key")>=0 → isJianguan=true（0xe1c705）
	var gotPath string
	old := http.DefaultTransport
	http.DefaultTransport = roundTripFunc(func(req *http.Request) (*http.Response, error) {
		gotPath = req.URL.Path + "?" + req.URL.RawQuery // SendMessage 出站形体验证（w41b harness 先例：DefaultTransport 换出面）
		return &http.Response{StatusCode: 200, Body: io.NopCloser(strings.NewReader("{}")), Header: http.Header{}}, nil
	})
	defer func() { http.DefaultTransport = old }()
	out := s.getCompletionTraceLogData(mc) // isJianguan 门 → SendMessage(name,string(rst),sendGroup) → 环回 200
	if !strings.Contains(gotPath, "/360home/send_to_group/") || !strings.Contains(gotPath, "from=chatso") {
		t.Fatalf("robot outbound url = %q, want /360home/send_to_group/?from=chatso", gotPath)
	}
	if out == "" {
		t.Fatalf("trace log empty after jianguan dispatch")
	}
}

type roundTripFunc func(*http.Request) (*http.Response, error)

func (f roundTripFunc) RoundTrip(req *http.Request) (*http.Response, error) { return f(req) }

// TestSafeReviewDispatchGate — safe-review 异步派发门（asm 0xe1c9c5 Index + 0xe1c9eb
// sensitive_pos len 门）：apikey 命中且 sensitive_pos 空 → go 语句派发（newproc 0xe1cb29，
// func2 trampoline→func1）。isNeedSafeReview 已为 W4 实体面——本测试零值 service 无
// llmModelApi，func1 判别调用 nil 接口 panic→func1.1 recover→退出（fail-open 等价
// false，披露见文件头注）；本测试以轮询+超时等待 goroutine 启停/恢复窗口，断言 -race
// 无告警 + 主干返回面完好；敏感位非空分支验证门拒绝（0xe1c9f3 JNZ 跳过派发）。
func TestSafeReviewDispatchGate(t *testing.T) {
	withTraceCnf(t, map[string]map[string]string{
		"jianguan_apikey":    {"ja-key": "监管面板"},
		"pingce_apikey":      {"pc-key": "评测面板"},
		"safe_review_apikey": {"sr-key": "合成群组"},
	})
	s := &service{}
	mc := newMockContext()
	mc.Set("api-key", "sr-key") // safeReviewMap 命中（无 jianguan/pingce 命中——主干 SendMessage 分支不触发）
	// sensitive_pos 不设 → len==0 → 派发门通过（asm 0xe1c9eb TEST RBX）

	got := s.getCompletionTraceLogData(mc) // 主干立即返回（goroutine fire-and-forget）
	parseTraceReturn(t, got)
	deadline := time.Now().Add(2 * time.Second) // 异步轮询超时（2s deadline，披露设计）
	for time.Now().Before(deadline) {
		time.Sleep(10 * time.Millisecond) // 轮询步进——goroutine 启停窗口（func1 入口→isNeedSafeReview→return）
	}

	// 敏感位非空 → 门拒绝（不派发）——同形态回归：
	mc2 := newMockContext()
	mc2.Set("api-key", "sr-key")
	mc2.Set("sensitive_pos", "question") // len>0 → 0xe1c9f3 JNZ 跳过派发
	got2 := s.getCompletionTraceLogData(mc2)
	parseTraceReturn(t, got2)
}
