# FUNC-0xd1b660 — `intid.MMApiImgSensiCostInt`（MOD-006 上下文键取值函数，P06-B15 组 d）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func MMApiImgSensiCostInt(c gin_core.Context) int`（DWARF 原型：void app/internal/pkg/intid.MMApiImgSensiCostInt(gin-core.Context c, int ~r0)；~r0 → <0x7777c> int (8B signed)） |
| 源位 | intid.go:1249（DWARF DW_AT_decl_line，decl_file 0x2 = intid.go） |
| 指令数 | 47（entry 0xd1b660，指令流 body_end(excl) 0xd1b705，body 165B；asm 头 "body_end(excl)" 标签值 0xd1b704 系导出器 P06FunctionExport.java:106 写 Ghidra getBody().getMaxAddress() 所致（含端末字节地址，标签误导，P06-CAL S-20261127-003 已定性，本组 22/22 与 B14 样例同 +1 关系），本表按指令流真值；DWARF high_pc=0xd1b705 互证；pclntab 槽位 end 0xd1b720（192B=entry..next entry 含对齐填充），多口径并存） |
| 调用方 | 入边 1 条全 CALL_DIRECT（edge_class=DETERMINED，冻结 DB v1.2），1 个调用方 |
| 出边 | 4 类：CALL 0xd174c0（util.ContextIsNil 直呼 @ 0x00d1b680）；CALL RDX（gin-core.Context itab fun[12]@+0x78 = Get，间接 @ 0x00d1b6a3）；CALL 0x40f940（runtime.panicdottypeE @ 0x00d1b6e0）；CALL 0x471de0（runtime.morestack_noctxt @ 0x00d1b6f0，尾随 JMP 0xd1b660 重入） |

### 调用方代表（≤5；来源：zcat analysis/modules/call_graph_determined.jsonl.gz，grep '"to": "0xd1b660'）
| 调用方 | 函数名 | 调用点数 | 首调用点 |
|---|---|---|---|
| FUNC-0xea0920 | middleware.(*middleware).UpdateLog.func1 | 1 | 0xea0ae8 |


## 语义（伪源码重建；asm+反编译+ELF 直读三方一致，E5）
```go
func intid.MMApiImgSensiCostInt(c gin_core.Context) int {
    if util.ContextIsNil(c) {        // CALL util.ContextIsNil @0x00d1b680；TEST AL,AL 0x00d1b685；JNZ 0x00d1b687 → 独立零值块
        return 0                  // XOR EAX,EAX @0x00d1b6cb
    }
    initTime, exist := c.Get("mm_api_img_sensi_cost")   // itab fun[12]@+0x78 间接调用：itab 装载 0x00d1b68e → CALL RDX 0x00d1b6a3；key@0x00d1b697 len 0x15；DWARF：initTime(iface)@1253、exist(bool)@1254
    if !exist || initTime == nil {     // TEST CL,CL 0x00d1b6a5；TEST RAX,RAX 0x00d1b6a9；任一为零 → 零值
        return 0                  // XOR EAX,EAX @0x00d1b6c3
    }
    return initTime.(int64)                // 单值断言：CMP RAX,0xf3a700 @0x00d1b6b5，失配 JNZ 0x00d1b6b8 → panicdottypeE @0x00d1b6e0；int64→int 为 amd64 同宽（推断，无机器码痕迹）
    // 取值：MOV RAX,[RBX] @0x00d1b6ba（eface data 槽解引用，8B）
}
```

- 勘误（S-20261207-038，B26 外审复核整改，ART-P06-2420 v2）：v1 伪源码块把 c.Get 置于 ContextIsNil 闸注释之前，与本报告汇编坐标（CALL ContextIsNil @0x00d1b680 → CALL RDX Get @0x00d1b6a3）及 ELF 原始字节直读不一致；已按汇编控制流重排为前置 if 块。本缺陷即 B26 外审 FAIL（对象 bd11d49）误读根因——外审按伪源码块视觉顺序判定源码顺序错误，三层证据（asm 行序/报告坐标/ELF 字节）均证 gate first，重建源码无需改动。
- 参数 c 为 gin-core.Context 接口（RAX=itab/RBX=data，DWARF 参数类型 DIE <0x16a1d3>）；prologue 后 spill：0x00d1b672（MOV qword ptr [RSP + 0x28],RAX）、0x00d1b677（MOV qword ptr [RSP + 0x30],RBX）（Int 族与 String 族顺序相反，纯调度差异）。
- `c.Get`：RDX=[RSP+0x28](itab) @ 0x00d1b689 → RDX=[RDX+0x78](fun[12]=Get；槽位 (0x78-0x18)/8=12，与在案 FUNC-0xe19080 分析/ART-P06-094 itab 解码一致) @ 0x00d1b68e；RAX=[RSP+0x30](data) @ 0x00d1b692；RBX=key VA、ECX=len；CALL RDX @ 0x00d1b6a3；返回 eface（RAX=类型描述符，RBX=data）+bool(CL)。
- 零值闸两道：`!exist ‖ eface==nil` → 返回零值 0（仅 XOR EAX,EAX）（TEST CL,CL @ 0x00d1b6a5、TEST RAX,RAX @ 0x00d1b6a9，JZ→0xd1b6c3）；另有前置 `util.ContextIsNil(c)` 闸（TEST AL,AL @ 0x00d1b685，JNZ 0x00d1b687→独立零值块）。
- 断言失败路径：MOV RBX,RDX（want）→ LEA RCX,[0xf74b20]（interface {} 类型描述符）→ CALL 0x40f940 panicdottypeE @ 0x00d1b6e0（单值断言形式，非 comma-ok）。
- morestack 路径：栈溢出时 spill RAX/RBX 后 CALL 0x471de0 @ 0x00d1b6f0，恢复后 JMP 0xd1b660 重入。

## 家族实例化
- **key 常量**：LEA RBX,[0x1105029] @ 0x00d1b697 + MOV ECX,0x15 @ 0x00d1b69e；ELF 直读（.rodata Addr=0xeab000 File off=0xaab000（readelf -S），文件偏移 off = VA − 0x400000）：字节串 = `mm_api_img_sensi_cost`（21B，与反编译器输出键名逐字一致）。
- **类型断言目标**：LEA RDX,[0xf3a700] @ 0x00d1b6ae → runtime._type ELF 直读：size=8B、kind=6、str 名（nameOff 相对 runtime.types=0xeab000）`*int64`（tflagExtraStar 置位，剥前导星号 → `int64`）；机器码断言的动态类型为 int64（kind 6），与 DWARF 返回类型 int 并存（amd64 同宽）——见特有事实。
- **零值返回路径**：返回零值 0（仅 XOR EAX,EAX）；eface tab 即类型指针，TEST RAX,RAX 判 nil interface。
- **panic 路径**：断言 0xf3a700 失配 → runtime.panicdottypeE(have=RAX, want, interface{} 0xf74b20) @ 0x00d1b6e0。

### 本函数特有事实

断言 int64 描述符 0xf3a700，DWARF ~r0=int（同 MMApiTextSensiCostInt 口径差，转换属推断）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 闸 | CALL 0xd174c0 @ 0x00d1b680；TEST AL,AL @ 0x00d1b685；JNZ→零值块 0x00d1b687 |
| itab fun[12]=Get | itab 装载 0x00d1b689；+0x78 槽 0x00d1b68e；间接 CALL 0x00d1b6a3 |
| key 常量 | 0x00d1b697（LEA RBX,[0x1105029]）+ 0x00d1b69e（MOV ECX,0x15）；ELF 直读 `mm_api_img_sensi_cost` |
| 类型描述符 | 0x00d1b6ae（LEA RDX,[0xf3a700]）；CMP RAX,RDX @ 0x00d1b6b5；失配 JNZ 0x00d1b6b8 |
| 返回装载 | 0x00d1b6ba（MOV RAX,[RBX]） |
| zero/panic/morestack | 0x00d1b6f0 CALL 0x471de0；0x00d1b6e0 CALL 0x40f940 |

## 未决问题
源码行号空档 intid.go:1224–1248 见 MMApiTextSensiCostInt 未决项。

## 证据分级
E1 ELF 符号/DWARF（DW_AT_decl_line、~r0 类型 DIE、runtime.types=0xeab000/firstmoduledata=0x2206900 符号）；E2 asm/伪代码逐坐标（Ghidra 12.2 read-only 导出）；E3 冻结调用图 DB 入边/出边；E5 asm+反编译+ELF .rodata/_type 直读+DWARF 多源交叉。
