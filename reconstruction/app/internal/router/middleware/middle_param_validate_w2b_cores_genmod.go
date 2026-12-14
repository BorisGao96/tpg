// Reconstruction of app/internal/router/middleware — param_validate 第二波 B2 批（genmod 组）：
// checkParamForOpenaiImagesGenerations / checkParamForModerations 2 个 check 核心 R06 落码
// （asm-first 逐语义恢复）。
//
// 范围（2 函数；analysis/function_reports 五件套为依据面，disassembly.asm 为唯一裁决面）：
//
//	checkParamForOpenaiImagesGenerations FUNC-0xe628c0（槽位 2880B=listing body 2878B+对齐填充/
//		536 指令；middle_param_validate.go:364；调用方 wrapper FUNC-0xe62680 @0xe626b7，B10 钉扎）
//	checkParamForModerations             FUNC-0xe7c5a0（槽位 3072B=listing body 3045B+27B 填充/
//		586 指令；3229；调用方 wrapper FUNC-0xe7c1c0 @0xe7c26a defer 打点变体，B10 钉扎）
//
// 与 A 批全链核（w2a_cores_large）骨架差异（asm 直证，两核均无 Range 助手调用/无 json.Marshal
// 规范化回写/无 RequestModelString 白名单或路）：body 读+回卷① → ShouldBindJSON → 绑定失败路
// （err.Error+Mid+log.Error → 400/1001/"请检查参数类型和必传参数"36B@0x11199dc，不回卷）→
// 原始体二次还原 → [Moderations：Model 值串空默认 "360gpt-turbo-riskdetection" 26B@0x110b161
// ——与 B7 限流核 FUNC-0xe53860 同串同址] → ApiKeyString 0xd1ab20 → GetKeyInfo（fun[0]@itab+
// 0x18；136B 栈回传+duffcopy 副本）→ err 即止 (500,errCode,code.Text[errCode])（无日志）→
// Data.RateLimit 白名单（元素 32B、Model@+0x00、memequal 0x407780 单比较短路——无
// RequestModelString 或路，A 批四核的或路在本两核 asm 缺省核对）→ 穷尽 log.Error+
// "model参数对应模型未授权"32B@0x11139c5 → [两核分叉：images=授权元素双串消费段；
// moderations=内联 Range 检查段] → PreReportUse（fun[4]@itab+0x38，PreReportUseParam 144B
// 栈实体：duffzero 0x474379 入口=组末 store、配 LEA RDI,-0x30 对位、全 144B 清零+duffcopy
// 0x4746c2=9 块 144B 拷至出参区，ELF objdump 直证块粒度 duffzero 23B/64B、duffcopy 14B/16B）
// → err/errno 三岔 → Set("adm_pre_report_use_pid" 22B@0x1105cac, resp.Data.Pid)（fun[43]@
// itab+0x170，convT64 装箱）→ (200,0,"")。
//
// 报告-vs-asm 勘误（asm 直证）：
//   - e628c0 报告伪源码「len(parts)<2 → "model参数对应模型未授权" 拒收」（analysis.md:36）
//     被否证：CMP len(parts),1 JBE 0xe633be / TEST len JBE 0xe633cb 两路均落 runtime.panicIndex
//     （0x474060，nm 直证）——parts[0]/parts[1] 直索引的编译器越界检查，无长度守卫拒绝路；
//     Size 无 "x" 段或空段=panic（原码无守卫直索引同形保留）。
//   - e628c0 报告「pid==30071/30072」三岔值被否证：asm CMP RAX,0x7598/0x7597=errno 30104/
//     30103（PreReportUseResponse.Errno，与 moderations 核同值同向），非 pid。
//   - e7c5a0 报告 E1 字段表「Model *string@+0x00 / Input *[]string@+0x10」与 104B 总长矛盾
//     （表内最末偏移 +0x50 差 16B）且被 asm 值语义否证（len 判/串头直写 0xe7ca20-0xe7ca4f、
//     参数装配直读 [RCX]/[RCX+8] 0xe7ce5b-0xe7ce5e）——以已交付 entity（值串 Model、值切片
//     Input/User/Scene、总 104B，波4 外审定谳面）为准；User/Scene 同为值串（E1 *string 同错）。
//   - e7c5a0 报告「Input 元素循环」asm 实形=界常量 1 的跨步 0x10 循环（TEST i,i/JG 出口，
//     0xe7d095；源形疑似 Input[:1] 切片循环，置信 B），行为 ≡ 精确 1 元素门下的 Input[0]
//     直索引（门已拒绝 len∈{0,>1}，越界不可达，asm 无对应 panicIndex）；落码取直索引形。
//   - e628c0 报告伪源码将 shouldBind 失败路三返回写作字面量序 (400,1001,36B) 与 asm 一致，
//     无勘误；「GetKeyInfo err=500 阻断（与 Evaluate 一致）」复核成立（无日志直返，E2）。
//
// 零守卫解引用披露（e628c0 asm 直证，原码同形保留；实体 Model/N/Quality/Size 均 *指针无
// binding:"required"——JSON 缺字段=运行时 panic，忠实原行为非缺陷修复面）：白名单循环
// *reply.Model（0xe62ea5→[R11+8]/[R11] 双解引用）、Split 源 *reply.Size（0xe62f3c→[R11]）、
// 参数装配 *reply.Model/*reply.N/*reply.Quality（0xe63020/0xe6303b/0xe6306a）；仅 UserId 源
// *reply.User 有 nil 门（0xe62f19 TEST/JZ→零串）。
//
// ELF 字面量/常量逐串直读复核（本轮 fresh 直读，program header VA→file offset 换算）：
// 36B@0x11199dc="请检查参数类型和必传参数"、32B@0x11139c5="model参数对应模型未授权"、
// 26B@0x110b161="360gpt-turbo-riskdetection"、22B@0x1105cac="adm_pre_report_use_pid"、
// 25B@0x1109d29="input元素数应>0，<=1"、43B@0x1122e7d="input中每个字符串长度应>0，<=1000"、
// 30B@0x1110e57="security_level取值应>=0,<=2"、1B@0x1aedec0="x"（Split sep）、静态串头
// 0x1af1a30={0x110df7b,28}="check param model not allow:"、0x1af1ab0={0x110dfeb,28}=
// "check param range not allow:"（★冒号尾——与 A 批四核 0x1af1a40 尾空格形是两个不同串，
// 本核冒号形）、0x1af1a60={0x110f601,29}="pre report apikey not enough "（尾空格）、
// 0x1af1a70={0x110dfb3,28}="pre report apikey day limit "（尾空格）、0x1af1b20={0x110e03f,28}=
// "moderations preReport error:"；callee 符号 nm/readelf 直证（memequal 0x407780/
// genSplit 0x511740/Atoi 0x488980/countrunes 0x468f20/convT64 0x40fca0/convTstring 0x40fd20/
// convT 0x40fac0/mapaccess1_fast64 0x416540/panicIndex 0x474060/RequestIdString 0xd17720/
// PromptTokensInt 0xd1a520/ApiKeyString 0xd1ab20/log.Error 0xd1bea0）；型面 kind 字节直证
// （0xf101e0=*string——images 白名单穷尽路日志第二参为 *string 指针原样入 iface 无 convT，
// 0xf3a4c0=string、0xf3a640=int、0xf4c320=[2]interface{} 32B、0xf8f2c0=codeText map 型、
// 0xf15fa0/0xf15fe0=两核绑定 *T）。
//
// 落码后集成依赖：middle_param_validate_cores_w2.go 两个同名受控占位
// （checkParamForOpenaiImagesGenerations/checkParamForModerations）须随本轮摘除（占位摘除
// 统一由主会话执行），否则包级重复声明；w47 接线断言占位 panic 串，随摘除同步失效。编译
// 验证轮以独立 harness 副本摘占位完成（主仓 cores_w2.go 未触碰）。调用方 wrapper 两件已在
// middle_param_validate.go 交付（(int,int,string) 三返回对接，无 caller 变更）。
//
// 勘误补记（S-20261214-008 C 批轮 ELF 全量复核）：本头注静态串头 4 处 ptr 值笔误随轮修正（0x1af1a60 ptr 0x110fe81→0x110f601、0x1af1a70 ptr 0x110dfad→0x110dfb3、0x1af1ab0 ptr 0x110dfb5→0x110dfeb、0x1af1b20 ptr 0x110e029→0x110e03f；串内容结论不变，ELF 直读裁决）。
// ISSUE-P07-010 保持 OPEN。§12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"io"
	"strconv"
	"strings"
	"unicode/utf8"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	adm_manage_api_entity "app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	images_entity "app/internal/web/service/images_service/entity"
	"app/internal/web/service/moderations_service"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// checkParamForOpenaiImagesGenerations — FUNC-0xe628c0（middle_param_validate.go:364；body 2878B
// 0xe628c0..0xe633fe excl（末条 JMP 0xe633f9+5B；asm header 口径 0xe633fd）/槽位 2880B；536
// 指令；帧 0x338）。调用方 wrapper 闭包 FUNC-0xe62680 @0xe626b7（B10 钉扎）。OpenAI 图片
// generations 端点：绑定+GetKeyInfo 阻断+模型授权+授权元素双串消费（Size "AxB" 分解为
// ImgW/ImgH、N→Images、User→UserId、Quality 透传）+PreReportUse 预占（30104/30103→401 拒）。
func (m *middleware) checkParamForOpenaiImagesGenerations(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe62900；读体分支内重取 0xe62928）
	var bodyBytes []byte
	if req.Body != nil { // req+0x40 Body.itab 判空（CMP 0xe62902；nil→零值短路 0xe62909-0xe6290f）
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe62941）+ io.ReadAll 0x481b20（0xe6294e）；err 两丢弃
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))    // 回卷①（newobject bytes.Buffer 0x100a7e0 @0xe62993；WriterTo 分流 itab 0x1afb398/0x1afb3c0 @0xe62a35/0xe62a7a）
	reply := &images_entity.OpenaiImagesGenerationsParam{} // newobject 0x107ee00（0xe62ab1；72B 8 字段）；*型 0xf15fa0（0xe62acd eface 型字）
	if err := c.ShouldBindJSON(reply); err != nil {        // fun[50]@itab+0x1a8（0xe62ae2）；TEST RAX 0xe62ae4
		log.Error(c, err.Error(), c.Mid()) // error fun[0]@itab+0x18（0xe62af4）+ Mid fun[27]@itab+0xf0（0xe62b1d）；log.Error 0xd1bea0（0xe62be7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0x190/0x3e9（0xe62bec/0xe62bf1）+ 36B@0x11199dc len 0x24（0xe62bf6/0xe62bfd）；绑定失败路不回卷
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))              // 原始体二次还原（0xe62c0b-0xe62d34；仅成功路执行）
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe62d48）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（[m+0x18/0x20] 0xe62d9b/0xe62d9f→CALL 0xe62dc0）；136B 栈回传 [RSP+0x220..0x2a8)：Errno 直存 [RSP+0x198] 0xe62dfb + duffcopy 0x4746d0 尾副本 0xe62e2a
	if err != nil {                                                  // TEST RAX（0xe62e33）
		return 500, errCode, code.Text(errCode) // EAX=0x1f4（0xe62e7e）；codeText mapaccess1_fast64 全局 [0x2262398]（0xe62e64）+ 型 0xf8f2c0（0xe62e6b），键=RCX 原样（0xe62e5c 先存 0xd0 后传）；无日志直返
	}
	allowed := false
	for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x1a0+0x28（[RSP+0x1c8/0x1d0] 0xe62e38/0xe62e40）；元素 32B（ADD RDX,0x20 0xe62e94）；穷尽 JGE 0xe62ea3/0xe62f0f→0xe63332
		if *reply.Model == mm.Model { // ★*Model 解引用无 nil 门（[R10+0x10]→[R11+0x8]/[R11] 0xe62ea5-0xe62ec6）；memequal 0x407780（0xe62ec9，len 门 0xe62ead 短路）——无 RequestModelString 或路（A 批形态缺省核对）
			allowed = true
			break
		}
	}
	if !allowed { // 循环耗尽（0xe63332）
		log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30={0x110df7b,28}（0xe63348）；第二参=reply.Model *string 指针原样入 iface（型 0xf101e0=*string 直证，0xe6335f/0xe6337b，无 convT——日志打指针）
		return 400, 1001, "model参数对应模型未授权"                        // 0x190/0x3e9（0xe6339f/0xe633a4）+ 32B@0x11139c5 len 0x20（0xe633a9/0xe633b0）
	}
	userID := ""
	if reply.User != nil { // ★唯一带 nil 门的消费字段（[R10+0x40] TEST 0xe62f19 JZ→零串 0xe62f27）
		userID = *reply.User // 0xe62f1e/0xe62f21
	}
	parts := strings.Split(*reply.Size, "x")        // *Size 解引用无 nil 门（[R10+0x30]→[R11] 0xe62f3c-0xe62f43）；genSplit 0x511740（0xe62f60，sep "x" 1B@0x1aedec0、sepSave=0、n=-1）
	imgW, _ := strconv.Atoi(parts[0])               // parts[0] 越界检查=TEST len JBE panicIndex(0) 0xe62f65/0xe633cb（无长度守卫，报告 len<2 拒收路勘误见头注）；Atoi 0x488980（0xe62f88）
	imgH, _ := strconv.Atoi(parts[1])               // parts[1] 越界检查=CMP len,1 JBE panicIndex(1) 0xe62f95/0xe633be（Size 无 "x"=panic，原码直索引同形）；Atoi（0xe62fb7）
	reqID := intid.RequestIdString(c)               // 0xd17720（0xe62fd4，Atoi 后调用序）
	pre := adm_manage_api_entity.PreReportUseParam{ // 144B 栈实体 [RSP+0x2a8..0x338)：duffzero 0x474379 全量清零（0xe62fef，入口=组末 store+LEA -0x30 对位）；未列字段 UseTokensReq/UseTokensRep/Action/OrgId 恒零
		KeyVal:  apiKey,         // +0x00（0xe63000/0xe63010）
		Model:   *reply.Model,   // +0x10 *Model 解引用无 nil 门（0xe63020-0xe63027）
		Images:  *reply.N,       // +0x30 *N 解引用无 nil 门（0xe6303b/0xe6303f）
		ImgW:    imgW,           // +0x38 Atoi(parts[0])（0xe6304a）
		ImgH:    imgH,           // +0x40 Atoi(parts[1])（0xe6305a）
		ReqId:   reqID,          // +0x48 RequestIdString（0xe63085/0xe6308d）
		UserId:  userID,         // +0x58 nil 门后串（0xe63095/0xe630a5）
		Quality: *reply.Quality, // +0x78 *Quality 解引用无 nil 门（0xe6306a-0xe63071）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe630c5）；duffcopy 0x4746c2=9 块 144B 拷出参区（0xe630ea）；RAX=resp.Errno/RDI=resp.Data.Pid/RSI=err.itab/R9=errCode
	if err2 != nil {                                            // TEST RSI（0xe63108）
		return 500, errCode2, code.Text(errCode2) // errCode=R9（0xe632f7 先存 0xd8）；mapaccess（0xe63306-0xe63310）；EAX=0x1f4（0xe6331c）
	}
	if resp.Errno == 30104 { // CMP RAX,0x7598（0xe63111）
		log.Error(c, "pre report apikey not enough ", admKeyInfo.Errno) // 静态串头 0x1af1a60={0x110fe81,29 尾空格}（0xe63257）+ convT64 ki.Errno（[RSP+0x198] 0xe63262→0xe6326d）；log.Error（0xe632c0，n=2）
		return 401, 1004, code.Text(1004)                               // EAX=0x191（0xe632e4）/EBX=0x3ec（0xe632e9）；mapaccess 键 0x3ec（0xe632d3）
	}
	if resp.Errno == 30103 { // CMP RAX,0x7597（0xe63120；JNZ→Set 路 0xe631e8）
		log.Error(c, "pre report apikey day limit ", admKeyInfo.Errno) // 静态串头 0x1af1a70={0x110dfad,28 尾空格}（0xe6314a）+ convT64 ki.Errno（0xe6315d/0xe63160）；log.Error（0xe631b1，n=2）
		return 401, 1006, code.Text(1006)                              // EAX=0x191（0xe631d5）/EBX=0x3ee（0xe631da）；mapaccess 键 0x3ee（0xe631c4）
	}
	c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64+int 型 0xf3a640（0xe631eb/0xe63206）；fun[43]@itab+0x170（0xe631f8/0xe63220）；键 22B@0x1105cac（0xe631ff/0xe6321b）
	return 200, 0, ""                              // 0xc8/0/0（0xe63222-0xe6322b，RDI=RBX 串长零化 0xe6322b）
}

// checkParamForModerations — FUNC-0xe7c5a0（middle_param_validate.go:3229；body 3045B
// 0xe7c5a0..0xe7d185 excl（末条 JMP 0xe7d180+5B；asm header 口径 0xe7d184）/槽位 3072B；586
// 指令；帧 0x388）。调用方 wrapper 闭包 FUNC-0xe7c1c0 @0xe7c26a（B10 钉扎 defer 打点变体）。
// Moderations 审核链：绑定+Model 值串空默认（B7 同串同址）+GetKeyInfo 阻断+模型授权+
// 内联 Range 三段（Input 元素数精确 1/首元素 rune ≤1000/SecurityLevel∈{0,1,2}）+
// PreReportUse 预占（err 带日志止 500；30104/30103→401 拒无日志）。
func (m *middleware) checkParamForModerations(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@itab+0x140（0xe7c5e0；读体分支内重取 0xe7c608）
	var bodyBytes []byte
	if req.Body != nil { // 0xe7c5e2
		bodyBytes, _ = io.ReadAll(req.Body) // convI2I 0xfa5aa0（0xe7c621）+ io.ReadAll 0x481b20（0xe7c62e）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（0xe7c673-0xe7c761）
	reply := &moderations_service.ModerationsParam{}    // newobject 0x1068320（0xe7c791；104B 6 字段）；*型 0xf15fe0（0xe7c7ad）
	if err := c.ShouldBindJSON(reply); err != nil {     // fun[50]@itab+0x1a8（0xe7c7c2）；TEST RAX 0xe7c7c4
		log.Error(c, err.Error(), c.Mid()) // 0xe7c7d4/0xe7c7fd；log.Error（0xe7c8c7，n=2）
		return 400, 1001, "请检查参数类型和必传参数"   // 0xe7c8cc-0xe7c8dd
	}
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 原始体二次还原（0xe7c8eb-0xe7ca14；仅成功路执行）
	if reply.Model == "" {                              // ★值串空默认（CMP [RCX+8],0 0xe7ca20；串头直写 len 0x1a+ptr 0x110b161 0xe7ca27-0xe7ca4f 含写屏障 0xe7ca40）——与 B7 限流核 FUNC-0xe53860 同串同址默认（两层独立回填）
		reply.Model = "360gpt-turbo-riskdetection" // 26B@0x110b161
	}
	apiKey := intid.ApiKeyString(c)                                  // 0xd1ab20（0xe7ca62）
	admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]@itab+0x18（0xe7caa3/0xe7caab→CALL 0xe7cac8）；Errno [RSP+0x270] 0xe7cace + duffcopy 0x4746d0 尾副本基 0x1f0 0xe7cb2a
	if err != nil {                                                  // TEST RAX（0xe7cb33）
		return 500, errCode, code.Text(errCode) // errCode=RCX（0xe7cb5c 先存 0xb8）；mapaccess（0xe7cb64-0xe7cb72）；EAX=0x1f4（0xe7cb7e）；无日志直返
	}
	allowed := false
	for _, mm := range admKeyInfo.Data.RateLimit { // RateLimit@副本基 0x1f0+0x28（[RSP+0x218/0x220] 0xe7cb38/0xe7cb40）；元素 32B（ADD RDX,0x20 0xe7cb94）；穷尽 JGE 0xe7cba3/0xe7cc0b→0xe7cc75
		if reply.Model == mm.Model { // 值串直读 [RSI]/[RSI+8]（0xe7cba5-0xe7cbc2）；memequal 0x407780（0xe7cbc5）——无 RequestModelString 或路
			allowed = true
			break
		}
	}
	if !allowed { // 循环耗尽（0xe7cc75）
		log.Error(c, "check param model not allow:", reply.Model) // 静态串头 0x1af1a30（0xe7cc97）+ convTstring（0xe7ccb7，值串 0xe7cca2-0xe7ccb4）；log.Error（0xe7cd07，n=2）
		return 400, 1001, "model参数对应模型未授权"                        // 0xe7cd0c-0xe7cd16
	}
	var rangeFail bool                                 // asm fail 旗标 CL（0xe7cd2b TEST CL,CL 汇合门）
	var failReason string                              // RBX:RDX 载荷（0xe7cc5f/0xe7cc64/0xe7cc69 等 6 处装配）
	if len(reply.Input) == 0 || len(reply.Input) > 1 { // [RSP+0x198]=*reply 尾部暂存 Input.len（duffcopy 0x4746ec=6 块 96B 拷 reply+0x8..0x68 至 [RSP+0x188..0x1e8) 0xe7cc34，Model.ptr 另存 0xe7cc10——源形不可证，直读等价）；TEST len==0 0xe7cc45/CMP len,1 JG 0xe7cc4a 双向拒
		rangeFail = true
		failReason = "input元素数应>0，<=1" // 25B@0x1109d29（0xe7cc69/0xe7cc64 len 0x19）
	} else {
		elem := reply.Input[0]                                 // asm=界常量 1 跨步 0x10 循环（[RSP+0x190]=Input.ptr 游标 0xe7cc50、TEST i,i JG 出口 0xe7d095；精确 1 门下 ≡ 直索引，越界不可达无 panicIndex，报告循环形勘误见头注）
		if elem == "" || utf8.RuneCountInString(elem) > 1000 { // len [RCX+8] TEST 0xe7d0a0；countrunes 0x468f20（0xe7d0c0）；CMP 0x3e8 SETG 0xe7d0c5/0xe7d0cb
			rangeFail = true
			failReason = "input中每个字符串长度应>0，<=1000" // 43B@0x1122e7d（0xe7d0f6/0xe7d0f1 len 0x2b）
		}
	}
	if reply.SecurityLevel != nil && *reply.SecurityLevel != 0 && *reply.SecurityLevel != 1 && *reply.SecurityLevel != 2 { // [RSP+0x1c8]=暂存 SecurityLevel（0xe7d105）；TEST nil JZ 过 0xe7d10d；*v==0 TEST JZ 过 0xe7d115/==1 CMP JZ 过 0xe7d120/==2 CMP JNZ 拒 0xe7d126——{0,1,2} 成员形
		rangeFail = true
		failReason = "security_level取值应>=0,<=2" // 30B@0x1110e57（0xe7d141/0xe7d13c len 0x1e）
	}
	if rangeFail { // 汇合门 0xe7cd2b TEST CL,CL JZ→PreReport 路 0xe7cdf9
		log.Error(c, "check param range not allow:", failReason) // 静态串头 0x1af1ab0={0x110dfb5,28 冒号尾——与 A 批 0x1af1a40 尾空格形异串}（0xe7cd61）+ convTstring（0xe7cd80，reason 0xe7cd6c/0xe7cd74 暂存）；log.Error（0xe7cdd1，n=2）
		return 400, 1001, failReason                             // 0x190/0x3e9（0xe7cdd6/0xe7cddb）+ reason 回传（0xe7cde0/0xe7cde8）
	}
	promptTokens := intid.PromptTokensInt(c)        // 0xd1a520（0xe7ce09）
	pre := adm_manage_api_entity.PreReportUseParam{ // 144B 栈实体 [RSP+0x2f8..0x388)：duffzero 0x474379 全量清零（0xe7ce2a）；未列字段恒零——无 RequestIdString 调用（ReqId 零，与 images 核结构差异）
		KeyVal:       apiKey,       // +0x00（0xe7ce3b/0xe7ce4b）
		Model:        reply.Model,  // +0x10 值串直读（可能已默认回填；0xe7ce5b-0xe7ce6a）
		UseTokensReq: promptTokens, // +0x20（0xe7ce72）
	}
	resp, err2, errCode2 := m.admManageApi.PreReportUse(c, pre) // fun[4]@itab+0x38（0xe7ce8a）；duffcopy 0x4746c2 144B（0xe7ceaa）；RAX=resp.Errno/RDI=resp.Data.Pid/RSI=err.itab/R9=errCode
	if err2 != nil {                                            // TEST RSI（0xe7cec8）
		log.Error(c, "moderations preReport error:", err2.Error()) // err.Error itab+0x18（0xe7cfa9/0xe7cfb0）；静态串头 0x1af1b20={0x110e03f,28}（0xe7cfe0）+ convTstring（0xe7d000）；log.Error（0xe7d051，n=2）
		return 500, errCode2, code.Text(errCode2)                  // errCode=R9（0xe7cfa1 先存 0xc0）；mapaccess（0xe7d056-0xe7d06c）；EAX=0x1f4（0xe7d078）
	}
	if resp.Errno == 30104 { // CMP RAX,0x7598（0xe7ced1）——无日志直返（与 images 核差异）
		return 401, 1004, code.Text(1004) // EAX=0x191（0xe7cf8d）/EBX=0x3ec（0xe7cf92）；mapaccess 键 0x3ec（0xe7cf7c）
	}
	if resp.Errno == 30103 { // CMP RAX,0x7597（0xe7cee0；JNZ→Set 路 0xe7cf1f）
		return 401, 1006, code.Text(1006) // EAX=0x191（0xe7cf0c）/EBX=0x3ee（0xe7cf11）；mapaccess 键 0x3ee（0xe7cef6）
	}
	c.Set("adm_pre_report_use_pid", resp.Data.Pid) // convT64+int 型 0xf3a640（0xe7cf22/0xe7cf3d）；fun[43]@itab+0x170（0xe7cf2f/0xe7cf57）；键 22B@0x1105cac（0xe7cf36/0xe7cf52）
	return 200, 0, ""                              // 0xc8/0/0（0xe7cf59-0xe7cf62）；morestack 存根 0xe7d158
}
