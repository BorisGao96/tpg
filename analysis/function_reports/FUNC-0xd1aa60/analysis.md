# FUNC-0xd1aa60 — `intid.AdmQidInt`（MOD-006 上下文键取值函数，P06-B15 组 d）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func AdmQidInt(c gin_core.Context) int`（DWARF 原型：void app/internal/pkg/intid.AdmQidInt(gin-core.Context c, int ~r0)；~r0 → <0x7777c> int (8B signed)） |
| 源位 | intid.go:998（DWARF DW_AT_decl_line，decl_file 0x2 = intid.go） |
| 指令数 | 47（entry 0xd1aa60，指令流 body_end(excl) 0xd1ab05，body 165B；asm 头 "body_end(excl)" 标签值 0xd1ab04 系导出器 P06FunctionExport.java:106 写 Ghidra getBody().getMaxAddress() 所致（含端末字节地址，标签误导，P06-CAL S-20261127-003 已定性，本组 22/22 与 B14 样例同 +1 关系），本表按指令流真值；DWARF high_pc=0xd1ab05 互证；pclntab 槽位 end 0xd1ab20（192B=entry..next entry 含对齐填充），多口径并存） |
| 调用方 | 入边 19 条全 CALL_DIRECT（edge_class=DETERMINED，冻结 DB v1.2），12 个调用方 |
| 出边 | 4 类：CALL 0xd174c0（util.ContextIsNil 直呼 @ 0x00d1aa80）；CALL RDX（gin-core.Context itab fun[12]@+0x78 = Get，间接 @ 0x00d1aaa3）；CALL 0x40f940（runtime.panicdottypeE @ 0x00d1aae0）；CALL 0x471de0（runtime.morestack_noctxt @ 0x00d1aaf0，尾随 JMP 0xd1aa60 重入） |

### 调用方代表（≤5；来源：zcat analysis/modules/call_graph_determined.jsonl.gz，grep '"to": "0xd1aa60'）
| 调用方 | 函数名 | 调用点数 | 首调用点 |
|---|---|---|---|
| FUNC-0xe592a0 | router/middleware.getCompletionTraceLogData | 5 | 0xe5a16f |
| FUNC-0xe19380 | chat_service.(*service).getCompletionTraceLogData | 4 | 0xe1be89 |
| FUNC-0xe46ea0 | middleware.(*middleware).checkApikeyLimitForEvaluate | 1 | 0xe4772a |
| FUNC-0xd26100 | datasets_repo.(*repo).Search | 1 | 0xd261d9 |
| FUNC-0xe5cba0 | middleware.(*middleware).updateParamByModelDispatch | 1 | 0xe5d110 |

其余入边：datasets_repo.BatchInsert（0xd27180）、chat_service.getModelParam（0xe1646b）/isNeedSafeReview（0xe1d8c9）、checkApikeyLimitForImages（0xe49e2c）/AudioSpeech（0xe4af06）/Moderations（0xe53f47）/ImagesV2（0xe58900）

## 语义（伪源码重建；asm+反编译+ELF 直读三方一致，E5）
```go
func intid.AdmQidInt(c gin_core.Context) int {
    if util.ContextIsNil(c) {        // CALL util.ContextIsNil @0x00d1aa80；TEST AL,AL 0x00d1aa85；JNZ 0x00d1aa87 → 独立零值块
        return 0                  // XOR EAX,EAX @0x00d1aacb
    }
    qid, exist := c.Get("qid")   // itab fun[12]@+0x78 间接调用：itab 装载 0x00d1aa8e → CALL RDX 0x00d1aaa3；key@0x00d1aa97 len 0x3；DWARF：qid(iface)@1002、exist(bool)@1003
    if !exist || qid == nil {     // TEST CL,CL 0x00d1aaa5；TEST RAX,RAX 0x00d1aaa9；任一为零 → 零值
        return 0                  // XOR EAX,EAX @0x00d1aac3
    }
    return qid.(int)                // 单值断言：CMP RAX,0xf3a640 @0x00d1aab5，失配 JNZ 0x00d1aab8 → panicdottypeE @0x00d1aae0
    // 取值：MOV RAX,[RBX] @0x00d1aaba（eface data 槽解引用，8B）
}
```

- 勘误（S-20261204-034，B25 外审复审整改，ART-P06-2340 v2）：v1 伪源码块把 c.Get 置于 ContextIsNil 闸之前（闸仅以注释形式出现在 return 前），与本报告汇编顺序（CALL util.ContextIsNil @0x00d1aa80 → CALL RDX Get @0x00d1aaa3）不一致；已按汇编控制流重排为前置 if 块，语义结论不变（前置 nil 闸、双零值闸、单值断言、零值返回 0）。
- 参数 c 为 gin-core.Context 接口（RAX=itab/RBX=data，DWARF 参数类型 DIE <0x16a1d3>）；prologue 后 spill：0x00d1aa72（MOV qword ptr [RSP + 0x28],RAX）、0x00d1aa77（MOV qword ptr [RSP + 0x30],RBX）（Int 族与 String 族顺序相反，纯调度差异）。
- `c.Get`：RDX=[RSP+0x28](itab) @ 0x00d1aa89 → RDX=[RDX+0x78](fun[12]=Get；槽位 (0x78-0x18)/8=12，与在案 FUNC-0xe19080 分析/ART-P06-094 itab 解码一致) @ 0x00d1aa8e；RAX=[RSP+0x30](data) @ 0x00d1aa92；RBX=key VA、ECX=len；CALL RDX @ 0x00d1aaa3；返回 eface（RAX=类型描述符，RBX=data）+bool(CL)。
- 零值闸两道：`!exist ‖ eface==nil` → 返回零值 0（仅 XOR EAX,EAX）（TEST CL,CL @ 0x00d1aaa5、TEST RAX,RAX @ 0x00d1aaa9，JZ→0xd1aac3）；另有前置 `util.ContextIsNil(c)` 闸（TEST AL,AL @ 0x00d1aa85，JNZ 0x00d1aa87→独立零值块）。
- 断言失败路径：MOV RBX,RDX（want）→ LEA RCX,[0xf74b20]（interface {} 类型描述符）→ CALL 0x40f940 panicdottypeE @ 0x00d1aae0（单值断言形式，非 comma-ok）。
- morestack 路径：栈溢出时 spill RAX/RBX 后 CALL 0x471de0 @ 0x00d1aaf0，恢复后 JMP 0xd1aa60 重入。

## 家族实例化
- **key 常量**：LEA RBX,[0x10e9ab4] @ 0x00d1aa97 + MOV ECX,0x3 @ 0x00d1aa9e；ELF 直读（.rodata Addr=0xeab000 File off=0xaab000（readelf -S），文件偏移 off = VA − 0x400000）：字节串 = `qid`（3B，与反编译器输出键名逐字一致）。
- **类型断言目标**：LEA RDX,[0xf3a640] @ 0x00d1aaae → runtime._type ELF 直读：size=8B、kind=2、str 名（nameOff 相对 runtime.types=0xeab000）`*int`（tflagExtraStar 置位，剥前导星号 → `int`）；与 DWARF 返回类型 int 互证。
- **零值返回路径**：返回零值 0（仅 XOR EAX,EAX）；eface tab 即类型指针，TEST RAX,RAX 判 nil interface。
- **panic 路径**：断言 0xf3a640 失配 → runtime.panicdottypeE(have=RAX, want, interface{} 0xf74b20) @ 0x00d1aae0。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 闸 | CALL 0xd174c0 @ 0x00d1aa80；TEST AL,AL @ 0x00d1aa85；JNZ→零值块 0x00d1aa87 |
| itab fun[12]=Get | itab 装载 0x00d1aa89；+0x78 槽 0x00d1aa8e；间接 CALL 0x00d1aaa3 |
| key 常量 | 0x00d1aa97（LEA RBX,[0x10e9ab4]）+ 0x00d1aa9e（MOV ECX,0x3）；ELF 直读 `qid` |
| 类型描述符 | 0x00d1aaae（LEA RDX,[0xf3a640]）；CMP RAX,RDX @ 0x00d1aab5；失配 JNZ 0x00d1aab8 |
| 返回装载 | 0x00d1aaba（MOV RAX,[RBX]） |
| zero/panic/morestack | 0x00d1aaf0 CALL 0x471de0；0x00d1aae0 CALL 0x40f940 |

## 未决问题
无。

## 证据分级
E1 ELF 符号/DWARF（DW_AT_decl_line、~r0 类型 DIE、runtime.types=0xeab000/firstmoduledata=0x2206900 符号）；E2 asm/伪代码逐坐标（Ghidra 12.2 read-only 导出）；E3 冻结调用图 DB 入边/出边；E5 asm+反编译+ELF .rodata/_type 直读+DWARF 多源交叉。
