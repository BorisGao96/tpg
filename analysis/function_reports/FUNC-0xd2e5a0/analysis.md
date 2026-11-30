# FUNC-0xd2e5a0 — `(*Client).processEvent`（SSE 事件块解析）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *Client) processEvent(msg []uint8) (*Event, error)`（DWARF 原型：`Client * c, []uint8 msg, Event * event, error err`——后两名为返回值） |
| 源位 | client.go:351（DWARF decl_line 351） |
| 指令数 | 686（entry 0xd2e5a0，排他端 0xd2f1e9=末条 JMP 0xd2f1e4(5B) 推导，body 3145B；asm 头部标签 0xd2f1e8 含端口径偏小 1；pclntab 槽位 3168B 含对齐填充，三口径并存） |
| 入边 | 1 条 CALL_DIRECT：FUNC-0xd2dae0（readLoop）@0xd2db91（实参 RAX=c、RBX/RCX/RDI=msg.ptr/len/cap） |
| 出边 | CALL_DIRECT：runtime.newobject ×2、bytes.FieldsFunc（0xd2e615→0x5180e0）、runtime.memequal ×7、growslice ×5、memmove ×3、makeslice（0xd2f0ac→0x455600）、encoding/base64.(*Encoding).Decode（0xd2f0e8→0x4bc140）、fmt.Errorf（0xd2f135→0x4fd300）、panicSliceAcap ×3、gcWriteBarrier2 ×6、morestack_noctxt；无间接调用边（FieldsFunc 的 split 谓词经静态 funcval 0x19bfcc0→processEvent.func1，非调用边） |

## 语义（伪源码重建；asm+伪代码+ELF 全局直读三方一致，E5）
```go
func (c *Client) processEvent(msg []byte) (*Event, error) {
    e := new(Event)                                                  // newobject(Event 类型@0x1066020, 144B) @0xd2e5dd-0xd2e5e4
    if len(msg) == 0 {                                               // TEST RBX @0xd2e5f1
        return nil, errors.New("event message was empty")            // 0xd2e626-0xd2e658：newobject(errorString 0xfc1a20)，串@0x110735c/0x17 ELF 直读；返回 RAX=0(nil event)、RBX=itab 0x1af6540(*errorString→error)、RCX=obj
    }
    for _, line := range bytes.FieldsFunc(msg, splitByCRorLF) {      // 0xd2e615：funcval 0x19bfcc0→processEvent.func1（func(r rune) bool { return r==0x0a || r==0x0d }，见 FUNC-0xd31f80）；字段 24B 步进 @0xd2e659
        switch {                                                     // 前缀判定：包级 var headerID/headerData/headerEvent/headerRetry（[]byte，symtab @0x2245d40/60/80/a0）
        case bytes.HasPrefix(line, headerID):                        // "id:"（ELF 直读）——memequal @0xd2e6b9（len 闸 @0xd2e6a3）
            e.ID = payload(line, headerID)                           // 0xd2ee49 分支：剥 "id:"+可选空格(0x20)+尾部'\n'(0x0a)；growslice @0xd2eee0+memmove @0xd2ef20 → e.ID{+0x18,+0x20,+0x28} @0xd2ef35-0xd2ef70
        case bytes.HasPrefix(line, headerData):                      // "data:"——memequal @0xd2e716
            e.Data = append(e.Data, payload(line, headerData)...)    // 0xd2ec4f 分支：growslice @0xd2ed0e/0xd2ed88 + memmove @0xd2edd0
            e.Data = append(e.Data, '\n')                            // 逐 data 行以 '\n' 连接（+1 尾插 '\n'）
        case line == "data" && headerData 尾字符==':':                // 裸 "data" 行（无值）：':' 闸 @0xd2e755（byte 0x3a 入栈）、尾字符 memequal @0xd2e7b2、整行等长 memequal @0xd2e823
            e.Data = append(e.Data, '\n')                            // 0xd2e868-0xd2e8b4（growslice @0xd2e89a）
        case bytes.HasPrefix(line, headerEvent):                     // "event:"——memequal @0xd2e916/0xd2e976
            e.Event = payload(line, headerEvent)                     // growslice @0xd2ea51 + memmove @0xd2ea8d → e.Event{+0x48,+0x50,+0x58} @0xd2ec26
        case bytes.HasPrefix(line, headerRetry):                     // "retry:"——memequal（0xd2eb 前段）
            e.Retry = payload(line, headerRetry)                     // growslice @0xd2eb9a + memmove @0xd2ebd6 → e.Retry{+0x60,+0x68,+0x70} @0xd2eadd
        }
    }
    if n := len(e.Data); n > 0 && e.Data[n-1] == '\n' {              // 尾部 '\n' 裁剪：memequal(&0x0a) @0xd2efef；e.Data 收缩 @0xd2f029-0xd2f04a
        e.Data = e.Data[:n-1]
    }
    if c.EncodingBase64 {                                            // [c+0x90] @0xd2f056
        dlen := base64.StdEncoding.DecodedLen(len(e.Data))           // StdEncoding 全局=[0x2261cc8]（symtab OBJECT）；padChar@0x140==-1 分支两种公式 @0xd2f06d-0xd2f096
        buf := make([]byte, dlen)                                    // makeslice(uint8 rtype@0xf3a800) @0xd2f0ac
        n, err := base64.StdEncoding.Decode(buf, e.Data)             // @0xd2f0e8
        if err != nil {
            _ = fmt.Errorf("failed to decode event message: %s", err) // 格式串@0x1116cf6/0x22 @0xd2f119-0xd2f135；**返回值被丢弃**（RAX 立即被 n 覆盖 @0xd2f13a，死存储）
        }
        e.Data = buf[:n]                                             // e.Data{+0x30,+0x38,+0x40} @0xd2f154-0xd2f187
    }
    return e, nil                                                    // RAX=e, RBX/RCX=0 @0xd2f190-0xd2f1a0
}
```

**关键语义注记**：
1. **decode 错误被吞**：base64 解码失败时 Errorf 结果从未返回（asm 0xd2f13a 用 n 覆盖错误值，唯一 RET 路径 RBX/RCX=0）——函数除空消息外恒返回 nil error（E2 直证）。
2. 拆分谓词按 LF/CR 切行（ReadEvent 交付整事件块，本函数按行解析）；裸 "data" 行（无冒号值）只追加换行；data 行间以 '\n' 连接后统一裁尾。
3. 空消息返回 (nil, "event message was empty")——与上游 "Event message was nil" 措辞不同（E4 fork 差异）。

## 协议语义（SSE 生命周期角色）
事件块解析器（生命周期第 5.5 步，readLoop 内每块调用）：把 ReadEvent 交付的原始事件块按 CR/LF 切行，按 SSE 规范字段（id:/data:/event:/retry:）装载 Event 结构（fork 中五字段全为 []uint8）；可选 EncodingBase64 解码 Data。产出的 Event 由 readLoop 回填 LastEventID/Comment 后投递 handler。不处理 comment（":" 开头行无分支匹配→自然丢弃）与 dispatch（分发在 func1/readLoop 层）。

## 并发面
纯函数式解析（仅写新建 Event + 读 c.EncodingBase64 布尔）——运行于读循环 goroutine；EncodingBase64 为构造期写入后不变的约定（无并发写者证据），无锁/无 channel/无 goroutine。无静态竞争。

## 未决项
1. EncodingBase64 若被 option 在运行期改写则存在跨 goroutine 无同步读——当前组 a 两个调用方的 opts 元素（POST/headers/body）均未触它，无证据即不作 P10（待调用方批次复核）。
2. base64 解码错误吞掉是否有意（vs 上游返回错误）——上游逐行 diff 未做，E4 特征级推断 B。
