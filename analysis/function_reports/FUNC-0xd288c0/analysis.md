# FUNC-0xd288c0 — `freq_limit_info_repo.(*repo).getDomain`（管理域缺省查询助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) getDomain(c gin-core.Context, scene string) string`（DWARF 原型：void ...getDomain(repo * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string scene, string ~r0)；Golang method in type {@0x00fdf9c0 *freq_limit_info_repo.repo}；包内小写未导出方法） |
| 源位 | /go/src/app/internal/web/repository/api_repo/freq_limit_info_repo/repo_result.go:36 |
| 指令数 | 42（entry 0xd288c0，排他端 0xd28985，body 197B=0xC5；asm 头部标签 body_end(excl)=0xd28984 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=224（=0xE0，pclntab 槽位口径 entry..next entry 0xd289a0，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（均本包）：(*repo).GetFreqInfo @0xd28aed、(*repo).GetRandomRejectLibrary @0xd297ed（包外无入边——小写未导出） |
| 出边 | 直呼 5 条：duffzero 入口 0x4742f8（512B）@0xd288ef / config.GetCnf(0xd17160) @0xd288f8 / duffcopy 入口 0x474580（512B）@0xd28912、@0xd28935 / runtime.morestack_noctxt.abi0(0x471de0) @0xd28978；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读，E5）
```go
// repo_result.go:36
func (r *repo) getDomain(c Context, scene string) string {
    cfgContent, err := config.GetCnf()             // 0xd288dd LEA RDI,[RSP+0x400] 清零 512B 副本槽 → 0xd288ef CALL duffzero(0x4742f8)
                                                   // 0xd288f8 CALL config.GetCnf → 0xd288fd+0xd28912 duffcopy 512B（结果区→[RSP+0x400]）
                                                   // 0xd2891b+0xd28935 duffcopy 512B（[RSP+0x400]→[RSP+0x200]，第二副本）
    adminApi := cfgContent.<string field@496>      // err==0x28940 TEST RAX,RAX；JNZ 缺省 → 偏移 0x3f8−0x200=0x1F8=504 处 len（[RSP+0x3f8]）；0x3f0−0x200=0x1F0=496 处 ptr（[RSP+0x3f0]）
    if err == nil && adminApi != "" {              // 0xd2894d TEST RBX,RBX（len）；JNZ 0xd28967 取值返回
        return adminApi                            // 0xd28967 MOV RAX,[RSP+0x3f0]（返回 string{ptr,len}，RAX/RBX）
    }
    return "http://127.0.0.1:8448"                 // 0xd28952 LEA RAX,[0x11050d1]；0xd28959 MOV EBX,0x15（21 字节，ELF 直读 'http://127.0.0.1:8448'，E5）
}
```
- 语义：读 ext 配置 ConfigExtCnfFile 偏移 496（0x1F0/0x1F8 = string ptr/len）的管理 API 域字段（Ghidra 局部名 `adminApi`），非空且 GetCnf 无错时返回之；否则返回缺省回环域 `http://127.0.0.1:8448`（21B 静态字面量 @0x11050d1，ELF 直读核对）。
- 形参 `r`/`c`/`scene` 在函数体内均未使用（DWARF 原型保留三参；asm 中 RBX/RCX/RDI/RSI 未消费——0xd288c0 起直接进入 GetCnf 流程）；getDomain 是「配置域名解析」助手，与 scene 无关。
- 缺省字面量属内网回环地址+端口，按 AGENTS §12 属内部配置信息，非凭据；原样记录于坐标级（值已在本报告列出，源文件内不再重复）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 512B 副本槽清零 | 0xd288dd `LEA RDI,[RSP+0x400]` → 0xd288ef CALL 0x4742f8（duffzero 512B，E5） |
| GetCnf 调用 | 0xd288f8 CALL 0xd17160 |
| duffcopy 512B ×2 | 0xd288fd+0xd28912；0xd2891b+0xd28935 |
| err 分支 | 0xd28940 `TEST RAX,RAX`；0xd28943 `JNZ 0xd28952`（出错走缺省） |
| adminApi len 检查 | 0xd28945 `MOV RBX,[RSP+0x3f8]`（偏移 0x1F8=504）；0xd2894d `TEST RBX,RBX`；0xd28950 `JNZ 0xd28967` |
| 取值返回 | 0xd28967 `MOV RAX,[RSP+0x3f0]`（ptr，偏移 0x1F0=496；RBX=len 已在寄存器） |
| 缺省字面量 | 0xd28952 `LEA RAX,[0x11050d1]`；0xd28959 `MOV EBX,0x15`（E5：0x11050d1 直读 21B 'http://127.0.0.1:8448'） |
| 栈扩容检查 | 0xd288c0-0xd288cc 前导；0xd28978-0xd28980 慢路径 |

## 并发面（Go 专项）
- 无。无锁/原子/goroutine/channel/defer/panic（42 指令逐查，仅 morestack）；所读结构为本次 GetCnf 新分配副本，无共享状态。

## 未决问题
1. ConfigExtCnfFile 偏移 496 的 string 字段名（同前：字段级布局归 B14 MOD-001；Ghidra 局部名 `adminApi`）。
2. 缺省域 127.0.0.1:8448 的部署语义（生产/测试环境区分）待 P10 隔离动态验证对照。

## 证据分级
E1 symtab/DWARF（方法归属、参数原型）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 全 DETERMINED）；E5 ELF 数据直读（缺省字面量 21B、duffzero/duffcopy 实测）。
