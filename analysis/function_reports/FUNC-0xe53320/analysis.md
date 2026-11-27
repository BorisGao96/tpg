// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimitForProxies
// function_id: FUNC-0xe53320
# FUNC-0xe53320 — `middleware.(*middleware).checkApikeyLimitForProxies`（代理限流核心：ref_prom 透传）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForProxies(c core.Context) (httpCode int, errCode int, reason string)`（B3/B5 契约同族返回；实测恒返 (200,0,"")） |
| 源位 | middle_freq_limit.go:1156（DWARF） |
| 指令数 | 51（entry 0xe53320，body_end(excl) 0xe533f9，body 217B；master pclntab 槽位 224B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FUNC-0xe52f40 @0xe52fea（DB 边 1 条） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkApikeyLimitForProxies(c core.Context) (int, int, string) {
    req := c.Request()                                      // slot37 @+0x140（0xe53346）
    q := req.URL.Query()                                     // 0xe53348 `MOV RAX,[RAX+0x10]`（URL 字段）+0xe5334c（0x58f400 url.URL.Query）
    refProm := q.Get("ref_prom")                             // 0xe53351-0xe53360（"ref_prom" 8B@0x10f5677；0x58dc00 Values.Get）
    if refProm == "" {                                       // 0xe53365 `TEST RBX,RBX`（串长）/JNZ 0xe53389
        refProm = c.GetHeader("Ref-Prom")                     // 0xe5336f-0xe53387（slot14 GetHeader @+0x88；"Ref-Prom" 8B@0x10f567f）
    }
    if refProm != "" {                                       // 0xe53389 TEST RBX/JZ 0xe533bf
        c.Set("model", refProm)                               // 0xe533bd（slot43 @+0x170；键 "model" 5B@0x10eeec2；值 convTstring 0xe5338e）
    }
    return 200, 0, ""                                        // 0xe533bf-0xe533c8（EAX=0xc8/EBX=0/ECX=0/RDI=0）
}
```
- 本核心无阈值/无 Redis 调用：将 ref_prom 查询参数（或 Ref-Prom 头回退）透传至 context 键 "model"，恒放行——
  代理端点的实际限额判定不在本函数（与 B5 v1/v2 图片核心形成对照）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| URL 查询 | 0xe53348 `[req+0x10]`；0xe5334c `CALL 0x58f400`（Query）；0xe53360 `CALL 0x58dc00`（Values.Get，键 "ref_prom"） |
| 空串门控 | 0xe53365 `TEST RBX,RBX`+JNZ（len≠0 跳过回退）；0xe53389 `TEST RBX,RBX`+JZ（len==0 跳过 Set） |
| 头回退 | 0xe5336f `MOV RSI,[c.itab+0x88]`（slot14 GetHeader）+0xe53387 `CALL RSI`（"Ref-Prom"） |
| Set | 0xe53393 `[c.itab+0x170]`（slot43）；0xe5338e convTstring；0xe533bd `CALL RDX`（键 "model" 5B@0x10eeec2） |
| 恒 200 | 0xe533bf `MOV EAX,0xc8`+0xe533c4-0xe533c8 零返回 |

## 未决问题（置信声明）
1. "恒返 200"为全路径实证（唯一返回块，置信 A）；ref_prom→context "model" 键的下游消费者属其余中间件（B2/B3 已登记 ParamValidate/Whitelist 族按 context "model" 取值，联动解读置信 B）。
2. Ref-Prom 头名的业务语义未追认（串坐标实证，命名不落）。

## 证据分级
E1 接口槽位（slot14/37/43）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
