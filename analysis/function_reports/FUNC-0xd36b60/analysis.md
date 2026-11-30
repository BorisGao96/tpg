# FUNC-0xd36b60 — `(*repo).GetResult.func1.1`（[DONE] 分支 replySig 信号闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func()`（无参闭包；Ghidra 伪代码无 DWARF 原型头，形态由 func1 调用点 funcval 构造终证） |
| 源位 | repo_result.go:249（funcs_full.tsv DWARF decl_line；对应 func1 正常 message 发送后分支 `once.Do(...)`） |
| 指令数 | 13（entry 0xd36b60，排他端 0xd36b89=末条 JMP(5B) 推导，body 41B；asm 头部标签 0xd36b88 含端口径偏小 1（P06-CAL）；pclntab 槽位 64B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；经 funcval 引用：GetResult.func1 @0xd36afa（`LEA RCX,[0xd36b60]` 装配闭包 {[code], replySig} @[RSP+0xe8]）→ sync.(*Once).doSlow @0xd36b2c（0x47f080） |
| 出边 | CALL_DIRECT 2：0x40a4e0=runtime.chansend1 @0xd36b77、0x471d40=runtime.morestack.abi0 @0xd36b82 |

## 语义（伪源码重建；asm 直接读证，E2）
```go
func() {                       // 闭包捕获（func1 @0xd36afa-0xd36b09 构造）：+0x00 code=0xd36b60、+0x08 replySig chan struct{}
    replySig <- struct{}{}     // RAX=[RDX+0x8]（捕获 chan）@0xd36b6e；RBX=&[RSP+0x10]（零尺寸元素占位地址）@0xd36b72
}                              // chansend1(chan, elem) @0xd36b77
```
- 入口栈守卫 `CMP RSP,[R14+0x10]`/`JBE 0xd36b82` → morestack.abi0 后 JMP 重入（Go ABIInternal）。
- 与 func1.2（FUNC-0xd36ba0）/func1.3（FUNC-0xd36b60）逐指令同构（仅地址差），为 func1 内三个独立 `once.Do(func(){replySig<-struct{}{}})` 字面量的编译产物。

## 协议语义（SSE 流终态信号）
"[DONE]" 哨兵事件到达时的完成信号：经共享 sync.Once（GetResult once:123 构造）保证 replySig 在整个流生命周期至多发送一次 struct{}{}；接收方为上游接口消费者协程（出本组范围）。若 once 已被 func1.2/func1.3 消耗，本分支不执行发送，仅留 func1 的 "request openai err first done" 错误日志路径。

## 闭包谱系
父：GetResult.func1（:189）；decl :249；捕获 replySig（1 字）。归属包 openai_model_repo，decl_file=repo_result.go，无分叉。

## 并发面
chansend1 为唯一同步原语；闭包捕获的 chan 值在构造期拷贝；执行 goroutine 与 func1 相同（select 循环同步调用链）。无未同步共享写（发送本身原子），不作 P10。

## 未决项
无。
