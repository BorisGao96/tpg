// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe7b5a0 — `middleware.checkParamRangeForImagesSR`（SR 端点字段范围校验助手）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func checkParamRangeForImagesSR(fcFactor *float64, applyType *string, srcS3 *string) (bool, string)`——包级函数（无 receiver，符号 `middleware.checkParamRangeForImagesSR`）；实参经调用方 duffcopy 栈上展开传入（B4 `checkParamRange`「入参全字段展开」同族约定），本函数帧内以栈槽读取（+0x38/+0x48/+0x58） |
| 源位 | middle_param_validate.go:2995（DWARF） |
| 指令数 | 113（entry 0xe7b5a0，end_excl 0xe7b7da=末条指令 0xe7b7d5 `JMP` 5B，body 570B；master pclntab 槽位 576B=entry..next entry 含 6B 对齐填充，两口径并存） |
| 调用方 | `(*middleware).checkParamForImagesSR`（FUNC-0xe70180，middle_param_validate.go:1878——B11 A 组范围）唯一直接调用 @0xe70997（DB CALL_DIRECT/DIRECT 1 条；asm e8 04ac0000 rel32 自证 0xe7099c+0xac04=0xe7b5a0 ✓）；**入边全库仅此 1 条** |
| 返回语义 | AL=true=越界/非法（调用方 0xe709a0 `TEST AL,AL`+`JNE` 错误路径实证）；RBX:RCX=reason 串（失败非空，成功空串） |

## 语义（伪源码重建；asm 逐坐标 + DB 边一致 E5）
```go
func checkParamRangeForImagesSR(fcFactor *float64, applyType *string, srcS3 *string) (bool, string) {
    if fcFactor != nil {                                  // 0xe7b5bd TEST 栈槽+0x38
        v := *fcFactor                                    // 0xe7b5ca MOVSD
        if v < 1.0 || v > 4.0 {                            // 0xe7b5d6 UCOMISD 1.0>v JA 败；0xe7b5e4 UCOMISD v<=4.0 JBE 过
            return true, "factor参数应>=1且<=4"             // 0xe7b5ea：EAX=1；RBX=0x11088ac；ECX=0x18(24B)
        }
    }
    if applyType != nil {                                 // 0xe7b604 CMP 栈槽+0x48
        m := map[string]bool{"noface": true}              // map 型 0xf8c4a0；XMM15 清零 hmap 模板+fastrand(0x45a600) 种子；assign(0x417e60) 键 "noface"(6B@0x10f252a)
        if _, ok := m[*applyType]; !ok {                   // 0xe7b6a4 mapaccess2_faststr(0x417a80)
            return true, "非法参数apply_type"               // 0xe7b7b6：EAX=1；RBX=0x1105d30；ECX=0x16(22B)
        }
    }
    if srcS3 != nil {                                     // 0xe7b6b1 CMP 栈槽+0x58
        m := map[string]bool{"aimember": true, "zhitu": true}  // 键 "aimember"(8B@0x10f569f)/"zhitu"(5B@0x10eeee0)
        if _, ok := m[*srcS3]; !ok {
            return true, "非法参数src_s3"                   // 0xe7b79c：EAX=1；RBX=0x1100a59；ECX=0x12(18B)
        }
    }
    return false, ""                                      // 0xe7b78d XOR EAX/EBX/ECX
}
```
- 白名单 map 每次调用现建（无缓存）；duffzero(0x474379) 用于 hmap 模板清零。
- 三段检查均 nil-跳过（「传了才查」值语义）。
- morestack 存根 @0xe7b7d0（CALL 0x471de0→JMP 回入口）。

## 字段校验矩阵（本助手层级；失败三元组的 httpCode/errCode 由调用方核心统一给 400/1001）
| # | 字段（按 reason 文案命名；与 ImagesSRParam 具体字段映射待 A 组核对） | 规则 | 坐标 | 失败 (bool, reason VA+len) |
|---|---|---|---|---|
| 1 | factor *float64 | 非空时 ∈[1.0,4.0] 双端含（无 NaN 特判——UCOMISD 对 NaN 判败） | 1.0@0x1af0e78/4.0@0x1af0f30；比较 @0xe7b5d6/@0xe7b5e4 | (true, 0x11088ac 24B) |
| 2 | apply_type *string | 非空时 ∈{"noface"} | 键@0x10f252a；assign@0xe7b681；access@0xe7b6a4 | (true, 0x1105d30 22B) |
| 3 | src_s3 *string | 非空时 ∈{"aimember","zhitu"} | 键@0x10f569f/@0x10eeee0；access@0xe7b784 | (true, 0x1100a59 18B) |

## 与 binding tag 层互证（E1）
ImagesSRParam 类型元数据属 B11 A 组核心（FUNC-0xe70180）范围，本批不重复解码。间接锚：apply_type 值域 {"noface"} 与 ImagesColorParam.ApplyType `enums:"noface"`（型 0x1090780）一致；src_s3 值域 {"aimember","zhitu"} 与全部图片参数 SrcS3 `enums:"aimember,zhitu"`（如 ImagesOcrParam 0x107ece0）一致——白名单=binding enums 的运行时子集复刻。factor 字段名取自失败文案（置信 B）。

## 与 A 组 RangeForEvaluate(0xe659e0)/RangeForImages(0xe67060) 同构性
同包 checkParamRange* 前缀、同「展开实参+(bool,string) 返回+白名单 map 现建」模式（槽位 1216B/704B）。两函数 asm 已由 A 组导出（export_p06_b11_a.log），analysis.md 尚未落盘——逐指令同构对比留待 A 组报告（不阻塞本批）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| factor 边界 | 1.0@0x1af0e78 / 4.0@0x1af0f30；UCOMISD @0xe7b5d6/@0xe7b5e4 |
| apply_type 白名单 | 构建 @0xe7b613-0xe7b686；access @0xe7b6a4；miss JZ 0xe7b7b6 @0xe7b6ab |
| src_s3 白名单 | 构建 @0xe7b6c6-0xe7b766；access @0xe7b784；miss JZ 0xe7b79c @0xe7b789 |
| 成功/失败返回 | 成功 @0xe7b78d；失败 @0xe7b5ea/@0xe7b7b6/@0xe7b79c |
| morestack | @0xe7b7d0 |

## 未决问题（置信声明）
1. 三实参与 ImagesSRParam 字段对应（factor/apply_type/src_s3）=按失败文案+值域推定（B），终证待 A 组 FUNC-0xe70180 落盘核对传参偏移。
2. factor 对 NaN 的判定方向为 UCOMISD 语义推定（B）；非阻塞。

## 证据分级
E2 asm 逐坐标（113 指令全读）；E3 DB 边（出 10 直呼 1:1 全 rel32 自证；入 1 条 0xe70180@0xe70997）；E5 asm+DB 一致+共享 callee 集（0xf8c4a0/0x45a600/0x417e60/0x417a80/0x474379/0x471de0）与 Infer/SimpleDraw 两助手逐一相同。
