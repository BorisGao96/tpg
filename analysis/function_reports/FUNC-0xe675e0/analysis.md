// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForImagesStyleTransfer
// function_id: FUNC-0xe675e0
# FUNC-0xe675e0 — `middleware.(*middleware).checkParamForImagesStyleTransfer`（StyleTransfer 校验核心 = 图片族参照）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamForImagesStyleTransfer(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | middle_param_validate.go:1060（DWARF=pclntab 一致） |
| 指令数 | 752（entry 0xe675e0，body_end(excl) 0xe68679，body 4249B；master pclntab 槽位 4256B 含对齐填充；asm 头部 body_end 0xe68678 含端误导值弃采） |
| 调用方 | ParamValidateForImagesStyleTransfer.func1（FUNC-0xe673a0 @0xe673d7，DB 唯一入边；B10 已钉扎） |
| 参数结构 | entity.ImagesStyleTransferParam（0x78=120B，7 字段：Model string required、Style string required、InitImage string required、ImageFormat *string、SafetyChecker *bool@+0x38、Ratio *int@+0x40、MMApiBaseParam 内嵌@+0x48(0x30)） |

## 家族骨架（10 图片核心公共段，各核报告中只列差异）
```go
// —— 以下骨架在 FUNC-0xe66200/0xe675e0/0xe6a780/0xe6b7a0/0xe6c680/0xe6d620/0xe6e440/0xe6f240/0xe70180/0xe70f60/0xe71e60 逐同构段存在 ——
req := c.Request()                                             // fun[37]@itab+0x140
var body []byte
if req.Body != nil { body, _ = io.ReadAll(io.Reader(req.Body)) }             // convI2I(0xfa5aa0)+ReadAll 0x481b20
req.Body = <nopCloserWriterTo|nopCloser 二态>(bytes.Buffer(body))            // assertI2I2(io.WriterTo 0xfa5fa0, itab 0x1af6aa0)→itab 0x1afb398/0x1afb3c0；写 [req+0x40]/[req+0x48]
p := &entity.Images<X>Param{}                                   // newobject <各自型>
if err := c.ShouldBindJSON(p); err != nil {                     // fun[50]@itab+0x1a8
    log.Error(c, err.Error(), c.Mid())                          // fun[27]@itab+0xf0；log.Error 0xd1bea0（[2]iface 0xf4c320，元素型字 0xf3a4c0=string）
    return 400, 1001, "请检查参数类型和必传参数"                  // 36B@0x11199dc
}
req.Body = <同型二态重装>(原始 body)                             // 第二次 Buffer 块
apiKey := intid.ApiKeyString(c)                                 // 0xd1ab20
keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // [m+0x18]→fun[0]；128B 栈返回
if err != nil { <本核策略，见对比表> }
if p.SafetyChecker != nil {                                     // [p+0x38]
    log.Error(c, "check param part param not allow:", "safety_checker")      // 静态 *string 0x1af1a10/0x1af1b00
    return 400, 1001, "非法参数safety_checker"                   // 26B@0x110b1e3
}
if !contains(keyInfo.授权模型列表, p.Model) {                    // 步长 0x20、元素+0x00 串 memequal
    log.Error(c, "check param model not allow:", p.Model)       // 0x1af1a30 + convTstring(Model)
    return 400, 1001, "model参数对应模型未授权"                   // 32B@0x11139c5
}
<本核独有检查，见下>
qps + zap req 日志                                               // QpsCountLog 0xcf9940（prom.Wrapper 0x22623b0 + .rodata 常量块）+ NewLogger 0xd1b960 + json.Marshal 0x521c60 + zap 0xad58c0(6 字段)
pid, err := GetPreReportAction(c, <192B 参结构>)                 // 直接调用 0xd1de40（图片族为直接形态；Evaluate 为 fun[4] 间接）
if err != nil { return 500, errCode', codeText[errCode'] }
if pid == 30071 { return 401, 1006, codeText[1006] }            // codeText map 0x2262398
if pid == 30072 { return 401, 1004, codeText[1004] }
c.Set("adm_pre_report_use_pid", pid)                            // fun[43]@itab+0x170，键 22B@0x1105cac，值 convT64
qps + zap resp 日志
return 200, 0, ""
```

## 本核语义（伪源码重建；三方一致 E5）
```go
func (m *middleware) checkParamForImagesStyleTransfer(c core.Context) (int, int, string) {
    <家族骨架：Body 读/重置→ShouldBindJSON→Body 重装→ApiKeyString>
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)            // duffzero 128B @0xe67a7d；CALL @0xe67ae0
    if err != nil {                                                          // TEST RAX @0xe67b53 → JNZ 0xe67bf9
        qps + zap("admManageApi GetKeyInfo response err ", errCode)          // 0xe67c51 QpsCountLog + 0xe67dd4 zap（键 *string 0x1af1960/0x1af1990）
        // 注意：err≠nil 跳过 SafetyChecker 检与模型授权循环，直接进 Style 枚举检（本核独有行为，见对比表）
    } else {
        if p.SafetyChecker != nil { → (400,1001,'非法参数safety_checker') }   // @0xe67b64
        if !授权(keyInfo, p.Model) { → (400,1001,'model参数对应模型未授权') }  // 循环 @0xe68522-0xe68594
    }
    <zap req 日志段>
    ok := styleWhitelist[p.Style]                                            // map[string]bool 字面量 8 键 @0xe67e13-0xe67f8b（mapassign_faststr 0x417e60 ×8）
    if !ok {                                                                 // mapaccess2_faststr @0xe67fad；TEST BL @0xe67fb2
        log.Error(c, "check param range not allow:")                          // 1 参 0x1af1ab0 @0xe684be-0xe684fa
        return 400, 1001, "style参数指定的风格不支持"                          // 35B@0x111819a @0xe684ff-0xe68511
    }
    pre := PreReportArg{apiKey, p.Model, p.Style, N:1, H:512, W:512, 附串:""}  // [RSP+0x440..] @0xe67fe9-0xe680de；+0x470=1、+0x480=0x200、+0x478=0x200 @0xe68052-0xe68076
    if p.Model == "default" { pre.Model = "360CV_S0_V5"; pre.附串 = "AI_iti" } // 7B 立即数 0x61666564/0x6c75/0x74 @0xe6808d-0xe680a6；替换 11B@0x10f8d16 + 6B@0x10f2524 @0xe680a8-0xe680d2
    else if p.Model ∉ {"360CV_S0_V5","360CV_C0_V5","360CV_W0_V5"} { pre.附串 = "" }  // 三立即数比较 @0xe680de-0xe68174；否则 XMM15 清零 [RSP+0x4a8] @0xe68176
    pid, err := GetPreReportAction(c, pre)                                   // CALL 0xd1de40 @0xe67fe4（DB 边）；实参 RAX/RBX=c @0xe67fd4-0xe67fe4，参结构上栈
    <三岔 + Set(pid) + zap resp + 放行 —— 同家族骨架>
}
```

## 图片族骨架对比表（归一化口径：指令序列按助记符+操作数形态比对，CALL 目标按被调者身份归一；difflib 比对 0.49-0.74，差异集中在字段检段与 PreReport 参数段）
| 核心 | SafetyChecker 偏移 | 独有检查 | GetKeyInfo err 策略 | PreReport 备注 |
|---|---|---|---|---|
| 0xe66200 Images(Text2Img) | +0x80 | 无（范围/枚举全委托 RangeForImages） | 同骨架 | {Samples\|1, Height\|512, Width\|512} @0xe66a48-0xe66a99 |
| 0xe675e0 StyleTransfer（本核） | +0x38 | Style 8 枚举白名单 | **err≠nil 记 zap 日志并跳过 SafetyChecker/授权门** | Model=="default"→"360CV_S0_V5"+附串"AI_iti"；三 360CV 型号保留附串、其余清零；固定 {1,512,512} |
| 0xe6a780 Doodle | +0x38 | Style 2 枚举 {dopamine_tuya,fu}；fu→prompt≤4 字符 | 同骨架（见各核 asm；极性复核留 EV） | — |
| 0xe6b7a0 PanoramaGen | +0x28 | 无独有检 | 同骨架 | — |
| 0xe6c680 BoxTextGen | +0x60 | boxes[i] len==4；boxes/phrases 对应；Samples[1,4] | 同骨架 | — |
| 0xe6d620 Document | +0x40 | Samples[1,10] | 同骨架 | — |
| 0xe6e440 IDPicture | +0x60 | BgColor[3]∈[0,255] | 同骨架 | — |
| 0xe6f240 AdsPicture | +0x40 | Whratio∈{0,161,56,100,178,235} | 同骨架 | — |
| 0xe70180 SR | +0x30 | 委托 RangeForImagesSR（factor/apply_type/src_s3） | 同骨架 | — |
| 0xe70f60 InPaint | +0x38 | SrcS3∈{aimember,zhitu} | 同骨架 | — |
| 0xe71e60 Infer | +0x30 | 委托 RangeForImagesInfer（apply_type/image_output_format/src_s3/select_output） | 同骨架 | — |
（Evaluate=0xe63400 另行：ContentFilter/Azure 双检 + token 预算段 + fun[4] 间接 PreReport；OpenaiImgGen=0xe628c0：无 SafetyChecker + Split-x 门。）

## 关键证据坐标（本核独有段）
| 事实 | 坐标 |
|---|---|
| Style 白名单 8 键 | 'default'7B@0x10f3cb9、'dopamine_style'14B@0x10fbda7、'RetroAnime_style'16B@0x10fe1c8、'chunjie_style'13B@0x10faf17、'Blindbox_style'14B@0x10fbdb5、'american_anime'14B@0x10fbdc3、'colorful_tuya'13B@0x10faf24、'vintage_anime'13B@0x10faf31 |
| 白名单判定 | mapaccess2_faststr @0xe67fad；未命中→0xe684ae 错误块 |
| GetKeyInfo err 记日志跳门控 | TEST/JNZ @0xe67b53-0xe67b56 → 0xe67bf9（QPS+zap）→ 0xe67dd9 直连 Style 检（SafetyChecker@0xe67b64 与授权循环@0xe68522 仅 err==nil 路径可达） |
| PreReport default 替换 | "default" 立即数 @0xe6808d；"360CV_S0_V5" 11B@0x10f8d16 + "AI_iti" 6B@0x10f2524 @0xe680a8-0xe680d2 |
| 360CV 三型号门 | 0x30535f5643303633("360CV_S0")/0x30435f5643303633("360CV_C0")/0x30575f5643303633("360CV_W0")+0x565f/0x35 @0xe680ec-0xe68174；未命中清零 [RSP+0x4a8] @0xe68176 |
| zap 审计键 | 'admManageApi GetKeyInfo response err '(37B)/' errCode'(8B) @0x1af1960/0x1af1990；'admManageApi PreReportUse response err ' @0x1af1b10 |

## 与 B10 E1 schema 互证
- Style `binding tag enums`（8 值）== 白名单 map 8 键逐值一致 ✓（tag 的 enums 为 swaggo 注解，validator 不执行；核心以 map 字面量落地）。
- Model/Style/InitImage `binding:"required"` 由 gin validator 在 ShouldBindJSON 层执行（核心不再重复检空）✓。
- ImageFormat/Ratio 的 enums（url,base64 / 1,2）核心未强制（asm 无对应比较/白名单）——tag 声明与核心行为的反差项，登记为 P08 记录项。

## 跨批依赖（显式记录）
- 唯一调用方 FUNC-0xe673a0（B10 已析）；GetPreReportAction=0xd1de40（直接调用，实现体已在本批坐标化，接口方法身份留 P05 调用图归类）；prom.Wrapper=0x22623b0（B10-R1 已验）。
- **新发现核心：无**（SR/Infer 的两个 Range 助手 0xe7b5a0/0xe7b7e0 属本批新钉扎，见对应报告）。

## 未决问题（置信声明）
1. GetKeyInfo err≠nil 跳过 SafetyChecker+模型授权门控为本核独有行为（asm 路径置信 A；设计意图/是否依赖 PreReport 兜底 置信 B）——建议 EV 复核并在 P10 动态验证。
2. "AI_iti" 附串（6B@0x10f2524）的字段身份与业务语义置信 B（PreReport 参结构 +0x4a8 槽位，asm 行为 A 级）。
3. 授权元素结构（步长 0x20）类型名/字段名置信 B；比较语义 A。
4. 注册 URL（MOD-010/P08）。

## 证据分级
E1 字段表 + itab 槽位（ART-P06-094）+ codeText/静态 *string 全局；E2 asm/伪代码逐坐标；E3 DB 调用边（唯一入边 + GetPreReportAction 直呼边）；E5 三方一致 + 10 核骨架互证。
