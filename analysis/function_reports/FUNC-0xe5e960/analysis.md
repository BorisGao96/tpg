# FUNC-0xe5e960 — `middleware.(*middleware).getModelRedirect`（模型重定向解析核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) getModelRedirect(c core.Context, model string) (string, error, int)`（RTTI from_rtti_method，Ghidra DWARF 头注释） |
| 源位 | middle_model_redirect.go:138（DWARF） |
| 边界 | entry 0xe5e960，end_va_exclusive 0xe5ec65（末条 `JMP 0xe5e960`@0xe5ec60+5B），body 773B，153 指令；master 槽位 800B=entry..next entry 含对齐填充，两口径并存已声明 |
| 调用方（DB CALL_DIRECT 入边 7） | 本组：updateParamByModelDispatch @0xe5ce63、doModelRedirect @0xe5dba3、doModelRedirectForEvaluate @0xe5e538；跨批（B11 已证，互证一致）：checkParamRangeForCreateAssistant @0xe7f395（FUNC-0xe7efe0）、updateParamByBrowser @0xe881a0（0xe87f00）、updateParamByRetrieval @0xe90482（0xe8f760）、updateParamByWebSearch.func4 @0xe95bcf（0xe95ac0） |
| 被调 | net/textproto.MIMEHeader.Get 0x73ebc0（DIRECT）、runtime.memequal 0x407780×2、runtime.mapiterinit 0x4141c0、runtime.mapiternext 0x414460、runtime.panicSliceB 0x474120、runtime.duffzero/duffcopy 内条目×4、morestack_noctxt 0x471de0 |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) getModelRedirect(c core.Context, model string) (string, error, int) {
    auth := c.Header().Get("Authorization")                 // fun[19]@itab+0xb0（0xe5e9af 间接）；Get 0xe5e9c0
    hasBearer := len(auth) >= 7 && auth[:7] == "Bearer "    // 0xe5e9c5 JGE + memequal(0x10f3cdc,7) 0xe5e9eb
    key := auth                                             // 无 Bearer 前缀 → 原串整串作为 key
    if hasBearer { key = auth[7:] }                          // 0xe5ea10 ADD RBX,-7（len==7 时 ptr 不前移，空串）；越界panic边 0xe5ea0a→panicSliceB 0xe5ec22（len≥7 下不可达）
    admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, key)   // fun[0]@itab+0x18（0xe5ea80 间接；m+0x18/0x20 = admManageApi iface）
    if err != nil { return model, err, errCode }             // 0xe5eaf3 TEST RAX→0xe5eb5b：原 model 原样返回，err/errCode 透传
    if admKeyInfo.gate(@+0x00) == 0 {                        // 0xe5eaf8 CMP [resp word0],0；≠0 → 不查映射（0xe5eb49）
        if v, ok := admKeyInfo.modelMap(@+0x40)[model]; ok { // map[string]string；mapiterinit 0xe5eb42
            model = v                                        // 命中：model = map 值（0xe5ebed-0xe5ec00）
        }
    }
    return model, nil, 0                                     // 0xe5eb7d-0xe5eb91（err{0,0}，errCode 0）
}
```

## 决策表
| 输入条件 | 判据坐标 | 结果 |
|---|---|---|
| Authorization 头缺失/空 | Header().Get 返回 "" | len<7 → key 整串分支（空 key 传 GetKeyInfo） |
| auth 以 "Bearer " 开头 | memequal@0xe5e9eb AL=1 | key=auth[7:]（纯 key） |
| auth 无 "Bearer " 前缀 | 0xe5ea02 TEST CL=0 | key=auth 整串（E2 实证：RAX/RBX 不裁剪直达 GetKeyInfo 实参） |
| GetKeyInfo err≠nil | 0xe5eaf3 TEST RAX | 返回 (入参 model 原样, err, errCode) —— 调用方按 errCode 走 codeText |
| resp+0x00 门字段 ≠0 | 0xe5eaf8 CMP | 跳过映射，返回 (model 原样, nil, 0) |
| resp+0x40 map 命中 model | memequal@0xe5ebe4 | 返回 (map 值, nil, 0) |
| map 未命中/空 map | iter.key==nil 0xe5ebaa | 返回 (model 原样, nil, 0) |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| "Authorization" 13B | 0x10fabe4（LEA 0xe5e9b1 / MOV ECX,0xd 0xe5e9b8） |
| "Bearer " 7B | 0x10f3cdc（0xe5e9df/0xe5e9e6） |
| KeyInfoResponse 128B | 栈结果区 [RSP+0..0x80)，duffcopy@0x4746d0（=duffcopy 基 0x4743c0+0x310，8 块×16B=128B）；+0x00 门字段（0xe5ea83 [RSP]→[0x1b8]→[0x130]）、+0x40 map（copy2 基 [0x138]+0x40=[0x178]→mapiterinit） |
| 返回 ABI | (string→RAX,RBX; error→RCX,RDI; int→RSI)；err 路三寄存器重组装 0xe5eb5b-0xe5eb6c |

## 与 B11-C 互证（EV 契约衔接）
FUNC-0xe7efe0（checkParamRangeForCreateAssistant，B11 组 C）在 360GPT 分支调用本函数 @0xe7f395（rel32=-133690，DB 边一致）并只用其返回值作 GetModelConfig 实参——本组全量展开证实其语义：返回值 = Authorization Bearer key → admManageApi.GetKeyInfo → 响应 +0x40 map 对入参 model 的重映射值（未命中/门字段置位则原样）；err 时返回原 model 非零 err——两报告对「返回值=重定向后模型名」的用法判定一致（E5）。

## CALL 统计
DIRECT 11（全部 rel32 字节级自证==DB 边，双向精确相等，汇总见 evidence.json）；INDIRECT 2（0xe5e9af c.Header fun[19]、0xe5ea80 GetKeyInfo fun[0]@+0x18——槽位引自 ART-P06-094 与 B11 admManageApi 解码）。

## 未决问题（置信声明）
1. KeyInfoResponse +0x00 门字段与 +0x40 map 的字段名（类型级来源）→ E1 解码补充；+0x28 SafetyChecker 已由 B11（FUNC-0xe6b7a0）在同响应类型解码，本报告仅落偏移（置信 A：偏移；B：字段语义名）。
2. GetKeyInfo 接口方法名 fun[0]=GetKeyInfo 承自 B11 组报告（e675e0/e80960），本批以 itab+0x18 槽位坐标互证，未重复解码 admManageApi 全接口（置信 A：槽位坐标；方法名引用 ART-P06-094/B11）。

## 证据分级
E2 asm/伪代码逐坐标（Bearer 判据、切片运算、返回路重组装）；E3 DB 调用边（出 11 DIRECT + 入 7，全部坐标落档）；E5 三方一致（asm+伪代码+DB；map 类型 map[string]string 由 mapiterinit 类型实参 0xf8c260 LEA 自证，同型亦见 doModelRedirect aliasMap）。
