# FUNC-0xd31e80 — `sse.NewEventStreamReader.func1`（SSE 分词闭包：双换行切事件）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(data []byte, atEOF bool) (advance int, token []byte, err error)`（DWARF 原型：void func1([]uint8 data, bool atEOF, int ~r0, []uint8 ~r1, error ~r2)；bufio.SplitFunc 形态） |
| 源位 | /go/src/app/pkg/r3labs/sse/event.go:40 |
| 指令数 | 74（entry 0xd31e80，排他端 0xd31f78，body 248B；asm 头部 body_end(excl) 0xd31f77=含端口径；pclntab 槽位 256B 含填充） |
| 入边 | 0 条 CALL_DIRECT——以 static funcval 0x19bfcd0（ELF 直读内容=0xd31e80 自证）被存入 scanner.split（FUNC-0xd2f200 @0xd2f30a），由 bufio.(*Scanner).Scan 经接口间接调用 |
| 出边 | 3 条全 CALL_DIRECT：sse.containsDoubleNewline @0xd31ece、runtime.panicSliceAcap @0xd31f40、runtime.morestack_noctxt @0xd31f5a |

## 语义（伪源码重建；分支与返回寄存器逐坐标，E2）
```go
func(data []byte, atEOF bool) (advance int, token []byte, err error) {
    if atEOF && len(data) == 0 {          // 0xd31ea0 TEST DIL；0xd31ea5 TEST RBX；双真 →
        return 0, nil, nil                // 0xd31eaa-0xd31ebe：全零返回（Scan 终止）
    }
    i, nlen := containsDoubleNewline(data)            // 0xd31ece CALL FUNC-0xd2f3a0
    if i >= 0 {                                        // 0xd31ed3 TEST RAX；0xd31ed6 JL → EOF 分支
        // 越界守卫：i>cap(data) → panicSliceAcap（不可达防御）@0xd31ee0 CMP RAX,RDX；JA 0xd31f3d→0xd31f40
        return i + nlen, data[:i], nil    // 0xd31ee5 LEA R9,[RAX+RBX](advance)；token={ptr=data.ptr@[RSP+0x28], len=i(RCX), cap=cap(data)(RDI)}；err=nil(XOR ESI/R8D) @0xd31ef9-0xd31f01
    }
    if atEOF {                                         // 0xd31f02 MOVZX DL,[RSP+0x40]；0xd31f07 TEST；0xd31f09 JZ
        return len(data), data, nil       // 0xd31f0b-0xd31f27：advance=len(data)(RAX/RCX)，token=整个 data（len=cap 保留），err=nil
    }
    return 0, nil, nil                    // 0xd31f28-0xd31f3c：数据不足，等更多输入
}
```

## 协议语义（SSE wire 格式）
本闭包是 SSE 客户端流的**事件分词器**（scanner.split）：以 `containsDoubleNewline`（FUNC-0xd2f3a0）给出的最早双换行序列为界，`token = data[:i]` 即**一个完整 SSE 事件文本**（其中每行为 `data:`/`id:`/`event:`/`retry:`/注释行，由 (*Client).processEvent 再做字段拆分），`advance = i + nlen` 跳过终结符（\r\r/\n\n 2 字节、\r\n\n/\n\r\n 3 字节、\r\n\r\n 4 字节）。三段控制流精确对应 bufio.SplitFunc 契约：EOF+空→终止；找到边界→切事件；EOF 无边界→剩余字节整体作为最后一个 token；否则请求更多数据。该结构与 r3labs 上游 NewEventStreamReader 内联 split 函数同形（E4 存证）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| atEOF/len(data) 双守卫 | 0xd31ea0 `TEST DIL,DIL`；0xd31ea5 `TEST RBX,RBX` |
| containsDoubleNewline 调用 | 0xd31ece `CALL 0xd2f3a0` |
| advance = i+nlen | 0xd31ee5 `LEA R9,[RAX+RBX*0x1]` |
| token 切片寄存器组 | 0xd31ee9 `MOV RBX,[RSP+0x28]`（ptr）/0xd31eee `MOV RCX,RAX`（len=i）/0xd31ef1 `MOV RDI,RDX`（cap） |
| EOF 尾包 | 0xd31f0b-0xd31f18（RAX=RBX=[RSP+0x30]=len，RCX=RAX，RDI=[RSP+0x38]=cap） |
| panicSliceAcap 守卫 | 0xd31ee0-0xd31ee3；0xd31f3d-0xd31f40 |

## 并发面
闭包无捕获变量（funcval 0x19bfcd0 为 8B 静态对象，ELF 直读仅含代码指针 0xd31e80，无捕获上下文）→ 可重入纯函数；其唯一状态载体是 Scan 传入的 scanner.buf。无 P10 候选。

## 未决项
无。
