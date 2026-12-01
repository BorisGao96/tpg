# FUNC-0xd47520 — `app/internal/web/repository/api_repo/sensitive_word_repo.getTimeout`（场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???；Golang info @0x21c9e88 "Flags: []"。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:135（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目，无可比对的 decl/pcfile 双口径） |
| 指令数 | 52（entry 0xd47520，排他端 0xd47629，body 265B=0x109；asm 头部标签 body_end(excl)=0xd47628 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd47640，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 5 条全 DETERMINED（5 个去重调用方，1 个包 = 本包 sensitive_word_repo）：(*repo).Check @0xd48126、(*repo).UniSensitive @0xd49fc1、(*repo).UniSensitiveImage @0xd4b292、(*repo).InterventionAnswer @0xd4c0c2、(*repo).getApiResult @0xd4d0b1（包外无入边——小写未导出） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd4756a / config.GetCnf(0xd17160) @0xd47573 / duffcopy 入口 0x474580（512B）@0xd4758d、@0xd475b0 / runtime.mapaccess2_faststr(0x417a80) @0xd475e4 / runtime.morestack_noctxt.abi0(0x471de0) @0xd47615；间接 0 条。另有内部 JMP：分支汇合 @0xd475c3→0xd475fb、morestack 回环 @0xd47624→入口。全部目标经 symtab 解析（见语义段） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:135
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd4754d LEA RDI,[RSP+0x400] 清零本帧 512B 副本槽 → 0xd4756a CALL duffzero(0x4742f8)
                                                   // 0xd47573 CALL config.GetCnf（512B 结构结果写回调用帧结果区 [RSP..+0x200)，err 表/数据字在 RAX/RBX）
                                                   // 0xd47578+0xd4758d duffcopy 512B：结果区 → [RSP+0x400]（E5：duffcopy 入口 0x474580 逐指令实测 512B）
                                                   // 0xd47596+0xd475b0 duffcopy 512B：[RSP+0x400] → [RSP+0x200]（与上文同构，第二副本）
    if err != nil {                                // 0xd475b9 TEST RAX,RAX（err.tab）；0xd475bc JZ
        return 500 * time.Millisecond              // err!=nil：0xd475be MOV ESI,0x1f4（500）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd475c5 MOV RBX,[RSP+0x2c0]（副本内偏移 0xC0=192 的 map 指针字段）
                                                   // 0xd475cd LEA RAX,[0xf8c440]（map[string]int 类型描述符，ELF 直读 name=map[string]int，E5）
                                                   // key=scene{[RSP+0x610]/[RSP+0x618]（0xd4753d/0xd47545 入参溢出）}；0xd475e4 CALL mapaccess2_faststr(0x417a80)
    ms := 500                                      // 0xd475f2 MOV ESI,0x1f4 缺省 500
    if ok { ms = v }                               // 0xd475e9 MOV RDX,[RAX]（命中值）；0xd475ec MOVZX ESI,BL；0xd475ef TEST；0xd475f7 CMOVNZ RSI,RDX
    return time.Duration(ms) * time.Millisecond    // 0xd475fb IMUL RAX,RSI,0xf4240（1,000,000：毫秒→纳秒）
}
```
- 返回值语义：以 `scene` 为键查 ext 配置（config.GetCnf 每次读盘解析的 ConfigExtCnfFile）中偏移 192（0xC0）的 `map[string]int` 字段（DWARF 未解析局部名 `timeoutCfg`），命中返回 `值×1e6` 纳秒（time.Duration），未命中或 GetCnf 出错返回 500ms。map 值类型 int（E5：0xf8c440 rtype 直读 size=8 kind=0x35 key=*string(0xf3a4c0)/elem=*int(0xf3a640)）。
- 入参 `scene` 于入口 0xd4753d/0xd47545 溢出至 [RSP+0x610]/[RSP+0x618]（调用方帧参数区），mapaccess2 直读溢出槽（0xd475d4/0xd475dc）。
- 帧大小 0x600；0xd47555-0xd4755e 为 16B NOP 对齐填充；duffzero/duffcopy 调用前后成对 RBP 栈对象指针入栈/出栈（0xd47560/0xd47565 等，编译器惯例）。
- 无错误对象产生：GetCnf 错误仅作分支，不包装不落日志；DW 名 `timeout`（伪代码 Unresolved local var: int timeout）对应返回寄存器链。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd4754d `LEA RDI,[RSP+0x400]` → 0xd4756a CALL 0x4742f8（duffzero base 0x474240/RET 0x4743b0，入口 0x4742f8 逐指令实测清零恰 512B/40 指令，E5） |
| GetCnf 调用 | 0xd47573 CALL 0xd17160 |
| 结果两段 duffcopy 512B ×2 | 0xd47578+0xd4758d；0xd47596+0xd475b0（入口 0x474580 实测 512B/128 指令，E5） |
| err 分支 | 0xd475b9 `TEST RAX,RAX`；0xd475bc `JZ 0xd475c5`；0xd475be `MOV ESI,0x1f4` |
| map 字段读（偏移 192） | 0xd475c5 `MOV RBX,[RSP+0x2c0]`（0x2c0−0x200=0xC0=192） |
| mapaccess2_faststr + map 类型 | 0xd475cd `LEA RAX,[0xf8c440]`（E5 直读 kind=0x35 size=8 name=map[string]int，key=*string 0xf3a4c0/elem=*int 0xf3a640）；0xd475e4 CALL 0x417a80 |
| ok 条件与缺省 | 0xd475e9 `MOV RDX,[RAX]`；0xd475ec `MOVZX ESI,BL`；0xd475f2 `MOV ESI,0x1f4`；0xd475f7 `CMOVNZ RSI,RDX` |
| 毫秒→纳秒 | 0xd475fb `IMUL RAX,RSI,0xf4240` |
| 栈扩容检查 | 0xd47520-0xd4752c morestack 前导；0xd4760b-0xd47624 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。函数内无锁/原子/sync 调用、无 goroutine/channel/defer/panic 构造（52 指令逐查，仅 morestack）。所读 map 为本次调用 GetCnf 新分配结构（0xd47573 调用链），无跨调用共享状态，map 无锁读不构成共享竞态。

## 未决问题
1. ConfigExtCnfFile 偏移 192 的 map[string]int 字段名 `timeoutCfg` 来自 DWARF 未解析局部名（伪代码注释），字段级 DWARF 布局归 MOD-001 配置报告，本报告按偏移+类型引用不重复登记。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（5 全 DETERMINED）；E5 ELF 数据直读（map[string]int 类型描述符 0xf8c440、duffzero/duffcopy 字节流逐指令实测）。
