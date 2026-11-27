// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe7b7e0 — `middleware.checkParamRangeForImagesInfer`（Infer 端点字段范围校验助手）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func checkParamRangeForImagesInfer(applyType *string, selectOutput *string, srcS3 *string) (bool, string)`——包级函数；实参经调用方 duffcopy 栈上展开传入，帧内栈槽读取（+0x60/+0x80/+0x88） |
| 源位 | middle_param_validate.go:3032（DWARF） |
| 指令数 | 141（entry 0xe7b7e0，end_excl 0xe7bad4=末条指令 0xe7bacf `JMP` 5B，body 756B；master pclntab 槽位 768B=含 12B 对齐填充，两口径并存） |
| 调用方 | `(*middleware).checkParamForImagesInfer`（FUNC-0xe71e60，middle_param_validate.go——B11 A 组范围）唯一直接调用 @0xe72677（DB CALL_DIRECT/DIRECT 1 条；asm e8 64ab00 rel32 自证 0xe7267c+0xab64=0xe7b7e0 ✓）；**入边全库仅此 1 条** |
| 返回语义 | AL=true=越界/非法；RBX:RCX=reason 串（同 SR 助手口径） |

## 语义（伪源码重建；asm 逐坐标 + DB 边一致 E5）
```go
func checkParamRangeForImagesInfer(applyType *string, selectOutput *string, srcS3 *string) (bool, string) {
    if applyType != nil {                                 // 0xe7b7fd CMP 栈槽+0x60
        m := map[string]bool{"human": true, "object": true}   // 键 "human"(5B@0x10eeeef)/"object"(6B@0x10f0064)；map 型 0xf8c4a0；fastrand(0x45a600)+assign(0x417e60)
        if _, ok := m[*applyType]; !ok {                   // 0xe7b8d3 mapaccess2_faststr(0x417a80)
            return true, "非法参数apply_type"               // 0xe7bab0：EAX=1；RBX=0x1105d30；ECX=0x16(22B)
        }
    }
    if selectOutput != nil {                              // 0xe7b8e8 CMP 栈槽+0x80
        m := map[string]bool{"matting_only": true}         // 键 "matting_only"(12B@0x10f9da1)
        if _, ok := m[*selectOutput]; !ok {                // 0xe7b984
            return true, "非法参数select_output"            // 0xe7ba96：EAX=1；RBX=0x1109cde；ECX=0x19(25B)
        }
    }
    if srcS3 != nil {                                     // 0xe7b991 CMP 栈槽+0x88
        m := map[string]bool{"aimember": true, "zhitu": true}  // 键同 SR 助手（8B@0x10f569f/5B@0x10eeee0）
        if _, ok := m[*srcS3]; !ok {
            return true, "非法参数src_s3"                   // 0xe7ba7c：EAX=1；RBX=0x1100a59；ECX=0x12(18B)
        }
    }
    return false, ""                                      // 0xe7ba6d XOR EAX/EBX/ECX
}
```
- 与 SR 助手差异集=3 处白名单键集与对应 reason（身份操作数）；骨架（nil 判定/建 map/查 map/返回）逐指令同构。
- morestack 存根 @0xe7baca。

## 字段校验矩阵（失败三元组的 httpCode/errCode 由调用方核心统一 400/1001）
| # | 字段 | 规则 | 坐标 | 失败 (bool, reason VA+len) |
|---|---|---|---|---|
| 1 | apply_type *string | 非空时 ∈{"human","object"} | 键@0x10eeeef/@0x10f0064；assign@0xe7b88a/@0xe7b8ad；access@0xe7b8d3 | (true, 0x1105d30 22B) |
| 2 | select_output *string | 非空时 ∈{"matting_only"} | 键@0x10f9da1；assign@0xe7b961；access@0xe7b984 | (true, 0x1109cde 25B) |
| 3 | src_s3 *string | 非空时 ∈{"aimember","zhitu"} | assign@0xe7ba21/@0xe7ba41；access@0xe7ba64 | (true, 0x1100a59 18B) |

## 与 binding tag 层互证（E1）
ImagesInferParam（型 0x10a2500，B9 FUNC-0xe50bc0 已解码 13 字段）无 ApplyType/SelectOutput 同名值域记录可引（ApplyType/SafetyCheckScene/ImageOutputFormat/SelectOutput 均为 *string 槽位）——白名单值为本批新事实（asm 键串实读）；与 SamClickMatting.OutputFormat `enums:"matting_result,matting_result_contours"` 不同族，matting_only 为 Infer 端点专属值（asm 实读，A）。src_s3 与全族 `enums:"aimember,zhitu"` 一致（A）。

## 与 A 组 RangeForEvaluate/RangeForImages 同构性
同模式族（见 SR 助手节）；A 组 analysis.md 未落盘，逐指令对比留待（不阻塞）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| apply_type 白名单 | 构建 @0xe7b80c-0xe7b8b2；access @0xe7b8d3；miss JZ 0xe7bab0 @0xe7b8e0 |
| select_output 白名单 | 构建 @0xe7b8f7-0xe7b966；access @0xe7b984；miss JZ 0xe7ba96 @0xe7b989 |
| src_s3 白名单 | 构建 @0xe7b9a6-0xe7ba46；access @0xe7ba64；miss JZ 0xe7ba7c @0xe7ba69 |
| 成功/失败返回 | 成功 @0xe7ba6d；失败 @0xe7bab0/@0xe7ba96/@0xe7ba7c |
| morestack | @0xe7baca |

## 未决问题（置信声明）
1. 三实参与 ImagesInferParam 字段对应（ApplyType@0x28?/SelectOutput@0x48?/SrcS3@0x50?）=按值域与序推定（B），终证待 A 组 FUNC-0xe71e60 传参偏移核对。

## 证据分级
E2 asm 逐坐标（141 指令全读）；E3 DB 边（出 15 直呼 1:1；入 1 条 0xe71e60@0xe72677）；E5 asm+DB 一致+与 SR 助手骨架逐指令同构（差异集=键串/理由串/栈槽偏移三处身份操作数）。
