# FUNC-0xd1e5a0 — `app/internal/web/repository/api_repo/adm_manage_api_repo.getDomain`（上游域名查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain() string`（DWARF 原型：void ...getDomain(string ~r0)；Golang stacktrace: func ...getDomain() ???。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:116（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 42（entry 0xd1e5a0，排他端 0xd1e665，body 197B=0xC5；asm 头部标签 body_end(excl)=0xd1e664 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=224（=0xE0，pclntab 槽位口径 entry..next entry 0xd1e680，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 7 条全 DETERMINED（7 个去重调用方，1 个包 = 本包 adm_manage_api_repo）：GetKeyInfo @0xd1eac0、PreReportUse @0xd1f8b9、ReportUse @0xd20480、GetPromptTemplate @0xd21055、GetModelConfig @0xd22b20、GetModelRoute @0xd23f20、ReportAgentBehavior @0xd24f44（包外无入边——小写未导出） |
| 出边 | 直呼 5 条：duffzero 入口 0x4742f8（512B）@0xd1e5cf / config.GetCnf(0xd17160) @0xd1e5d8 / duffcopy 入口 0x474580（512B）@0xd1e5f2、@0xd1e615 / runtime.morestack_noctxt.abi0(0x471de0) @0xd1e658；间接 0 条。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:116
func getDomain() string {
    cfg, err := config.GetCnf()                    // 0xd1e5bd LEA RDI,[RSP+0x400] → 0xd1e5cf CALL duffzero(0x4742f8) 清 512B 副本槽
                                                   // 0xd1e5d8 CALL config.GetCnf；0xd1e5dd+0xd1e5f2 duffcopy 512B 结果区→[RSP+0x400]
                                                   // 0xd1e5fb+0xd1e615 duffcopy 512B [RSP+0x400]→[RSP+0x200]（与上文同构，第二副本）
    if err == nil {                                // 0xd1e620 TEST RAX,RAX；0xd1e623 JNZ→缺省
        if cfg.<field@496>.len != 0 {              // 0xd1e625 MOV RBX,[RSP+0x3f8]（0x3f8−0x200=0x1F8=504：字段@496 的 string len）
                                                   // 0xd1e62d TEST RBX,RBX；0xd1e630 JNZ→取值
            return cfg.<field@496>                 // 0xd1e647 MOV RAX,[RSP+0x3f0]（0x3F0−0x200=0x1F0=496：string ptr）
        }
    }
    return "http://127.0.0.1:8448"                 // 0xd1e632 LEA RAX,[0x11050d1]；0xd1e639 MOV EBX,0x15（21B）
}                                                  // ELF 直读 0x11050d1 21B = "http://127.0.0.1:8448"（E5）
```
- 返回语义：ext 配置（config.GetCnf）中偏移 496（0x1F0）的 string 字段（adminApi 类域名字段）；GetCnf 出错或字段为空串时返回内建缺省 `http://127.0.0.1:8448`。七个仓库方法都以本函数结果为 HTTP 上游基址。
- 与 getTimeout（FUNC-0xd1dd20）同构的「GetCnf+双 duffcopy 512B 副本」前奏（单函数内同构，不作跨函数概括）；差异仅在后续字段偏移与返回类型。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetCnf 调用与副本 | 0xd1e5d8 CALL 0xd17160；duffcopy 512B ×2 @0xd1e5f2/0xd1e615（入口 0x474580 实测 512B，E5） |
| err 检查 | 0xd1e620 `TEST RAX,RAX`；0xd1e623 `JNZ 0xd1e632` |
| 字段@496 len 检查 | 0xd1e625 `MOV RBX,[RSP+0x3f8]`；0xd1e62d `TEST RBX,RBX`；0xd1e630 `JNZ 0xd1e647` |
| 字段@496 ptr 返回 | 0xd1e647 `MOV RAX,[RSP+0x3f0]` |
| 缺省串（E5 直读） | 0xd1e632 `LEA RAX,[0x11050d1]`；0xd1e639 `MOV EBX,0x15`；ELF off=0xD0D0D1 21B="http://127.0.0.1:8448" |
| 栈扩容 | 0xd1e5a0-0xd1e5ac；0xd1e658 CALL 0x471de0 + 0xd1e660 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、无 goroutine/channel/defer/panic 构造（42 指令逐查）。所读结构为本次 GetCfn 新分配副本，无共享。

## 未决问题
1. ConfigExtCnfFile 偏移 496 的 string 字段名（归 B14 MOD-001 DWARF 布局报告）。

## 证据分级
E1 symtab；E2 asm/伪代码逐坐标；E3 DB 调用边（7 全 DETERMINED）；E5 ELF 数据直读（缺省串 0x11050d1、duff 字节流实测）。
