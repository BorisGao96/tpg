# FUNC-0xd28620 — `app/internal/web/repository/api_repo/datasets_repo.trimHtml`（HTML 清洗管道）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func trimHtml(src string) string`（DWARF 原型：void ...trimHtml(string src, string ~r0)；Golang stacktrace: func ...trimHtml(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:186（DWARF decl 与 pclntab pcfile 双口径一致，行号均 186，无分歧） |
| 指令数 | 81（entry 0xd28620，排他端 0xd28785=组表 end_excl，body 357B=0x165；asm 末条 JMP@0xd28780 长 5B 实算收口于 0xd28785；asm 头部标签 body_end(excl)=0xd28784 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xd287a0，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：Crawl FUNC-0xd27d80 @0xd28540（本包内成功路径清洗 Content）；无其他直呼调用方 |
| 出边 | 直呼 12 条（全部 symtab 解析）：regexp.compile 0x61aba0 ×5（@0xd28650、0xd28689、0xd286c3、0xd286f9、0xd28737）/ regexp.(*Regexp).ReplaceAllStringFunc 0x61c660 @0xd28666 / regexp.(*Regexp).ReplaceAllString 0x61c2c0 ×4（@0xd286a0、0xd286d6、0xd28714、0xd28752）/ strings.TrimSpace 0x514780 @0xd28757 / runtime.morestack_noctxt.abi0 0x471de0 @0xd2876c。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:186
func trimHtml(src string) string {
    // 每次调用重新编译全部 5 个正则（无包级/闭包缓存，5 处 regexp.compile 直呼直证）
    s := src
    re := regexp.Compile("\\<[\\S\\s]+?\\>", 0xd4)              // 0xd28644 LEA 0x10fa43d（12B ELF 直读）+ 0xd28650 compile（flags 0xd4）→ ECX=0xd4 @0xd2863d
    s = re.ReplaceAllStringFunc(s, strings.ToLower)             // 0xd2865f LEA RDI,[0x19c0a88]（funcval，ELF 直读首字=0x5130e0=strings.ToLower，nm）+ 0xd28666
    re = regexp.Compile("\\<style[\\S\\s]+?\\</style\\>", 0xd4) // 0xd2867d LEA 0x110a4ae（25B）+ 0xd28689 compile
    s = re.ReplaceAllString(s, "")                              // 0xd286a0 ReplaceAllString（repl=""：0xd28698/0xd2869a XOR EDI/ESI）
    re = regexp.Compile("\\<script[\\S\\s]+?\\</script\\>", 0xd4) // 0xd286b7 LEA 0x110d13a（27B）+ 0xd286c3 compile
    s = re.ReplaceAllString(s, "")                              // 0xd286d6（repl="" 同上 0xd286d2/0xd286d4）
    re = regexp.Compile("\\<[\\S\\s]+?\\>", 0xd4)               // 0xd286ed LEA 0x10fa43d（与第 1 步同一字面量坐标）+ 0xd286f9 compile
    s = re.ReplaceAllString(s, " ")                             // 0xd28708 LEA RDI,[0x1af0e58]（ELF 直读首字节 0x20=' ' 单字节字符串数据）+ ESI=1 + 0xd28714
    re = regexp.Compile("\\s{2,}", 0xd4)                        // 0xd2872b LEA 0x10f29b6（6B）+ 0xd28737 compile
    s = re.ReplaceAllString(s, " ")                             // 0xd28746-0xd28752（repl=" " 同 0x1af0e58）
    return strings.TrimSpace(s)                                 // 0xd28757 CALL strings.TrimSpace → RAX/RBX 返回
}
```
- 管道语义：标签内容转小写 → 删 style 块 → 删 script 块 → 剩余标签替换为空格 → 连续空白折叠为单空格 → 去首尾空白。
- 语法 flags 0xd4=212 以 ECX 传给 regexp.compile（五次一致，@0xd2863d/0xd28676/0xd286b0/0xd286e6/0xd28724）；按位分解属 regexp/syntax 包语义，本报告只记录传参值。
- 无包级正则缓存：5 次 compile 在每次调用都执行（对比常见 MustCompile+包级 var 惯例，本函数为函数内编译，调用频率高时存在重复编译开销——观察项，不外推）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 正则 1/4（同一字面量） | 0xd28644 与 0xd286ed LEA 0x10fa43d（12B `\<[\S\s]+?\>`，ELF 直读） |
| ToLower funcval | 0xd2865f LEA 0x19c0a88（首 8B=0x5130e0=strings.ToLower，nm+ELF 直读） |
| style/script 正则 | 0xd2867d（25B @0x110a4ae）/ 0xd286b7（27B @0x110d13a），ELF 直读 |
| 空替换 | 0xd28698-0xd2869a 与 0xd286d2-0xd286d4 XOR EDI,ESI（repl=""） |
| 空格替换 | 0xd28708 LEA 0x1af0e58（首字节 0x20）+ ESI=1；0xd28746-0xd28752 同 |
| `\s{2,}` | 0xd2872b LEA 0x10f29b6（6B，ELF 直读） |
| TrimSpace | 0xd28757 CALL 0x514780 |
| morestack 尾 | 0xd28762-0xd28780（CALL 0x471de0 @0xd2876c + JMP 回入口） |

## 并发面（Go 专项）
- 无锁/goroutine/channel/defer/panic 直接构造（regexp.Compile 失败返回 err 被忽略——asm 中 compile 后未检验 error 即使用 *Regexp，若 pattern 非法会在后续方法调用 panic；五个 pattern 为编译期常量字面量，实际恒合法——观察项如实记录）。
- 无共享态写入；纯函数式字符串管道（每次调用独立）。

## 未决问题
1.（非阻塞）regexp.compile 的 error 返回被忽略（五处 compile 后 RAX 直接作接收者使用）；因 pattern 全为常量字面量恒可编译，实际无 panic 风险，但与 regexp.MustCompile 语义等价的「必然 panic 路径」在源级是否存在不可判定。

## 证据分级
E1 nm symtab（regexp.compile/ReplaceAllStringFunc/ReplaceAllString/strings.TrimSpace/strings.ToLower）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（1 条 DETERMINED 入边）；E5 ELF 数据直读（4 个正则字面量、空格字节数据 0x1af0e58、ToLower funcval 0x19c0a88→0x5130e0）。
