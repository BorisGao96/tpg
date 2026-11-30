# FUNC-0xd54800 — `so_model_repo.(*repo).GetResult.ClientRequestMethodPost.func2`（sse POST 方法注入选项闭包，GENERATED 归属范围外如实声明）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(*sse.Client)`（DWARF 原型：GetResult.ClientRequestMethodPost.func2(app/pkg/r3labs/sse.Client * c)；closure 形参 RAX=receiver） |
| 源位 | **/go/src/app/pkg/r3labs/sse/client.go:31（decl_file）**——decl_file 与归属包分叉（E1/E4 钉扎点）：符号/包路径=so_model_repo，闭包源声明在 app 内 vendored sse fork；命名 `Caller.<工厂函数>.funcN` 为编译器对被内联工厂返回闭包的改名（沿 B17 openai_model_repo 同型实例 FUNC-0xd40960 判定，推断 B）；二进制身份按 binary_id+entry 归 so_model_repo（AGENTS §4.2） |
| 指令数 | 18（entry 0xd54800，排他端 0xd5484e，body 78B=0x4E；asm 头部标签 0xd5484d 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=96（=0x60，pclntab 槽位口径 entry..next entry 0xd54860，含对齐填充 18B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：本函数为**零捕获静态闭包**——.rodata funcval @0x19c0a48 直读内容=0xd54800（E1+E5，与 B17 openai 同型 funcval @0x19c1268→0xd40960 同构）；由 FUNC-0xd4f680 GetResult @0xd4ff5c（opts[3] 装配）传入 sse.NewClient（0xd4ff60 CALL 0xd2cfa0），在 NewClient 选项循环经 funcval 间接调用（MOD-038：CALL RSI @0xd2d0d7），非直呼——如实声明 |
| 出边 | 直呼 2 条：0xd54825→0x473ca0 runtime.gcWriteBarrier1 / 0xd54842→0x471de0 runtime.morestack_noctxt.abi0（栈守卫 JBE 0xd5483d）；无语义调用（纯字段存储） |

## 语义（伪源码重建；asm+伪代码一致，E2；与 B17 同型实例指令级同构）
```go
func(c *sse.Client) {          // c 在 RAX；零捕获（静态 funcval，无 DX 上下文）
    c.Method = "POST"          // [RAX+0xa8]=4（len）@0xd5480a；[RAX+0xa0]=&"POST"（4B @0x10e9ef7，ELF 直读）@0xd5482d-0xd54834
}                              // 指针字存储带写屏障 0x473ca0 @0xd5481e-0xd5482a
```
- sse.Client.Method 布局 @0xa0（MOD-038 FUNC-0xd2cfa0：NewClient 默认写 "GET"@0x10e9364 同偏移），本闭包改写为 "POST"——SSE 默认 GET 的唯一运行时覆盖点。
- 分类说明：pclntab/DWARF 归 GENERATED 性质的编译器生成闭包包装，但按 AGENTS §4.2 二进制身份归 so_model_repo 符号空间；范围外定性如实声明，不设过度解读。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Method len | 0xd5480a MOV qword [RAX+0xa8],0x4 |
| Method ptr | 0xd5482d LEA RCX,[0x10e9ef7]（4B="POST" 直读）→0xd54834 MOV [RAX+0xa0],RCX |
| 写屏障 | 0xd54815 CMP [0x22995e0],0；0xd54825 CALL 0x473ca0 |
| 静态 funcval | .rodata 0x19c0a48 → 0xd54800（8B 指针直读）；GetResult opts[3] @0xd4ff5c LEA |

## 并发面（Go 专项）
无 goroutine/锁/channel；构造期单线程写字段，SSE 连接 goroutine 的读取经 NewClient→SubscribeWithContext 创建序 happens-before；静态无竞争，不作 P10（沿 B17 同型判定）。

## 未决问题
无（与 B17 FUNC-0xd40960 同型闭环；差异仅 entry/坐标）。

## 证据分级
E1 symtab/funcval 符号；E2 asm/伪代码逐坐标；E3 DB 出边 2 条 DETERMINED；E5 ELF 直读（"POST" 4B、funcval 0x19c0a48）+ B17/MOD-038 同型互证。
