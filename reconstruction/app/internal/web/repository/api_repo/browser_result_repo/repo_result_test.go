// Behavior tests for browser_result_repo (P07-B41 batch, 6/6 functions).
// 语义依据（五件套）：analysis/function_reports/FUNC-0xe42040, FUNC-0xe42160,
// FUNC-0xe42180, FUNC-0xe42b60, FUNC-0xe43460, FUNC-0xe435c0/analysis.md。
//
// 断言语义（E5 asm 证据）：
//   - getTimeout：TimeoutConfig 命中取映射值；未命中/GetCnf 出错缺省 1000ms
//     （本包独有缺省——0xe420de/0xe42112 MOV ESI,0x3e8，datasets/gpu 两包为 500）。
//   - getDomain：恒空串（3 指令 XOR/XOR/RET）。
//   - DecodeB64：返回长度=DecodedLen 预算值、Decode err 双弃（0xe4366b）——非 4 倍数输入
//     尾部零字节/非法字符不报错为二进制事实，正向与边界双断言。
//   - DoZlibUnCompress：zlib 流式解压往返；NewReaderDict err 忽略 → 非法流 nil 接口
//     panic（0xe43500 后无检验，asm 直证）——recover 断言该行为。
//   - trimHtml/GetResult 错误路径：getDomain 恒空 → 相对 URL 请求确定性失败
//     （unsupported protocol scheme，离线可复现）→ 10145/10109 + errors.Wrap 文案透传。
//     HTTP 成功路径需外部服务，不在离线测试面（如实披露）。
//
// useConfig 经 configs.GetConfig().ConfigExt.CnfFile 注入临时配置文件（config.GetCnf
// 生产读取链真跑，b35/b37/b39 先例同口径）。
//
// §12 注记：本文件不含凭据/内网地址。
package browser_result_repo

import (
	"bytes"
	"compress/zlib"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"app/configs"
)

func useConfig(t *testing.T, doc map[string]any) {
	t.Helper()
	b, err := json.Marshal(doc)
	if err != nil {
		t.Fatalf("marshal config: %v", err)
	}
	p := filepath.Join(t.TempDir(), "ext_cnf.json")
	if err := os.WriteFile(p, b, 0o600); err != nil {
		t.Fatalf("write config: %v", err)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = p
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

func useBrokenConfig(t *testing.T) {
	t.Helper()
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

// TestGetTimeout — 缺省 1000ms 三路（命中/未命中/GetCnf 出错）。
func TestGetTimeout(t *testing.T) {
	useConfig(t, map[string]any{"timeout_config": map[string]int{"browser_result": 1234, "other": 7}})
	if got := getTimeout("browser_result"); got != 1234*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want 1234ms", got)
	}
	if got := getTimeout("no_such_scene"); got != 1000*time.Millisecond {
		t.Fatalf("getTimeout(miss) = %v, want 1000ms（缺省 0x3e8，0xe420de）", got)
	}
	useBrokenConfig(t)
	if got := getTimeout("browser_result"); got != 1000*time.Millisecond {
		t.Fatalf("getTimeout(err) = %v, want 1000ms", got)
	}
}

// TestGetDomainEmpty — 恒空串存根（FUNC-0xe42160，3 指令）。
func TestGetDomainEmpty(t *testing.T) {
	if got := getDomain(nil); got != "" {
		t.Fatalf("getDomain() = %q, want empty", got)
	}
}

// TestDecodeB64 — 正常解码 + 预算长度语义（非 4 倍数 → 尾部零字节保留，err 双弃）。
func TestDecodeB64(t *testing.T) {
	if got := DecodeB64("YWJj"); got != "abc" {
		t.Fatalf("DecodeB64(full budget) = %q, want abc（4 字符预算 3=实际解码数）", got)
	}
	// 带填充 8 字符：预算 6 > 实际解码 4 → 尾部 2 个零字节（asm 预算语义，未决 1）
	if got := DecodeB64("YWJjZA=="); got != "abcd\x00\x00" {
		t.Fatalf("DecodeB64(padded) = %q, want abcd+2 zero bytes（DecodedLen 预算）", got)
	}
	// 3 字节输入：DecodedLen(3)=0（带填充路径 len/4*3）→ 返回空串（asm 预算语义，未决 1）
	if got := DecodeB64("YWI"); got != "" {
		t.Fatalf("DecodeB64(short) = %q, want empty（DecodedLen 预算 0）", got)
	}
	// 8 字节含非法字符：Decode err 弃、预算 n=6 → 尾部零字节保留（len==6 可证 err 未中止）
	got := DecodeB64("YWJjZA@=")
	if len(got) != 6 {
		t.Fatalf("DecodeB64(invalid) len = %d, want 6（预算长度，非法字符不报错）", len(got))
	}
	if got[:3] != "abc" {
		t.Fatalf("DecodeB64(invalid) prefix = %q, want abc", got[:3])
	}
}

// TestDoZlibUnCompress — zlib 往返 + 非法流 panic（err 忽略 → nil 接口，asm 直证）。
func TestDoZlibUnCompress(t *testing.T) {
	var buf bytes.Buffer
	w := zlib.NewWriter(&buf)
	if _, err := w.Write([]byte("hello mainblock")); err != nil {
		t.Fatalf("zlib write: %v", err)
	}
	w.Close()
	if got := string(DoZlibUnCompress(buf.Bytes())); got != "hello mainblock" {
		t.Fatalf("DoZlibUnCompress = %q, want hello mainblock", got)
	}
	defer func() {
		if r := recover(); r == nil {
			t.Fatalf("DoZlibUnCompress(invalid): expected panic（NewReaderDict err 忽略 → nil 接口）")
		}
	}()
	_ = DoZlibUnCompress([]byte("not a zlib stream"))
}

// TestTrimHtmlRelPathError — 相对 URL 确定性失败 → (\"\", wrapped, 10145)。
func TestTrimHtmlRelPathError(t *testing.T) {
	r := &repo{}
	_, err, code := r.GetResult(nil, "query-value")
	if code != 10109 || err == nil || !strings.Contains(err.Error(), "get browser result api err") {
		t.Fatalf("GetResult rel-path err = %v/%d, want wrapped 10109", err, code)
	}
	_, err, code = trimHtml(nil, "<p>x</p>", "http://u")
	if code != 10145 || err == nil || !strings.Contains(err.Error(), "get browser trim html api err") {
		t.Fatalf("trimHtml rel-path err = %v/%d, want wrapped 10145", err, code)
	}
}

// TestTrimParamTypeEq — TrimParam 可比较性（编译器 type:.eq GENERATED 随类型生成，
// FUNC-0xe436c0 语义由类型系统承载）。
func TestTrimParamTypeEq(t *testing.T) {
	a := TrimParam{Html: "h", Url: "u"}
	b := TrimParam{Html: "h", Url: "u"}
	if a != b {
		t.Fatalf("TrimParam eq broken")
	}
}
