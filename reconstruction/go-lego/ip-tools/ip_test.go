package iptools

import (
	"net/http"
	"net/http/httptest"
	"testing"
)

// validIP 表（0xc3ace0：ParseIP 非nil 判定）。
func TestValidIP(t *testing.T) {
	for _, c := range []struct {
		in   string
		want bool
	}{
		{"192.168.1.1", true},
		{"10.0.0.1", true},
		{"::1", true},
		{"2001:db8::68", true},
		{"not-an-ip", false},
		{"", false},
		{"999.999.999.999", false},
	} {
		if got := validIP(c.in); got != c.want {
			t.Fatalf("validIP(%q) = %v want %v", c.in, got, c.want)
		}
	}
}

// IsInnerIP 表（0xc3aa20：innerIpCidr 四表逐条 Contains）。
func TestIsInnerIP(t *testing.T) {
	for _, c := range []struct {
		in   string
		want bool
	}{
		{"10.1.2.3", true},
		{"10.255.255.255", true},
		{"11.0.0.1", false},
		{"172.16.0.1", true},
		{"172.31.255.255", true},
		{"172.32.0.1", false},
		{"192.168.0.1", true},
		{"192.169.0.1", false},
		{"127.0.0.1", true},
		{"8.8.8.8", false},
		{"not-an-ip", false},
		{"", false},
	} {
		if got := IsInnerIP(c.in); got != c.want {
			t.Fatalf("IsInnerIP(%q) = %v want %v", c.in, got, c.want)
		}
	}
}

// getTrustedClientIPByXFF 逐路（0xc3ab40）：
// ①尾元素 ∈ trustedProxies → (ParseIP(parts[0]), true)；
// ②尾元素 ∉ → bool=false（IP 仍按 parts[0] 解析返回——asm 双路返回形态）；
// ③parts[0] 不可解析且尾可信 → (nil, true)；
// ④空串 → (nil,false)。
// 无 trim 语义钉扎：逗号后带空格的尾元素（" 224.3.6.0"）≠ 表项，判不可信
// （0xc3ab40 memequal 直比、无 TrimSpace）。
func TestGetTrustedClientIPByXFF(t *testing.T) {
	ip, ok := getTrustedClientIPByXFF("9.9.9.9,224.3.6.0")
	if !ok {
		t.Fatal("trusted last part must yield true")
	}
	if ip == nil || ip.String() != "9.9.9.9" {
		t.Fatalf("trusted path must parse FIRST part, got %v", ip)
	}
	_, ok = getTrustedClientIPByXFF("9.9.9.9, 224.3.6.0")
	if ok {
		t.Fatal("spaced last part must NOT match trusted table (no-trim semantics)")
	}
	ip, ok = getTrustedClientIPByXFF("9.9.9.9,8.8.8.8")
	if ok {
		t.Fatal("untrusted last part must yield false")
	}
	if ip == nil || ip.String() != "9.9.9.9" {
		t.Fatalf("untrusted path still parses first part, got %v", ip)
	}
	ip, ok = getTrustedClientIPByXFF("junk,224.33.66.0")
	if !ok {
		t.Fatal("trusted last with junk first must yield true")
	}
	if ip != nil {
		t.Fatalf("junk first part must yield nil IP, got %v", ip)
	}
	_, ok = getTrustedClientIPByXFF("")
	if ok {
		t.Fatal("empty xff must yield false")
	}
}

// getRemoteIP 正向/错误路（0xc3a940）：RemoteAddr TrimSpace+SplitHostPort。
func TestGetRemoteIP(t *testing.T) {
	req := httptest.NewRequest("GET", "/", nil)
	req.RemoteAddr = "  192.168.1.7:54321  "
	if got := getRemoteIP(req); got == nil || got.String() != "192.168.1.7" {
		t.Fatalf("getRemoteIP = %v want 192.168.1.7", got)
	}
	req.RemoteAddr = "not-a-host-port"
	if got := getRemoteIP(req); got != nil {
		t.Fatalf("SplitHostPort err path must return nil, got %v", got)
	}
}

// GetClientIP 组合面（0xc3a8c0）：XFF 命中取首段；XFF 不可信回退 RemoteAddr；
// XFF 可信但首段不可解析 → 回退。
func TestGetClientIPComposition(t *testing.T) {
	build := func(xff, remote string) *http.Request {
		req := httptest.NewRequest("GET", "/", nil)
		req.RemoteAddr = remote
		if xff != "" {
			req.Header.Set("X-Forwarded-For", xff)
		}
		return req
	}
	if got := GetClientIP(build("9.9.9.9,224.3.6.0", "10.0.0.5:1111")); got != "9.9.9.9" {
		t.Fatalf("trusted XFF: got %q want 9.9.9.9", got)
	}
	if got := GetClientIP(build("9.9.9.9,8.8.8.8", "10.0.0.5:1111")); got != "10.0.0.5" {
		t.Fatalf("untrusted XFF falls back to RemoteAddr: got %q", got)
	}
	if got := GetClientIP(build("", "10.0.0.5:1111")); got != "10.0.0.5" {
		t.Fatalf("no XFF falls back: got %q", got)
	}
	if got := GetClientIP(build("junk,224.3.6.0", "10.0.0.5:1111")); got != "10.0.0.5" {
		t.Fatalf("trusted XFF with unparseable first part falls back: got %q", got)
	}
}
