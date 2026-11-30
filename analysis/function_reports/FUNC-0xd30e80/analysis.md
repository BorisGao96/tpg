# FUNC-0xd30e80 — `sse.(*Server).StreamExists`（流存在性查询）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *Server) StreamExists(id string) bool`（DWARF：(s, string id, bool ~r0)；RTTI：func (*Server) StreamExists(string) bool） |
| 源位 | server.go:106（DWARF） |
| 指令数 | 20（entry 0xd30e80，排他端 0xd30ec9=末条 0xd30ec7 JMP rel8 +2B，body 73B；pclntab 槽位 96B） |
| 入边 | 冻结 DB 入边=0（无直接调用方；indirect_call_inventory 无间接入边——业务路径未见调用，标 B） |
| 出边 | 直呼 2 目标：sse.(*Server).getStream@0xd31100（0xd30e93，CS-0xd30e93）、runtime.morestack_noctxt.abi0@0x471de0（0xd30eb3）；无间接出边 |

## 语义（伪源码重建；asm+Ghidra 伪代码一致，E2）
```go
func (s *Server) StreamExists(id string) bool {   // server.go:106
    return s.getStream(id) != nil                  // CALL getStream @0xd30e93（RAX=s,RBX=id.ptr,RCX=id.len 原样传递；0xd30e98 TEST RAX,RAX；0xd30e9b SETNZ AL）
}
```

## 协议语义
存在性谓词：把 getStream 的 *Stream 归一化为 bool。锁语义完全委托 getStream（读锁进入+defer 读锁退出）——查询本身不改变流状态。业务路径未见调用（chat_service 直接用 getStream），属库 API 完整性保留。

## 并发面
经 getStream 读锁保护（muStreams.readerCount 原子 +1）；与写者（CreateStream/RemoveStream/Close）互斥。无静态竞争嫌疑。

## 未决项
无
