// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe876e0 — `middleware.(*middleware).doProcessBrowser`（Browser 链 do 层）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) doProcessBrowser(c gin-core.Context) (int, int, string)` |
| 源位 | middle_process_browser.go:46（DWARF） |
| 指令数 | 372（entry 0xe876e0，body_end(excl) 0xe87ef9，body 2073B；master 槽位 2080B，两口径并存） |
| 调用方 | FUNC-0xe87380 @0xe873e5（rel32 自证 ✓）；下游 updateParamByBrowser 0xe87f00 @0xe87beb（rel32=0x310 自证 ✓） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5；与 checkParam 族骨架同源，无 GetKeyInfo/白名单/Range，改 updateParamByBrowser 编排）
```go
func (m *middleware) doProcessBrowser(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }         // 0xe87720 fun[10]Request→Body 域 +0x40/+0x48；convI2I io.Reader
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))           // 回卷 #1（0xe877ac bytes.Buffer 0x100a7e0；assertI2I2 WriterTo→nopCloserWriterTo 0x1009ee0/nopCloser 0xffca80，B11 常量集全同）
    reply := new(entity.CompletionsParam)                                 // 0xe878d1 newobject；型 0x10c59e0（344B/ptrdata 0x150，rtypesize 实测）
    if err := c.ShouldBindJSON(reply); err != nil {                       // @0xe87902
        log.Error(c, []interface{}{err.Error(), c.Mid()})                 // err.Error（error itab+0x18）+Mid fun[27]@+0xf0 @0xe87914/0xe8793d + log.Error 0xd1bea0 @0xe87a07
        return 400, 1001, "请检查参数类型和必传参数"                        // @0xe87a16（0x11199dc 36B；EAX=0x190/EBX=0x3e9）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))           // 回卷 #2 @0xe87a42-0xe87ad8
    replyNew, err, errno := m.updateParamByBrowser(c, *reply)             // 0xe87beb（c=RBX/RCX，param 344B 栈传 duffcopy 0x47461a；返回 err=RAX/RBX、errno=RCX）
    if err != nil {
        if errno == 10108 {                                               // 0xe87c80 CMP RCX,0x277c
            return 400, 1001, codeText[10108]                             // codeText 0x2262398 + mapaccess1_fast64(0xf8f2c0) @0xe87ca0；EAX=0x190/EBX=0x3e9
        }
        return 500, errno, codeText[errno]                                // @0xe87cbf→0xe87d02（EAX=0x1f4）
    }
    reply.Model = replyNew.Model /*+伴生字段*/                            // duffcopy 回写 @0xe87bf8-0xe87c6f
    b, _ := json.Marshal(reply)                                           // convT(0x10c59e0) 0xe87d54 + json.Marshal 0x521c60 @0xe87d6f
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                   // 回卷 #3 @0xe87dad-0xe87e39（重写请求体）
    return 200, 0, ""                                                     // EAX=0xc8
}
```

## 组内 do 层归一化矩阵（e876e0/e89980/e8eea0）
| 维度 | browser | prompt | retrieval |
|---|---|---|---|
| 特判 errno 集 | {10108} | {10128,10112,10113} | {10118,10117,10119,10104,10153,10154,10105} |
| 特判返回 | (400,1001,codeText[errno]) | 同左 | 同左 |
| c.Set 打点 | 无 | original_params(15B)/request_model(13B)/messages_outer(14B) | 无 |
| 参数实体 | 0x10c59e0 CompletionsParam 344B | 同 | 同 |
| 回卷 | ×3 | ×3 | ×3 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| errno 10108 特判 | 0xe87c80 CMP；0xe87ca0 mapaccess；0xe87cac/0xe87cb1 EAX/EBX |
| updateParam 编排 | 0xe87bca/0xe87c2a/0xe87c6a duffcopy(0x47461a)；0xe87beb CALL；0xe87c73 TEST RAX |
| 回卷×3 | 0xe877ac-0xe87841 / 0xe87a4c-0xe87ad8 / 0xe87dad-0xe87e39 |
| Marshal | 0xe87d54 LEA 0x10c59e0；0xe87d6f CALL 0x521c60 |

## 未决问题（置信声明）
1. errno 10108 文案 → MOD-012（值 0x277c 与 browser 核 double-browser 错误共族，B）。
2. 重写请求体对下游 handler 的影响 → 同 B11 结论（下游以重写后 body 为准，P07/P10 验证；asm A）。

## 证据分级
E1 型 0x10c59e0/0x100a7e0/0x1009ee0/0xffca80（B10/B11 E1 互证）；E2 asm/伪代码逐坐标；E3 DB 边（←0xe87380、→0xe87f00 DIRECT）；E5 三方一致；接口槽位 fun[27] 引自 ART-P06-094。
