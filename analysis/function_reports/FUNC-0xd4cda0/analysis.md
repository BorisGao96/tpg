# FUNC-0xd4cda0 — `app/internal/web/repository/api_repo/sensitive_word_repo.getShortAnswer`（回答截短助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getShortAnswer(word string) string`（DWARF 原型：void ...getShortAnswer(string word, string ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:597（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 90（entry 0xd4cda0，排他端 0xd4cf45，body 421B=0x1a5；asm 头部标签 body_end(excl)=0xd4cf44 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=448（=0x1c0，pclntab 槽位口径 entry..next entry 0xd4cf60，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（2 个调用方，本包）：(*repo).Check @0xd47b52、(*repo).GetResult @0xd4ccc3（包外无入边——小写未导出） |
| 出边 | 直呼 4 条：duffzero 入口 0x474390（80B）@0xd4cdef / strings.LastIndex(0x510ea0) @0xd4cea0 / runtime.panicSliceB(0x474120) @0xd4cf20 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4cf30；间接 0 条。内部 JMP 0xd4ce79→0xd4cee6（循环入口）、morestack 回环 0xd4cf40→入口。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:597
func getShortAnswer(word string) string {
    if len(word) < 16 {                            // 0xd4cdc2 CMP RBX,0xf；0xd4cdc6 JLE 0xd4ce7b：短词原样返回
        return word
    }
    quoteArr := []string{"，", "。", "、", ",", "."}   // 0xd4cdef CALL duffzero(0x474390，80B 实测) 清 local 数组区
                                                   // 0xd4cdf8-0xd4ce5f 五个元素 {ptr,len} 写入 [RSP+0x40..0x90]（步长 0x10）：
                                                   //   0x10e9961 len3="，"（E5 直读 efbc8c）/0x10e9ae1 len3="。"（e38082）/0x10e9be9 len3="、"（e38081）
                                                   //   0x1aed9f8 len1=","（E5 直读 2c）/0x1aeda20 len1="."（E5 直读 2e）
    maxIdx := len(word) - 15                       // 0xd4ce67 LEA RDX,[RBX-0xf]；0xd4ce6b 存 [RSP+0x20]
    for i := 0; i < 5; i++ {                       // 0xd4ce70 RSI=&quoteArr[0]；0xd4ce75 ECX=0；0xd4cee6 CMP RCX,5；JL 循环
        idx := strings.LastIndex(word[:len-15], quoteArr[i])
                                                       // 0xd4ce93/0xd4ce96 读 {sep.ptr,sep.len}；0xd4cea0 CALL strings.LastIndex(0x510ea0)
        if idx != -1 && idx > maxIdx { maxIdx = idx }  // 0xd4ceb6 CMP RAX,-1；0xd4cebf CMP RAX,RDI；0xd4cec5 CMOVG RDX,RAX；0xd4cecd CMOVNZ RDI,RDX（-1 不更新）
    }
    if maxIdx < len(word)-30 {                     // 0xd4ceec LEA RDX,[RBX-0x1e]；0xd4cef0 CMP；0xd4cef3 CMOVL RDI,RDX：下限钳到 len-30
        maxIdx = len(word) - 30
    }
    return word[maxIdx:]                           // 0xd4cef7 CMP RBX,RDI；0xd4cefa JC 0xd4cf18（越界→panicSliceB）
                                                   // 0xd4cefc SUB RBX,RDI（len）；NEG/SAR/AND 零长掩码（0xd4ceff-0xd4cf09）；0xd4cf0c ADD RAX,RDI（ptr+=maxIdx）
}
```
- 返回值语义：对 ≥16 字的 word，取「最后一个句读符号（，。、, .）在 word[:len-15] 中的位置」与 len-30 的较大者作为切点，返回尾段 word[maxIdx:]（短答案尾句，最多保留 len-15..30 字）；短于 16 字原样返回。maxIdx 下限 len-30 由 CMOVL 钳制，越界受 panicSliceB 慢路径保护。
- DWARF 未解析局部名：maxIdx（int）、tmp（string，寄存器 DW_OP_reg0 双 piece）、quoteArr（[]string）、val、idx。
- 五元素 []string 栈上数组（80B duffzero 区域 [RSP+0x40..0x90)），无堆分配；","与"."字面量在 rodata 别区 0x1aed9f8/0x1aeda20（单字节 0x2c/0x2e，E5 直读）。
- 帧大小 0x90。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 短词短路 | 0xd4cdc2 `CMP RBX,0xf`；0xd4cdc6 `JLE 0xd4ce7b`（0xd4ce7b 尾声 RET） |
| quoteArr 数组清零+装配 | 0xd4cdef CALL 0x474390（duffzero 入口 0x474390 实测 80B/7 指令，E5）；0xd4cdf8-0xd4ce5f 五 {ptr,len} |
| 分隔符字面量 | 0xd4ce01 `LEA RDX,[0x10e9961]`（"，"3B）；0xd4ce16 `[0x10e9ae1]`（"。"3B）；0xd4ce2b `[0x10e9be9]`（"、"3B）；0xd4ce40 `[0x1aed9f8]`（","1B）；0xd4ce58 `[0x1aeda20]`（"."1B）（均 E5 字节直读） |
| LastIndex 循环 | 0xd4cee6 `CMP RCX,5`；0xd4ceea `JL 0xd4ce84`；0xd4cea0 CALL 0x510ea0；0xd4ceb6 `CMP RAX,-1`；0xd4cec5 `CMOVG`；0xd4cecd `CMOVNZ` |
| len-30 下限钳制 | 0xd4ceec `LEA RDX,[RBX-0x1e]`；0xd4cef3 `CMOVL RDI,RDX` |
| 切片与越界保护 | 0xd4cef7 `CMP RBX,RDI`；0xd4cefa `JC 0xd4cf18`→0xd4cf20 CALL 0x474120(panicSliceB)；0xd4ceff-0xd4cf09 零长掩码 |
| 栈扩容检查 | 0xd4cda0-0xd4cda9 前导；0xd4cf30 CALL 0x471de0 + 0xd4cf40 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 主动构造（90 指令逐查；panicSliceB 仅切片越界慢路径）；纯字符串处理无共享状态。

## 未决问题
1. 「短答案」保留尾段长度的业务口径（≤30 字上限来自 len-30 钳制）为行为事实，其产品语义（如前端展示限制）归 P08 业务映射复核。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 全 DETERMINED）；E5 ELF 数据直读（五个分隔符字面量字节级 UTF-8 解码、duffzero 80B 逐指令实测）。
