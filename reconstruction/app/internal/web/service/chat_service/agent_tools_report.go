// Reconstruction of app/internal/web/service/chat_service — agent_tools_report.go
// — MOD-033（P07-B40 实施轮，94 函数波次第一波：FUNC-0xdf4ac0）。
//
// 语义依据（P06-B13 五件套）：
//
//	analysis/function_reports/FUNC-0xdf4ac0/{analysis.md,disassembly.asm,metadata.json,
//	evidence.json,pseudocode_ghidra.c}
//
// 源位 = DWARF decl_file agent_tools_report.go、decl_line 15。唯一 DB 入边 Completions
// @0xdf5716（tools kafka 上报的 URL 参数——agentToolsReportPayload.PlatformURL 消费，
// goresym Types VA 0xfee6a0）。
//
// §12 注记：本文件不含凭据/内网地址；scheme/host 常量 ELF 直读坐标见注记。
package chat_service

import (
	"net"
	nethttp "net/http" // 别名 = DWARF 原型面 *nethttp.Request（Ghidra net/http 消歧义形态）
	"strings"
)

// Reconstruction of FUNC-0xdf4ac0 (P06-B13) — evidence: analysis.md (E2/E5); R-state: R06
// agent_tools_report.go:15。平台回址构造（100 指令）：req nil → ""；TLS 或
// X-Forwarded-Proto（17B @0x10ffc1b，EqualFold "https" 5B @0x10eb114）判 https，否则
// "http"（4B @0x10e9f2b）；SplitHostPort(RemoteAddr) 任一空/错返 ""；IPv6 host 含 ":"
// 加方括号（"[" 1B @0x1aedc68 / "]:" 2B @0x10e8e3f）→ scheme+"://"+hostport
// （"://" 3B @0x10e937f）。
func buildPlatformURL(req *nethttp.Request) string {
	if req == nil { // 0xdf4ae0 TEST RAX
		return "" // 0xdf4c7b
	}
	scheme := "http"                                                                       // 4B @0x10e9f2b
	if req.TLS != nil || strings.EqualFold(req.Header.Get("X-Forwarded-Proto"), "https") { // TLS@+0xd0 判 0xdf4ae9；MIMEHeader.Get 0x73ebc0 @0xdf4b0e；EqualFold 0x514f80 @0xdf4b20
		scheme = "https" // 0xdf4b31（5B @0x10eb114）
	}
	host, port, err := net.SplitHostPort(req.RemoteAddr) // 0xdf4b71 CALL 0x571620（RemoteAddr@+0xb0/+0xb8）
	if err != nil || host == "" || port == "" {          // 0xdf4b76-0xdf4b88 三判（RSI=err/RBX=host.len/RDI=port.len）
		return "" // 0xdf4b8a
	}
	var hostport string
	if strings.IndexByte(host, ':') < 0 { // 0x407c80 IndexByteString @0xdf4bc0；CMP len 0xdf4bd2 JL
		hostport = host + ":" + port // concatstring3 0x459520 @0xdf4c47（":" 1B @0x1aedc30）
	} else {
		hostport = "[" + host + "]:" + port // concatstring4 0x4595e0 @0xdf4c15（"[" 1B @0x1aedc68 / "]:" 2B @0x10e8e3f）
	}
	return scheme + "://" + hostport // concatstring3 @0xdf4c6d（"://" 3B @0x10e937f）
}
