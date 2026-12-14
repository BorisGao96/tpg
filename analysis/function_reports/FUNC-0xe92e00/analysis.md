// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# doProcessWebSearch（WebSearch 编排核心）
（`app/internal/router/middleware.(*middleware).doProcessWebSearch`，源位 middle_process_web_search.go:71；entry 0xe92e00，指令数 324，body 排他端 0xe934f9，body 1785B；master 槽位口径见 metadata，两口径并存）

## 身份/边界
调用方 ProcessWebSearch.func1 @0xe92be0（rel32=0x21b 自证 ✓）；下游 updateParamByWebSearch 0xe93500 @0xe931cb（rel32=0x30e ✓）、io.ReadAll、bytes.Buffer、log.Error 0xd1bea0、mapaccess1_fast64(codeText)。

## 语义（伪源码；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) doProcessWebSearch(c core.Context) (httpCode, errCode int, reason string) {
    bodyBytes, err := io.ReadAll(c.Request().Body)          // c.Request slot37(itab+0x140)；req.Body=[req+0x40/0x48]
    buf := bytes.NewBuffer(bodyBytes)                        // newobject(bytes.Buffer 0x100a7e0)
    c.Request().Body = io.NopCloser(buf)                     // assertI2I2(io.WriterTo)：nil→nopCloser 0x1afb3c0，else nopCloserWriterTo 0x1afb398
    reply := new(chat_service.CompletionsParam)              // 0x10c59e0；ShouldBindJSON slot50(itab+0x1a8)
    if err := c.ShouldBindJSON(reply); err != nil {
        log.Error(c, err.Error(), c.Mid())                   // [errtab+0x18]/slot27 Mid(itab+0xf0)；[2]any
        return 400, 1001, "请检查参数类型和必传参数"           // 0x190/0x3e9/36B@0x11199dc
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))   // 第二次重置=原始字节
    replyNew, errCode, err := m.updateParamByWebSearch(c, *reply) // 大结构栈传参（duffcopy 528B 区）
    if err == nil {
        reply.Model = replyNew.Model                          // wbMove 拷回改写字段
        body, _ := json.Marshal(reply)
        c.Request().Body = io.NopCloser(bytes.NewBuffer(body))   // 下游读到改写后 body
        return 200, 0, ""
    }
    if errCode == 10116 || errCode == 10117 || errCode == 10119 || errCode == 10104 || errCode == 10105 {
        return 400, 1001, codeText[errCode]                   // 400 路固定回 1001（asm 0xe932b1）
    }
    return 500, errCode, codeText[errCode]                    // 500 路透传 errCode（asm 0xe932e6）
}
```

## 组合逻辑对照（vs WSR 组合族）
- 与 doProcessWebSearchAndRetrieval（0xe9d4a0）前置完全同构（读体→重置→绑定→log.Error/400/1001 同串→重置）；差异在于本函数**单 goroutine 内联**调用 updateParamByWebSearch，WSR 版 fork 两 goroutine。
- 400 码表：单族 {10104,10105,10116,10117,10119}；WSR 版多 {10118(0x2786),10153(0x27a9),10154(0x27aa)}。
- codeText 全局 map[int]string@[0x2262398]（maptype 0xf8f2c0），值为 code 文案。

## 证据
E2 全坐标；E3 DB 边（caller 0xe92b80×1；callees 33 直呼）；E5。置信 A。

【勘误 S-20261214-002（波3残量 526e87f 交付对拍，外审简报 d31dd8a 披露，asm 直证）】上伪代码两处以本注记为准：①body 复位仅两次——ReadAll 后 reset①（0xe92ec4-0xe92fc9）与成功路 Marshal 后 reset③（0xe933ad-0xe934b5）；bind 与 updateParamByWebSearch 之间无"第二次重置"（行 19 "第二次重置=原始字节"系报告面误记；行 35 前置链"读体→重置→绑定→…→重置"同误）。②成功路为 *reply=replyNew 整体拷回（Model 单写 0xe9332e + duffcopy 0xe93341，同 doProcessPrompt/doProcessRetrieval 形态），非仅 reply.Model 单字段 wbMove。
