# FUNC-FUNC-0xd36d00 — `(*repo).GetResult.ClientRequestHeader.func5`（sse 头注入闭包：360GPT-Organization）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func(*sse.Client)`（原型 `GetResult.ClientRequestHeader.func5(app/pkg/r3labs/sse.Client * c)`；closure 标记） |
| 源位 | **client.go:37（decl_file=/go/src/app/pkg/r3labs/sse/client.go）**——decl_file 与归属包分叉（E1/E4 钉扎点）：函数符号/包路径=openai_model_repo（pclntab 前缀），闭包类型声明在 vendored sse 包；命名形如 `Caller.<工厂函数>.funcN` 为 Go 编译器对**被内联工厂函数**（sse 包 ClientRequestHeader 类构造器）返回闭包的改名（推断 B，与 so_model_repo 同型闭包旁证）；二进制函数身份按 binary_id+entry 归 openai_model_repo（AGENTS §4.2） |
| 指令数 | 33（entry 0xd36d00，排他端 0xd36d7f=末条 JMP(5B) 推导，body 127B；asm 头部标签 0xd36d7e 含端口径偏小 1（P06-CAL）；pclntab 槽位 128B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；经 funcval 引用：GetResult @0xd345ed（`LEA RCX,[0xd36d00]`）（ctx @[RSP+0x518..0x538] 装闭包 ctx @[RSP+0x518..0x538]（0xd345d2-0xd3462f：code=0xd36d00、key ptr/len、value ptr/len））→ opts[3] 于 `[RSP+0x5d8]` @0xd34747 → sse.NewClient 选项循环 `CALL RSI` @0xd2d0d7（MOD-038） |
| 出边 | CALL_DIRECT 2：0x417e60=runtime.mapassign_faststr @0xd36d33、0x471d40=runtime.morestack.abi0 @0xd36d73；gcWriteBarrier3 @0xd36d51 |

## 语义（伪源码重建；asm+伪代码一致，E2；捕获值 E1 ELF 直读）
```go
func(c *sse.Client) {                       // c 在 RAX；闭包 ctx：+0x00 code、+0x08/+0x10 key="360GPT-Organization"(19B@0x110200c)、+0x18/+0x20 value=strconv.FormatInt(intid.RealOrgIdInt(c), 10)（0xd1aee0 @0xd345c3 + FormatInt 0x48d160 @0xd345cd）
    c.Headers[key] = value                  // RBX=[RAX+0x40]（sse.Client.Headers，MOD-038 布局 @0x40）@0xd36d1f
}                                           // mapassign_faststr(map_string_string 0xf8c260) @0xd36d33；值存储带写屏障 @0xd36d38-0xd36d6d
```
- GetResult 装配：ctx @[RSP+0x518..0x538]（0xd345d2-0xd3462f：code=0xd36d00、key ptr/len、value ptr/len）（0xd345d2-0xd3462f），opts[3] 于 `[RSP+0x5d8]` @0xd34747。

## 协议语义（SSE 客户端头注入）
sse.NewClient 选项闭包（ClientRequestHeader 工厂内联实例）：把 `360GPT-Organization` 头写入 Client.Headers，供 sse request() 构造 HTTP 请求头（MOD-038 FUNC-0xd2ddc0）。构造期同步执行一次，在 SubscribeWithContext 之前。

## 闭包谱系
父：GetResult（repo_result.go，opts 装配区 0xd344ce-0xd34794）；闭包本体 decl_file=sse client.go:37（分叉，见上）；捕获 key/value 两字符串。同族=ClientRequestHeader 工厂的 4 个内联实例：func3（Content-Type）/func4（Authorization）/func5（360GPT-Organization）/func6（u-request-id），本函数为其中之一。

## 并发面
无 goroutine/锁/channel；写 c.Headers 发生在 NewClient 选项循环（GetResult goroutine），后续 request() 读 Headers 经 goroutine 创建（newproc）建立 happens-before；静态无竞争，不作 P10。

## 未决项
1. sse client.go 工厂函数（ClientRequestHeader 等）本身未单独导出/分析（其独立函数体不在函数清单，推断已被完全内联）；上游 r3labs/sse v2 无此 API，属本地 fork 增强（E4 推断 B，MOD-038 溯源一致）。
