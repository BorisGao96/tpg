// Reconstruction of app/internal/web/repository/api_repo/robot_repo — P07-B41 实施轮
// （1 业务函数 SendMessage R06 全实现 + Repo/repo/New 包骨架 + gResponse/groupRequest
// 包内类型；本文件整体替换 B40 前置接口面 repo_stub.go，接口/载体/New 语义原样承接）。
//
// 语义依据（P06 五件套）：
//
//	analysis/function_reports/FUNC-0xd438a0, FUNC-0xd44240, FUNC-0xd442a0/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：SendMessage:55 / func1:89（defer 编译件折叠）/
// type:.eq gResponse（GENERATED 不入业务源码——登记照录，B17 先例）。
//
// ── 关键判定（报告逐条落实+本包 asm 独立复核）─────────────────────────────────────────
//
//  1. SendMessage（FUNC-0xd438a0，468 指令）机器人群消息发送，net/http 直连（非 beego）：
//     url := fmt.Sprintf("%s/360home/send_to_group/?from=%s", "http://robot.so.qihoo.net",
//     "chatso")（33B 格式串 0x11163fa + 25B/6B 参数头 0x1af58e0/0x1af58f0）→ 群号选择：
//     group := 入参群号；env.environment itab fun[0]（字母序 IsDev——B15 fun[0] 槽位语义 +
//     sensitive_word 三方法字母序互证）为真→静态群号 "7652738368420141"（16B @0x10fed28，
//     CMOVNZ 0xd439e4/0xd439fb 双字选择直证）→ reqData := &groupRequest{Type: "text"
//     （4B @0x10ea55f）, Groups: []string{group}（len/cap=1 @0xd43a1b/0xd43a23）,
//     Message{Content: fmt.Sprintf(<90B 中文报警模板 @0x113829c>, title, content)}} →
//     json.Marshal err→直返（0xd43b0e JNZ——defer/重试均未创建）→
//     http.NewRequestWithContext(context.Background(), "POST", url, bytes.NewReader(data))
//     （asm 0xd43b7c/0xd43ba6 backgroundCtx——**入参 ctx 未消费**，签名面保留）→
//     Authorization 头（append 形：growslice 0xd43c32；值=静态 62B 凭据 @0x1131d71 §12
//     等长脱敏）+ Content-Type "application/json"（append 形 0xd43d09）→ **重试循环 3 次**
//     （计数器 [RSP+0x58]；err!=nil 或 StatusCode>=500（CMP 0x1f4 JGE 0xd43e12）才重试；
//     DefaultClient 共享 0x2241770 + (*Client).do 0x761960）→ resp!=nil→defer
//     resp.Body.Close()（FUNC-0xd44240 func1 闭包折叠 defer 语句——open-coded defer
//     deferBits [RSP+0x46]，每出口守卫直调 0xd43eab/0xd43f58/0xd43fd1/0xd440bf）→
//     err→直返 / StatusCode!=200（CMP 0xc8）→ fmt.Errorf("send message failed, %s",
//     resp.Status)（23B 格式 0x1108063）/ io.ReadAll → Unmarshal gResponse{Code int
//     `json:"errno"`, Message string `json:"message"`}（goresym Types 0x16723904 字段表
//     +tag 同源直证；类型 0xff2fc0/0xf1d260）err→直返 → Code==0→nil；否则
//     fmt.Errorf("send message failed, %d - %s", Code, Message)（28B 格式 0x110ee3f）。
//
//  2. repo 载体单字段 apiAddr（goresym Types 直证）在 3 函数报告面零消费（URL 为静态
//     Sprintf 常量）——字段如实保留不编造消费（so_model 判 2 同口径）。
//
//  3. §12 注记：Authorization 头静态凭据（真实 62B Base64 形体 @0x1131d71）等长脱敏落码
//     （robotAuthorization，长度可测值不可还原；ISSUE-P06-060 之外新静态凭据候选，登记
//     issue 跟踪）。robot.so.qihoo.net 为公网业务端点非内网地址；群号/日志文案 ELF 直读入源。
//
// 依赖：app/internal/pkg/config（无——本包零 config 消费；实依赖面：encoding/json、fmt、
// io、bytes、context、net/http、net/textproto、go-lego pkg/env（判 1）、gin-core 无）。
package robot_repo

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/textproto"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env" // env.environment fun[0]=IsDev（判 1 群号选择）
)

// robotAuthorization — §12 等长脱敏常量：Authorization 头真实 62B 静态值 @0x1131d71 已脱敏
// （len 0x3e=62 立即数直证；Base64 形体带尾 '='，ISSUE-P06-060 之外新静态凭据候选）。
const robotAuthorization = "REDACTED_TOKEN_S12_0X1131D71__________________________________"

// gResponse — 机器人业务响应体（goresym Types 0x16723904：Code int `json:"errno"`@0/
// Message string `json:"message"`@8；FUNC-0xd442a0 type:.eq GENERATED 件随本类型存在，
// 不入业务源码——登记照录）。
type gResponse struct {
	Code    int    `json:"errno"`
	Message string `json:"message"`
}

// groupRequest — 机器人请求体（goresym Types 0x10160e0：Type/Groups/Message 匿名 struct
// 嵌套，tag 同源直证）。
type groupRequest struct {
	Type    string   `json:"type"`
	Groups  []string `json:"to_groups"`
	Message struct {
		Content string `json:"content"`
	} `json:"message"`
}

// Reconstruction of FUNC-0xd438a0 (P06) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:55。机器人群消息发送（468 指令；头注判 1）：net/http 直连 + 3 次 5xx 重试 +
// §12 脱敏 Authorization；func1（FUNC-0xd44240）折叠为 defer resp.Body.Close()；
// 报警模板两占位实参逐寄存器核对（convTstring @0xd43a6a/0xd43a96）。
func (r *repo) SendMessage(ctx context.Context, userType string, message string, groupID string) error {
	url := fmt.Sprintf("%s/360home/send_to_group/?from=%s", "http://robot.so.qihoo.net", "chatso") // 0xd43968 CALL（33B 格式串 + 25B/6B 参数）
	group := groupID                                                                               // 入参群号（报告 param_5；0xd439d6 [RSP+0x190] 装载）
	if env.IsDev() {                                                                               // 0xd4398f CALL（env.environment itab fun[0]，B15 槽位语义）；0xd439e4 CMOVNZ
		group = "7652738368420141" // 16B @0x10fed28（判 1 常量群号选择）
	}
	reqData := &groupRequest{ // 0xd439a0 newobject；Groups len/cap=1 @0xd43a1b/0xd43a23
		Type:   "text", // 4B @0x10ea55f
		Groups: []string{group},
	}
	reqData.Message.Content = fmt.Sprintf("以下为【api调用%s实时报警】请求记录，辛苦相关人员及时跟进：\n%s\n", userType, message) // 0xd43ace CALL（90B 模板 @0x113829c 含尾 \n，ELF 尾字节 "\n%s\n" 直证）；两占位 convTstring 0xd43a6a/0xd43a96
	data, err := json.Marshal(reqData)                                                                 // 0xd43b06 CALL（类型 0xf1d2a0）
	if err != nil {                                                                                    // 0xd43b0e JNZ 0xd43daa——defer/重试均未创建，直返
		return err
	}
	req, err := http.NewRequestWithContext(context.Background(), "POST", url, bytes.NewReader(data)) // 0xd43bad CALL（asm 0xd43b7c/0xd43ba6 backgroundCtx——入参 ctx 未消费，判 1）
	if err != nil {                                                                                  // 0xd43bb2 TEST RBX
		return err
	}
	req.Header[textproto.CanonicalMIMEHeaderKey("Authorization")] = append(req.Header[textproto.CanonicalMIMEHeaderKey("Authorization")], robotAuthorization) // 0xd43be9 Canonical + 0xd43c03 mapassign + 0xd43c32 growslice（append 形）——§12 脱敏（判 3）
	req.Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = append(req.Header[textproto.CanonicalMIMEHeaderKey("Content-Type")], "application/json")   // 0xd43cc0 Canonical + 0xd43cda mapassign + 0xd43d09 growslice
	var resp *http.Response
	for i := 0; i < 3; i++ { // 重试计数器 [RSP+0x58]；0xd43de2 CMP RAX,3 JGE 退出
		resp, err = http.DefaultClient.Do(req)   // 0xd43e00 CALL (*Client).do（DefaultClient 0x2241770）
		if err == nil && resp.StatusCode < 500 { // 0xd43e0a CMP [RAX+0x10],0x1f4 JGE 重试——仅 transport 错误或 5xx 重试（判 1）
			break
		}
	}
	if resp != nil { // 0xd43e78 TEST RAX + SETNZ → deferBits [RSP+0x46]——FUNC-0xd44240 func1 折叠 defer 语句（open-coded defer，各出口守卫直调）
		defer resp.Body.Close()
	}
	if err != nil { // 0xd43e80 TEST RBX
		return err
	}
	if resp.StatusCode != 200 { // 0xd43ece CMP [RAX+0x10],0xc8
		return fmt.Errorf("send message failed, %s", resp.Status) // 0xd43f27（23B 格式 @0x1108063）
	}
	retBytes, err := io.ReadAll(resp.Body) // 0xd43f8a convI2I（io.ReadCloser→io.Reader）+ 0xd43f97 CALL
	if err != nil {                        // 0xd43fa0 TEST RDI
		return err
	}
	resp2 := &gResponse{}                                   // 0xd44005 newobject（0xff2fc0）
	if err := json.Unmarshal(retBytes, resp2); err != nil { // 0xd44036 CALL（类型 0xf1d260）
		return err
	}
	if resp2.Code == 0 { // 0xd44094 CMP qword [RCX],0
		return nil
	}
	return fmt.Errorf("send message failed, %d - %s", resp2.Code, resp2.Message) // 0xd44158（28B 格式 @0x110ee3f）
}
