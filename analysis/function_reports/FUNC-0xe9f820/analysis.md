// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).WhitelistForEvaluate.func1
// function_id: FUNC-0xe9f820
# FUNC-0xe9f820 — `WhitelistForEvaluate.func1`（evaluate 白名单核验：HTTP 200 信封形态）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包捕获 m） |
| 源位 | middle_whitelist.go:92 |
| 指令数 | 492（entry 0xe9f820，排他端 0xea02d4，body 2740B；master 槽位 2752B 含对齐填充，两口径并存） |
| 调用方 | DB 0 入边；出边 **47 直呼+18 间接 ==DB 边** |

## 语义（伪源码重建；反编译一致 E5；与 Whitelist.func1 同构，五处差异逐条实证）
```go
func(c core.Context) {
    h := c.Header()                                               // slot19@+0xb0（0xe9f84d 实锚；Header() 返回 http.Header）
    auth := h.Get("Authorization")                                // 13B@0x10fabe4（0xe9f871 MIMEHeader.Get 0x73ebc0）
    if strings.HasPrefix(auth, "Bearer ") {                        // memequal 0x407780@0xe9f8a0，7B@0x10f3cdc
        auth = auth[7:]                                           // len-7 + ptr+7（0xe9f8c4-0xe9f8db）
    }                                                             // （非 Bearer 前缀时原样取值；len<7→CL=0 直接跳过剥前缀）
    c.Set("api-key", auth)                                        // slot43@+0x170（0xe9f920）；键 7B@0x10f3ce3 "api-key"
    admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, auth) // fun[0]@+0x18（0xe9f95b/0xe9f963/0xe9f98a）
    if err != nil { /* 信封：Content-Type + errRes{Code:FormatInt(errCode), Message:codeText[errCode]} + AbortWithStatusJSON(200,errRes) + return */ }  // TEST RAX;JNZ 0xea0111
    if errCode == 0 { return }                                    // 0xe9f9fc CMP [0x300];JZ 0xea0108 → **裸 RET 放行（无 org_id Set）**
    log.Error(c, "invalid api-key request", errCode)              // app/pkg/log.Error 0xd1bea0@0xe9fa91（2 元 interface 切片：字面量@0x1af1c50+convT64(errCode)）
    switch errCode {                                              // 0xe9faa0 起（cmp $0x7595/$0x7597/$0x7598 = 30101/30103/30104 十进制）
    case 30101: → 200 + 1002(0x3ea)
    case 30103: → 200 + 1006(0x3ee)
    case 30104: → 200 + 1004(0x3ec)
    default:     → 200 + 1002(0x3ea)
    }   //【勘误 S-20261211-015】原注 0x7595/0x7597/0x7598=30037/30039/30040 为十进制换算错误（实为 30101/30103/30104；B42 middleware_handlers.go 同族一并勘误）。
    // 交付面 GetKeyInfo「解析成功恒返 errCode=0」收敛下该映射分支不可达（asm 保真落码，不构造伪测试场景）。   // 各路径：Content-Type 信封 + AbortWithStatusJSON(**200**,errRes) + return；HTTP 恒 200（0xc8 五处实锚：0xe9fc3e/0xe9fdc6/0xe9ff5e/0xea00e6/0xea0281）
}
```

## 与 Whitelist.func1 差分表（五处，全部 asm 实锚）
| 差异点 | Whitelist.func1 | 本函数 |
|---|---|---|
| key 读取 | intid.AisgApiKeyString(context) | h.Get("Authorization")→剥 "Bearer " |
| api-key 预置 | 无 | c.Set("api-key", auth) |
| 计时打点 | c.Set("whitelist_cost", ms) | 无 |
| 成功路径 | Set org_id+is_open_location_suffix | 裸 RET（不落 org） |
| 拒绝/err 信封 HTTP | err=500 / errCode=401 | **恒 200**（信封内业务码同族 1002/1004/1006） |
| 拒绝日志 | zap Sugared（errCode+XFF） | log.Error(c,"invalid api-key request",errCode)；无 XFF 取证 |
| trace 打点 | getCompletionTraceLogData ×5 | 无（全函数无 0xe592a0 调用） |

## 白名单数据源结论
同 Whitelist.func1：admManageApi.GetKeyInfo 远端核验（同一 itab fun[0]）；差异仅在 key 传输通道（HTTP Authorization 头 vs context aisg key）。evaluate 形态语义=「核验不通过也不改 HTTP 状态码」（200+业务错误体），适配评估流量对状态码的宽容要求。

## 未决问题
1. "evaluate" 路由组（哪些 URL 使用本中间件）属 P08（B1 已登记 evaluate 注册 URL 同类未决）。
2. 非 "Bearer " 前缀的 Authorization 原样作为 key（无前缀校验拒绝路径）——如实记录，安全性评价留 P08/P11。

## 证据分级
E1 槽位/字面量/常量 ELF 实读；E2 asm；E3 DB 边（47 直呼+18 间接）；E5 反编译一致。
