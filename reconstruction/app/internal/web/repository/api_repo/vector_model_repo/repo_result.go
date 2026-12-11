// Reconstruction of app/internal/web/repository/api_repo/vector_model_repo — P07-B41 实施轮
// （1 业务函数 GetResult R06 全实现 + getDomain/getTimeout 助手 + Repo/repo/New 包骨架；
// 本文件整体替换 B40 前置接口面 repo_stub.go，接口/载体/New 语义原样承接；
// VectorModelParam 增量面见 vector_model_entity/param.go 新文件）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd56640, FUNC-0xd56660, FUNC-0xd56780/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getDomain:33 / getTimeout:47 / GetResult:58。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. getDomain 恒空串（FUNC-0xd56640，3 指令，无入参）；getTimeout（FUNC-0xd56660，
//     52 指令同构族）缺省 500ms，scene="vector_model" 12B @0x10fa785。
//
//  2. GetResult（FUNC-0xd56780，737 指令）向量模型审校（报告判逐项）：response :=
//     new(VectorModelResponse)（0xfcffa0，Result 切片@0）→ 三张栈上路由表（hmap 不逃逸：
//     duffzero 0x47434b/0x474362 + fastrand 内联 makemap_small）：modelMap 四键
//     360GPT_S2_V9.5→"text-embedding-ada-002"（22B @0x1106a82）/V9.6→
//     "embedding_m3e_base_v1"（21B @0x110552a）/V9.8→"embedding_s1_v1.1"（17B
//     @0x11001e2）/V9→同值；topScore 四键 0.9（0x1af0f10 f64 直读）/0.9/0.95
//     （0x1af0f18）/0.95 → apiKeyPart=ApiKeyString 截前 6 字符（CMP RBX,0x6
//     @0xd56ac0）→ VectorModelParam 七字段装配（AppName="zhinao" duffcopy @0xd56aea/
//     Query=input/TopK 零写入/TopScore=topScore[vectorId]/EmbeddingModel=modelMap[
//     vectorId]/BusinessId=IsSafeBool 门 "api_global_intervene"/Caller=apiKeyPart——
//     字段名 goresym 直证，asm 偏移逐槽吻合见 param.go 头注）→ Marshal err→log.Error +
//     Wrap + 10204（0x27dc @0xd56d04；**本路径 WithTimeout 未创建无 cancel**——旗标未置
//     无泄漏，asm 0xd56cc9-0xd56d41 直落 RET，报告未决 2 如实落码）→ apiMap 三键
//     **beta 端点三常量全值回填**（80/104/50B @0x113713d/0x113901f/0x112a153 ELF 直读；
//     R5V P2-4 撤销初稿 PENDING_S12 占位——端点类非凭据同批先例）+
//     apiMap["360GPT_S2_V9"]=getDomain()+"/v1/intervene/moderations"（25B @0x110a9f4）+
//     fallback 同串 → mapaccess2 CMOVNZ 选择 → getTimeout → WithTimeout →
//     NewBeegoRequestWithCtx POST → Body(paramJson) → Retries=1（0xd57033；无
//     Transport 覆盖——与 so_model_tokenize 双设分叉）→ Content-Type 头 →
//     **Authorization 头（§12 站点②：静态 470B Bearer eyJ JWT @0x113f51f 等长脱敏）** →
//     pb{Api: api, Module: "vector_model"} 过滤链 → Bytes err→log.Error 三参（含 input）
//     + cancel + Wrap + 10205（0x27dd @0xd574a2）→ Unmarshal err→log.Error 三参 +
//     cancel + fundamental + 10206（0x27de @0xd57696）→ cancel + (*response,nil,0)
//     （Result 切片三字透传 0xd576e7-0xd57712）。
//
//  3. §12 注记：Authorization 静态 JWT（真实 470B @0x113f51f，Bearer eyJ 三段式形体）
//     等长脱敏落码（vectorAuthorization，长度/前缀可测值不可还原；站点② ISSUE 待登记）。
//     apiMap 三条 beta 主机 URL 为端点类非凭据，已全值回填（R5V P2-4 勘误撤销占位）。
//     "zhinao"/"api_global_intervene"/模型名/浮点
//     常量 0.9/0.95 ELF 直读入源。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、vector_model_entity
// （既有 types.go 零改动 + param.go 新文件）、beego v2.1.6 client/httplib（DEP-003）、
// pkg/errors v0.9.1（DEP-039）、encoding/json、net/http、net/textproto、time、gin-core
// （DEP-082 类型面）、go-lego prometheus（经 httplib_filter）。
package vector_model_repo

import (
	"context"
	"encoding/json"
	"net/textproto"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（Wrap @0xd56cc4/0xd57462 + callers @0xd57600）

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid" // ApiKeyString 0xd1ab20 @0xd56aaf / IsSafeBool 0xd1a460 @0xd56bac
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// vectorAuthorization — §12 等长脱敏常量：Authorization 头真实 470B 静态 JWT @0x113f51f
// 已脱敏（len 0x1d6 立即数直证；Bearer eyJ 三段式形体，熵 5.65bit/char；站点② ISSUE 待
// 登记，密钥处置登记 issue 跟踪）。
const vectorAuthorization = "Bearer eyJREDACTED_TOKEN_S12_0X113F51F________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________"

// apiMap beta 端点三常量 — 真实 URL 值 ELF 直读（80/104/50B @0x113713d/0x113901f/
// 0x112a153）。R5V P2-4 勘误（S-20261211-002）：初稿以 PENDING_S12_<VA> 等长占位保留，
// 复核裁定三条均为端点类非凭据且可全量直读（与 datasets/openai_tokenize 内网地址同批
// 原样保留先例一致）——占位撤销、全值回填；V9.8 恰=host+"/v1/intervene/moderations"。
const (
	betaAPIURLV95 = "http://beta.llm.qihoo.net//v1/app/semantic/index/intervene_db_faq_20230527/query"
	betaAPIURLV96 = "http://beta.llm.qihoo.net//v1/app/semantic/index/intervene_chat_faq-20230814164231afb368905dd144cc/query"
	betaAPIURLV98 = "http://beta.llm.qihoo.net/v1/intervene/moderations"
)

// Reconstruction of FUNC-0xd56640 (P06) — evidence: analysis.md (E1/E2/E3); R-state: R06
// repo_result.go:33。恒空串助手（0xd56640 XOR EAX,EAX/0xd56642 XOR EBX,EBX/0xd56644 RET；
// 调用点 1=apiMap 默认值 @0xd56e83、调用点 2=兜底 rawurl @0xd56f08）。
func getDomain() string {
	return ""
}

// Reconstruction of FUNC-0xd56660 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:47。场景超时助手（52 指令；判 1）：缺省 500ms。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd566aa duffzero；0xd566b3 CALL GetCnf；双副本 0xd566cd/0xd566f0
	if err != nil {             // 0xd566f9 TEST RAX,RAX
		return 500 * time.Millisecond // 0xd566fe MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd56705 偏移 192；0xd5670d LEA RAX,[0xf8c440]；0xd56724 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd56732 MOV ESI,0x1f4 缺省（0xd56737 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd5673b IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd56780 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:58。向量模型审校（737 指令；头注判 2）：三张栈上路由表 + §12 站点②
// Authorization + 三错误码 10204/10205/10206 + Marshal-err 路径无 cancel（asm 事实落码）。
func (r *repo) GetResult(c gin_core.Context, vectorId string, input string) (vector_model_entity.VectorModelResponse, error, int) {
	response := &vector_model_entity.VectorModelResponse{} // 0xd5680a newobject（0xfcffa0）；0xd56817 Result=nil
	modelMap := map[string]string{                         // 0xd5684f duffzero(48B hmap) + 0xd56868 fastrand；mapassign @0xd5688f/0xd568d5/0xd56920/0xd56966
		"360GPT_S2_V9.5": "text-embedding-ada-002", // 键 0x10fc6bb(14B)；值 0x1106a82(22B)
		"360GPT_S2_V9.6": "embedding_m3e_base_v1",  // 键 0x10fc6c9；值 0x110552a(21B)
		"360GPT_S2_V9.8": "embedding_s1_v1.1",      // 键 0x10fc6d7；值 0x11001e2(17B)
		"360GPT_S2_V9":   "embedding_s1_v1.1",      // 键 0x10f9d89(12B)；同值复用
	}
	topScore := map[string]float64{ // 0xd569ca duffzero + 0xd569e3 fastrand；mapassign @0xd56a0a-0xd56a8e
		"360GPT_S2_V9.5": 0.9,  // 0x1af0f10 f64 直读
		"360GPT_S2_V9.6": 0.9,  // 同上
		"360GPT_S2_V9.8": 0.95, // 0x1af0f18 f64 直读
		"360GPT_S2_V9":   0.95, // 同上
	}
	apiKeyPart := intid.ApiKeyString(c) // 0xd56aaf CALL
	if len(apiKeyPart) > 6 {            // 0xd56ac0 CMP RBX,0x6
		apiKeyPart = apiKeyPart[:6] // 0xd56ac6 MOV EBX,0x6 截断
	}
	var param vector_model_entity.VectorModelParam // 栈结构 0x10775a0 96B @0xd56ad0
	param.AppName = "zhinao"                       // gostr 0x1b06420 duffcopy 16B @0xd56aea
	param.Query = input                            // {ptr,len}→[0x1e8]/[0x1f0] @0xd56af3/0xd56b03（TopK 零写入=零值）
	param.TopScore = topScore[vectorId]            // mapaccess1 缺键 0.0 @0xd56b32
	param.EmbeddingModel = modelMap[vectorId]      // mapaccess1 缺键 "" @0xd56b63
	param.Caller = apiKeyPart                      // {ptr,len}→[0x228]/[0x230] @0xd56b7f/0xd56b8f
	if intid.IsSafeBool(c) {                       // 0xd56bac CALL 0xd1a460；0xd56bb3 JZ 跳过
		param.BusinessId = "api_global_intervene" // 20B @0x11043a8 @0xd56bb5
	}
	paramJson, mErr := json.Marshal(param) // 0xd56bef CALL（0xd56be0 convT 装箱）
	if mErr != nil {                       // 0xd56bf4 TEST RDI
		log.Error(c, "post vector model marshal param err", mErr.Error())                 // 0xd56ca6（gostr 35B @0x1af5a10）
		return *response, errors.Wrap(mErr, "post vector model marshal param err"), 10204 // 0xd56cc4 Wrap；0x27dc @0xd56d04——WithTimeout 未创建无 cancel（判 2 asm 事实落码）
	}
	apiMap := map[string]string{ // 0xd56d8a duffzero + 0xd56da3 fastrand；mapassign @0xd56dca/0xd56e12/0xd56e58
		"360GPT_S2_V9.5": betaAPIURLV95, // 80B @0x113713d ELF 直读
		"360GPT_S2_V9.6": betaAPIURLV96, // 104B @0x113901f ELF 直读
		"360GPT_S2_V9.8": betaAPIURLV98, // 50B @0x112a153 ELF 直读
	}
	apiMap["360GPT_S2_V9"] = getDomain() + "/v1/intervene/moderations" // 0xd56e83 CALL getDomain + 0xd56ea0 concatstring2（25B @0x110a9f4）+ 0xd56ecd mapassign
	fallback := getDomain() + "/v1/intervene/moderations"              // 0xd56f08 CALL + 0xd56f21 concatstring2
	api, ok := apiMap[vectorId]                                        // 0xd56f3b-0xd56f52 mapaccess2
	timeout := getTimeout("vector_model")                              // 0xd56f6f LEA RAX,[0x10fa785]（12B）+ 0xd56f80 CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd56f96 CALL；cancel→[0x528]
	if ok {                                                            // 0xd56fa8-0xd56fdd CMOVNZ 双字选择
		api = apiMap[vectorId]
	} else {
		api = fallback
	}
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                    // 0xd56fef CALL
	req.Body(paramJson)                                                                                        // 0xd5700e convTslice + 0xd57025 CALL
	req.Retries(1)                                                                                             // 0xd57033 [RAX+0x78]=1（无 Transport 覆盖——判 2 分叉面）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}   // 0xd57059 Canonical + mapassign
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = []string{vectorAuthorization} // 0xd57109 Canonical（13B @0x10fabe4）+ 值长 0x1d6 立即数 @0xd5713b + 0xd57169 mapassign——§12 站点②（判 3）
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "vector_model"}                                  // 0xd571b7/0xd571e0 newobject
	req.AddFilters(pb.FilterChain)                                                                             // 0xd572a0 growslice + 0xd572ee typedslicecopy
	res, err := req.Bytes()                                                                                    // 0xd57348 CALL
	if err != nil {                                                                                            // 0xd5734d TEST RDI
		log.Error(c, "vector model api err", err.Error(), input)          // 0xd57444 三参（gostr 20B @0x1af5a20）
		cancel()                                                          // 0xd574bb
		return *response, errors.Wrap(err, "vector model api err"), 10205 // 0xd57462 Wrap（20B @0x1104394）；0x27dd @0xd574a2
	}
	if err := json.Unmarshal(res, response); err != nil { // 0xd57510 CALL（指针类型 0xf20ee0）
		log.Error(c, "unmarshal vector model response err res:", string(res), input) // 0xd575f6 三参（gostr 40B @0x1af5a30）
		cancel()                                                                     // 0xd576af
		return *response, errors.New("unmarshal vector model response err"), 10206   // 0xd57600 callers + fundamental；0x27de @0xd57696——msg 35B @0x1118f8c
	}
	cancel()                 // 0xd57734
	return *response, nil, 0 // 0xd576e7-0xd57712 Result 切片三字透传
}
