# FUNC-0xd4f040 — `app/internal/web/repository/api_repo/sensitive_word_repo.md5Encode`（MD5 十六进制摘要助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func md5Encode(str string) string`（DWARF 原型：void ...md5Encode(string str, string ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:735（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 36（entry 0xd4f040，排他端 0xd4f0dd，body 157B=0x9d；asm 头部标签 body_end(excl)=0xd4f0dc 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=160（=0xa0，pclntab 槽位口径 entry..next entry 0xd4f0e0，含对齐填充 3B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条 DETERMINED（同一调用方同坐标 2 条目，本包）：(*repo).getAuthHeader @0xd4ecb4、@0xd4ecd9（包外无入边——小写未导出） |
| 出边 | 直呼 5 条：runtime.stringtoslicebyte(0x4599c0) @0xd4f060 / crypto/md5.Sum(0x6cdc00) @0xd4f065 / runtime.convTnoptr(0x40fb40) @0xd4f085 / fmt.Sprintf(0x5001c0) @0xd4f0b4 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4f0c9；间接 0 条。morestack 回环 0xd4f0d8→入口。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:735
func md5Encode(str string) string {
    b := []byte(str)                               // 0xd4f060 CALL runtime.stringtoslicebyte(0x4599c0)（buf=nil）
    sum := md5.Sum(b)                              // 0xd4f065 CALL crypto/md5.Sum(0x6cdc00)→[16]uint8 返回 [RSP+0x30..0x40)
                                                   // 0xd4f079/0xd4f08a LEA RAX,[0xf4d0e0]（[16]uint8 类型描述符，E5 直读 name=[16]uint8）
    v := interface{}(sum)                          // 0xd4f085 CALL runtime.convTnoptr(0x40fb40)（无指针 16B 值装箱，eface 类型字=0xf4d0e0）
    return fmt.Sprintf("%x", v)                    // 0xd4f09b LEA 格式串 0x10e90a6 len2="%x"（E5 直读）；0xd4f0b4 CALL fmt.Sprintf(0x5001c0)（1 元素 any 切片）
}
```
- 返回值语义：输入字符串的 MD5 摘要（[16]uint8）经 convTnoptr 装箱后以 `%x` 格式化为 32 字符小写十六进制串。无错误路径（md5.Sum/Sprintf 不返回 error）。
- 类型描述符 E5：0xf4d0e0 size=16 kind=0x11（Array）name=[16]uint8；格式串 0x10e90a6="%x"（2B）。
- DWARF/Ghidra 局部：format（"%x"）、data（[]byte）、any a（装箱单元素切片）。
- 帧大小 0x60；哈希结果 [16]uint8 位于栈 [RSP+0x28..0x38)（Ghidra local_48/uStack_40）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| string→[]byte | 0xd4f060 CALL 0x4599c0 |
| MD5 摘要 | 0xd4f065 CALL 0x6cdc00（crypto/md5.Sum） |
| [16]uint8 装箱 | 0xd4f079+0xd4f08a `LEA RAX,[0xf4d0e0]` ×2；0xd4f085 CALL 0x40fb40（convTnoptr） |
| %x 格式化 | 0xd4f09b `LEA RCX,[0x10e90a6]`（"%x" 2B，E5）；0xd4f0b4 CALL 0x5001c0 |
| 栈扩容检查 | 0xd4f040-0xd4f04c 前导；0xd4f0c9 CALL 0x471de0 + 0xd4f0d8 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 构造（36 指令逐查）；md5.Sum 为纯函数。

## 未决问题
1. 无。函数行为单一闭合（MD5→hex），调用方 getAuthHeader 的签名流程归该函数报告。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 条 DETERMINED，同调用方 getAuthHeader 两个呼叫点）；E5 ELF 数据直读（[16]uint8 类型 0xf4d0e0、"%x" 0x10e90a6）。
