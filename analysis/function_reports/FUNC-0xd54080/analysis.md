# FUNC-0xd54080 — `so_model_repo.(*repo).GetResultNotStream.func1.1`（open-coded defer Body.Close 闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（DWARF 原型：GetResultNotStream.func1.1()；closure，捕获 {resp.Body iface tab@DX+8, data@DX+0x10}） |
| 源位 | **组表/pcfile：/go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:328；DWARF decl_file=null、decl_line=null（dwarf_function_sources.json per_function_map["0x54080"]）——双口径分歧按 B18 纪律注记：DWARF DIE 无 decl 行，pcfile 行号 328 唯一可用；metadata 沿组表值** |
| 指令数 | 22（entry 0xd54080，排他端 0xd540c3，body 67B=0x43；asm 头部标签 0xd540c2 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=96（=0x60，pclntab 槽位口径 entry..next entry 0xd540e0，含对齐填充 29B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：本闭包由 func1（FUNC-0xd538c0）以 open-coded defer 注册（funcval 槽 local_30 存 0xd54080 + resp.Body iface 捕获），在 func1 两条退出路径被内联直调（伪代码 `(**local_18)()`：0xd53e7b/0xd53ec8 区域 CALL RAX；open-coded defer 的内联展开+deferreturn 双路）——DB 无此类边，如实声明 |
| 出边 | 直呼 1 条：0xd540ab→0x471d40 runtime.morestack.abi0；间接 1 条：0xd540a3 CALL RCX=[captured tab+0x18]（iface fun[0]） |

## 语义（伪源码重建；asm+父函数调用形态一致，E2/E5）
```go
// repo_result.go:328（pcfile；DWARF decl null——见身份段分歧注记）
func() {
    resp.Body.Close()   // 0xd54097 MOV RCX,[RDX+8]（Body.tab）；0xd5409b MOV RAX,[RDX+0x10]（Body.data）；0xd5409f MOV RCX,[RCX+0x18]=itab.fun[0]；0xd540a3 CALL RCX（receiver=RAX）
}                       // 返回值丢弃（Close() error 不消费）
```
- **open-coded defer 帧簿记**（0xd5408e-0xd540c1）：`MOV R12,[R14+0x20]`（g._panic）；TEST/JNZ 慢路径；`CMP [R12],R13` 匹配当前帧（R13=RSP+0x18）→ 命中则 `MOV [R12],RSP`（panic.deferreturn 指针回写）后继续正常体——这是编译器为 open-coded defer 生成闭包的标准 panic 帧更新序，证明 defer 注册形态。
- fun[0]=Close 的定性：io.ReadCloser 方法字典序 Close<Read → fun[0]=Close；与父函数证据互证——func1 在 StatusCode!=200 分支显式内联调用 `(*local_28->fun[0])(body)`（同 fun[0]、同 receiver=Body.data，0xd53e00 CALL RDX），两处同为 body 清理语义（HYPOTHESIS→经父调用形态收敛为 VERIFIED：捕获 iface 的 fun[0] 无参调用且返回值丢弃）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| panic 帧簿记 | 0xd5408e MOV R12,[R14+0x20]；0xd540b2-0xd540bd LEA R13,[RSP+0x18]/CMP/MOV [R12],RSP |
| 捕获读取 | 0xd54097/0xd5409b [RDX+8]/[RDX+0x10] |
| Close 调用 | 0xd5409f MOV RCX,[RCX+0x18]；0xd540a3 CALL RCX |
| 父函数注册 | FUNC-0xd538c0 funcval 槽 local_30（伪代码 local_18=&local_30） |
| 父函数内联调用点 | FUNC-0xd538c0 两条 ReadAll 退出路径 CALL RAX（0xd53e7b/0xd53ec8）+ 200 状态检查分支直调 fun[0]（0xd53e00） |

## 并发面（Go 专项）
无锁/goroutine/channel；defer 形态=open-coded（内联展开，非 deferproc）；Close 与 ReadAll 同 goroutine 顺序执行（defer 于 ReadAll 之后注册：200 分支的直调 Close 先于 defer 注册点，源码顺序如实呈现）；静态无竞争，不作 P10。

## 未决问题
1. DWARF decl_file/decl_line 为 null 的原因（编译器对 open-coded defer 闭包的 DIE 省略或 pgos 修剪）未进一步考证——不影响 pcfile 口径唯一性，仅登记差异。

## 证据分级
E1 symtab（morestack.abi0）；E2 asm/伪代码逐坐标；E3 DB 出边 1 条 DETERMINED + 父函数调用形态；E5 g._panic 帧簿记序（编译器行为特征）+ io.ReadCloser 方法字典序 + 父函数直调 fun[0] 互证；DWARF 双口径分歧注记（decl null vs pcfile:328）。
