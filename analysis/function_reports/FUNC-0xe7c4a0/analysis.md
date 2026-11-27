# FUNC-0xe7c4a0 — `middleware.(*middleware).ParamValidateForModerations.func1.1`（open-coded defer 延时打点闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（闭包：捕获 start time.Time 3 词于 funcval +0x8/+0x10/+0x18） |
| 源位 | middle_param_validate.go:3207（DWARF；定义于 func1 体内 defer 语句） |
| 指令数 | 43（entry 0xe7c4a0，end_excl 0xe7c585=末条指令 0xe7c580 `JMP` 5B，body 229B；master pclntab 槽位 256B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | func1（FUNC-0xe7c1c0）双出口同步调用——DB CANDIDATE 边 ×2（CS-0xe7c442/CS-0xe7c45d，COMPUTED_CANDIDATE）；**非 goroutine**（无 newproc 边、同步 CALL 直落 RET） |

## 语义（伪源码重建；反编译可用，三方一致 E5；与 B7 FUNC-0xe53760（FreqLimitForModerations.func1.1）逐字节同构，差异仅 Api 标签串）
```go
func() {
    start := time.Time{wall: ctx[+0x8], ext: ctx[+0x10], loc: ctx[+0x18]}   // 捕获装载 @+0x1a/+0x23/+0x2c→[RSP+0x48]/[0x40]/[0x58]
    now := time.Now()                          // @+0x41 CALL 0x4d8300
    d := now.Sub(start)                        // @+0x55 CALL 0x4d7c40（time.Time.Sub；now={RAX,RBX,RCX}，start={RDI,RSI,R8}）→ Duration RAX
    prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{   // @+0xcc CALL 0xcf9c60（E1 签名见下）
        Time:   d,                             // RBX=[RSP+0x60]
        Api:    "ParamValidate",               // RCX=0x10faf4b/RDI=0xd（13B 字面量 @0x10faf4b 实读 b'ParamValidate'）
        Module: "moderations_api",             // RSI=0x10fce10/R8=0xf（15B 字面量 @0x10fce10 实读 b'moderations_api'）
        Method: "",                            // R9/R10=[RSP+0x88]/[RSP+0x90] 显式零初始化
    })                                        // receiver RAX=[RSP+0x50]=[0x22623b0]（symtab: prometheus.Wrapper 全局 *prom）
}                                              // 返回 (ret bool, err error) 被丢弃（CALL 后无存储直落 RET）
```
- 栈增长路径 @+0xda：CALL 0x471d40（morestack，无寄存器保存——检查点处无活跃值）→`NOP` @+0xdf→`JMP` 回入口 @+0xe0。

## E1 元数据解码（本批新增事实，闭合 B7 未决）
- **prometheus.((*prom)).LatencyLog**（0xcf9c60，go-lego wrapper.go:65）DWARF 签名：`func (p *prom) LatencyLog(r prometheus.LatencyRecord) (ret bool, err error)`。
- **LatencyRecord**（DWARF 结构 56B）：`{Time time.Duration @0; Api string @8; Module string @24; Method string @40}`——B1 未决「go-lego QpsCountLogArg 字段名」的姊妹型字段序就此落档。
- **prom 全局 @0x22623b0 变量名落定**（B7 FUNC-0xe53760 未决 1 的同类项）：symtab `v.src.corp.qihoo.net/soweb/go-lego/prometheus.Wrapper`。
- 寄存器布局自证：r 按 Go ABI 逐字段占 RBX(Time)/RCX,RDI(Api)/RSI,R8(Module)/R9,R10(Method)——与 asm 装载序列逐一对应（7 词聚合寄存器传递）。

## 与 B7 同族对照
| 项 | 本函数 | B7 FUNC-0xe53760 |
|---|---|---|
| Api 标签 | "ParamValidate"（13B@0x10faf4b，len 0xd@+0x86/+0xc1） | "FreqLimit"（9B@0x10f693e，len 0x9） |
| Module 标签 | "moderations_api"（15B@0x10fce10） | 同址同串 |
| 其余 41 指令 | 逐字节相同（asm 全量核对） | 同左 |
- 语义：同一打点闭包模板按中间件层实例化；Api 标签为身份操作数（指标桶区分 ParamValidate/FreqLimit 两层时延）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 捕获装载 | @+0x1a/[RSP+0x48]=wall；@+0x23/[RSP+0x40]=ext；@+0x2c/[RSP+0x58]=loc |
| Wrapper 全局 | @+0x35 `MOV RBX,[0x22623b0]`→[RSP+0x50] |
| 时间差 | @+0x41 CALL 0x4d8300（Now）；@+0x55 CALL 0x4d7c40（Sub） |
| 标签串 | @+0x7a LEA RCX,"ParamValidate"@0x10faf4b+len 0xd；@+0x8f LEA RSI,"moderations_api"@0x10fce10+len 0xf |
| 打点调用 | @+0xcc CALL 0xcf9c60（LatencyLog；DB DETERMINED 边一致） |

## 未决问题（置信声明）
1. LatencyLog 内部（指标名拼接/prometheus 客户端推送）=go-lego 第三方，按依赖策略不做源码级重建（版本/匹配级识别已在 dependencies 落档）。
2. Method 字段恒空串（显式零初始化，置信 A）——上层未传 HTTP method。

## 证据分级
E1 DWARF 签名/结构+symtab 全局名+二进制字面量实读；E2 asm/伪代码逐坐标；E3 DB 边（3 直呼+调用方 CANDIDATE ×2）；E5 asm+伪代码+DB+DWARF 四方一致+与 B7 FUNC-0xe53760 逐字节同构。
