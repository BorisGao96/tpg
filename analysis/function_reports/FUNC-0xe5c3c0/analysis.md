# FUNC-0xe5c3c0 — `middleware.(*middleware).doModelDispatch`（Dispatch 请求体改写编排核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) doModelDispatch(c core.Context) (int, int, string)`（Ghidra DWARF multireturn_int_int_string_；寄存器返回 httpCode→RAX、errCode→RBX、reason→RCX,RDI——func1 读回序互证） |
| 源位 | middle_model_dispatch.go:40（DWARF） |
| 边界 | entry 0xe5c3c0，end_va_exclusive 0xe5cb90（末条 `JMP 0xe5c3c0`@0xe5cb8b+5B），body 2000B，355 指令；master 槽位 2016B=entry..next entry 含对齐填充，两口径并存已声明 |
| 调用方 | ModelDispatch.func1 @0xe5c088（本组，唯一 DB 入边） |
| 被调 | io.ReadAll 0x481b20、convI2I 0x40fe80、newobject 0x412380、assertI2I2 0x40ff80、convT 0x40fac0、log.Error 0xd1bea0、updateParamByModelDispatch 0xe5cba0（本组）、json.Marshal 0x521c60、wbMove 0x418b20、duffzero/duffcopy×N、morestack_noctxt |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) doModelDispatch(c core.Context) (int, int, string) {
    var body []byte
    if c.Request().Body != nil {                              // fun[37]@+0x140 0xe5c400 间接；Body=http.Request+0x40
        body, _ = io.ReadAll(c.Request().Body)                // convI2I(io.ReadCloser 0xfa5aa0) 0xe5c441 + ReadAll 0xe5c44e；error 丢弃（RDI/RSI 不落存储）
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(body))     // ★ 复位①0xe5c48c-0xe5c5a6：newobject(bytes.Reader 型 0x100a7e0){ptr,len,cap}；assertI2I2(io.WriterTo 0xfa5fa0) 分流 nopCloserWriterTo(0x1afb398)/nopCloser(0x1afb3c0) 两 itab
    reply := new(chat_service.CompletionsParam)                // newobject(0x10c59e0) 0xe5c5aa
    if err := c.ShouldBindJSON(reply); err != nil {           // fun[50]@+0x1a8 0xe5c5e2 间接（eface{*CompletionsParam 0xf15760, reply}）
        log.Error(c, err.Error(), c.Mid())                     // fun[27]@+0xf0 0xe5c5e2段 Mid；[]any{errstr, mid} 2 元（0xf4c320）；log.Error 0xe5c6e7
        return 400, 1001, "请检查参数类型和必传参数"             // 0x190/0x3e9/串 36B@0x11199dc（0xe5c6ec-0xe5c6fd）
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(body))     // ★ 复位②0xe5c70b-0xe5c836（同一 body 新 Reader——bind 消耗 reader① 后下游可复读原文）
    param2, errCode, err := m.updateParamByModelDispatch(c, *reply)   // 0xe5c8cb CALL（param 按栈值拷 344B：word0 0xe5c878 + duffcopy@0x47461a 336B）
    if err != nil {                                            // 0xe5c953 TEST RAX（err.tab）
        return 500, errCode, codeText[errCode]                 // 0xe5cb30-0xe5cb67：mapaccess1_fast64(map[int]string 0xf8f2c0, web_code.codeText@0x02262398, RCX=errCode)；0x1f4=500
    }
    *reply = param2                                            // wbMove(0x10c59e0) 0xe5c980 + duffcopy 0xe5c9b2 回写改写后参数
    b, _ := json.Marshal(*reply)                               // convT 0xe5c9c2 + Marshal 0xe5c9d1
    c.Request().Body = io.NopCloser(bytes.NewReader(b))        // ★ 复位③0xe5c9ee-0xe5cb17：改写后 JSON 作为新请求体
    return 200, 0, ""                                          // 0xe5cb1b-0xe5cb24
}
```

## 决策表（错误口与数据流）
| 条件 | 判据坐标 | 出口 |
|---|---|---|
| ShouldBindJSON err≠nil | 0xe5c5e4 TEST RAX | (400, 1001, "请检查参数类型和必传参数") + log.Error(c, err.Error(), c.Mid()) |
| updateParam err≠nil | 0xe5c953 TEST RAX | (500, errCode, codeText[errCode])——reason 为运营文案表值 |
| 其余 | — | (200, 0, "")；请求体已替换为改写后 JSON |

写点清单（本函数）：c.Request().Body 三次重绑（原 bytes / 原 bytes / marshal(改写后 param)）——参数改写本身不在本函数，经 updateParamByModelDispatch 返回值落地后经 Body 重绑传递给下游（ParamValidate→handler），无 c.Set 调用。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Body 偏移 http.Request+0x40 | 0xe5c402 CMP [RAX+0x40],0 |
| io.ReadAll err 丢弃 | 0xe5c44e CALL 后仅存 RAX/RBX/RCX（0xe5c453-0xe5c463） |
| bytes.Reader 型 | 0x100a7e0（newobject 0xe5c493/0xe5c733/0xe5ca16；Ghidra 命名 bytes.Buffer 型，字段写入 {array,len,cap}+零值尾一致） |
| ShouldBindJSON 型参 | *CompletionsParam 0xf15760（LEA 0xe5c5cd） |
| 栈参数区/返回区 | 参数 344B@[RSP+0..0x158)、返回 344B@[RSP+0x158..0x2b0)（word0@[0x158]、body@[0x160..0x2b0)） |
| "请检查参数类型和必传参数" | 0x11199dc，36B UTF-8（0xe5c6f6 LEA + 0xe5c6fd len 0x24） |

## 与 func1 契约
func1（0xe5c020）以 RAX=m、RBX=c.tab、RCX=c.data 调用（0xe5c088 rel32 自证），按 (RAX,RBX,RCX,RDI)=(httpCode,errCode,reason.ptr,reason.len) 读回——本函数两错误口/一成功口的三元组与 func1 的 httpCode==200 短路、AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Code:FormatInt(errCode), Message:codeText[errCode]+":"+reason}) 互锁（E5）。

## CALL 统计
DIRECT 38（duffzero/duffcopy 内条目 5 处；全部 rel32 字节级自证==DB 边，双向精确相等）；INDIRECT 12（Request×5 fun[37]、ShouldBindJSON fun[50]、Mid fun[27]、ShouldBindJSON 段 err.Error/Mid 为 err iface fun[0] 等——槽位引自 ART-P06-094）。

## 未决问题（置信声明）
1. io.ReadAll 的 error 丢弃（0xe5c44e 后 RDI/RSI 未落存储）——源码级 `body, _ =` 形态，读体失败退化为空体继续（置信 A：asm 事实；行为影响留 P10）。
2. 复位②（0xe5c70b 段）紧随 bind 之后、updateParam 之前——asm 序实证；其必要性（updateParam/下游是否复读原文）属调用方行为，本函数边界内仅保证「bind 后 Body 可复读原文」（置信 A：位置）。
3. bytes.Reader vs bytes.Buffer：Ghidra DWARF 命名 bytes_Buffer___Struct_type，字段写 {array,len,cap} 且尾字零值两型皆容；不影响语义（Reader/Buffer 均实现 io.WriterTo→nopCloserWriterTo 分流）（置信 A：行为；B：具体型名）。
4. updateParam 返回的 error 恒 nil（被调四出口全零自证）——本函数 500 口当前不可达（由被调决定），跨函数事实双报告互证（置信 A）。

## 证据分级
E2 asm/伪代码逐坐标（三段 Body 重绑、栈参数/返回区偏移、错误三元组立即数）；E3 DB 调用边（入 1/出 38）；E5 三方一致；E1 类型/槽位引自 Ghidra DWARF 名与 ART-P06-094。
