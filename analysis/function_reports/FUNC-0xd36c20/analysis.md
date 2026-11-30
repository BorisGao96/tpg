# FUNC-0xd36c20 — `(*repo).GetResult.ClientRequestBody.func7`（sse 请求体注入闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func(*sse.Client)`（原型 `GetResult.ClientRequestBody.func7(app/pkg/r3labs/sse.Client * c)`；closure 标记） |
| 源位 | **client.go:43（decl_file=/go/src/app/pkg/r3labs/sse/client.go）**——decl_file 与归属包分叉（E1/E4 钉扎点）：符号/包路径=openai_model_repo，闭包类型声明在 vendored sse 包；命名形如 `Caller.<工厂函数>.funcN` 为 Go 编译器对被内联工厂函数（sse 包 ClientRequestBody 类构造器）返回闭包的改名（推断 B）；二进制身份按 binary_id+entry 归 openai_model_repo（AGENTS §4.2） |
| 指令数 | 19（entry 0xd36c20，排他端 0xd36c66=末条 JMP(5B) 推导，body 70B；asm 头部标签 0xd36c65 含端口径偏小 1（P06-CAL）；pclntab 槽位 96B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；经 funcval 引用：GetResult @0xd346e6（`LEA R8,[0xd36c20]` 装闭包 ctx @[RSP+0x498]，ctx[+0x08]=*bytes.Buffer @0xd346f5）→ opts[5]（0xd34767 `LEA R8,[RSP+0x498]` → `[RSP+0x5e8]`）→ sse.NewClient 选项循环 `CALL RSI` @0xd2d0d7（MOD-038） |
| 出边 | CALL_DIRECT 1：0x471d40=runtime.morestack.abi0 @0xd36c5a；gcWriteBarrier3 @0xd36c39 |

## 语义（伪源码重建；asm+伪代码一致，E2）
```go
func(c *sse.Client) {          // c 在 RAX；闭包 ctx：+0x00 code=0xd36c20、+0x08 body *bytes.Buffer
    c.Body = body              // [RAX+0x98]=ctx[+0x08]（sse.Client.Body，MOD-038 布局 @0x98）@0xd36c4c
}                              // TEST byte [RAX],AL nil 守卫 @0xd36c2a；写屏障 0x473cc0 @0xd36c39
```
- 捕获的 body 在 GetResult 侧装配：`bytes.NewBuffer(paramBytes)`（newobject bytes.Buffer 0x100a7e0 @0xd34699，buf.ptr/len/cap = modelParam @0xd3469e-0xd346d9）。

## 协议语义（SSE 客户端请求体注入）
sse.NewClient 选项闭包（ClientRequestBody 工厂内联实例）：把 OpenAI 聊天补全请求 JSON（modelParam，responsibility 模型在 Saas 模式下经 Model="responsibility" 改写重编码）挂到 Client.Body；sse request() 构造 POST 请求时读该 Body（MOD-038 FUNC-0xd2ddc0），配合 func2 的 Method="POST"。

## 闭包谱系
父：GetResult（opts 装配区 0xd346dd-0xd34794）；闭包本体 decl_file=sse client.go:43（分叉，见上）；捕获 *bytes.Buffer 1 字。同族参考：so_model_repo.(*repo).GetResult.ClientRequestBody.func5 为另一调用方同型实例。

## 并发面
无 goroutine/锁/channel；写 c.Body 在构造期（GetResult goroutine），request() 读取经 goroutine 创建 happens-before；bytes.Buffer 此后由 sse 侧单 goroutine 使用（request 前重置/读出，MOD-038）。静态无竞争，不作 P10。

## 未决项
1. sse client.go 工厂函数（ClientRequestBody 等）未单独导出/分析（推断已被完全内联）；上游无此 API，属本地 fork 增强（E4 推断 B）。
