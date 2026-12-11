// Reconstruction of app/internal/web/repository/api_repo/datasets_repo — P07-B41 实施轮
// （B41 repos 残量收尾批，5 函数全量实现：getTimeout/Search/BatchInsert/Crawl/trimHtml，
// asm-first R06，零占位零 Mock；Repo 接口/repo 载体/New 构造器已由 B40 前置面交付，
// 本轮仅以本文件替换 repo_stub.go 中三个受控 panic 占位方法体——占位移除即 §3.3「恢复
// 真实逻辑」要求，stub 文件其余字节零改动）。
//
// 语义依据（五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd26100, FUNC-0xd27080, FUNC-0xd27d80,
//	FUNC-0xd28620, FUNC-0xd25fe0/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getTimeout:49 / Search:61 / BatchInsert:109 / Crawl:153 /
// trimHtml:186。
//
// ── 关键判定 ────────────────────────────────────────────────────────────────
//
//  1. §12 脱敏：scene=="moderation"/"intent_rag_moderation" 两分支的硬编码 Bearer token
//     （32B 静态字面量 @0x1114145/@0x1114165，ELF 直读核对）按凭据红线脱敏——32 字节等长
//     占位常量落码（长度/存在性可测，值不可还原）。其余字面量（host/路径/场景串/错误文案/
//     测试环境固定 uid "2678692278"）全量 ELF 直读入源（内网 IP/host 沿 sensitive_word_repo
//     B35 先例原样保留，属内部配置信息非凭据）。
//
//  2. env.IsTest()：二进制为未导出全局 env.active 接口值 fun[0] 分派（0x2263160/8，
//     Search @0xd26262/BatchInsert @0xd27207）——沿 B35 受控命名先例落码为 env.IsTest()
//     调用（真实名待 P08 go-lego 恢复）。Search 的测试分支含死拼接（"_ = \"test\"+uidStr"
//     结果未消费，0xd262a0）+ 固定 uid 字面量；BatchInsert 为消费型拼接（0xd27240）——
//     两形态差异 asm 直证，源码逐函数如实保留。
//
//  3. uid 选择链：qid=FormatInt(AdmQidInt(c),10) → org=RealOrgIdInt(c) 非零则重取
//     FormatInt（编译器未缓存首调结果，0xd2622e/0xd271d5 重复调用直证）——源码逐点调用形态。
//
//  4. BatchInsert 差异面（与 Search 同构块的逐函数实测差异，头注不设家族概括）：
//     URL 为模板 + 两次 strings.Replace 填 id；无 X-Request-ID 头；无 Retries=1 写
//     （beego 默认，全函数无 [+0x78] 偏移写）；无成功 Info 日志；PrometheusBuilder.Api
//     硬编码 "/v1/datasets/search"（0x110285c，与本函数路径模板不符——ELF 直读如实记录，
//     源码原样观察项）；错误码 10147/10148（Search 为 10114/10115）。
//
//  5. Crawl：host 经编译器常量折叠恒取 apikb（0xd27e8e CMP ECX,ECX 恒真，死分支保留于
//     二进制）——源码落常量直取形态；仅 Content-Type 一头；请求体 CrawlParam{Timeout:
//     0x278d00,Source:"zhinao_api"}；成功返回 trimHtml(response.Content)（本地 5 正则
//     清洗管道，与 browser_result_repo.trimHtml 远程服务同名异实）。
//
//  6. 错误忽略点（asm 直证）：三方法 json.Marshal 的 err 均未检验（0xd26196/0xd2713a/
//     0xd27e4f 后无 TEST，Go 源以 `_` 接收）；trimHtml 的 5 处 regexp.Compile err 未检验
//     （常量 pattern 恒合法）。cancel 三出口显式 CALL 非 defer（0xd26ba8/0xd26df7/0xd26fa8 等）。
//
//  7. trimHtml 正则管道（FUNC-0xd28620）：每次调用重编译 5 正则（无包级缓存，5 处
//     regexp.compile 直呼直证）；flags 0xd4 以 ECX 传参（=syntax.Perl，与标准
//     regexp.Compile 等价）——源码落 regexp.Compile 等价形态。
//
// 依赖：app/internal/pkg/{config,httplib_filter,intid,log}、beego v2.1.6（DEP-003）、
// pkg/errors v0.9.1（DEP-039）、gin-core（DEP-082 类型面）、go-lego pkg/env（DEP-082）。
//
// §12 注记：仅两处 token 占位（头注判 1），无其他凭据。
package datasets_repo

import (
	"context"
	"encoding/json"
	"net/http"
	"net/textproto"
	"regexp"
	"strconv"
	"strings"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/datasets_repo/datasets_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env" // DEP-082（IsTest：env.active fun[0] 分派，头注判 2）
)

// datasetsModerationToken — Search/BatchInsert 共用的 scene=="moderation" Bearer 令牌
// （同一 32B 静态字面量 0x1114145，两函数 asm 装载坐标各证：0xd26302/0xd27297）。
// 真实值按 AGENTS §12 凭据红线脱敏，占位串保形 32 字节。
const datasetsModerationToken = "REDACTED_TOKEN_S12_0X1114145____" // §12：真实 32B @0x1114145 已脱敏

// datasetsIntentRagModerationToken — scene=="intent_rag_moderation" Bearer 令牌
// （32B @0x1114165，装载坐标 0xd2636a/0xd27303）。
const datasetsIntentRagModerationToken = "REDACTED_TOKEN_S12_0X1114165____" // §12：真实 32B @0x1114165 已脱敏

// Reconstruction of FUNC-0xd25fe0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:49。场景超时查询助手（52 指令）：config.GetCnf → TimeoutConfig（偏移 192，
// 0xf8c440）查 scene；缺省 500（0xd2607e/0xd260b2 MOV ESI,0x1f4）；毫秒转 Duration。
// 入边 3 全 DETERMINED（Search/BatchInsert/Crawl）。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd26033 CALL config.GetCnf + 双 512B duffcopy（0xd2604d/0xd26070）
	if err != nil {             // 0xd26079 TEST RAX；0xd2607c JZ
		return 500 * time.Millisecond // 0xd2607e MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd26085 字段@192；0xd260a4 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd260b2 MOV ESI,0x1f4 缺省（0xd260b7 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd260bb IMUL RAX,RSI,0xf4240
}

// uidToken — Search/BatchInsert 共用的 Bearer token 装配链（uid 三态 + IsTest + scene
// token 覆盖；两函数 asm 同构块，差异仅 IsTest 分支消费形态——头注判 2，见各自调用点）。
func datasetsBearerToken(c gin_core.Context, scene string, consumeTestConcat bool) string {
	uidStr := strconv.FormatInt(int64(intid.AdmQidInt(c)), 10) // 0xd261d9/0xd27180 + FormatInt
	if org := intid.RealOrgIdInt(c); org != 0 {                // 0xd26205/0xd271ac TEST RAX
		uidStr = strconv.FormatInt(int64(org), 10) // 0xd2622e 重复调用 + 0xd26238 FormatInt（编译器未缓存首调，头注判 3）
	}
	if env.IsTest() { // 0xd26262/0xd27207 env.active fun[0] 分派（头注判 2）
		if consumeTestConcat { // BatchInsert 形态：拼接结果被消费（0xd27240）
			uidStr = "test" + uidStr
		} else { // Search 形态：死拼接（0xd262a0 结果即被覆盖）+ 固定 uid 字面量（0xd262a5/0xd262aa，0x10f8290/10）
			_ = "test" + uidStr
			uidStr = "2678692278"
		}
	}
	token := "user-" + uidStr // 0xd262cb/0xd27260 concatstring2（"user-" 0x10ef2e6/5）
	switch scene {            // 0xd262d8/0xd2726d 长度+立即数比较链
	case "moderation":
		token = datasetsModerationToken // 0xd26302/0xd27297（0x1114145/32 §12 脱敏）
	case "intent_rag_moderation":
		token = datasetsIntentRagModerationToken // 0xd2636a/0xd27303（0x1114165/32 §12 脱敏）
	}
	return token
}

// datasetsHost — scene 三态 host 选择（Search/BatchInsert 同构块，字面量坐标逐项一致：
// 0x110baed 26B / 0x1112a90 31B / concatstring3 0x10f3ba8+scene+0x10fc2d9）。
func datasetsHost(scene string) string {
	if scene == "apikb" || scene == "" { // 0xd263a7/0xd27340 len==5 dword+byte 比较 + 空串并入
		return "http://apikb.rag.qihoo.net" // 0xd263ca/0xd2735e（0x110baed/26）
	}
	if scene == "moderation" || scene == "intent_rag_moderation" { // 0xd263d6/0xd2736a 复判
		return "http://moderation.rag.qihoo.net" // 0xd26433/0xd273c9（0x1112a90/31）
	}
	return "http://" + scene + ".rag.qihoo.net" // 0xd26460/0xd273f3 concatstring3（0x10f3ba8/0x10fc2d9）
}

// Reconstruction of FUNC-0xd26100 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:61。数据集检索客户端（~700 指令）：POST host+"/v1/datasets/search"
// （0x110285c/19），三头（Content-Type/Authorization Bearer/X-Request-ID）；timeout 场景=
// "datasets_search"+scene 拼接（0x10fd3ec/15，0xd264cf）；Module 同串。Marshal err 未检验
// （0xd26196）；错误码 Bytes 失败 10114（0x2782）/Unmarshal 失败 10115（0x2783）；成功路径
// Records 为空时补 Info 日志（0xd26d05 len==0 检查，"datasets search response empty " 31B
// 含尾空格）；cancel 三出口显式 CALL。PrometheusBuilder.Api=路径常量（0xd268a3）。
func (r *repo) Search(c gin_core.Context, params datasets_entity.SearchParam, scene string) (datasets_entity.SearchResponse, error, int) {
	paramsJson, _ := json.Marshal(params)                             // 0xd26191 Marshal；err 未检验（头注判 6）
	response := new(datasets_entity.SearchResponse)                   // 0xd261b5 newobject（SearchResponse 24B，0xfc7aa0）
	token := datasetsBearerToken(c, scene, false)                     // 0xd261d9-0xd262cb uid/token 链（头注判 2/3）
	host := datasetsHost(scene)                                       // 0xd263a7-0xd26460 三态
	searchUrl := host + "/v1/datasets/search"                         // 0xd26499 concat（0x110285c/19）
	module := "datasets_search" + scene                               // 0xd264cf concat（0x10fd3ec/15）
	timeout := getTimeout(module)                                     // 0xd264d4
	ctx, cancel := context.WithTimeout(context.Background(), timeout) // 0xd264ea
	req := httplib.NewBeegoRequestWithCtx(ctx, searchUrl, "POST")     // 0xd26516
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}
	// 0xd26541 Canonical（0x10f9b9d/12）；值 0x10fe188/16
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{"Bearer " + token}
	// 0xd26600 concat（"Bearer " 0x10f3cdc）+ 0xd26637 Canonical（0x10fabe4/13）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("X-Request-ID")] = []string{intid.RequestIdString(c)}
	// 0xd26700 CALL RequestIdString + 0xd26737 Canonical（0x10f9d7d/12）
	req.Body(paramsJson)                                                                                        // 0xd26820
	req.Retries(1)                                                                                              // 0xd26826 [+0x78]=1
	req.SetTransport(http.DefaultTransport)                                                                     // 0xd2682e iface 双字
	builder := &httplib_filter.PrometheusBuilder{Api: "/v1/datasets/search", Module: "datasets_search" + scene} // 0xd26896/0xd268d3
	req.AddFilters(builder.FilterChain)                                                                         // 0xd26968 growslice + 0xd269c0 typedslicecopy
	res, err := req.Bytes()                                                                                     // 0xd26a22
	if err != nil {
		log.Error(c, "datasets search api err", err.Error(), string(paramsJson)) // 0xd26b2e 3 参（gostr 0x1af4710/23B）
		cancel()                                                                 // 错误出口显式 CALL（非 defer——头注判 6）
		return *response, errors.Wrap(err, "datasets search api err"), 10114     // 0xd26b4f Wrap（msg 23B @0x1107bb7）；errno 0x2782
	}
	log.NewLogger(c).Info("datasets search response ", string(paramsJson), string(res)) // 0xd26c03 NewLogger + 0xd26cc9 zap.Info（elem0 0x1af4720/25B 含尾空格）
	if err := json.Unmarshal(res, response); err != nil {                               // 0xd26cef（iface{*SearchResponse 0xf16fa0}）
		log.Error(c, "unmarshal datasets search response err", err.Error(), string(res))    // 0xd26f2e（gostr 0x1af4730/38B）
		cancel()                                                                            // 错误出口显式 CALL（非 defer——头注判 6）
		return *response, errors.Wrap(err, "unmarshal datasets search response err"), 10115 // 0xd26f4f Wrap（msg 38B @0x111d278）；errno 0x2783
	}
	if len(response.Records) == 0 { // 0xd26d05 CMP [response+8],0
		log.NewLogger(c).Info("datasets search response empty ", string(res)) // 0xd26da5（elem0 0x1af4740/31B 含尾空格）
	}
	cancel()                 // 0xd26df7 成功路径显式
	return *response, nil, 0 // 0xd26db2 三字拷贝；errno 0 @0xd26dde
}

// Reconstruction of FUNC-0xd27080 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:109。批量插入客户端：URL=host+模板（0x112f666/58B）后两次 strings.Replace
// 填 datasetId/documentId（n=-1 全替换，0xd27449/0xd27472）；两请求头（无 X-Request-ID）；
// 无 Retries=1 写；timeout 场景固定 "datasets_batch_insert"（0x110518e/21）；Module 同串；
// PrometheusBuilder.Api 硬编码 "/v1/datasets/search"（0xd2774b——头注判 4 观察项）；错误码
// 10147（0x27a3）/10148（0x27a4）；无成功日志、无空 Segments 日志；cancel 三出口显式。
func (r *repo) BatchInsert(c gin_core.Context, datasetId string, documentId string, params datasets_entity.BatchInsertParam, scene string) (datasets_entity.BatchInsertResponse, error, int) {
	paramsJson, _ := json.Marshal(params)                                            // 0xd2713a Marshal；err 未检验（头注判 6）
	response := new(datasets_entity.BatchInsertResponse)                             // 0xd27158 newobject（24B，0xfc79a0）
	token := datasetsBearerToken(c, scene, true)                                     // 0xd27180-0xd27260（IsTest 消费型拼接，头注判 2）
	host := datasetsHost(scene)                                                      // 0xd27340-0xd273f3 三态
	insertUrl := host + "/v1/datasets/{dataset_id}/documents/{document_id}/segments" // 0xd27420 concat（模板 0x112f666/58B）
	insertUrl = strings.Replace(insertUrl, "{dataset_id}", datasetId, -1)            // 0xd27449（old 0x10fa431/12；n=-1）
	insertUrl = strings.Replace(insertUrl, "{document_id}", documentId, -1)          // 0xd27472（old 0x10fb45f/13）
	timeout := getTimeout("datasets_batch_insert")                                   // 0xd27493（固定场景 0x110518e/21）
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                // 0xd274a9
	req := httplib.NewBeegoRequestWithCtx(ctx, insertUrl, "POST")                    // 0xd274d8
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}
	// 0xd27503；值 0x10fe188/16
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{"Bearer " + token}
	// 0xd275c0 + 0xd275f7（无 X-Request-ID 头——头注判 4）
	req.Body(paramsJson)                                                                                      // 0xd276d9
	req.SetTransport(http.DefaultTransport)                                                                   // 0xd276de iface 双字（无 Retries 写——头注判 4）
	builder := &httplib_filter.PrometheusBuilder{Api: "/v1/datasets/search", Module: "datasets_batch_insert"} // 0xd2774b Api 硬编码 0x110285c（观察项）
	req.AddFilters(builder.FilterChain)                                                                       // 0xd277e4 + 0xd27840
	res, err := req.Bytes()                                                                                   // 0xd278a2
	if err != nil {
		log.Error(c, "datasets batch insert api err", err.Error(), string(paramsJson)) // 0xd279ae（gostr 0x1af4750/29B）
		cancel()                                                                       // 错误出口显式 CALL（非 defer——头注判 6）
		return *response, errors.Wrap(err, "datasets batch insert api err"), 10147     // 0xd279cf Wrap（msg 29B @0x110ff4b）；errno 0x27a3
	}
	if err := json.Unmarshal(res, response); err != nil { // 0xd27a80
		log.Error(c, "unmarshal datasets batch insert response err", err.Error(), string(res))    // 0xd27b8e（gostr 0x1af4760/44B）
		cancel()                                                                                  // 错误出口显式 CALL（非 defer——头注判 6）
		return *response, errors.Wrap(err, "unmarshal datasets batch insert response err"), 10148 // 0xd27baf Wrap（msg 44B @0x1124500）；errno 0x27a4
	}
	cancel()                 // 0xd27c8e 成功路径显式
	return *response, nil, 0 // errno 0
}

// Reconstruction of FUNC-0xd27d80 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:153。网页抓取客户端：host 恒取 apikb（编译器常量折叠，头注判 5）；
// POST "/v1/urls/upload"（0x10fd3fb/15）；单请求头；请求体 CrawlParam{Url,Timeout:0x278d00,
// Source:"zhinao_api"}（0x278d00=2591488 @0xd27e0a，单位语义二进制不可判）；timeout 场景/
// Module 均固定 "browser_result"（0x10fc2e7/14，与 Search 的 scene 拼接不同）；成功返回
// trimHtml(response.Content)（response.Name 解析后未消费）；错误码 10109（0x277d）/
// 10138（0x279a）。
func (r *repo) Crawl(c gin_core.Context, url string) (string, error, int) {
	param := datasets_entity.CrawlParam{ // 0xd27dfa-0xd27e25 栈上装配（CrawlParam 40B，0x100fca0）
		Url:     url,          // 0xd27dfa/0xd27e02
		Timeout: 0x278d00,     // 0xd27e0a（2591488，源级常量）
		Source:  "zhinao_api", // 0xd27e16（0x10f829a/10）
	}
	paramsJson, _ := json.Marshal(param)                              // 0xd27e4f Marshal；err 未检验（头注判 6）
	response := new(datasets_entity.CrawlResponse)                    // 0xd27e6d newobject（32B，0xfeed80）
	host := "http://apikb.rag.qihoo.net"                              // 0xd27e8e 常量折叠恒真（CMP ECX,ECX）→ 0x110baed/26（死分支保留于二进制，头注判 5）
	crawlUrl := host + "/v1/urls/upload"                              // 0xd27ef0 concat（0x10fd3fb/15）
	timeout := getTimeout("browser_result")                           // 0xd27f0e（固定场景 0x10fc2e7/14）
	ctx, cancel := context.WithTimeout(context.Background(), timeout) // 0xd27f24
	req := httplib.NewBeegoRequestWithCtx(ctx, crawlUrl, "POST")      // 0xd27f50
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}
	// 0xd27f80；值 0x10fe188/16（仅此一头）
	req.Body(paramsJson)                                                                           // 0xd28043
	req.Retries(1)                                                                                 // 0xd28049 [+0x78]=1
	req.SetTransport(http.DefaultTransport)                                                        // 0xd2806c iface 双字
	builder := &httplib_filter.PrometheusBuilder{Api: "/v1/urls/upload", Module: "browser_result"} // 0xd280a0（Module 固定常量）
	req.AddFilters(builder.FilterChain)                                                            // 0xd28160 + 0xd281ae
	res, err := req.Bytes()                                                                        // 0xd28208
	if err != nil {
		log.Error(c, "browser crawl api err", err.Error(), string(paramsJson)) // 0xd28305（gostr 0x1af4770/21B）
		cancel()                                                               // 错误出口显式 CALL（非 defer——头注判 6）
		return "", errors.Wrap(err, "browser crawl api err"), 10109            // 0xd28323 Wrap（msg 21B @0x11051a3）；errno 0x277d
	}
	if err := json.Unmarshal(res, response); err != nil { // 0xd283a7
		log.Error(c, "unmarshal browser crawl response err", err.Error(), string(res)) // 0xd284a5（gostr 0x1af4780/36B）
		cancel()                                                                       // 错误出口显式 CALL（非 defer——头注判 6）
		return "", errors.Wrap(err, "unmarshal browser crawl response err"), 10138     // 0xd284c3 Wrap（msg 36B @0x111a3d8）；errno 0x279a
	}
	content := trimHtml(response.Content) // 0xd28540（Name 字段未消费）
	cancel()                              // 0xd28577 成功路径显式
	return content, nil, 0
}

// Reconstruction of FUNC-0xd28620 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:186。本地 HTML 清洗管道（81 指令，5 正则链）：标签内文本转小写 → 删 style 块 →
// 删 script 块 → 剩余标签替换为空格 → 连续空白折叠为单空格 → TrimSpace。每次调用重编译 5 正则
// （无包级缓存，0xd28650/0xd28689/0xd286c3/0xd286f9/0xd28737 直呼直证——源码逐点 Compile
// 形态如实保留，不提升为包级 var）；flags 0xd4=syntax.Perl（与 regexp.Compile 等价）；
// Compile err 未检验（常量 pattern 恒合法，头注判 6）。第 1/4 正则共用同一字面量坐标
// 0x10fa43d（代码重复编译，编译器未合并——报告观察项如实保留）。
func trimHtml(src string) string {
	// 0xd28650（0x10fa43d/12）→ ReplaceAllStringFunc（ToLower funcval 0x19c0a88→0x5130e0）；
	// Compile err 以 `_` 接收（asm 直证无检验——头注判 6；不用 MustCompile：asm 无 panic-on-err 分支）
	re, _ := regexp.Compile(`\<[\S\s]+?\>`)
	s := re.ReplaceAllStringFunc(src, strings.ToLower)
	// 0xd28689（0x110a4ae/25）→ 空替换
	re, _ = regexp.Compile(`\<style[\S\s]+?\</style\>`)
	s = re.ReplaceAllString(s, "")
	// 0xd286c3（0x110d13a/27）→ 空替换
	re, _ = regexp.Compile(`\<script[\S\s]+?\</script\>`)
	s = re.ReplaceAllString(s, "")
	// 0xd286f9（与第 1 步同一字面量坐标 0x10fa43d 复用）→ " " 替换
	re, _ = regexp.Compile(`\<[\S\s]+?\>`)
	s = re.ReplaceAllString(s, " ")
	// 0xd28737（0x10f29b6/6）→ " " 替换
	re, _ = regexp.Compile(`\s{2,}`)
	s = re.ReplaceAllString(s, " ")
	return strings.TrimSpace(s) // 0xd28757
}
