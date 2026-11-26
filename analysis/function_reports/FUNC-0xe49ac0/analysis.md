// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimitForImages
// function_id: FUNC-0xe49ac0
# FUNC-0xe49ac0 — `middleware.(*middleware).checkApikeyLimitForImages`（图片限流 v1 核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForImages(c core.Context, …) (httpCode int, errCode int, reason string)` |
| 源位 | middle_freq_limit.go:481（DWARF） |
| 指令数 | 689（entry 0xe49ac0，body_end(excl) 0xe4ab00，4160B） |
| 调用方 | 图片闭包族（DB 调用边 19 条直呼本函数） |
| 反编译 | **FAILED**：`Low-level Error: Joined varnode does not match size of record`（Ghidra 12.2，与 FUNC-0xe46ea0 同类）；asm-first，导出器标记文件登记 |

## 语义（伪源码重建；全部坐标出自 asm 清单逐行读；骨架与 checkApikeyLimitForEvaluate/B3 同族）
```go
func (m *middleware) checkApikeyLimitForImages(c core.Context, …) (int, int, string) {
    apiKey := intid.ApiKeyString(c)                                  // 0xe49b13
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)    // 0xe49b88 区段（duffzero/duffcopy）
    // GetKeyInfo 错误 → prometheus QpsCountLog ×1 + json.Marshal + NewLogger zap（同 V2 形态）
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)              // 0xe49e2c/0xe49e36
    limitKey/flagKey := concatstring4(…, "_", …, "_flag")            // 0xe49e80 ×4；"_flag"5B@0x10eeec7（0xe49e65）
    imgType := images_service.GetImageType(c)                        // 0xe49ef5（×3 处引用）
    now := time.Now()                                                 // 0xe49fd6
    statusKey := concatstring4(model?, "_", admQid, "_status")       // 0xe4a08b；"_status"7B@0x10f3cd5（0xe4a07e）
    v, err2 := m.cache.Get(c, statusKey)                              // 0xe4a0ae `CALL R12`（fun[6] Get）
    reqLeft, imgLeft := 10000, 10000                                  // 0xe4a0b6 R10D=0x2710/0xe4a0c6 ESI=0x2710（Get 成功→默认双 1 万）
    if err2 != nil {
        parts := strings.Split(v, "_")                                // 0xe4a0e6 genSplit（len≤1/2 → panicIndex 0xe4aa9e/0xe4aa91）
        reqLeft = ParseInt(parts[0]); imgLeft = ParseInt(parts[1])    // 0xe4a118/0xe4a151（base 10 bits 64）
        // 第三段时间戳 → 分钟窗折算（与 B3 ForEvaluate 同形：0xe4a03a R12 常量 -0x5e4dfc14c2e60000）
    }
    // Sets：c.Set("ImgLimit"…) / c.Set("checkApikeyLimitForImages"…)  // "ImgLimit"8B@0x10f566f（0xe4a313）、
    //   25B@0x1109c61（0xe4a2eb）、"ReqLimit"8B@0x10f5667（0xe4a7c2）——经 0xe4a726 `CALL RDX`（fun[43]@+0x170）
    // 超限判定与 status 回写（concatstring5 0xe4a6ea 三段重建）同 B3 骨架
    // 两条超限文案路径（fmt.Sprintf ×2 @0xe4a50d；" images hit minute req limit reqCountLeft:%d,imageCountLeft:" 57B@0x113a3bb）：
    //   返回 (0x1ad, 0x3ed, "api-key请求图片数超出分钟限制" 40B@0x111f74f)  // 0xe4a5be/0xe4aa65 两处
    // prometheus QpsCountLog ×3（0xe49c54 区段）
    // 放行 (0xc8, 0, "")
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetKeyInfo | 0xe49b13/0xe49b52/0xe49bae；0xe49b88 `CALL R9`（fun[0]） |
| 双阈值默认 | 0xe4a0b6 R10D=0x2710(10000)/0xe4a0c6 ESI=0x2710(10000) |
| status 解析 | 0xe4a0e6 genSplit；0xe4a118/0xe4a151 ParseInt；panicIndex 0xe4aa9e/0xe4aa91/0xe4aa8c |
| Sets | 0xe4a313 "ImgLimit"；0xe4a2eb "checkApikeyLimitForImages"；0xe4a7c2 "ReqLimit"；0xe4a726 Set 调用 |
| 文案 | 0xe4a4f1 Sprintf 57B@0x113a3bb；返回 0xe4a5be-0xe4a5dc 与 0xe4aa65-0xe4aa83（(0x1ad,0x3ed,40B@0x111f74f)） |
| status 回写 | 0xe4a6ea concatstring5 |

## 未决问题（置信声明）
1. 反编译失败（同 e46ea0 错误类）；骨架置信 A（双阈值/status 三段/Sets/文案/返回码全部落坐标），折算公式细节置信 B（与 B3 ForEvaluate 同形推断）。
2. v1 与 v2 并存：v1 自管理 status 缓存（本函数），v2 委托 Lua 滑动窗（FUNC-0xe58580/e582e0）——两代实现均活跃（调用边 19 条），替换意图未定（置信 B）。
3. concatstring4 的 limitKey/flagKey 具体组成寄存器级可见但源码名未定（置信 B）。

## 证据分级
E1/E2/E3；E4/E5 以 asm+元数据两方一致为上限（伪代码缺失，见 metadata.decompile_status）。
