// Reconstruction of app/internal/web/repository/api_repo/freq_limit_info_repo — P07-B41
// 实施轮（B41 repos 残量收尾批，4 函数全量实现：getTimeout/getDomain/GetFreqInfo/
// GetRandomRejectLibrary，asm-first R06，零占位零 Mock；Repo 接口/repo 载体/New 构造器
// 已由 B40 前置面交付，本轮仅以本文件替换 repo_stub.go 中两个受控 panic 占位方法体，
// stub 文件其余字节零改动）。
//
// 语义依据（五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd289a0, FUNC-0xd296a0, FUNC-0xd287a0, FUNC-0xd288c0/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getTimeout:24 / getDomain:36 / GetFreqInfo:47 /
// GetRandomRejectLibrary:93。
//
// ── 关键判定 ────────────────────────────────────────────────────────────────
//
//  1. 双方法与 GetGpuUsage 族骨架（Bytes 失败 → conditional log + fundamental 包装 →
//     显式 cancel；成功 → Info 日志 → Unmarshal → StatusCode==0 缓存回写）同构；差异面
//     全 ELF 直读逐函数登记（缓存键前缀/TTL/路径/错误码/日志文案），头注不设家族概括。
//
//  2. 缓存接口：r.cache 的 Get/Set 经 itab 方法槽间接调用（Get +0x48 @0xd28a95、
//     Set +0x78 @0xd29502）——源码即 r.cache.Get/r.cache.Set（cache.Repo 接口）。
//     TTL=固定 0xdf8475800 ns=60s（MOV R8 立即数直证，非 getTimeout 结果）。R5V P1-1 勘误
//     （S-20261211-002）：初稿误作 60000*time.Second——报告面「=60000s」十进制勘误传染，
//     未独立换算；asm 0xd294f8/0xd2a1f8 MOV R8,0xdf8475800=6e10ns=60s。
//
//  3. 行为观察（asm 事实，如实保留）：缓存命中且 Unmarshal 成功的返回路径未调用 cancel()
//     （GFI 0xd295a2-0xd29620 / GRL 0xd2a2a2-0xd2a373 块内无 cancel 间接调用）——ctx
//     泄漏窗口由 WithTimeout 自身超时兜底（两报告各登记为行为观察，源码不补 defer）。
//
//  4. 错误包装：两失败路径（Bytes 错误 / Unmarshal 失败或 StatusCode!=0）均
//     errors.callers()+fundamental 直构（msg 与 Unmarshal 失败日志共用同一常量；pkg/errors
//     errors.New 即 callers+fundamental 构造，itab 0x1af6520 直证）——源码落 errors.New。
//
//  5. getDomain（FUNC-0xd288c0）：(*repo) 方法，形参 r/c/scene 均未消费（asm 0xd288c0
//     起直接进入 GetCnf 流程）——源码保留三参签名，body 只走配置读取。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、beego v2.1.6（DEP-003）、
// pkg/errors v0.9.1（DEP-039）、gin-core（DEP-082 类型面）。
//
// §12 注记：本文件不含凭据；getDomain 缺省回环域 http://127.0.0.1:8448 属内部配置信息
// 非凭据（沿 B34 adm_manage_api_repo getDomain 先例原样保留）。
package freq_limit_info_repo

import (
	"context"
	"encoding/json"
	"net/http"
	"net/textproto"
	"strings"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
)

// Reconstruction of FUNC-0xd287a0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:24。场景超时查询助手（52 指令，与 datasets/gpu 两包同构）：config.GetCnf →
// TimeoutConfig（偏移 192，0xf8c440）查 scene；缺省 500（0xd28872 MOV ESI,0x1f4）；毫秒转
// Duration。本组两调用方均以字面量 scene 调用（0x10fd40a 等）。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd287f3 CALL config.GetCnf + 双 512B duffcopy（0xd287f8/0xd28830）
	if err != nil {             // 0xd28839 TEST RAX；0xd2883c JZ
		return 500 * time.Millisecond // 0xd2883e MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd28845 字段@192；0xd28864 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd28872 MOV ESI,0x1f4 缺省（0xd28877 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd2887b IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd288c0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:36。(*repo) 配置域名解析（42 指令）：config.GetCnf → AdminApi（偏移 496
// string，字段表直证）；err==nil 且非空返回字段值，否则缺省回环域（0x11050d1 21B E5 直读）。
// r/c/scene 三形参未消费（头注判 5）。
func (r *repo) getDomain(c gin_core.Context, scene string) string {
	cfg, err := config.GetCnf()           // 0xd288f8 CALL + 双 512B duffcopy（0xd288fd/0xd28935）
	if err == nil && cfg.AdminApi != "" { // 0xd28940 TEST RAX；0xd28945 len@504 TEST；0xd28950 JNZ
		return cfg.AdminApi // 0xd28967（ptr@496）
	}
	return "http://127.0.0.1:8448" // 0xd28952 LEA 0x11050d1；0xd28959 MOV EBX,0x15（E5）
}

// Reconstruction of FUNC-0xd289a0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:47。频率限制查询（~800 指令）：缓存键 "freq_limit_info_"+string(paramJson)
// （0x10fe878/16，0xd28a6e）→ 命中且 Unmarshal 成功直返（头注判 3：该路径无 cancel）→
// POST getDomain(c,"freq_limit_info")+"/llmsec/frequency/info"（0x11065b2/22）；双头
// Content-Type/X-Aisg-Api-Key；Retries=1；PrometheusBuilder Module="freq_limit_info"
// （与 scene 串同址复用）。Bytes 失败 → "context canceled" 子串过滤（0xd28f8b Index/JGE）
// + log.Error + fundamental msg "unmarshal freq limit info response err"（0x111d2c4/38，
// 与 Unmarshal 失败共用）+ cancel + errno 10187（0x27cb）；成功 Info（"request freq limit
// info res "）→ Unmarshal 失败仅日志不返（落 10188 路）→ StatusCode==0 → cache.Set
// TTL 60s + cancel + 0；否则 log.Error（"freq limit info response not zero interface "）
// + fundamental + cancel + errno 10188（0x27cc）。
func (r *repo) GetFreqInfo(c gin_core.Context, param freq_limit_info_entity.GetFreqInfoParam) (freq_limit_info_entity.GetFreqInfoResponse, error, int) {
	response := new(freq_limit_info_entity.GetFreqInfoResponse) // 0xd28a18 newobject（48B，0x1041f60）
	paramJson, _ := json.Marshal(param)                         // 0xd28a43 Marshal；err 未检验（convT 装箱 0xd28a34）
	key := "freq_limit_info_" + string(paramJson)               // 0xd28a6e concatstring2（0x10fe878/16）
	if v, _ := r.cache.Get(key); v != "" {                      // 0xd28a95 itab+0x48 槽 CALL（cache.Get）
		if json.Unmarshal([]byte(v), response) == nil { // 0xd28ab8（iface{*GetFreqInfoResponse 0xf14fe0}）
			return *response, nil, 0 // 0xd295a2 缓存命中返回块（无 cancel——头注判 3 行为观察如实保留）
		}
	}
	api := r.getDomain(c, "freq_limit_info") + "/llmsec/frequency/info" // 0xd28aed getDomain + 0xd28b06 concat（0x11065b2/22）
	timeout := getTimeout("freq_limit_info")                            // 0xd28b24（同字面量 0x10fd40a/15）
	ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd28b3a
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")             // 0xd28b66
	req.Body(paramJson)                                                 // 0xd28ba0
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}
	// 0xd28bcb Canonical；值 0x10fe188/16
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("X-Aisg-Api-Key")] = []string{intid.AisgApiKeyString(c)}
	// 0xd28c77 AisgApiKeyString + 0xd28cae Canonical（0x10fbe09/14）
	req.SetTransport(http.DefaultTransport)                                      // 0xd28d68 iface 双字（全局 0x22426d0/8）
	req.Retries(1)                                                               // 0xd28da0 [setting+0x78]=1
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "freq_limit_info"} // 0xd28de0；Module 0x10fd40a 复用
	req.AddFilters(pb.FilterChain)                                               // 0xd28ea1 growslice + 0xd28ef5 typedslicecopy
	res, err := req.Bytes()                                                      // 0xd28f52
	if err != nil {
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd28f8b strings.Index（0x10fde88/16）；JGE 跳过日志
			log.Error(c, "get freq limit info api err interface ", err.Error()) // 0xd29045（gostr 0x1af47d0）
		}
		cancel()                                                                      // 0xd290fb
		return *response, errors.New("unmarshal freq limit info response err"), 10187 // 0xd29057 fundamental（msg 0x111d2c4/38 两路径共用，头注判 4）；errno 0x27cb
	}
	log.NewLogger(c).Info("request freq limit info res ", string(res)) // 0xd2916d NewLogger + 0xd291f4 zap.Info（msg 0x1af47e0）
	if err := json.Unmarshal(res, response); err != nil {              // 0xd2921a
		log.Error(c, "unmarshal freq limit info response err res interface :", string(res)) // 0xd292d6（msg 0x1af47f0/54B）——失败落 10188 路
	} else if response.StatusCode == 0 { // 0xd292d0 区判定
		r.cache.Set(key, string(res), 60*time.Second) // 0xd294f8 MOV R8,0xdf8475800（TTL 固定 60s，头注判 2）+ 0xd29502 CALL（itab+0x78）
		cancel()                                      // 0xd29551
		return *response, nil, 0
	} else {
		log.Error(c, "freq limit info response not zero interface ", response.StatusCode) // 0xd29375（msg 0x1af4800/44B；convT64 0xd29325）
	}
	cancel()                                                                      // 0xd29431（Unmarshal 失败/StatusCode!=0 汇聚出口）
	return *response, errors.New("unmarshal freq limit info response err"), 10188 // 同 msg 常量；errno 0x27cc
}

// Reconstruction of FUNC-0xd296a0 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:93。随机拒答库查询（~870 指令，与 GetFreqInfo 同构块逐段对应）：缓存键
// "random_reject_library_"+string(paramJson)（0x11065c8/22，0xd2976e）→ 命中直返（无 cancel，
// 头注判 3）→ POST getDomain(c,"random_reject_library")+"/llmsec/reject-library/
// getRandomRejectLibrary"（0x1125707/45）；双头/Retries/Module="random_reject_library"
// （len 0x15 @0xd29b15）。Bytes 失败 → 过滤日志（"get random reject library api err interface "
// 0x1af4810/44B）+ fundamental（msg "unmarshal random reject library response err"
// 0x1124584/44 两路径共用）+ cancel + 10189（0x27cd）；成功 Info（"request random reject
// library res " 0x1af4820/34B）→ StatusCode==0 → Set TTL 60s + cancel + 0；否则
// log.Error（0x1af4840/50B）+ fundamental + cancel + 10190（0x27ce）。
func (r *repo) GetRandomRejectLibrary(c gin_core.Context, param freq_limit_info_entity.GetRandomRejectLibraryParam) (freq_limit_info_entity.GetRandomRejectLibraryResponse, error, int) {
	response := new(freq_limit_info_entity.GetRandomRejectLibraryResponse) // 0xd29718 newobject（48B，0x100f2e0）
	paramJson, _ := json.Marshal(param)                                    // 0xd29743 Marshal；err 未检验
	key := "random_reject_library_" + string(paramJson)                    // 0xd2976e concat（0x11065c8/22）
	if v, _ := r.cache.Get(key); v != "" {                                 // 0xd29795 CALL（itab+0x48）
		if json.Unmarshal([]byte(v), response) == nil { // 0xd297b8（iface{*GetRandomRejectLibraryResponse 0xf15060}）
			return *response, nil, 0 // 0xd2a2a2 缓存命中返回块（无 cancel——头注判 3）
		}
	}
	api := r.getDomain(c, "random_reject_library") + "/llmsec/reject-library/getRandomRejectLibrary" // 0xd297ed + 0xd29806（0x1125707/45）
	timeout := getTimeout("random_reject_library")                                                   // 0xd29824（scene 0x11051b8/22）
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                // 0xd2983a
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                          // 0xd29866
	req.Body(paramJson)                                                                              // 0xd298a0
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}
	// 0xd298cb；值 0x10fe188/16
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("X-Aisg-Api-Key")] = []string{intid.AisgApiKeyString(c)}
	// 0xd29977 + 0xd299ae
	req.SetTransport(http.DefaultTransport)                                            // 同构 GFI
	req.Retries(1)                                                                     // 同构 GFI
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "random_reject_library"} // 0xd29b15 Module len 0x15
	req.AddFilters(pb.FilterChain)                                                     // 0xd29ba1 + 0xd29bf5
	res, err := req.Bytes()                                                            // 0xd29c52
	if err != nil {
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd29c8b
			log.Error(c, "get random reject library api err interface ", err.Error()) // 0xd29d45（msg 0x1af4810/44B）
		}
		cancel()                                                                            // 0xd29dfb
		return *response, errors.New("unmarshal random reject library response err"), 10189 // 0xd29d57 fundamental（msg 0x1124584/44 两路径共用）；errno 0x27cd
	}
	log.NewLogger(c).Info("request random reject library res ", string(res)) // 0xd29e6d + 0xd29ef4（msg 0x1af4820/34B）
	if err := json.Unmarshal(res, response); err != nil {                    // 0xd29f1a
		log.Error(c, "unmarshal random reject library response err res interface :", string(res)) // 0xd29fd6（msg 0x1af4830/60B）——失败落 10190 路
	} else if response.StatusCode == 0 {
		r.cache.Set(key, string(res), 60*time.Second) // 0xd2a1f8 TTL 0xdf8475800 + 0xd2a202 CALL
		cancel()                                      // 0xd2a251
		return *response, nil, 0
	} else {
		log.Error(c, "random reject library response not zero interface ", response.StatusCode) // 0xd2a075（msg 0x1af4840/50B）
	}
	cancel()                                                                            // 0xd2a131
	return *response, errors.New("unmarshal random reject library response err"), 10190 // 同 msg 常量；errno 0x27ce
}
