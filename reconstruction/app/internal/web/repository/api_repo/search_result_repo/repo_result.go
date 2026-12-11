// Reconstruction of app/internal/web/repository/api_repo/search_result_repo — P07-B41
// 实施轮（B41 repos 残量收尾批，5 函数全量实现：getTimeout/getDomain/
// generateAuthorizationHeader/GetResult/trimHtml，asm-first R06，零占位零 Mock；Repo 接口/
// repo 载体/New 构造器已由 B40 前置面交付，本轮仅以本文件替换 repo_stub.go 中受控 panic
// 占位方法体，stub 文件其余字节零改动；search_result_entity 的 SearchResultRst 已交付，
// SearchResultOutput/Data/Response 三类型随批增补——见 entity 新文件）。
//
// 语义依据（五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd448c0, FUNC-0xd44680, FUNC-0xd456c0,
//	FUNC-0xd44540, FUNC-0xd44660/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getTimeout:36 / getDomain:48 /
// generateAuthorizationHeader:64 / GetResult:75 / trimHtml:130。
//
// ── 关键判定 ────────────────────────────────────────────────────────────────
//
//  1. §12 脱敏：generateAuthorizationHeader 的 accessKey（20B 静态字面量 @0x1103de0）与
//     secret（40B @0x111fe07，ELF 直读核对）按凭据红线脱敏——等长占位常量落码（长度/
//     存在性可测，值不可还原）。签名算法（RFC-style request-line：GET 行+date 头，
//     HMAC-SHA256(secret)，base64 StdEncoding，模板 88B @0x1137fd9 全量直读）如实落码。
//
//  2. getDomain 存根（FUNC-0xd44660）：恒返回空串（3 指令）；GetResult 以 domain=""
//     拼接 URL（0xd449a9 调用点）——相对路径事实如实保留。与 so_model_repo.getDomain
//     （FUNC-0xd4f380，三层回退）同名异实，各自独立登记。
//
//  3. 重复调用事实：intid.RequestIdString(c) 在 sid 非空分支被连续调用两次（0xd44ac7
//     试探 + 0xd44af2 取值，同参重复直证）——源码双调用形态如实保留，不折叠。
//
//  4. Onebox 覆盖判定：OneboxResults 非空且 [0].Type ∈ {"weather","poem_card"} 时结果集
//     换为 OneboxResults（0xd45218-0xd45250 立即数逐字节比较）；否则保持 OutputResults。
//     循环上限 30 条（0xd4558e CMP RDX,0x1e）。SearchResultOutput 112B 7×string
//     （duffcopy 0x4746de 实测）；错误路径返回非 nil 空切片（array=&runtime.zerobase，
//     0xd45115 LEA 0x2298dc0——make 源级等价形态）。
//
//  5. trimHtml（FUNC-0xd456c0）与 datasets_repo.trimHtml 5 正则管道逐段同构（模式串
//     同坐标复用 0x10fa43d 等），Compile err 未检验（0xd456f0 后 RBX 未查）——逐函数
//     独立登记，落 Compile+`_` 形态。
//
//  6. cancel 非 defer：三返回路径各自显式 CALL（0xd45156/0xd453eb/0xd455dd）；标志字节
//     [RSP+0x4f] 记录 ctx 是否已建。
//
// 依赖：app/internal/pkg/{config,httplib_filter,intid,log}、beego v2.1.6（DEP-003）、
// pkg/errors v0.9.1（DEP-039）、gin-core（DEP-082 类型面）。
//
// §12 注记：仅 ak/sk 两处占位（头注判 1）；无其他凭据/内网地址。
package search_result_repo

import (
	"context"
	"crypto/hmac"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"net/http"
	"net/textproto"
	"net/url"
	"regexp"
	"strings"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/search_result_repo/search_result_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
)

// searchAccessKey — GET /apis/qss/l1eng/aisearcher 签名 accessKey（真实 20B @0x1103de0
// 已脱敏，占位串保形 20 字节）。
const searchAccessKey = "REDACT_S12_0X1103DE0" // §12：真实 20B @0x1103de0 已脱敏

// searchSecretKey — 签名 secret（真实 40B @0x111fe07 已脱敏，占位串保形 40 字节）。
const searchSecretKey = "REDACTED_TOKEN_S12_0X111FE07____________" // §12：真实 40B @0x111fe07 已脱敏

// Reconstruction of FUNC-0xd44540 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:36。场景超时查询助手（52 指令，与 datasets/gpu 两包同构）：缺省 500
// （0xd445de/0xd44612 双写入点）；唯一调用方 GetResult 以字面量 "search_result"
// （0x10fb493/13）调用。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd44593 CALL config.GetCnf + 双 512B duffcopy（0xd445ad/0xd445d0）
	if err != nil {             // 0xd445d9 TEST RAX
		return 500 * time.Millisecond // 0xd445de MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd445e5 字段@192；0xd44604 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd44612 MOV ESI,0x1f4 缺省（0xd44617 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd4461b IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd44660 (P06-B41) — evidence: analysis.md (E2); R-state: R06
// repo_result.go:48。恒空串存根（3 指令 XOR/XOR/RET 0xd44660-0xd44664）；与 so_model_repo
// getDomain 同名异实（头注判 2）。
func getDomain() string {
	return "" // 0xd44660 XOR EAX,EAX；0xd44662 XOR EBX,EBX；0xd44664 RET
}

// Reconstruction of FUNC-0xd44680 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:64。RFC-style request-line 签名（46 指令）：fmt.Sprintf("GET %s HTTP/1.1\n
// date: %s", requestUri, headerDate)（模板 24B @0x1109044）→ hmac.New(sha256.New,
// []byte(secret)).Write(requestLine) → Sum(nil) → base64 StdEncoding EncodeToString →
// fmt.Sprintf(hmac username=..., algorithm="hmac-sha256", headers="request-line date",
// signature=...)（模板 88B @0x1137fd9）。itab 方法槽序 Write=fun[4]/Sum=fun[3] 与实参形状
// 互证（hash.Hash 字典序）。
func generateAuthorizationHeader(accessKey, secret, headerDate, requestUri string) string {
	requestLine := fmt.Sprintf("GET %s HTTP/1.1\ndate: %s", requestUri, headerDate) // 0xd4472f（模板 0x1109044/24B）
	h := hmac.New(sha256.New, []byte(secret))                                       // 0xd44765（sha256.New funcval 0x19c0350→0x543c60）
	h.Write([]byte(requestLine))                                                    // 0xd4479c CALL（itab fun[4]=Write）
	signature := base64.StdEncoding.EncodeToString(h.Sum(nil))                      // 0xd447b6 Sum（fun[3]）+ 0xd447cb（StdEncoding 全局 0x2261cc8）
	return fmt.Sprintf(`hmac username="%s", algorithm="hmac-sha256", headers="request-line date", signature="%s"`,
		accessKey, signature) // 0xd44842（模板 0x1137fd9/88B）
}

// Reconstruction of FUNC-0xd448c0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:75。AI 搜索结果客户端（~1100 指令）：X-Forwarded-For 取首 IP（0x10fcde3/15
// → strings.Split "," → [0]）→ GET domain+"/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&
// from=searcher&ai_c=30"（路径 68B @0x11346ae）+ "&oq=" + QueryEscape(word)；searchKeywords
// 非空追加 "&q="+Escape(Join("|"))；ip 非空追加 "&a="；sid 非空追加 "&sid="（双调用，头注判 3）
// → Date 头（RFC1123 GMT 布局 29B @0x110f349）+ Authorization 头（ak/sk §12 脱敏，头注判 1；
// requestUri 26B @0x110bb21）→ Retries=1/DefaultTransport/PrometheusBuilder（Api=68B 路径
// 含查询串、Module="search_result"）→ 错误码 Bytes 失败 10121（0x2789）/Unmarshal 失败 10122
// （0x278a）；Onebox 判定 + 30 条上限（头注判 4）；错误路径返回非 nil 空切片。
func (r *repo) GetResult(c gin_core.Context, word string, searchKeywords []string) ([]search_result_entity.SearchResultRst, error, int) {
	ips := c.Request().Header.Get("X-Forwarded-For") // 0xd44955 fun 槽 + 0xd44967 MIMEHeader.Get（键 0x10fcde3/15）
	ipArr := strings.Split(ips, ",")                 // 0xd44982 strings.genSplit（"," 1B）
	ip := ""
	if len(ipArr) > 0 { // 0xd4498a TEST RBX
		ip = ipArr[0] // 0xd4498c
	}
	domain := getDomain()        // 0xd449a9（恒空串，头注判 2）
	esc := url.QueryEscape(word) // 0xd449d3（net/url.escape encodeQueryComponent）
	searchUrl := domain + "/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&from=searcher&ai_c=30" + "&oq=" + esc
	// 0xd44a09 concatstring4（路径 0x11346ae/68 + "&oq=" 0x10eaa13/4）
	if len(searchKeywords) != 0 { // 0xd44a0e TEST
		searchUrl += "&q=" + url.QueryEscape(strings.Join(searchKeywords, "|")) // 0xd44a47 Join（"|" 1B）+ 0xd44a77 concat
	}
	if ip != "" { // 0xd44a7c TEST
		searchUrl += "&a=" + ip // 0xd44aa5 concat（"&a=" 0x10e9af0/3）
	}
	if sid := intid.RequestIdString(c); sid != "" { // 0xd44ac7 试探
		searchUrl += "&sid=" + intid.RequestIdString(c) // 0xd44af2 第二次 CALL（同参重复调用，头注判 3）+ 0xd44b18（"&sid=" 0x10ef2f5/5）
	}
	date := time.Now().Format("Mon, 02 Jan 2006 15:04:05 GMT")                         // 0xd44b2a + 0xd44baa（布局 29B @0x110f349）
	timeout := getTimeout("search_result")                                             // 0xd44bcb（0x10fb493/13）
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                  // 0xd44be1
	req := httplib.NewBeegoRequestWithCtx(ctx, searchUrl, "GET")                       // 0xd44c0d
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Date")] = []string{date} // 0xd44c38 + 0xd44cb2（键 0x10e9f27）
	authHeader := generateAuthorizationHeader(searchAccessKey, searchSecretKey, date, "/apis/qss/l1eng/aisearcher")
	// 0xd44cf4-0xd44d23（ak 0x1103de0/20 §12、sk 0x111fe07/40 §12、requestUri 0x110bb21/26）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{authHeader} // 0xd44d60 + 0xd44de0（键 0x10fabe4/13）
	req.Retries(1)                                                                                    // 0xd44e2b [+0x78]=1
	req.SetTransport(http.DefaultTransport)                                                           // 0xd44e33 iface 双字（全局 0x22426d0/8）
	builder := &httplib_filter.PrometheusBuilder{Api: "/apis/qss/l1eng/aisearcher?d=pc&src=zhinao_api&from=searcher&ai_c=30", Module: "search_result"}
	// 0xd44e75（Api 68B/Module 13B 直读）
	req.AddFilters(builder.FilterChain) // 0xd44f31 growslice + 0xd44f88 typedslicecopy
	res, err := req.Bytes()             // 0xd44fe8
	if err != nil {
		log.Error(c, "get search result api err", err.Error(), searchUrl)                                     // 0xd450ef（静态头 0x1af4920→25B）
		cancel()                                                                                              // 0xd45156 错误出口显式 CALL（头注判 6）
		return []search_result_entity.SearchResultRst{}, errors.Wrap(err, "get search result api err"), 10121 // 0xd45110 Wrap（25B @0x110a4e0）；非 nil 空切片（&zerobase 形态）；errno 0x2789
	}
	response := new(search_result_entity.SearchResultResponse) // 0xd451ae newobject（0xfcd220）
	if err := json.Unmarshal(res, response); err != nil {      // 0xd451e0（iface{*SearchResultResponse 0xf1e020}）
		log.Error(c, "unmarshal search result response err", err.Error(), string(res))                                   // 0xd45332（0x1af4930→36B）
		cancel()                                                                                                         // 0xd453eb
		return []search_result_entity.SearchResultRst{}, errors.Wrap(err, "unmarshal search result response err"), 10122 // 0xd453a5 Wrap（36B @0x111a3fc）；errno 0x278a
	}
	results := response.Data.OutputResults
	if len(response.Data.OneboxResults) > 0 { // 0xd451fa-0xd45204
		one := response.Data.OneboxResults[0]                 // elem0（Type @+0x60）
		if one.Type == "weather" || one.Type == "poem_card" { // 0xd45218-0xd45232 / 0xd4523a-0xd45250 立即数比较
			results = response.Data.OneboxResults // 0xd45270
		}
	}
	var rst []search_result_entity.SearchResultRst
	for i := 0; i < len(results); i++ { // 0xd4544c CMP/JGE
		out := results[i] // 0xd4548a duffcopy 112B（SearchResultOutput 7×string）
		rst = append(rst, search_result_entity.SearchResultRst{Url: out.Url, Content: trimHtml(out.Content)})
		// 0xd4549f Url@+0x00；0xd454af Content@+0x30 + 0xd454cc CALL trimHtml；0xd45516 growslice（32B elem）
		if len(rst) >= 30 {
			break
		} // 0xd4558e CMP RDX,0x1e；JL 循环
	}
	cancel() // 0xd455dd 成功路径显式 CALL
	return rst, nil, 0
}

// Reconstruction of FUNC-0xd456c0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:130。本地 HTML 清洗管道（~80 指令，5 正则链，与 datasets 包逐段同构但
// 独立登记）：小写 → 删 style → 删 script → 标签→空格 → 空白折叠 → TrimSpace。每次调用
// 重编译（0xd456f0/0xd45729/0xd45763/0xd45799/0xd457d7 五 CALL 同点坐标）；Compile err
// 未检验（头注判 5）——落 Compile+`_` 形态；模式 1/4 同坐标复用 0x10fa43d（编译器未合并，
// 报告观察项）。
func trimHtml(src string) string {
	// 0xd456f0（0x10fa43d/12，flags ECX=0xd4）→ ReplaceAllStringFunc（ToLower funcval 0x19c0a88→0x5130e0）
	re, _ := regexp.Compile(`\<[\S\s]+?\>`)
	s := re.ReplaceAllStringFunc(src, strings.ToLower)
	// 0xd45729（0x110a4ae/25）→ 空替换
	re, _ = regexp.Compile(`\<style[\S\s]+?\</style\>`)
	s = re.ReplaceAllString(s, "")
	// 0xd45763（0x110d13a/27）→ 空替换
	re, _ = regexp.Compile(`\<script[\S\s]+?\</script\>`)
	s = re.ReplaceAllString(s, "")
	// 0xd45799（与第 1 步同字面量 0x10fa43d 复用）→ " " 替换
	re, _ = regexp.Compile(`\<[\S\s]+?\>`)
	s = re.ReplaceAllString(s, " ")
	// 0xd457d7（0x10f29b6/6）→ " " 替换
	re, _ = regexp.Compile(`\s{2,}`)
	s = re.ReplaceAllString(s, " ")
	return strings.TrimSpace(s) // 0xd457f7
}
