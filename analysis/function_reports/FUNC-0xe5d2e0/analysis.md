# FUNC-0xe5d2e0 — `middleware.(*middleware).ModelRedirect.func1`（Redirect 请求闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包；捕获 m 于 funcval+0x8） |
| 源位 | middle_model_redirect.go:21（DWARF） |
| 边界 | entry 0xe5d2e0，end_va_exclusive 0xe5d67f（末条 `JMP 0xe5d2e0`@0xe5d67a+5B），body 927B，166 指令；master 槽位 928B，两口径并存已声明 |
| 调用方 | gin 链间接调用（/v1/chat/completions 中间件序[3]，P05 EV-P05-002；工厂 FUNC-0xe5d260 @0xe5d2bf LEA 型引用） |
| 被调 | 与 FUNC-0xe5c020 同集，核心改为 doModelRedirect 0xe5d680，cost 键 "model_redirect_cost" 0x1101f02 |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
与 FUNC-0xe5c020 逐指令同构（骨架：计时→do 核心→Set(cost)→200 短路→Content-Type→codeText[errCode]+":"+reason→NewLogger→trace→zap→AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse)），差异仅：
| 项 | 本函数 | FUNC-0xe5c020 |
|---|---|---|
| do 核心 | doModelRedirect 0xe5d680 @0xe5d348 | doModelDispatch 0xe5c3c0 @0xe5c088 |
| cost 键 | "model_redirect_cost" 0x1101f02（LEA 0xe5d3bd） | "model_dispatch_cost" 0x1101eef |

关键坐标（同构段对应）：Set fun[43]@+0x170 0xe5d3cb 段；httpCode CMP 0xc8 0xe5d3f2 段；ResponseWriter fun[42]@+0x168 / Header fun[2]@+0x28；AbortWithStatusJSON fun[2]@+0x28 尾段 0xe5d65c 段；mapaccess1(codeText@0x02262398) 0xe5d4f4 段；concatstring3 0xe5d54a。

## CALL 统计
DIRECT 18（全部 rel32 字节级自证==DB 边，双向精确相等）；INDIRECT 4（同 e5c020 四槽位，ART-P06-094）。

## 未决问题（置信声明）
1. 同构归因：与 e5c020 的差异坐标逐字节比对（do 核心调用点、cost 键 LEA），其余骨架指令序列一致（归一化对比，置信 A）。
2. zap 渲染注记同 e5c020（置信 B）。

## 证据分级
E2 asm 逐坐标 + E3 DB 边（出 18）+ E5 三方一致；同构性归一化对比 e5c020 报告。
