# FUNC-0xd1bea0 — `log.Error`（错误日志统一入口：QPS 计数 + zap Error）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func Error(c gin-core.Context, args ...interface{})`（DWARF：app/internal/pkg/log.Error(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, []interface{} args)，void） |
| 源位 | /go/src/app/internal/pkg/log/log.go:61（DWARF） |
| 指令数 | 91（entry 0xd1bea0，排他端 0xd1c0aa，body 522B；function_master.function_size=544（=0x220，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 367 条 / 137 个直接调用方（前 5：0xd1e720 adm_manage_api_repo.(*repo).GetKeyInfo、0xd1f820 (*repo).PreReportUse、0xd203e0 (*repo).ReportUse、0xd20f40 (*repo).GetPromptTemplate、0xd227c0 (*repo).GetModelConfig——repository 层错误上报高频热点） |
| 出边 | 6 条全 CALL_DIRECT：intid.ModelString(0xd1b120)、prom.(*prom).QpsCountLog(0xcf9940)、log.NewLogger(0xd1b960)、runtime.convTslice、zap.(*SugaredLogger).log(0xad58c0)、morestack_noctxt |

## 语义（伪源码重建；反汇编+反编译+DWARF 类型+ELF 直读四方一致，E5）
```go
func Error(c gin_core.Context, args ...interface{}) {
    if len(args) > 0 {                                              // TEST RDI @0xd1bee2
        if name, ok := args[0].(string); ok {                       // elem._type==string 描述符 0xf3a4c0 @0xd1bef2；不等 → 跳过计数 @0xd1bff6
            prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{    // 全局 *prom @0x22623b0 加载 @0xd1bf20；CALL @0xd1bfc9
                Times:  1.0,                                        // 模板 0x1b01e80+0x00 = 0x3ff0000000000000；MOVSD XMM0 @0xd1bf97
                Api:    name,                                       // args[0] 字符串存 [0x88]/[0x90]（QPSRecord+0x08/+0x10）@0xd1bf72/0xd1bf7f
                Module: "Error Log",                                // 模板 +0x18/+0x20 = ptr 0x10f6fe3 / len 9（ELF 直读 "Error Log"）；RDI/RSI @0xd1bfa0/0xd1bfa8
                Method: intid.ModelString(c),                       // CALL 0xd1b120 @0xd1bf2c → RAX/RBX 存 [0xa8]/[0xb0]（QPSRecord+0x28/+0x30）@0xd1bf87/0xd1bf8f
                Code:   200,                                        // 模板 +0x38 = 0xc8；R10 @0xd1bfb0
            })
        }
    }
    log := NewLogger(c)                                             // CALL 0xd1b960 @0xd1bff6
    log.log(zapcore.ErrorLevel, "", args)                           // convTslice @0xd1c020 装箱 args → 栈上 iface 数组 [0x70..0x80)；CALL zap.(*SugaredLogger).log @0xd1c060：EBX=2(ErrorLevel)、template={0,0}、fmtArgs=len/cap=1
}
```
- **QpsCountLog 参数映射（DWARF E1 + 寄存器 E2 双证）**：签名 `func (p *prom) QpsCountLog(r QPSRecord) (ret, err)`（DWARF DIE 0x7fbdf4，decl_line 38）；QPSRecord 64B（DIE 0x167a72）：Times@0(float64)、Api@8(string)、Module@24(string)、Method@40(string)、Code@56(int)。regabi 按字段分配寄存器：RAX=p、RBX/RCX=Api、XMM0=Times、RDI/RSI=Module、R8/R9=Method、R10=Code，与栈上构造区 [0x80..0xc0) 逐字段吻合。
- 64B QPSRecord 模板位于 .data 0x1b01e80–0x1b01ebf（ELF 直读：+0x00=1.0、+0x18=0x10f6fe3("Error Log")、+0x20=9、+0x38=200，其余零）。
- **字段语义注记**：错误计数的 `Module` 维度为静态串 "Error Log"，`Method` 维度为模型名（intid.ModelString(c)）——即指标按 (api, model) 分维计数，"Error Log" 是 module 标签值；此映射为寄存器/偏移直接证据，业务命名动机为推断。
- zap 侧：`SugaredLogger.log(level=2, template="", fmtArgs=args)`——level 2 = zapcore.ErrorLevel（Debug=-1/Info=0/Warn=1/Error=2），无 template，args 整体作为 fmtArgs。

## Go 专项（§4.2）
- args[0] 的 interface 类型断言（string 描述符 0xf3a4c0 直接比较）为编译器内联形态，无 itab 查找。
- variadic 切片装箱经 runtime.convTslice（0x40fdc0）。
- 无 goroutine/channel/defer/panic。

## 并发面
- 本函数无共享可变状态；QpsCountLog 内部（prom 全局计数结构）并发安全性不在本组范围（未决 2）。
- 全局单例 v.src.corp.qihoo.net/soweb/go-lego/prometheus.Wrapper @0x22623b0（symtab `B`，137 个调用方共享读）。

## 未决问题
1. QPSRecord 的 ret/err 返回值在本调用点被丢弃（无接收寄存器读取）——上游是否有错误处理策略待业务侧核对。
2. prom.(*prom).QpsCountLog（0xcf9940，1348B）内部实现与并发安全性不在本组，建议登记为 P10 审查候选线索（其 counter 结构疑似 map）。
3. "Error Log"（含空格）与 Code=200 常量的业务含义（为何错误计数用 200 码）未在代码侧解释，推断为指标看板约定。

## 证据分级
E1 DWARF（QPSRecord/QpsCountLog DIE）+ ELF .rodata/.data 直读（"Error Log"、模板 64B）；E2 asm 逐坐标；E3 DB 调用边 367 入/6 出；E5 DWARF 字段偏移 × 寄存器分配 × 模板字节四方交叉。
