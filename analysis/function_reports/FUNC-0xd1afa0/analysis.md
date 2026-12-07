# FUNC-0xd1afa0 — `intid.ApiKeyNameString`（MOD-006 上下文键取值函数，P06-B15 组 d）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ApiKeyNameString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.ApiKeyNameString(gin-core.Context c, string ~r0)；~r0 → <0x77985> string (16B)） |
| 源位 | intid.go:1093（DWARF DW_AT_decl_line，decl_file 0x2 = intid.go） |
| 指令数 | 48（entry 0xd1afa0，指令流 body_end(excl) 0xd1b049，body 169B；asm 头 "body_end(excl)" 标签值 0xd1b048 系导出器 P06FunctionExport.java:106 写 Ghidra getBody().getMaxAddress() 所致（含端末字节地址，标签误导，P06-CAL S-20261127-003 已定性，本组 22/22 与 B14 样例同 +1 关系），本表按指令流真值；DWARF high_pc=0xd1b049 互证；pclntab 槽位 end 0xd1b060（192B=entry..next entry 含对齐填充），多口径并存） |
| 调用方 | 入边 7 条全 CALL_DIRECT（edge_class=DETERMINED，冻结 DB v1.2），5 个调用方 |
| 出边 | 4 类：CALL 0xd174c0（util.ContextIsNil 直呼 @ 0x00d1afc0）；CALL RDX（gin-core.Context itab fun[12]@+0x78 = Get，间接 @ 0x00d1afe3）；CALL 0x40f940（runtime.panicdottypeE @ 0x00d1b025）；CALL 0x471de0（runtime.morestack_noctxt @ 0x00d1b035，尾随 JMP 0xd1afa0 重入） |

### 调用方代表（≤5；来源：zcat analysis/modules/call_graph_determined.jsonl.gz，grep '"to": "0xd1afa0'）
| 调用方 | 函数名 | 调用点数 | 首调用点 |
|---|---|---|---|
| FUNC-0xe49ac0 | middleware.(*middleware).checkApikeyLimitForImages | 2 | 0xe4a2b1 |
| FUNC-0xe4ab00 | middleware.(*middleware).checkApikeyLimitForAudioSpeech | 2 | 0xe4b231 |
| FUNC-0xea0920 | middleware.(*middleware).UpdateLog.func1 | 1 | 0xea0b6e |
| FUNC-0xd1b960 | log.NewLogger | 1 | 0xd1bd51 |
| FUNC-0xe58580 | middleware.(*middleware).checkApikeyLimitForImagesV2 | 1 | 0xe58fa0 |


## 语义（伪源码重建；asm+反编译+ELF 直读三方一致，E5）
```go
func intid.ApiKeyNameString(c gin_core.Context) string {
    if util.ContextIsNil(c) {        // CALL util.ContextIsNil @0x00d1afc0；TEST AL,AL 0x00d1afc5；JNZ 0x00d1afc7 → 独立零值块
        return ""                  // XOR EAX,EAX @0x00d1b011；XOR EBX,EBX @0x00d1b013
    }
    apiKeyName, exist := c.Get("api-key-name")   // itab fun[12]@+0x78 间接调用：itab 装载 0x00d1afce → CALL RDX 0x00d1afe3；key@0x00d1afd7 len 0xc；DWARF：apiKeyName(iface)@1097、exist(bool)@1098
    if !exist || apiKeyName == nil {     // TEST CL,CL 0x00d1afe5；TEST RAX,RAX 0x00d1afe9；任一为零 → 空串
        return ""                 // XOR EAX,EAX @0x00d1b007；XOR EBX,EBX @0x00d1b009
    }
    return apiKeyName.(string)            // 单值断言：CMP RAX,0xf3a4c0 @0x00d1aff5，失配 JNZ 0x00d1aff8 → panicdottypeE @0x00d1b025
    // 取值：RAX=[RBX] @0x00d1affa（ptr）、RBX=[RBX+8] @0x00d1affd（len）
}
```

- 勘误（S-20261207-040，B27 外审复审整改，ART-P06-2375 v2）：v1 伪源码块把 c.Get 置于 ContextIsNil 闸注释之前，与本报告汇编（CALL ContextIsNil @0x00d1afc0 → CALL RDX Get @0x00d1afe3，asm 行 15<23）及 pseudocode_ghidra.c 反编译输出（gate first）矛盾；B27 外审复审（对象 dcc7167）点名 FUNC-0xd1a9a0 同型缺陷（R3Y 3 份/R4C 5 份整改后的残留尾量），按 R3L 同类全量扫经验机械排查定位本报告属同型 14 份之一，同轮以汇编为准重排为前置 if 块。重建源码（gate first，原交付轮落地）与本报告及汇编一致，源码零改动。

- 参数 c 为 gin-core.Context 接口（RAX=itab/RBX=data，DWARF 参数类型 DIE <0x16a1d3>）；prologue 后 spill：0x00d1afb2（MOV qword ptr [RSP + 0x30],RBX）、0x00d1afb7（MOV qword ptr [RSP + 0x28],RAX）（Int 族与 String 族顺序相反，纯调度差异）。
- `c.Get`：RDX=[RSP+0x28](itab) @ 0x00d1afc9 → RDX=[RDX+0x78](fun[12]=Get；槽位 (0x78-0x18)/8=12，与在案 FUNC-0xe19080 分析/ART-P06-094 itab 解码一致) @ 0x00d1afce；RAX=[RSP+0x30](data) @ 0x00d1afd2；RBX=key VA、ECX=len；CALL RDX @ 0x00d1afe3；返回 eface（RAX=类型描述符，RBX=data）+bool(CL)。
- 零值闸两道：`!exist ‖ eface==nil` → 返回空串（XOR EAX,EAX + XOR EBX,EBX）（TEST CL,CL @ 0x00d1afe5、TEST RAX,RAX @ 0x00d1afe9，JZ→0xd1b007）；另有前置 `util.ContextIsNil(c)` 闸（TEST AL,AL @ 0x00d1afc5，JNZ 0x00d1afc7→独立零值块）。
- 断言失败路径：MOV RBX,RDX（want）→ LEA RCX,[0xf74b20]（interface {} 类型描述符）→ CALL 0x40f940 panicdottypeE @ 0x00d1b025（单值断言形式，非 comma-ok）。
- morestack 路径：栈溢出时 spill RAX/RBX 后 CALL 0x471de0 @ 0x00d1b035，恢复后 JMP 0xd1afa0 重入。

## 家族实例化
- **key 常量**：LEA RBX,[0x10fa34d] @ 0x00d1afd7 + MOV ECX,0xc @ 0x00d1afde；ELF 直读（.rodata Addr=0xeab000 File off=0xaab000（readelf -S），文件偏移 off = VA − 0x400000）：字节串 = `api-key-name`（12B，与反编译器输出键名逐字一致）。
- **类型断言目标**：LEA RDX,[0xf3a4c0] @ 0x00d1afee → runtime._type ELF 直读：size=16B、kind=24、str 名（nameOff 相对 runtime.types=0xeab000）`*string`（tflagExtraStar 置位，剥前导星号 → `string`）；与 DWARF 返回类型 string 互证。
- **零值返回路径**：返回空串（XOR EAX,EAX + XOR EBX,EBX）；eface tab 即类型指针，TEST RAX,RAX 判 nil interface。
- **panic 路径**：断言 0xf3a4c0 失配 → runtime.panicdottypeE(have=RAX, want, interface{} 0xf74b20) @ 0x00d1b025。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 闸 | CALL 0xd174c0 @ 0x00d1afc0；TEST AL,AL @ 0x00d1afc5；JNZ→零值块 0x00d1afc7 |
| itab fun[12]=Get | itab 装载 0x00d1afc9；+0x78 槽 0x00d1afce；间接 CALL 0x00d1afe3 |
| key 常量 | 0x00d1afd7（LEA RBX,[0x10fa34d]）+ 0x00d1afde（MOV ECX,0xc）；ELF 直读 `api-key-name` |
| 类型描述符 | 0x00d1afee（LEA RDX,[0xf3a4c0]）；CMP RAX,RDX @ 0x00d1aff5；失配 JNZ 0x00d1aff8 |
| 返回装载 | 0x00d1affa（MOV RAX,[RBX]）；0x00d1affd（MOV RBX,[RBX+8]，len） |
| zero/panic/morestack | 0x00d1b035 CALL 0x471de0；0x00d1b025 CALL 0x40f940 |

## 未决问题
无。

## 证据分级
E1 ELF 符号/DWARF（DW_AT_decl_line、~r0 类型 DIE、runtime.types=0xeab000/firstmoduledata=0x2206900 符号）；E2 asm/伪代码逐坐标（Ghidra 12.2 read-only 导出）；E3 冻结调用图 DB 入边/出边；E5 asm+反编译+ELF .rodata/_type 直读+DWARF 多源交叉。
