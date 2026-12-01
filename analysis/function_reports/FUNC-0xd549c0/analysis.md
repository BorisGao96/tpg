# FUNC-0xd549c0 — `app/internal/web/repository/api_repo/so_model_tokenize_repo.getTimeout`（so_model 场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void ...getTimeout(string scene, time.Duration ~r0)；Golang info @0x21caa50。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:38（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 52（entry 0xd549c0，排他端 0xd54ac9，body 265B=0x109；asm 头部标签 body_end(excl)=0xd54ac8 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd54ae0，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（2 个调用方，均包内）：(*repo).GetResult @0xd54f47（0xd54ae0）；(*repo).GetResultTokenize360 @0xd55b87（0xd556e0）；包外零入边（小写未导出） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd54a0a / config.GetCnf(0xd17160) @0xd54a13 / duffcopy 入口 0x474580（512B）@0xd54a2d、@0xd54a50 / runtime.mapaccess2_faststr(0x417a80) @0xd54a84 / runtime.morestack_noctxt.abi0(0x471de0) @0xd54ab5；间接 0 条。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:38
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd549ed LEA RDI,[RSP+0x400] 清零本帧 512B 副本槽 → 0xd54a0a CALL duffzero(0x4742f8)
                                                   // 0xd54a13 CALL config.GetCnf（512B 结构结果写回调用帧结果区 [RSP..+0x200)）
                                                   // 0xd54a2d duffcopy 512B：结果区 → [RSP+0x400]；0xd54a50 duffcopy 512B：→ [RSP+0x200] 工作副本
    if err != nil {                                // 0xd54a59 TEST RAX,RAX（err.tab）；0xd54a5c JZ
        return 500 * time.Millisecond              // err!=nil：0xd54a5e MOV ESI,0x1f4（500）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd54a65 MOV RBX,[RSP+0x2c0]（副本内偏移 0xC0=192 的 map 指针字段，DWARF 局部名 timeoutCfg）
                                                   // 0xd54a6d LEA RAX,[0xf8c440]（map[string]int 类型描述符，E5 直读 key=string rtype 0xf3a4c0/elem=int rtype 0xf3a640）
                                                   // key=scene{[RSP+0x610]/[RSP+0x618]（0xd549dd/0xd549e5 入参溢出）}；0xd54a84 CALL mapaccess2_faststr
    ms := 500                                      // 0xd54a92 MOV ESI,0x1f4 缺省 500
    if ok { ms = v }                               // 0xd54a8c MOVZX ESI,BL；0xd54a8f TEST；0xd54a97 CMOVNZ RSI,RDX（命中取映射值 [RAX]）
    return time.Duration(ms) * time.Millisecond    // 0xd54a9b IMUL RAX,RSI,0xf4240（1,000,000：毫秒→纳秒）
}
```
- 返回值语义：以 `scene` 为键查 ext 配置（ConfigExtCnfFile）中偏移 192（0xC0）的 `map[string]int` 字段（DWARF 局部名 `timeoutCfg`），命中返回 `值×1e6` 纳秒（time.Duration），未命中或 GetCnf 出错返回 500ms。map 值类型 int（E5：0xf8c440 elem=int rtype 0xf3a640）。
- 入参 `scene` 于入口 0xd549dd/0xd549e5 溢出至 [RSP+0x610]/[RSP+0x618]，mapaccess2 直读溢出槽（0xd54a74/0xd54a7c）。
- 无错误对象产生：GetCnf 错误仅作分支，不包装不落日志；两个调用方分别以场景 `"so_model_tokenize"`（0x10ffcb4，17B）与 `"so_model_tokenize_360"`（0x11051e2，21B）调用。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd549ed `LEA RDI,[RSP+0x400]` → 0xd54a0a CALL 0x4742f8 |
| GetCnf 调用 | 0xd54a13 CALL 0xd17160 |
| 结果两段 duffcopy 512B ×2 | 0xd54a2d；0xd54a50 |
| err 分支 | 0xd54a59 `TEST RAX,RAX`；0xd54a5c `JZ 0xd54a65`；0xd54a5e `MOV ESI,0x1f4` |
| map 字段读（偏移 192） | 0xd54a65 `MOV RBX,[RSP+0x2c0]`（0x2c0−0x200=0xC0=192） |
| mapaccess2_faststr + map 类型 | 0xd54a6d `LEA RAX,[0xf8c440]`（E5 直读 key=string 0xf3a4c0/elem=int 0xf3a640）；0xd54a84 CALL 0x417a80 |
| ok 条件与缺省 | 0xd54a8c `MOVZX ESI,BL`；0xd54a92 `MOV ESI,0x1f4`；0xd54a97 `CMOVNZ RSI,RDX` |
| 毫秒→纳秒 | 0xd54a9b `IMUL RAX,RSI,0xf4240` |
| 栈扩容检查 | 0xd549c0-0xd549cc 前导；0xd54aab-0xd54ac4 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。函数内无锁/原子/sync 调用、无 goroutine/channel/defer/panic 构造（52 指令逐查，仅 morestack）。所读 map 为本次调用 GetCnf 新分配结构，无跨调用共享状态。

## 未决问题
1. ConfigExtCnfFile 偏移 192 的 map[string]int 字段名（DWARF 局部名 `timeoutCfg`；字段位布局归 B14 MOD-001 报告，本报告按偏移引用不重复登记）。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 条 DETERMINED）；E5 ELF 数据直读（map[string]int 类型描述符 0xf8c440 key/elem 结构验证）。§12 凭据自查：本函数导出件无线索命中（无凭据前缀形体、无 ≥24 高熵串）。
