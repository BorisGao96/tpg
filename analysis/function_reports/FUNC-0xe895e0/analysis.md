// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe895e0 — `middleware.(*middleware).ProcessPrompt.func1`（Prompt 链 gin handler 闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(c gin-core.Context)`；m=[RDX+0x8] |
| 源位 | middle_process_prompt.go:28（DWARF） |
| 指令数 | 166（entry 0xe895e0，body_end(excl) 0xe8997f，body 927B；master 槽位 928B，两口径并存） |
| 上游 | wrapper FUNC-0xe89560；下游 doProcessPrompt 0xe89980 @0xe89648（rel32 自证 ✓） |

## 语义（伪源码重建；与 B2 全链版 FUNC-0xe5ed00 指令数相同(166)、逐块同构）
```go
func(c core.Context) {
    start := time.Now()                                   // 0xe89616
    httpCode, errCode, reason := m.doProcessPrompt(c)     // 0xe89648
    c.Set("process_prompt_cost", time.Since(start).Milliseconds())  // 键 19B@0x1101f61 @0xe896bd；÷1e6/convT64/Set fun[43]@+0x170 同 browser
    if httpCode != 200 {
        w := c.ResponseWriter(); h := w.Header()          // fun[42]/RW fun[2]
        h["Content-Type"] = []string{"application/json; charset=utf-8"}   // 同 browser（0xe89725/0xe89740/0xe89780）
        codeStr := strconv.FormatInt(errCode, 10)         // 0xe897cc
        msg := codeStr + codeText[errCode] + reason       // codeText 全局 0x2262398 + mapaccess1_fast64(map 0xf8f2c0) 0xe897f4 + concatstring3 0xe8984a（MOD-012 文案表拼接——三链唯一）
        logLine := getCompletionTraceLogData(c, httpCode, errCode, codeStr, msg)  // 0xe898b6
        log.NewLogger(c).Info(logLine)                    // 0xe8986f/0xe8990d
        errRes := entity.ErrorRes{ codeStr, msg }         // [0xd8]/[0xe8] 两 string（0xfc75a0）
        c.AbortWithStatusJSON(httpCode, interface{}(errRes))  // 0xe89921 convT + 0xe8994c fun[2]@+0x28
    }
}
```

## 与 browser/retrieval func1 归一化差异（组内矩阵）
| 维度 | browser(153) | prompt(166) | retrieval(122) |
|---|---|---|---|
| envelope.message | reason | FormatInt+codeText[errCode]+reason（concatstring3 0x459520，唯一） | reason |
| trace 日志链 | 有 | 有 | **无**（0 命中 NewLogger/getCompletionTraceLogData/zap/convTstring） |
| 打点键 | process_browser_cost | process_prompt_cost @0x1101f61 | process_retrieval_cost @0x1105d5c(22B) |
| 栈帧 | 0xe8 | 0xf8 | 0xb0 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| codeText 拼接 | 0xe897de 全局 0x2262398；0xe897f4 mapaccess1_fast64；0xe8984a concatstring3 0x459520（buf=nil，a=codeStr,b=codeText[errCode],c=reason） |
| 信封 | [0xd8]=codeStr，[0xe8]=msg；convT @0xe89921；abort @0xe8994c |
| Set 键 | 0xe896bd LEA 0x1101f61 + ECX=0x13 |

## 未决问题（置信声明）
1. codeText[errCode] 文案内容 → MOD-012 code 包批次（errCode 域与 B1 1001 族共族，B）。
2. zap 参数精确解码 → 同 B2 未决（B）。

## 证据分级
E1 codeText 0x2262398（symtab，B11 互证）+原图键串解码；E2 asm/伪代码逐坐标；E3 DB 边（→0xe89980 DIRECT）；E5 三方一致；接口槽位引自 ART-P06-094。
