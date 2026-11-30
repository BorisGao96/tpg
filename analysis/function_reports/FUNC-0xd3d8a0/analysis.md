# FUNC-0xd3d8a0 — `openai_model_repo.(*repo).UploadFile.func2`（deferred res.Body.Close 闭包，200 分支）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo).UploadFile.func2()`（DWARF prototype：无参无返编译器闭包） |
| 源位 | repo_result.go:642（DWARF decl） |
| 指令数 | 22（entry 0xd3d8a0，排他端 0xd3d8e3=funcs_full.tsv end 列；asm 头部 body_end(excl) 0xd3d8e2 恒小 1 禁用），body 0x43=67B；pclntab 槽位 0xd3d8a0..0xd3d900=96B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd3d900（UploadFile.func1） |
| 入边 | 0 条 CALL_DIRECT；唯一引用：父函数 UploadFile 200 分支 defer 记录（asm @0xd3d4be `LEA RBX,[0xd3d8a0]`，deferprocStack @0xd3d4f2） |
| 出边 | 1 条 CALL_DIRECT（morestack）；另有 1 条间接调用：`CALL [itab+0x18]`（res.Body.Close()） |

## 语义（伪源码重建；E2/E5）
```go
// UploadFile 200 分支内：defer func() { res.Body.Close() }()   // repo_result.go:642
func2(_closure) {
    if g._panic != nil && g._panic.argp == &frame { g._panic.argp = ... } // 编译器 open-coded defer 序言
    res.Body.Close()   // 捕获槽1=io.ReadCloser itab，槽2=res.Body.data
}
```
- 捕获证据：UploadFile asm @0xd3d4be-0xd3d4ed 将 fn=0xd3d8a0 与 res.Body iface 写入 [RSP+0x208] defer 记录（伪代码 local_50/pvStack_48=Body.tab/data，200 分支）（E2）。
- 与 func1（0xd3d900）指令体同构；两个闭包分属 200/非 200 分支，路径互斥，res.Body 恰好 Close 一次。

## 并发面
- 同 func1：defer 栈上执行，无并发暴露，无静态竞争嫌疑。

## 未决项
同 func1（动态 itab 地址不固定；序言为编译器行为）。

## 证据分级
E1 DWARF（行号 642）；E2 asm 逐坐标；E3 DB + 间接边；E5 与 UploadFile 伪代码交叉。
