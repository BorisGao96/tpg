# FUNC-0xd438a0 — `app/internal/web/repository/api_repo/robot_repo.(*repo).SendMessage`（机器人群消息发送，net/http 直连）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) SendMessage(ctx context.Context, ...string) error`（DWARF 原型：*repo r + Context c + 多个 string 参数 + error ~r1；RTTI：func (*repo) SendMessage(...) error；param_3/param_4 为报警正文两占位、param_5 为非生产环境群号） |
| 源位 | /go/src/app/internal/web/repository/api_repo/robot_repo/repo_result.go:55（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 468（entry 0xd438a0，排他端 0xd44226，body 2438B；pclntab 槽位 2464B，含对齐填充 26B） |
| 入边 | DB CALL_DIRECT 入边=0（repo 接口方法，经 itab 分发），非缺口 |
| 出边 | 直呼 34 条全 DETERMINED（见 evidence）；关键业务边：fmt.Sprintf ×2 @0xd43968/0xd43ace、encoding/json.Marshal @0xd43b06、net/http.NewRequestWithContext @0xd43bad、net/textproto.CanonicalMIMEHeaderKey ×2 @0xd43be9/0xd43cc0、mapassign_faststr ×2 @0xd43c03/0xd43cda、net/http.(*Client).do @0xd43e00（DefaultClient）、io.ReadAll @0xd43f97（前置 convI2I @0xd43f8a）、encoding/json.Unmarshal @0xd44036、fmt.Errorf ×2 @0xd43f27/0xd44158；间接 1 条：deferred func1 CALL（resp.Body.Close，见 FUNC-0xd44240） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:55
func (r *repo) SendMessage(ctx context.Context, title, content string, ..., groupFallback string) error {
    url := fmt.Sprintf("%s/360home/send_to_group/?from=%s", "http://robot.so.qihoo.net", "chatso")
        // 0xd4394c LEA 0x11163fa + 0xd43953 MOV EBX,0x21（33B 格式串，E5 直读 "%s/360home/send_to_group/?from=%s"）
        // 参数头 @0x1af58e0/0x1af58f0（0xd43926/0xd4393d LEA，E5 直读表 → "http://robot.so.qihoo.net" 25B @0x110a9a9、"chatso" 6B @0x10f2db8）
        // 0xd43968 CALL Sprintf
    group := groupFallback
    if env.Active() { group = "7652738368420141" }   // 0xd43995 LEA 0x1014e60 + CALL（go-lego env.active 全局接口 fun[0]）
                                                     // 0xd439f4 LEA R8,[0x10fed28]（16 位数字群号，E5 直读 "7652738368420141"，生产群）
    reqData := &groupRequest{Type: "text", Groups: []string{group},
        Message: struct{Content string}{Content: fmt.Sprintf(<90B 中文报警模板 @0x113829c>, title, content)}}
        // 0xd439b5 "text" 4B @0x10ea55f；0xd43ace CALL Sprintf（90B 模板 E5 直读："以下为【api调用%s实时报警】请求记录，辛苦相关人员及时跟进：\n%s"）
    data, err := json.Marshal(reqData)               // 0xd43b06；err!=nil 直接返回
    req, err := http.NewRequestWithContext(context.Background(), "POST", url, bytes.NewReader(data))
                                                     // 0xd43bad；Reader 构造 @0xd43b2e/0xd43b58（bytes.Reader 类型 0x100a8a0 @0xd43b27）
    req.Header["Authorization"] = append(..., <62B 静态凭据 @0x1131d71>)   // 0xd43be9/0xd43c03；凭据按 §12 仅登记坐标+形体：62B、[A-Za-z0-9] 主体+少量符号、尾部 '='（Base64 形体，Basic 类 Authorization 值），值不复现
    req.Header["Content-Type"] = append(..., "application/json")           // 0xd43cc0/0xd43cda
    var resp *http.Response
    for i := 0; i < 3; i++ {                          // 重试循环（append 内联 growslice @0xd43c32/0xd43d09）
        resp, err = http.DefaultClient.Do(req)        // 0xd43e00 CALL (*Client).do
        if err == nil && resp.StatusCode < 500 { break }   // 5xx 才重试，共 3 次
    }
    if resp != nil { defer resp.Body.Close() }        // 0xd43e44 LEA R8,[0xd44240]（defer 闭包 {fn=func1, Body.tab, Body.data}）
    if err != nil { return err }
    if resp.StatusCode != 200 { return fmt.Errorf("send message failed, %s", resp.Status) }  // 0xd43f27（17B 格式）
    retBytes, err := io.ReadAll(resp.Body)            // 0xd43f8a convI2I（io.ReadCloser→io.Reader）；0xd43f97 CALL ReadAll
    if err != nil { return err }
    resp2 := new(gResponse)                           // 0xd44005 newobject（24B：Code int@0、Message string@8，E5 字段表 0xff2fc0）
    if err := json.Unmarshal(retBytes, resp2); err != nil { return err }   // 0xd44036
    if resp2.Code == 0 { return nil }
    return fmt.Errorf("send message failed, %d - %s", resp2.Code, resp2.Message)   // 0xd44158（28B 格式）
}
```
- 响应协议：业务侧 `gResponse{Code, Message}`（ELF 字段表直读），Code==0 视为成功。
- 重试语义：仅对 transport 错误或 HTTP 5xx 重试，3 次上限；非 200（含 4xx）直接业务错误。
- 凭据面：Authorization 头为编译期静态值（ISSUE-P06-060 五处之外的新静态凭据候选——终报列明，值按 §12 不复现）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| URL 组装 | 0xd4394c/0xd43953/0xd43968（格式串 33B + "http://robot.so.qihoo.net"/"chatso" E5） |
| 环境分支 | 0xd43995 CALL（env.active fun[0]）；0xd439f4 LEA 0x10fed28（生产群号 16B，E5） |
| 请求体 | 0xd43ace Sprintf（90B 中文模板 @0x113829c，E5）；0xd43b06 Marshal |
| 头写入 | 0xd43be9/0xd43c03（Authorization，值 @0x1131d71 仅坐标）；0xd43cc0/0xd43cda（Content-Type） |
| 重试循环 | 0xd43e00 CALL (*Client).do；上限 3、<500 判定 |
| defer Close | 0xd43e44 `LEA R8,[0xd44240]`；闭包 {fn,Body.tab,Body.data} |
| 响应解析 | 0xd43f8a convI2I；0xd43f97 ReadAll；0xd44036 Unmarshal；0xd44158 Errorf |

## 端点/协议语义
POST `http://robot.so.qihoo.net/360home/send_to_group/?from=chatso`，JSON 体 groupRequest{Type:"text",Groups:[群号],Message.Content:中文报警模板}；Authorization 头静态凭据；响应 gResponse JSON。

## 并发面（Go 专项）
- 无 goroutine/channel/mutex。defer resp.Body.Close()（FUNC-0xd44240）为单 defer；重试循环串行。DefaultClient 共享（标准库线程安全）。

## 未决问题
1. SendMessage 的上游调用方经接口分发，DB 无直呼入边——模块内后续函数补全。
2. Authorization 静态凭据的处置（轮换+配置化迁移）——建议并入 ISSUE-P06-060 登记语义（本批不直接改册，终报列明）。
3. 报警模板两占位实参已逐寄存器核对（convTstring @0xd43a6a/0xd43a96），但源码参数名 DWARF 缺失（params_missing），命名留 P07。

## 证据分级
E1 symtab/DWARF；E2 asm/伪代码逐坐标；E3 DB 出边 34 条 + 间接 defer 边；E5 ELF 直读（URL 串、群号、模板、gResponse/groupRequest 字段表、凭据坐标）。
