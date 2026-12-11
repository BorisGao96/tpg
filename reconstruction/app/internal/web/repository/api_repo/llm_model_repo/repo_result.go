// Reconstruction of app/internal/web/repository/api_repo/llm_model_repo — P07-B41 实施轮
// （1 业务函数 GetResult R06 全实现 + getTimeout 助手 + Repo/repo/New 包骨架；本文件整体
// 替换 B40 前置接口面 repo_stub.go——该面自声明"实现体属后续批次"，本批即后续批次，
// 接口/载体/New 语义原样承接：Repo goresym 0xfbaee0、repo 0xfc7da0、New DWARF 0x3167ea）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd2b8a0, FUNC-0xd2b9c0/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getTimeout:21 / GetResult:32。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. getTimeout（FUNC-0xd2b8a0，52 指令，B19 同构族）：GetCnf→TimeoutConfig@192→
//     缺省 0x7a120=500000ms（500s，0xd2b93e/0xd2b972 双落点——与 adm_manage/openai_tokenize
//     版 500ms 分叉，本包独立缺省）→ IMUL 0xf4240。
//
//  2. GetResult（FUNC-0xd2b9c0，318 指令）模型结果转发 POST（报告判逐项）：
//     useUserToken 门令牌选择（true→intid.ApiKeyString 0xd1ab20 @0xd2ba59；false→53B
//     静态凭据 @0x112bfe8——§12 等长脱敏常量，形体 fk+10数字+"."+40字符，第 6 处静态
//     凭据候选 ISSUE-P06-060 之外，值不复现）→ getTimeout("llm_model_api" 13B @0x10fb479)
//     → WithTimeout → NewBeegoRequestWithCtx(ctx, "", "POST")——**URL 空串**（asm
//     0xd2baa8 XOR ECX/EDI 直证，函数内无 SetURL/域拼接；最终请求目标须下游注入，
//     原样执行 Bytes() 必败走 10144 路径，P08/P10 未决如实落档）→ Body(paramJson) →
//     Content-Type + Authorization: "Bearer "+token（concatstring2 @0xd2bbd5）→
//     Transport=http.DefaultTransport → PrometheusBuilder{Api: ""（空，与
//     openai_tokenize pb.Api=api 分叉）, Module: "llm_model_api"} 过滤链 → Bytes err→
//     log.Error + Wrap("llm model api err" 17B) + 10144（0x27a0 @0xd2bf81）→ 成功
//     (RawMessage(res), nil, 0)。成功/错误两路径 cancel 各一次（defer 编译展开显式调用）。
//
//  3. §12 注记：非用户态令牌（真实 53B @0x112bfe8）按凭据红线等长脱敏落码
//     （staticServiceToken，长度可测、值不可还原）；"Bearer " 前缀/拼接序为明面业务字面量
//     如实落码。本文件无内网地址。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、beego v2.1.6
// client/httplib（DEP-003）、pkg/errors v0.9.1（DEP-039）、net/http、gin-core（DEP-082 类型面）、
// go-lego prometheus（经 httplib_filter.PrometheusBuilder.FilterChain）。
package llm_model_repo

import (
	"context"
	"encoding/json"
	"net/http"
	"net/textproto"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6（NewBeegoRequestWithCtx 0xd08240/Body 0xd08580/Bytes 0xd0a560）
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（Wrap 0xa57240 @0xd2bf42）

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter" // PrometheusBuilder（newobject @0xd2bd07/0xd2bd25 闭包 {F=0xd257c0,R=pb} 0xfd9fe0）
	"app/internal/pkg/intid"          // ApiKeyString 0xd1ab20 @0xd2ba59
	"app/internal/pkg/log"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
)

// staticServiceToken — §12 等长脱敏常量：真实 53B 静态 Bearer 令牌 @0x112bfe8 已脱敏
// （形体 fk+10 数字+"."+40 字符，len 0x35=53 CMP 立即数直证；ISSUE-P06-060 之外第 6 处
// 静态凭据候选，密钥处置登记 issue 跟踪）。字节保真让位于凭据红线。
const staticServiceToken = "REDACTED_TOKEN_S12_0X112BFE8_________________________"

// Reconstruction of FUNC-0xd2b8a0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:21。场景超时助手（52 指令；头注判 1）：缺省 500000ms（0x7a120）。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd2b8ea CALL duffzero(512B)；0xd2b8f3 CALL GetCnf；双副本 duffcopy 0xd2b900-0xd2b930
	if err != nil {             // 0xd2b939 TEST RAX,RAX
		return 500000 * time.Millisecond // 0xd2b93e MOV ESI,0x7a120（500s——本包独立缺省）
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd2b945 偏移 192；0xd2b94d LEA RAX,[0xf8c440]；0xd2b964 CALL mapaccess2_faststr
	if !ok {
		ms = 500000 // 0xd2b972 MOV ESI,0x7a120 缺省（0xd2b977 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd2b97b IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd2b9c0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:32。模型结果转发 POST（318 指令；头注判 2）：空 URL 直证未决如实落档、
// 双路径显式 cancel、错误码 10144。
func (r *repo) GetResult(c gin_core.Context, paramJson json.RawMessage, useUserToken bool) (json.RawMessage, error, int) {
	var token string
	if useUserToken { // 0xd2ba4x TEST/分支
		token = intid.ApiKeyString(c) // 0xd2ba59 CALL 0xd1ab20
	} else {
		token = staticServiceToken // 真实 53B @0x112bfe8 §12 脱敏（头注判 2）
	}
	scene := "llm_model_api"                                                                                 // 0xd2ba71 MOV EBX,0xd；0xd2ba76 LEA RAX,[0x10fb479]
	timeout := getTimeout(scene)                                                                             // 0xd2ba80 CALL 0xd2b8a0
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                        // 0xd2ba96 CALL 0x53ea60；cancel 槽 [RSP+0x118]
	req := httplib.NewBeegoRequestWithCtx(ctx, "", "POST")                                                   // 0xd2baa8 XOR ECX,ECX/0xd2baaa XOR EDI,EDI（空 URL asm 直证）+ 0xd2bab9 CALL（"POST" @0x10e9ef7）
	req.Body([]byte(paramJson))                                                                              // 0xd2bae0 convTslice + 0xd2baf7 CALL 0xd08580（[]byte 显式转换——RawMessage 定义类型不触 beego Body case []byte 判定，B39 so_model 判 7 同口径 asm 0xf293e0 装箱直证）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // 0xd2bb20 Canonical（0x10f9b9d/12）+ 0xd2bb74 mapassign
	auth := "Bearer " + token                                                                                // 0xd2bbd5 concatstring2
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{auth}              // 0xd2bc09 Canonical（0x10fabe4/13）+ 0xd2bc7a mapassign
	req.SetTransport(http.DefaultTransport)                                                                  // 0xd2bce0 [req+0x58/0x60] 静态接口值
	pb := &httplib_filter.PrometheusBuilder{Api: "", Module: "llm_model_api"}                                // 0xd2bd07/0xd2bd25 newobject（Api 空——判 2 分叉面）
	req.AddFilters(pb.FilterChain)                                                                           // 0xd2bdb2 growslice + 0xd2be00 typedslicecopy
	res, err := req.Bytes()                                                                                  // 0xd2be57 CALL 0xd0a560
	if err == nil {                                                                                          // 0xd2be5x TEST
		cancel()                            // 成功路径 cancel（defer 编译展开）
		return json.RawMessage(res), nil, 0 // RawMessage 透传、码 0
	}
	log.Error(c, "llm model api err", err.Error()) // 0xd2bf24（tag 0x10ffca3 17B）
	err = errors.Wrap(err, "llm model api err")    // 0xd2bf42（17B wrap msg）
	cancel()                                       // 错误路径 cancel
	return json.RawMessage(res), err, 10144        // 0xd2bf81 MOV ...,0x27a0——错误时仍回传原始字节
}
