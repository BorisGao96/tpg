# FUNC-0xd314c0 — `sse.(*Stream).close`（一次性关闭：sync.Once 保护 quit）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (str *Stream) close()`（DWARF 原型：void close(Stream * str)；RTTI 方法表 @*sse.Stream） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:91 |
| 指令数 | 23（entry 0xd314c0，排他端 0xd31513，body 83B；asm 头部 body_end(excl) 0xd31512=含端口径；pclntab 槽位 96B 含填充） |
| 入边 | 2：(*Server).Close @0xd30760、(*Server).RemoveStream @0xd30ce0（DB CALL_DIRECT） |
| 出边 | 2 条全 CALL_DIRECT：sync.(*Once).doSlow @0xd314f7、runtime.morestack_noctxt @0xd31507 |

## 语义（伪源码重建；Once 内联快路径，E2；sync.Once 布局 symtab 佐证，E5）
```go
func (str *Stream) close() {
    str.quitOnce.Do(func() {      // FUNC-0xd31520（stream.go:92，close.func1）
        close(str.quit)
    })
    // 编译器内联 Do 快路径：
    // 0xd314ce TEST byte [RAX],AL —— str nil 检查（解引用防护）
    // 0xd314e7 MOV ECX,[str+0x20] —— quitOnce.done（sync.Once @str+0x20，DWARF 证实；done 为首字段 uint32）
    // 0xd314ec TEST ECX,ECX；JNZ 0xd314fc —— done!=0 已执行过，直接返回
    // 0xd314ee LEA RAX,[str+0x20]（o）；0xd314f2 LEA RBX,[RSP+0x10]（栈上 funcval{F=close.func1, 捕获 str}）
    // 0xd314f7 CALL sync.(*Once).doSlow（symtab 2510）
}
```

## 协议语义
Stream 的**幂等关闭闸**：Server.Close（服务下线全量关）与 Server.RemoveStream（按 ID 单关）都会进入本方法；sync.Once 保证多次 close 只 close(str.quit) 一次——重复 close channel 会 panic，Once 是唯一防线。quit 被 close 后，泵主循环（run.func1）的 select `<-str.quit` case 激活，执行订阅者清理并退出 goroutine（见 FUNC-0xd317a0 quit case）。close.func1 捕获 str（context+0x8），闭包经 doSlow 的函数指针调用（因此 close.func1 无 CALL_DIRECT 入边）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| quitOnce.done 快路径 | 0xd2f... 0xd314e7 `MOV ECX,[RAX+0x20]`；0xd314ea TEST；0xd314ec JNZ |
| Once 对象与 funcval | 0xd314ee `ADD RAX,0x20`；0xd314d6 `LEA RCX,[0xd31520]`（F=close.func1）；0xd314e2 `[RSP+0x18]=str`（捕获） |
| doSlow | 0xd314f7 `CALL 0x47f080`（symtab 2510 sync.(*Once).doSlow） |
| nil 防护 | 0xd314ce `TEST byte ptr [RAX],AL` |

## 并发面
sync.Once（0xd314e7 快路径读 done 为原子语义由 Once 契约保证，慢路径 doSlow 内部有锁）使多 goroutine 并发 close 安全：Server.Close/RemoveStream 可能来自不同 HTTP handler goroutine。close(str.quit) 发生于 doSlow 的持锁回调内；与泵 goroutine 的 select 接收构成标准 close-通知模式，内存次序由 channel 语义保证。无 P10 候选。

## 未决项
无。
