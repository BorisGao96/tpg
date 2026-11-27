// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::freqLimitFunc
// function_id: FUNC-0xe46680
# FUNC-0xe46680 — `middleware.(*middleware).freqLimitFunc`（分钟窗限流执行器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) freqLimitFunc(c core.Context, key, model string, totalTokens int, rpm int, tpm int, reqMsg string, reqLimit int, tokMsg string, tokLimit int) (httpCode int, errCode int, reason string)` |
| 源位 | middle_freq_limit.go:196（DWARF） |
| 指令数 | 382（entry 0xe46680，body_end(excl) 0xe46e98，body 2072B；master pclntab 槽位 2080B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkApikeyLimit（FUNC-0xe45320 @0xe46637 尾委托，P06-B3 已记录 11 参契约；本批逐寄存器复核一致） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) freqLimitFunc(c core.Context, key, model string, totalTokens,
        rpm, tpm int, reqMsg string, reqLimit int, tokMsg string, tokLimit int) (int, int, string) {
    rpmKey := "freq_limit_new_" + key + "_rpm"                    // concatstring2 ×12
    rpmCur, _ := m.cache.ZIncrBy(rpmKey, 1.0, member)             // fun[17]@itab+0xa0
    if ttl, err := m.cache.TTL(rpmKey); err == nil && ttl == -1 { // fun[13]@itab+0x80
        m.cache.Expire(rpmKey, 60000000000)                       // 60s 分钟窗（0xe467ee）
    }
    tpmKey := "freq_limit_new_" + key + "_tpm"
    tpmCur, _ := m.cache.ZIncrBy(tpmKey, float64(totalTokens), member)
    if ttl, err := m.cache.TTL(tpmKey); err == nil && ttl == -1 {
        m.cache.Expire(tpmKey, 60000000000)                       // 0xe46960
    }
    c.Set("current_rpm", int(rpmCur)); c.Set("current_tpm", int(tpmCur))   // fun[43]
    if rpm < int(rpmCur) || tpm < int(tpmCur) {
        m.cache.ZIncrBy(rpmKey, -1.0, member)                     // 回滚本次计数
        m.cache.ZIncrBy(tpmKey, -float64(totalTokens), member)
        if rpm < int(rpmCur) {
            c.Set("freq_limit_hit_metrics", "rpm")
            log.NewLogger(c).log(fmt.Sprintf("hit minute req limit new %d %d", int(rpmCur), rpm))
            return 429, 1005, reqMsg                              // 0xe46e3x（0x1ad/0x3ed；reqMsg=栈参）
        }
        if tpm < int(tpmCur) {
            c.Set("freq_limit_hit_metrics", "tpm")
            log.NewLogger(c).log(fmt.Sprintf("hit minute token limit new %d %d", int(tpmCur), tpm))
            return 429, 1005, tokMsg
        }
    }
    return 200, 0, ""
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 键构建 | 0xe466f0 起 concatstring2(0x459480) ×12；前缀 "freq_limit_new_" 15B；后缀 "_rpm"/"_tpm" 4B |
| ZIncrBy | 0xe46735 `MOV R8,[R8+0xa0]`（fun[17]）；0xe4675a `CALL R8`（rpm +1.0）；0xe46876/0xe468a6（tpm +float64(totalTokens)）；回滚 0xe46aad/0xe46b38（-1.0 / -totalTokens） |
| TTL/Expire | 0xe467a6/0xe468f2 TTL（fun[13]@+0x80）；`ttl==-1` 判（伪代码 `~r0 == -1`）；0xe467ee/0xe46960 `MOV RDI,0xdf8475800`（60s）→ Expire |
| current Sets | 0xe469c5/0xe46a20 区段 Set(fun[43])，键 "current_rpm"/"current_tpm" 11B（0xe4685x LEA），convT64 装箱 |
| 超限判定/回滚 | 伪代码 `rpm < rpmCur || tpm < tpmCur`；asm 0xe469xx-0xe46axx |
| hit_metrics | 0xe46axx-0xe46b0x Set("freq_limit_hit_metrics" 22B，值 "rpm"/"tpm" 常量 gostr） |
| 拒绝返回 | 0xe46be3 NewLogger；0xe46c60 Sprintf("hit minute req limit new %d %d" 0x1e=30B / "hit minute token limit new %d %d" 0x20=32B)；0xe46cb4 zap；返回 (0x1ad,0x3ed, reqMsg/tokMsg 栈参 0xe46e3x) |
| 放行 | (0xc8, 0, "") 尾段 |

## 未决问题（置信声明）
1. ZIncrBy 的 ZSet member 串（第三参）来源在寄存器级可见但源码名未定（置信 B；形状：按 (rpmKey/tpmKey, member) 分桶计数）。
2. key 语义 = checkApikeyLimit 构造的限流键（RealOrgIdStr 或六段拼接，见 FUNC-0xe45320 报告）。
3. reqLimit/tokLimit 参数在本函数内未参与判定（判定用 rpm/tpm 两个 int 栈/寄存器参数——与调用方 B3 的 R11=rpm/[RSP]=tpm 对应；reqLimit/tokLimit 仅入日志语义预留，置信 B）。

## 证据分级
E1 类型/接口（cache.Repo fun[13]/fun[17]/fun[12] 槽位）；E2 asm/伪代码逐坐标；E3 DB 调用边（B3 已登记委托边）；E5 三方一致。
