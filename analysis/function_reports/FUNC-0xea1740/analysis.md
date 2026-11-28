// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).InitParam.func1
// function_id: FUNC-0xea1740
# FUNC-0xea1740 — `InitParam.func1`（P05 链位1 中间件体：请求参数初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（静态 funcval 无捕获——全函数不使用 m/R12） |
| 源位 | middle_init_param.go:26 |
| 指令数 | 450（entry 0xea1740，排他端 0xea213c，body 2556B；master 槽位 2560B 含对齐填充，两口径并存） |
| 调用方 | DB 0 入边；出边 **50 直呼+24 间接 ==DB 边**；栈帧 0x8a8（大帧，morestack 0xea211e） |

## 语义（伪源码重建；反编译一致 E5）
```go
func(c core.Context) {
    h := c.Header()                                             // slot19@+0xb0（0xea176d 首指令块）
    requestId := h.Get("X-Request-ID")                          // 12B@0x10f9d7d（0xea1779-0xea1785）
    if requestId == "" {
        requestId = h.Get("TRACE-ID")                           // 8B@0x10f5697（0xea17b8）
        if requestId == "" {
            u, _ := uuid.NewUUID()                              // 0xdf2a40@0xea17c5
            requestId = 36 字符 hex                              // encodeHex+slicebytetostring
        }
    }
    req := c.Request()                                          // slot37@+0x140
    realIp := h.Get("X-Real-IP")
    reqH := req.Header
    reqH.Set("X-Real-IP", firstNonEmpty(realIp, clientIp))      // clientIp=c.ClientIP() slot5@+0x40
    reqH.Set("X-Request-ID", requestId)
    c.Set("ip", firstNonEmpty(realIp, clientIp))                // 键 "ip"(2B)
    c.Set("request_id", requestId)                              // 键 "request_id"(10B)
    c.Set("created", time.Now().Unix())                         // 0x4d8300；Unix 内联换算（wallToInternal 0xdd7b17f80/unixToInternal 0xe7791f700 常量对）
    c.Set("init_time", time.Now())                              // time.Time 整体 eface（类型字 time_Time）
    c.Set("path", req.URL.String())                             // url.URL.String 0x58cdc0
    c.Set("api-key", stripBearer(h.Get("Authorization")))       // memequal "Bearer "（0xea2110 尾部 helper 块）
    c.Set("aisg-api-key", h.Get("x-aisg-api-key"))              // 14B；键 "aisg-api-key"(12B)
    if v := h.Get("360GPT-Organization"); v != "" {             // 19B
        if n, _ := strconv.Atoi(v); true { c.Set("org", n) }    // Atoi 0x488980；键 "org"(3B@0x10e9967)
    }
    if v := h.Get("OpenAI-Organization"); v != "" {             // 19B；同上 c.Set("org", n)（OpenAI 头覆盖/先后实证）
    }
    if v := h.Get("X-Forwarded-For"); v != "" { c.Set("X-Forwarded-For", v) }  // 15B；键同名字符串
    cnf := config.GetCnf()                                      // 0xd17160@0xea1ef3
    found := false
    for key := range <config map[string]string 字段> {           // mapiterinit 0x4141c0@0xea2005（map 类型字 0xf8c260）
        if strings.Index(intid.ApiKeyString(c), key) >= 0 { found = true }  // Index 0x515200@0xea2055；ApiKeyString 0xd1ab20@0xea2040
    }                                                            // 累计 OR@0xea2085；nil-map 回退分支 0xea1faf-0xea1fc6
    c.Set("is_jianguan", found)                                  // 键 "is_jianguan"(11B@0x10f8d2c)；bool
    c.Set("is_private", true)                                    // 键 "is_private"(10B@0x10f7cf0)；**常量 true**（staticuint64s[1]=0x2212ac8，0xea20fe 实锚）
    return                                                       // 无 c.Next、无 abort（恒放行初始化器）
}
```

## Set 键矩阵（10 键）
| 键 | 值来源 | 键长@字面量 |
|---|---|---|
| ip | X-Real-IP 头→ClientIP 回退 | 2B |
| request_id | X-Request-ID→TRACE-ID→uuid v1 | 10B |
| created | time.Now().Unix()（内联历法常量换算） | 7B |
| init_time | time.Now() 整体 | 9B |
| path | req.URL.String() | 4B |
| api-key | Authorization 剥 "Bearer " | 7B |
| aisg-api-key | x-aisg-api-key 头 | 12B |
| org | 360GPT-Organization/OpenAI-Organization Atoi | 3B@0x10e9967 |
| is_jianguan | config map 键 ⊆ api-key 包含检测 | 11B |
| is_private | 常量 true | 10B |

## 与 P05 链序互证
链位 1 的每请求体：为 Whitelist（链位 2，读 AisgApiKeyString=aisg-api-key）与后续链成员**预置 context 键**——本 func1 的 "api-key"/"aisg-api-key"/"org" 等键即下游 intid 读取器的数据源（UpdateLog.func1 的 11 个 intid 读取同构）。**InitParam→Whitelist 数据流闭合（E3 语义级）**。

## 未决问题
1. is_jianguan 迭代的 config map 具体字段名留 P07（GetCnf 返回布局 nil-回退分支已 pin：0xea1faf-0xea1fc6；"jianguan"=监管语义由键名自证）。
2. 360GPT-Organization 与 OpenAI-Organization 两头的先后覆盖关系（两分支均 Atoi 后 Set("org")，asm 顺序实证为 360GPT 先、OpenAI 后）——业务命名未追认。

## 证据分级
E1 槽位/字面量/常量 ELF 实读；E2 asm；E3 DB 边（50 直呼+24 间接）；E5 反编译一致。
