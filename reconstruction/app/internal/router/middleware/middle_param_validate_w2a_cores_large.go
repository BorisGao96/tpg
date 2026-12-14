// Reconstruction of app/internal/router/middleware — param_validate 第二波 A3 批（大核心组）：
// Create*/Modify assistant·run·thread_and_run 族 4 个全链 check 核心 R06 落码（asm-first 逐语义恢复）。
//
// 范围（4 函数，槽位字节升序；analysis/function_reports 五件套为依据面，disassembly.asm 为
// 唯一裁决面）：
//
//	checkParamForCreateAssistant      FUNC-0xe7e4e0（槽位 2816B/508 指令；middle_param_validate.go:3429）
//	checkParamForModifyAssistant      FUNC-0xe80960（槽位 2848B/514；3602）
//	checkParamForCreateThreadAndRun   FUNC-0xe85180（槽位 2944B/542；3967）
//	checkParamForCreateRun            FUNC-0xe83d80（槽位 3008B/548；3876）
//
// 四核公共骨架（E2 逐件落注，与 A2 批小核 body 面 + A1 批 Range 助手互锁）：body 读 +
// 三次回卷（bytes.Buffer/io.NopCloser 常量族 0x100a7e0/0x1af6aa0/0xfa5fa0/0x1009ee0/
// 0xffca80/0x1afb398/0x1afb3c0 四函数全同）、绑定失败路（err.Error@error itab+0x18 +
// Mid@itab+0xf0 + log.Error(c,…,n=2) → 400/1001/"请检查参数类型和必传参数"36B@0x11199dc，
// 绑定失败路不回卷、TEST err 先行短路）→ 原始体二次还原 → ApiKeyString 0xd1ab20 →
// admManageApi.GetKeyInfo（fun[0]@itab+0x18；KeyInfoResponse 136B 栈回传，duffzero
// 0x474382 + duffcopy 0x4746d0×2 展开）→ (500,errCode,codeText[errCode]) → 模型白名单
// → Range 助手 CALL → (500,errCode,codeText) 先判、hitRange 路（log.Error "check param
// range not allow " 静态串头 0x1af1a40 → 400/1001/reason）后判 → json.Marshal(replyNew)
// 规范化回写 req.Body（回卷③）→ (200,0,"")。
//
// asm 裁决要点（本批逐项直证）：
//   - 白名单遍历字段=admKeyInfo.Data.RateLimit（A1 批 resp+0x30 槽位直证的同族复证）：
//     四核均自 GetKeyInfo 栈回传的第二副本基座 +0x30 读 slice（e7e4e0 [RSP+0x218/0x220]
//     =copy#2 基 0x1e8+0x30；e80960 [RSP+0x218/0x220] 同；e85180 [RSP+0x290/0x298]=copy#2
//     基 0x260+0x30；e83d80 [RSP+0x238/0x240]=copy#2 基 0x208+0x30），元素 32B（ADD
//     RDX,0x20），Model@+0x00（len@+0x08）——报告「admKeyInfo.<models>」占位名落定。
//   - 白名单判据=reply.Model==mm.Model（memequal 0x407780）短路 || intid.RequestModelString(c)
//     ==mm.Model（0xd17960+memequal）；命中即出循环，穷尽（CMP RAX,RSI JGE）走
//     log.Error(c,"check param model not allow:",reply.Model)（静态串头 0x1af1a30）→
//     400/1001/"model参数对应模型未授权"32B@0x11139c5。
//   - Model 空串门不对称（E2 实证同构保留）：e7e4e0 无门（CreateAssistantParam.Model
//     binding:"required" 承接于绑定层）；e80960/e83d80/e85180 有门（len==0 直接跳 Range
//     调用，白名单整段跳过），与三实体 Model tag 无 required 互证。
//   - content_filter 判据仅 e83d80/e85180 有（!=nil && *==false 才拒绝，nil/true 放行；
//     0x1af1a10={0x1115440,33}/0x1af1a20={0x10fbd8b,14} 双静态串头），且位于 Model 门内
//     ——Model=="" 时白名单与 content_filter 同时跳过（门内布局，e7e4e0/e80960 实体无
//     该字段）。Thread.Messages[].Role 枚举在 Range 助手 e85d00 内，核心本体零重复逻辑。
//   - Range 助手调用 ABI 按值拷贝尺寸分三态：56B（e7e4e0/e80960）值入栈 [RSP+0..0x38]、
//     回传 RAX..R9 值+R10=hitRange/R11=errCode+栈区 reason@+0x38/0x40、err@+0x48/0x50；
//     72B（e83d80）值入栈 [RSP+0..0x48]、回传 RAX..R11 九寄存器占满+栈区
//     hitRange@+0x48/reason@+0x50,0x58/err@+0x60,0x68/errCode@+0x70；96B（e85180）值经
//     duffcopy 直填调用栈 [RSP+0..0x60]（0xe8590a，源 RSI=reply）、返回值全栈 [RSP+
//     0x60..0xc0] 经两次 duffcopy 0x4746ec 暂存至 replyNew [RSP+0x1a0]，寄存器仅附加值
//     RAX=hitRange/RBX,RCX=reason/RDI,RSI=err/R8=errCode。rel32 自证：0xe7ebd0+0x410=
//     0xe7efe0 ✓ / 0xe81073+0x40D=0xe81480 ✓ / 0xe85930+0x3D0=0xe85d00 ✓ /
//     0xe84519+0x427=0xe84940 ✓。
//
// ELF 字面量逐串直读复核（本轮 fresh 直读，program header VA→file offset 换算；非转录）：
//
//	36B@0x11199dc="请检查参数类型和必传参数"（12×3B）；32B@0x11139c5="model参数对应模型
//	未授权"（5B+9×3B，尾邻 0x110b195 起始）；26B@0x110b195="非法参数content_filter"
//	（4×3B+14B，尾邻 "max_to…" 起始）；静态串头 0x1af1a10={0x1115440,33}="check param
//	part param not allow:"、0x1af1a20={0x10fbd8b,14}="content_filter"、0x1af1a30=
//	{0x110df7b,28}="check param model not allow:"、0x1af1a40={0x110df97,28}="check param
//	range not allow "（含尾空格，A2 批同裁）。
//
// 报告-vs-asm 勘误/注记（asm 直证）：
//
//	①asm header body_end(excl) 与 listing 末条指令终址恒差 1B（e7e4e0 header 0xe7efc4 vs
//	末条 0xe7efc0 JMP+5B=0xe7efc5；四核同型）：报告 body 字节（2789/2821/2917/3001B）按
//	listing 算式，与头注口径差 1B，属导出口径非语义分歧。
//	②e85180/e83d80 报告调用方坐标「@0xe85397 区」「@0xe83f97 区」落在核心体内 entry 侧
//	setup 段（ShouldBindJSON 实参装载），非可自证的 CALL 位点——wrapper 闭包载体不在本
//	批 asm 面，wrapper FUNC id（FUNC-0xe84f40/FUNC-0xe83b40）采信报告 B10 钉扎（E3），
//	调用位点坐标不落注（置信 B）。
//	③报告 e7e4e0/e80960 白名单字段名未落（<models> 占位）——按 +0x30 槽位证据落
//	Data.RateLimit（KeyInfoData.RateLimit@+0x10，Data@KeyInfoResponse+0x20 双源类型面
//	互证），四核读法全同构。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 四个同名受控占位
// （checkParamForCreateAssistant/checkParamForModifyAssistant/checkParamForCreateRun/
// checkParamForCreateThreadAndRun）须随本轮摘除（占位摘除统一由主会话执行），否则包级
// 重复声明；w47 TestW47WrapperWiring 对应用例断言占位 panic 串，随摘除同步失效。编译
// 验证轮以独立 harness 副本摘占位完成（主仓 cores_w2.go 未触碰）。
//
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/service/assistants_service/entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamForCreateAssistant — FUNC-0xe7e4e0（middle_param_validate.go:3429；body 2789B
// 0xe7e4e0..0xe7efc5 excl（末条 JMP 0xe7efc0+5B；asm header 口径 0xe7efc4）/槽位 2816B；
// 508 指令）。调用方 wrapper 闭包 FUNC-0xe7e2a0 @0xe7e2d7（rel32 自证，B10 钉扎）。
// 全链基准核：绑定 + 无 Model 门白名单 + Range 助手 + 规范化回写；实体无 ContentFilter
// 字段故无 content_filter 段（对照 e83d80/e85180）。
func (m *middleware) checkParamForCreateAssistant(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe7e515→CALL 0xe7e520；读体分支内重取 0xe7e539）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP qword,0 @0xe7e522；nil→零值短路 0xe7e529-0xe7e52f）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe7e55a）+ io.ReadAll 0x481b20（0xe7e56e）；err 两丢弃位（仅存 ptr/len/cap 0xe7e573-0xe7e583）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（newobject bytes.Buffer 0x100a7e0 @0xe7e5b3；WriterTo 分流 itab 0x1afb398/0x1afb3c0 @0xe7e655/0xe7e69a）
	reply := &entity.CreateAssistantParam{}             // newobject 0x1068620（0xe7e6d1；56B）；*型 0xf16860（0xe7e6ed）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe7e6e6→CALL 0xe7e702）；TEST RAX 0xe7e704
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe7e70d/0xe7e714）；Mid fun[27]@itab+0xf0（0xe7e72e/0xe7e73d）；log.Error 0xd1bea0（0xe7e807，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9 + 36B@0x11199dc（0xe7e80c-0xe7e822）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe7e82b-0xe7e954；仅成功路执行，绑定失败路不回卷）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe7e968）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // admManageApi fun[0]@itab+0x18（[m+0x18/0x20] 0xe7e99b/0xe7e99f→CALL 0xe7e9c0）；136B 栈回传：Errno 直存 0xe7e9c6 + duffzero 0xe7e98a/duffcopy 0xe7e9ea/0xe7ea2a 展开
	if err != nil {                                                  // TEST RAX（0xe7ea33）
		return 500, errCode, code.Text(errCode) // EAX=0x1f4（0xe7ea7e）；codeText mapaccess1_fast64 全局 [0x2262398]（0xe7ea64）+ 型 0xf8f2c0（0xe7ea6b），键=RCX 原样（0xe7ea5c 先存后传）
	}
	allowed := false
	for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@copy#2 基 0x1e8+0x30（[RSP+0x218/0x220] 0xe7ea38/0xe7ea40）；元素 32B（ADD RDX,0x20 0xe7ea94）；穷尽 JGE 0xe7eaa3/0xe7eb8b→0xe7eee6
		if reply.Model == mm.Model || intid.RequestModelString(c) == mm.Model { // mm.Model@+0x00/+0x08（0xe7eab9/0xe7eac9）；memequal 0x407780（0xe7eae0，len 门 0xe7ead4 短路）；RequestModelString 0xd17960（0xe7eb32）+ memequal（0xe7eb54）——命中 CL=1 出循环 0xe7eb80
			allowed = true
			break
		}
	}
	if !allowed { // 循环耗尽（0xe7eee6）
		log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30={0x110df7b,28}（0xe7ef04）+ convTstring 0x40fd20（0xe7ef24，reply.Model@+0x00 0xe7ef0f-0xe7ef1a）；log.Error（0xe7ef74，n=2）
		return 400, 1001, "model参数对应模型未授权"                        // 0x190/0x3e9 + 32B@0x11139c5（0xe7ef79-0xe7ef8a）
	}
	replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForCreateAssistant(c, *reply) // 56B 值拷贝入栈（0xe7eb91-0xe7ebae）+ CALL 0xe7efe0 @0xe7ebcb（rel32=1040 ✓）；R10=hitRange/R11=errCode、reason@+0x38/+0x40（0xe7ebd0/0xe7ebd5）、err@+0x48（0xe7ebda）
	if err2 != nil {                                                                             // CMP [RSP+0x48],0（0xe7ebda→JNZ 0xe7eeab，err 先于 hitRange 判定）
		return 500, errCode2, code.Text(errCode2) // errCode=R11（0xe7eeab 先存）；mapaccess（0xe7eeb3-0xe7eec4）；EAX=0x1f4（0xe7eed0）
	}
	if hitRange { // TEST R10B（0xe7ec60）
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40={0x110df97,28 含尾空格}（0xe7ec97）+ convTstring（0xe7ecb2，reason 0xe7ec69/0xe7ec71 暂存）；log.Error（0xe7ed02，n=2）
		return 400, 1001, reason                             // 0x190/0x3e9 + reason 回传（RCX/RDI 0xe7ed11/0xe7ed19）
	}
	pJson, _ := json.Marshal(replyNew)              // replyNew 装配 [RSP+0x178..0x1b0]（0xe7ec18-0xe7ec50）+ convT 0x40fac0（0xe7ed39，型 0x1068620）+ json.Marshal 0x521c60（0xe7ed48）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③ 规范化回写（0xe7ed65-0xe7ee92）
	return 200, 0, ""                               // 0xc8/0/0（0xe7ee96-0xe7ee9f，RDI=RBX 串长零化）
}

// checkParamForModifyAssistant — FUNC-0xe80960（middle_param_validate.go:3602；body 2821B
// 0xe80960..0xe81465 excl（末条 JMP 0xe81460+5B；asm header 口径 0xe81464）/槽位 2848B；
// 514 指令）。调用方 wrapper 闭包 FUNC-0xe80720 @0xe80b77（B10 钉扎）。e7e4e0 全链骨架 +
// Model!="" 门（门包住 ApiKeyString→GetKeyInfo→白名单整段）；实体无 ContentFilter 字段。
func (m *middleware) checkParamForModifyAssistant(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe80995→CALL 0xe809a0；读体分支内重取 0xe809b9）
	var bodyBytes []byte
	if req.Body != nil { // 0xe809a2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe809da）+ io.ReadAll 0x481b20（0xe809ee）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe80a2c-0xe80b46）
	reply := &entity.ModifyAssistantParam{}             // newobject 0x1068720（0xe80b51；56B）；*型 0xf16a60（0xe80b6d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe80b66→CALL 0xe80b82）；TEST RAX 0xe80b84
		log.Error(c, err.Error(), c.Mid()) // 0xe80b8d/0xe80b94；0xe80bae/0xe80bbd；log.Error（0xe80c87，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe80c8c-0xe80ca2
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe80cab-0xe80dd4；仅成功路执行）
	if reply.Model != "" {                              // ★Model 空串门（CMP [reply+0x08],0 @0xe80de0，len==0 JZ 0xe81034 直跳 Range 调用——白名单整段跳过）
		apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe80e00）
		admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe80e3b/0xe80e43→CALL 0xe80e60）；duffzero 0xe80e2a + duffcopy 0xe80e8a/0xe80eca
		if err != nil {                                                  // TEST RAX（0xe80ed3）
			return 500, errCode, code.Text(errCode) // mapaccess（0xe80efc-0xe80f12）；EAX=0x1f4（0xe80f1e）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@copy#2 基 0x1e8+0x30（[RSP+0x218/0x220] 0xe80ed8/0xe80ee0）；元素 32B（ADD RDX,0x20 0xe80f34）；穷尽 JGE 0xe80f43/0xe8102b→0xe81389
			if reply.Model == mm.Model || intid.RequestModelString(c) == mm.Model { // reply.Model@+0x00/+0x08（[RDI+0x08] 0xe80f65/[RDI] 0xe80f7d）；memequal 0xe80f80/0xe80ff4；RequestModelString（0xe80fd2）
				allowed = true
				break
			}
		}
		if !allowed { // 0xe81389
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe813a7）+ convTstring（0xe813c7，Model@+0x00 0xe813b2-0xe813c4）；log.Error（0xe81417）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe8141c-0xe8142d
		}
	}
	replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForModifyAssistant(c, *reply) // 56B 值拷贝入栈（0xe81034-0xe81051，RDX=reply 两路汇入：门内命中 0xe81031 MOV RDX,RDI / 门外跳入 RDX 原值）+ CALL 0xe81480 @0xe8106e（rel32=1037 ✓）；返回读法同 e7e4e0
	if err2 != nil {                                                                             // CMP [RSP+0x48],0（0xe8107d→JNZ 0xe8134e）
		return 500, errCode2, code.Text(errCode2) // errCode=R11（0xe8134e）；EAX=0x1f4（0xe81373）
	}
	if hitRange { // TEST R10B（0xe81106）
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe8113d）+ convTstring（0xe81158）；log.Error（0xe811a8）
		return 400, 1001, reason                             // 0xe811ad-0xe811bf
	}
	pJson, _ := json.Marshal(replyNew)              // convT（0xe811e0，型 0x1068720）+ json.Marshal 0x521c60（0xe811ef）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe8120c-0xe81335）
	return 200, 0, ""                               // 0xe81339-0xe81342
}

// checkParamForCreateThreadAndRun — FUNC-0xe85180（middle_param_validate.go:3967；body 2917B
// 0xe85180..0xe85ce5 excl（末条 JMP 0xe85ce0+5B；asm header 口径 0xe85ce4）/槽位 2944B；
// 542 指令）。调用方 wrapper 闭包 FUNC-0xe84f40（B10 钉扎，报告位点坐标落核心体 entry 侧
// setup 段，勘误②见文件头注）。e83d80 同构 + 96B 参数 duffcopy 栈桥委托；content_filter
// 位于 Model 门内（Model=="" 同时跳过白名单与 content_filter，E2 实证同构保留）；
// Thread.Messages[].Role 枚举在 Range 助手 e85d00 内，核心零重复。
func (m *middleware) checkParamForCreateThreadAndRun(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe851b5→CALL 0xe851c0；读体分支内重取 0xe851d9）
	var bodyBytes []byte
	if req.Body != nil { // 0xe851c2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe851fa）+ io.ReadAll 0x481b20（0xe8520e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe8524c-0xe85366）
	reply := &entity.CreateThreadAndRunParam{}          // newobject 0x107f280（0xe85371；96B，Thread 值内嵌 24B）；*型 0xf16960（0xe8538d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe85386→CALL 0xe853a2）；TEST RAX 0xe853a4
		log.Error(c, err.Error(), c.Mid()) // 0xe853ad/0xe853b4；0xe853ce/0xe853dd；log.Error（0xe854a7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe854ac-0xe854c2
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe854cb-0xe855f4；仅成功路执行）
	if reply.Model != "" {                              // ★Model 空串门（CMP [reply+0x30],0 @0xe85600，Model@+0x28；len==0 JZ 0xe858ce 直跳 Range 调用）
		apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe85620）
		admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe8565b/0xe85663→CALL 0xe85680）；duffzero 0xe8564a + duffcopy 0xe856aa/0xe856ea
		if err != nil {                                                  // TEST RAX（0xe856f3）
			return 500, errCode, code.Text(errCode) // errCode=RCX（0xe8571c 先存）；mapaccess（0xe85724-0xe85732）；EAX=0x1f4（0xe8573e）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@copy#2 基 0x260+0x30（[RSP+0x290/0x298] 0xe856f8/0xe85700）；元素 32B（ADD RDX,0x20 0xe85754）；穷尽 JGE 0xe85763/0xe8584b→0xe85c06
			if reply.Model == mm.Model || intid.RequestModelString(c) == mm.Model { // reply.Model@+0x28/+0x30（[RSI+0x30] 0xe85785/[RSI+0x28] 0xe8579d）；memequal 0xe857a1/0xe85814；RequestModelString（0xe857f3）
				allowed = true
				break
			}
		}
		if !allowed { // 0xe85c06
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe85c24）+ convTstring（0xe85c45，Model@+0x28/+0x30 0xe85c2f-0xe85c3b）；log.Error（0xe85c95）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe85c9a-0xe85cab
		}
		if reply.ContentFilter != nil && !*reply.ContentFilter { // ★门内判据（[RSI+0x50] 0xe85851；TEST nil JZ 0xe858ce / CMP byte 0 JNZ 0xe858ce——nil/true 放行，显式 false 拒绝）
			log.Error(c, "check param part param not allow:", "content_filter") // 双静态串头 0x1af1a10={0x1115440,33}（0xe85875）/0x1af1a20={0x10fbd8b,14}（0xe85884）；log.Error（0xe858aa，n=2）
			return 400, 1001, "非法参数content_filter"                              // 0x190/0x3e9 + 26B@0x110b195 len 0x1a（0xe858af-0xe858c0）
		}
	}
	replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForCreateThreadAndRun(c, *reply) // 96B 值：duffzero 0x47438b（0xe858ea，RDI=[RSP+0x1e0]）+ duffcopy 0x4746ec 直填调用栈 [RSP+0..0x60]（0xe8590a，源 RSI=reply）+ CALL 0xe85d00 @0xe8592b（rel32=976 ✓）；返回 96B 全栈 [RSP+0x60..0xc0] 经 duffcopy ×2（0xe8594a/0xe8596d）暂存至 replyNew [RSP+0x1a0..0x240]；RAX=hitRange/RBX,RCX=reason/RDI,RSI=err/R8=errCode
	if err2 != nil {                                                                                // TEST RDX=err.itab（0xe85976→JNZ 0xe85bcb）
		return 500, errCode2, code.Text(errCode2) // errCode=R8（0xe85bcb 先存）；mapaccess（0xe85bd3-0xe85be4）；EAX=0x1f4（0xe85bf0）
	}
	if hitRange { // TEST AL（0xe85980）
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe859b7）+ convTstring（0xe859d2，reason 0xe85988/0xe85990 暂存）；log.Error（0xe85a22）
		return 400, 1001, reason                             // 0xe85a27-0xe85a39
	}
	pJson, _ := json.Marshal(replyNew)              // convT（0xe85a59，型 0x107f280，arg [RSP+0x1a0]）+ json.Marshal 0x521c60（0xe85a68）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe85a85-0xe85bb2）
	return 200, 0, ""                               // 0xe85bb6-0xe85bbf
}

// checkParamForCreateRun — FUNC-0xe83d80（middle_param_validate.go:3876；body 3001B
// 0xe83d80..0xe84939 excl（末条 JMP 0xe84934+5B；asm header 口径 0xe84938）/槽位 3008B；
// 548 指令，组内最长核）。调用方 wrapper 闭包 FUNC-0xe83b40（B10 钉扎，报告位点坐标勘误②
// 同上）。e7e4e0 全链骨架 + Model 门 + content_filter 禁用路（判据/文案与 e85180 双核
// 共用）；72B 参数值入栈、Range 回传九寄存器占满形态（A1 批 e84940 头注互锁）。
func (m *middleware) checkParamForCreateRun(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe83db5→CALL 0xe83dc0；读体分支内重取 0xe83dd9）
	var bodyBytes []byte
	if req.Body != nil { // 0xe83dc2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe83dfa）+ io.ReadAll 0x481b20（0xe83e0e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe83e4c-0xe83f66）
	reply := &entity.CreateRunParam{}                   // newobject 0x1074420（0xe83f71；72B）；*型 0xf168e0（0xe83f8d）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe83f86→CALL 0xe83fa2）；TEST RAX 0xe83fa4
		log.Error(c, err.Error(), c.Mid()) // 0xe83fad/0xe83fb4；0xe83fce/0xe83fdd；log.Error（0xe840a7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe840ac-0xe840c2
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe840cb-0xe841f4；仅成功路执行）
	if reply.Model != "" {                              // ★Model 空串门（CMP [reply+0x18],0 @0xe84200，Model@+0x10；len==0 JZ 0xe844d1 直跳 Range 调用）
		apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe84220）
		admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe8425b/0xe84263→CALL 0xe84280）；duffzero 0xe8424a + duffcopy 0xe842aa/0xe842ea
		if err != nil {                                                  // TEST RAX（0xe842f3）
			return 500, errCode, code.Text(errCode) // errCode=RCX（0xe8431c 先存）；mapaccess（0xe84324-0xe84332）；EAX=0x1f4（0xe8433e）
		}
		allowed := false
		for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@copy#2 基 0x208+0x30（[RSP+0x238/0x240] 0xe842f8/0xe84300）；元素 32B（ADD RDX,0x20 0xe84354）；穷尽 JGE 0xe84363/0xe8444b→0xe84859
			if reply.Model == mm.Model || intid.RequestModelString(c) == mm.Model { // reply.Model@+0x10/+0x18（[RDI+0x18] 0xe84385/[RDI+0x10] 0xe8439d）；memequal 0xe843a1/0xe84414；RequestModelString（0xe843f3）
				allowed = true
				break
			}
		}
		if !allowed { // 0xe84859
			log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe84877）+ convTstring（0xe84898，Model@+0x10/+0x18 0xe84882-0xe84895）；log.Error（0xe848e8）
			return 400, 1001, "model参数对应模型未授权"                        // 0xe848ed-0xe848fe
		}
		if reply.ContentFilter != nil && !*reply.ContentFilter { // ★门内判据（[RDI+0x38] 0xe84451；TEST nil JZ 0xe844ce / CMP byte 0 JNZ 0xe844ce）
			log.Error(c, "check param part param not allow:", "content_filter") // 双静态串头 0x1af1a10（0xe84475）/0x1af1a20（0xe84484）；log.Error（0xe844aa，n=2）
			return 400, 1001, "非法参数content_filter"                              // 0xe844af-0xe844c0
		}
	}
	replyNew, hitRange, reason, err2, errCode2 := m.checkParamRangeForCreateRun(c, *reply) // 72B 值拷贝入栈（0xe844d1-0xe844f7 五段 MOVUPS/MOV，RDX=reply 两路汇入：门内 0xe844ce MOV RDX,RDI / 门外跳入原值）+ CALL 0xe84940 @0xe84514（rel32=1063 ✓）；RAX..R11 九寄存器占满回传、hitRange=[RSP+0x48]（MOVZX 0xe84528）/reason@+0x50,0x58（0xe8451e/0xe84523）/err@+0x60（0xe8452e）/errCode@+0x70（0xe84519）
	if err2 != nil {                                                                       // CMP [RSP+0x60],0（0xe8452e→JNZ 0xe8481e）
		return 500, errCode2, code.Text(errCode2) // errCode=[RSP+0x70]=RDX（0xe8481e 先存）；mapaccess（0xe84826-0xe84837）；EAX=0x1f4（0xe84843）
	}
	if hitRange { // TEST R15B（0xe845d2）
		log.Error(c, "check param range not allow ", reason) // 静态串头 0x1af1a40（0xe84609）+ convTstring（0xe84624，reason 0xe845db/0xe845e3 暂存）；log.Error（0xe84674）
		return 400, 1001, reason                             // 0xe84679-0xe8468b
	}
	pJson, _ := json.Marshal(replyNew)              // replyNew 装配 [RSP+0x178..0x1b0]（0xe8457c-0xe845c4）+ convT（0xe846ab，型 0x1074420）+ json.Marshal 0x521c60（0xe846ba）
	req.Body = io.NopCloser(bytes.NewBuffer(pJson)) // 回卷③（0xe846d7-0xe84805）
	return 200, 0, ""                               // 0xe84809-0xe84812
}
