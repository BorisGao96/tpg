// Reconstruction of app/internal/web/repository/api_repo/so_model_tokenize_repo — P07-B41 实施轮
// （2 业务函数 GetResult/GetResultTokenize360 R06 全实现 + getDomain/getTimeout 助手 +
// Repo/repo/New 包骨架 + so_model_tokenize_entity 类型包 4 类型；本文件整体替换 B40 前置
// 接口面 repo_stub.go，接口/载体/New 语义原样承接）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd549a0, FUNC-0xd549c0, FUNC-0xd54ae0, FUNC-0xd556e0/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getDomain:22 / getTimeout:38 / GetResult:50 /
// GetResultTokenize360:103。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. getDomain 恒空串（FUNC-0xd549a0，3 指令，c/modelType 双入参均被忽略——DWARF 保留
//     形参签名）；getTimeout（FUNC-0xd549c0，52 指令同构族）缺省 500ms，双场景
//     "so_model_tokenize"（17B @0x10ffcb4）/"so_model_tokenize_360"（21B @0x11051e2）。
//
//  2. GetResult（FUNC-0xd54ae0，522 指令）so_model 分词计数（报告判逐项；错误码三元组
//     10150/10151/10152）：**IsPrivateBool 私有短路 (0,nil,0)**（0xd54b75 JNZ 0xd55628——
//     与 pot 查表方向相反）→ Info 日志（"get so model tokenize params:" 29B @0x1af4940，
//     记 input）→ getDomain（恒 ""）→ api=domain+"/tokenize"（9B @0x10f7085）→ tokenType
//     决策树：modelType 以 "gpt" 开头（len>=3 + [:3] memequal 0xd54c85）→透传；否则经
//     聚合的 admManageApi.GetModelConfig（itab+0x20 @0xd54d00，320B 结果区 duffcopy
//     0x474628 ×2）取 TokenType@304；接口 err **或**字段空→缺省 "qwen"（4B @0x10eaa1b）→
//     SoModelTokenizeParams{Text: input, Model: tokenType}（字段名 goresym 直证，报告伪码
//     Input/TokenType 系局部名简写）→ json.Marshal err→log.Error + Wrap + 10150
//     （0x27a6 @0xd54ef3，cancel 未创建直接返回）→ getTimeout("so_model_tokenize") →
//     WithTimeout → NewBeegoRequestWithCtx → Content-Type 头 → Body → **Retries=1 +
//     Transport=http.DefaultTransport 显式覆盖**（0xd55097/0xd5509f-d2——pot 两者皆无、
//     vector 仅 Retries，本包双设，报告分叉面如实落码）→ pb{Api: api,
//     Module: "so_model_tokenize"} 过滤链 → Bytes err→"context canceled" 静默门 +
//     log.Error + cancel + Wrap + 10151（0x27a7 @0xd553ba）→ Unmarshal
//     SoModelTokenizeResponse err→log.Error(string(res)) + cancel + fundamental + 10152
//     （0x27a8 @0xd55577）→ cancel + (response.TokenNum,nil,0)（@+0x28）。
//
//  3. GetResultTokenize360（FUNC-0xd556e0，555 指令）360 通道分词计数——与 GetResult 逐
//     分支同构，四处差异（报告明示）：①第三入参 RawMessage（param.Message 24B 原样透传）；
//     ②**私有短路 = 本地 rune 计数** utf8.RuneCountInString(string(text))（slicebytetostring
//     0xd562c3 + countrunes 0xd562c8）作 token 估算 + (nil,0)；③成功路径多一步
//     c.Set("prompt_org_tokens", response.InputTokenNumOrg)（convT64 0xd5620d + Set
//     0xd56242，键 17B @0x10ffbe8）；④360 变体端点 "/360_tokens"（11B @0x10f937d）/场景/
//     日志前缀/响应结构（InputTokenNum@+0 返回、InputTokenNumOrg@+8 回写）。
//
//  4. §12 注记：本文件无凭据字面量；本包两函数不设置任何鉴权头（对照 vector 站点②）；
//     "qwen"/"gpt"/端点路径/场景串/日志文案全量 ELF 直读入源。
//
// 依赖：app/internal/pkg/{config,httplib_filter,intid,log}、
// app/internal/web/repository/api_repo/{adm_manage_api_repo（聚合 Repo 签名面）,
// so_model_tokenize_repo/so_model_tokenize_entity}、beego v2.1.6 client/httplib（DEP-003）、
// pkg/errors v0.9.1（DEP-039）、encoding/json、net/http、net/textproto、strings、time、
// unicode/utf8、gin-core（DEP-082 类型面）、go-lego prometheus（经 httplib_filter）。
package so_model_tokenize_repo

import (
	"context"
	"encoding/json"
	"net/http"
	"net/textproto"
	"strings"
	"time"
	"unicode/utf8"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（Wrap @0xd54ed2/0xd55399/0xd55b12/0xd55fd9 + callers @0xd55500/0xd56140）

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid" // IsPrivateBool 0xd1a0a0 @0xd54b6e
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xd549a0 (P06) — evidence: analysis.md (E1/E2/E3); R-state: R06
// repo_result.go:22。恒空串助手（0xd549a0 XOR EAX,EAX/0xd549a2 XOR EBX,EBX/0xd549a4 RET；
// 双入参被忽略——判 1）。
func getDomain(c gin_core.Context, modelType string) string {
	return ""
}

// Reconstruction of FUNC-0xd549c0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:38。场景超时助手（52 指令；判 1）：缺省 500ms。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd54a0a duffzero；0xd54a13 CALL GetCnf；双副本 0xd54a2d/0xd54a50
	if err != nil {             // 0xd54a59 TEST RAX,RAX
		return 500 * time.Millisecond // 0xd54a5e MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd54a65 偏移 192；0xd54a6d LEA RAX,[0xf8c440]；0xd54a84 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd54a92 MOV ESI,0x1f4 缺省（0xd54a97 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd54a9b IMUL RAX,RSI,0xf4240
}

// resolveTokenType — tokenType 决策树折叠助手（GetResult/GetResultTokenize360 同构段，
// FUNC-0xd54ae0 0xd54c5f-0xd54d9x 与 FUNC-0xd556e0 0xd55880-0xd559b1 逐指令同构：gpt 前缀
// 透传 → GetModelConfig TokenType@304 → err/空缺省 "qwen"。源码级同构段按语义等价折叠为
// 包内助手——签名/控制流/缺省串与两处 asm 逐坐标一致，无行为面新增）。
func (r *repo) resolveTokenType(c gin_core.Context, modelType string) string {
	var tokenType string
	if len(modelType) >= 3 && modelType[:3] == "gpt" { // 0xd54c5f CMP RSI,3 + 0xd54c85 memequal("gpt")（360 侧 0xd55880/0xd558a0 同）
		tokenType = modelType // 0xd54ca8 modelType.ptr 直取
	} else {
		modelConfig, err, _ := r.admManageApi.GetModelConfig(c, modelType) // itab+0x20 间接 CALL RDX @0xd54d00（duffcopy 0x474628 ×2 320B 结果区）
		tokenType = modelConfig.TokenType                                  // 偏移 304（0x130/0x138 ptr/len @0xd54d69/0xd54d76）
		if err != nil || tokenType == "" {                                 // 0xd54d56 TEST RAX / 0xd54d69 len 判
			tokenType = "qwen" // 4B @0x10eaa1b（0xd54d5b/0xd54d82 LEA）
		}
	}
	return tokenType
}

// Reconstruction of FUNC-0xd54ae0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:50。so_model 分词计数（522 指令；头注判 2）：私有短路零返回、双设
// Retries/Transport、错误码 10150/10151/10152。
func (r *repo) GetResult(c gin_core.Context, modelType string, input string) (int, error, int) {
	if intid.IsPrivateBool(c) { // 0xd54b6e CALL；0xd54b75 JNZ 0xd55628
		return 0, nil, 0 // 私有环境短路：三返回值全零（0xd55628-0xd55660，判 2）
	}
	log.NewLogger(c).Info("get so model tokenize params:", input)                          // 0xd54b8b NewLogger + 0xd54c0c Info（gostr 29B @0x1af4940）
	domain := getDomain(c, modelType)                                                      // 0xd54c31 CALL（恒 ""，判 1）
	api := domain + "/tokenize"                                                            // 0xd54c39-0xd54c4a（9B @0x10f7085）
	tokenType := r.resolveTokenType(c, modelType)                                          // 判 2 决策树（0xd54c5f-0xd54d9x 同构段折叠，见助手头注）
	param := so_model_tokenize_entity.SoModelTokenizeParams{Text: input, Model: tokenType} // 溢出槽 0x260/0x270 双 string 布局；0xd54dd3 LEA RAX,[0xff3ba0]（32B）
	paramJson, mErr := json.Marshal(param)                                                 // 0xd54df1 CALL（0xd54de2 convT 装箱）
	if mErr != nil {                                                                       // 0xd54df6 TEST RDI
		log.Error(c, "post so model tokenize marshal param err", mErr.Error())         // 0xd54eb1（gostr @0x1af4950）
		return 0, errors.Wrap(mErr, "post so model tokenize marshal param err"), 10150 // 0xd54ed2 Wrap（40B @0x111fe2f）；0x27a6 @0xd54ef3——cancel 未创建直接返回
	}
	timeout := getTimeout("so_model_tokenize")                                                               // 0xd54f3b LEA RAX,[0x10ffcb4] + 0xd54f47 CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                        // 0xd54f60 CALL；cancel→[0x520]
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                  // 0xd54f92 CALL
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // 0xd54fc0 Canonical + 0xd55020 mapassign
	req.Body(paramJson)                                                                                      // 0xd5507a convTslice + 0xd55091 CALL 0xd08580
	req.Retries(1)                                                                                           // 0xd55097 [RAX+0x78]=1（判 2 双设之一）
	req.SetTransport(http.DefaultTransport)                                                                  // 0xd5509f/0xd550a6 读 0x22426d0/d8 + 0xd550ad/0xd550d2 写 +0x58/+0x60（判 2 双设之二）
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "so_model_tokenize"}                           // 0xd550e9/0xd55107 newobject
	req.AddFilters(pb.FilterChain)                                                                           // 0xd551c6 growslice + 0xd55220 typedslicecopy
	res, err := req.Bytes()                                                                                  // 0xd55282 CALL 0xd0a560
	if err != nil {                                                                                          // 0xd55287 TEST RDI
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd552b5 CALL strings.Index（0x10fde88）
			log.Error(c, "post so model tokenize api err", err.Error()) // 0xd55378（gostr 30B @0x1af4960）
		}
		cancel()                                                            // 0xd553d9
		return 0, errors.Wrap(err, "post so model tokenize api err"), 10151 // 0xd55399 Wrap（30B @0x11115b9）；0x27a7 @0xd553ba
	}
	response := &so_model_tokenize_entity.SoModelTokenizeResponse{} // 0xd55423 newobject（0x1015ee0 48B）
	if err := json.Unmarshal(res, response); err != nil {           // 0xd55452 CALL（指针类型 0xf1e160）
		log.Error(c, "unmarshal so model tokenize response err res:", string(res)) // 0xd554f9（gostr 45B @0x1af4970）
		cancel()                                                                   // 0xd55596
		return 0, errors.New("unmarshal so model tokenize response err"), 10152    // 0xd55500 callers + fundamental（0x1005b80）；0x27a8 @0xd55577——msg 40B @0x111fe57
	}
	cancel()                         // 0xd555fd
	return response.TokenNum, nil, 0 // 0xd555c9 MOV RAX,[RAX+0x28]
}

// Reconstruction of FUNC-0xd556e0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:103。360 通道分词计数（555 指令；头注判 3）：私有短路=rune 计数本地估算、
// 成功路径 c.Set("prompt_org_tokens")、同错误码三元组。
func (r *repo) GetResultTokenize360(c gin_core.Context, modelType string, text json.RawMessage) (int, error, int) {
	if intid.IsPrivateBool(c) { // 0xd55776 CALL；0xd55782 JNZ 0xd562ab
		return utf8.RuneCountInString(string(text)), nil, 0 // 0xd562ab-0xd562cd：slicebytetostring（32B 栈 tmpBuf）+ countrunes——私有环境本地 rune 计数作 token 估算（判 3②）
	}
	log.NewLogger(c).Info("get so model tokenize 360 params:", string(text))                    // 0xd55798 NewLogger + 0xd55820 Info（gostr 33B @0x1af4980）
	domain := getDomain(c, modelType)                                                           // 0xd55845 CALL（恒 ""）
	api := domain + "/360_tokens"                                                               // 0xd5584d-0xd55860（11B @0x10f937d）
	tokenType := r.resolveTokenType(c, modelType)                                               // 判 3 决策树（0xd55880-0xd559b1 同构段折叠）
	param := so_model_tokenize_entity.SoModelTokenize360Params{Message: text, Model: tokenType} // 40B=RawMessage24+string16；0xd55a0c LEA RAX,[0xff3a60]
	paramJson, mErr := json.Marshal(param)                                                      // 0xd55a2f CALL（0xd55a20 convT）
	if mErr != nil {                                                                            // 0xd55a34 TEST RDI
		log.Error(c, "post so model tokenize 360 marshal param err", mErr.Error())         // 0xd55af1（gostr @0x1af4990）
		return 0, errors.Wrap(mErr, "post so model tokenize 360 marshal param err"), 10150 // 0xd55b12 Wrap（44B @0x11245b0）；0x27a6 @0xd55b33
	}
	timeout := getTimeout("so_model_tokenize_360")                                                           // 0xd55b7b LEA RAX,[0x11051e2]（21B）+ 0xd55b87 CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                        // 0xd55ba0 CALL
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                  // 0xd55bd2 CALL
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // 0xd55c00 Canonical + 0xd55c60 mapassign
	req.Body(paramJson)                                                                                      // 0xd55cba convTslice + 0xd55cd1 CALL
	req.Retries(1)                                                                                           // 0xd55cd7 [RAX+0x78]=1
	req.SetTransport(http.DefaultTransport)                                                                  // 0xd55cdf/0xd55ce6 读 0x22426d0/d8 + 0xd55ced/0xd55d12 写
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "so_model_tokenize_360"}                       // 0xd55d22/0xd55d40 newobject
	req.AddFilters(pb.FilterChain)                                                                           // 0xd55e06 growslice + 0xd55e60 typedslicecopy
	res, err := req.Bytes()                                                                                  // 0xd55ec2 CALL
	if err != nil {                                                                                          // 0xd55ec7 TEST RDI
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd55ef5 CALL
			log.Error(c, "post so model tokenize 360 api err", err.Error()) // 0xd55fb8（gostr 34B @0x1af49a0）
		}
		cancel()                                                                // 0xd56019
		return 0, errors.Wrap(err, "post so model tokenize 360 api err"), 10151 // 0xd55fd9 Wrap（34B @0x1117378）；0x27a7 @0xd55ffa
	}
	response := &so_model_tokenize_entity.SoModelTokenize360Response{} // 0xd56063 newobject（0xff3b00 16B）
	if err := json.Unmarshal(res, response); err != nil {              // 0xd56092 CALL（指针类型 0xf1e0e0）
		log.Error(c, "unmarshal so model tokenize 360 response err res:", string(res)) // 0xd56139（gostr 49B @0x1af49b0）
		cancel()                                                                       // 0xd561d6
		return 0, errors.New("unmarshal so model tokenize 360 response err"), 10152    // 0xd56140 callers + fundamental；0x27a8 @0xd561b7——msg 44B @0x11245dc
	}
	c.Set("prompt_org_tokens", response.InputTokenNumOrg) // 0xd5620d convT64 + 0xd56242 CALL RDX（键 17B @0x10ffbe8）——判 3③
	cancel()                                              // 0xd56280
	return response.InputTokenNum, nil, 0                 // 0xd5624c MOV RCX,[RCX]
}
