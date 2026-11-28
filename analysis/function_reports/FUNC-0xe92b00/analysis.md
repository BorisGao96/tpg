// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# ProcessWebSearch（WebSearch 路由包装器·闭包工厂）

## 身份
| 项 | 值 |
|---|---|
| 源位 | middle_process_web_search.go:53 |
| 指令数 | 26（entry 0xe92b00，body 排他端 0xe92b62=末条 `JMP` 2B，body 98B；master 槽位 128B，两口径并存） |
| 下游 | runtime.newobject 0x412380；funcval 槽 func1=0xe92b80（LEA RCX,[0xe92b80] @0xe92b1f，写 [RAX]）；gcWriteBarrier1 0x473ca0；morestack_noctxt 0x471de0 |
| 调用方 | 无 DB CALL 入边——路由注册期取值（返回值作为 core.HandlerFunc 存入路由表） |

## 语义（伪源码 E2）
```go
func (m *middleware) ProcessWebSearch() core.HandlerFunc {
    fv := new(struct{ fn uintptr; m *middleware })   // Ghidra struct___F_uintptr__X0__middleware_middleware__
    fv.fn = 0xe92b80; fv.m = m
    return core.HandlerFunc(fv)                      // race 桩：CMP [0x22995e0]/JNZ→gcWriteBarrier1（0xe92b39 分支）
}
```
26 指令与 B6/B8 FreqLimit wrapper 族（26 指令同构基线，见 FUNC-0xe51420）及 ProcessWebSearchAndRetrieval（0xe9d0c0）、C 组 ProcessRetrieval（0xe8eba0）逐指令同构，仅 funcval 类型 VA 与 func1 目标不同。

## 证据
E2 asm 26 指令全坐标；E3 DB 无 CALL 入边（返回值经路由表间接调用）；置信 A。
