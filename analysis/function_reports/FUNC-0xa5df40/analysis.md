# FUNC-0xa5df40 — `(*cacheRepo).Set`（SET 写缓存，错误包装）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Set(key string, value string, ttl time.Duration) error`（DWARF 形参 c/key/value/ttl/~r0 error；RTTI 同） |
| 源位 | redis.go:109（DWARF decl_line 109；局部 err@110、~R0.itab/.data@176 为编译器命名） |
| 指令数 | 70（entry 0xa5df40，排他端 0xa5e088（末条 `JMP` @0xa5e083 长 5），body 328B=0x148；function_master.function_size=352（=0x160，pclntab 槽位口径 entry..next entry 0xa5e0a0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0（DB call_edges/call_graph_determined 均无 `to 0xa5df40`）；仅经 itab 0x1b0dec8 fun[12] 由 Repo 接口动态派发（interface 调用，P10/Go 专项口径） |
| 出边 | CALL_DIRECT：0x40fd20 runtime.convTstring×2（value/key 装箱）、0x980740 go-redis cmdable.Set、0xa573a0 pkg/errors.Wrapf、0x471de0 morestack_noctxt；无间接调用 |

## 语义（伪源码重建；asm+反编译一致，E2/E4；符号名经 symtab，E1）
```go
func (c *cacheRepo) Set(key, value string, ttl time.Duration) error {
    v := interface{}(value)                       // 0xa5df74-0xa5df7a convTstring(RDI/RSI=value)；类型字 0xa5dfa3 `LEA R8,[0xf3a4c0]`
                                                  // （ELF 直读：size16 kind24 tflag0xf 名 *string（ExtraStar）= string 类型描述符）
    cmd := c.wclient.cmdable.Set(                 // 0xa5df7f `MOV RCX,[RSP+0x78]`→c、+0x8→wclient、+0x8→cmdable；
        context.TODO(),                           // 0xa5df8c/0xa5dfb5：itab 0x1b008c8 + zerobase 0x2298dc0
        key, v, ttl)                              // 0xa5dfc0 CALL 0x980740（cmdable.Set，symtab 证实）；key 自栈槽 [RSP+0x80/0x88]
    if cmd.err != nil {                           // 0xa5dfc5 RCX=[RAX+0x28]=baseCmd.err.tab
        return errors.Wrapf(cmd.err,              // 0xa5e02c CALL errors.Wrapf(0xa573a0)
            "redis set key: %s err", key)         // 0xa5e012 `LEA RCX,[0x1104a2c]` + `MOV EDI,0x15`（rodata 直读 21B 'redis set key: %s err'）
    }                                             // args=[1]interface{}{key}：0xa5dfdc XMM15 清 [RSP+0x58]、0xa5dff7-0xa5e003 convTstring(key) 装箱
    return nil                                    // 0xa5e037 XOR EAX/EAX
}
```
- Set 使用 **wclient**（写客户端，[c+8]）：写路径路由的直接证据。
- value 装箱为 interface{}：go-redis Set(value interface{}) 签名的 ABI 落地；ttl 直传（R10=[RSP+0x48] 原始 R8 形参）。
- Wrapf 的 args 切片 {ptr,1,1} 在 [RSP+0x58..0x70]（XMM15 预清零满足 GC），元素为 iface{string 类型, convTstring(key)}。

## 语义段（在 Redis 封装层中的角色）
键值写缓存原语：`SET key value [EX ttl]` 语义（经 cmdable.Set）。封装层契约：redis 错误不被吞，统一 `redis set key: %s err` 前缀包装上抛，调用方可用 errors.Cause/As 解出底层错误。耗时追踪（trace）不在此函数（对比 Del/Incr/IncrBy 闭包模式，本函数无 option/trace 代码）。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返。
- wclient 指针自 cacheRepo 只读取出（New 写入后不变），命令执行并发性由 go-redis 连接池承载（E4 库内事实）；本函数自身无共享状态写入。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5df7f-0xa5df88（c→[c+8]→[wclient+8]=cmdable，两重间接取值） |
| value 装箱类型字 | 0xa5dfa3 `LEA R8,[0xf3a4c0]`（string 描述符，ELF 直读 kind24/ExtraStar） |
| Set 调用 | 0xa5dfc0 CALL 0x980740（symtab：go-redis cmdable.Set） |
| Wrapf 格式串 | 0xa5e012 `LEA RCX,[0x1104a2c]`、`MOV EDI,0x15`（rodata 21B） |

## 未决问题
1. ttl 的调用方传入值域（如 0 表示永不过期）取决于上游语义，不在本函数内判定；go-redis 侧 KeepTTL/NX 等变体未在此封装暴露。
2. Repo 接口消费方（哪些业务路径写缓存）待 router/service 模块分析回填。

## 证据分级
E1 symtab 调用目标名 + rodata 字符串直读 + 类型描述符；E2 asm 逐坐标；E4 go-redis v8 cmdable.Set 特征；E3 DB references（无直接入边，接口派发判定）。
