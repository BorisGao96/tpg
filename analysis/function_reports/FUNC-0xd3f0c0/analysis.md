# FUNC-0xd3f0c0 — `openai_model_repo.(*repo).RetrieveFile.func1`（deferred res.Body.Close 闭包，非 200 分支）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo).RetrieveFile.func1()`（DWARF prototype：无参无返编译器闭包） |
| 源位 | repo_result.go:708（DWARF decl） |
| 指令数 | 22（entry 0xd3f0c0，排他端 0xd3f103=funcs_full.tsv end 列；asm 头部 body_end(excl) 0xd3f102 恒小 1 禁用），body 0x43=67B；pclntab 槽位 0xd3f0c0..0xd3f120=96B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd3f120（DeleteFile，组 d） |
| 入边 | 0 条 CALL_DIRECT；唯一引用：RetrieveFile（FUNC-0xd3e520，组 d）非 200 分支 defer 记录（asm @0xd3e8ed `LEA RSI,[0xd3f0c0]`，defer 记录 @RSP+0x158，open-coded deferBits 字节 [RSP+0x47]=1 @0xd3e91c） |
| 出边 | 1 条 CALL_DIRECT（morestack）；另有 1 条间接调用：`CALL [itab+0x18]`（res.Body.Close()） |

## 语义（伪源码重建；E2/E5）
```go
// RetrieveFile 非 200 分支内：defer func() { res.Body.Close() }()   // repo_result.go:708
func1(_closure) {
    if g._panic != nil && g._panic.argp == &frame { g._panic.argp = ... } // 编译器 open-coded defer 序言
    res.Body.Close()   // 捕获槽1=io.ReadCloser itab（fun[0]=Close@+0x18），槽2=res.Body.data
}
```
- 捕获证据（父函数 asm，跨组只读核对）：0xd3e8b2 `CMP [RAX+0x10],0xc8`（StatusCode==200 → JZ 0xd3ec71 走 func2）；非 200 落入 0xd3e8c6 起：`MOV RDX,[RAX+0x40]`/`MOV RCX,[RAX+0x48]` = res.Body{tab,data}（net/http.Response.Body 偏移 0x40/0x48），0xd3e8ed 写入 fn=0xd3f0c0，0xd3e8fc/0xd3e904 写入捕获 iface（E2）。
- 与 RetrieveFile.func2（0xd3f060）、UploadFile.func1/func2 指令体同构（同一 defer 模式的四实例之一）。

## 并发面
- defer 栈上执行，无并发暴露，无静态竞争嫌疑。

## 未决项
1. RetrieveFile 本体语义归组 d（FUNC-0xd3e520 报告），本文件仅覆盖闭包；2. 动态 itab 地址运行时分配，不影响语义（推断）。

## 证据分级
E1 DWARF（行号 708）；E2 asm 逐坐标（含父函数 defer 构造段）；E3 DB + 间接边；E5 与 RetrieveFile/UploadFile 同构闭包交叉印证。
