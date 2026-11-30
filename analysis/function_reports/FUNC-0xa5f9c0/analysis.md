# FUNC-0xa5f9c0 — `(*cacheRepo).HSet`（HSET 写哈希字段；错误吞掉）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) HSet(key string, values ...interface{}) int64`（DWARF 形参 c/key/values []interface{}(DIE 0x93207)/~r0 int64；局部 ret@289） |
| 源位 | redis.go:288（DWARF decl_line 288） |
| 指令数 | 36（entry 0xa5f9c0，排他端 0xa5fa55（末条 `JMP` @0xa5fa50 长 5），body 149B=0x95；function_master.function_size=160（=0xa0，pclntab 槽位口径 entry..next entry 0xa5fa60，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[9] 接口派发 |
| 出边 | CALL_DIRECT：0x985f20 go-redis cmdable.HSet、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm 全量 36 条，E2/E4）
```go
func (c *cacheRepo) HSet(key string, values ...interface{}) int64 {
    cmd := c.wclient.cmdable.HSet(            // 0xa5f9d8-0xa5f9dc c→[c+8]=wclient→[wclient+8]=cmdable（写客户端）
        context.TODO(),                       // 0xa5f9ec/0xa5f9f6：zerobase 0x2298dc0 + itab 0x1b008c8
        key, values)                          // key：RDI→R8、RCX→RSI；values 切片（ptr/len/cap=RBX/RCX/RDI→RDI/RSI/R10 平移）；
                                              // 0xa5fa00 CALL 0x985f20（cmdable.HSet）
    return cmd.val                            // 0xa5fa05 `MOV RAX,[RAX+0x48]`（IntCmd.val@+0x48，新增字段数）
}
```
- 返回 IntCmd.val（HSET 新建字段数）；cmd.err 不读——错误归并为 0。
- values 为 variadic []interface{}：调用方按 (field, value, field, value…) 成对传参（go-redis HSet 语义，E4）；本函数无成对数校验（len 奇偶由库内处理）。
- 无 Wrapf、无 key 装箱（convTstring 不出现）、无 trace 闭包——哈希族三个函数均为短体直通形态。

## 语义段（在 Redis 封装层中的角色）
哈希写原语（HSET variadic）：对象化缓存（如用户画像字段组）写入。错误吞掉+返回值过载（0=零新字段 ∨ 错误）同 Expire 族策略。

## 并发面
- 无 goroutine/channel/mutex；单命令同步往返；wclient 只读；无共享状态。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| wclient 路由链 | 0xa5f9d8-0xa5f9dc |
| 调用 | 0xa5fa00 CALL 0x985f20 |
| 错误忽略 | 全函数无 [RAX+0x28] 读取；仅 0xa5fa05 读 val |
| values 类型 | DWARF DIE 0x93207 = []interface{} |

## 未决问题
1. values 成对传参的调用方约定与奇数参数行为属 go-redis 库内（E4），未在本批展开。

## 证据分级
E1 symtab；E2 asm 全量逐条；E4 cmdable.HSet/IntCmd；E3 DB 无直接入边（接口派发）；DWARF 形参（E5）。
