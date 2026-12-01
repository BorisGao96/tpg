# FUNC-0xd48ac0 — `app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveForm`（通用敏感词表单构造·文本）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func buildUniSensitiveForm(app string, location string, content string, abilityList []string, passthrough string) (url.Values, error)`（DWARF 原型：void ...(string app, string location, string content, []string abilityList, string passthrough, net/url.Values ~r0, error ~r1)。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:314（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 373（entry 0xd48ac0，排他端 0xd49146，body 1670B=0x686；asm 头部标签 body_end(excl)=0xd49145 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=1696（=0x6a0，pclntab 槽位口径 entry..next entry 0xd49160，含对齐填充 26B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).UniSensitive @0xd49ca3（包外无入边——小写未导出） |
| 出边 | 直呼 5 个去重目标：runtime.convTslice(0x40fdc0) @0xd48b20 / encoding/json.Marshal(0x521c60) @0xd48b2f / runtime.makemap_small(0x412de0) @0xd48b47 / runtime.mapassign_faststr(0x417e60) ×7（0xd48b6b/0xd48c3a/0xd48d04/0xd48dea/0xd48f55/0xd49015/0xd490a0 区段）+ runtime.growslice(0x4556e0) ×7 + runtime.slicebytetostring(0x459800) @0xd48dc0 + runtime.gcWriteBarrier2(0x473cc0) ×7 + runtime.morestack_noctxt.abi0(0x471de0) @0xd4910f；间接 0 条。morestack 回环 0xd49141→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:314
func buildUniSensitiveForm(app string, location string, content string,
                           abilityList []string, passthrough string) (url.Values, error) {
    abilityListJSON, err := json.Marshal(abilityList)   // 0xd48b20 convTslice 装箱([]string 类型字)；0xd48b2f CALL json.Marshal(0x521c60)
    if err != nil {                                     // 0xd48b6b 区 err.tab 判定（Ghidra mVar8.~r1.tab != 0）
        return nil, err                                 // {nil, err} 直接返回（Values 位零）
    }
    qs := make(url.Values)                              // 0xd48b47 CALL makemap_small(0x412de0)
    qs["app"] = [app]                                   // key "app" 3B @0x10e9940；0xd48b64 类型 0x104a9c0（url.Values）
                                                        // mapassign+growslice(elem string 0xf3a4c0) 追加语义（写屏障 0x473cc0）
    qs["location"] = [location]                         // key 8B @0x10f545f；mapassign @0xd48c3a 区
    qs["content"] = [content]                           // key 7B @0x10f42e0；mapassign @0xd48d04 区
    qs["ability_list"] = [string(abilityListJSON)]      // 0xd48dc0 CALL slicebytetostring(0x459800)；key 12B @0x10fa779
    qs["l3_labels"] = ["true"]                          // key 9B @0x10f73ee；值 "true" 4B @0x10e9edb
    qs["hit_words"] = ["true"]                          // key 9B @0x10f73f7；值 "true"（与上文同构）
    if passthrough != "" {                              // len!=0 判定
        qs["passthrough"] = [passthrough]               // key 11B @0x10f9724；非空才追加
    }
    return qs, nil                                      // Ghidra ZEXT824(local_10)：{qs, nil error}
}
```
- 返回值语义：构造 uni-sensitive 服务文本检查表单——app/location/content 原样、abilityList 序列化为 JSON 串放入 ability_list、l3_labels 与 hit_words 恒为字符串 "true"（布尔旗标字符串形态）、passthrough 非空时附传；Marshal 失败返回 {nil, err}。
- DWARF 未解析局部名：qs（net/url.Values）、abilityListJSON（[]uint8）、err。
- eface 装箱差异：[]string 经 convTslice 装箱（0xd48b20）；对照组 buildUniSensitiveImageForm 以 map 指针直接作类型字（见该函数报告）。
- 表单 map 每键为 []string 追加语义（mapassign + 满 cap 时 growslice(string 元素类型 0xf3a4c0)），写屏障经 gcWriteBarrier2。
- 帧大小 0x90 级。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Marshal + 错误短路 | 0xd48b20 CALL 0x40fdc0；0xd48b2f CALL 0x521c60；err 分支返回零值对 |
| 建表单 map | 0xd48b47 CALL 0x412de0 |
| 七键写入 | app@0xd48b58(0x10e9940)/location@0xd48c2e(0x10f545f)/content@0xd48cf8(0x10f42e0)/ability_list@0xd48dcf(0x10fa779,值经 0xd48dc0 slicebytetostring)/l3_labels@0xd48e9a(0x10f73ee,"true"@0x10e9edb)/hit_words@0xd48f49(0x10f73f7)/passthrough@0xd49009(0x10f9724)；每键 mapassign(0x417e60)+growslice(0x4556e0)+写屏障(0x473cc0) 同构成组 |
| 栈扩容检查 | 0xd48ac0-0xd48acc 前导；0xd4910f CALL 0x471de0 + 0xd49141 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 构造（373 指令逐查）；qs 为本函数新建 map，无共享。

## 未决问题
1. UniSensitiveAbilityStage/ability_list 服务端字段语义归服务接口文档域，逆向侧只登记键值形态。

## 证据分级
E1 symtab/段表（5 个去重直呼目标）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED）；E5 ELF 数据直读（七键字面量与 "true" 值、url.Values 类型 0x104a9c0、string 元素类型 0xf3a4c0）。
