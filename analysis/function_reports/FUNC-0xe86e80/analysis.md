// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe86e80 — `middleware.(*middleware).checkProxyModelPermission`（Proxy 核心：ref_prom 取值序+模型权限；B10 钉扎全控制流验证）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkProxyModelPermission(c gin-core.Context) (int, int, string)`（DWARF 局部：req、reqModel、apiKey、admKeyInfo、err、errCode） |
| 源位 | middle_param_validate.go:4118 |
| 指令数 | 217（entry 0xe86e80，body_end(excl) 0xe872ee，body 1134B；master 槽位 1152B，两口径并存——与 B10 FUNC-0xe86c40 报告"217 指令"钉扎一致） |
| 调用方 | wrapper 闭包 FUNC-0xe86c40 @0xe86c77（rel32 自证 0x204，B10 已钉） |
| 无参数实体 | 无 newobject 业务结构（仅 [1]string 0xf4d800 @0xe86f8c 与 [2]interface{} 0xf4c320 @0xe87217 两处分配，B10 钉扎复核一致） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkProxyModelPermission(c core.Context) (int, int, string) {
    req := c.Request()                                             // fun[37] @itab+0x140 0xe86eb5→CALL 0xe86ec0
    reqModel := strings.TrimSpace(req.Header.Get("Ref-Prom"))      // ★取值序第一优先：textproto.MIMEHeader.Get 0x73ebc0 @0xe86ee0（Header map @req+0x38；"Ref-Prom" 8B @0x10f567f 0xe86ece）+ TrimSpace 0x514780 @0xe86ef5
    if reqModel == "" {                                            // 0xe86eff-0xe86f0f TEST len; JNZ 0xe87040（非空即取）
        q := req.URL.Query()                                       // [req+0x10] URL；url.(*URL).Query 0x58f400 @0xe86f20
        v := q.Get("ref_prom")                                     // url.Values.Get 0x58dc00 @0xe86f31（"ref_prom" 8B @0x10f5677 0xe86f25）——★查询串为回退（与 B6 FreqLimit 层取值序相反，B10 对照结论复核一致）
        if v != "" {
            key := textproto.CanonicalMIMEHeaderKey("Ref-Prom")    // 0x741300 @0xe86f70（B10 钉扎坐标 ✓）
            req.Header[key] = []string{v}                          // newobject([1]string 0xf4d800) 0xe86f8c；mapassign_faststr(textproto.MIMEHeader 型 0x1038960) 0xe86fea（B10 钉扎 ✓；[RAX+8]/[RAX+0x10]=len/cap=1 写回 0xe86fe3 区）；★req.Header 写回副作用仅此一处、仅查询串命中时
            reqModel = v
        }
    }
    if len(reqModel) == 0 { return 200, 0, "" }                    // ★两源皆空 → 直接放行（0xe87040 区，EAX=0xc8/EBX=0/ECX=0）——无 ref_prom 时整段权限校验被跳过
    apiKey := intid.ApiKeyString(c)                                // 0xd1ab20 @0xe87069（B10 钉扎 ✓；队消息中 "0xe86e69?" 为笔误，以 B10 报告 0xe87069 为准）
    admKeyInfo, err, errCode = m.admManageApi.GetKeyInfo(c, apiKey)  // fun[0]@itab+0x18 0xe870a3→CALL 0xe870c0；duffzero 0xe8708a(0x474382)；duffcopy 0xe870ea/0xe8712a(0x4746d0)
    if err != nil {                                                // TEST → 500 路
        return 500, errCode, code.codeText[errCode]                // 0xe8716b/0xe87172（0x2262398/0xf8f2c0）；EAX=0x1f4 @0xe8717e（B10 钉扎 ✓；reason=codeText 文本）
    }
    for _, mm := range admKeyInfo.<models> {                       // 元素 32B（duffcopy 展开）；reqModel==mm.Model → memequal 0xe871d6（B10 钉扎 ✓）
        if reqModel == mm.Model { return 200, 0, "" }              // 命中放行（0xe871xx 区）
    }
    log.Error(c, []interface{}{"check param model not allow:", reqModel})  // 静态串头 0x1af1a30 0xe87237；convTstring 0xe87252；log.Error 0xd1bea0 0xe872a2（B10 钉扎 ✓）
    return 400, 1001, "请求模型未授权"                              // 0xe872a7 EAX=0x190；0xe872ac EBX=0x3e9；0xe872b1 LEA 0x1104a95 + EDI=0x15（21B）——B10 钉扎全数复核一致
}
```

## 全控制流（两条拒绝路 + 放行路汇总）
| # | 路径 | 触发条件 | 返回 | 副作用 |
|---|---|---|---|---|
| 1 | 空 ref_prom 放行 | Header("Ref-Prom") TrimSpace 后空 **且** query ref_prom 空 | (200,0,"") | 无（req.Header 不写） |
| 2 | Header 命中放行/拒绝 | Header 非空 → reqModel=TrimSpace(Header) | 权限判定后续路径 | 无写回 |
| 3 | Query 命中 | Header 空、query 非空 | 权限判定后续路径 | ★req.Header["Ref-Prom"]=[v] 写回（规范化键） |
| 4 | GetKeyInfo 失败 | err != nil | (500, errCode, codeText[errCode]) | 无 c.Set |
| 5 | 白名单命中 | reqModel ∈ admKeyInfo.models | (200,0,"") | 无 c.Set |
| 6 | 白名单未命中 | 循环耗尽 | (400,1001,"请求模型未授权" 21B)，log.Error("check param model not allow:", reqModel) | 无 c.Set |

**c.Set 副作用：全函数零命中**（asm 无 fun[43]/@+0x170 引用，B10 对照结论复核一致）——与本核形成代理链分工的是 B6 层 checkApikeyLimitForProxies（FUNC-0xe53320）的 c.Set("model", refProm)。

## 与 B6 FreqLimit 层 Proxy 链的分工边界（B10 P3 整改结论复核）
| 项 | B6 checkApikeyLimitForProxies (0xe53320, 51 指令) | 本核 0xe86e80 (217 指令) |
|---|---|---|
| 取值序 | query ref_prom 先（0xe53351-0xe53360），空则 c.GetHeader("Ref-Prom")（slot14） | ★Header+TrimSpace 先（0xe86ee0/0xe86ef5），query 回退（0xe86f25-0xe86f31）——镜像 |
| 写入目标 | c.Set("model", refProm)（slot43 @0xe533bd，convTstring） | req.Header["Ref-Prom"] 写回（mapassign_faststr 0xe86fea） |
| 恒放行 | 是（无阈值/Redis） | 非（有 GetKeyInfo+白名单拒绝路） |
| 共享 | 常量 "ref_prom"/"Ref-Prom"（0x10f5677/0x10f567f）；URL/头访问 API（0x58f400/0x58dc00） | 同左 |
| 同构关系 | **无逐字节同构**（51 vs 217；取值优先序镜像、写入目标不同） | 同左 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Header 先行 | 0xe86ece LEA 0x10f567f("Ref-Prom")；0xe86ee0 CALL 0x73ebc0(MIMEHeader.Get)；0xe86ef5 CALL 0x514780(TrimSpace) |
| 空即回退 | 0xe86eff-0xe86f0f（TEST/JNZ 0xe87040） |
| Query 回退 | 0xe86f25 LEA 0x10f5677("ref_prom")；0xe86f20 CALL 0x58f400；0xe86f31 CALL 0x58dc00 |
| Header 写回 | 0xe86f70 CALL 0x741300(CanonicalMIMEHeaderKey)；0xe86f8c newobject([1]string)；0xe86fe3 LEA 0x1038960；0xe86fea CALL 0x417e60(mapassign_faststr)；wb 0xe87012 |
| 两源皆空放行 | 0xe87040 区（200,0,""） |
| ApiKeyString | 0xe87069 CALL 0xd1ab20（B10 ✓） |
| GetKeyInfo/500 | 0xe870a3 fun[0]；0xe870c0 CALL；0xe8716b LEA 0xf8f2c0；0xe8717e EAX=0x1f4 |
| 白名单 | 0xe871d6 memequal；命中 200 路 |
| 拒绝路 | 0xe87237 LEA 0x1af1a30；0xe87252 convTstring；0xe872a2 log.Error；0xe872a7/0xe872ac/0xe872b1 (400,1001,"请求模型未授权"@0x1104a95,0x15) |

## 与 B10 C 组钉扎的差异登记
- 队消息中 "ApiKeyString 0xd1ab20@0xe86e69?" 有误：0xe86e69 位于 wrapper func1（0xe86c40..0xe86e65）体内且越界；本批实测 0xe87069，与 B10 FUNC-0xe86c40 报告坐标一致（以其报告为准 ✓）。
- 其余钉扎（取值序/Header 写回 0xe86f70/0xe86fea/拒绝常量/217 指令）全数复核一致，本批补全：两源皆空直放行（#1 路径）、写回仅 query 命中时发生、c.Set 零命中复核。

## 跨批依赖 / 未决问题
- GetKeyInfo 模型 slice 元素类型（32B/首字段 string）同族待 E1；"Ref-Prom" 头业务命名（census 实证串，命名不落）。
- 空放行（#1）与 B6 层恒放行叠加后，代理端点在"无 ref_prom + 无鉴权头"场景的行为（是否被上游 auth 中间件拦截）→ MOD-010 路由链/P10 动态验证（本函数内为放行，置信 A；链路级置信 B）。

## 证据分级
E1（0x10f5677/0x10f567f/0x1104a95/0x2262398 symtab+census 实证）；E2 asm/伪代码逐坐标；E3 DB 边（0xe86c40→本核）；E5 三方一致（asm+伪代码+DB+B10 钉扎交叉复核）。接口槽位 fun[18]/fun[27]/fun[37] 引自 ART-P06-094。
