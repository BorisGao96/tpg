# FUNC-0xa5dde0 — `cache.redisConnect`（go-redis 连接工厂 + Ping 探活）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func redisConnect(cfg configs.RedisConfig) (*redis.Client, error)`（DWARF 形参：cfg(80B 值传)/~r0 */redis.Client/~r1 error；局部 dt/rt time.Duration@82/83、client@90、err@101） |
| 源位 | redis.go:81（DWARF decl_line 81） |
| 指令数 | 76（entry 0xa5dde0，排他端 0xa5df2f（末条 `JMP` @0xa5df2a 长 5），body 335B=0x14f；function_master.function_size=352（=0x160，pclntab 槽位口径 entry..next entry 0xa5df40，含对齐填充），两口径并存已声明） |
| 调用方 | cache.New @0xa5dc60（DB 入边=2：0xa5dcd3、0xa5dd33，均 CALL_DIRECT） |
| 出边 | CALL_DIRECT：0x412380 newobject、0x9ab460 go-redis NewClient、0x97b400 cmdable.Ping、0xa57240 github.com/pkg/errors.Wrap、0x473ca0/0x473cc0 gcWriteBarrier1/2、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译+ELF 直读一致，E5）
```go
func redisConnect(cfg configs.RedisConfig) (*redis.Client, error) {
    opt := new(redis.Options)                     // 0xa5de0c LEA RAX,[0x10bafe0]（224B kind25 描述符名 redis.Options）+ 0xa5de13 newobject
    opt.Addr = cfg.Addr                           // ptr 0xa5de59 `MOV [RAX+0x10],RDX`、len @0xa5de22 `MOV [RAX+0x18],RCX`（写屏障包裹）
    opt.Password = cfg.Pass                       // 0xa5de7c [RAX+0x40]=ptr、0xa5de67 [RAX+0x48]=len
    opt.DB = cfg.Db                               // 0xa5de67-0xa5de6b [RAX+0x50]
    opt.MaxRetries = cfg.MaxRetries               // 0xa5de89-0xa5de8e [RAX+0x58]
    opt.PoolSize = cfg.PoolSize                   // 0xa5de92-0xa5de97 [RAX+0x90]
    opt.MinIdleConns = cfg.MinIdleConns           // 0xa5de9e-0xa5dea6 [RAX+0x98]
    dt := cfg.DialTimeout; if dt <= 0 { dt = 300 }  // 0xa5de2b TEST/CMOVG，常量 0x12c=300（DWARF 局部 dt@redis.go:82）
    rt := cfg.ReadTimeout; if rt <= 0 { rt = 600 }  // 0xa5de3c TEST/CMOVG，常量 0x258=600（DWARF 局部 rt@redis.go:83）
    opt.DialTimeout = dt * time.Millisecond       // 0xa5dead IMUL RCX,RBX,0xf4240（×1e6，ms→ns）→ [RAX+0x70]
    opt.ReadTimeout = rt * time.Millisecond       // 0xa5deb8 IMUL RCX,RSI,0xf4240 → [RAX+0x78]
    client := redis.NewClient(opt)                // 0xa5dec3 CALL 0x9ab460，存 [RSP+0x30]
    err := client.cmdable.Ping(context.TODO())    // 0xa5dedb `LEA RCX,[0x2298dc0]`(runtime.zerobase)+`LEA RBX,[0x1b008c8]`(go:itab context.todoCtx,context.Context)=context.TODO()；
                                                  // cmdable 取自 client+0x8（0xa5decd `MOV RCX,[RAX+0x8]`）；0xa5dee2 CALL 0x97b400
    if cmd.err != nil {                           // 0xa5dee7 RCX=[RAX+0x28]=baseCmd.err.tab；=0 → 0xa5df16 返回 (client,nil)
        return nil, errors.Wrap(cmd.err, "ping redis err") // 0xa5df03 CALL errors.Wrap(0xa57240)；
                                                  // 串 @0x10fbd53 长 0xe（ELF 直读 b'ping redis err'）
    }
}
```
- Options 字段偏移（写屏障包裹的指针槽 Addr.ptr@0x10/Pass.ptr@0x40；值槽 DB@0x50、MaxRetries@0x58、PoolSize@0x90、MinIdleConns@0x98、DialTimeout@0x70、ReadTimeout@0x78）为 asm 直接观察，与 redis.Options（DWARF 224B）兼容。
- Ping 结果是 *StatusCmd：err tab@+0x28/data@+0x30（0xa5def0 `MOV RBX,[RAX+0x30]`）；错误包裹后 (RAX=nil, RBX=wrap.tab, RCX=wrap.data) 返回（0xa5df08-0xa5df10 寄存器平移）。
- cfg 入参 80B 栈传：调用方帧 [RSP+0x48..0x97]（Addr.ptr/+0x48 … DialTimeout/+0x88、ReadTimeout/+0x90），与 RedisConfig DWARF 布局逐字段吻合。

## 语义段（在 Redis 封装层中的角色）
连接工厂：把部署配置 RedisConfig 翻译为 go-redis Options 并建立客户端实例，随后立刻 Ping 探活——连接失败在装配期即暴露（调用方 New 收到 err 直接放弃整个 Repo）。配置未给超时时有兜底：拨号 300ms、读 600ms（ms 单位，IMUL 1e6 换 ns 为直接证据）。

## 并发面
- 无 goroutine/channel/mutex；Ping 同步阻塞于 0xa5dee2。
- NewClient 内部的连接池（poolSize/minIdleConns）由 go-redis 自己管理并发，本函数只装配不触碰；连接池并发安全性属 go-redis 库内事实（E4），本报告不展开。
- 本函数被 New 串行调用两次（Read/Write 各一），批内无竞争面。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Options 描述符 | 0xa5de0c `LEA RAX,[0x10bafe0]`（ELF：224B kind25 名 redis.Options） |
| dt/rt 兜底与换算 | 0xa5de2b-0xa5de44（300/600 常量 + CMOVG）；0xa5dead/0xa5deb8 IMUL 0xf4240 |
| Ping 探活与 TODO ctx | 0xa5ded1 `LEA RBX,[0x1b008c8]`、0xa5dedb `LEA RCX,[0x2298dc0]`、CALL 0x97b400 |
| 错误包裹串 | 0xa5def7 `LEA RCX,[0x10fbd53]` + `MOV EDI,0xe`（rodata 直读 'ping redis err'） |

## 未决问题
1. redis.Options 中段槽位（0x60-0x88、0xa0-0xdc）由 NewClient 默认值填充，本函数未触碰；完整 Options 默认值表属 go-redis v8 库分析（依赖登记范围内）。
2. Ping 失败即装配失败的设计意味着读写两实例任一不可达时全 cache 层不可用——是否有降级/重试由调用方语义决定（本批内未见，New 直接短路）。

## 证据分级
E1 ELF 符号/字符串/类型描述符；E2 asm 逐坐标（CMOVG 兜底、IMUL 换算、错误闸）；E3 DB 调用边（入边=2）；E4 go-redis v8/cmdable 符号名、pkg/errors.Wrap；E5 DWARF RedisConfig/局部变量 + ELF rodata 直读交叉。
