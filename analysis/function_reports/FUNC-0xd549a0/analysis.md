# FUNC-0xd549a0 — `app/internal/web/repository/api_repo/so_model_tokenize_repo.getDomain`（so_model 域名常量助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain(c gin-core.Context, modelType string) string`（DWARF 原型：void ...getDomain(Context c, string modelType, string ~r0)；Golang info @0x21ca9f8。包内小写未导出助手；两入参均被忽略） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:22（组表 DWARF decl 口径；伪代码头 Golang source 标注 :23，二者相差 1 行＝函数声明行与函数体行两种 DWARF 记法，无实质分歧，已声明） |
| 指令数 | 3（entry 0xd549a0，排他端 0xd549a5，body 5B；asm 头部标签 body_end(excl)=0xd549a4 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd549c0，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（2 个调用方，均包内）：(*repo).GetResult @0xd54c31（0xd54ae0）；(*repo).GetResultTokenize360 @0xd55845（0xd556e0）；包外零入边（小写未导出） |
| 出边 | 0 条（XOR EAX,EAX / XOR EBX,EBX / RET，无任何调用、无栈扩容检查） |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
// repo_result.go:22
func getDomain(c Context, modelType string) string {
    return ""                                   // 0xd549a0 XOR EAX,EAX（ptr=nil）；0xd549a2 XOR EBX,EBX（len=0）；0xd549a4 RET
}
```
- 返回值语义：恒返回空字符串（string 零值 {nil,0}），即 so_model tokenize API 域名取空，由调用方拼接相对路径：GetResult 拼 `/tokenize`（0x10f7085，9B，0xd54c39/0xd54c40），GetResultTokenize360 拼 `/360_tokens`（0x10f937d，11B，0xd5584d/0xd55854）。
- 入参 `c` 与 `modelType` 均被忽略（DWARF 保留形参签名，函数体 ZEXT816(0)；3 条指令无寄存器读入）——modelType 虽传入但不影响域名，与 tokenType 逻辑（调用方内 gpt 前缀/GetModelConfig 分支）无关。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回空串 | 0xd549a0 `XOR EAX,EAX`；0xd549a2 `XOR EBX,EBX`；0xd549a4 `RET` |
| 无栈扩容检查 | 3 条指令内无 LEA R12/CMP R12,[R14+0x10] 前导（3 指令逐查） |
| 调用方拼接（GetResult） | 0xd54ae0：0xd54c36 `MOV RCX,RBX`；0xd54c39 `LEA RDI,[0x10f7085]`；0xd54c40 `MOV ESI,0x9`；0xd54c4a CALL 0x459480 |
| 调用方拼接（GetResultTokenize360） | 0xd556e0：0xd5584a `MOV RCX,RBX`；0xd5584d `LEA RDI,[0x10f937d]`；0xd55854 `MOV ESI,0xb`；0xd55860 CALL 0x459480 |

## 并发面（Go 专项）
- 无。3 条指令纯寄存器清零+返回，无任何内存写、无调用、无同步原语。

## 未决问题
- 无。语义完全确定（常量函数）。

## 证据分级
E1 symtab（函数名与两个调用方名）；E2 asm/伪代码逐坐标（全部 3 条指令）。§12 凭据自查：本函数导出件无线索命中（3 条指令，无数据引用）。
