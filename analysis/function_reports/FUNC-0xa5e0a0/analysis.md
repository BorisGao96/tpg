# FUNC-0xa5e0a0 — `(*cacheRepo).SetNX`（SETNX 互斥写，错误打印到 stdout）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) SetNX(key string, value string, ttl time.Duration) (bool, error)`（DWARF 形参 c/key/value/ttl/~r0 bool/~r1 error；局部 ok@119、err@119） |
| 源位 | redis.go:118（DWARF decl_line 118） |
| 指令数 | 70（entry 0xa5e0a0，排他端 0xa5e1ee（末条 `JMP` @0xa5e1e9 长 5），body 334B=0x14e；function_master.function_size=352（=0x160，pclntab 槽位口径 entry..next entry 0xa5e200，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0（DB 无 `to 0xa5e0a0` 调用边）；经 itab 0x1b0dec8 fun[13] 接口派发 |
| 出边 | CALL_DIRECT：0x40fd20 runtime.convTstring×2、0x9813a0 go-redis cmdable.SetNX、0x473cc0 gcWriteBarrier2（Error 调用后的中间过程无）、0x5006e0 fmt.Fprintln、0x471de0 morestack_noctxt；**间接 CALL RCX @0xa5e14d**（err.Error() 经 itab fun[0]=itab+0x18） |

## 语义（伪源码重建；asm+反编译一致，E2/E4）
```go
func (c *cacheRepo) SetNX(key, value string, ttl time.Duration) (bool, error) {
    v := interface{}(value)                     // 0xa5e0d7-0xa5e0e0 convTstring；类型字 0xa5e10c `LEA R8,[0xf3a4c0]`（string）
    cmd := c.wclient.cmdable.SetNX(             // 0xa5e0e5-0xa5e0f1 c→[c+8]→[wclient+8]=cmdable（写客户端路由）
        context.TODO(), key, v, ttl)            // ctx：0xa5e0f5/0xa5e11e itab 0x1b008c8 + zerobase 0x2298dc0；0xa5e125 CALL 0x9813a0
    ok := cmd.val                               // 0xa5e12e `MOVZX ECX,byte [RAX+0x48]`（BoolCmd.val@+0x48）
    err := cmd.err                              // 0xa5e12a RBX=[RAX+0x28]=err.tab、0xa5e132 RAX=[RAX+0x30]=err.data
    if err != nil {                             // 0xa5e136/0xa5e139 TEST RBX
        msg := err.Error()                      // 0xa5e149 `MOV RCX,[RBX+0x18]`（err.tab+0x18=fun[0]）+ 0xa5e14d `CALL RCX`（接口动态调用，RAX=err.data）
        fmt.Fprintln(os.Stdout, msg)            // 0xa5e15a convTstring(msg)→iface；0xa5e16b `MOV RBX,[0x2261b70]`（os.Stdout，symtab OBJECT 8B）；
                                                // 0xa5e172 `LEA RAX,[0x1af65e0]`（go:itab *os.File,io.Writer）；0xa5e186 CALL fmt.Fprintln(0x5006e0)
    }                                           // 注意：错误被【打印】而非包装，原始 err 仍原样返回
    return ok, err                              // 0xa5e19a-0xa5e19f：EAX=ok、RBX=err.tab、RCX=err.data（ok 字节暂存 [RSP+0x47] 过 Fprintln 调用）
}
```
- 与本包 Set/Get 不同：SetNX 出错时**不包装错误**（无 Wrapf），而是把 `err.Error()` 文本打到 stdout（调试痕迹）；返回值保持原始 error 接口。
- ok 与 err 独立返回：err 非零时 ok 值仍取自 BoolCmd.val（未强制 false），调用方若忽略 err 只看 ok 会拿到未定义结果（Go 侧 go-redis 出错时 val 保持零值 false——实际为 false，但封装层未显式置零，属推断）。

## 语义段（在 Redis 封装层中的角色）
互斥/幂等写原语：`SET key value NX`（带 EX ttl），典型用于分布式锁、幂等标记位。封装层对错误的处理策略与 Set 相反（打印不包装），是本包内错误处理策略非均匀性的直接例证之一。

## 并发面
- 无 goroutine/channel；单命令同步往返。
- fmt.Fprintln(os.Stdout,...) 在错误路径执行：多 goroutine 并发调用 SetNX 且命中错误时，stdout 行可能交错（fmt.Fprintln 单次调用内部有 pp 池但输出原子性仅限单次 Write——弱嫌疑，非数据竞争，不登记 P10，仅记录）。
- BoolCmd 读取（val/err）在命令返回后进行，无共享可变状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5e0e5-0xa5e0f1 |
| BoolCmd val/err 取值 | 0xa5e12a/0xa5e12e/0xa5e132（err.tab@+0x28、err.data@+0x30、val@+0x48） |
| err.Error() 接口调用 | 0xa5e149 `MOV RCX,[RBX+0x18]`、0xa5e14d `CALL RCX` |
| stdout 打印 | 0xa5e16b os.Stdout、0xa5e172 itab *os.File→io.Writer、0xa5e186 CALL 0x5006e0 |

## 未决问题
1. stdout 调试打印是源码遗留还是临时排障代码，需上游源码比对（P07 重建时按现状如实复刻并留 ISSUE 引用候选）。
2. SetNX 的锁语义消费方（哪些业务用作互斥）待上层模块分析。

## 证据分级
E1 symtab（fmt.Fprintln/os.Stdout）+ itab 直读；E2 asm 逐坐标；E4 go-redis cmdable.SetNX/BoolCmd 布局特征；E3 DB 无直接入边（接口派发）。
