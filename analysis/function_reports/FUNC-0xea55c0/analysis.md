# FUNC-0xea55c0 — `app/internal/router.setWebRouter`（全量路由注册，P08 核心素材）

## 身份
`func setWebRouter(resource *router.resource)`（router_web.go:7）。body_end(excl) 0xea5885，709B/153 指令。

## 全量路由表（153 指令逐段覆盖；每条注册调用的 method/path 均为 ELF .rodata 实读）

| # | 调用点 | method/path | 中间件链/处理链 | 证据 | 对照 |
|---|---|---|---|---|---|
| G1 | 0xea57f1 | Group(**"v1"** ptr 0x10e8dff len 2，ELF 实读 `76 31`) | [InitParam, Whitelist, FreqLimit, ModelRedirect, ParamValidate] | Mux itab slot0(0x1afb838+0x18)=`(*mux).Group`；5 个中间件 getter（下表） | **P05 互证**（route_registration_evidence.json step6：同 ptr/len/槽位） |
| R1 | 0xea5861 | **POST**(**"/chat/completions"** ptr 0x10ff27a len 0x11=17，ELF 实读 `2f 63 68 61 74 … 73`) | 1 处理器=chat_handler.(*handler).Completions(svc) 构造闭包（[1]core.HandlerFunc @0xf4c8a0） | RouterGroup itab slot7(+0x50)=`(*router).POST`（P05 step7 互证） | **P05 互证**（同 ptr/len/槽位） |

**全量枚举结论**：函数体内除上述 1 次 Group + 1 次 POST 外，**无任何其他路由/Handle 注册调用**（其余调用为：中间件 getter×5、chat_service.New×1、Completions 构造×1、newobject×2、gcWriteBarrier 族×5、morestack×1，153/153 指令归属完毕）。静态路由表 = **恰 1 条：POST /v1/chat/completions**。P05 §2.2"仅此一条显式注册路由"的局限声明由本报告升级为指令级全覆盖实证——routes.csv（P08）可据此落正式登记。

## 中间件 getter（middleware.Middleware itab 0x1b13de8，resource+0x38/0x40）
| 顺序 | 调用点 | itab 偏移/槽位 | 方法 | 对照 |
|---|---|---|---|---|
| 1 | 0xea56c6 | +0xf0 / slot27 | `(*middleware).InitParam` | P05 互证（同偏移） |
| 2 | 0xea56e7 | +0x270 / slot75 | `(*middleware).Whitelist` | P05 互证 |
| 3 | 0xea5705 | +0x20 / slot1 | `(*middleware).FreqLimit` | P05 互证 |
| 4 | 0xea5726 | +0x108 / slot30 | `(*middleware).ModelRedirect` | P05 互证 |
| 5 | 0xea5747 | +0x118 / slot32 | `(*middleware).ParamValidate` | P05 互证 |

五个返回值（HandlerFunc 函数值）按序装入 [5]core.HandlerFunc（newobject 0xf4c900，0xea5755）→ Group 第二参数（slice len=cap=5，0xea57e6-0xea57eb）。**新增枚举：无**（5 条链与 P05 完全一致，无遗漏、无新增）。

## 服务与控制器装配
- 0xea5604 CALL 0xdf4ca0 `chat_service.New(RAX/RBX=cache.Repo(resource+0x28/30), RCX=*sse.Server(resource+0x48))`——与 B13 报告 DWARF 原型 `New(cache cache.Repo, es *sse.Server)` 参数逐位吻合，且为 **DB 唯一入边**（B13 互证）。RSI(resource+0x10=logger) 为寄存器残留非实参。
- 0xea5806 CALL 0xea3880 `chat_handler.(*handler).Completions(svc)`（B1 MOD-013；func_completions.go:29）——注册期构造 per-request HandlerFunc 闭包（newobject 0xf4c8a0 包装，P05 step8 互证）。
- go-lego 框架层每请求再经 `(*mux).Group.wrapHandlers.func1 → newContext` 包装（P05 已证，core.go:298）。

## 有效路由（P08 routes.csv 素材）
**POST /v1/chat/completions**：中间件链 InitParam→Whitelist→FreqLimit→ModelRedirect→ParamValidate，控制器闭包=chat_handler.(*handler).Completions(svc)，请求期下游=B13 chat_service 入口链。注册期构造、请求期经 wrapHandlers/newContext 框架包装。

## CALL 统计
total 18 = 直呼 11（chat_service.New、Completions、newobject×2、gcWriteBarrier 族×5、morestack）+ 间接 7（中间件 getter×5、Group、POST——全部接口分发 CALL RDX/R9）。

## 未决问题
1. sse.Server 注入 chat_service 但无静态 SSE 路由注册——SSE 端点暴露机制未解释（P08；如 go-lego mux 动态分发或配置驱动）。
2. 配置驱动模型路由（ModelRedirect/ModelDispatch 运行时行为）属 P06/P08 语义层，不在本注册表。
