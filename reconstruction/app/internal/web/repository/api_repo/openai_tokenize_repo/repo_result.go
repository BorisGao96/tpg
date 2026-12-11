// Reconstruction of app/internal/web/repository/api_repo/openai_tokenize_repo — P07-B41 实施轮
// （1 业务函数 GetResult R06 全实现 + getDomain/getTimeout 助手 + Repo/repo/New 包骨架；
// 本文件整体替换 B40 前置接口面 repo_stub.go——实现体属后续批次的本批交付，接口/载体/New
// 语义原样承接：repo 空结构体载体 goresym 直证、New 零参）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd40ac0, FUNC-0xd40ae0, FUNC-0xd40c00/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getDomain:25 / getTimeout:35 / GetResult:46。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. getDomain 恒空串（FUNC-0xd40ac0，3 指令全量）——保留的配置化桩；语义后果=GetResult
//     恒走 fallback 内网端点（与 location_info 无 fallback 分叉，勿合并优化）。
//
//  2. getTimeout（FUNC-0xd40ae0，52 指令同构族）：TimeoutConfig@192，缺省 0x1f4=500ms
//     （与 adm_manage 同、与 llm_model 500000 分叉）；scene="openai_tokenize" 15B @0x10fd419。
//
//  3. GetResult（FUNC-0xd40c00，500 指令）token 计数转发 POST（报告判逐项）：
//     source=="messages"（8B memequal @0xd40e00）双日志分支（两分支各建一次 NewLogger，
//     0xd40cb3/0xd40d50——源码形态如实保留）→ modelType 前缀校验：len<3 或 [:3]!="gpt"
//     → 缺省 "gpt-3.5-turbo"（13B）→ getDomain（恒 ""）→ fallback "http://10.217.124.30:5000"
//     （25B @0x110a4c7 E5 直读，内网端点非凭据类）→ api=domain+"/count"（concatstring2）→
//     param 按 source 分支组 OpenaiTokenizeParams{Messages|Text, TokenModel=modelType}
//     （字段名 goresym Types 直证，报告伪码 "Model" 系该字段 TokenModel 的简写勘误）→
//     json.Marshal err→log.Error + Wrap + 10170（0x27ba @0xd4106d）→
//     getTimeout("openai_tokenize") → WithTimeout → NewBeegoRequestWithCtx(ctx, api, "POST")
//     → Content-Type 头 → Body(paramJson) → pb{Api: api（全 URL）, Module: "openai_tokenize"}
//     过滤链 → Bytes err→log.Error + Wrap + 10171（0x27bb @0xd41494）→ Unmarshal
//     OpenaiTokenizeResponse 成功→cancel+(TokenNum,nil,0)；失败→log.Error(string(res))+
//     pkg/errors 带栈包装（errors.callers @0xd415c5——与 marshal/api 路径 Wrap 不同，报告
//     明示差异如实落码）+ 10172（0x27bc @0xd41637）。
//
//  4. §12 注记：本文件无凭据字面量。fallback 端点 http://10.217.124.30:5000 为业务端点
//     配置数据（内网地址非凭据），ELF 直读如实落码（sensitive_word 内网 URL 先例同口径）。
//
// 依赖：app/internal/pkg/{config,httplib_filter,intid,log}、
// app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity、
// beego v2.1.6 client/httplib（DEP-003）、pkg/errors v0.9.1（DEP-039）、encoding/json、
// net/http、net/textproto、time、gin-core（DEP-082 类型面）、go-lego prometheus（经
// httplib_filter.PrometheusBuilder.FilterChain）。
package openai_tokenize_repo

import (
	"context"
	"encoding/json"
	"net/textproto"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（Wrap @0xd4104f/0xd41476 + callers @0xd415c5 带栈路径）

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xd40ac0 (P06) — evidence: analysis.md (E1/E2/E3); R-state: R06
// repo_result.go:25。恒空串助手（0xd40ac0 XOR EAX,EAX/0xd40ac2 XOR EBX,EBX/0xd40ac4 RET；
// 头注判 1 配置化桩）。
func getDomain() string {
	return ""
}

// Reconstruction of FUNC-0xd40ae0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:35。场景超时助手（52 指令；头注判 2）：缺省 500ms。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd40b2a duffzero；0xd40b33 CALL GetCnf；双副本 0xd40b3c-0xd40b70
	if err != nil {             // 0xd40b79 TEST RAX,RAX
		return 500 * time.Millisecond // 0xd40b7e MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd40b85 偏移 192；0xd40b8d LEA RAX,[0xf8c440]；0xd40ba4 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd40bb2 MOV ESI,0x1f4 缺省（0xd40bb7 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd40bbb IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd40c00 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:46。token 计数转发 POST（500 指令；头注判 3）：三错误码 10170/10171/10172、
// 双日志分支、gpt 前缀缺省、unmarshal 路径带栈包装。
func (r *repo) GetResult(c gin_core.Context, modelType string, messages json.RawMessage, text string, source string) (int, error, int) {
	if source == "messages" { // 0xd40e00 len==8 + memequal（"messages"）
		log.NewLogger(c).Info("get openai tokenize params:", string(messages)) // 0xd40cb3 NewLogger + 0xd40d02 slicebytetostring + 0xd40d40 Info
	} else {
		log.NewLogger(c).Info("get openai tokenize params:", text) // 0xd40d50 NewLogger + 0xd40dd4 Info——两分支各建一次 logger（源码形态，判 3）
	}
	if len(modelType) < 3 || modelType[:3] != "gpt" { // 0xd40e00 memequal("gpt",3)
		modelType = "gpt-3.5-turbo" // 13B 缺省
	}
	domain := getDomain() // 0xd40e37 CALL（恒 ""，判 1）
	if domain == "" {     // 0xd40e33 区 TEST
		domain = "http://10.217.124.30:5000" // 25B fallback @0x110a4c7（判 4：唯一生产路径）
	}
	api := domain + "/count" // 0xd40e67 concatstring2（6B "/count"）
	var param interface{}
	if source == "messages" {
		param = openai_tokenize_entity.OpenaiTokenizeParams{Messages: messages, TokenModel: modelType} // 0xd40f60 convT 装箱（结构类型 @0xf1d9xx）
	} else {
		param = openai_tokenize_entity.OpenaiTokenizeParams{Text: text, TokenModel: modelType}
	}
	paramJson, mErr := json.Marshal(param) // 0xd40f6f CALL 0x521c60
	if mErr != nil {                       // 0xd40fxx TEST
		log.Error(c, "post openai tokenize marshal param:", mErr.Error())            // 0xd41031
		return 0, errors.Wrap(mErr, "post openai tokenize marshal param err"), 10170 // 0xd4104f Wrap（38B msg）；0xd4106d/0xd41086 MOV ...,0x27ba——cancel 未创建直接返回
	}
	timeout := getTimeout("openai_tokenize")                                                                 // 0xd410a9 LEA RAX,[0x10fd419] + 0xd410b5 CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                        // 0xd410cb CALL 0x53ea60
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                  // 0xd410f7 CALL（真实 URL=api）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // 0xd41122 Canonical + 0xd41180 mapassign
	req.Body(paramJson)                                                                                      // 0xd411d4 convTslice + 0xd411eb CALL 0xd08580
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "openai_tokenize"}                             // 0xd4120b/0xd41229 newobject（Api=api 全 URL——与 llm_model pb.Api="" 分叉）
	req.AddFilters(pb.FilterChain)                                                                           // 0xd412e6 growslice + 0xd4133a typedslicecopy
	res, err := req.Bytes()                                                                                  // 0xd41397 CALL 0xd0a560
	if err != nil {                                                                                          // 0xd413xx TEST
		log.Error(c, "post openai tokenize api err:", err.Error()) // 0xd41458
		cancel()
		return 0, errors.Wrap(err, "post openai tokenize api err"), 10171 // 0xd41476 Wrap；0xd41494 MOV ...,0x27bb
	}
	response := &openai_tokenize_entity.OpenaiTokenizeResponse{} // 0xd414ec newobject（TokenModel 置零 @0xd414f9）
	if err := json.Unmarshal(res, response); err == nil {        // 0xd41520 CALL（目标指针类型 0xf1df60 @0xd4150a）
		cancel()
		return response.TokenNum, nil, 0 // TokenNum 字段返回
	}
	log.Error(c, "unmarshal openai tokenize response:", string(res)) // 0xd41566 slicebytetostring + 0xd415c0 log.Error
	cancel()
	return 0, errors.New("unmarshal openai tokenize response err"), 10172 // 0xd415c5 errors.callers 带栈包装 + 0xd415d9 newobject(fundamental)；0xd41637 MOV ...,0x27bc
}
