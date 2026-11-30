# FUNC-0xe43460 — `app/internal/web/repository/api_repo/browser_result_repo.DoZlibUnCompress`（zlib 解压管道）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func DoZlibUnCompress(compressSrc []byte) []byte`（DWARF 原型：void ...DoZlibUnCompress([]uint8 compressSrc, []uint8 ~r0)；Golang stacktrace: func ...DoZlibUnCompress(struct? {8, 8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:128（DWARF decl 与 pclntab pcfile 双口径一致，行号均 128，无分歧） |
| 指令数 | 79（entry 0xe43460，排他端 0xe435a5=组表 end_excl，body 325B=0x145；asm 末条 JMP@0xe435a0 长 5B 实算收口于 0xe435a5；asm 头部标签 body_end(excl)=0xe435a4 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=352（=0x160，pclntab 槽位口径 entry..next entry 0xe435c0（DecodeB64），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：trimHtml FUNC-0xe42b60 @0xe431d6（本包内） |
| 出边 | 直呼 6 条（全部 symtab 解析）：runtime.newobject 0x412380 ×2（@0xe43489 bytes.Reader、0xe434e0 bytes.Buffer）/ runtime.gcWriteBarrier1 0x473ca0 @0xe434b0 / compress/zlib.NewReaderDict 0x5d1800 @0xe43500 / runtime.convI2I 0x40fe80 @0xe43517（→ io.Reader 0xfa5aa0）/ io.copyBuffer 0x481180 @0xe43538 / runtime.panicSliceB 0x474120 @0xe43575（越界防御路径）/ morestack_noctxt.abi0 0x471de0 @0xe4358a。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 类型表三方一致，E5）
```go
// repo_result.go:128
func DoZlibUnCompress(compressSrc []byte) []byte {
    r := bytes.NewReader(compressSrc)          // 0xe43482 newobject(bytes.Reader 类型 0x100a8a0，40B ELF 直读)；0xe43493-0xe434c2 buf={ptr,len,cap} 装配（写屏障分支 [0x22995e0]）；0xe434c5 [RAX+0x18]=0（Reader.i）；0xe434cd [RAX+0x20]=-1（prevRune）
    zr, _ := zlib.NewReaderDict(r, nil)        // 0xe434eb-0xe434f4：RAX=itab @0x1af6a80（bytes.Reader→io.Reader，ELF 直读具体类型 bytes.Reader）+ RBX=r + dict={0,0,0}（RCX/RDI/RSI 全零）→ 0xe43500 CALL；返回 err（RCX）被忽略未检验——zlib 流非法时后续行为为空接口方法调用 panic（汇编事实：0xe43500 后无 TEST）
    var buf bytes.Buffer                       // 0xe434d5 LEA 0x100a7e0（bytes.Buffer 40B）→ 0xe434e0 newobject → [RSP+0x48]
    io.CopyBuffer(&buf, zr, nil)               // 0xe4350d LEA 0xfa5aa0（io.Reader interfacetype）→ 0xe43517 convI2I(zr→io.Reader)；0xe43531 LEA 0x1af6e60（bytes.Buffer→Writer itab，ELF 直读）；0xe43538 CALL io.copyBuffer(dst=&buf, src=zr, buf=nil——空 slice，io 内部按默认策略分配拷贝缓冲)
    return buf.Bytes()                         // 内联：0xe4353d-0xe43571：RBX=buf.len（[RCX+8]）、RAX=off（[RCX+0x18]）、CMP len<off → 0xe43575 panicSliceB；结果 ptr=buf.ptr+off、len=len-off（buf[off:len] 切片装配）
}
```
- 管道语义：zlib（NewReaderDict + nil 字典 ≡ NewReader）流式解压 → bytes.Buffer 收集 → 返回去前缀切片（Bytes() 内联 buf[off:len]）。
- 观察事实（不外推）：NewReaderDict 的 error 返回被忽略（0xe43500 后 RAX 直接过 convI2I，无检验）；bytes.Reader 的 itab @0x1af6a80 与 bytes.Buffer 的 itab @0x1af6e60 均经 ELF itab 结构直读核对具体类型一致。
- 返回寄存器映射：~r0 []byte = RAX(ptr)/RBX(len)/RCX(cap)（0xe4356c-0xe43571 出口装配；cap 未显式设置——出口仅 RAX/RBX 装配后 RET，RCX 保留 buf.cap-... 实测：RCX=[RCX+0x10]-off 已算入 RSI 掩码路径，最终 RCX=原 buf.cap（未随切片收紧）——如实记录寄存器观测）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Reader 构造 | 0xe43482-0xe434cd（类型 0x100a8a0；i=0、prevRune=-1 常量写） |
| NewReaderDict(dict=nil) | 0xe434f7 LEA itab 0x1af6a80 → 0xe43500 CALL 0x5d1800 |
| err 忽略 | 0xe43500 后无检验，RAX 直入 convI2I（0xe4350a-0xe43517） |
| Buffer + CopyBuffer | 0xe434d5/0xe434e0；0xe43538 CALL 0x481180（itab 0x1af6e60） |
| Bytes() 内联+越界防御 | 0xe4353d-0xe43575（panicSliceB @0xe43575） |

## 并发面（Go 专项）
- 无（79 指令逐查：无锁/goroutine/channel/defer/panic 主动构造/共享态写；全部对象为函数局部）。panicSliceB 为切片越界运行时防御路径（buf.off > buf.len 时触发），非业务 panic 构造。

## 未决问题
1.（非阻塞）NewReaderDict 错误被忽略：src 非法 zlib 流时 zr 为 nil 接口，CopyBuffer 阶段 panic（汇编可证无检验）；上游调用方 trimHtml 的 recover 语义不在本函数（本函数无 recover）——影响范围属调用方，不外推。
2.（非阻塞）返回切片 cap 未随 len 收紧（出口寄存器观测），持有底层数组引用——如实记录。

## 证据分级
E1 nm symtab（NewReaderDict/convI2I/copyBuffer/panicSliceB/newobject）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（1 条 DETERMINED 入边）；E5 ELF 类型/itab 直读（bytes.Reader 0x100a8a0、bytes.Buffer 0x100a7e0、io.Reader 0xfa5aa0、itab 0x1af6a80/0x1af6e60 具体类型核对）。
