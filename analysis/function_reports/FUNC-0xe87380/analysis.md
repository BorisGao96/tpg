// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe87380 — `middleware.(*middleware).ProcessBrowser.func1`（Browser 链 gin handler 闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(c gin-core.Context)`；闭包上下文经 RDX 传入（m=[RDX+0x8]） |
| 源位 | middle_process_browser.go:28（DWARF） |
| 指令数 | 153（entry 0xe87380，body_end(excl) 0xe876d4=末条指令+1B，body 852B；master 槽位 864B 含填充，两口径并存） |
| 上游 | wrapper FUNC-0xe87300 方法值装配（0 直接边）；下游 doProcessBrowser 0xe876e0 @0xe873e5（rel32 自证 ✓） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5；与 B2 全链版 FUNC-0xe5ed00 同构，仅 doProcess 目标与打点键不同）
```go
func(c core.Context) {
    start := time.Now()                                   // 0xe873b6 time.Now(0x4d8300)→(wall/ext/loc) 存 [0x70/0x78/0xb0]
    httpCode, errCode, reason := m.doProcessBrowser(c)    // 0xe873e5（DWARF：~r0 int,~r1 int,~r2 string）
    c.Set("process_browser_cost", time.Since(start).Milliseconds())  // 0xe87418 time.Time.Sub→÷1e6(魔数 0x431bde82d7b634db,SAR18,实除 1e6=ms)→convT64 0xe87441→Set fun[43]@itab+0x170 @0xe87473（键 20B@0x1103548）
    if httpCode != 200 {                                  // 0xe87480 CMP RAX,0xc8; JZ 0xe876ab(成功即返回)
        w := c.ResponseWriter()                           // fun[42]@itab+0x168 @0xe8749b
        w.Header()["Content-Type"] = []string{"application/json; charset=utf-8"}   // RW fun[2]@+0x28 @0xe874ac 取 http.Header；CanonicalMIMEHeaderKey("Content-Type") 0xe874c3；newobject 0xf4d800 装箱串 31B@0x111230e；mapassign_faststr(map 0x1038960) 0xe87520；len=cap=1+WriteBarrier
        errRes := entity.ErrorRes{ strconv.FormatInt(errCode,10), reason }         // 0xfc75a0 型（32B/两 string，B11 信封契约同型）：FormatInt 0xe8756c→[0xc8]，reason→[0xd8]
        logLine := getCompletionTraceLogData(c, httpCode, errCode, codeStr, reason) // 0xe87607（跨批 FUNC-0xe592a0，B2 契约：返回日志串）
        log.NewLogger(c).Info(logLine)                    // NewLogger 0xd1b960 @0xe875c0 + zap.SugaredLogger.log 0xad58c0 @0xe87660（convTstring 装箱）
        c.AbortWithStatusJSON(httpCode, interface{}(errRes))  // convT @0xe87674 + fun[2]@itab+0x28 @0xe876a0
        return
    }
}
```

## 与 B2 全链版（FUNC-0xe5ed00，166 指令）归一化差异
| 维度 | B2 版 | 本函数 |
|---|---|---|
| do 目标 | checkParam 0xe5f600 | doProcessBrowser 0xe876e0 |
| 打点键 | param_validate_cost(19B) | process_browser_cost(20B @0x1103548) |
| 信封/日志/中止 | OpenaiNotStreamErrorResponse 型 0xfc75a0 / NewLogger+getCompletionTraceLogData+zap / fun[2] AbortWithStatusJSON | 全同（E5 互锁） |
| 栈帧 | 0xf8 | 0xe8（少一层对齐） |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 计时 | 0xe873b6 / 0xe87401 time.Now；0xe87418 Time.Sub；÷1e6 序列 0xe87420-0xe8743e |
| Set 键 | 0xe87455 LEA 0x1103548（"process_browser_cost" 20B，原图解码）+ECX=0x14 @0xe8746e |
| 信封字段 | 0xe8756c FormatInt(errCode,10)；[0xd8]=[0x88] reason.ptr / [0xe0]=[0x50] reason.len |
| 日志链 | 0xe875c0 NewLogger；0xe87607 getCompletionTraceLogData；0xe87660 zap |
| 中止 | 0xe87674 convT；0xe87681 fun[2]@+0x28；0xe876a0 CALL RDX |

## 未决问题（置信声明）
1. getCompletionTraceLogData（FUNC-0xe592a0，9216B）内部逻辑 → B2 已列跨批依赖，本批沿用其 (httpCode,errCode,reason) 契约（A）。
2. zap level/参数精确解码（RBX=0 疑 Info）→ 同 B2 未决（B）。

## 证据分级
E1 型 0xfc75a0（32B 两 string，rtypesize 实测）+键串原图解码；E2 asm/伪代码逐坐标；E3 DB 调用边（→0xe876e0 DIRECT）；E5 三方一致；接口槽位 fun[2]/fun[42]/fun[43] 引自 ART-P06-094。
