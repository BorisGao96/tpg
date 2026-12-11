// Reconstruction of app/internal/web/repository/api_repo/pot_api_repo — P07-B41 实施轮
// （1 业务函数 GetResult R06 全实现 + getDomain/getTimeout 助手 + Repo/repo/New 包骨架；
// 本文件整体替换 B40 前置接口面 repo_stub.go，接口/载体/New 语义原样承接）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd41760, FUNC-0xd418e0, FUNC-0xd41a00/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getDomain:22 / getTimeout:45 / GetResult:56。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. getDomain（FUNC-0xd41760，75 指令）：非恒空串版——!IsPrivateBool→""；GetCnf err→""；
//     ext 配置偏移 264（0x108）DependencyAdrIdc map[string]map[string]string（类型
//     0xf8c5c0 E5）查 scene（mapaccess2 未命中→""）→ dep[env.Active()]（mapaccess1 缺键
//     零值亦 ""）。与 pot/push/vector 恒空版同名不同形（报告明示勿合并）。
//
//  2. getTimeout（FUNC-0xd418e0，52 指令同构族）：缺省 500ms；scene="pot_api" 7B @0x10f4691。
//
//  3. GetResult（FUNC-0xd41a00，479 指令）pot 审校结果（报告判逐项）：
//     PotApiParam{Messages: prams}（struct 单 string——goresym 字段表直证，非 defined
//     string type 装箱）→ json.Marshal err 恒 nil 路径外（Marshal error 无独立错误码分支：
//     asm Marshal 后 err 未判直落 getDomain——0xd41aa0 后无 TEST，报告伪码亦无 Marshal
//     分支，如实落码 err 透传变量）→ getDomain(c,"pot_api") → api=domain+"/parse-pot"
//     （10B @0x10f86b4）→ getTimeout("pot_api") → WithTimeout → NewBeegoRequestWithCtx
//     → Content-Type 头 → Body(paramJson) → pb{Api: api, Module: "pot_api"} 过滤链
//     （无 Retries/Transport 设置——判报告未决 2，与 so_model/vector 分叉）→ Bytes err→
//     "context canceled" 静默门 + log.Error 三参（"pot api err "+err+prams）+ cancel +
//     Wrap("pot api err") + 10187（0x27cb @0xd41f77）→ Unmarshal map[string]string
//     err→log.Error(string(res)) + cancel + fundamental + 10188（0x27cc）→ len==0→
//     log.Error（**记请求 paramJson 非响应**——0xd42095 坐标级确认）+ cancel +
//     fundamental("pot response empty res") + 10188 → 成功：for range 迭代
//     c.Set("pot_"+key, val)（concatstring2 "pot_" @0x10ea9eb + Set itab fun[43]
//     @0xd423b7）→ cancel + (nil,nil,0)。**返回 RawMessage 恒 nil**——结果经 Context
//     键回写（接口签名面保留 nil 语义）。
//
//  4. §12 注记：本文件无凭据/内网地址字面量；"pot_api"/"/parse-pot"/"pot_"/日志文案全量
//     ELF 直读入源；域名经 getDomain 配置链读取（零硬编码）。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、pot_api_entity、
// beego v2.1.6 client/httplib（DEP-003）、pkg/errors v0.9.1（DEP-039）、encoding/json、
// net/http、net/textproto、time、gin-core（DEP-082 类型面）、go-lego pkg/env（判 1）、
// go-lego prometheus（经 httplib_filter）。
package pot_api_repo

import (
	"context"
	"encoding/json"
	"net/textproto"
	"strings"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（Wrap @0xd41f4d + callers @0xd42265）

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid" // IsPrivateBool 0xd1a0a0 @0xd417a0
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"           // getDomain env.Active（判 1；itab fun[2]=Value 0xd41873 间接）
)

// Reconstruction of FUNC-0xd41760 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:22。pot 私有域解析助手（75 指令；头注判 1）：IsPrivateBool 门 + ext 配置
// DependencyAdrIdc@264 双层 map + env.Active 内键。
func getDomain(c gin_core.Context, scene string) string {
	if !intid.IsPrivateBool(c) { // 0xd417a0 CALL 0xd1a0a0；0xd417a7 JZ 0xd41849
		return "" // 0xd41849/0xd4184b 双零
	}
	cfg, err := config.GetCnf() // 0xd417ca duffzero(512B)；0xd417d3 CALL GetCnf；双副本 duffcopy 0xd417ed/0xd41810
	if err != nil {             // 0xd41819 TEST RAX,RAX；0xd4181c JNZ（与 getTimeout err 分支方向相反）
		return ""
	}
	dep, ok := cfg.DependencyAdrIdc[scene] // 0xd4181e 偏移 264（0x108）；0xd41826 LEA RAX,[0xf8c5c0]（map[string]map[string]string）；0xd41840 CALL mapaccess2_faststr
	if !ok {                               // 0xd41845 TEST BL,BL
		return ""
	}
	return dep[env.Active()] // 0xd41861-0xd41873 env.active 全局 itab+0x28=fun[2] 间接；0xd4188a CALL mapaccess1_faststr（缺键零值串）
}

// Reconstruction of FUNC-0xd418e0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:45。场景超时助手（52 指令；头注判 2）：缺省 500ms。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd4192a duffzero；0xd41933 CALL GetCnf；双副本 0xd4194d/0xd41970
	if err != nil {             // 0xd41979 TEST RAX,RAX
		return 500 * time.Millisecond // 0xd4197e MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd41985 偏移 192；0xd4198d LEA RAX,[0xf8c440]；0xd419a4 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd419b2 MOV ESI,0x1f4 缺省（0xd419b7 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd419bb IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd41a00 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:56。pot 审校结果获取（479 指令；头注判 3）：Context 键回写形态、
// 错误码 10187/10188、四路径显式 cancel。
func (r *repo) GetResult(c gin_core.Context, prams string) (json.RawMessage, error, int) {
	paramStu := pot_api_entity.PotApiParam{Messages: prams}                                                  // 0xd41a8e convTstring + 0xd41a96 LEA RAX,[0xfcfea0]（16B struct）
	paramJson, _ := json.Marshal(paramStu)                                                                   // 0xd41aa0 CALL 0x521c60——asm Marshal 后 err 未判（0xd41aa0 后无 TEST，判 3）
	domain := getDomain(c, "pot_api")                                                                        // 0xd41acc LEA RCX,[0x10f4691]（"pot_api" 7B）+ 0xd41ad3 CALL
	api := domain + "/parse-pot"                                                                             // 0xd41adb LEA RDI,[0x10f86b4]（10B）+ 0xd41aec concatstring2
	timeout := getTimeout("pot_api")                                                                         // 0xd41afe/0xd41b05 + 0xd41b0a CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                        // 0xd41b20 CALL 0x53ea60；cancel→[0x1b8]
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                  // 0xd41b4c CALL（"POST" @0x10e9ef7）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // 0xd41b77 Canonical + 0xd41bd1 mapassign
	req.Body(paramJson)                                                                                      // 0xd41c25 convTslice + 0xd41c40 CALL 0xd08580
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "pot_api"}                                     // 0xd41c60/0xd41c80 newobject
	req.AddFilters(pb.FilterChain)                                                                           // 0xd41d41 growslice + 0xd41d95 typedslicecopy（无 Retries/Transport——判 3 分叉面）
	res, err := req.Bytes()                                                                                  // 0xd41df2 CALL 0xd0a560
	if err != nil {                                                                                          // 0xd41e00 TEST RDI
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd41e1d err.Error + 0xd41e2b CALL strings.Index（0x10fde88）；JGE 跳过
			log.Error(c, "pot api err ", err.Error(), prams) // 0xd41f2f 三参（gostr "pot api err " 12B @0x1af5860）
		}
		cancel()                                           // 0xd41f90 间接 CALL
		return nil, errors.Wrap(err, "pot api err"), 10187 // 0xd41f4d Wrap（11B @0x10f970e）；0x27cb @0xd41f77
	}
	response := map[string]string{}                        // 0xd41fda LEA RAX,[0xf8c260] + 0xd41fe1 newobject
	if err := json.Unmarshal(res, &response); err != nil { // 0xd4200a CALL（指针类型 0xf26420）
		log.Error(c, "unmarshal pot response err res:", string(res)) // 0xd42260（gostr 31B @0x1af5870）
		cancel()                                                     // 0xd422fc
		return nil, errors.New("unmarshal pot response err"), 10188  // 0xd42265 callers + fundamental；0x27cc——msg 26B @0x110bf4b
	}
	if len(response) == 0 { // 0xd42020-0xd42032 h.count 判
		log.Error(c, "pot response empty res:", string(paramJson)) // 0xd420f9——记**请求** paramJson 非响应（0xd42095 坐标级确认，判 3）
		cancel()                                                   // 0xd42199
		return nil, errors.New("pot response empty res"), 10188    // fundamental；0x27cc——msg 22B @0x1106a6c
	}
	for key, val := range response { // 0xd42062 mapiterinit；循环头 0xd423c6
		c.Set("pot_"+key, val) // 0xd42380 concatstring2（"pot_" 4B @0x10ea9eb）+ 0xd423b7 CALL RDX（Set itab+0x170）
	}
	cancel()           // 0xd4240e
	return nil, nil, 0 // 0xd423d7-0xd423f5 全零返回区（RawMessage 恒 nil，判 3）
}
