# FUNC-0xd456c0 — `search_result_repo.trimHtml`（HTML 清洗管道）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func trimHtml(src string) string`（DWARF 原型：void trimHtml(string src, string ~r0)；Golang stacktrace: func trimHtml(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:130（DWARF decl_line 130 与 pcfile 一致） |
| 指令数 | 81（entry 0xd456c0，排他端 0xd45825，body 357B=0x165；asm 头部标签 0xd45824 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xd45840，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED：FUNC-0xd448c0（同包 (*repo).GetResult 结果循环内，坐标 0xd454cc） |
| 出边 | 直呼 12 条：0xd456f0、0xd45729、0xd45763、0xd45799、0xd457d7→0x61aba0 regexp.compile ×5 / 0xd45706→0x61c660 regexp.(*Regexp).ReplaceAllStringFunc / 0xd45740、0xd45776、0xd457b4、0xd457f2→0x61c2c0 regexp.(*Regexp).ReplaceAllString ×4 / 0xd457f7→0x514780 strings.TrimSpace / 0xd4580c→0x471de0 morestack_noctxt.abi0；无间接 CALL |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:130
func trimHtml(src string) string {
    re, _ := regexp.Compile(`\<[\S\s]+?\>`)                       // 0xd456e4 LEA RAX,[0x10fa43d]（12B 直读=`\<[\S\s]+?\>`）；0xd456dd ECX=0xd4=212=syntax.Perl（ClassNL4|OneLine16|PerlX64|UnicodeGroups128，Go regexp/syntax 常量表本地源码核对）；0xd456e2 EDI=0(simplify=false)→0xd456f0 CALL regexp.compile(expr,mode,simplify)
                                                                  // 错误值 RBX 未检查（re 为 nil 则下一步 panic——四个模式均为合法正则，静态不触发）
    s := re.ReplaceAllStringFunc(src, strings.ToLower)            // 0xd456ff LEA RDI,[0x19c0a88]（funcval→0x5130e0=strings.ToLower，ELF 指针直读）；0xd45706 CALL ReplaceAllStringFunc
    re2, _ := regexp.Compile(`\<style[\S\s]+?\</style\>`)         // 0xd4571d LEA RAX,[0x110a4ae]（25B）；0xd45729 CALL
    s = re2.ReplaceAllString(s, "")                               // 0xd45740 CALL（替换串 {0,0}：0xd45738/0xd4573a XOR EDI/ESI）
    re3, _ := regexp.Compile(`\<script[\S\s]+?\</script\>`)       // 0xd45757 LEA RAX,[0x110d13a]（27B）；0xd45763 CALL
    s = re3.ReplaceAllString(s, "")                               // 0xd45776 CALL（空串）
    re4, _ := regexp.Compile(`\<[\S\s]+?\>`)                      // 0xd4578d LEA RAX,[0x10fa43d]（同模式1，重复编译）；0xd45799 CALL
    s = re4.ReplaceAllString(s, " ")                              // 0xd457b4 CALL（" " 1B @0x1af0e58）
    re5, _ := regexp.Compile(`\s{2,}`)                            // 0xd457cb LEA RAX,[0x10f29b6]（6B）；0xd457d7 CALL
    s = re5.ReplaceAllString(s, " ")                              // 0xd457f2 CALL
    return strings.TrimSpace(s)                                   // 0xd457f7 CALL 0x514780；0xd45801 RET
}
```
- 管道语义：①标签内文本转小写 → ②删 `<style>…</style>` → ③删 `<script>…</script>` → ④删全部标签（替换为空格）→ ⑤连续空白折叠为单空格 → ⑥TrimSpace。
- 5 次编译均无缓存（每次调用重编译，0xd456f0/0xd45729/0xd45763/0xd45799/0xd457d7 五个 CALL 同点坐标）；正则标志实测 0xd4=syntax.Perl，与标准 regexp.Compile 行为等价（本地 Go 源码 parse.go 常量核对：Perl=ClassNL|OneLine|PerlX|UnicodeGroups=212）。
- 模式 1 与模式 4 字符串相同（@0x10fa43d 复用同 .rodata 地址）但代码重复编译——编译器未合并（编译器无法知两 Compile 调用同参可合并），如实记录。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 5 个模式串 | 0x10fa43d(12B)/0x110a4ae(25B)/0x110d13a(27B)/0x10fa43d(复用)/0x10f29b6(6B)——全 ELF 直读核对 |
| syntax.Perl 标志 | 0xd456dd、0xd45716、0xd45750、0xd45786、0xd457c4 `MOV ECX,0xd4` |
| ToLower funcval | 0xd456ff LEA RDI,[0x19c0a88]（内容→0x5130e0=strings.ToLower 直读） |
| 空替换串 | 0xd45738/0xd4573a XOR EDI,XOR ESI（style/script 两处）；空格替换 {0x1af0e58,1} @0xd457a8/0xd457ed |

## 并发面（Go 专项）
无锁/goroutine/channel/defer/panic（81 条指令逐查）；每次调用独立 regexp 对象，无共享可变状态，无静态竞争嫌疑。性能观察项（非阻塞）：热路径（GetResult 结果循环逐条调用）每次 5 次正则编译，属编译器/源码形态事实。

## 未决问题
1. `\<` `\>` 字面转义在 Go regexp 中等价 `<` `>`（模式语义以 Go RE2 为准）；该清洗对畸形 HTML 的实际效果属 P10 行为验证范围。

## 证据分级
E1 symtab（regexp.compile/ReplaceAllStringFunc/ReplaceAllString/TrimSpace/ToLower）；E2 asm/伪代码逐坐标；E3 DB 入边 1 条 DETERMINED；E5 ELF 直读（5 模式串+2 funcval）+ 本地 Go 源码常量核对（syntax.Perl=212）。
