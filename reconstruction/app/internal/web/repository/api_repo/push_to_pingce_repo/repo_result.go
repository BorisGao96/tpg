// Reconstruction of app/internal/web/repository/api_repo/push_to_pingce_repo — P07-B41 实施轮
// （1 业务函数 PushToPingCe R06 全实现 + getDomain/getTimeout 助手 + Repo/repo/New 包骨架；
// 本文件整体替换 B40 前置接口面 repo_stub.go，接口/载体/New 语义原样承接）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd42520, FUNC-0xd42540, FUNC-0xd42660/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getDomain:23 / getTimeout:41 / PushToPingCe:52。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. getDomain 恒空串（FUNC-0xd42520，3 指令，入参 c 整体被忽略——带 c 形参的常量函数，
//     与 pot 配置查表版同名不同形）；getTimeout（FUNC-0xd42540，52 指令同构族）缺省
//     500ms，scene="push_to_pingce" 14B @0x10fc6ad。
//
//  2. PushToPingCe（FUNC-0xd42660，865 指令）评 push 上行（报告判逐项）：
//     response := new(PushToPingCeResponse)（0xff5a40）→ getDomain(c)（恒 ""）→ api=
//     domain+"/v1/openapi-pingce/third-pingce-data-add"（40B @0x1120267）→ logger.Info
//     ("push to pingce api:", api) → url.Values 栈上 8 键表单：source="2"（1B @0x1aeddb0）/
//     source2（入参）/ts=FormatInt(Unix,10)/prompt=ParamMessageString/qid=ParamUserString/
//     model_type=ModelString/reply=CompletionReplyRstString/apikey=ApiKeyString 截前 16
//     字符（0xd42ea0 CMP RBX,0x10）→ getTimeout → WithTimeout → NewBeegoRequestWithCtx
//     POST → Body(qs.Encode()) → Content-Type "application/x-www-form-urlencoded"
//     （33B @0x11150c5）→ **PingceOpenapiToken 头（§12 站点①：静态 17B @0x11001d1 等长
//     脱敏）** → pb{Api: api, Module: "push_to_pingce"} 过滤链 → Bytes err→log.Error +
//     cancel + 返回零值 response（err 恒 nil、码恒 0）→ Unmarshal err→log.Error + cancel +
//     零值返回 → Errno==0→Info("push to pingce suc ")+cancel+返回；Errno!=0→Error
//     ("unmarshal push to pingce response code not zero res:")+cancel+返回——**三返回值
//     error 恒 nil/int 恒 0，四路径逐坐标直证**（0xd43421-2a/0xd43578-81/0xd43698-a1/
//     0xd437b0-c9 err iface 清零 + [RSP+0x48]=0），业务结果全在 Response.Errno 透传。
//
//  3. §12 注记：PingceOpenapiToken 头值（真实 17B `apikey_<10位数字>` 形体 @0x11001d1）
//     等长脱敏落码（pingceOpenapiToken，长度可测值不可还原）；表单 apikey 键值经截断
//     ≤16 字符为二进制事实如实落码。本文件无内网地址。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、push_to_pingce_entity
// （既有交付面零改动）、beego v2.1.6 client/httplib（DEP-003）、strconv、net/http、
// net/textproto、net/url、time、gin-core（DEP-082 类型面）、go-lego prometheus（经
// httplib_filter）。
package push_to_pingce_repo

import (
	"context"
	"encoding/json"
	"net/textproto"
	"net/url"
	"strconv"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid" // ParamMessageString 0xd17d20/ParamUserString 0xd18420/ModelString 0xd1b120/CompletionReplyRstString 0xd184e0/ApiKeyString 0xd1ab20
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// pingceOpenapiToken — §12 等长脱敏常量：PingceOpenapiToken 头真实 17B 静态值 @0x11001d1
// 已脱敏（形体 `apikey_<10位数字>`，值长 0x11=17 立即数直证；站点① ISSUE 待登记，
// 密钥处置登记 issue 跟踪）。
const pingceOpenapiToken = "REDACTED_0X11001D"

// Reconstruction of FUNC-0xd42520 (P06) — evidence: analysis.md (E1/E2/E3); R-state: R06
// repo_result.go:23。恒空串助手（0xd42520 XOR EAX,EAX/0xd42522 XOR EBX,EBX/0xd42524 RET；
// 入参 c 被忽略——带形参常量函数，判 1）。
func getDomain(c gin_core.Context) string {
	return ""
}

// Reconstruction of FUNC-0xd42540 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:41。场景超时助手（52 指令；判 1）：缺省 500ms。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd4258a duffzero；0xd42593 CALL GetCnf；双副本 0xd425ad/0xd425d0
	if err != nil {             // 0xd425d9 TEST RAX,RAX
		return 500 * time.Millisecond // 0xd425de MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd425e5 偏移 192；0xd425ed LEA RAX,[0xf8c440]；0xd42604 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd42612 MOV ESI,0x1f4 缺省（0xd42617 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd4261b IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd42660 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:52。评 push 上行（865 指令；头注判 2）：POST form 表单 8 键 + §12 站点①
// Token 头 + 四路径 err 恒 nil/码恒 0（asm 逐出口直证）。
func (r *repo) PushToPingCe(c gin_core.Context, source2 string) (push_to_pingce_entity.PushToPingCeResponse, error, int) {
	response := &push_to_pingce_entity.PushToPingCeResponse{}  // 0xd426da newobject（0xff5a40）；0xd426e7 [RAX+8]=0
	domain := getDomain(c)                                     // 0xd42700 CALL（恒 ""，判 1）
	api := domain + "/v1/openapi-pingce/third-pingce-data-add" // 0xd42708 LEA RDI,[0x1120267]（40B）+ 0xd42719 concatstring2
	log.NewLogger(c).Info("push to pingce api:", api)          // 0xd42740 NewLogger + 0xd427c1 zap Info（gostr 19B @0x1af5890）
	qs := url.Values{}                                         // 0xd427e1-0xd42823 栈上 hmap（duffzero 0x474334 48B + fastrand 内联 makemap_small）
	qs["source"] = []string{"2"}                               // 0xd4284b mapassign；值 "2" 1B @0x1aeddb0 @0xd428df
	qs["source2"] = []string{source2}                          // 0xd42906 mapassign；键 @0x10f4698
	t := time.Now()                                            // 0xd429b2 CALL
	qs["ts"] = []string{strconv.FormatInt(t.Unix(), 10)}       // 0xd42a07 FormatInt(base10)；键 @0x10e8e2b
	qs["prompt"] = []string{intid.ParamMessageString(c)}       // 0xd42af0 CALL；键 @0x10f2dac
	qs["qid"] = []string{intid.ParamUserString(c)}             // 0xd42bd9 CALL；键 @0x10e9ab4
	qs["model_type"] = []string{intid.ModelString(c)}          // 0xd42cc0 CALL；键 @0x10f86be
	qs["reply"] = []string{intid.CompletionReplyRstString(c)}  // 0xd42dac CALL；键 @0x10eeed1
	apiKeyPart := intid.ApiKeyString(c)                        // 0xd42e92 CALL → ptr [0xe8]
	if len(apiKeyPart) > 16 {                                  // 0xd42ea0 CMP RBX,0x10
		apiKeyPart = apiKeyPart[:16] // 0xd42ea6 MOV EBX,0x10 截断（判 3：防整钥上行）
	}
	qs["apikey"] = []string{apiKeyPart}                                                                                       // 0xd42eba 键 @0x10f2db2；值 len [0x80]
	timeout := getTimeout("push_to_pingce")                                                                                   // 0xd42f7e LEA RAX,[0x10fc6ad]（14B）+ 0xd42f8a CALL
	ctx, cancel := context.WithTimeout(context.Background(), timeout)                                                         // 0xd42fa0 CALL；cancel→[0x378]
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                                   // 0xd42fcf CALL
	req.Body(qs.Encode())                                                                                                     // 0xd42fe4 CALL Values.Encode(0x58e200) + 0xd43000 CALL Body
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/x-www-form-urlencoded"} // 0xd4302b Canonical + 值 33B @0x11150c5 + 0xd43085 mapassign
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("PingceOpenapiToken")] = []string{pingceOpenapiToken}            // 0xd430e1 Canonical（键 18B @0x1101605）+ 值长 0x11 立即数 @0xd43116 + 0xd43147 mapassign——§12 站点①（判 3）
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "push_to_pingce"}                                               // 0xd431a0/0xd431c0 newobject
	req.AddFilters(pb.FilterChain)                                                                                            // 0xd43281 growslice + 0xd432d8 typedslicecopy
	res, err := req.Bytes()                                                                                                   // 0xd43338 CALL 0xd0a560
	if err != nil {                                                                                                           // 0xd43340 TEST RDI
		log.Error(c, "push to pingce err:", err.Error()) // 0xd433f1（gostr 19B @0x1af58a0）
		cancel()                                         // 0xd43443——返回 response 当前零值（判 2 四路径之一）
		return *response, nil, 0                         // err iface 清零 0xd43421-2a + [RSP+0x48]=0
	}
	if err := json.Unmarshal(res, response); err != nil { // 0xd43498 CALL（指针类型 0xf20c20）
		log.Error(c, "unmarshal push to pingce response err res:", string(res)) // gostr 42B @0x1af58b0 + 0xd43780 log.Error
		cancel()                                                                // 0xd437d2
		return *response, nil, 0                                                // 0xd437b0-c9
	}
	if response.Errno == 0 { // 0xd434b1 CMP qword [RCX],0x0
		log.NewLogger(c).Info("push to pingce suc ", string(res)) // 0xd435e3 NewLogger + 0xd43668 Info（gostr 19B @0x1af58d0）
		cancel()                                                  // 0xd436ba
		return *response, nil, 0                                  // 0xd43698-a1
	}
	log.Error(c, "unmarshal push to pingce response code not zero res:", string(res)) // Errno!=0 分支（gostr 52B @0x1af58c0）+ 0xd43548 log.Error
	cancel()                                                                          // 0xd4359a
	return *response, nil, 0                                                          // 0xd43578-81
}
