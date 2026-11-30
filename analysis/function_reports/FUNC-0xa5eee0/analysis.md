# FUNC-0xa5eee0 — `(*cacheRepo).Del`（DEL 删键 + 功能性选项 + 开放编码 defer 追踪）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (c *cacheRepo) Del(key string, options ...Option) bool`（DWARF 形参 c/key/options []Option(24B, DIE 0x101d72)/两个 bool ~r0 编译器命名（开放编码 defer 的 done 标志）；局部 opt *option@225、f@236） |
| 源位 | redis.go:223（DWARF decl_line 223） |
| 指令数 | 104（entry 0xa5eee0，排他端 0xa5f119（末条 `JMP` @0xa5f114 长 5），body 569B=0x239；function_master.function_size=576（=0x240，pclntab 槽位口径 entry..next entry 0xa5f120，含对齐填充），两口径并存已声明） |
| 调用方 | 直接入边=0；经 itab 0x1b0dec8 fun[2] 接口派发。Del.func1 的边：DB call_edges 记 2 条 COMPUTED_CANDIDATE（0xa5f042/0xa5f0ac，from 0xa5eee0——本函数两处出口的闭包调用） |
| 出边 | CALL_DIRECT：0x4d8300 time.Now、0x412380 runtime.newobject、0x97b560 go-redis cmdable.Del、0x471de0 morestack_noctxt；间接 `CALL RSI` @0xa5effc（options[i] 的 funcval，循环内）；间接 `CALL RAX`/`CALL R9` @0xa5f042/0xa5f0ac（deferred Del.func1） |

## 语义（伪源码重建；asm+反编译+DWARF 闭包类型一致，E5）
```go
func (c *cacheRepo) Del(key string, options ...Option) bool {
    start := time.Now()                       // 0xa5ef36 CALL 0x4d8300；wall/ext/loc 暂存 [RSP+0x48/0x40/0x58]
    opt := new(option)                        // 0xa5ef4b `LEA RAX,[0xfe6d60]`（ELF：16B kind25 名 cache.option）+ 0xa5ef52 newobject
    deferClosure := struct{                   // 0xa5ef5c-0xa5efca：[RSP+0x70..0xa8] 装配 56B 闭包（DWARF noalg.struct{F;X0 *option;X1 string;X2 time.Time}）：
        F:    Del_func1,                      //   0xa5ef7a `LEA RCX,[0xa5f120]`（funcval 代码指针）
        opt:  opt,                            //   0xa5ef86 [RSP+0x78]=newobject 结果
        key:  key,                            //   0xa5ef8b/0xa5ef9b：[RSP+0x88/+0x80]=key.ptr/len
        time: start,                          //   0xa5efab-0xa5efca：wall/ext/loc → [RSP+0x90/0x98/0xa0]
    }{}                                       // 0xa5efd7 funcval 地址存 [RSP+0xa8]；0xa5efdf 置 armed 标志 [RSP+0x37]=1（开放编码 defer 记账）
    for _, o := range options {               // 0xa5f01b-0xa5f026：RBX 循环计数 < [RSP+0xe0](len(options))
        o(opt)                                // 0xa5eff5 `MOV RDX,[RCX+RBX*8]`（options[i] *Option）→ 0xa5eff9 `MOV RSI,[RDX]`（Option 闭包的 F 字段）→ 0xa5effc `CALL RSI`（RAX=opt 接收装配）
    }                                         // Option = func(*option)（DWARF typedef 0x101df4）：调用方经它注入 Trace/Redis 指针
    if key == "" {                            // 0xa5f028 TEST RCX（key.len）
        ok = true                             // 0xa5f02d [RSP+0x36]=1；0xa5f032 armed→0（disarm）
        deferClosure()                        // 0xa5f037-0xa5f042：`MOV RAX,[RDX]` + `CALL RAX`（追踪闭包仍执行，key=""）
        return true                           // 0xa5f044 `MOVZX EAX,[RSP+0x36]`；不发 redis 命令
    }
    cmd := c.wclient.cmdable.Del(             // 0xa5f062-0xa5f06e c→[c+8]=wclient→[wclient+8]=cmdable
        context.TODO(),                       // 0xa5f072/0xa5f079：itab + zerobase
        []string{key})                        // keys=[key]：0xa5f052-0xa5f05d [RSP+0x60/0x68]=key.ptr/len，切片 {ptr,len,1} 经 RDI/ESI/R8
                                              // 0xa5f08d CALL 0x97b560（cmdable.Del）
    ok = cmd.val > 0                          // 0xa5f092 `CMP qword [RAX+0x48],0` + 0xa5f097 `SETG byte [RSP+0x36]`（IntCmd.val；err 不读）
    deferClosure()                            // 0xa5f0a1-0xa5f0ac：armed→0 后手动调用（0xa5f09c 置 [RSP+0x37]=0）
    return ok                                 // 0xa5f0af `MOVZX EAX,[RSP+0x36]`
}
```
- 开放编码 defer 的汇编形态：56B 闭包栈对象 + 两个标志字节（[RSP+0x37]=armed，[RSP+0x36]=结果）+ 两个出口各一次手动调用（DWARF 把这两个标志记成「两个 bool ~r0 形参」——ABI 层命名痕迹）。两出口调用均无条件（armed 标志只写不读——asm 未见其分支消费；panic 路径不存在于本函数）。
- Option 函数式选项：`type Option func(*option)`（DWARF 0x101df4 typedef），option{Trace *go-lego trace.Trace @0, Redis *go-lego trace.Redis @8}（DWARF @0x101c81）。本函数只负责逐个调用并传递 opt；Trace/Redis 的注入来自调用方提供的 Option 闭包（不在本批）。
- IntCmd.val>0 → bool；错误（err 不读）归并为 false。

## 语义段（在 Redis 封装层中的角色）
删除原语（DEL 单键）+ 包内追踪机制的样板实现：时间起点→option 装配→Option 注入→命令执行→延迟追踪上报。Del/Incr/IncrBy 三者采用此形态；其余方法（Set/Get/Z* 等）无追踪。空键短路但追踪照发——空键删除的追踪记录仍会产生（调用方语义影响待上层确认）。

## 并发面
- 无 goroutine/channel/mutex；defer 闭包为同 goroutine 栈对象（开放编码），无逃逸（newobject 的 option 除外——堆分配，供 Option/trace 引用）。
- opt（*option）堆对象在 Del 返回后由 trace.Trace 引用（AppendRedis 挂链），其并发安全性由 go-lego trace 内部保证（E4，未展开）。
- 本函数内无共享可变状态；wclient 只读。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| option 描述符 | 0xa5ef4b `LEA RAX,[0xfe6d60]`（ELF：16B 名 *cache.option） |
| 闭包装配（56B） | 0xa5ef5c-0xa5efd7（F=0xa5f120、opt、key、time 三段） |
| Option 循环 | 0xa5eff5-0xa5effc（数组步进 + `CALL RSI` 间接） |
| 空键短路 | 0xa5f028 `TEST RCX,RCX` → 0xa5f02d |
| keys=[key] 切片 | 0xa5f052-0xa5f08a（{ptr,len,1}） |
| 命令调用 | 0xa5f08d CALL 0x97b560（cmdable.Del） |
| val>0 折叠 | 0xa5f092 `CMP [RAX+0x48],0`、0xa5f097 `SETG` |
| defer 手动调用 ×2 | 0xa5f037-0xa5f042、0xa5f0a1-0xa5f0ac |

## 未决问题
1. Option 闭包的提供方与 option{Trace,Redis} 注入逻辑（Trace/Redis 指针来源）不在本批；opt.Redis 在 func1 中被直接解引用，若 Option 只设 Trace 不设 Redis 将空指针崩溃——该契约由调用方保证（推断，待上层 Option 实现核实）。
2. 空键短路的追踪副作用是否符合调用方预期待上层确认。

## 证据分级
E1 symtab（time.Now/cmdable.Del）+ ELF 描述符（option）+ DWARF 闭包类型/Option typedef；E2 asm 逐坐标（间接调用、标志字节、SETG）；E3 DB call_edges 的 2 条 COMPUTED_CANDIDATE 边 + 接口派发判定；E4 go-redis/IntCmd/BoolCmd；E5 DWARF noalg 闭包 56B 与栈装配逐字段吻合。
