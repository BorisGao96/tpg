# FUNC-0xe438c0 — `app/internal/web/repository/api_repo/location_info_repo.getDomain`（恒空串助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain() string`（DWARF 原型：string ~r0；包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/location_info_repo/repo_result.go:23（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 3（entry 0xe438c0，排他端 0xe438c5，body 5B；asm 头部标签 body_end(excl)=0xe438c4 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 32B（function_master.function_size 口径），含对齐填充 27B） |
| 入边 | DB 冻结调用图 1 条 DETERMINED：location_info_repo.(*repo).GetResult @0xe43a67（小写未导出，包外零入边） |
| 出边 | 0 条（3 指令逐条核对：无 CALL、无栈检查） |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
// repo_result.go:23
func getDomain() string {
    return ""          // 0xe438c0 XOR EAX,EAX；0xe438c2 XOR EBX,EBX；0xe438c4 RET
}
```
- 与 FUNC-0xd40ac0（openai_tokenize 同名助手）逐指令同构：恒返回零值 string。语义效果：GetResult 的 URL 恒为**无 host 的路径形态** `"/ipquery/?source=default&ip=<esc>"`（域名为空参与 concatstring4，无 fallback 分支——与 openai_tokenize 有 fallback 不同，逐项差异核对）。
- P07 重建按原样恢复恒空函数；勿与 openai_tokenize 版"合并优化"（两者分属不同包、无 fallback 语义差异）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 恒空返回 | 0xe438c0 `XOR EAX,EAX`；0xe438c2 `XOR EBX,EBX`；0xe438c4 RET |

## 并发面（Go 专项）
- 无（纯函数）。

## 未决问题
1. 无 host URL 的实际可达性（beego httplib 对相对 URL 的行为）留 FUNC-0xe43a00 报告与 P10 材料统一登记。

## 证据分级
E1 DWARF（repo_result.go:23）；E2 asm/伪代码逐坐标（3 指令全量）；E3 DB 入边 1 条 DETERMINED。
