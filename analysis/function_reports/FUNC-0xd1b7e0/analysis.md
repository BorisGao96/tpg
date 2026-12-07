# FUNC-0xd1b7e0 — `intid.MMApiDoProcessCostInt`（MOD-006 上下文键取值函数，P06-B15 组 d）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func MMApiDoProcessCostInt(c gin_core.Context) int`（DWARF 原型：void app/internal/pkg/intid.MMApiDoProcessCostInt(gin-core.Context c, int ~r0)；~r0 → <0x7777c> int (8B signed)） |
| 源位 | intid.go:1275（DWARF DW_AT_decl_line，decl_file 0x2 = intid.go） |
| 指令数 | 47（entry 0xd1b7e0，指令流 body_end(excl) 0xd1b885，body 165B；asm 头 "body_end(excl)" 标签值 0xd1b884 系导出器 P06FunctionExport.java:106 写 Ghidra getBody().getMaxAddress() 所致（含端末字节地址，标签误导，P06-CAL S-20261127-003 已定性，本组 22/22 与 B14 样例同 +1 关系），本表按指令流真值；DWARF high_pc=0xd1b885 互证；pclntab 槽位 end 0xd1b8a0（192B=entry..next entry 含对齐填充），多口径并存） |
| 调用方 | 入边 1 条全 CALL_DIRECT（edge_class=DETERMINED，冻结 DB v1.2），1 个调用方 |
| 出边 | 4 类：CALL 0xd174c0（util.ContextIsNil 直呼 @ 0x00d1b800）；CALL RDX（gin-core.Context itab fun[12]@+0x78 = Get，间接 @ 0x00d1b823）；CALL 0x40f940（runtime.panicdottypeE @ 0x00d1b860）；CALL 0x471de0（runtime.morestack_noctxt @ 0x00d1b870，尾随 JMP 0xd1b7e0 重入） |

### 调用方代表（≤5；来源：zcat analysis/modules/call_graph_determined.jsonl.gz，grep '"to": "0xd1b7e0'）
| 调用方 | 函数名 | 调用点数 | 首调用点 |
|---|---|---|---|
| FUNC-0xea0920 | middleware.(*middleware).UpdateLog.func1 | 1 | 0xea0b20 |


## 语义（伪源码重建；asm+反编译+ELF 直读三方一致，E5）
```go
func intid.MMApiDoProcessCostInt(c gin_core.Context) int {
    if util.ContextIsNil(c) {        // CALL util.ContextIsNil @0x00d1b800；TEST AL,AL 0x00d1b805；JNZ 0x00d1b807 → 独立零值块
        return 0                  // XOR EAX,EAX @0x00d1b84b
    }
    initTime, exist := c.Get("mm_api_do_prcess_cost")   // itab fun[12]@+0x78 间接调用：itab 装载 0x00d1b80e → CALL RDX 0x00d1b823；key@0x00d1b817 len 0x15；DWARF：initTime(iface)@1279、exist(bool)@1280
    if !exist || initTime == nil {     // TEST CL,CL 0x00d1b825；TEST RAX,RAX 0x00d1b829；任一为零 → 零值
        return 0                  // XOR EAX,EAX @0x00d1b843
    }
    return initTime.(int64)                // 单值断言：CMP RAX,0xf3a700 @0x00d1b835，失配 JNZ 0x00d1b838 → panicdottypeE @0x00d1b860；int64→int 为 amd64 同宽（推断，无机器码痕迹）
    // 取值：MOV RAX,[RBX] @0x00d1b83a（eface data 槽解引用，8B）
}
```

- 勘误（S-20261207-038，B26 外审复核整改，ART-P06-2430 v2）：v1 伪源码块把 c.Get 置于 ContextIsNil 闸注释之前，与本报告汇编坐标（CALL ContextIsNil @0x00d1b800 → CALL RDX Get @0x00d1b823）及 ELF 原始字节直读不一致；已按汇编控制流重排为前置 if 块。本缺陷即 B26 外审 FAIL（对象 bd11d49）误读根因——外审按伪源码块视觉顺序判定源码顺序错误，三层证据（asm 行序/报告坐标/ELF 字节）均证 gate first，重建源码无需改动。
- 参数 c 为 gin-core.Context 接口（RAX=itab/RBX=data，DWARF 参数类型 DIE <0x16a1d3>）；prologue 后 spill：0x00d1b7f2（MOV qword ptr [RSP + 0x28],RAX）、0x00d1b7f7（MOV qword ptr [RSP + 0x30],RBX）（Int 族与 String 族顺序相反，纯调度差异）。
- `c.Get`：RDX=[RSP+0x28](itab) @ 0x00d1b809 → RDX=[RDX+0x78](fun[12]=Get；槽位 (0x78-0x18)/8=12，与在案 FUNC-0xe19080 分析/ART-P06-094 itab 解码一致) @ 0x00d1b80e；RAX=[RSP+0x30](data) @ 0x00d1b812；RBX=key VA、ECX=len；CALL RDX @ 0x00d1b823；返回 eface（RAX=类型描述符，RBX=data）+bool(CL)。
- 零值闸两道：`!exist ‖ eface==nil` → 返回零值 0（仅 XOR EAX,EAX）（TEST CL,CL @ 0x00d1b825、TEST RAX,RAX @ 0x00d1b829，JZ→0xd1b843）；另有前置 `util.ContextIsNil(c)` 闸（TEST AL,AL @ 0x00d1b805，JNZ 0x00d1b807→独立零值块）。
- 断言失败路径：MOV RBX,RDX（want）→ LEA RCX,[0xf74b20]（interface {} 类型描述符）→ CALL 0x40f940 panicdottypeE @ 0x00d1b860（单值断言形式，非 comma-ok）。
- morestack 路径：栈溢出时 spill RAX/RBX 后 CALL 0x471de0 @ 0x00d1b870，恢复后 JMP 0xd1b7e0 重入。

## 家族实例化
- **key 常量**：LEA RBX,[0x110503e] @ 0x00d1b817 + MOV ECX,0x15 @ 0x00d1b81e；ELF 直读（.rodata Addr=0xeab000 File off=0xaab000（readelf -S），文件偏移 off = VA − 0x400000）：字节串 = `mm_api_do_prcess_cost`（21B，与反编译器输出键名逐字一致）。
- **类型断言目标**：LEA RDX,[0xf3a700] @ 0x00d1b82e → runtime._type ELF 直读：size=8B、kind=6、str 名（nameOff 相对 runtime.types=0xeab000）`*int64`（tflagExtraStar 置位，剥前导星号 → `int64`）；机器码断言的动态类型为 int64（kind 6），与 DWARF 返回类型 int 并存（amd64 同宽）——见特有事实。
- **零值返回路径**：返回零值 0（仅 XOR EAX,EAX）；eface tab 即类型指针，TEST RAX,RAX 判 nil interface。
- **panic 路径**：断言 0xf3a700 失配 → runtime.panicdottypeE(have=RAX, want, interface{} 0xf74b20) @ 0x00d1b860。

### 本函数特有事实

键名 "mm_api_do_prcess_cost" 为原源码拼写错误（prcess，非 process），ELF .rodata 直读自证；断言 int64 描述符 0xf3a700，DWARF ~r0=int。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 闸 | CALL 0xd174c0 @ 0x00d1b800；TEST AL,AL @ 0x00d1b805；JNZ→零值块 0x00d1b807 |
| itab fun[12]=Get | itab 装载 0x00d1b809；+0x78 槽 0x00d1b80e；间接 CALL 0x00d1b823 |
| key 常量 | 0x00d1b817（LEA RBX,[0x110503e]）+ 0x00d1b81e（MOV ECX,0x15）；ELF 直读 `mm_api_do_prcess_cost` |
| 类型描述符 | 0x00d1b82e（LEA RDX,[0xf3a700]）；CMP RAX,RDX @ 0x00d1b835；失配 JNZ 0x00d1b838 |
| 返回装载 | 0x00d1b83a（MOV RAX,[RBX]） |
| zero/panic/morestack | 0x00d1b870 CALL 0x471de0；0x00d1b860 CALL 0x40f940 |

## 未决问题
无。

## 证据分级
E1 ELF 符号/DWARF（DW_AT_decl_line、~r0 类型 DIE、runtime.types=0xeab000/firstmoduledata=0x2206900 符号）；E2 asm/伪代码逐坐标（Ghidra 12.2 read-only 导出）；E3 冻结调用图 DB 入边/出边；E5 asm+反编译+ELF .rodata/_type 直读+DWARF 多源交叉。
