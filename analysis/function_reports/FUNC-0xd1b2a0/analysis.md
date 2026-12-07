# FUNC-0xd1b2a0 — `intid.ProxyModelString`（MOD-006 上下文键取值函数，P06-B15 组 d）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func ProxyModelString(c gin_core.Context) string`（DWARF 原型：void app/internal/pkg/intid.ProxyModelString(gin-core.Context c, string ~r0)；~r0 → <0x77985> string (16B)） |
| 源位 | intid.go:1145（DWARF DW_AT_decl_line，decl_file 0x2 = intid.go） |
| 指令数 | 48（entry 0xd1b2a0，指令流 body_end(excl) 0xd1b349，body 169B；asm 头 "body_end(excl)" 标签值 0xd1b348 系导出器 P06FunctionExport.java:106 写 Ghidra getBody().getMaxAddress() 所致（含端末字节地址，标签误导，P06-CAL S-20261127-003 已定性，本组 22/22 与 B14 样例同 +1 关系），本表按指令流真值；DWARF high_pc=0xd1b349 互证；pclntab 槽位 end 0xd1b360（192B=entry..next entry 含对齐填充），多口径并存） |
| 调用方 | 入边 2 条全 CALL_DIRECT（edge_class=DETERMINED，冻结 DB v1.2），2 个调用方 |
| 出边 | 4 类：CALL 0xd174c0（util.ContextIsNil 直呼 @ 0x00d1b2c0）；CALL RDX（gin-core.Context itab fun[12]@+0x78 = Get，间接 @ 0x00d1b2e3）；CALL 0x40f940（runtime.panicdottypeE @ 0x00d1b325）；CALL 0x471de0（runtime.morestack_noctxt @ 0x00d1b335，尾随 JMP 0xd1b2a0 重入） |

### 调用方代表（≤5；来源：zcat analysis/modules/call_graph_determined.jsonl.gz，grep '"to": "0xd1b2a0'）
| 调用方 | 函数名 | 调用点数 | 首调用点 |
|---|---|---|---|
| FUNC-0xe19380 | chat_service.(*service).getCompletionTraceLogData | 1 | 0xe1a989 |
| FUNC-0xe592a0 | router/middleware.getCompletionTraceLogData | 1 | 0xe5a689 |


## 语义（伪源码重建；asm+反编译+ELF 直读三方一致，E5）
```go
func intid.ProxyModelString(c gin_core.Context) string {
    if util.ContextIsNil(c) {        // CALL util.ContextIsNil @0x00d1b2c0；TEST AL,AL 0x00d1b2c5；JNZ 0x00d1b2c7 → 独立零值块
        return ""                  // XOR EAX,EAX @0x00d1b311；XOR EBX,EBX @0x00d1b313
    }
    model, exist := c.Get("proxy_model")   // itab fun[12]@+0x78 间接调用：itab 装载 0x00d1b2ce → CALL RDX 0x00d1b2e3；key@0x00d1b2d7 len 0xb；DWARF：model(iface)@1149、exist(bool)@1150
    if !exist || model == nil {     // TEST CL,CL 0x00d1b2e5；TEST RAX,RAX 0x00d1b2e9；任一为零 → 空串
        return ""                 // XOR EAX,EAX @0x00d1b307；XOR EBX,EBX @0x00d1b309
    }
    return model.(string)            // 单值断言：CMP RAX,0xf3a4c0 @0x00d1b2f5，失配 JNZ 0x00d1b2f8 → panicdottypeE @0x00d1b325
    // 取值：RAX=[RBX] @0x00d1b2fa（ptr）、RBX=[RBX+8] @0x00d1b2fd（len）
}
```

- 勘误（S-20261207-040，B27 外审复审整改，ART-P06-2395 v2）：v1 伪源码块把 c.Get 置于 ContextIsNil 闸注释之前，与本报告汇编（CALL ContextIsNil @0x00d1b2c0 → CALL RDX Get @0x00d1b2e3，asm 行 15<23）及 pseudocode_ghidra.c 反编译输出（gate first）矛盾；B27 外审复审（对象 dcc7167）点名 FUNC-0xd1a9a0 同型缺陷（R3Y 3 份/R4C 5 份整改后的残留尾量），按 R3L 同类全量扫经验机械排查定位本报告属同型 14 份之一，同轮以汇编为准重排为前置 if 块。重建源码（gate first，原交付轮落地）与本报告及汇编一致，源码零改动。

- 参数 c 为 gin-core.Context 接口（RAX=itab/RBX=data，DWARF 参数类型 DIE <0x16a1d3>）；prologue 后 spill：0x00d1b2b2（MOV qword ptr [RSP + 0x30],RBX）、0x00d1b2b7（MOV qword ptr [RSP + 0x28],RAX）（Int 族与 String 族顺序相反，纯调度差异）。
- `c.Get`：RDX=[RSP+0x28](itab) @ 0x00d1b2c9 → RDX=[RDX+0x78](fun[12]=Get；槽位 (0x78-0x18)/8=12，与在案 FUNC-0xe19080 分析/ART-P06-094 itab 解码一致) @ 0x00d1b2ce；RAX=[RSP+0x30](data) @ 0x00d1b2d2；RBX=key VA、ECX=len；CALL RDX @ 0x00d1b2e3；返回 eface（RAX=类型描述符，RBX=data）+bool(CL)。
- 零值闸两道：`!exist ‖ eface==nil` → 返回空串（XOR EAX,EAX + XOR EBX,EBX）（TEST CL,CL @ 0x00d1b2e5、TEST RAX,RAX @ 0x00d1b2e9，JZ→0xd1b307）；另有前置 `util.ContextIsNil(c)` 闸（TEST AL,AL @ 0x00d1b2c5，JNZ 0x00d1b2c7→独立零值块）。
- 断言失败路径：MOV RBX,RDX（want）→ LEA RCX,[0xf74b20]（interface {} 类型描述符）→ CALL 0x40f940 panicdottypeE @ 0x00d1b325（单值断言形式，非 comma-ok）。
- morestack 路径：栈溢出时 spill RAX/RBX 后 CALL 0x471de0 @ 0x00d1b335，恢复后 JMP 0xd1b2a0 重入。

## 家族实例化
- **key 常量**：LEA RBX,[0x10f92ee] @ 0x00d1b2d7 + MOV ECX,0xb @ 0x00d1b2de；ELF 直读（.rodata Addr=0xeab000 File off=0xaab000（readelf -S），文件偏移 off = VA − 0x400000）：字节串 = `proxy_model`（11B，与反编译器输出键名逐字一致）。
- **类型断言目标**：LEA RDX,[0xf3a4c0] @ 0x00d1b2ee → runtime._type ELF 直读：size=16B、kind=24、str 名（nameOff 相对 runtime.types=0xeab000）`*string`（tflagExtraStar 置位，剥前导星号 → `string`）；与 DWARF 返回类型 string 互证。
- **零值返回路径**：返回空串（XOR EAX,EAX + XOR EBX,EBX）；eface tab 即类型指针，TEST RAX,RAX 判 nil interface。
- **panic 路径**：断言 0xf3a4c0 失配 → runtime.panicdottypeE(have=RAX, want, interface{} 0xf74b20) @ 0x00d1b325。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 闸 | CALL 0xd174c0 @ 0x00d1b2c0；TEST AL,AL @ 0x00d1b2c5；JNZ→零值块 0x00d1b2c7 |
| itab fun[12]=Get | itab 装载 0x00d1b2c9；+0x78 槽 0x00d1b2ce；间接 CALL 0x00d1b2e3 |
| key 常量 | 0x00d1b2d7（LEA RBX,[0x10f92ee]）+ 0x00d1b2de（MOV ECX,0xb）；ELF 直读 `proxy_model` |
| 类型描述符 | 0x00d1b2ee（LEA RDX,[0xf3a4c0]）；CMP RAX,RDX @ 0x00d1b2f5；失配 JNZ 0x00d1b2f8 |
| 返回装载 | 0x00d1b2fa（MOV RAX,[RBX]）；0x00d1b2fd（MOV RBX,[RBX+8]，len） |
| zero/panic/morestack | 0x00d1b335 CALL 0x471de0；0x00d1b325 CALL 0x40f940 |

## 未决问题
源码行号空档 intid.go:1146–1183（本函数与 MMApiUserString 之间 39 行）无对应二进制函数（88 函数全表核对），推测为注释或未编入 pclntab 的源内容，不影响语义。

## 证据分级
E1 ELF 符号/DWARF（DW_AT_decl_line、~r0 类型 DIE、runtime.types=0xeab000/firstmoduledata=0x2206900 符号）；E2 asm/伪代码逐坐标（Ghidra 12.2 read-only 导出）；E3 冻结调用图 DB 入边/出边；E5 asm+反编译+ELF .rodata/_type 直读+DWARF 多源交叉。
