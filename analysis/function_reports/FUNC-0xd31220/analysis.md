# FUNC-0xd31220 — `sse.(*Server).getStream.func1`（getStream 的 defer 包装器：读解锁）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 编译器为 `defer s.mu.RUnlock()` 生成（DWARF：closure） |
| 源位 | server.go:147（DWARF，defer 语句行） |
| 指令数 | 21（entry 0xd31220，排他端 0xd31263=末条 0xd31261 JMP rel8 +2B，body 67B；pclntab 槽位 96B） |
| 入边 | 冻结 DB 入边=0（预期：仅经 defer funcval 间接调用，见 getStream 0xd31170 `LEA RDX,[0xd31220]`） |
| 出边 | 直呼 2 目标：sync.(*RWMutex).RUnlock@0x4801c0（0xd31240，符号表直证）、runtime.morestack.abi0@0x471d40（0xd3124b） |

## 语义（伪源码重建；E2）
```go
func getStream.func1(ctx *struct{ fn funcval; mu *sync.RWMutex }) {
    // panic.argp 帧调整（0xd3122e-0xd3125d，同组标准模式）
    mu := ctx.mu          // 捕获 @ctx+0x8（0xd31237）
    mu.RUnlock()          // 0xd31240 CALL sync.(*RWMutex).RUnlock
}
```
- 与三个 Unlock 包装器的差异仅在目标符号：RUnlock@0x4801c0 vs Unlock@0x4803e0——读锁/写锁释放配对直证。

## 协议语义
getStream 的读锁释放尾件。

## 并发面
标准 defer 包装器模式，无新增并发面。

## 未决项
无
