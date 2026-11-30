# FUNC-0xd44660 — `search_result_repo.getDomain`（恒返空串访问器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain() string`（DWARF 原型：void getDomain(string ~r0)——Ghidra 把返回 string 误读为入参；Golang stacktrace: func getDomain() ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:48（DWARF decl_line 48 与 pcfile 一致） |
| 指令数 | 3（entry 0xd44660，排他端 0xd44665，body 5B=0x5；asm 头部标签 body_end(excl)=0xd44664 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd44680，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED：FUNC-0xd448c0（同包 (*repo).GetResult，坐标 0xd449a9） |
| 出边 | 直呼 0 条；无间接 CALL（仅 XOR/XOR/RET） |

## 语义（伪源码重建；反汇编+反编译双证一致，E2/E5）
```go
// repo_result.go:48
func getDomain() string {
    return ""                    // 0xd44660 XOR EAX,EAX（ptr=nil）；0xd44662 XOR EBX,EBX（len=0）；0xd44664 RET
}
```
- Go string 返回两寄存器 {ptr=RAX, len=RBX}，双双清零=空串常量 `""`；无任何内存/全局访问。
- 与 so_model_repo.getDomain（FUNC-0xd4f380，151 指令，读 DependencyAdrIdc/ModelProxyAdrIdc 三层回退）同名但语义完全不同——本函数是 search_result_repo 的占位实现（源码级恒返空串），GetResult 仍会以 domain="" 拼接 URL（0xd449a9 调用点，见 FUNC-0xd448c0 报告）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 空串返回 | 0xd44660 XOR EAX,EAX；0xd44662 XOR EBX,EBX；0xd44664 RET |
| 唯一调用点 | DB 边 @0xd449a9（FUNC-0xd448c0） |

## 并发面（Go 专项）
无（纯常量返回，3 条指令逐查）。

## 未决问题
1. 源码为何恒返空串（feature 未接/迁移残留）无法从二进制判定，不做推断；对 GetResult 而言生成形如 "/apis/qss/...?..."（域名为空）的请求 URL，其部署语义属 P08/P10 验证范围。

## 证据分级
E1 symtab（函数名/包）；E2 asm 逐坐标 + 伪代码一致；E3 DB 入边 1 条 DETERMINED。
