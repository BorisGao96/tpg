// analysis.md — P06-B11 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe81480 — `middleware.(*middleware).checkParamRangeForModifyAssistant`（Range 助手：ModifyAssistant，含 0.9/0.5 差异化默认）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | 返回五元组 `(entity.ModifyAssistantParam, bool, string, error, int)`；入参 (m, c, param 56B 值拷贝) |
| 源位 | middle_param_validate.go:3647 |
| 指令数 | 325（entry 0xe81480，body_end(excl) 0xe81b05，body 1669B；master 槽位 1696B，两口径并存） |
| 调用方 | FUNC-0xe80960 @0xe8106e（rel32=1037 自证 ✓） |
| 下游 | runtime.countrunes ×3（0xe814c0/0xe814e5/0xe8150c）；memequal 0xe81536；strings.Index 0xe81560；newobject ×4（默认 float64 装箱 0xf3a600）。**无远程调用**（无 getModelRedirect/GetModelConfig） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) checkParamRangeForModifyAssistant(c core.Context, param ModifyAssistantParam) (ModifyAssistantParam, bool, string, error, int) {
    if param.Name != nil && utf8.RuneCountInString(*param.Name) > 256 {           // 0xe814c0；CMP 0x100 0xe814da→违例 0xe819f2
        return param, true, "name参数最多256个字符", nil, 0                        // 28B@0x110e05b（0xe81ac7，len 0x1c）
    }
    if param.Description != nil && utf8.RuneCountInString(*param.Description) > 512 {  // 0xe814e5；CMP 0x200 0xe814ea→0xe81a20 区
        return param, true, "description参数最多512个字符", nil, 0                  // 35B@0x11181e0（0xe81a43，len 0x23）
    }
    if param.Instructions != nil && utf8.RuneCountInString(*param.Instructions) > 256000 {  // 0xe8150c；CMP 0x3e800 0xe81511→0xe8196e 区
        return param, true, "name参数最多256000个字符", nil, 0   // ★31B@0x111236b（0xe819bf，len 0x1f）——原文案即如此：检查对象是 Instructions（[RSP+0x88]），文案首词却是 "name"（原源码复制粘贴痕迹，重建需同构保留）
    }
    is360 := param.Model[:6]=="360GPT" || strings.Index(param.Model,"360gpt")>=0  // 0xe8151d-0xe8156b（"360GPT" 0x10f2506/"360gpt" 0x10f250c）
    if is360 { // —— 360GPT 分支（0xe8156b TEST DL 起）——
        if param.Temperature != nil && (*param.Temperature < 0.0 || 1.0 < *param.Temperature) {
            // 0xe81590 UCOMISD XMM0,0 JC；0xe81596 MOVSD XMM2,[0x1af0e78]=1.0；0xe8159e UCOMISD JC→0xe815b2
            return param, true, "temperature参数应>=0，<=1", nil, 0                 // 29B@0x110f658（0xe81603，len 0x1d）
        }
        if param.Temperature == nil { param.Temperature = addr(0.9) }              // ★默认 0.9：new(float64)←[0x1af0f10]=0.9（0xe81636-0xe81651）
        if param.TopP != nil && (*param.TopP < 0.0 || 1.0 < *param.TopP) {         // 0xe8166a-0xe81677（[0x1af0e78]=1.0 上界；下界 0 比较）
            return param, true, "top_p参数应>=0，<=1", nil, 0                       // 23B@0x11072a4（0xe816e4，len 0x17）
        }
        if param.TopP == nil { param.TopP = addr(0.5) }                            // ★默认 0.5：new(float64)←[0x1af0f00]=0.5（0xe8171b 区 newobject 0xe81720）
        return param(已补默认), false, "", nil, 0
    }
    // —— 非 360GPT 分支 ——
    if param.Temperature != nil && (*param.Temperature < 0.0 || 2.0 < *param.Temperature) {
        // 0xe8175c MOVSD XMM2,[0x1af0f20]=2.0
        return param, true, "temperature参数应>=0，<=2", nil, 0                     // 29B@0x110f63b（0xe817d6，len 0x1d）
    }
    if param.Temperature == nil { param.Temperature = addr(1.0) }                  // [0x1af0e78]=1.0（0xe81773）
    if param.TopP != nil && (*param.TopP <= 0.0 || 1.0 < *param.TopP) {            // ≤0 即违例（左开）
        return param, true, "top_p参数应>0，<=1", nil, 0                            // 22B@0x1105cd8（0xe818ac，len 0x16）
    }
    if param.TopP == nil { param.TopP = addr(1.0) }                                // （0xe81810 newobject 区）
    return param(已补默认), false, "", nil, 0
}
```

## 数值范围常量表（IEEE754 rodata 立即数）
| 常量 VA | 值 | 用途 |
|---|---|---|
| 0x1af0f20 | 2.0 | 非360GPT Temperature 上界 |
| 0x1af0e78 | 1.0 | 360GPT 两字段上界；非360GPT Temperature/TopP 默认 |
| 0x1af0f10 | **0.9** | 360GPT Temperature 默认回填 |
| 0x1af0f00 | **0.5** | 360GPT TopP 默认回填 |

## 边界口径（逐指令核实；★=与其它助手差异点）
| 字段 | 分支 | 允许域 | 默认回填 |
|---|---|---|---|
| Name | 全部 | rune ≤256 | 无 |
| Description | 全部 | rune ≤512 | 无 |
| Instructions | 全部 | rune ≤256000（★违例文案误用 "name参数最多256000个字符" 31B） | 无 |
| Temperature | 360GPT | [0.0, 1.0] | **0.9** |
| Temperature | 非360GPT | [0.0, 2.0] | 1.0 |
| TopP | 360GPT | [0.0, 1.0]（下界闭，<0 违例） | **0.5** |
| TopP | 非360GPT | (0.0, 1.0]（下界开，≤0 违例） | 1.0 |

与 e7efe0（CreateAssistant）对比：360GPT 分支不取远程配置，用静态 [0,1]；默认值差异化（0.9/0.5 vs e7efe0 的配置值/1.0、1.0）；TopP 360GPT 下界为闭（e7efe0 非360分支才是左开）。

## 返回 ABI
同 e7efe0：56B param 经 RAX..R9 七寄存器，R10=hitRange，R11=errCode，栈区 reason {ptr,len}（违例路 [RSP+0xa0/0xa8]）+ error（XMM15 零化）。与调用方 0xe80960 读法（RDX=[RSP+0x38]/R12=[RSP+0x40]/CMP [RSP+0x48]）互锁 ✓。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 三长度检查 | 0xe814c0/0xe814e5/0xe8150c countrunes；0xe814da CMP 0x100；0xe814ea CMP 0x200；0xe81511 CMP 0x3e800 |
| 360GPT 判定 | 0xe8151d len≥6 门；0xe81536 memequal；0xe81560 Index；0xe81568 SETGE |
| 360 违例/默认 | 0xe81603 LEA 0x110f658；0xe81636 newobject；0xe81645 MOVSD [0x1af0f10]；0xe816e4 LEA 0x11072a4；0xe8171b/0xe81720 默认 0.5 区 |
| 非360 | 0xe8175c [0x1af0f20]；0xe817d6 LEA 0x110f63b；0xe81773 默认 1.0；0xe818ac LEA 0x1105cd8 |
| ★Instructions 文案 | 0xe819bf LEA 0x111236b（"name参数最多256000个字符" 31B） |

## 未决问题（置信声明）
1. Instructions 违例文案 "name参数最多..." 为原源码级复制粘贴痕迹：E2 实证（检查 [RSP+0x88]=Instructions、文案 0x111236b 首词 name）；重建时建议同构保留并加 TODO_RECONSTRUCTION 注记（P07 决策）。
2. TopP 360GPT 下界：伪代码 `< 0.0`（JC 口径，0 允许）；非360 `<= 0.0`（JBE 口径，0 违例）——两分支不对称为 E2 实证（置信 A）。

## 证据分级
E2 逐坐标；E3 DB 边（0xe80960→本函数 rel32 自证）；E5 三方一致（asm+伪代码+DB；float 常量逐字节解码 0x1af0f00/0x1af0e78/0x1af0f10/0x1af0f20）。
