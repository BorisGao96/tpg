// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).InitProxyParam.func1
// function_id: FUNC-0xe5b8a0
# FUNC-0xe5b8a0 — `InitProxyParam.func1`（代理端点参数初始化中间件体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（捕获 X0=pathModels map；调用约定 RAX=c.tab/RBX=c.data，静态 funcval 进 R12 被 func1 忽略——本 func1 亦无 R12 使用） |
| 源位 | middle_init_param.go:297 |
| 指令数 | 346（entry 0xe5b8a0，排他端 0xe5bf85，body 1765B；master 槽位 1792B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条（HandlerFunc 间接装配）；出边 35 直呼+14 接口间接 ==DB 边（35/14） |

## 语义（伪源码重建；反编译一致 E5）
```go
pathModels := {"/v2/datasets/search": "360knowledge-search"}  // 捕获
func(c core.Context) {
    h := c.Header()                                            // slot19@+0xb0（0xe5b8cd 实锚）
    requestId := h.Get("X-Request-ID")                         // 12B@0x10f9d7d...（0xe5b8f1 MIMEHeader.Get 0x73ebc0）
    if requestId == "" {
        requestId = h.Get("TRACE-ID")                          // 8B（0xe5b924）
        if requestId == "" {
            u, _ := uuid.NewUUID()                             // github.com/google/uuid 0xdf2a40@0xe5b92e（v1 时间型）
            requestId = encodeHex36(u) → 36 字符 hex 串        // 0xdf2700@0xe5b97a + slicebytetostring 0x459800@0xe5b98e
        }
    }
    clientIp := c.ClientIP()                                   // slot5@+0x40（0xe5b9a8 实锚）
    realIp := h.Get("X-Real-IP")                               // 9B
    reqH := c.Request().Header                                 // slot37@+0x140（0xe5ba02）+[req+0x38]
    reqH.Set("X-Real-IP", firstNonEmpty(realIp, clientIp))     // 值=realIp 若非空否则 clientIp
    reqH.Set("X-Request-ID", requestId)
    apiKey := stripBearer(h.Get("Authorization"))              // memequal "Bearer " 0x407780@0xe5bc29；len-7 切片
    c.Set("api-key", apiKey)                                   // slot43@+0x170
    path := c.Request().URL.Path                               // [req+0x10]=URL；Path@+0x38/+0x40
    if strings.HasSuffix(path, "/") { path = path[:len-1] }    // 尾斜杠归一
    model, ok := pathModels[path]                              // mapaccess2_faststr（捕获 map）
    if !ok {
        model = req.URL.Query().Get("ref_prom")                // 8B@…；url.Values.Get
        if model == "" { model = reqH.Get("Ref-Prom") }        // 头回退
    }
    if path == "/v1/allsearch" {                               // 13B 逐字比较（0x736c6c612f31762f/0x63726165/'h'）
        model = req.URL.Query().Get("plan")                    // 4B；**覆盖**前值
    }
    if model != "" {
        c.Set("model", model)                                  // slot43
        reqH.Set("Ref-Prom", model)                            // 回写请求头（供上游/代理透传）
    }
    return                                                     // 无 c.Next（mux 顺序执行）
}
```

## 校验/副作用矩阵
| 副作用 | 证据 |
|---|---|
| c.Set("api-key",…) | slot43@+0x170（convTstring） |
| c.Set("model",…) | slot43；键 "model" 5B（同 B6 checkApikeyLimitForProxies 键=上下游互证） |
| 请求头回写 | X-Real-IP/X-Request-ID/Ref-Prom 三键 mapassign（0x417e60 ×3） |
| 无 abort/无响应 | 全路径单返回块，无 AbortWithStatusJSON（恒放行初始化器） |

## 与 P05 链序/B6 互证
- 本 func1 与 B6 checkApikeyLimitForProxies（FUNC-0xe53320）同写 context 键 "model"：InitProxyParam 为上游赋值者、FreqLimitForProxy 为限流读取者——**同键上下游闭环（E3+语义）**。
- P05 五链不含本函数（slot28）；代理路由组装配点属 P08。

## 未决问题
1. "/v1/allsearch" 与 "/v2/datasets/search" 的路由注册 URL 归属（MOD-010 setWebRouter 其余 Group）留 P08（B1 已登记同类未决）。
2. pathModels=="360knowledge-search" 值的业务命名未追认（字面量坐标实证）。

## 证据分级
E1 Context 槽位/uuid 第三方识别（github.com/google/uuid NewUUID 0xdf2a40/encodeHex 0xdf2700）；E2 asm；E3 DB 边（35 直呼+14 间接）；E5 反编译一致。
