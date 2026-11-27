// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe82820 — `middleware.(*middleware).checkParamForCreateMessage`（CreateMessage 校验核心：单条 role 枚举）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) checkParamForCreateMessage(c gin-core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3770 |
| 指令数 | 352（entry 0xe82820，body_end(excl) 0xe82f1b，body 1787B；master 槽位 1792B，两口径并存） |
| 调用方 | wrapper 闭包 FUNC-0xe825e0 @0xe82a17 区（CALL 0xe82820，B10 已钉） |
| 结构 | body-简核：绑定 + 单条 Role 枚举；无 content 检查（对照 e81de0） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamForCreateMessage(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil { bodyBytes, _ = io.ReadAll(...) }          // 0xe82854/0xe8287c；0xe82895 convI2I；0xe828a2 io.ReadAll
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷① 0xe828cd-0xe829d0 区（常量族同）
    reply := new(entity.CreateMessageParam)                                // 0xe829e4 LEA 0xfeec40（B10 E1 互证 32B/ptrdata 0x18：Role+Content 双 string）+ newobject；*Param 类型 0xf168a0
    if err := c.ShouldBindJSON(reply); err != nil {                        // fun[50] @itab+0x1a8 0xe82a0f→CALL 0xe82a2b
        log.Error(c, []interface{}{err.Error(), c.Mid()})                  // 0xe82a3d error.Error；0xe82a63 fun[27] Mid；0xe82b24 log.Error
        return 400, 1001, "请检查参数类型和必传参数"                         // {0x11199dc,36B}（0xe82b33）
    }
    c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes))            // 回卷② 0xe82b60-0xe82c4f 区
    if !((reply.Role.len == 4 && *(uint32*)reply.Role.ptr == 0x72657375 /*"user"*/) ||
         (reply.Role.len == 9 && *(uint64*)reply.Role.ptr == 0x6e61747369737361 && reply.Role.ptr[8] == 't')) {
        // 内联立即数比较（伪代码渲染于 0xe82cxx 区）
        log.Error(c, []interface{}{"check param range not allow", "role参数取值应为user或assistant"})  // 0x1af1a40 0xe82d0d；38B@0x111c944 0xe82ca7；convTstring 0xe82d22；log.Error 0xe82d71
        return 400, 1001, "role参数取值应为user或assistant"                  // （返回 reason=同一静态串）
    }
    b, _ := json.Marshal(interface{}(*reply))                              // 0xe82da2 convT + 0xe82db1 json.Marshal
    c.Request().Body = io.NopCloser(bytes.NewBuffer(b))                    // 回卷③ 0xe82ddc-0xe82eca 区
    return 200, 0, ""
}
```

## 字段校验矩阵（CreateMessageParam 0xfeec40 32B，B10 E1：role/content 均 binding:"required"）
| 字段 | 规则 | 坐标 | 失败三元组 |
|---|---|---|---|
| 整体 JSON | ShouldBindJSON（含 binding:"required" 对 role/content 的非空强制——绑定层） | fun[50] 0xe82a2b | (400,1001,"请检查参数类型和必传参数" 36B) |
| Role | 枚举 {user, assistant}（内联立即数） | 违例串 0xe82ca7 LEA 0x111c944 | (400,1001,"role参数取值应为user或assistant" 38B) |
| Content | **核心仅依赖绑定层 required 非空；无枚举/长度检查**（对照 e81de0 的显式 len==0 检查） | — | — |
| — | 全部通过 | — | (200,0,"") + 请求体重写 |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe829e4 LEA 0xfeec40；0xe82a0f fun[50]；0xe82a2b CALL |
| 绑定失败路 | 0xe82a3d/0xe82a63/0xe82b24；0xe82b33 LEA 0x11199dc |
| role 检查 | 内联立即数区 0xe82c70-0xe82ca0；违例串 0xe82ca7 LEA 0x111c944（38B） |
| 公共违例尾 | 0xe82cf9 newobject [2]interface{}；0xe82d0d LEA 0x1af1a40；0xe82d22 convTstring；0xe82d71 log.Error |
| 收尾 | 0xe82da2 convT；0xe82db1 json.Marshal；回卷③ 0xe82ddc-0xe82eca；200 尾 |

## 与 e81de0（CreateThread）骨架对比
- 同骨架（body-简核、同常量集/同违例路），差异：单条 vs 循环、无 content 检查 vs 有。
- role 枚举常量与 e81de0/e85d00 完全同集（0x111c944 + 立即数 0x72657375/0x6e61747369737361+'t'）——三处 role 校验同源。
- Content 的 required 非空由 ShouldBindJSON 绑定层承接（B10 E1 tag `binding:"required"` 互证）：空 content 在绑定路即被拒（返回"请检查参数类型和必传参数"），不进入 role 检查后的独立分支。

## 未决问题（置信声明）
1. binding:"required" 的运行时执行点在 gin 绑定器（vendor 路径，非本核）——本批以"绑定失败路"承接，binding 校验具体分支属 gin-core 依赖（E4 范畴，未展开）。
2. Role 大小写（"User"）被拒：内联立即数为小写精确匹配（E2，置信 A）。

## 证据分级
E1（0xfeec40 B10 互证）；E2 逐坐标；E3 DB 边（0xe825e0→本核）；E5 三方一致。槽位 fun[18]/fun[27]/fun[37]/fun[50] 引自 ART-P06-094。
