# FUNC-0xd17620 — `app/internal/web/code.map.init.0`（304 项业务码→文案表初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func map.init.0()`（编译器生成；DWARF 原型：void app/internal/web/code.map.init.0(void)；Golang info @0x21c34b0 "Flags: []"） |
| 源位 | /go/src/app/internal/web/code/code.go:508（DWARF；对应包级 `var codeText = map[int]string{...}` 复合字面量，编译器拆出为独立初始化函数。DB 分类 PROJECT_BUSINESS，生成性质在此声明——源码级实体是业务数据表，机器码实体是编译器生成函数） |
| 指令数 | 56（entry 0xd17620，排他端 0xd1770e，body 238B=0xEE；asm 头部标签 body_end(excl)=0xd1770d 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=256（=0x100，pclntab 槽位口径 entry..next entry 0xd17720，含对齐填充 18B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：app/internal/web/code.init（FUNC-0xd17600）@0xd1760a |
| 出边 | 直呼 5 条全 symtab 解析：runtime.makemap（0x412e60 @0xd17640）/ runtime.mapassign_fast64（0x416880 @0xd176a4）/ runtime.gcWriteBarrier2（0x473cc0 @0xd176c2、@0xd176e4）/ runtime.morestack_noctxt.abi0（0x471de0 @0xd17704）；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// code.go:508（编译器生成初始化体）
var codeText = map[int]string{ ... 304 项 ... }
// 初始化逻辑：
func map.init.0() {
    h := make(map[int]string, 304)                    // 0xd17632 类型 0xf8f2c0；0xd17639 hint=0x130=304；0xd17640 makemap
    for i := 0; i < 304; i++ {                        // 0xd17660 CMP i,0x130；0xd17651-0xd17659 i++
        key := int64arr[i]                            // 0xd1766e LEA RDX,[0x1b1b408]；0xd17675 MOV RSI,[RDX+i*8]（int64 键数组 304×8B）
        v := strarr[i]                                // 0xd1767d LEA R8,[0x1b229a0]；0xd17684/0xd1768e 值 string 头 {ptr,len}（304×16B）
        h[key] = v                                    // 0xd176a4 mapassign_fast64 → 值槽；0xd176ae [slot+8]=len；0xd1764e [slot]=ptr（写屏障分支 0xd176b2-0xd176d6）
    }
    codeText = h                                      // 0xd176f7 MOV [0x2262398],RAX（写屏障路径 0xd176db-0xd176f3）
}
```
- 目标全局 `app/internal/web/code.codeText` @0x2262398（symtab 实证，.bss）。
- map 类型描述符 @0xf8f2c0 ELF 直读：Size=8（hmap 指针单字）、Kind=0x35=0x15(Map)|0x20(DirectIface 位)——与 map[int]string 一致；键 int64（mapassign_fast64 变体）值 string。
- **数据直读（E5，源仅此处掌握的全量表内容）**：键数组 @0x1b1b408（304×8B，.rodata）304 个键全部互异，范围 1001..12004；字符串头数组 @0x1b229a0（304×16B）逐项解引用读文案。样例：1001→`参数错误`、1002→`鉴权不通过`、1003→`服务异常`、1004→`余额不足`、1005→`访问过于频繁`；末 3 项 12002→`服务异常`、12003→`返回数据解析异常`、12004→`模型服务异常`。键段形如 1xxx/..../12xxx 的业务响应码段，无 200/401/500 等 HTTP 码。该表为 web 层业务响应码→中文文案映射（P08 config/API 映射素材）。
- 写屏障模式 ×2（mapassign 值槽 store 与全局 store 均经 [0x22995e0] 标志分支）：标准编译器 GC 屏障，非业务语义。

## codeText 消费面（DB references v1.2）
- 213 条 references：WRITE 仅 1 条（0xd176f7，本函数，init 期）；READ 212 条，来自 **120 个去重读取函数**（top：FUNC-0xe60be0×9、FUNC-0xe8f760（middleware）×7、FUNC-0xdff2e0=chat_service.(*service).preReportUse（symtab 实证）×6、FUNC-0xe9e800×5、FUNC-0xe9f820×5）。
- 形态判定（直接证据）：init 期单次写、运行期只读的常量表。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| makemap(map[int]string, hint=304) | 0xd17632 `LEA RAX,[0xf8f2c0]`；0xd17639 `MOV EBX,0x130`；0xd17640 CALL 0x412e60 |
| 键/值静态数组 | 键 int64[304] @0x1b1b408（0xd1766e/0xd17675）；值 string[304] @0x1b229a0（0xd1767d/0xd17684/0xd1768e） |
| mapassign_fast64 循环体 | 0xd17697-0xd176a4；值槽双字存储 0xd176ae（len）/0xd1764e（ptr） |
| 全局 codeText 写 | 0xd176f7 `MOV [0x2262398],RAX`（wb 分支 0xd176db-0xd176f3） |
| 数据直读样例 | 1001→参数错误、1002→鉴权不通过、12004→模型服务异常（键数组+字符串头逐项解引用，off=VA−0x400000） |

## 并发面（Go 专项）
- 非候选：codeText 为 init 期一次性写入、运行期只读（213 条 references 中 WRITE 唯一）；init 完成 happens-before 任何请求处理，Go 只读 map 并发读安全。120 个读取方无需加锁。无 goroutine/channel/defer/panic。

## 未决问题
1. code.go:508 源文件原文不可得，304 项文案的全量清单已可由数据直读导出（如 P08 需要全表可按本报告坐标一键重读）；键段分组的业务含义（1xxx=通用、12xxx=模型服务等）属推断，待 P08 结合响应构造函数核实。

## 证据分级
E1 symtab（codeText 全局/调用目标）/段表；E2 asm/伪代码逐坐标；E3 DB 调用边+references（213 条分布）；E5 ELF 数据直读（304 键全解、类型描述符、字符串逐项核对）。
