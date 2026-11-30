# FUNC-0xd33ae0 — `openai_model_repo.glob..func1`（modelTransport 包级变量初始化闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func() net/http.Transport *`（原型 `glob..func1(net/http.Transport * ~r0)`；stacktrace `func openai_model_repo.glob..func1() ???`；closure 标记） |
| 源位 | repo_result.go:50（DWARF decl_file/decl_line） |
| 指令数 | 39（entry 0xd33ae0，排他端 0xd33b9a=末条 JMP(5B) 端点推导，body 186B；asm 头部 "body_end(excl) 0xd33b99" 为导出器 getMaxAddress 含端值口径偏小 1（P06-CAL 定性）；master pclntab 槽位 192B=entry..next entry 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=1：FUNC-0xd40920（openai_model_repo.init）@0xd4092a（唯一调用方，≤5 全列） |
| 出边 | CALL_DIRECT 5：0x7bbaa0=http.(*Transport).Clone @0xd33b0c、0x412380=runtime.newobject @0xd33b20、0x473ce0=gcWriteBarrier @0xd33b40、0x40fa00=runtime.panicdottypeI @0xd33b8a、0x471de0=morestack_noctxt @0xd33b90；无间接调用（类型断言失败走 panic） |

## 语义（伪源码重建；asm+伪代码+ELF 数据直读三方一致，E5）
```go
var modelTransport = func() *http.Transport {          // glob..func1，repo_result.go:50
    t := http.DefaultTransport.(*http.Transport).Clone() // itab 断言 @0xd33af2-0xd33b03，失败 panicdottypeI @0xd33b8a
    t.TLSClientConfig = &tls.Config{InsecureSkipVerify: true} // newobject(tls.Config 0x10c5320) @0xd33b20；[t+0xa0]=1 @0xd33b25
    t.DialContext = hostsFirstDialContext               // funcval 0x19c1270（rodata 直读内容=0xd33ba0）→ [t+0x80] @0xd33b65-0xd33b6c
    return t
}()                                                     // 结果由 init 存全局 modelTransport @0x2262b38
```
- 类型断言对象：`net_http_DefaultTransport` 全局 @0x22426d0（.data，ELF 直读 itab=0x1af7200/*Transport→RoundTripper，data=0x2255720），断言目标类型描述符 @0x1af7200 一致（0xd33af9 `LEA RDX,[0x1af7200]`）。
- 断言失败路径（0xd33b7c）：RBX=[0x1af7208]（*Transport 类型）、RCX=0xfa3720（RoundTripper 接口类型）→ runtime.panicdottypeI。
- 写屏障模式：0xd33b33 `CMP [0x22995e0],0` 为 runtime.writeBarrier 标志；wb 分支内 R11 缓冲存 3 字（新 tls.Config、旧 TLSClientConfig=[t+0xa0]、旧 DialContext=[t+0x80]），实际存储 [t+0xa0]=新配置、[t+0x80]=0x19c1270（0xd33b5e/0xd33b6c）。
- funcval 自证：0x19c1268=0xd40960（GetResult.ClientRequestMethodPost.func2）、0x19c1270=0xd33ba0（本组 hostsFirstDialContext），ELF .rodata 直读（E1+E5）。

## 协议语义（OpenAI 模型拨号链角色）
包装配期一次性构造共享 HTTP RoundTripper：克隆 net/http 默认 Transport 并做两处改动——(1) 关闭 TLS 证书校验（InsecureSkipVerify=true，内网/私有化端点自签证书场景）；(2) 把拨号函数替换为 hostsFirstDialContext（本机组 FUNC-0xd33ba0），使所有 OpenAI 模型出站连接优先按 /etc/hosts 本地映射解析主机后直连。产物存入包级全局 `modelTransport`（@0x2262b38），GetResult 在 0xd347b0 读取并装入每请求 `http.Client{Transport: modelTransport}`（sse Client.Connection）。

## 闭包谱系
`glob..func1` = 包级 func 字面量（var 初始化式），无捕获（无闭包上下文读取，`_context` 仅作占位形参）；由包 init（FUNC-0xd40920）在装配期同步调用。归属包 openai_model_repo，decl_file repo_result.go:50，无 decl_file 分叉。

## 并发面
无 goroutine、无锁、无 channel。仅在包 init（单线程装配期）执行一次；写入对象（克隆 Transport、tls.Config）此后只读（GetResult/so_model_repo 侧读取），静态无竞争，不构成 P10 候选。

## 未决项
无（tls.Config 偏移 0xa0=InsecureSkipVerify、Transport 偏移 0x80=DialContext/0xa0=TLSClientConfig 按 Ghidra DWARF 应用类型记录，与 asm 存储位互证）。
