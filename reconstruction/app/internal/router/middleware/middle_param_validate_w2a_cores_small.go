// Reconstruction of app/internal/router/middleware — param_validate 第二波 A2 批（小核心组）：
// CreateMessage/CreateThread/List 族 5 个 check 核心 R06 落码（asm-first 逐语义恢复）。
//
// 范围（5 函数，字节升序；analysis/function_reports 五件套为依据面，disassembly.asm 为
// 唯一裁决面）：
//
//	checkParamForCreateMessage   FUNC-0xe82820（槽位 1792B/352 指令；middle_param_validate.go:3770）
//	checkParamForCreateThread    FUNC-0xe81de0（槽位 1920B/378；3713）
//	checkParamForListAssistants  FUNC-0xe7fe20（槽位 2176B/402；3545）
//	checkParamForListRuns        FUNC-0xe86340（槽位 2176B/402；4060）
//	checkParamForListMessages    FUNC-0xe831e0（槽位 2272B/413；3819）
//
// 五核共性骨架（E2 逐件落注）：body 读 + 三次回卷（bytes.NewBuffer/io.NopCloser 常量族
// 0x100a7e0/0x1af6aa0/0xfa5fa0/0x1009ee0/0xffca80/0x1afb398/0x1afb3c0 五函数全同）、绑定
// 失败路（log.Error(c, err.Error(), c.Mid()) → 400/1001/"请检查参数类型和必传参数"
// 36B@0x11199dc）、违例公共尾（log.Error(c, "check param range not allow ", reason) 经静态
// 串头 0x1af1a40 → 400/1001/reason 回传）、json.Marshal 规范化回写 req.Body、放行
// (200,0,"")。绑定失败路不回卷（五核控制流全同：TEST err 先行短路）。
//
// asm 裁决差异（对照 Create* 全链核 checkParam@0xe5f600）：
//   - 五核全函数无 admManageApi 调用：无 GetKeyInfo、无模型白名单、无 Range 助手、
//     无 500/codeText 路（List 族 Range 逻辑内联，无独立 checkParamRangeForList* 函数）；
//   - Create 双核绑定 fun[50] ShouldBindJSON（itab+0x1a8），List 三核绑定 fun[52]
//     ShouldBindQuery（itab+0x1b8，fun[52]=0x1b8-0x18=0x1a0/8=52 ✓）；
//   - Role/Order 枚举为编译器内联立即数比较（0x72657375 "user"、0x6e61747369737361+'t'
//     "assistant"、word 0x7361+'c' "asc"、dword 0x63736564 "desc"，全无 memequal）；
//   - limit 默认 0→20（0x14）、有效域 [1,100]（DEC + CMP 0x63 + JBE 无符号融合：
//     limit-1 ≤ 99 unsigned ⟺ [1,100]，负值下溢拒收同义）；order 默认 ""→"desc"
//     （4B@0x10ea577）。
//
// ELF 字面量逐串直读复核（VA 换算 program header）：
//
//	36B@0x11199dc="请检查参数类型和必传参数"；38B@0x111c944="role参数取值应为user或assistant"；
//	25B@0x1109d42="content参数不能为空"；45B@0x1125275="limit参数应大于等于1，小于等于100"；
//	33B@0x1115482="order参数应取值asc或者desc"；4B@0x10ea577="desc"；
//	静态串头 0x1af1a30={0x110df7b,28}="check param model not allow:"、
//	0x1af1a40={0x110df97,28}="check param range not allow "（含尾空格）。
//
// 报告-vs-asm 勘误（asm 直证）：
//
//	e81de0 报告「回卷②先于错误分支判定，与 e7e4e0 错误路内回卷不同，语义等价」——asm
//	TEST RAX,RAX @0xe81fe5 / JNZ 0xe8213a 先行短路，绑定失败路（0xe8213a-0xe82254）不含
//	回卷；回卷②（0xe81fee-0xe8210a）仅成功路执行，与 e82820/e7fe20/e86340/e831e0 控制流
//	全同（报告所列布局差异不存在于控制流层）。
//	e81de0 报告「Messages []*CreateMessageParam」——循环步长 0x20 且 Role/Content 直接读
//	elem+0x00/+0x08/+0x18（0xe82492-0xe824d5），为 32B 值元素切片；与 A1 批 e85d00 裁决、
//	GoReSym Slice 0xf2cec0 `[]entity.CreateMessageParam` 及 entity 交付面一致。
//	模板面 middleware_handlers.go:633 log.Error 首参 27B 无尾空格——asm 静态串头 0x1af1a40
//	ELF 直读为 28B 含尾空格（"check param range not allow "），本批按 ELF 字节落码；模板面
//	字节漂移属既有交付面，非本批范围（未改动）。
//
// Content 校验不对称（E2 实证，同构保留）：e82820 单条消息仅 Role 枚举（Content 仅由绑定层
// binding:"required" 承接）；e81de0 循环内 Role 枚举 + Content len==0 拒绝；A1 批 e85d00
// （ThreadAndRun 助手）Role 枚举无 Content 检查。空 messages 数组放行（循环零次，无
// "messages参数不能为空数组" 门——asm 无对应比较）。
//
// List 族三元组关系（E2）：e7fe20/e86340 指令级同构双胞胎（402 指令；身份操作数差异：
// param 0x1042860/*0xf169a0 vs 0x1042920/*0xf16a20，callee rel32 重算）；e831e0 同骨架 +
// RunId 透传搬运 +11 指令（param 0x1056a00/*0xf169e0；RunId@+0x38 不校验，仅随值拷贝携带）。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 五个同名受控占位（checkParamForListAssistants/
// checkParamForCreateThread/checkParamForCreateMessage/checkParamForListMessages/
// checkParamForListRuns）须随本轮摘除（占位摘除统一由主会话执行），否则包级重复声明；
// 编译验证轮以独立 harness 副本摘占位完成（主仓 cores_w2.go 未触碰）。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"

	"app/internal/pkg/log"
	"app/internal/web/service/assistants_service/entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamForCreateMessage — FUNC-0xe82820（middle_param_validate.go:3770；body 1786B
// 0xe82820..0xe82f1a excl/槽位 1792B；352 指令）。调用方 wrapper 闭包 FUNC-0xe825e0
// @0xe82a17。body-简核：绑定 + 单条 Role 枚举 + 规范化回写；无 GetKeyInfo/无白名单
// （asm 全函数无 admManageApi 槽位）。报告-vs-asm 逐项复核一致（role 内联双立即数、
// Content 无独立检查，E5 三方一致）。
func (m *middleware) checkParamForCreateMessage(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe8284a；读体分支内重取 0xe8286d）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP qword,0 @0xe82856）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe82895）+ io.ReadAll 0x481b20（0xe828a2）；err 两丢弃位
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（newobject bytes.Buffer 0x100a7e0 @0xe828e0 + NopCloser itab 0x1afb398/0x1afb3c0 @0xe82972/0xe829b4）
	reply := &entity.CreateMessageParam{}               // newobject 0xfeec40（0xe829e4/0xe829eb；32B/ptrdata 0x18）；*型 0xf168a0
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe82a0f→CALL 0xe82a2b）
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe82a3d）；Mid fun[27]@itab+0xf0（0xe82a63）；log.Error 0xd1bea0（0xe82b24，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9 + 36B@0x11199dc（0xe82b29-0xe82b3a）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))    // 原始体二次还原（0xe82b48-0xe82c5f；仅成功路执行）
	if reply.Role != "user" && reply.Role != "assistant" { // len==4 dword 0x72657375（CMP RDX,4 @0xe82c72 / CMP dword,0x72657375 @0xe82c78）/ len==9 qword 0x6e61747369737361 + byte 't'（0xe82c82-0xe82c9b）——内联立即数比较，无 memequal
		log.Error(c, "check param range not allow ", "role参数取值应为user或assistant") // 静态串头 0x1af1a40（0xe82d0d，ELF {0x110df97,28} 含尾空格）+ convTstring 38B@0x111c944（0xe82ca7/0xe82d22）；log.Error（0xe82d71）
		return 400, 1001, "role参数取值应为user或assistant"                             // 0x190/0x3e9 + 同串回传（0xe82d76-0xe82d85）
	}
	pJson, _ := json.Marshal(*reply)                // 32B 值拷贝 [RSP+0xc8..0xe8]（0xe82cbe-0xe82cd6）+ convT 0x40fac0（0xe82da2）+ json.Marshal 0x521c60（0xe82db1）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③ 规范化回写（0xe82ddc-0xe82eda）
	return 200, 0, ""                               // 0xc8/0/0（0xe82ede-0xe82ee7）
}

// checkParamForCreateThread — FUNC-0xe81de0（middle_param_validate.go:3713；body 1892B
// 0xe81de0..0xe82544 excl/槽位 1920B；378 指令）。调用方 wrapper 闭包 FUNC-0xe81ba0
// @0xe81fd7。body-简核：绑定 + messages 循环逐条 Role 枚举 + Content 非空（对照 e82820
// 无 Content 检查）；无 GetKeyInfo/无白名单。绑定失败路不回卷（报告「回卷②先于错误判定」
// 勘误见文件头注）；双违例 + 循环穷尽三路汇入单一公共尾（TEST AL @0xe82255，单 log.Error
// 位点 0xe822e4 + 单返回位点 0xe822e9）——源级以 hitRange 标记 + break 同构。
func (m *middleware) checkParamForCreateThread(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe81e0a；读体分支内重取 0xe81e2d）
	var bodyBytes []byte
	if req.Body != nil { // 0xe81e16
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe81e55）+ io.ReadAll 0x481b20（0xe81e62）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe81e8d-0xe81fa0）
	reply := &entity.CreateThreadParam{}                // newobject 0xfc78a0（0xe81fa4/0xe81fab；24B）；*型 0xf16920
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe81fc7→CALL 0xe81fe3）
		log.Error(c, err.Error(), c.Mid()) // 0xe82141/0xe82167/0xe82231
		return 400, 1001, "请检查参数类型和必传参数"   // 36B@0x11199dc（0xe82236-0xe82247）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe81fee-0xe8210a；仅成功路执行）
	hitRange := false                                   // 公共尾标记（AL，TEST AL,AL @0xe82255）
	reason := ""
	for _, msg := range reply.Messages { // 切片 [reply+0x00] ptr/[reply+0x08] len（0xe8211a/0xe82116）；len==0 直跳公共尾放行（0xe82120/0xe82123）；元素 32B 值拷贝步长 LEA [R8+0x20]（0xe82483）——报告「*CreateMessageParam 指针」勘误见文件头注
		if msg.Role != "user" && msg.Role != "assistant" { // Role@elem+0x00/+0x08：len==4 dword 0x72657375（0xe82499/0xe8249f）/ len==9 qword 0x6e61747369737361 + byte 't'（0xe824a8-0xe824c2）——内联立即数，无 memequal
			hitRange = true                     // EAX=1（0xe824dc）
			reason = "role参数取值应为user或assistant" // 38B@0x111c944（0xe824e6）
			break                               // JMP 0xe82255 公共尾（0xe824ed）
		}
		if len(msg.Content) == 0 { // Content@elem+0x18（CMP qword,0 @0xe824d0）——e82820 无此检查，同族校验深度不对称 E2 实证
			hitRange = true          // 0xe824f5
			reason = "content参数不能为空" // 25B@0x1109d42（0xe824ff）
			break                    // 0xe82506
		}
	}
	if hitRange {
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe82282）+ convTstring（0xe82297）；log.Error 0xd1bea0（0xe822e4）
		return 400, 1001, reason                             // 0x190/0x3e9 + reason 回传（0xe822e9-0xe822f8）
	}
	pJson, _ := json.Marshal(*reply)                // 24B 值拷贝 [RSP+0xc8..0xd8]（0xe82306-0xe8231a）+ convTslice 0x40fdc0（0xe8232a）+ json.Marshal 0x521c60（0xe82339）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe82364-0xe8246a）
	return 200, 0, ""                               // 0xc8/0/0（0xe8246e-0xe82477）
}

// checkParamForListAssistants — FUNC-0xe7fe20（middle_param_validate.go:3545；body 2170B
// 0xe7fe20..0xe8069a excl/槽位 2176B；402 指令）。调用方 wrapper 闭包 FUNC-0xe7fbe0
// @0xe7ff12。List 族基准核：ShouldBindQuery 绑定（GET 查询串）+ limit 默认 20/区间 [1,100]
// + order 默认 "desc"/枚举 {asc,desc}（内联立即数）；After/Before 不校验透传；无
// GetKeyInfo/无白名单。limit/order 双违例 + 放行三路汇入单一公共尾（TEST AL @0xe80460，
// 单 log.Error 位点 0xe804f1 + 单返回位点 0xe80500）；asm 在各出口前置 56B 值拷贝
// （[RSP+0xc8..0xf8] 暂存 → 公共尾 [RSP+0x100..0x130] 0xe8041f-0xe80457），源级以
// replyNew 值拷贝同构。
func (m *middleware) checkParamForListAssistants(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe7fe4d；读体分支内重取 0xe7fe72）
	var bodyBytes []byte
	if req.Body != nil { // 0xe7fe59
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe7fe9a）+ io.ReadAll 0x481b20（0xe7fea7）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7fed2-0xe7ffe1）
	reply := &entity.ListAssistantsParam{}              // newobject 0x1042860（0xe7ffe5/0xe7ffec；56B）；*型 0xf169a0
	if err := c.ShouldBindQuery(reply); err != nil {    // ★fun[52]@itab+0x1b8（0xe80001→CALL 0xe8001d）——查询串绑定，非 JSON
		log.Error(c, err.Error(), c.Mid()) // 0xe80030/0xe80056/0xe80117
		return 400, 1001, "请检查参数类型和必传参数"   // 36B@0x11199dc（0xe8011c-0xe8012d）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe8013b-0xe80252；仅成功路执行）
	if reply.Limit == 0 {                               // 0xe802b1 CMP [RSP+0x138],0
		reply.Limit = 20 // 0xe802bc MOV 0x14
	}
	hitRange := false // 公共尾标记（AL，TEST AL,AL @0xe80460；DWARF 局部名 hitRange）
	reason := ""
	if reply.Limit < 1 || reply.Limit > 100 { // asm DEC RCX + CMP 0x63 + JBE 无符号融合（0xe802d0-0xe802d7）：limit-1 ≤ 99 unsigned ⟺ limit ∈ [1,100]，负值下溢拒收同义
		hitRange = true                  // EAX=1（0xe80319）
		reason = "limit参数应大于等于1，小于等于100" // 45B@0x1125275（0xe80323）
	} else {
		if reply.Order == "" { // 0xe8032f CMP [RSP+0x148],0
			reply.Order = "desc" // LEA 0x10ea577 + len 4（0xe8033a/0xe80349）
		}
		if reply.Order != "asc" && reply.Order != "desc" { // len==3 word 0x7361 + byte 'c'（0xe80365-0xe80376）/ len==4 dword 0x63736564（0xe80378-0xe80384）——内联立即数，无 memequal
			hitRange = true                // 0xe8040e
			reason = "order参数应取值asc或者desc" // 33B@0x1115482（0xe80418）
		}
	}
	replyNew := *reply // asm 公共尾前置 56B 值拷贝（违例路亦拷贝 @0xe802d9/0xe803ce 段，公共尾 0xe8041f-0xe80457 暂存→终槽）
	if hitRange {
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe8048d）+ convTstring（0xe804a2）；log.Error 0xd1bea0（0xe804f1）
		return 400, 1001, reason                             // 0x190/0x3e9 + reason 回传（0xe804f6-0xe80505）
	}
	pJson, _ := json.Marshal(replyNew)              // convT 0x40fac0（0xe80522）+ json.Marshal 0x521c60（0xe80531）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe8055c-0xe8065a）
	return 200, 0, ""                               // 0xc8/0/0（0xe8065e-0xe80667）
}

// checkParamForListRuns — FUNC-0xe86340（middle_param_validate.go:4060；body 2170B
// 0xe86340..0xe86bba excl/槽位 2176B；402 指令）。调用方 wrapper 闭包 FUNC-0xe86100
// @0xe86351。与 e7fe20 指令级同构双胞胎（E2 逐段复核：常量集/CALL 目标集/控制流全同，
// 仅身份操作数 param 0x1042920/*0xf16a20 与栈偏移/rel32 平移差异——报告归一化口径置信 A
// 采纳并逐段落注）。
func (m *middleware) checkParamForListRuns(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe8636d；读体分支内重取 0xe86392）
	var bodyBytes []byte
	if req.Body != nil { // 0xe86379
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe863ba）+ io.ReadAll 0x481b20（0xe863c7）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe863f2-0xe86501）
	reply := &entity.ListRunsParam{}                    // newobject 0x1042920（0xe86505/0xe8650c）；*型 0xf16a20
	if err := c.ShouldBindQuery(reply); err != nil {    // fun[52]@itab+0x1b8（0xe86521→CALL 0xe8653d）
		log.Error(c, err.Error(), c.Mid()) // 0xe86550/0xe86576/0xe86637
		return 400, 1001, "请检查参数类型和必传参数"   // 36B@0x11199dc（0xe8663c-0xe8664d）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe8665b-0xe86772；仅成功路执行）
	if reply.Limit == 0 {                               // 0xe867d1
		reply.Limit = 20 // 0xe867dc MOV 0x14
	}
	hitRange := false // 公共尾标记（TEST AL,AL @0xe86980）
	reason := ""
	if reply.Limit < 1 || reply.Limit > 100 { // DEC + CMP 0x63 + JBE（0xe867f0-0xe867f7）
		hitRange = true                  // 0xe86839
		reason = "limit参数应大于等于1，小于等于100" // 45B@0x1125275（0xe86843）
	} else {
		if reply.Order == "" { // 0xe8684f
			reply.Order = "desc" // LEA 0x10ea577 + len 4（0xe8685a/0xe86869）
		}
		if reply.Order != "asc" && reply.Order != "desc" { // word 0x7361+'c'（0xe86885-0xe86896）/ dword 0x63736564（0xe86898-0xe868a4）
			hitRange = true                // 0xe8692e
			reason = "order参数应取值asc或者desc" // 33B@0x1115482（0xe86938）
		}
	}
	replyNew := *reply // 值拷贝同构（违例路 @0xe867f9/0xe868ee 段，公共尾 0xe8693f-0xe86977）
	if hitRange {
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe869ad）；log.Error（0xe86a11）
		return 400, 1001, reason                             // 0xe86a16-0xe86a25
	}
	pJson, _ := json.Marshal(replyNew)              // convT + json.Marshal（0xe86a42/0xe86a51）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe86a7c-0xe86b7a）
	return 200, 0, ""                               // 0xc8/0/0（0xe86b7e-0xe86b87）
}

// checkParamForListMessages — FUNC-0xe831e0（middle_param_validate.go:3819；body 2258B
// 0xe831e0..0xe83ab2 excl/槽位 2272B；413 指令）。调用方 wrapper 闭包 FUNC-0xe82fa0
// @0xe832d2。e7fe20 同骨架 + RunId 透传（param 72B：RunId@+0x38 不校验，仅随值拷贝携带
// @0xe8364d/0xe83651 [RCX+0x38]→[RSP+0x190]）；limit/order 判据与违例串与两兄弟全同。
func (m *middleware) checkParamForListMessages(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe8320d；读体分支内重取 0xe83232）
	var bodyBytes []byte
	if req.Body != nil { // 0xe83219
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe8325a）+ io.ReadAll 0x481b20（0xe83267）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe83292-0xe833a1）
	reply := &entity.ListMessagesParam{}                // newobject 0x1056a00（0xe833a5/0xe833ac；72B/ptrdata 0x40）；*型 0xf169e0
	if err := c.ShouldBindQuery(reply); err != nil {    // fun[52]@itab+0x1b8（0xe833c1→CALL 0xe833dd）
		log.Error(c, err.Error(), c.Mid()) // 0xe833f0/0xe83416/0xe834d7
		return 400, 1001, "请检查参数类型和必传参数"   // 36B@0x11199dc（0xe834dc-0xe834ed）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe834fb-0xe83612；仅成功路执行）
	if reply.Limit == 0 {                               // 0xe83686 CMP [RSP+0x158],0
		reply.Limit = 20 // 0xe83691 MOV 0x14
	}
	hitRange := false // 公共尾标记（TEST AL,AL @0xe83877）
	reason := ""
	if reply.Limit < 1 || reply.Limit > 100 { // DEC + CMP 0x63 + JBE（0xe836a5-0xe836ac）
		hitRange = true                  // 0xe836fe
		reason = "limit参数应大于等于1，小于等于100" // 45B@0x1125275（0xe83708）
	} else {
		if reply.Order == "" { // 0xe83714
			reply.Order = "desc" // LEA 0x10ea577 + len 4（0xe8371f/0xe8372e）
		}
		if reply.Order != "asc" && reply.Order != "desc" { // word 0x7361+'c'（0xe8374a-0xe8375b）/ dword 0x63736564（0xe83760-0xe8376c）
			hitRange = true                // 0xe83816
			reason = "order参数应取值asc或者desc" // 33B@0x1115482（0xe83820）
		}
	}
	replyNew := *reply // 72B 值拷贝同构（含 RunId；违例路 @0xe836ae/0xe837c6 段，公共尾 0xe83827-0xe8386f）
	if hitRange {
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe838a4）；log.Error（0xe83906）
		return 400, 1001, reason                             // 0xe8390b-0xe8391a
	}
	pJson, _ := json.Marshal(replyNew)              // convT + json.Marshal（0xe83937/0xe83946）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe83971-0xe83a72）
	return 200, 0, ""                               // 0xc8/0/0（0xe83a76-0xe83a7f）
}
