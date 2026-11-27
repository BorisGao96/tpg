// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForOpenaiImagesGenerations
// function_id: FUNC-0xe628c0
# FUNC-0xe628c0 — `middleware.(*middleware).checkParamForOpenaiImagesGenerations`（OpenAI 图片 generations 校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamForOpenaiImagesGenerations(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | middle_param_validate.go:364（DWARF=pclntab 一致） |
| 指令数 | 536（entry 0xe628c0，body_end(excl) 0xe633fe，body 2878B；master pclntab 槽位 2880B 含对齐填充；asm 头部 body_end 0xe633fd 含端误导值弃采） |
| 调用方 | ParamValidateForOpenaiImagesGenerations.func1（FUNC-0xe62680 @0xe626b7，DB 唯一入边；B10 已钉扎） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkParamForOpenaiImagesGenerations(c core.Context) (int, int, string) {
    req := c.Request()                                        // fun[37]@itab+0x140 @0xe62900
    var body []byte
    if req.Body != nil { body, _ = io.ReadAll(io.Reader(req.Body)) }        // [req+0x40]@0xe62902；convI2I 0xfa5aa0 + ReadAll 0x481b20
    req.Body = <nopCloser 二态重装>(bytes.Buffer(body))        // assertI2I2(0xfa5fa0/0x1af6aa0) → 0x1afb398/0x1afb3c0（同族惯例）
    p := &entity.OpenaiImagesGenerationsParam{}               // newobject 0x107ee00（0x48=72B，8 字段：Prompt required；Model/N/Quality/ResponseFormat/Size/Style/User 可选）
    if err := c.ShouldBindJSON(p); err != nil {               // fun[50]@itab+0x1a8（eface{0xf15fa0, p}）
        log.Error(c, err.Error(), c.Mid())                    // fun[27]@itab+0xf0；log.Error 0xd1bea0
        return 400, 1001, "请检查参数类型和必传参数"           // 36B@0x11199dc @0xe62bec-0xe62bfd
    }
    req.Body = <同型重装>(原始 body)                           // 第二次 Buffer 块
    apiKey := intid.ApiKeyString(c)                           // 0xd1ab20 @0xe62b97 区段
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // [m+0x18]→fun[0] 间接
    if err != nil { return 500, errCode, codeText[errCode] }  // @0xe62e5c-0xe62e93（codeText 0x2262398）
    elem := 授权列表查找(p.Model)                              // 元素步长 0x20、型号串在 elem+0x10 @0xe62ea0-0xe62f0f（与 Evaluate/图片族的 elem+0x00 不同——元素含多串字段）
    if elem == nil {
        log.Error(c, "check param model not allow:", p.Model)
        return 400, 1001, "model参数对应模型未授权"             // 32B@0x11139c5 @0xe633a9-0xe633b0
    }
    parts := strings.Split(elem.+0x30 串, "x")                // genSplit 0x511740 @0xe62f60（sep='x' 1B@0x1aedec0，n=-1）
    if len(parts) < 2 { → "model参数对应模型未授权" 拒收 }      // CMP RCX,1 @0xe62f95；JBE 0xe633be
    _ = strconv.Atoi(parts[0]); _ = strconv.Atoi(parts[1])    // 0x488980 @0xe62f88/@0xe62fb7（段上数值解析）
    pid, err := m.admManageApi.GetPreReportAction(c, <参结构>) // fun[4] 间接（同 Evaluate 形态）
    if err != nil { return 500, errCode', codeText[errCode'] }
    if pid == 30071 { return 401, 1006, codeText[1006] }      // CMP 0x7597/0x7598 @0xe63111-0xe63120
    if pid == 30072 { return 401, 1004, codeText[1004] }
    c.Set("adm_pre_report_use_pid", pid)                      // fun[43]@itab+0x170，键 22B@0x1105cac @0xe6321b
    return 200, 0, ""                                         // @0xe63222
}
```
- 无 SafetyChecker/ContentFilter 拒收层（OpenaiImagesGenerationsParam 无该字段，与字段表互证）；无枚举/范围白名单（Quality/ResponseFormat/Size/Style/User 全透传——OpenAI 规范枚举本层不强制）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ShouldBindJSON | fun[50] @0xe62982 区段；型 0xf15fa0 |
| GetKeyInfo err 返回 | 0xe62e5c-0xe62e93（500/errCode/codeText） |
| 模型授权（elem+0x10 形态） | 0xe62ea0-0xe62f0f；失败 JGE 0xe63332→0xe633a9 |
| Split-x 门 | genSplit @0xe62f60；len(parts)≤1 → 0xe633be；Atoi ×2 @0xe62f88/@0xe62fb7 |
| PreReport 三岔 | 0xe63111(0x7598)/0xe63120(0x7597)→0xe632d3(1004)/0xe631c4(1006)；Set(pid) @0xe6321b；放行 0xe63222 |
| 字段表 | OpenaiImagesGenerationsParam 8 字段 json tag 解码（Prompt string required@+0x0、Model *string@+0x10、N *int@+0x18、Quality/ResponseFormat/Size/Style/User *string） |

## 骨架对比
家族共享段（Body 读/重置 + ShouldBindJSON + GetKeyInfo + 模型授权 + PreReport/Set(pid)）齐备；独有：授权元素双串形态（+0x10 型号、+0x30 含 'x' 分解串，parts 段上做 Atoi——疑似内部型号编码 "AxB" 形态）、无任何字段白名单/范围检（对照图片族每核 1-2 项）。GetKeyInfo err=500 阻断（与 Evaluate 一致，与 StyleTransfer 的「记日志跳门控」不同——骨架对比表见 StyleTransfer 报告）。

## 跨批依赖（显式记录）
- 唯一调用方 FUNC-0xe62680（B10 已析）；strings.genSplit 0x511740、strconv.Atoi 0x488980（GO_STDLIB）。
- 新发现核心：无。

## 未决问题（置信声明）
1. 授权元素 32B 结构的字段身份（+0x10 型号串 A 级；+0x30 分解串用途/编码格式、+0x40 串用途 置信 B——结构体类型未运行时解码）。
2. Split-x 门的设计意图（≥2 段 + Atoi 解析）置信 B——asm 行为 A 级；可能对应内部型号名 "…x…" 约定，留 P07/R02 复核。
3. 注册 URL（MOD-010/P08）。

## 证据分级
E1 字段表（OpenaiImagesGenerationsParam 8 字段）；E2 asm 逐坐标；E3 DB 调用边；E5 三方一致 + 家族骨架对照。
