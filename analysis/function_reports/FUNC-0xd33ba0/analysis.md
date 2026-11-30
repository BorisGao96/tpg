# FUNC-0xd33ba0 — `openai_model_repo.hostsFirstDialContext`（/etc/hosts 优先拨号）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func hostsFirstDialContext(context.Context ctx, string network, string addr) (net.Conn, error)`（原型逐参列出 ctx/network/addr/~r0/~r1） |
| 源位 | repo_result.go:62（DWARF） |
| 指令数 | 93（entry 0xd33ba0，排他端 0xd33d71=末条 JMP(5B) 推导，body 465B；asm 头部标签 0xd33d70 含端口径偏小 1（P06-CAL）；pclntab 槽位 480B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=0；函数经静态 funcval 0x19c1270（.rodata 直读内容=0xd33ba0，E1+E5）被 glob..func1 装入 Transport.DialContext（FUNC-0xd33ae0 @0xd33b6c），由 net/http 拨号路径间接调用 |
| 出边 | CALL_DIRECT：0x571620=net.SplitHostPort @0xd33be5、0xd33d80=lookupLocalHosts @0xd33c00、0x407c80=bytealg.IndexByteString @0xd33c37、0x4595e0=concatstring4 @0xd33c80、0x459520=concatstring3 @0xd33ca9、0x55e240=net.(*Dialer).DialContext ×2 @0xd33ce0/0xd33d20、0x471de0=morestack_noctxt @0xd33d49 |

## 语义（伪源码重建；asm+伪代码一致，E5）
```go
func hostsFirstDialContext(ctx context.Context, network, addr string) (net.Conn, error) {
    host, port, err := net.SplitHostPort(addr)            // 0xd33be5；err!=nil → JNZ 0xd33ceb 直拨
    if err != nil {
        return defaultDialer.DialContext(ctx, network, addr) // 全局 defaultDialer @0x2242168（.data）→ CALL 0x55e240 @0xd33d20
    }
    if ip := lookupLocalHosts(host); ip != "" {           // 0xd33c00；空串保持原 addr
        if strings.IndexByte(ip, ':') < 0 {               // 0xd33c37；[RSP+0x18]<0 → 0xd33c87
            addr = ip + ":" + port                        // concatstring3(nil, ip, ":", port) @0xd33ca9（":" 1B @0x1aedc30）
        } else {
            addr = "[" + ip + "]:" + port                 // concatstring4(nil, "[", ip, "]:", port) @0xd33c80（"[" @0x1aedc68，"]:" 2B @0x10e8e3f）
        }
    }
    return defaultDialer.DialContext(ctx, network, addr)  // 0xd33ce0
}
```
- IPv4/IPv6 分支判定：IndexByteString(ip, ':') 结果入栈 [RSP+0x18]，`JL 0xd33c87` 取无括号拼接（0xd33c49）；带冒号（IPv6 字面量）走 "["…"]:" 包裹（0xd33c51-0xd33c85）。
- 寄存器存根：ctx/network/addr 三参 + SplitHostPort 返回值先落栈（0xd33bb2-0xd33bd7），供两处 DialContext 复用。

## 协议语义（OpenAI 模型出站拨号链）
modelTransport（FUNC-0xd33ae0）注入的 DialContext 实现：对形如 host:port 的目标先查 /etc/hosts 本地映射（lookupLocalHosts，FUNC-0xd33d80），命中则改写地址为映射 IP（IPv6 加方括号）后用包级 defaultDialer 直连，未命中/解析失败保持原地址直连。协议语义=SSE 连接建立前的地址改写层，服务私有化部署把模型域名固定到内网 IP 的场景。

## 闭包谱系
非闭包：包级普通函数；仅以静态 funcval（0x19c1270，无捕获 8B funcval）被引用。

## 并发面
无 goroutine/锁/channel；无共享可变状态（defaultDialer 只读）。每次拨号独立读 /etc/hosts，与 glob..func1 的只读装配无交叉；静态无竞争，不作 P10。

## 未决项
1. defaultDialer（@0x2242168）的字段初值（超时/keepalive 参数）属包级另一初始化路径，本组未覆盖（repo_result.go:57 init 仅 16 指令、只写 modelTransport，defaultDialer 初值应为零值 Dialer——推断 B，未逐字段核验）。
