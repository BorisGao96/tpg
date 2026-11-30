# FUNC-0xe42160 — `app/internal/web/repository/api_repo/browser_result_repo.getDomain`（空域名存根）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain(c gin-core.Context) string`（DWARF 原型：void ...getDomain(gin-core.Context c, string ~r0)；Golang stacktrace: func ...getDomain(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:39（DWARF decl 行 39 与 pcfile 一致；pcfile 记录 line_at_entry=40/start_line=39 为 pc 内行号细节，decl 与组表行号一致，无分歧） |
| 指令数 | 3（entry 0xe42160，排他端 0xe42165=组表 end_excl，body 5B；asm 末条 RET@0xe42164 长 1B 实算收口于 0xe42165；asm 头部标签 body_end(excl)=0xe42164 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xe42180（GetResult），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED：GetResult FUNC-0xe42180 @0xe421e7、trimHtml FUNC-0xe42b60 @0xe42c2e（本包内） |
| 出边 | 直呼 0 条、间接 0 条（3 条指令 XOR/XOR/RET） |

## 语义（伪源码重建；反汇编+反编译双证一致，E2）
```go
// repo_result.go:39
func getDomain(c Context) string {
    return ""                        // 0xe42160 XOR EAX,EAX；0xe42162 XOR EBX,EBX；0xe42164 RET
}
```
- 恒返回零值空串；Context 参数未消费。与 gpu_usage_api_repo.getDomain（FUNC-0xd2a400）同构（各自独立登记）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回空串 | 0xe42160/0xe42162/0xe42164（XOR/XOR/RET） |

## 并发面（Go 专项）
- 无（3 条指令）。

## 未决问题
1.（非阻塞）调用方以空域名拼 URL 的效果属调用方语义（GetResult/trimHtml 各自报告中登记）。

## 证据分级
E1（无出边）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（2 条 DETERMINED 入边）。
