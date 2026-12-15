// Package iptools — MOD-040 波1（S-20261215-003）asm-first 重建。包名
// iptools = 受控命名（目录 ip-tools 非合法标识符，二进制符号仅存路径，
// 包名无痕迹可回收，如实披露）。DWARF decl 行：GetClientIP@22 /
// getRemoteIP@34 / IsInnerIP@48 / getTrustedClientIPByXFF@64 / validIP@83。
// trustedProxies/innerIpCidr = ELF 全局 0x22470e0/0x2247100 切片逐元素亲读。
package iptools

import (
	"net"
	"net/http"
	"strings"
)

// trustedProxies — 0x22470e0：len=2 cap=2 ["224.3.6.0","224.33.66.0"]。
var trustedProxies = []string{"224.3.6.0", "224.33.66.0"}

// innerIpCidr — 0x2247100：len=4 ["10.0.0.0/8","172.16.0.0/12",
// "192.168.0.0/16","127.0.0.0/8"]。
var innerIpCidr = []string{
	"10.0.0.0/8",
	"172.16.0.0/12",
	"192.168.0.0/16",
	"127.0.0.0/8",
}

// GetClientIP — 0xc3a8c0：Header.Get("X-Forwarded-For")（0x38=Header 字段；
// 键 0x10fcde3 15B 亲读）→ getTrustedClientIPByXFF → ok&&ip!=nil 双检
// （test dil + test rax）→ String()；否则 getRemoteIP(req).String()。
// 消费锚点：gin-core.New.func2（0xd11320 CALL）。
func GetClientIP(req *http.Request) string {
	ip, ok := getTrustedClientIPByXFF(req.Header.Get("X-Forwarded-For"))
	if ok && ip != nil {
		return ip.String()
	}
	return getRemoteIP(req).String()
}

// getTrustedClientIPByXFF — 0xc3ab40 逐段：genSplit(0x1aed9f8 1B ",") →
// 空切片早退 → 尾元素与 trustedProxies 逐项 len+memequal（命中 break，
// 索引<len 即信任位）→ ParseIP(parts[0]) 无条件执行 → 返回（IP, 信任位）——
// 未信任路径 IP 可非nil 但 bool=false（asm 双路返回寄存器形态直证）。
func getTrustedClientIPByXFF(xff string) (net.IP, bool) {
	parts := strings.Split(xff, ",")
	if len(parts) == 0 {
		return nil, false
	}
	last := parts[len(parts)-1]
	trusted := false
	for i := range trustedProxies {
		if trustedProxies[i] == last {
			trusted = true
			break
		}
	}
	return net.ParseIP(parts[0]), trusted
}

// getRemoteIP — 0xc3a940：RemoteAddr(0xb0/0xb8) → TrimSpace →
// SplitHostPort（err 即 nil IP 早退）→ ParseIP（parseIP 直调=ParseIP 内联
// 展开形态）。
func getRemoteIP(req *http.Request) net.IP {
	host, _, err := net.SplitHostPort(strings.TrimSpace(req.RemoteAddr))
	if err != nil {
		return nil
	}
	return net.ParseIP(host)
}

// IsInnerIP — 0xc3aa20：validIP 早退 → innerIpCidr 循环 ParseCIDR（err
// 丢弃——asm 无检查；ipNet 仅在 cidr 非法时为 nil，表为包内常量静态安全，
// 如实披露）→ ParseIP(ipStr) → Contains 命中即 true。
func IsInnerIP(ipStr string) bool {
	if !validIP(ipStr) {
		return false
	}
	for _, cidr := range innerIpCidr {
		_, ipNet, _ := net.ParseCIDR(cidr)
		ip := net.ParseIP(ipStr)
		if ipNet.Contains(ip) {
			return true
		}
	}
	return false
}

// validIP — 0xc3ace0：ParseIP 内联形态（parseIP 直调 + ok 位），判非nil。
func validIP(s string) bool {
	return net.ParseIP(s) != nil
}
