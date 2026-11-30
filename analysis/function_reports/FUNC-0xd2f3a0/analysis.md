# FUNC-0xd2f3a0 — `sse.containsDoubleNewline`（SSE 事件终止符定位）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func containsDoubleNewline(data []byte) (int, int)`（DWARF 原型：void containsDoubleNewline([]uint8 data, int ~r0, int ~r1)） |
| 源位 | /go/src/app/pkg/r3labs/sse/event.go:67 |
| 指令数 | 124（entry 0xd2f3a0，排他端 0xd2f58a，body 490B；asm 头部 body_end(excl) 0xd2f589=含端口径；pclntab 槽位 512B 含填充） |
| 入边 | 1：NewEventStreamReader.func1 @0xd31e80（分词闭包内调用，0xd31ece） |
| 出边 | 6 条全 CALL_DIRECT：bytes.Index ×5（0xd2f3d8/0xd2f408/0xd2f440/0xd2f475/0xd2f4a6）、runtime.morestack_noctxt（0xd2f571） |

## 语义（伪源码重建；分隔符全部为栈上立即数构造，逐坐标钉扎，E2）
```go
func containsDoubleNewline(data []byte) (int, int) {
    crcr     := bytes.Index(data, []byte("\r\r"))     // word imm 0x0d0d @0xd2f3c4 [RSP+0x34], len=2 @0xd2f3d0；Index @0xd2f3d8
    lflf     := bytes.Index(data, []byte("\n\n"))     // word imm 0x0a0a @0xd2f3e2 [RSP+0x32], len=2 @0xd2f3fb；Index @0xd2f408
    crlflf   := bytes.Index(data, []byte("\r\n\n"))   // word 0x0a0d @0xd2f412 [RSP+0x39] + byte 0x0a @0xd2f419 [RSP+0x3b], len=3 @0xd2f430；Index @0xd2f440
    lfcrlf   := bytes.Index(data, []byte("\n\r\n"))   // word 0x0d0a @0xd2f44a [RSP+0x36] + byte 0x0a @0xd2f451 [RSP+0x38], len=3 @0xd2f468；Index @0xd2f475
    crlfcrlf := bytes.Index(data, []byte("\r\n\r\n")) // dword 0x0a0d0a0d @0xd2f47f [RSP+0x3c], len=4 @0xd2f499；Index @0xd2f4a6
    minPos := crlfcrlf
    if lfcrlf >= 0 && (minPos < 0 || lfcrlf < minPos) { minPos = lfcrlf }   // asm 0xd2f4ab-0xd2f4d7（含寄存器交换技巧）
    if crlflf >= 0 && (minPos < 0 || crlflf < minPos) { minPos = crlflf }   // 0xd2f4d7-0xd2f4f7（RSI=[RSP+0x50]）
    if lflf   >= 0 && (minPos < 0 || lflf   < minPos) { minPos = lflf }     // 0xd2f4f7-0xd2f517（RDI=[RSP+0x40]）
    if crcr    >= 0 && (minPos < 0 || crcr  < minPos) { minPos = crcr }     // 0xd2f517-0xd2f537（RDI=[RSP+0x58]）
    nlen := 2
    if minPos == crlfcrlf                    { nlen = 4 }   // 0xd2f537 CMP RCX,RAX；0xd2f53c MOV ECX,4
    else if minPos == crlflf || minPos == lfcrlf { nlen = 3 } // 0xd2f543 CMP RSI,RAX / 0xd2f548 CMP RDX,RAX；0xd2f54d MOV ECX,3
    return minPos, nlen                                      // 0xd2f559 MOV RBX,RCX → (RAX=minPos, RBX=nlen)
}
```

## 协议语义（SSE wire 格式字面量对照，本组核心）
本函数实现 SSE 事件边界的**终结符探测**：一个事件由任意一种"连续两个换行"序列终结（RFC 9110/WHATWG SSE 允许 \r\n 与 \n 两种行终止符），返回最早出现的终结符位置 minPos 与其长度 nlen（2/3/4 字节）。分词闭包据此做 `advance = minPos + nlen; token = data[:minPos]`（见 FUNC-0xd31e80）。

| 字面量 | 构造坐标（立即数，非 .rodata） | len | 语义 |
|---|---|---|---|
| `\r\r` | 0xd2f3c4 `MOV word [RSP+0x34],0xd0d` | 2 | CR 风格 |
| `\n\n` | 0xd2f3e2 `MOV word [RSP+0x32],0xa0a` | 2 | LF 风格（CRLF 流的行间+行尾） |
| `\r\n\n` | 0xd2f412 word 0xa0d + 0xd2f419 byte 0x0a | 3 | CRLF 行 + 空行(LF) |
| `\n\r\n` | 0xd2f44a word 0xd0a + 0xd2f451 byte 0x0a | 3 | LF 行 + 空行(\r\n 尾) |
| `\r\n\r\n` | 0xd2f47f `MOV dword [RSP+0x3c],0xa0d0a0d` | 4 | 标准 CRLF 事件分隔 |

全为栈上立即数（编译器对小 []byte 字面量的免分配构造），ELF .rodata 中不存在这些串对象——钉扎以 asm 立即数为准。字面量集合与 r3labs 上游 containsDoubleNewline 的五路探测完全同形（E4 存证）。

## 关键证据坐标
见上表；minPos 折叠使用"负值跳过+寄存器交换"技巧：0xd2f4b5/0xd2f4bf/0xd2f4d1-0xd2f4d4 交换 {RCX(保留 crlfcrlf), RAX(当前最小)}，保证后续三段用同一 `TEST/CMP/JG` 模式更新（0xd2f4e0-0xd2f537）。

## 并发面
纯函数：仅栈内存读写、无全局/共享状态、无并发原语。无 P10 候选。

## 未决项
无。
