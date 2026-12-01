# FUNC-0xd40ae0 — `app/internal/web/repository/api_repo/openai_tokenize_repo.getTimeout`（场景超时查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型；包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/openai_tokenize_repo/repo_result.go:35（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 52（entry 0xd40ae0，排他端 0xd40be9，body 265B；asm 头部标签 body_end(excl)=0xd40be8 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 288B（function_master.function_size 口径），含对齐填充 23B） |
| 槽位口径 | function_master.function_size=288（pclntab 槽位 entry..next entry 0xd40c00，含对齐填充 22B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：openai_tokenize_repo.(*repo).GetResult @0xd410b5（小写未导出，包外零入边） |
| 出边 | 直呼 6 条：duffzero 入口 0x4742f8（512B）@0xd40b2a / config.GetCnf(0xd17160) @0xd40b33 / duffcopy 入口 0x474580（512B）×2 @0xd40b4d/0xd40b70 / runtime.mapaccess2_faststr(0x417a80) @0xd40ba4 / runtime.morestack_noctxt.abi0(0x471de0) @0xd40bd5；间接 0 条 |

## 语义（伪源码重建；与 B19 FUNC-0xd1dd20 同构，逐指令核对，E5）
```go
// repo_result.go:35
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                    // 0xd40b0d LEA RDI,[RSP+0x400] → 0xd40b2a CALL duffzero(512B，E5)；0xd40b33 CALL GetCnf；0xd40b3c-0xd40b70 duffcopy 512B ×2（E5）
    if err != nil {                                // 0xd40b79 TEST RAX,RAX
        return 500 * time.Millisecond              // 0xd40b7e MOV ESI,0x1f4（500ms——与 adm_manage 版同缺省）
    }
    v, ok := cfg.<field@192>[scene]                // 0xd40b85 MOV RBX,[RSP+0x2c0]（副本 [RSP+0x200]+0xC0=192）；0xd40b8d LEA RAX,[0xf8c440]（map[string]int，E5）；0xd40ba4 CALL mapaccess2_faststr
    ms := 500                                      // 0xd40bb2 MOV ESI,0x1f4
    if ok { ms = v }                               // 0xd40bac MOVZX；0xd40baf TEST；0xd40bb7 CMOVNZ
    return time.Duration(ms) * time.Millisecond    // 0xd40bbb IMUL RAX,RSI,0xf4240
}
```
- 与 B19 adm_manage 版 / 本批 llm_model 版三方同构（52 指令同形）：唯一差异为缺省值——本版 0x1f4=500ms（与 adm_manage 相同、与 llm_model 500000 不同）。逐指令独立核对。
- 调用方传入 scene="openai_tokenize"（15B @0x10fd419，E5，见 FUNC-0xd40c00）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd40b0d LEA → 0xd40b2a CALL 0x4742f8（E5 512B） |
| GetCnf 调用 | 0xd40b33 CALL 0xd17160 |
| 双副本 duffcopy | 0xd40b3c+0xd40b4d；0xd40b58+0xd40b70（E5 512B） |
| err 分支/缺省 | 0xd40b79 TEST；0xd40b7e/0xd40bb2 `MOV ESI,0x1f4` |
| map 字段读（偏移 192） | 0xd40b85 `MOV RBX,[RSP+0x2c0]` |
| mapaccess2 + map 类型 | 0xd40b8d `LEA RAX,[0xf8c440]`（E5）；0xd40ba4 CALL |
| 毫秒→纳秒 | 0xd40bbb `IMUL RAX,RSI,0xf4240` |

## 并发面（Go 专项）
- 无锁/goroutine/channel/defer/panic（52 指令逐查）；map 为本次调用新分配副本。

## 未决问题
1. ConfigExtCnfFile 偏移 192 字段名归 B14 MOD-001 报告（沿 B19 先例按偏移引用）。

## 证据分级
E1 symtab；E2 asm/伪代码逐坐标；E3 DB 入边 1 条 DETERMINED；E5 ELF 直读（map 描述符 0xf8c440、duff 实测 512B、缺省 0x1f4）。
