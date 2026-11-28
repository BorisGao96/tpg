// analysis.md — P06-B13 组 D 语义分析（人工分析，非工具输出）
# FUNC-0xe219c0 — `processSensitiveQuestionNew.func2`（go 跳板）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | func2(void)——newproc 兼容跳板（捕获 {func1 funcval, i int}） |
| 源位 | service_completions.go:3935（DWARF） |
| 指令数 | 23（entry 0xe219c0，body_end(excl) 0xe21a05，body 69B；master 槽位 96B，两口径并存） |
| DB 直呼入边 | 0（newproc 入口） |

## 语义（asm 全量）
```go
func(fn funcval, i int) {          // 捕获 [RDX+8]=func1 闭包值, [RDX+0x10]=i
    fn := captures[0]              // MOV RCX,[RDX+8]; MOV RBX,[RCX]（func1 代码指针）
    ctx := captures[1]             // MOV RAX,[RDX+0x10]（i）
    tailcall func1(ctx, fn)        // MOV RDX,RCX; CALL RBX —— func1(i)
}
```
- 栈检查/扩栈序言 + R14=g 采用 newproc ABI（[R14+0x20] 写 g.sched.sp）。
- 与 0xe24200（AnswerNewForNotStream.func2）69B/23 指令孪生同构。
- 主函数装配点：0xe20367-0xe2038e（funcval{F=0xe219c0, +8=func1 funcval, +0x10=i}→newproc @0xe20160 双臂汇合）。

## 证据分级
E2 asm 全量（23 指令）；E3 DB 边（IND CALL RBX）；E5 与 func1 DWARF 签名一致。
