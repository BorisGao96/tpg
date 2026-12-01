# FUNC-0xd4f0e0 — `app/internal/web/repository/api_repo/sensitive_word_repo.hashMacSha1`（HMAC-SHA1 摘要助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func hashMacSha1(data []uint8, secret []uint8) []uint8`（DWARF 原型：void ...hashMacSha1([]uint8 data, []uint8 secret, []uint8 ~r0)；Golang stacktrace: func ...(struct? {8, 8, 8}, struct? {8, 8, 8}) ???。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:739（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 46（entry 0xd4f0e0，排他端 0xd4f19c，body 188B=0xbc；asm 头部标签 body_end(excl)=0xd4f19b 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=192（=0xc0，pclntab 槽位口径 entry..next entry 0xd4f1a0，含对齐填充 4B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).getAuthHeader @0xd4ee23（包外无入边——小写未导出） |
| 出边 | 直呼 2 条：crypto/hmac.New(0x6e4980) @0xd4f112 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4f174；**间接 2 条**：hash.Hash 接口方法经 itab 调用——Write 与 Sum（Ghidra：`(*(hVar1.tab)->Write)(...)`/`(*(hVar1.tab)->Sum)(...)`，itab 来自 hmac.New 返回的接口值）。morestack 回环 0xd4f197→入口。直呼目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译三方一致；ELF 直读覆盖构造函数指针）
```go
// repo_result.go:739
func hashMacSha1(data []uint8, secret []uint8) []uint8 {
    mac := hmac.New(sha1.New, secret)              // 0xd4f102 LEA RAX,[0x19c0348]（crypto_sha1.New 函数值，nm 记 go:func.* 区）
                                                   // 0xd4f112 CALL crypto/hmac.New(0x6e4980)：返回 hash.Hash 接口{tab,data}
    mac.Write(data)                                // itab 间接调用（Ghidra：(*(hVar1.tab)->Write)(mac.data, data)；接口方法槽由 Ghidra 记 Write）
    return mac.Sum(nil)                            // itab 间接调用（Sum），返回 []uint8 摘要（SHA1 20B）
}
```
- 返回值语义：以 secret 为密钥对 data 计算 HMAC-SHA1，返回 20 字节摘要（[]uint8）。无错误路径。
- 哈希算法证据：hmac.New 第一参为 `func() hash.Hash` 构造函数值 0x19c0348（nm 归 crypto_sha1 区，Ghidra 记 `PTR_crypto_sha1_New_019c0348`），即 SHA1；E5 直读该函数值指向 crypto/sha1.New（ symtab 交叉，见 evidence）。
- DWARF 未解析局部名：mac（hash.Hash）。
- Write/Sum 两次接口调用（dynamic dispatch，Go 专项）确认为间接边，静态 DB 不含其目标（目标由运行时 itab 决定，实现为 crypto/sha1 digest）。
- 帧大小 0x70。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| sha1.New 函数值引用 | 0xd4f102 `LEA RAX,[0x19c0348]`（nm B 区符号 go:func.*+0x2200；Ghidra PTR_crypto_sha1_New_019c0348，E2/E1） |
| hmac.New 调用 | 0xd4f112 CALL 0x6e4980 |
| mac.Write 间接 | Ghidra 记 `(*(hVar1.tab)->Write)(hVar1.data, data)`（itab 方法槽间接调用） |
| mac.Sum(nil) 间接 | Ghidra 记 `(*(hVar1.tab)->Sum)(...)` 返回 []uint8 |
| 栈扩容检查 | 0xd4f0e0-0xd4f0ec 前导；0xd4f174 CALL 0x471de0 + 0xd4f197 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 构造（46 指令逐查）；hmac 对象为调用内局部变量。接口动态调用（Write/Sum）为 Go 间接调用形态，非并发面。

## 未决问题
1. 0x19c0348 函数值的目标（应为 crypto/sha1.New）以 Ghidra 符号命名与 nm 区位为证据；其最终指令级目标（CALL 链）未逐一反汇编，若需 R02 签名级复核可补一次直读。

## 证据分级
E1 symtab（hmac.New、go:func 区符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED 直呼；Write/Sum 为运行时 itab 间接、不入静态边集）；E5 ELF 直读（0x19c0348 函数值字面，E2 命名交叉）。
