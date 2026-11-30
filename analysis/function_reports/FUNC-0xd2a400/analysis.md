# FUNC-0xd2a400 — `app/internal/web/repository/api_repo/gpu_usage_api_repo.getDomain`（空域名存根）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain(c gin-core.Context) string`（DWARF 原型：void ...getDomain(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0)——接受 Context 参数；Golang stacktrace: func ...getDomain(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:26（DWARF decl_line=26 与 pclntab pcfile start_line=26 双口径一致，无分歧；pc 行号表 line_at_entry=27 为入口 PC 行号归因细节，非分歧；Ghidra 伪代码头标注 :27 为其自身归因，以 decl/pcfile 双口径 26 为准） |
| 指令数 | 3（entry 0xd2a400，排他端 0xd2a405=组表 end_excl，body 5B；asm 末条 RET@0xd2a404 长 1B 实算收口于 0xd2a405；asm 头部标签 body_end(excl)=0xd2a404 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd2a420（getTimeout），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：GetGpuUsage.func1 FUNC-0xd2ab80 @0xd2ae03（本包内） |
| 出边 | 直呼 0 条、间接 0 条（全函数 3 条指令为 XOR/XOR/RET，无任何 CALL/JMP 出边） |

## 语义（伪源码重建；反汇编+反编译双证一致，E2）
```go
// repo_result.go:27
func getDomain(c Context) string {
    return ""                        // 0xd2a400 XOR EAX,EAX（ptr=nil）；0xd2a402 XOR EBX,EBX（len=0）；0xd2a404 RET
}
```
- 恒返回 Go 零值空串 `""`（{nil,0}）：不读任何全局/参数（c 未消费，寄存器入参未溢出未读取）；无分支。
- DWARF 原型带 gin-core.Context 参数但实现为空串存根——源级签名保留扩展位，二进制事实仅「恒空串」。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回空串 | 0xd2a400 XOR EAX,EAX；0xd2a402 XOR EBX,EBX；0xd2a404 RET |
| 无出边 | 全函数 3 条指令，无 CALL |

## 并发面（Go 专项）
- 无（3 条指令，无锁/goroutine/channel/defer/panic/共享态）。

## 未决问题
1.（非阻塞）getDomain 恒空串导致其调用方（FUNC-0xd2ab80 func1）以空域名拼 URL 的实际效果属调用方语义（该函数本批已另行分析）；本函数不外推。

## 证据分级
E1（无出边可解析）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（1 条 DETERMINED 入边）。
