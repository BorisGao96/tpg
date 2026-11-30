# FUNC-0xa5dc60 — `cache.New`（Redis 读写双客户端构造器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func New() (Repo, error)`（DWARF：void New(cacheRepo ~r0, error ~r1)；RTTI：func New() (Repo, error)） |
| 源位 | redis.go:62（DWARF decl_line 62） |
| 指令数 | 84（entry 0xa5dc60，排他端 0xa5ddca（末条 `JMP` @0xa5ddc5 长 5），body 362B=0x16a；function_master.function_size=384（=0x180，pclntab 槽位口径 entry..next entry 0xa5dde0，含对齐填充），两口径并存已声明） |
| 调用方 | app/internal/router.NewHTTPServer @0xea4e00（DB 入边=1，CALL @0xea4f70；另 0x1f91fe8/0x210f188 为符号表 DATA 引用，非调用） |
| 出边 | CALL_DIRECT：0x47452c duffcopy(608B=整个 *Config 栈拷贝)×2、0x4746fa duffcopy(80B=单个 RedisConfig)×2、0xa5dde0 redisConnect×2、0x412380 runtime.newobject、0x473cc0 runtime.gcWriteBarrier2、0x471de0 morestack_noctxt |

## 语义（伪源码重建；asm+反编译+DWARF/ELF 三方一致，E5）
```go
func New() (Repo, error) {
    cfg := *config                       // 0xa5dc7d RSI=[0x2261700]，duffcopy 608B 全 Config 拷到 [RSP+0x2c0]
    rclient, err := redisConnect(cfg.Redis.Read)   // 0xa5dcb6 RSI=[RSP+0x358](=拷贝内偏移 0x98=Redis.Read)，duffcopy 80B 入参
                                                   // 0xa5dcd3 CALL；err.tab(RBX)!=0 → 返回 (nil, err) @0xa5ddaa
    wclient, err2 := redisConnect(cfg.Redis.Write) // 第二份全 Config 拷贝 @[RSP+0x60]，0xa5dd16 RSI=[RSP+0x148](=偏移 0xe8=Redis.Write)
                                                   // 0xa5dd33 CALL；err2!=0 → 返回 (nil, err2) @0xa5dd97
    repo := new(cacheRepo)               // 0xa5dd42 LEA RAX,[0xfe6e00]（16B/16 ptrdata 描述符，名字 cache.cacheRepo）+ 0xa5dd49 newobject
    repo.rclient = rclient               // [RSP+0x58] 暂存 → repo+0x0（写屏障 [0x22995e0] 判定，非零走 gcWriteBarrier2 @0xa5dd63）
    repo.wclient = wclient               // [RSP+0x50] 暂存 → repo+0x8
    return Repo(repo), nil               // 0xa5dd87 LEA RAX,[0x1b0dec8] = go:itab(*cacheRepo, cache.Repo)；返回 RAX=itab/RBX=data，RCX/RDI=0
}
```
- cacheRepo 布局（DWARF @0x101be4）：16B = {rclient *redis.Client @0, wclient *redis.Client @8}。
- itab 0x1b0dec8（inter=0x107a960 cache.Repo 接口类型、_type=0x10a7ce0 *cacheRepo，ELF 直读）：fun[0..21] 逐项指向本包 22 个方法（Client/Close/Del/Exists/Expire/ExpireAt/Get/HGet/HGetAll/HSet/Incr/IncrBy/Set/SetNX/TTL/ZAdd/ZCard/ZIncrBy/ZRangeWithScores/ZRem/ZRemRangeByRank/ZScore），即 `cache.Repo` 接口完整方法集（E5，itab fun 表逐项核验）。
- 两次 redisConnect 的实参装配相互独立（各做一次 608B 全 Config 栈拷贝再切 80B RedisConfig，编译器 GC-safety 产物）；Read=偏移 0x98、Write=偏移 0xe8 与 configs.Config 布局（Redis@152=struct{Read,Write RedisConfig}，RedisConfig 80B）吻合。
- 错误路径寄存器归还：redisConnect 返回 (RAX=client, RBX=err.tab, RCX=err.data)；New 出错时 `XOR EAX; MOV RDI,RCX; MOV RCX,RBX; XOR EBX`（0xa5ddaa/0xa5dd97）把 err 面值平移到 (Repo=nil, err) 槽位——ABI 直接证据。

## 语义段（在 Redis 封装层中的角色）
MOD-003 包的装配入口：把 `configs.Config.Redis` 的 Read/Write 两份 RedisConfig 各建一个 go-redis 连接（redisConnect 内部 NewClient+Ping 探活），并以「读写分离双客户端 + Repo 接口」形态交给消费方。cache 包全部方法经 itab fun 表对外可见；本函数是该接口值的唯一构造点（DB 内 itab 0x1b0dec8 的代码引用仅 0xa5dd87 一处，其余为 rodata/itablinks 数据引用）。

## 并发面
- 本函数内无 goroutine/channel/mutex（asm 无 newproc/chansend/chanrecv/lock 调用）。
- 两次 redisConnect 串行执行（先读后写，失败即短路返回）；调用方唯一（router.NewHTTPServer 单调用点），cacheRepo 两个字段仅在装配期各写一次，之后仅被方法读取——本批范围内无竞争窗口。
- 全局 `config`（app/configs.config @0x2261700，B14 登记）在此只读；其写入方 configs.Init 与本函数的先后次序由 main 启动链保证（推断：装配链单线程，未见反证）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 全 Config 608B 栈拷贝 ×2 | duffcopy@0xa5dcaa、0xa5dd0a（入 0x47452c=duffcopy+0x16c，38×16=608B） |
| Read/Write RedisConfig 80B 切取 | 0xa5dcb6（源 [RSP+0x358]）/ 0xa5dd16（源 [RSP+0x148]），入 0x4746fa=duffcopy+0x33a，5×16=80B |
| redisConnect 调用与错误闸 | 0xa5dcd3→0xa5dce0 `TEST RBX,RBX`；0xa5dd33→0xa5dd38 |
| cacheRepo 类型描述符 | 0xa5dd42 `LEA RAX,[0xfe6e00]`（ELF 直读 size=16 ptrdata=16 kind=25 名 cache.cacheRepo，ptrToThis→0x1fcce0=*cacheRepo） |
| Repo 装箱 itab | 0xa5dd87 `LEA RAX,[0x1b0dec8]`；itab fun[0..21] 与 symtab 22 方法逐项对应 |

## 未决问题
1. Repo 接口值的消费方（router 之后传入哪些结构/方法、itab fun[i] 的 interface call 位点）不在本批 27 函数内，属后续模块（router/service）分析范围。
2. redisConnect 内部超时默认值（300ms/600ms）的毫秒语义依赖 configs 字段单位约定，需 P08 config_dictionary 以配置文件样本旁证（本报告仅给出 ns 换算的直接证据：IMUL 0xf4240）。

## 证据分级
E1 ELF 符号/itab fun 表/类型描述符直读；E2 asm 逐坐标（错误闸、写屏障、duffcopy 尺寸）；E3 DB 调用边+references（入边=1）；E4 go-redis v8 符号名（cmdable/NewClient）；E5 DWARF cacheRepo/RedisConfig 布局 + ELF 数据交叉。
