# FUNC-0xa5ee40 — `(*cacheRepo).Exists`（键存在性批量检查；空键短路 true）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Exists(keys ...string) bool`（DWARF 形参 c/keys []string(24B, DIE 0x7bbf0)/~r0 bool） |
| 源位 | redis.go:215（DWARF decl_line 215） |
| 指令数 | 35（entry 0xa5ee40，排他端 0xa5eec6（末条 `JMP` @0xa5eec1 长 5），body 134B=0x86；function_master.function_size=160（=0xa0，pclntab 槽位口径 entry..next entry 0xa5eee0，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[3] 接口派发 |
| 出边 | CALL_DIRECT：0x97bb20 go-redis cmdable.Exists、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm 全量 35 条，E2/E4）
```go
func (c *cacheRepo) Exists(keys ...string) bool {
    if len(keys) == 0 {                       // 0xa5ee53 `TEST RCX,RCX`（切片 len 槽）；JNZ 继续
        return true                           // 0xa5ee58 `MOV EAX,0x1`——空切片短路返回 true，不发出任何 redis 命令
    }
    cmd := c.rclient.cmdable.Exists(          // 0xa5ee63 `MOV RDX,[RAX]`=rclient（读客户端）→[rclient+8]=cmdable
        context.TODO(), keys)                 // keys 切片转递：RDI←RBX(ptr)、RSI←RCX(len)、R8←RDI(cap)（0xa5ee6a-0xa5ee6d/0xa5ee77）；
                                              // ctx TODO（0xa5ee70/0xa5ee7a）；0xa5ee81 CALL 0x97bb20
    return cmd.val > 0                        // 0xa5ee86 `CMP qword [RAX+0x48],0x0` + 0xa5ee8b `SETG AL`（IntCmd.val@+0x48 > 0）
}
```
- 空键短路语义：`Exists()`（无参）返回 **true**——本批独有的调用约定短路（Del 的 key=="" 短路为另一处，但行为源不同：Del 短路时仍触发 trace 闭包，Exists 无闭包且直接 true）。
- IntCmd.val（存在键个数）经 `>0` 折叠为 bool：任一键存在即 true，全不存在才 false——「批量存在性」语义而非「全部存在」语义（val=len 与 val>0 在调用方不可区分）。
- 错误吞掉：cmd.err 不读，redis 错误时 val=0 → false。

## 语义段（在 Redis 封装层中的角色）
存在性检查原语（EXISTS，variadic）：缓存有效性守门（读前检查）。读路径走 rclient（正确组）。val>0 折叠意味着「部分存在」返回 true，上层若需「全部存在」语义必须另行计数——本封装不提供。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返（EXISTS 多键原子）；rclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 空键短路 | 0xa5ee53 `TEST RCX,RCX`、0xa5ee58 `MOV EAX,1` |
| rclient 路由链 | 0xa5ee63 `MOV RDX,[RAX]` |
| 切片寄存器转递 | 0xa5ee6a-0xa5ee7a（ptr/len/cap → RDI/RSI/R8） |
| 调用 | 0xa5ee81 CALL 0x97bb20 |
| val>0 折叠 | 0xa5ee86 `CMP [RAX+0x48],0`、0xa5ee8b `SETG AL` |

## 未决问题
1. 「任一存在」vs「全部存在」的消费方预期差异待上层确认。

## 证据分级
E1 symtab；E2 asm 全量逐条（短路/SETG 为关键）；E4 cmdable.Exists/IntCmd；E3 DB 无直接入边（接口派发）；DWARF []string 形参（E5）。
