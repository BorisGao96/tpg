# FUNC-0xea2ce0 — `app/internal/web/service/crontab_service.(*service).SyncRedisLicenseInfo`（许可状态后台同步循环）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *service) SyncRedisLicenseInfo()`（DWARF 原型 [recv_artificial]；无参无返回，死循环） |
| 源位 | /go/src/app/internal/web/service/crontab_service/service_sync_redis_freqlimit_info.go:56（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 39（entry 0xea2ce0，排他端 0xea2d9c，body 188B；asm 头部标签 body_end(excl)=0xea2d9b 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 192B（function_master.function_size 口径），含对齐填充 4B） |
| 入边 | DB 冻结调用图 1 条 DETERMINED：app/internal/router NewHTTPServer.func1 @0xea5489。**B14 交叉引用**：FUNC-0xea5420（P06-B14 MOD-010 已归档）实证 router.go:88 的后台 goroutine（newproc 启动，deferred func1.1=logger 关闭）唯一业务调用即本函数，实参 cache.Repo 接口——即本函数为 Redis 许可/频控同步后台任务（P05 启动树注释勘误亦见该报告） |
| 出边 | 直呼 3 条全 DETERMINED：time.Sleep(0x470940) @0xea2d01 / 本包 checkLicense(0xea2da0) @0xea2d0b / runtime.morestack_noctxt.abi0(0x471de0) @0xea2d8d；间接 2 条：itab.fun[12] CALL R9 ×2 @0xea2d46/0xea2d80（cache.Repo.Set） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// service_sync_redis_freqlimit_info.go:56
func (s *service) SyncRedisLicenseInfo() {
    for {                                                  // 0xea2cf7 JMP 回循环头（死循环，无出口）
        time.Sleep(10 * time.Second)                       // 0xea2cf7 MOV RAX,0x2540be400（10,000,000,000 ns）；0xea2d01 CALL time.Sleep
        isOk := s.checkLicense()                           // 0xea2d06-0xea2d0b CALL 0xea2da0（bool 经 AL）
        if isOk {
            s.cache.Set("license_status", "1", 60*time.Second)   // 0xea2d19-0xea2d46：itab=[RDX]（cache.Repo）、data=[RDX+8]；
                                                                    // R9=[itab+0x78]=fun[12]（itab.fun[] 基址 0x18，(0x78-0x18)/8=12——cache.Repo 22 方法字母序第 13 个=Set，E5 itab 表见 B15 FUNC-0xa5dc60 报告）
                                                                    // 实参：key="license_status"（14B @0x10fbd61，E5）、val="1"（1B @0x1aedeb8，E5）、ttl=0xdf8475800（60,000,000,000 ns）
                                                                    // 0xea2d46 CALL R9
        } else {
            s.cache.Set("license_status", "0", 60*time.Second)   // 0xea2d4b-0xea2d80；val="0"（1B @0x10e8df9，E5）；0xea2d80 CALL R9
        }
    }
}
```
- 语义：每 10s 轮询许可服务（checkLicense），把结果以 60s TTL 写入 Redis 键 `license_status`（"1" 有效 / "0" 失效）——下游消费该键实现许可门禁。
- Set 而非 SetNX：每轮覆盖写；TTL 60s > 轮询周期 10s（键不会在两轮之间过期）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 轮询周期 | 0xea2cf7 `MOV RAX,0x2540be400`（10s）；0xea2d01 CALL 0x470940 |
| 许可检查 | 0xea2d0b CALL 0xea2da0；0xea2d10 `TEST AL,AL` |
| Set 调用（true 分支） | 0xea2d20 `MOV R9,[R9+0x78]`（fun[12]=Set）；0xea2d24 LEA 0x10fbd61；0xea2d30 LEA 0x1aedeb8；0xea2d3c `MOV R8,0xdf8475800`；0xea2d46 CALL R9 |
| Set 调用（false 分支） | 0xea2d57 同槽；0xea2d67 LEA 0x10e8df9；0xea2d80 CALL R9 |
| 栈扩容 | 0xea2ce0-0xea2ce4 前导；0xea2d88-0xea2d8d 慢路径 |

## 端点/协议语义
不直接发起 HTTP（checkLicense 内）；对外效果=Redis 键 license_status 60s TTL 心跳。

## 并发面（Go 专项）
- 本函数自身运行于 router 后台 goroutine（B14 FUNC-0xea5420 实证）；内部无 goroutine/channel/锁；s.cache 为共享 Repo 接口，底层连接池线程安全属 cache 包契约（B15 已归档）。死循环+Sleep 为定时任务形态（无 ticker，用 Sleep 循环）。

## 未决问题
1. license_status 键的下游消费方不在本函数范围（模块内后续/其他模块）。
2. checkLicense 全语义见 FUNC-0xea2da0（本组），此处仅按调用关系引用。

## 证据分级
E1 symtab/DWARF；E2 asm/伪代码逐坐标；E3 DB 入边（router goroutine）+出边；E5 ELF 直读（周期/TTL 立即数、license_status/"1"/"0" 字节、fun[12]=Set 经 B15 itab 表交叉）。
