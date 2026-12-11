// Reconstruction of app/internal/web/repository/api_repo/location_info_repo
// （P07-B41 实施轮：2 业务函数 R06 全实现 + Repo 接口/repo 载体包骨架 + location_info_entity
// 类型包 2 类型；全新包，此前无前置面）。
//
// 语义依据（P06 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xe438c0, FUNC-0xe438e0, FUNC-0xe43a00/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getDomain:23 / getTimeout:39 / GetResult:51。
//
// ── 关键判定（报告逐条落实+独立复核，非模板转抄）─────────────────────────────────────
//
//  1. getDomain 恒空串助手（FUNC-0xe438c0，3 指令全量）：XOR EAX,EAX/XOR EBX,EBX/RET——
//     与 openai_tokenize 版逐指令同构但语义后果不同：本包 GetResult 无 fallback 分支
//     （asm 全文零 fallback 装载），URL 恒为无 host 路径形态。P07 按原样恢复恒空函数，
//     勿与 openai_tokenize 版"合并优化"（FUNC-0xe438c0 报告明示）。
//
//  2. getTimeout 场景超时助手（FUNC-0xe438e0，52 指令，B19 FUNC-0xd1dd20 四方同构第五例）：
//     GetCnf→偏移 192（0xC0）TimeoutConfig map[string]int 查 scene→缺省 0x1f4=500ms
//     （0xe4397e/0xe439b2 双落点）→ IMUL 0xf4240 毫秒→纳秒。调用方 scene="location_info"
//     （13B @0x10fb486）。
//
//  3. GetResult（FUNC-0xe43a00，323 指令）逐项判定（本包 asm 独立复核）：IP 归属地 GET——
//     getDomain（恒 ""）→ url.QueryEscape（escape(arg,6)=encodeQueryComponent 形态
//     @0xe43a91）→ concatstring4 四段拼接（domain + "/ipquery/?source=default" + "&ip=" +
//     esc；24B 路径 @0x110902c）→ getTimeout("location_info") → WithTimeout →
//     NewBeegoRequestWithCtx(ctx, url, "GET") → Retries=1（0xe43b32 [req+0x78]=1——本组
//     repo 中唯一启用 beego 重试者）→ Transport=http.DefaultTransport（0xe43b48）→
//     PrometheusBuilder{Api: "/ipquery/?source=default"（24B 路径串，非全 URL——与
//     openai_tokenize pb.Api=api 分叉）, Module: "location_info"} 过滤链 → Bytes err→
//     log.Error 三参 + Wrap + 10121（0x2789 @0xe43e36）→ Unmarshal
//     LocationResultResponse err→log.Error 三参 + Wrap + 10122（0x278a @0xe4400a）→
//     成功 Data.Province+Data.City concatstring2（0xe4406e）返回 (拼接串,nil,0)。
//     errno：0x2789=10121/0x278a=10122（asm 立即数亲手换算）。
//
//  4. Repo/repo/New 面：goresym Types——location_info_repo.Repo Interface（GetResult+i()）/
//     repo Struct（单字段 cache cache.Repo）/ location_info_entity.LocationResultResponse
//     （Errno/Ip/Data）/ LocationInfoData（Country/City/Province）全量直证（json tag 同源）。
//
//  5. §12 注记：本文件不含凭据/内网地址字面量。"/ipquery/?source=default" 为相对路径
//     业务字面量 ELF 直读入源；无 host URL 的可达性属 P10 材质（FUNC-0xe43a00 报告未决 1）。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、
// app/internal/web/repository/api_repo/location_info_repo/location_info_entity、
// beego v2.1.6 client/httplib（DEP-003）、pkg/errors v0.9.1（DEP-039）、net/http、net/url、
// gin-core（DEP-082 类型面）、go-lego prometheus（经 httplib_filter.PrometheusBuilder.FilterChain）。
package location_info_repo

import (
	"context"
	"encoding/json"
	"net/http"
	"net/url"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6（NewBeegoRequestWithCtx 0xd08240/Bytes 0xd0a560）
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（Wrap 0xa57240 @0xe43e18/0xe43fec）

	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter" // PrometheusBuilder{Api,Module}（newobject 0xff3100 @0xe43ba2）+FilterChain 方法值（0xd257c0/闭包 0xfd9fe0）
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/location_info_repo/location_info_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
)

// Repo — IP 归属地查询仓储接口（goresym Types：Interface GetResult+i()）。
type Repo interface {
	GetResult(c gin_core.Context, ip string) (string, error, int)
	i()
}

// repo — Repo 唯一实现载体（goresym Types：单字段 cache cache.Repo）。cache 字段消费点
// 不在 3 函数报告面（与 so_model 判 2 同形），如实保留不编造消费。
type repo struct {
	cache cache.Repo
}

func (r *repo) i() {}

// var _ Repo — 编译期断言：方法集全覆盖。
var _ Repo = (*repo)(nil)

// repo_result.go:23 — Repo 装配构造器（goresym Types 面；chat_service.New 装配点消费）。
func New(cache cache.Repo) Repo {
	return &repo{cache: cache}
}

// Reconstruction of FUNC-0xe438c0 (P06) — evidence: analysis.md (E1/E2/E3); R-state: R06
// repo_result.go:23。恒空串助手（3 指令全量：0xe438c0 XOR EAX,EAX/0xe438c2 XOR EBX,EBX/
// 0xe438c4 RET）；无 fallback 语义后果见头注判 1。
func getDomain() string {
	return ""
}

// Reconstruction of FUNC-0xe438e0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:39。场景超时助手（52 指令，B19 同构第五例；头注判 2）：缺省 500ms。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xe4392a CALL duffzero(512B)；0xe43933 CALL GetCnf；双副本 duffcopy 0xe4393c-0xe43970
	if err != nil {             // 0xe43979 TEST RAX,RAX
		return 500 * time.Millisecond // 0xe4397e MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xe43985 偏移 192（0xC0）；0xe4398d LEA RAX,[0xf8c440]（map[string]int）；0xe439a4 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xe439b2 MOV ESI,0x1f4 缺省（0xe439b7 CMOVNZ 命中取映射值）
	}
	return time.Duration(ms) * time.Millisecond // 0xe439bb IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xe43a00 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:51。IP 归属地查询 GET（323 指令；头注判 3）：Retries=1 为本组唯一；
// pb.Api=路径串非全 URL；错误码 10121/10122；成功返回 Province+City 拼接。
func (r *repo) GetResult(c gin_core.Context, ip string) (string, error, int) {
	domain := getDomain()                                                                             // 0xe43a67 CALL 0xe438c0（恒 ""，头注判 1）
	escIP := url.QueryEscape(ip)                                                                      // 0xe43a91 CALL escape（encodeQueryComponent 形态）
	locationInfoUrl := domain + "/ipquery/?source=default" + "&ip=" + escIP                           // 0xe43ac7 concatstring4（"/ipquery/?source=default" 24B @0x110902c）——无 fallback 分支（asm 全文零 fallback，头注判 1）
	timeout := getTimeout("location_info")                                                            // 0xe43ad9 LEA RAX,[0x10fb486]（13B）+ 0xe43ae5 CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                 // 0xe43b00 CALL 0x53ea60
	req := httplib.NewBeegoRequestWithCtx(ctx, locationInfoUrl, "GET")                                // 0xe43b2c CALL 0xd08240（"GET"）
	req.Retries(1)                                                                                    // 0xe43b32 MOV qword [RAX+0x78],0x1（setting.Retries@+0x78）
	req.SetTransport(http.DefaultTransport)                                                           // 0xe43b48 [RAX+0x58]/[RAX+0x60] iface 双字
	pb := &httplib_filter.PrometheusBuilder{Api: "/ipquery/?source=default", Module: "location_info"} // 0xe43b84/0xe43ba2 newobject（{F=0xd257c0,R=pb} 闭包 0xfd9fe0）；pb.Api=24B 路径串（判 3）
	req.AddFilters(pb.FilterChain)                                                                    // 0xe43c41 growslice + 0xe43c95 typedslicecopy
	res, err := req.Bytes()                                                                           // 0xe43cf2 CALL 0xd0a560
	if err != nil {                                                                                   // 0xe43dxx TEST
		log.Error(c, "get location result api err:", err.Error(), locationInfoUrl) // 0xe43dfa 三参（tag 0x110d155 26B）
		cancel()
		return "", errors.Wrap(err, "get location result api err"), 10121 // 0xe43e18 Wrap（27B msg）；0xe43e36 MOV ...,0x2789
	}
	response := &location_info_entity.LocationResultResponse{} // 0xe43e9a newobject（指针类型 0x1015e20 @0xe43e93）
	if err := json.Unmarshal(res, response); err != nil {      // 0xe43ec3 CALL 0x51b400
		log.Error(c, "unmarshal location result response:", err.Error(), string(res)) // 0xe43fce 三参（tag 0x111d2ea 27B）
		cancel()
		return "", errors.Wrap(err, "unmarshal location result response err"), 10122 // 0xe43fec Wrap（38B msg）；0xe4400a MOV ...,0x278a
	}
	cancel()
	return response.Data.Province + response.Data.City, nil, 0 // 0xe4406e concatstring2（省+市拼接）
}
