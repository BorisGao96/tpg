# FUNC-0xd51ba0 — `so_model_repo.(*repo).GetResult.ClientRequestBody.func5`（sse Body 注入选项闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(*sse.Client)`（DWARF 原型：GetResult.ClientRequestBody.func5(app/pkg/r3labs/sse.Client * c)） |
| 源位 | **/go/src/app/pkg/r3labs/sse/client.go:43（decl_file）**——decl_file 与归属包分叉（同组内其他 sse 闭包判定，推断 B；身份按 binary_id+entry 归 so_model_repo） |
| 指令数 | 19（entry 0xd51ba0，排他端 0xd51be6，body 70B=0x46；asm 头部标签 0xd51be5 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=96（=0x60，pclntab 槽位口径 entry..next entry 0xd51c00，含对齐填充 26B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：堆上捕获闭包（单指针捕获 @[DX+8]），由 FUNC-0xd4f680 GetResult @0xd4ff4c opts[2 区] 装配（funcval 槽 local_8a8 存 0xd51ba0；捕获=0xd4fe86 newobject(bytes.Buffer 0x...) 的指针，buf 三词=modelParam{ptr,len,cap}），经 sse.NewClient 选项循环间接调用（MOD-038 CALL RSI @0xd2d0d7）——如实声明 |
| 出边 | 直呼 2 条：0xd51bb9→0x473cc0 runtime.gcWriteBarrier2 / 0xd51bda→0x471d40 runtime.morestack.abi0；无语义 CALL（纯字段存储）；入口含 nil 接收者强制解引用检查 |

## 语义（伪源码重建；asm+伪代码一致，E2）
```go
func(c *sse.Client) {              // c 在 RAX（0xd51baa TEST byte[RAX],AL=nil 检查）
    c.Body = capturedBody          // 0xd51bac MOV RCX,[DX+8]（捕获 *bytes.Buffer，单指针词）
                                   // 0xd51bcc MOV [RAX+0x98],RCX（写屏障 0xd51bb9/0xd51bbe/0xd51bc8）
}
```
- sse.Client.Body 布局 @0x98=*bytes.Buffer（MOD-038 FUNC-0xd2cfa0 Client 字段表：0x40 Headers / 0x80 maxBufferSize / 0x98 Body / 0xa0 Method）。
- 捕获对象由父函数构造：0xd4fe86 newobject(bytes.Buffer) 且 buf{array,len,cap}=modelParam（FUNC-0xd4f680 伪代码/asm 装配一致）——即 SSE POST 请求体=modelParam 原始字节。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| nil 检查 | 0xd51baa TEST byte ptr [RAX],AL |
| Body 写 | 0xd51bac MOV RCX,[RDX+8]；0xd51bcc MOV [RAX+0x98],RCX |
| 写屏障 | 0xd51bb0 CMP [0x22995e0],0；0xd51bb9 CALL 0x473cc0 |

## 并发面（Go 专项）
无 goroutine/锁/channel；构造期单线程写字段；静态无竞争，不作 P10。Body 指针被 SSE 客户端在读循环中消费（MOD-038：c.Body 每轮重试重写属 sse.Client 内部行为，已在 MOD-038 记录竞争面汇总待组 c 收口）。

## 未决问题
无（bytes.Buffer 复用/重试语义沿 MOD-038 未决项跟踪）。

## 证据分级
E1 symtab；E2 asm/伪代码逐坐标；E3 DB 出边 2 条 DETERMINED；E5 MOD-038 Client 布局互证（0x98=Body *bytes.Buffer）+ 父函数装配坐标。
