# FUNC-0xd40920 — `openai_model_repo.init`（包初始化：modelTransport 装配）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func init()`（DWARF 原型 void openai_model_repo.init(void)） |
| 源位 | repo_result.go:57（DWARF decl_line） |
| 指令数 | 16（entry 0xd40920，排他端 0xd4095b=末条 JMP(5B) 推导，body 59B；asm 头部标签 0xd4095a 含端口径偏小 1（P06-CAL）；pclntab 槽位 64B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；由 Go runtime 包初始化流程（runtime.doInit 链）经 pclntab inittask 调度，无源码级调用方 |
| 出边 | CALL_DIRECT 2：0xd33ae0=glob..func1 @0xd4092a、0x473cc0=gcWriteBarrier3 @0xd40938；morestack_noctxt 0x471de0 @0xd40954（栈守卫 JBE 0xd40954） |

## 语义（伪源码重建；asm+ELF 数据直读一致，E5）
```go
func init() {
    modelTransport = glob..func1()      // CALL 0xd33ae0 @0xd4092a → 返回 *http.Transport（RAX）
}                                       // 写全局 modelTransport @0x2262b38 @0xd4094b，写屏障 0x473cc0 @0xd40938
```
- 全局 modelTransport @0x2262b38（.bss，8B 指针）：GetResult @0xd347b0 以 `MOV RDX,[0x2262b38]` 读取装入每请求 http.Client.Transport（itab 0x1af7200 静态配对）。
- DefaultTransport 全局 @0x22426d0（.data）由 glob..func1 内断言读取（见 FUNC-0xd33ae0 报告）。

## 协议语义（装配链角色）
OpenAI 模型仓储的进程级装配步：把"克隆默认 Transport + 关闭 TLS 校验 + hostsFirstDialContext 拨号"的共享 RoundTripper 挂到包全局，供 GetResult/GetResultNotStream/GetEmbeddingResult/GetImagesGenerationsResult 等（间接经 modelTransport 读取）复用。包 init 在 runtime 单线程初始化期执行，先于任何请求处理。

## 闭包谱系
非闭包；对 glob..func1（repo_result.go:50 var 初始化闭包）构成唯一直接入边。

## 并发面
runtime init 期单线程执行；写入的全局此后只读（GetResult 族读取）；无同步需求，无 goroutine/channel/锁。静态无竞争，不作 P10。

## 未决项
无（defaultDialer 的初始化不在本 init 内，见 FUNC-0xd33ba0 未决 1）。
