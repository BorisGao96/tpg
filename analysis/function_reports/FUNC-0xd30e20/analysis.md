# FUNC-0xd30e20 — `sse.(*Server).RemoveStream.func1`（RemoveStream 的 defer 包装器：解锁 muStreams）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 编译器为 `defer s.mu.Unlock()` 生成（DWARF：closure） |
| 源位 | server.go:97（DWARF，defer 语句行） |
| 指令数 | 21（entry 0xd30e20，排他端 0xd30e63=末条 0xd30e61 JMP rel8 +2B，body 67B；pclntab 槽位 96B） |
| 入边 | 冻结 DB 入边=0（预期：仅经 defer funcval 间接调用，见 RemoveStream 0xd30d2b `LEA RCX,[0xd30e20]`） |
| 出边 | 直呼 2 目标：sync.(*RWMutex).Unlock@0x4803e0（0xd30e40）、runtime.morestack.abi0@0x471d40（0xd30e4b） |

## 语义（伪源码重建；E2）
```go
func RemoveStream.func1(ctx *struct{ fn funcval; mu *sync.RWMutex }) {
    // panic.argp 帧调整（0xd30e2e-0xd30e5d，同组标准模式）
    mu := ctx.mu          // 捕获 @ctx+0x8（0xd30e37）
    mu.Unlock()           // 0xd30e40
}
```

## 协议语义
RemoveStream 的锁释放尾件。

## 并发面
标准 defer 包装器模式，无新增并发面。

## 未决项
无
