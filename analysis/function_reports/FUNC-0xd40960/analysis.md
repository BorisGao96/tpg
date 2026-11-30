# FUNC-0xd40960 — `(*repo).GetResult.ClientRequestMethodPost.func2`（sse POST 方法注入闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func(*sse.Client)`（原型 `GetResult.ClientRequestMethodPost.func2(app/pkg/r3labs/sse.Client * c)`；closure 标记） |
| 源位 | **client.go:31（decl_file=/go/src/app/pkg/r3labs/sse/client.go）**——decl_file 与归属包分叉（E1/E4 钉扎点）：符号/包路径=openai_model_repo，闭包类型声明在 vendored sse 包；命名形如 `Caller.<工厂函数>.funcN` 为 Go 编译器对被内联工厂函数（sse 包 ClientRequestMethodPost 类构造器）返回闭包的改名（推断 B）；二进制身份按 binary_id+entry 归 openai_model_repo（AGENTS §4.2） |
| 指令数 | 18（entry 0xd40960，排他端 0xd409ae=末条 JMP(5B) 推导，body 78B；asm 头部标签 0xd409ad 含端口径偏小 1（P06-CAL）；pclntab 槽位 96B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；**零捕获静态 funcval**：.rodata funcval @0x19c1268 直读内容=0xd40960（E1+E5），由 GetResult @0xd34718（`LEA R8,[0x19c1268]`）作 opts[0] 传入 sse.NewClient，选项循环 `CALL RSI` @0xd2d0d7 间接调用（MOD-038） |
| 出边 | CALL_DIRECT 1：0x473ca0=gcWriteBarrier2 @0xd4097e；morestack.abi0 0x471de0 @0xd409a2（栈守卫 JBE 0xd4099d）；无常规调用（纯字段存储） |

## 语义（伪源码重建；asm+伪代码一致，E2）
```go
func(c *sse.Client) {          // c 在 RAX；零捕获（静态 funcval，无闭包上下文）
    c.Method = "POST"          // [RAX+0xa8]=4（len）@0xd4096a；[RAX+0xa0]=&"POST"(4B@0x10e9ef7，ELF 直读) @0xd4098d-0xd40994
}                              // 指针字存储带写屏障 0x473ca0 @0xd4097e
```
- sse.Client.Method 布局 @0xa0（MOD-038 FUNC-0xd2cfa0 报告：NewClient 默认写 "GET"@0x10e9364 同偏移），本闭包把它改写为 "POST"——SSE 默认 GET 的唯一运行时覆盖点。

## 协议语义（SSE 请求方法注入）
sse.NewClient 选项闭包（ClientRequestMethodPost 工厂内联实例）：把 HTTP 方法置为 POST，使 OpenAI chat/completions 请求以 POST + Body（func7 注入）发出。构造期同步执行一次。

## 闭包谱系
父：GetResult（opts 装配区 0xd346dd-0xd34794，opts[0]）；decl_file=sse client.go:31（分叉，见上）；无捕获。so_model_repo.(*repo).GetResult.ClientRequestMethodPost 为同型实例（本组未覆盖，funcs_full 有其条目）。

## 并发面
无 goroutine/锁/channel；构造期单线程写字段，request() 读取经 goroutine 创建 happens-before；静态无竞争，不作 P10。

## 未决项
无。
