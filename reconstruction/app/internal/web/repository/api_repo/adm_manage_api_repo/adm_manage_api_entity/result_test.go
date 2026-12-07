// P07-B33 交付轮测试面（result.go 重建件语义测试）。
// 依据 P06-B20 冻结报告：FUNC-0xd1ce40/FUNC-0xd1cf00（nil-default-allow 白名单：nil→true；
// 含目标串→true；非 nil 不含→false；len 前置门 + memequal 精确匹配；nil 判定按 ptr 非按 len）、
// FUNC-0xd1cfc0/FUNC-0xd1d100（编译器合成指针包装——经指针/接口调用形态覆盖，nil 接收者
// panic 守卫 @0xd1d0ad panicwrap）。
// 测试全部限 stdlib；不含凭据/内网地址（§12）。
package adm_manage_api_entity

import (
	"encoding/json"
	"strings"
	"testing"
)

// auditPolicy —— 测试侧接口形态（镜像二进制入边事实：4 函数 CALL_DIRECT 入边=0，仅经 itab/
// 方法值间接分发）。值入接口命中值方法，指针入接口命中编译器合成的包装（FUNC-0xd1cfc0/
// 0xd1d100 的重建折叠形态）。
type auditPolicy interface {
	BehaviorAuditEnabled() bool
	ContentAuditEnabled() bool
}

// nil-default-allow 三路 + 匹配精确性（FUNC-0xd1ce40 语义）：
// nil→true @0xd1ce96；命中→true @0xd1ceea；非 nil 不含→false @0xd1cef1；
// len 前置门 @0xd1ceb0（长度不等直接跳过，前缀/超长变体不得命中）。
func TestBehaviorAuditEnabledWhitelist(t *testing.T) {
	cases := []struct {
		name string
		list []string
		want bool
	}{
		{"nil-default-allow", nil, true},
		{"hit", []string{"behavior_audit"}, true},
		{"hit-mixed", []string{"content_audit", "other", "behavior_audit"}, true},
		{"empty-non-nil-deny", []string{}, false},
		{"other-auth-only", []string{"content_audit"}, false},
		{"prefix-longer-no-hit", []string{"behavior_audit_x"}, false},
		{"shorter-no-hit", []string{"behavior_audi"}, false},
		{"case-sensitive", []string{"Behavior_Audit"}, false},
		{"14-char-different", []string{"behavior_audiz"}, false},
	}
	for _, tc := range cases {
		d := KeyInfoData{BasicAuthorizations: tc.list}
		if got := d.BehaviorAuditEnabled(); got != tc.want {
			t.Errorf("%s: value form BehaviorAuditEnabled() = %v, want %v", tc.name, got, tc.want)
		}
	}
}

// FUNC-0xd1cf00 语义（同构，目标串 13B）：与 behavior_audit 串互斥否定（["behavior_audit"]
// → false），钉扎两条 memequal 字面量非同串。
func TestContentAuditEnabledWhitelist(t *testing.T) {
	cases := []struct {
		name string
		list []string
		want bool
	}{
		{"nil-default-allow", nil, true},
		{"hit", []string{"content_audit"}, true},
		{"hit-mixed", []string{"behavior_audit", "x", "content_audit"}, true},
		{"empty-non-nil-deny", []string{}, false},
		{"behavior-only-deny", []string{"behavior_audit"}, false},
		{"prefix-longer-no-hit", []string{"content_audit_y"}, false},
		{"shorter-no-hit", []string{"content_audi"}, false},
		{"case-sensitive", []string{"Content_Audit"}, false},
	}
	for _, tc := range cases {
		d := KeyInfoData{BasicAuthorizations: tc.list}
		if got := d.ContentAuditEnabled(); got != tc.want {
			t.Errorf("%s: value form ContentAuditEnabled() = %v, want %v", tc.name, got, tc.want)
		}
	}
}

// 指针接收者调用形态（编译器合成包装，FUNC-0xd1cfc0/0xd1d100 折叠重建）：语义与值形态一致；
// nil 指针接收者必须 panic（原包装 panicwrap 守卫 @0xd1cfe9/0xd1d0ad；重建包装由编译器再生，
// panic 具体形态 panicwrap 或 nil 解引用 fault 均可，只钉扎「nil 指针不可静默返回」）。
func TestEnabledPointerReceiverForm(t *testing.T) {
	d := KeyInfoData{BasicAuthorizations: []string{"behavior_audit", "content_audit"}}
	p := &d
	if !p.BehaviorAuditEnabled() || !p.ContentAuditEnabled() {
		t.Fatalf("pointer form: got (%v, %v), want (true, true)",
			p.BehaviorAuditEnabled(), p.ContentAuditEnabled())
	}
	q := &KeyInfoData{} // BasicAuthorizations nil ⇒ 双 true
	if !q.BehaviorAuditEnabled() || !q.ContentAuditEnabled() {
		t.Fatalf("pointer form zero struct: got (%v, %v), want (true, true)",
			q.BehaviorAuditEnabled(), q.ContentAuditEnabled())
	}

	var nilp *KeyInfoData
	func() {
		defer func() {
			if recover() == nil {
				t.Fatalf("nil *KeyInfoData receiver: no panic, want panic (panicwrap/fault)")
			}
		}()
		_ = nilp.BehaviorAuditEnabled()
	}()
}

// itab 间接分发形态（入边=0 证据的调用面镜像）：同一接口变量分别装值与指针，两方法结果一致。
func TestEnabledInterfaceDispatch(t *testing.T) {
	deny := KeyInfoData{BasicAuthorizations: []string{"other"}}
	var v auditPolicy = deny
	if v.BehaviorAuditEnabled() || v.ContentAuditEnabled() {
		t.Fatalf("value in itab: got (%v, %v), want (false, false)",
			v.BehaviorAuditEnabled(), v.ContentAuditEnabled())
	}
	var p auditPolicy = &KeyInfoData{BasicAuthorizations: []string{"content_audit"}}
	if p.BehaviorAuditEnabled() || !p.ContentAuditEnabled() {
		t.Fatalf("pointer in itab: got (%v, %v), want (false, true)",
			p.BehaviorAuditEnabled(), p.ContentAuditEnabled())
	}
}

// JSON 往返（字段表 JSON tag 为 GoReSym 全量记载，非推断）：全字段反序列化落位 + 编组键名 +
// 白名单语义经反序列化路径贯通；`{}` 缺省 ⇒ nil ⇒ 双 true；`[]` ⇒ 非 nil 空 ⇒ 双 false
// （nil 判定按 ptr 的 asm 直证经由 JSON 面可观测）。
func TestKeyInfoDataJSONRoundTrip(t *testing.T) {
	const in = `{"org_id":"org-1",` +
		`"rate_limit":[{"model":"m1","rpm":10,"tpm":1000}],` +
		`"model_mapping":{"a":"b"},` +
		`"safe_reply_mode":"strict",` +
		`"safe_reply_enabled":true,` +
		`"history_safety":false,` +
		`"enable_add_location_postfix":true,` +
		`"basic_authorizations":["content_audit"]}`
	var d KeyInfoData
	if err := json.Unmarshal([]byte(in), &d); err != nil {
		t.Fatalf("Unmarshal: %v", err)
	}
	if d.OrgId != "org-1" {
		t.Errorf("OrgId = %q, want %q", d.OrgId, "org-1")
	}
	if len(d.RateLimit) != 1 || d.RateLimit[0] != (KeyInfoRateLimit{Model: "m1", Rpm: 10, Tpm: 1000}) {
		t.Errorf("RateLimit = %+v, want [{m1 10 1000}]", d.RateLimit)
	}
	if len(d.ModelMapping) != 1 || d.ModelMapping["a"] != "b" {
		t.Errorf("ModelMapping = %v, want map[a:b]", d.ModelMapping)
	}
	if d.SafeReplyMode != "strict" || !d.SafeReplyEnabled || d.HistorySafety || !d.EnableAddLocationPostfix {
		t.Errorf("bool/string fields = %+v, want strict/true/false/true", d)
	}
	if d.ContentAuditEnabled() != true || d.BehaviorAuditEnabled() != false {
		t.Errorf("deserialized whitelist: (%v, %v), want (true, false) — tag 落位喂入白名单语义",
			d.BehaviorAuditEnabled(), d.ContentAuditEnabled())
	}

	out, err := json.Marshal(d)
	if err != nil {
		t.Fatalf("Marshal: %v", err)
	}
	for _, key := range []string{`"org_id":`, `"rate_limit":`, `"model_mapping":`, `"safe_reply_mode":`,
		`"safe_reply_enabled":`, `"history_safety":`, `"enable_add_location_postfix":`, `"basic_authorizations":`} {
		if !strings.Contains(string(out), key) {
			t.Errorf("Marshal output missing key %s: %s", key, out)
		}
	}
	var back KeyInfoData
	if err := json.Unmarshal(out, &back); err != nil {
		t.Fatalf("round-trip Unmarshal: %v", err)
	}
	if len(back.BasicAuthorizations) != 1 || back.BasicAuthorizations[0] != "content_audit" {
		t.Errorf("round-trip BasicAuthorizations = %v, want [content_audit]", back.BasicAuthorizations)
	}
}

// 缺省与空清单的语义分叉经 JSON 面：`{}` → nil → 双 true；`"basic_authorizations":[]` →
// 非 nil 空 → 双 false（TEST RDX,RDX ptr 判空直证，FUNC-0xd1ce40/0xd1cf00）。
func TestKeyInfoDataJSONNilVsEmpty(t *testing.T) {
	var absent KeyInfoData
	if err := json.Unmarshal([]byte(`{}`), &absent); err != nil {
		t.Fatalf("Unmarshal {}: %v", err)
	}
	if !absent.BehaviorAuditEnabled() || !absent.ContentAuditEnabled() {
		t.Fatalf("absent field: got (%v, %v), want (true, true) — nil-default-allow",
			absent.BehaviorAuditEnabled(), absent.ContentAuditEnabled())
	}
	var empty KeyInfoData
	if err := json.Unmarshal([]byte(`{"basic_authorizations":[]}`), &empty); err != nil {
		t.Fatalf("Unmarshal []: %v", err)
	}
	if empty.BehaviorAuditEnabled() || empty.ContentAuditEnabled() {
		t.Fatalf("empty non-nil list: got (%v, %v), want (false, false) — 非空判定按 ptr 而非 len",
			empty.BehaviorAuditEnabled(), empty.ContentAuditEnabled())
	}
}
