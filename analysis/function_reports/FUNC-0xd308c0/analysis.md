# FUNC-0xd308c0 — `sse.(*Server).Close.func1`（Close 的 defer 包装器：解锁 muStreams）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (mu *sync.RWMutex) 解锁包装器`（DWARF：closure，func(.context, ???)；编译器为 `defer s.mu.Unlock()` 生成） |
| 源位 | server.go:69（DWARF，即 `defer s.mu.Unlock()` 语句行） |
| 指令数 | 21（entry 0xd308c0，排他端 0xd30903=末条 0xd30901 JMP rel8 +2B，body 67B；pclntab 槽位 96B 含对齐填充） |
| 入边 | 冻结 DB 入边=0（预期：仅经 defer funcval 间接调用，见 Close 0xd307ab `LEA RCX,[0xd308c0]` 装配） |
| 出边 | 直呼 2 个目标：sync.(*RWMutex).Unlock@0x4803e0（0xd308e0）、runtime.morestack.abi0@0x471d40（0xd308eb）；无间接出边 |

## 语义（伪源码重建；asm+Ghidra 伪代码一致，E2）
```go
// 编译器生成的 defer 包装器（等价于）：
func Close.func1(ctx *struct{ fn funcval; mu *sync.RWMutex }) {
    // panic.argp 帧调整：g._panic != nil && _panic.argp == &frame → _panic.argp = fp+frameSize
    //   （0xd308ce MOV R12,[R14+0x20]=g._panic；TEST/JNZ 0xd308d5；0xd308f7 CMP [R12],R13；0xd308fd MOV [R12],RSP；
    //    Ghidra 伪代码直证 panic.argp 比较/改写）
    mu := ctx.mu                    // 捕获变量 @ctx+0x8（0xd308d7 MOV RAX,[RDX+0x8]）
    mu.Unlock()                     // 0xd308e0 CALL sync.(*RWMutex).Unlock
}
```

## 协议语义
Close 的锁释放尾件：Close 主体完成后（含 panic 展开）恢复 muStreams 可用性；保证 Close 的遍历-关闭-删除临界区完整。

## 并发面
- 本体无锁创建/goroutine；仅执行 Unlock。panic.argp 调整为 Go defer 包装器标准模式（所有同组包装器一致），非业务语义。

## 未决项
无
