// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).Whitelist.func1
// function_id: FUNC-0xe9e800
# FUNC-0xe9e800 — `Whitelist.func1`（白名单核验中间件体：GetKeyInfo 驱动）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包捕获 m；约定 RAX=c.tab/RBX=c.data） |
| 源位 | middle_whitelist.go:18 |
| 指令数 | 669（entry 0xe9e800，排他端 0xe9f795，body 3989B；master 槽位 4000B 含对齐填充，两口径并存） |
| 调用方 | DB 0 条入边（HandlerFunc 间接）；出边 **70 直呼+20 间接 ==DB 边**（B10-R1 同款两层口径的字节层核对本批完成） |

## 语义（伪源码重建；反编译一致 E5）
```go
func(c core.Context) {
    aisgApiKey := intid.AisgApiKeyString(c)                       // 0xd1abe0@0xe9e839
    t0 := time.Now()                                              // 0x4d8300@0xe9e84e
    admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, aisgApiKey)
        // m+0x18=admManageApi.tab → fun[0]@+0x18 = GetKeyInfo（0xe9e89b/0xe9e8a3/0xe9e8cd CALL R11）
        // 结果约定（两层实证）：err.tab→RAX（TEST@0xe9e9c7 驱动 500 分支）；errCode→栈结果词0→[0x300]；KeyInfoResponse 结构→栈[8..)经 duffcopy(0x4746d0) 落 [0x308..)
    c.Set("whitelist_cost", time.Since(t0).Milliseconds())        // slot43@+0x170（0xe9e9c5）；÷1e6 魔数除法 0xe9e978
    if err != nil {                                               // JNZ 0xe9f51f
        h := c.ResponseWriter().Header()                          // slot42@+0x168（0xe9f527）+rw.Header()@+0x28（0xe9f538）
        h["Content-Type"]=["application/json; charset=utf-8"]     // 12B@0x10f9b9d CanonicalMIMEHeaderKey 0x741300；31B
        errRes := OpenaiNotStreamErrorResponse{Error{             // 类型字 0x1056140 族
            Code: strconv.FormatInt(errCode,10),                  // 0x48d160
            Message: codeText[errCode],                           // app/internal/web/code 全局 map[int]string；mapaccess1_fast64 0x416540
        }}
        log.NewLogger(c) + getCompletionTraceLogData(c, 500, errCode, errRes)  // 0xd1b960；trace helper=0xe592a0@…，HTTP 500（0x1f4 实锚 0xe9f752）
        c.AbortWithStatusJSON(500, errRes)                        // slot2@+0x28
        return
    }
    if errCode == 0 {                                             // CMP [0x300],0 JZ 0xe9f48b
        c.Set("org_id", admKeyInfo.OrgId)                         // 6B@0x10f2554；字符串 [0x320]/[0x328]
        c.Set("is_open_location_suffix", admKeyInfo.IsOpenLocationSuffix)  // 23B@0x1107345；bool [0x362]→staticuint64s[bool]（0x2212ac0 基址）
        return                                                    // 放行（mux 顺序执行续链）
    }
    // 拒绝路径：NewLogger + XFF 取证
    logger := log.NewLogger(c)
    xff := c.Request().Header.Get("X-Forwarded-For")              // slot37@+0x140（0xe9ea0c）+Header@+0x38+MIMEHeader.Get 0x73ebc0（15B@0x10fcde3）
    logger.log("invalid api key request", errCode, xff)           // zap SugaredLogger.log 0xad58c0@0xe9eb00（fmtArgs=3：字面量+errCode+XFF）
    switch errCode {                                              // 0xe9eb05 RCX=[0x300]
    case 0x7595: // 30101 → HTTP 401 + 业务码 1002（0x3ea）
    case 0x7597: // 30103 → HTTP 401 + 业务码 1006（0x3ee）
    case 0x7598: // 30104 → HTTP 401 + 业务码 1004（0x3ec）
    default:     //       → HTTP 401 + 业务码 1002（0x3ea）
    }   // 各路径同构：Content-Type 信封 + errRes{Code:FormatInt(固定码), Message:codeText[固定码]} + getCompletionTraceLogData(c,401,errCode,errRes) + AbortWithStatusJSON(401,errRes) + return
}
```

## 错误三元组矩阵
| 条件 | HTTP | 业务码(Code) | Message | 终止 |
|---|---|---|---|---|
| GetKeyInfo err!=nil | 500 | FormatInt(errCode) | codeText[errCode] | Abort ✓ |
| errCode==30101(0x7595) | 401(0x191) | 1002 | codeText[1002] | Abort ✓ |
| errCode==30103(0x7597) | 401 | 1006(0x3ee) | codeText[1006] | Abort ✓ |
| errCode==30104(0x7598) | 401 | 1004(0x3ec) | codeText[1004] | Abort ✓ |
| 其它 errCode≠0 | 401 | 1002 | codeText[1002] | Abort ✓ |
| errCode==0 | —（Set org_id 后放行） | — | — | 否 |

## 白名单数据源结论（本批重点）
白名单判定**不在中间件本地**（无配置文件/Redis/硬编码白名单）：以 `m.admManageApi.GetKeyInfo`（adm_manage_api_repo.Repo itab fun[0]）远端核验为准；仓内 repo 实例由 New 装配 `cache.Repo`（缓存层在 repo 内部，repo 族语义属其它批次域）。errCode 30037/30039/30040 三类具名拒绝+默认 1002，均为 API-key 级权限判定。**key 读取源=intid.AisgApiKeyString（context）**，而非 HTTP 头直取（与 evaluate 形态对照）。

## 链语义要点
- **全程无 c.Next**（全函数无 [tab+0xf8] 装载，grep 实证）——go-lego wrapHandlers 顺序执行语义下，return 即放行；AbortWithStatusJSON 为唯一终止手段。与 P05 证据「wrapHandlers/newContext wraps every handler」互证。
- c.Set 键 3 个：whitelist_cost/org_id/is_open_location_suffix（cost=毫秒 int64）。

## 未决问题
1. KeyInfoResponse 完整字段表（>0x5a 偏移含其它字段）与 GetKeyInfo 返回元组 Go 层顺序留 P07 签名恢复（OrgId@+0x18/IsOpen@+0x5a 已实证）。
2. codeText[1002/1004/1006] 具体文案属 MOD-012 codeText 域（B1 已登记同类未决）。

## 证据分级
E1 itab 槽位/常量/字面量 ELF 实读；E2 asm；E3 DB 边（70 直呼+20 间接）；E5 反编译一致。


【勘误 S-20261211-015（R5Z P3 同族）】上文 30037/30039/30040 为十六进制换算错误（0x7595/0x7597/0x7598 十进制实为 30101/30103/30104），按 asm cmp 立即数直读更正；交付面 middleware_handlers.go 同族一并勘误（30101 空支与 default 同落 0x3ea=1002，分支行为零变化）。
