# FUNC-0xe5c020 — `middleware.(*middleware).ModelDispatch.func1`（Dispatch 请求闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包；DWARF prototype func1(c gin-core.Context)；捕获 m=*middleware 于 funcval+0x8，0xe5c04a MOV RCX,[RDX+0x8]） |
| 源位 | middle_model_dispatch.go:22（DWARF） |
| 边界 | entry 0xe5c020，end_va_exclusive 0xe5c3bf（末条 `JMP 0xe5c020`@0xe5c3ba+5B），body 927B，166 指令；master 槽位 928B，两口径并存已声明 |
| 调用方 | 经 gin 链注册间接调用（无 CALL_DIRECT 入边；工厂 FUNC-0xe5bfa0 @0xe5bfbf LEA 型引用） |
| 被调 | time.Now 0x4d8300×2、time.Time.Sub 0x4d7c40、doModelDispatch 0xe5c3c0、convT64 0x40fca0、net/textproto.CanonicalMIMEHeaderKey 0x741300、newobject 0x412380×2、mapassign_faststr 0x417e60、strconv.FormatInt 0x48d160、mapaccess1_fast64 0x416540、concatstring3 0x459520、log.NewLogger 0xd1b960、getCompletionTraceLogData 0xe592a0（B9 已证）、convTstring 0x40fd20、zap.SugaredLogger.log 0xad58c0、convT 0x40fac0、morestack 0x471d40 |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func(c core.Context) {                                       // 闭包上下文 m=[RDX+8]
    start := time.Now()                                       // 0xe5c056
    httpCode, errCode, reason := m.doModelDispatch(c)         // 0xe5c088 CALL（RAX=m,RBX=c.tab,RCX=c.data）
    cost := time.Since(start)                                 // 0xe5c0a4 Now + 0xe5c0c0 Sub + 魔数除 1e6（0x431bde82d7b634db/SAR 0x12）
    c.Set("model_dispatch_cost", int64(costMs))               // ★ fun[43]@+0x170 0xe5c11b 间接；key 19B@0x1101eef len 0x13；convT64 装箱 0xe5c0e9
    if httpCode == 200 { return }                             // 0xe5c122 CMP 0xc8 → 0xe5c397 直接 RET（链继续）
    w := c.ResponseWriter()                                    // fun[42]@+0x168 0xe5c145 间接
    w.Header().Set("Content-Type", "application/json; charset=utf-8")   // Header=RW fun[2]@+0x28 0xe5c14e 间接；CanonicalMIMEHeaderKey 0xe5c165；mapassign 0xe5c1c0（[1]string 0x111230e len 0x1f）
    code := strconv.FormatInt(errCode, 10)                     // 0xe5c20c
    msg := web_code.codeText[errCode] + ":" + reason           // mapaccess1(map[int]string 0xf8f2c0, codeText@0x02262398) 0xe5c234 + concatstring3 0xe5c28a
    logger := log.NewLogger(c)                                 // 0xe5c2af
    errRes := OpenaiNotStreamErrorResponse{Error:{Code: code, Message: msg}}   // 型 0xfc75a0（convT 0xe5c361 实参自证）
    val := getCompletionTraceLogData(c, httpCode, errCode, errRes)   // 0xe5c2f6（B9 契约：(c,httpCode,errCode,errRes any)→string）
    logger.log(…val…)                                          // zap 0xe5c34d（convTstring 装箱 0xe5c304）
    c.AbortWithStatusJSON(httpCode, errRes)                    // ★ fun[2]@+0x28 0xe5c38c 间接（槽位 ART-P06-094 slot2 AbortWithStatusJSON 0x28）；convT(0xfc75a0) 0xe5c361
    return
}
```

## 语义表
| 阶段 | 坐标 | 行为 |
|---|---|---|
| 计时 | 0xe5c056/0xe5c0a4/0xe5c0c0 | 耗时 ms 装箱写 c.Set |
| 放行 | 0xe5c122 CMP 0xc8 JZ 0xe5c397 | 200 直接返回（无 Next 调用——go-lego 链由框架续接） |
| 中止组装 | 0xe5c12e-0xe5c28f | Content-Type 头 + errRes{codeText[errCode]+":"+reason} |
| 追踪 | 0xe5c2af-0xe5c34d | trace 组装 + zap 记录 |
| 中止 | 0xe5c38c CALL [c.tab+0x28] | AbortWithStatusJSON(httpCode, errRes) |

## 与同族闭包同构性
与 ModelRedirect.func1（FUNC-0xe5d2e0，166 指令）逐指令同构，差异仅两处立即数：do 核心地址（0xe5c3c0 vs 0xe5d680）与 cost 键串（"model_dispatch_cost" 0x1101eef vs "model_redirect_cost" 0x1101f02）；与 ForEvaluate 变体（0xe5dfe0，135 指令）差异见该报告。

## CALL 统计
DIRECT 18（全部 rel32 字节级自证==DB 边，双向精确相等）；INDIRECT 4（Set fun[43] 0xe5c11b、ResponseWriter fun[42] 0xe5c145、Header fun[2] 0xe5c14e、AbortWithStatusJSON fun[2] 0xe5c38c——槽位引自 ART-P06-094）。

## 未决问题（置信声明）
1. zap 调用（0xad58c0 SugaredLogger.log）的 fmt 参数布局按 B2 家族注记处理（第二 format 渲染不全，置信 B）。
2. ResponseWriter()/Header() 返回链（iface→iface 方法 0xe5c147 [RAX+0x28]）按 ART-P06-094 ResponseWriter 槽 2=Header 落档（置信 A）。

## 证据分级
E2 asm/伪代码逐坐标（Set 键 LEA+len 对、httpCode 立即数 0xc8、拼接序列）；E3 DB 调用边（出 18）；E5 三方一致；E1 槽位引自 ART-P06-094。
