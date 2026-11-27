// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::getMultiModalText
// function_id: FUNC-0xe646c0
# FUNC-0xe646c0 — `middleware.getMultiModalText`（多模态文本提取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getMultiModalText(messages []Message) []string` |
| 源位 | middle_param_validate.go:643（DWARF） |
| 指令数 | 331（entry 0xe646c0，body_end(excl) 0xe64cda，body 1562B；master pclntab 槽位 1568B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | getPromptTokens（FUNC-0xe64460 @0xe644cd，P06-B4；文本聚合供 rune 计数） |

## 语义（伪源码重建；反编译可用，三方一致 E5；v2 修正 type=="text" 值比较遗漏）
```go
func getMultiModalText(messages []Message) []string {
    out := make([]string, 0)
    for _, msg := range messages {
        switch content := msg.Content.(type) {          // Content any @Message+0x10（B4 已解码 0x70B 结构）
        case string:                                     // hash 0x778cdb8 分派
            out = append(out, content)
        case []any:                                      // hash 0xd99de76 分派
            for _, part := range content {
                m := part.(map[string]any)               // 强断言（panicdottypeE 0xe64cac）
                t, ok := m["type"].(string)               // 键 "type" 4B@0x10ea543 @0xe64922；string 断言
                if !ok || t != "text" { continue }      // 0xe64940 CMP+0xe64943 JZ（非 string 跳过）；
                                                          // 0xe6495c-0xe64971 efaceeq(值, 静态 "text" 头
                                                          // @0x1af1ae0{ptr=0x10ea55f,len=4})+TEST AL/JNZ——
                                                          // 值 ≠ "text" 跳过（0xe64973-0xe6498c 下一分片）
                if v, ok := m["text"]; ok {              // 键 "text" 4B@0x10ea55f @0xe649a0
                    if s, ok := v.(string); ok {         // hash 0x778cdb8 CMP @0xe649c1
                        out = append(out, s)              // growslice 0xe647b5
                    }
                }
            }
        }
    }
    return out
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Content 分派 | 0xe6472d duffcopy(Message)；slice 型判 0xe6478x（nil→空 slice 出口）；string 型 hash 0x778cdb8 |
| 分片遍历 | []any 循环+map 强断言 panicdottypeE 0xe64cac |
| type 键 | 0xe64922 `LEA RCX,[0x10ea543]`+0xe64929 EDI=4 mapaccess1_faststr；0xe64940 CMP+0xe64943 JZ（非 string 跳过） |
| **type=="text" 值比较** | 0xe6495c `MOV RBX,[RAX+0x8]`+0xe64960 `MOV RAX,RDX`+0xe64963 `LEA RCX,[0x1af1ae0]`（静态 "text" 串头{ptr=0x10ea55f,len=4}）+0xe6496a `CALL efaceeq(0x4088c0)`；0xe6496f `TEST AL`+0xe64971 `JNZ 0xe64991`（值=="text" 才继续）；≠"text" 落 0xe64973-0xe6498c 下一分片。v1 报告遗漏该比较，本 v2 修正（复审 P06-B5） |
| text 键 | 0xe649a0 `LEA RCX,[0x10ea55f]`+0xe649a7 EDI=4；0xe649c1 hash CMP→append |
| 追加 | 0xe647b5 growslice（string slice，步长 0x10） |

## 未决问题（置信声明）
1. 与 trimMessagesImgBase64（FUNC-0xe449e0）构成多模态消息处理对：后者裁剪 image_url base64 载荷，本函数只处理 type=="text" 分片（其余类型分片——含 image_url——双跳过，置信 A）。
2. 纯文本 Content（string 型）直取不加工（置信 A）。
3. type 值比较经 runtime.efaceeq（接口相等语义）而非直字符串 memequal——常量侧为静态 eface 装箱（置信 A，asm 直证）。

## 证据分级
E1 类型/接口（Message、map/slice/string hash 分派、静态 "text" eface 常量）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
