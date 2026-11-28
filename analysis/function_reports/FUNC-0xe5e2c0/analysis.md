# FUNC-0xe5e2c0 — `middleware.(*middleware).doModelRedirectForEvaluate`（Evaluate 变体编排核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) doModelRedirectForEvaluate(c core.Context) (int, int, string)`（Ghidra DWARF multireturn_int_int_string_） |
| 源位 | middle_model_redirect.go:109（DWARF） |
| 边界 | entry 0xe5e2c0，end_va_exclusive 0xe5e945（末条 `JMP 0xe5e2c0`@0xe5e940+5B），body 1669B，313 指令；master 槽位 1696B=entry..next entry 含对齐填充，两口径并存已声明 |
| 调用方 | ModelRedirectForEvaluate.func1 @0xe5e040（本组，唯一 DB 入边）；itab 槽 31 getter 注册（P05 route_registration_evidence itabs slots[31]） |
| 被调 | io.ReadAll 0x481b20、newobject 0x412380、convI2I 0x40fe80、assertI2I2 0x40ff80、convT 0x40fac0、log.Error 0xd1bea0、getModelRedirect 0xe5e960（本组）、config.GetCnf 0xd17160、mapaccess2_faststr 0x417a80、json.Marshal 0x521c60、duffzero/duffcopy×N、morestack_noctxt |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) doModelRedirectForEvaluate(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil {                                // fun[37]@+0x140 0xe5e300 间接
        bodyBytes, _ = io.ReadAll(c.Request().Body)             // 0xe5e3ef/0xe5e430；error 丢弃
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes)) // ★ 复位①0xe5e393 段（WriterTo 分流同族）
    reply := new(chat_service.CompletionsEvalParam)              // newobject(0x10564c0) 0xe5e428
    if err := c.ShouldBindJSON(reply); err != nil {             // fun[50]@+0x1a8 0xe5e382 间接（型 *CompletionsEvalParam 0xf157a0，LEA 0xe5e4cd）
        log.Error(c, err.Error(), c.Mid())                       // 0xe5e4e2 后 err/Mid 段；log.Error 0xe5e8f6
        return 400, 1001, "请检查参数类型和必传参数"              // 串 36B@0x11199dc（0xe5e8xx 段，同族常量）
    }
    reply.Model = "360gpt-pro"                                   // ★ 强制改写①：0xe5e4f5 len=0xa + 0xe5e511 LEA 0x10f7c50 —— 不读请求 Model，bind 值被无条件覆盖
    redirected, err, errCode := m.getModelRedirect(c, "360gpt-pro")   // 0xe5e538 CALL（实参即常量串 {0x10f7c50,0xa}，0xe5e51b/0xe5e533）
    if err != nil {                                              // 0xe5e560 TEST（err.tab；同族 TEST 位置）
        return 500, errCode, codeText[errCode]                   // mapaccess1(codeText) 段
    }
    reply.Model = redirected                                     // 0xe5e5xx 段（同 doModelRedirect 形）
    cfg, err2 := config.GetCnf()                                 // 0xe5e593；512B 双拷贝
    if err2 == nil {                                             // TEST RAX 同族门
        if val, ok := cfg.aliasMap[reply.Model]; ok {            // mapaccess2_faststr(map[string]string 0xf8c260)
            reply.Model = val                                    // ★ 改写②：配置别名
        }
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(json.Marshal(reply)))   // ★ 复位②（ Marshal 0xe5e660 段；改写后 Eval 参数整体重 marshaled——注意含非 Model 字段原值回写）
    return 200, 0, ""
}
```

## 决策表（与 doModelRedirect 差异即决策）
| # | 条件 | 行为 | 对照 doModelRedirect |
|---|---|---|---|
| 1 | bind 失败 | (400,1001,"请检查参数类型和必传参数") | 同 |
| 2 | 无条件 | Model ← "360gpt-pro"（请求值丢弃） | 后者按请求 Model 分支（request_model Set + 工具分支） |
| 3 | getModelRedirect err≠nil | (500, errCode, codeText[errCode]) | 同 |
| 4 | aliasMap 命中 | Model ← alias 值 | 同 |
| 5 | 其余 | (200,0,"")，Body=marshal(reply) | 同 |

## 变体差异表（ModelRedirect vs ModelRedirectForEvaluate，对照 B10/B11 Evaluate 变体模式）
| 维度 | doModelRedirect (0xe5d680) | doModelRedirectForEvaluate (0xe5e2c0) |
|---|---|---|
| 参数型 | CompletionsParam 0x10c59e0（*T 0xf15760） | CompletionsEvalParam 0x10564c0（*T 0xf157a0） |
| 请求 Model 处理 | 读 bind 值；Set("request_model") 快照 | 不读；恒置 "360gpt-pro"（0x10f7c50） |
| 工具/ToolChoice 分支 | 有（function 工具 + 非"none" → 360gpt-turbo-32k-agent） | 无（asm 无 0x6e6f6974636e7566/无 0x656e6f6e） |
| Body 复位次数 | 3（读后/bind 后/marshal 后） | 2（读后/marshal 后）——bind 消耗后无原文复位 |
| 映射层数 | 常量改写 + KeyInfo map + aliasMap | KeyInfo map（固定键 360gpt-pro）+ aliasMap |
| 骨架 | 读体→bind→改写→marshal 重绑→(200,0,"") | 同构（B10「ForEvaluate 104/109 指令级同构」、B3 checkApikeyLimitForEvaluate 同型——ForEvaluate 后缀=参数型替换+强制模型+砍分支的家族级模式） |

## CALL 统计
DIRECT 34（duffzero/duffcopy 内条目 4 处；全部 rel32 字节级自证==DB 边，双向精确相等）；INDIRECT 8（Request×3 fun[37]、ShouldBindJSON fun[50]、Mid/err.Error 等——槽位引自 ART-P06-094）。

## 未决问题（置信声明）
1. CompletionsEvalParam 与 CompletionsParam 字段差异（Eval 型是否含 Messages/Functions）未逐一落表（E1 解码留 P08；本函数仅触碰 Model 字段，置信 A：仅 +Model 偏移被写）。
2. 强制 "360gpt-pro" 后 getModelRedirect(c, "360gpt-pro") 固定键——KeyInfo map 若无该键则 Model 保持常量（被调语义，置信 A）。
3. 复位②（marshal 后）落盘的是含强制 Model 的整个 Eval 参数——对下游（Evaluate handler）语义影响留 P08/P10（置信 A：字节事实）。

## 证据分级
E2 asm/伪代码逐坐标（强制改写 LEA 0x10f7c50+len 0xa 立即数对、bind 型指针 0xf157a0、GetCnf 门 TEST RAX）；E3 DB 调用边（入 1/出 34）；E5 三方一致；E1 槽位引自 ART-P06-094；变体对照引 B10/B3/B11 既有结论。
