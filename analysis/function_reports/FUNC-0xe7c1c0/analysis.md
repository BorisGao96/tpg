# FUNC-0xe7c1c0 — `middleware.(*middleware).ParamValidateForModerations.func1`（请求期参数校验闭包·defer 打点变体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（闭包：RDX=funcval 上下文，[RDX+0x8]=m） |
| 源位 | middle_param_validate.go:3205（DWARF；内嵌 func1.1 :3207） |
| 指令数 | 129（entry 0xe7c1c0，end_excl 0xe7c494=末条指令 0xe7c48f `JMP` 5B，body 724B；master pclntab 槽位 736B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | wrapper FUNC-0xe7c140（DB 0 直接入边——经 funcval 闭包调用） |
| 调用目标 | 核心 checkParamForModerations（FUNC-0xe7c5a0@:3229）@+0xaa CALL 直呼；func1.1（FUNC-0xe7c4a0）经 open-coded defer 双出口间接调用（DB CANDIDATE 边 ×2，本报告以 funcval 构造实证） |

## 语义（伪源码重建；反编译可用，三方一致 E5；129 指令=109 骨架 + open-coded defer 打点；与 B7 FUNC-0xe53480（FreqLimitForModerations.func1）逐字节同构，差异仅核心目标与 defer 闭包地址）
```go
func(c core.Context) {
    t := time.Now()                        // @+0x42 CALL 0x4d8300（wall/ext/loc→RAX/RBX/RCX）
    defer func() {                          // open-coded defer：funcval 栈上 [RSP+0xb8..0xd8]，deferBits 字节 [RSP+0x3f]
        prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{Time: time.Since(t), Api: "ParamValidate", Module: "moderations_api", Method: ""})
    }()                                   // funcval 构造 @+0x59 LEA RCX,[0xe7c4a0]（F 槽）+ [RSP+0xc0/0xc8/0xd0]=t 三词捕获；[RSP+0xd8]=&funcval
                                           // deferBits=0 @+0x34 → =1 @+0x90（armed）
    httpCode, errCode, reason := m.checkParamForModerations(c)
                                           // m=[RSP+0x78]（ctx @+0x39）/c.itab=[RSP+0xf0]/c.data=[RSP+0xf8]；@+0xaa CALL 0xe7c5a0（rel32 +0x331 (bytes e8 31030000)→0x00e7c5a0 自证通过）
                                           // 返回 (int,int,string)：[RSP+0x50]=httpCode/[RSP+0x58]=errCode/[RSP+0x70]=reason.ptr/[RSP+0x48]=reason.len
    if httpCode == 200 { }                 // @+0xaf `CMP RAX,0xc8`；@+0xb5 `JZ 0xe7c44d`（pass 出口：deferBits=0 @+0x28d→CALL RAX @+0x29d 运行 defer）
    h := c.ResponseWriter().Header()       // fun[42]=ResponseWriter @+0x168 @+0xe6 CALL RDX；RW fun[2]=Header @+0x28 @+0xef CALL RCX → [RSP+0x80]（ART-P06-094）
    h[CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json; charset=utf-8"}
                                           // @+0x106 CALL 0x741300（12B@0x10f9b9d）；@+0x120 newobject(string 0xf4d800) 承 31B@0x111230e；@+0x160 CALL 0x417e60（mapassign_faststr 0x1038960）；写屏障 @+0x175/+0x188
    codeStr := strconv.FormatInt(int64(errCode), 10)  // @+0x1ac CALL 0x48d160（errCode=[RSP+0x58]）
    msg := codeText[errCode] + ":" + reason           // @+0x1d1 CALL 0x416540（codeText 全局 @0x2262398=symtab app/internal/web/code.codeText）；@+0x221 CALL 0x459520（":" 1B@0x1aedc30；reason=[RSP+0x70]/[RSP+0x48]）
    c.AbortWithStatusJSON(httpCode, OpenaiNotStreamErrorResponse{Error:{Code: codeStr, Message: msg}})
                                           // 32B 体 [RSP+0x98..0xb8]；@+0x245 CALL 0x40fac0（convT 型 0xfc75a0）；fun[2] @ctx.itab+0x28；@+0x270 CALL RDX
    // 错误出口：deferBits=0 @+0x272→RDX=[RSP+0xd8]→CALL RCX @+0x282（0xe7c442）运行 defer；随后 RET
}                                          // pass 出口 @+0x28d（0xe7c44d）：deferBits=0→CALL RAX @+0x29d（0xe7c45d）→RET
```
- 栈增长路径 @+0x2b6：保存 RAX/RBX→CALL 0x471d40（morestack）@+0x2c0→`JMP` 回入口 @+0x2cf。
- defer 判定证据（E2，非 goroutine）：①funcval F 槽=0xe7c4a0 于本函数栈上构造（@+0x59），无 runtime.newproc 直呼边（DB 出边无 newproc）；②deferBits 字节 [RSP+0x3f] 三态（0 @+0x34/1 @+0x90/出口清 0）= 编译器 open-coded defer 专用形态；③两出口同步 CALL，返回后直落 RET。

## 与 B7 限流族分工对照（同端点两中间件层）
| 维度 | 本函数（ParamValidate 层） | B7 FUNC-0xe53480（FreqLimit 层） |
|---|---|---|
| 核心调用 | checkParamForModerations（0xe7c5a0，参数校验） | checkApikeyLimitForModerations（0xe53860，限流计数） |
| defer 打点 | LatencyLog{…, Api:"ParamValidate", Module:"moderations_api"} | LatencyLog{…, Api:"FreqLimit", Module:"moderations_api"} |
| 其余 127 指令 | 逐字节相同（asm 全量核对；差异集=2 CALL 目标+defer 闭包 LEA+相对编码） | 同左 |
- 分工结论：同一信封机制/同一打点机制，两层各自测时段延迟（Api 标签区分指标桶）；校验与限流互不侵入（校验下沉核心，限流下沉 B7 核心）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| t 捕获 | @+0x42 CALL time.Now；funcval 三词 [RSP+0xc0/0xc8/0xd0] |
| defer 武装 | deferBits [RSP+0x3f]：0@+0x34→1@+0x90；出口清 0 @+0x272/+0x28d |
| funcval | @+0x59 `LEA RCX,[0xe7c4a0]`（F）；[RSP+0xb8..0xd0] 四词；[RSP+0xd8]=&funcval @+0x80 |
| 核心调用 | @+0xaa CALL 0xe7c5a0（rel32 +0x331 (bytes e8 31030000)→0x00e7c5a0 自证通过） |
| 200 放行 | @+0xaf CMP RAX,0xc8；@+0xb5 JZ 0xe7c44d |
| defer 调用 | 错误出口 CALL RCX @+0x282（0xe7c442）；pass 出口 CALL RAX @+0x29d（0xe7c45d）——均 RDX=&funcval（闭包上下文约定） |
| 中止 | @+0x245 convT(0xfc75a0)；@+0x270 CALL RDX（fun[2]） |

## 未决问题（置信声明）
1. checkParamForModerations 内部（绑定/审核前置校验/错误码）=跨批依赖留核心子批；本批证调用契约与返回布局（溢出槽逐一核对）。
2. LatencyLog 返回值 (ret bool, err error) 在本闭包被丢弃（CALL 后无寄存器存储，直落 RET）——DWARF 签名实证（E1）。
3. 注册 URL（P08）。

## 证据分级
E1 DWARF LatencyLog/LatencyRecord 签名+symtab Wrapper 全局；E2 asm/伪代码逐坐标；E3 DB 边（DETERMINED 11 直呼+CANDIDATE ×2 defer 边）；E5 asm+伪代码+DB 三方一致+与 B7 FUNC-0xe53480 逐字节同构对照。
