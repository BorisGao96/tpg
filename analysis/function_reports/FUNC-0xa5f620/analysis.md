# FUNC-0xa5f620 — `(*cacheRepo).IncrBy`（INCRBY 定量自增 + 功能性选项 + defer 追踪）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) IncrBy(key string, val int64, options ...Option) int64`（DWARF 形参 c/key/val int64/options []Option/两个 int64 ~r0（返回值+defer 记账，同 Incr 形态）；局部 opt@270、value@284、f@281） |
| 源位 | redis.go:268（DWARF decl_line 268） |
| 指令数 | 94（entry 0xa5f620，排他端 0xa5f82d（末条 `JMP` @0xa5f828 长 5），body 525B=0x20d；function_master.function_size=544（=0x220，pclntab 槽位口径 entry..next entry 0xa5f840，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[11] 接口派发。IncrBy.func1 边：DB COMPUTED_CANDIDATE 自本函数（0xa5f7b7 调用点） |
| 出边 | CALL_DIRECT：0x4d8300 time.Now、0x412380 runtime.newobject、0x97fe60 go-redis cmdable.IncrBy、0x471de0 morestack_noctxt；间接 `CALL RSI` @0xa5f74a（options[i]）；间接 `CALL R9` @0xa5f7b7（deferred IncrBy.func1） |

## 语义（伪源码重建；asm+反编译一致，E2/E5）
```go
func (c *cacheRepo) IncrBy(key string, val int64, options ...Option) int64 {
    start := time.Now()                       // 0xa5f680 CALL 0x4d8300；wall/ext/loc 暂存 [RSP+0x50/0x48/0x68]
    opt := new(option)                        // 0xa5f695 `LEA RAX,[0xfe6d60]` + 0xa5f6a0 newobject
    deferClosure := {IncrBy_func1, opt, key, start} // 0xa5f6aa-0xa5f725：[RSP+0x70..0xa8] 装配 56B 闭包（F=0xa5f840 @0xa5f6c8、
                                                    // opt@0xa5f6d4、key@0xa5f6d9-0xa5f6f1（[RSP+0x80/0x88]）、time@0xa5f6f9-0xa5f718）；
                                                    // funcval 地址 [RSP+0xa8]；0xa5f72d armed 标志 [RSP+0x37]=1
    for _, o := range options {               // 0xa5f769-0xa5f774：RCX < [RSP+0xe8](len)
        o(opt)                                // 0xa5f743-0xa5f74a：`MOV RDX,[RBX+RCX*8]` → `MOV RSI,[RDX]` → `CALL RSI`
    }
    value = c.wclient.cmdable.IncrBy(         // 0xa5f776-0xa5f782 c→[c+8]=wclient→[wclient+8]=cmdable
        context.TODO(), key, val)             // ctx TODO（0xa5f786/0xa5f78d）；val 自暂存槽回填：0xa5f794 `MOV R8,[RSP+0x58]`
                                              // 0xa5f799 CALL 0x97fe60（cmdable.IncrBy）
    value = cmd.val                           // 0xa5f79e `MOV RDX,[RAX+0x48]` → 0xa5f7a2 [RSP+0x38]
    deferClosure()                            // 0xa5f7ac-0xa5f7b7：armed→0 + `MOV R9,[RDX]` + `CALL R9`
    return value                              // 0xa5f7ba `MOV RAX,[RSP+0x38]`
}
```
- 与 Incr 同构，差异：形参 val int64（第三个位置参数，插在 key 与 options 之间）直传 cmdable.IncrBy 的第三实参 R8；闭包装配槽位因帧扩大（SUB RSP,0xb0）整体平移。
- cmd.err 不读：错误时返回 0（语义过载同 Incr）。
- morestack 慢路径保存 6 个整型寄存器含 R9（0xa5f7f9）——形参数量证据。

## 语义段（在 Redis 封装层中的角色）
定量自增（INCRBY）：步长可控的计数（如一次 +N 积分）。追踪族成员（Handle:"incrby"）。与 Incr 的关系为同命令族的带增量/不带增量变体。

## 并发面
- 同构 Incr：无 goroutine/channel/mutex；defer 栈闭包；INCRBY 服务端原子。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 闭包装配（56B） | 0xa5f6aa-0xa5f725（F=0xa5f840） |
| Option 循环 | 0xa5f743-0xa5f74a |
| val 实参回填 | 0xa5f794 `MOV R8,[RSP+0x58]` |
| 命令调用 | 0xa5f799 CALL 0x97fe60（cmdable.IncrBy） |
| val 暂存与返回 | 0xa5f79e/0xa5f7a2/0xa5f7ba |
| defer 手动调用 | 0xa5f7b0-0xa5f7b7 |

## 未决问题
1. 负 val（INCRBY 负步长=减）是否被上层使用待确认；错误归并 0 同 Incr。

## 证据分级
E1 symtab；E2 asm 逐坐标；E3 DB 边 + 接口派发；E4 cmdable.IncrBy/IntCmd；E5 闭包 DWARF 布局。
