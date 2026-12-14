// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe89980 — `middleware.(*middleware).doProcessPrompt`（Prompt 链 do 层）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) doProcessPrompt(c gin-core.Context) (int, int, string)` |
| 源位 | middle_process_prompt.go:46（DWARF） |
| 指令数 | 429（entry 0xe89980，body_end(excl) 0xe8a2b3，body 2355B；master 槽位 2368B，两口径并存） |
| 调用方 | FUNC-0xe895e0 @0xe89648；下游 updateParamByPrompt 0xe8a2c0 @0xe89eed（rel32 自证 ✓；isDispatch=XOR EDI,EDI=false） |

## 语义（伪源码重建；browser do 层骨架 + 4 处 prompt 增量）
```go
func (m *middleware) doProcessPrompt(c core.Context) (int, int, string) {
    // ①body 读+回卷 #1（同 browser：io.ReadAll→NopCloser(NewBuffer)）
    reply := new(entity.CompletionsParam)                                  // 0x10c59e0
    if err := c.ShouldBindJSON(reply); err != nil {
        log.Error(c, []interface{}{err.Error(), c.Mid()})
        return 400, 1001, "请检查参数类型和必传参数"                         // @0x11199dc
    }
    // ②回卷 #2
    c.Set("original_params", string(json.Marshal(reply)))                  // 【增量1】键 15B；convT+Marshal+Set fun[43]（伪代码 `prStack[0xb]` itab 调用点）
    replyNew, err, errno := m.updateParamByPrompt(c, *reply, false)        // @0xe89eed
    if err != nil {
        if errno==10128 || errno==10112 || errno==10113 {                  // 【增量2】0xe89f80/0xe89f89/0xe89f92 CMP RCX,0x2790/0x2780/0x2781
            return 400, 1001, codeText[errno]                              // mapaccess1_fast64 0xf8f2c0
        }
        return 500, errno, codeText[errno]
    }
    reply.Model = replyNew.Model /*+伴生字段*/
    c.Set("request_model", replyNew.Model)                                 // 【增量3】键 13B
    c.Set("messages_outer", string(json.Marshal(replyNew.Messages)))       // 【增量4】键 14B@0x10fbddf @0xe8a0e6；Message slice Marshal
    b, _ := json.Marshal(replyNew)
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 回卷 #3
    return 200, 0, ""
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 特判集 | 0xe89f80 0x2790 / 0xe89f89 0x2780 / 0xe89f92 0x2781；公共返回 0xe89fa4-0xe89fbf（EAX=0x190 EBX=0x3e9） |
| Set×3 | original_params / request_model / messages_outer（0xe8a0e6 LEA 0x10fbddf，14B 原图解码 "messages_outer"） |
| isDispatch=false | 0xe89edb XOR EDI,EDI |
| 回卷×3+Marshal | 同 browser 常量集（0x100a7e0/0x1009ee0/0xffca80/0x10c59e0/0x521c60） |

## 未决问题（置信声明）
1. errno 10113（0x2781）在本批 updateParamByPrompt/replaceToolsQueryValue asm 中**无生产点**（MOV ECX,0x2781 零命中）——可能由 isDispatch=true 调用方或更深层产生，或为不可达历史分支 → 开放问题（asm 事实 A；来源 C）。
2. original_params/messages_outer 的消费方 → c.Set 上下文键的读取方属 P08 数据流域（本批仅登记写入事实）。

## 证据分级
E1 常量集互证（B10/B11）+键串原图解码；E2 asm/伪代码逐坐标；E3 DB 边（←0xe895e0、→0xe8a2c0 DIRECT）；E5 三方一致；接口槽位引自 ART-P06-094。

【勘误 S-20261214-001（R5AA）】非 200 信封 Message=codeText[errCode]+":"+reason 两段拼接（concatstring3@0xe8984a），非三段序。
