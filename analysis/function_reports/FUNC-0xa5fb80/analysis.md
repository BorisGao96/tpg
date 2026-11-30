# FUNC-0xa5fb80 — `(*cacheRepo).Close`（双客户端关闭 + 错误合并）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Close() error`（DWARF 形参 c/~r0 error；局部 err1（无类型标注行 305）） |
| 源位 | redis.go:304（DWARF decl_line 304） |
| 指令数 | 57（entry 0xa5fb80，排他端 0xa5fc55（末条 `JMP` @0xa5fc50 长 5），body 213B=0xd5；function_master.function_size=224（=0xe0，pclntab 槽位口径 entry..next entry 0xa5fc60，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[1] 接口派发 |
| 出边 | CALL_DIRECT：0x9aa740 go-redis (*baseClient).Close ×2、0xa56da0 github.com/pkg/errors.Errorf、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译+rodata 一致，E5）
```go
func (c *cacheRepo) Close() error {
    err1 := c.wclient.Close()                 // 0xa5fb97-0xa5fba1：RCX=[c+8]=wclient、RCX=[RCX]=client+0（内嵌 baseClient）；CALL (*baseClient).Close(0x9aa740)
                                              // err1 存 [RSP+0x28/0x30]（tab/data）
    err2 := c.rclient.Close()                 // 0xa5fbb0-0xa5fbc0：RCX=[c]=rclient→[RCX]=baseClient；同上调用
    if err1 == nil && err2 == nil {           // 0xa5fbca TEST RCX(err1.tab)、0xa5fbcf TEST RAX(err2.tab)
        return nil                            // 0xa5fc37 XOR EAX/EBX
    }
    return errors.Errorf("close error: %v; %v", err1, err2)
                                              // 0xa5fbd7-0xa5fc2c：args=[2]any 装配（XMM15 清 [RSP+0x38/0x48]）；
                                              // err→any 的类型字换算：err1.tab!=0 ? `MOV RDX,[RCX+8]`(itab._type) : 0 → [RSP+0x38]（eface type 槽），
                                              // [RSP+0x40]=err1.data；err2 同构 → [RSP+0x48/0x50]
                                              // 0xa5fc13 `LEA RAX,[0x1101eb6]` + 0xa5fc1a `MOV EBX,0x13`（rodata 直读 19B 'close error: %v; %v'）
                                              // 0xa5fc2c CALL errors.Errorf(0xa56da0)（RAX=fmt.ptr、RBX=len、RCX=args.ptr、RSI=RDI=2）
}
```
- 关闭顺序：**先写后读**（wclient→rclient）；两客户端各自 `(*baseClient).Close`（经 client+0 内嵌 baseClient 的方法，symtab 名证实）。
- 错误合并策略：任一非 nil 即 `close error: %v; %v` 双占位合并（iface→eface 的类型字换算 `MOV RDX,[itab+8]` 是 itab._type 槽的直接使用，0xa5fbe5/0xa5fc05）。
- 第二次 Close 无条件执行（第一个错误不短路——两客户端都被尝试关闭，资源释放完备性优先）。

## 语义段（在 Redis 封装层中的角色）
封装层资源释放出口：关闭读写双连接池（PoolSize/MinIdleConns 由 redisConnect 配置）。错误合并保留双方信息，调用方可从 `%v; %v` 文本分辨两实例各自状态。与 New 对称（装配/销毁配对）。

## 并发面
- 无 goroutine/channel/mutex；串行两次 Close。
- 并发调用 Close 的行为（两次关闭同一客户端）由 go-redis Close 幂等性/池状态决定（E4 库内事实，本批未展开）；cacheRepo 本身无状态位防重入。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient Close | 0xa5fb97 `[c+8]`→0xa5fb9b `[RCX]`→0xa5fba1 CALL 0x9aa740 |
| rclient Close | 0xa5fbb0 `[c]`→0xa5fbb8 `[RCX]`→0xa5fbc0 CALL 0x9aa740 |
| 双 nil 闸 | 0xa5fbca/0xa5fbcf TEST |
| itab._type 换算 | 0xa5fbe5 `MOV RDX,[RCX+8]`、0xa5fc05 `MOV RAX,[RAX+8]` |
| Errorf 格式串 | 0xa5fc13 `LEA RAX,[0x1101eb6]`、0xa5fc1a len=0x13（rodata 直读 'close error: %v; %v'） |
| Errorf 调用 | 0xa5fc2c CALL 0xa56da0 |

## 未决问题
1. Close 的调用时机（HTTP server 优雅退出链）待上层模块分析。
2. 并发 Close 防重入缺失是否可达（调用方是否可能并发关闭）静态不可定案，不登记 P10（无跨 goroutine 捕获指针证据）。

## 证据分级
E1 symtab + rodata 直读；E2 asm 逐坐标（关闭顺序/双 nil 闸/_type 换算）；E4 (*baseClient).Close/pkg/errors.Errorf；E3 DB 无直接入边（接口派发）；E5 反编译与 rodata 交叉。
