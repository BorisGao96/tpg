// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8eea0 — `middleware.(*middleware).doProcessRetrieval`（Retrieval 链 do 层）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) doProcessRetrieval(c gin-core.Context) (int, int, string)` |
| 源位 | middle_process_retrieval.go:48（DWARF） |
| 指令数 | 406（entry 0xe8eea0，body_end(excl) 0xe8f753，body 2227B；master 槽位 2240B，两口径并存） |
| 调用方 | FUNC-0xe8ec20 @0xe8ec80；下游 updateParamByRetrieval 0xe8f760 @0xe8f40b（rel32 自证 ✓） |

## 语义（伪源码重建；browser do 层骨架；无 Set 打点，特判集=RetrievalStruct 校验错误码全集）
```go
func (m *middleware) doProcessRetrieval(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷 #1（0xe8ef6c）
    reply := new(entity.CompletionsParam)                                  // 0x10c59e0 @0xe8f08a
    if err := c.ShouldBindJSON(reply); err != nil {
        log.Error(c, []interface{}{err.Error(), c.Mid()})
        return 400, 1001, "请检查参数类型和必传参数"                        // 0xe8f1d6（0x11199dc）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷 #2
    replyNew, err, errno := m.updateParamByRetrieval(c, *reply)            // 0xe8f40b
    if err != nil {
        switch errno {                                                     // 0xe8f4a0-0xe8f4e0 CMP RCX,{0x2786,0x2785,0x2787,0x2778,0x27a9,0x27aa,0x2779}
        case 10118,10117,10119,10104,10153,10154,10105:
            return 400, 1001, codeText[errno]                              // 0xe8f4e9→mapaccess1_fast64；EAX=0x190/EBX=0x3e9 @0xe8f503/0xe8f508
        default:
            return 500, errno, codeText[errno]                             // 0xe8f516→0xe8f538 EAX=0x1f4
        }
    }
    reply.Model = replyNew.Model /*+伴生字段*/                              // duffcopy @0xe8f410-0xe8f48f
    b, _ := json.Marshal(reply)                                            // convT 0x10c59e0 @0xe8f557/0xe8f5b3 + Marshal
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 回卷 #3
    return 200, 0, ""
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 特判集 7 值 | 0xe8f4a0 0x2786 / 0xe8f4a9 0x2785 / 0xe8f4b2 0x2787 / 0xe8f4c0 0x2778 / 0xe8f4c9 0x27a9 / 0xe8f4d2 0x27aa / 0xe8f4e0 0x2779 |
| 编排 | 0xe8f40b CALL 0xe8f760；0xe8f493 TEST RAX |
| 无 Set | 全 asm 无 rodata 打点键 LEA（仅 0x11199dc 与类型地址） |

## 未决问题（置信声明）
1. 10104/10105/10117-10119/10153/10154 文案 → MOD-012（值域与 retrieval 核 RetrievalStruct 校验一一对应，B）。

## 证据分级
E1 常量集互证；E2 asm/伪代码逐坐标；E3 DB 边（←0xe8ec20、→0xe8f760 DIRECT）；E5 三方一致；接口槽位引自 ART-P06-094。


> 复审勘误注记（B12 复审 P2，2026-11-28）：本文件此前将 errno 0x27a9/0x27aa 误标为 10121/10122；正确值 10153/10154（10121/10122=0x2789/0x278a，全组 asm 零存在）。hex 锚点与控制流未改动。

【勘误 S-20261214-001（R5AA）】复位仅两处（读后/重 marshal 后），报告面「复位 #2 bind 后原文复位」不存在；cfg.Tools 判定为数组指针 !=nil（0xe8f269）。
