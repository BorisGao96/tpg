# FUNC-0xd2b8a0 — `app/internal/web/repository/api_repo/llm_model_repo.getTimeout`（场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型；包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/llm_model_repo/repo_result.go:21（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 52（entry 0xd2b8a0，排他端 0xd2b9a9，body 265B；asm 头部标签 body_end(excl)=0xd2b9a8 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 288B（function_master.function_size 口径），含对齐填充 23B） |
| 槽位口径 | function_master.function_size=288（pclntab 槽位 entry..next entry 0xd2b9c0，含对齐填充 22B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED 且在本包：llm_model_repo.(*repo).GetResult @0xd2ba80（小写未导出，包外零入边） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd2b8ea / config.GetCnf(0xd17160) @0xd2b8f3 / duffcopy 入口 0x474580（512B）×2 @0xd2b90d/0xd2b930 / runtime.mapaccess2_faststr(0x417a80) @0xd2b964 / runtime.morestack_noctxt.abi0(0x471de0) @0xd2b995；间接 0 条 |

## 语义（伪源码重建；与 B19 FUNC-0xd1dd20 同构，逐指令核对，E5）
```go
// repo_result.go:21
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd2b8cd LEA RDI,[RSP+0x400] 清零 512B 副本槽 → 0xd2b8ea CALL duffzero(0x4742f8，E5 实测 512B)
                                                   // 0xd2b8f3 CALL config.GetCnf；0xd2b900-0xd2b930 duffcopy 512B ×2（E5 实测入口 0x474580=512B）
    if err != nil {                                // 0xd2b939 TEST RAX,RAX；0xd2b93c JZ
        return 500000 * time.Millisecond           // 0xd2b93e MOV ESI,0x7a120（500000——与 adm_manage 版 500ms 不同，本包缺省 500s）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd2b945 MOV RBX,[RSP+0x2c0]（副本 [RSP+0x200]+0xC0=192 的 map[string]int 字段指针）
                                                   // 0xd2b94d LEA RAX,[0xf8c440]（map[string]int 类型描述符，E5 直读 name=map[string]int）
                                                   // key=scene{[RSP+0x610]/[RSP+0x618] 入参溢出 0xd2b8bd/0xd2b8c5}；0xd2b964 CALL mapaccess2_faststr
    ms := 500000                                   // 0xd2b972 MOV ESI,0x7a120 缺省
    if ok { ms = v }                               // 0xd2b96c MOVZX ESI,BL；0xd2b96f TEST；0xd2b977 CMOVNZ RSI,RDX
    return time.Duration(ms) * time.Millisecond    // 0xd2b97b IMUL RAX,RSI,0xf4240（毫秒→纳秒）
}
```
- 与 B19 已归档的 adm_manage_api_repo.getTimeout（FUNC-0xd1dd20）同构：GetCnf→512B 双副本→偏移 192 的 map[string]int 查 scene→命中 ×1e6 返回 Duration。**差异仅缺省值：本包 0x7a120=500000ms（500s），adm_manage 版 0x1f4=500ms**——逐指令核对一致（52 指令同形）。
- 无日志无错误包装；err 仅分支。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd2b8cd LEA → 0xd2b8ea CALL 0x4742f8（8×64B=512B，E5） |
| GetCnf 调用 | 0xd2b8f3 CALL 0xd17160 |
| 双副本 duffcopy | 0xd2b900+0xd2b90d；0xd2b916+0xd2b930（入口 0x474580=512B，E5） |
| err 分支/缺省 | 0xd2b939 TEST；0xd2b93e `MOV ESI,0x7a120`（500000ms）；0xd2b972 同 |
| map 字段读（偏移 192） | 0xd2b945 `MOV RBX,[RSP+0x2c0]`（0x2c0−0x200=0xC0=192） |
| mapaccess2 + map 类型 | 0xd2b94d `LEA RAX,[0xf8c440]`（E5）；0xd2b964 CALL 0x417a80 |
| 毫秒→纳秒 | 0xd2b97b `IMUL RAX,RSI,0xf4240` |

## 并发面（Go 专项）
- 无锁/goroutine/channel/defer/panic（52 指令逐查）。map 为本次 GetCnf 新分配副本，无共享竞态。

## 未决问题
1. ConfigExtCnfFile 偏移 192 的 map[string]int 字段名归 B14 MOD-001 报告（DWARF @0x16b93f 布局），本报告按偏移引用不重复登记（沿 B19 先例）。

## 证据分级
E1 symtab（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（入边 1 条全 DETERMINED）；E5 ELF 直读（map[string]int 描述符 0xf8c440、duffzero/duffcopy 实测 512B、缺省常量 0x7a120）。
