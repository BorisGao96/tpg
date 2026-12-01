# FUNC-0xd47640 — `app/internal/web/repository/api_repo/sensitive_word_repo.GetRandomSensitiveAnswerReply`（兜底回复随机抽取）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func GetRandomSensitiveAnswerReply() string`（DWARF 原型：void ...GetRandomSensitiveAnswerReply(string ~r0)；Golang stacktrace: func ...() ???；Golang info @0x21c9ee0 "Flags: []"。导出函数，无参） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:168（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 55（entry 0xd47640，排他端 0xd47745，body 261B=0x105；asm 头部标签 body_end(excl)=0xd47744 实为含端末字节值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd47760，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 8 条全 DETERMINED（7 个去重调用方，1 个包 = app/internal/web/service/chat_service，全为包外调用）：FUNC-0xdf7140 @0xdf75e8、FUNC-0xdf82c0 @0xdf8748、FUNC-0xdf9040 @0xdf9c65、FUNC-0xdfc300 @0xdfcf0c、FUNC-0xe07040 @0xe0a04e、FUNC-0xe1ffe0 @0xe20c24 与 @0xe217b7（同函数 2 呼叫点）、FUNC-0xe21a20 @0xe223f8 |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd4766f / config.GetCnf(0xd17160) @0xd47678 / duffcopy 入口 0x474580（512B）@0xd47692、@0xd476b5 / math/rand.Intn(0x671c20) @0xd47700 / runtime.panicIndex(0x474060) @0xd47733 / runtime.morestack_noctxt.abi0(0x471de0) @0xd47739；间接 0 条。另有内部 JMP @0xd47740→入口（morestack 回环）。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:168
func GetRandomSensitiveAnswerReply() string {
    cfg, err := config.GetCnf()                    // 0xd4765d LEA RDI,[RSP+0x410] 清零 512B 副本槽 → 0xd4766f CALL duffzero(0x4742f8)
                                                   // 0xd47678 CALL config.GetCnf；0xd4767d+0xd47692 duffcopy 512B：结果区 → [RSP+0x410]
                                                   // 0xd4769b+0xd476b5 duffcopy 512B：[RSP+0x410] → [RSP+0x210]（与上文同构，第二副本）
    if err != nil {                                // 0xd476c0 TEST RAX,RAX；0xd476c3 JNZ 0xd476da
        return defaultReply                        // 0xd476da LEA RAX,[0x113a986]；0xd476e1 MOV EBX,0x8d（141B UTF-8 中文兜底文案，ELF 直读，见下）
    }
    replies := cfg.<field@96>                      // 0xd476c5 MOV RAX,[RSP+0x278]（len）；0xd476cd MOV RCX,[RSP+0x270]（ptr）：副本 0x210 基址+0x60=96 的 []string 字段（DW 名 randomReply）
    if len(replies) == 0 {                         // 0xd476d5 TEST RAX,RAX；0xd476d8 JNZ 0xd476ef；空→落入 0xd476da 默认返回
        return defaultReply
    }
    i := rand.Intn(len(replies))                   // 0xd476ef/0xd476f7 ptr/len 溢出至 [RSP+0x200]/[RSP+0x208]；0xd47700 CALL rand.Intn(0x671c20)，RAX=len 作参
    return replies[i]                              // 0xd47705 CMP RAX,RCX；0xd47710 JNC 0xd47733（越界→panicIndex 0x474060）
                                                   // 0xd47712 SHL RAX,0x4（×16B/string）；0xd4771e/0xd47722 取 elem{ptr,len} 返回
}
```
- 默认文案（E5 直读 0x113a986，len=0x8d=141B）：中文固定回复「作为一个人工智能语言模型，您这个问题我暂时无法回答，但您可以问一些其他问题，我会努力帮您解决。」——业务文案非凭据，如实登记。
- 配置字段：ConfigExtCnfFile 副本内偏移 96（0x60）的 `[]string` 字段（DWARF 未解析局部名 `randomReply`）；GetCnf 出错或切片为空均返回默认文案。
- 帧大小 0x610；0xd476be/0xd476ff NOP 对齐；0xd476ef 起把切片头溢出到调用方帧 [RSP+0x200]/[RSP+0x208] 再调 Intn（寄存器传参 RAX=len）。
- 越界保护：Intn 返回值与 len 的 CMP/JNC 双保险后仍保留 panicIndex 慢路径（0xd47733），Ghidra 伪代码以 bounds check 呈现。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd4765d `LEA RDI,[RSP+0x410]` → 0xd4766f CALL 0x4742f8（duffzero base 0x474240 入口 0x4742f8 实测 512B/40 指令，E5） |
| GetCnf 调用 | 0xd47678 CALL 0xd17160 |
| 两段 duffcopy 512B | 0xd4767d+0xd47692；0xd4769b+0xd476b5（入口 0x474580 实测 512B/128 指令，E5） |
| err 分支 | 0xd476c0 `TEST RAX,RAX`；0xd476c3 `JNZ 0xd476da` |
| []string 字段读（偏移 96） | 0xd476c5 `MOV RAX,[RSP+0x278]`（len）/0xd476cd `MOV RCX,[RSP+0x270]`（ptr）（0x270−0x210=0x60=96） |
| 空切片→默认 | 0xd476d5 `TEST RAX,RAX`；0xd476d8 `JNZ 0xd476ef` |
| 默认文案 | 0xd476da `LEA RAX,[0x113a986]`；0xd476e1 `MOV EBX,0x8d`（E5 直读 141B UTF-8 中文） |
| Intn 与随机索引 | 0xd476ef/0xd476f7 溢出；0xd47700 CALL 0x671c20；0xd4770d `CMP RAX,RCX`；0xd47710 `JNC 0xd47733`；0xd47712 `SHL RAX,0x4` |
| 元素返回 | 0xd4771e `MOV RDX,[RCX+RAX]`（str ptr）；0xd47722 `MOV RBX,[RCX+RAX+0x8]`（len） |
| 栈扩容检查 | 0xd47640-0xd4764c 前导；0xd47739 CALL 0x471de0 + 0xd47740 JMP 回入口 |

## 并发面（Go 专项）
- 无显式并发构造：无锁/原子/sync、goroutine/channel/defer/panic 主动构造（55 指令逐查；panicIndex 仅为数组越界慢路径）。math/rand.Intn 使用全局 rand 源（runtime 内部自管理锁），本函数不自持并发状态。

## 未决问题
1. ConfigExtCnfFile 偏移 96 的 []string 字段名 `randomReply` 来自 DWARF 未解析局部名，字段级布局归 MOD-001 配置报告。
2. chat_service 侧 7 个调用方函数（FUNC-0xdf7140 等）的业务语义归 chat_service 模块批次，本报告不展开。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（8 全 DETERMINED，跨包 chat_service）；E5 ELF 数据直读（默认文案 0x113a986 141B、[]string 偏移 96 结构）。
