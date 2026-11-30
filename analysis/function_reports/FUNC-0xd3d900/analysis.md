# FUNC-0xd3d900 — `openai_model_repo.(*repo).UploadFile.func1`（deferred res.Body.Close 闭包，非 200 分支）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo).UploadFile.func1()`（DWARF prototype：无参无返编译器闭包；Golang signature 标注 closure） |
| 源位 | repo_result.go:633（DWARF decl） |
| 指令数 | 22（entry 0xd3d900，排他端 0xd3d943=funcs_full.tsv end 列；asm 头部 body_end(excl) 0xd3d942 恒小 1 禁用），body 0x43=67B；pclntab 槽位 0xd3d900..0xd3d960=96B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd3d960（ListFiles，组 d） |
| 入边 | 0 条 CALL_DIRECT；唯一引用：父函数 UploadFile 经 defer 记录 funcval（asm @0xd3d0de `LEA RBX,[0xd3d900]`，存入 [RSP+0x220] defer 记录，0xd3d115 deferprocStack 调用） |
| 出边 | 1 条 CALL_DIRECT（morestack）；另有 1 条**间接调用**：`CALL [itab+0x18]`（@0xd3d8cb 类似体，见语义）——itab fun[0] 单方法接口动态派发 |

## 语义（伪源码重建；E2/E5）
```go
// UploadFile 非 200 分支内：defer func() { res.Body.Close() }()   // repo_result.go:633
func1(_closure) {
    // 编译器生成的 panic.argp 修正前置（open-coded defer 标准序言）：
    if g._panic != nil && g._panic.argp == &frame { g._panic.argp = ... } // CURRENT_G._panic 比较
    res.Body.Close()   // (**code**)(closure[1]+0x18)(closure[2])：捕获槽1=io.ReadCloser itab（fun[0]=Close @+0x18），槽2=res.Body.data
}
```
- 捕获证据：UploadFile asm @0xd3d0de-0xd3d0f5 将 fn=0xd3d900 与捕获 iface {RCX, RDX} 写入 defer 记录；RCX/RDX 此刻= `res.Body`（net/http.Response.Body iface，伪代码 local_38/pvStack_30 直接标注）（E2）。
- itab+0x18 = 接口第 1 个方法槽（itab 头 24B：Inter/_type/hash+pad），与 io.ReadCloser 的 `Close() error` 单方法位置一致（E2+结构推断）。
- 与 func2（0xd3d8a0）指令体逐字节同构，仅 DWARF 行号（633 vs 642）与父函数引用点不同。

## 并发面
- 闭包仅经 defer 在父函数栈上执行，无并发暴露；res.Body.Close() 幂等性由 net/http 保证（body 关闭后重复 Close 返回 nil/error 不 panic）。静态无竞争嫌疑。

## 未决项
1. 捕获的动态类型恒为 *http.body（io.ReadCloser 具体实现）；itab 运行时地址未固定（RUNTIME itab 常规堆载），不影响语义（推断）。2. panic.argp 修正序言的编译器背景属 Go 1.21 通用行为，非业务语义，重建时无需手写。

## 证据分级
E1 DWARF（行号 633）；E2 asm 逐坐标（funcval LEA、deferprocStack、itab+0x18 间接调用）；E3 DB（入 0 出 1 + 间接边）；E5 与 UploadFile 伪代码交叉（捕获对象=res.Body）。
