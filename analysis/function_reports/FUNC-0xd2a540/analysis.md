# FUNC-0xd2a540 — `app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage`（GPU 用量后台刷新缓存读）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetGpuUsage(c gin-core.Context, modelType string) (gpu_usage_api_entity.GpuUsageResponse, error, int)`（DWARF 原型同序；Golang signature [from_rtti_method]：func (*repo) GetGpuUsage(core.Context, string) (gpu_usage_api_entity.GpuUsageResponse, error, int)；方法属于 *gpu_usage_api_repo.repo @0xfaa1a0；返回结构 GpuUsageResponse=24B{Model string; Usage float64}，goresym+ELF 互证） |
| 源位 | /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:67（DWARF decl 与 pclntab pcfile 双口径一致，行号均 67，无分歧） |
| 指令数 | 306（entry 0xd2a540，排他端 0xd2ab65=组表 end_excl，body 1573B=0x625；asm 末条 JMP@0xd2ab60 长 5B 实算收口于 0xd2ab65；asm 头部标签 body_end(excl)=0xd2ab64 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=1600（=0x640，pclntab 槽位口径 entry..next entry 0xd2ab80（func1），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED（candidate 亦 0）：经 `repo` 接口由 service 层间接调用，如实声明 |
| 出边 | 直呼 17 条（全部 symtab 解析）：intid.IsPrivateBool 0xd1a0a0 @0xd2a593 / sync.(*Map).Load 0x47d220 ×3（@0xd2a5e0、0xd2a66c、0xd2aa93）/ runtime.newobject 0x412380 ×2（@0xd2a6a9 wg、0xd2a6cc 闭包）/ sync.(*WaitGroup).Add 0x480560 @0xd2a6c0（计数=1）/ runtime.newproc 0x448540 @0xd2a780（go func1）/ duffzero 0x4742f8 @0xd2a7aa（512B）/ config.GetCnf 0xd17160 @0xd2a7b3 / duffcopy 0x474580 ×2（@0xd2a7cd、0xd2a7f0，512B）/ runtime.mapaccess2_faststr 0x417a80 @0xd2a820 / time.Now 0x4d8300 ×3（@0xd2a840、0xd2a8d5、0xd2a9e4）/ log.NewLogger 0xd1b960 @0xd2a8c8 / strconv.FormatInt 0x48d160 @0xd2a936 / runtime.convTstring 0x40fd20 @0xd2a96b / zap.(*SugaredLogger).Info 0xad4940 @0xd2a9a0 / sync.(*WaitGroup).Wait 0x4806a0 @0xd2aa58 / runtime.gcWriteBarrier1 0x473ca0 @0xd2a6ee、0xd2a76c；gcWriteBarrier2 0x473cc0 @0xd2a729、0xd2a759 / morestack_noctxt.abi0 0x471de0 @0xd2ab40。间接 0 条（sync.Map.Load 为直呼，非间接） |

## 语义（伪源码重建；反汇编+反编译+ELF/symtab 数据直读三方一致，E5）
```go
// repo_result.go:67
func (r *repo) GetGpuUsage(c Context, modelType string) (GpuUsageResponse, error, int) {
    if intid.IsPrivateBool(c) {                                     // 0xd2a593 CALL（RAX=RBX,c.tab → RBX=RCX,c.data）；0xd2a5a0 TEST AL
        return GpuUsageResponse{}, nil, 0                           // 0xd2ab0a-0xd2ab21：XORPS XMM0+全零寄存器
    }
    u := -1.0
    if v, ok := config.ModelGpuUsageFallback.Load(modelType); ok {  // 0xd2a5c8 LEA 0x2265cc0（nm: config.ModelGpuUsageFallback sync.Map 全局）+ 0xd2a5e0 Load（key=iface{string 类型 0xf3a4c0, &modelType}）
        if f, ok2 := v.(float64); ok2 { u = f }                     // 0xd2a5ee hash 0x93592d94 复检 + 0xd2a600 类型==0xf3a600（float64 ELF 直读 Size=8 Kind=14）→ 0xd2a605 MOVSD；失配/缺失→ 0xd2a61b/0xd2a625 取 -1.0（@0x1af0f48 ELF 直读 float64=-1.0）
    }                                                               // u 存 [RSP+0x208]
    t := int64(0)
    if v, ok := config.ModelGpuUsageFallbackTimestamp.Load(modelType); ok {  // 0xd2a656 LEA 0x2265ce0（nm: config.ModelGpuUsageFallbackTimestamp）+ 0xd2a66c Load
        if i, ok2 := v.(int64); ok2 { t = i }                       // 0xd2a67a hash 0x99d6dd43 + 0xd2a683 类型==0xf3a700（int64 ELF 直读 Size=8 Kind=6）→ 0xd2a68f；失配/缺失→0
    }                                                               // t 存 [RSP+0x200]
    wg := new(sync.WaitGroup)                                       // 0xd2a6a2 newobject(0x1009b20，16B sync.WaitGroup ELF 直读)
    wg.Add(1)                                                       // 0xd2a6b6 EBX=1 + 0xd2a6c0
    go func1(wg, modelType, r, c)                                   // 0xd2a6c5 newobject(闭包类型 0x104e9a0，56B ELF 直读名 struct{F uintptr; X0 *sync.WaitGroup; X1 string; X2 *gpu_usage_api_repo.repo; X3 core.Context})：[闭包]=0xd2ab80 @0xd2a6d8、wg @+8 0xd2a6fe、modelType @+0x10/0x18 0xd2a745/0xd2a74a、r @+0x20 0xd2a749、c @+0x28/0x30 0xd2a755/0xd2a77c；0xd2a780 CALL runtime.newproc——每次调用无条件派生（新鲜缓存路径亦派生，刷新供后续调用）
    timeout := 10
    cfg, err := config.GetCnf()                                     // 0xd2a785-0xd2a7f0：duffzero 512B @0xd2a7aa + GetCnf @0xd2a7b3 + duffcopy 512B×2 @0xd2a7cd/0xd2a7f0
    if err == nil {                                                 // 0xd2a7f9 TEST RAX
        if v, ok := cfg.TimeoutConfig["gpu_usage_local_expire_second"]; ok {  // 0xd2a80d LEA 0xf8c440（map[string]int）+ 0xd2a814 key 29B @0x110ff85（ELF 直读）+ 0xd2a820 mapaccess2_faststr
            timeout = v                                              // 0xd2a833 CMOVNZ（默认 10 @0xd2a7fe/0xd2a82e）
        }
    }                                                               // timeout 存 [RSP+0x210]
    now := time.Now()                                               // 0xd2a840；Unix 秒分解用常量 wallToInternal 0xdd7b17f80 与 unixToInternal -0xe7791f700（0xd2a866-0xd2a8a3）
    elapsed := now.Unix() - t
    if int64(timeout) < elapsed {                                   // 0xd2a8af CMP R8,RDI；JGE 0xd2a9c9（新鲜则跳过日志）
        log.NewLogger(c).Info("gpu usage local data expire", strconv.FormatInt(time.Now().Unix()-t, 10))
            // 0xd2a8c8 NewLogger + 0xd2a8d5 第二次 time.Now + 0xd2a936 FormatInt(base 10) + 0xd2a96b convTstring + 0xd2a9a0 zap.Info（[2]any，elem0 gostr@0x1af4850——ELF 直读 28B "gpu usage local data expire " 含尾空格）
    }
    if u == -1.0 {                                                  // 0xd2a9c9-0xd2a9e2 UCOMISD [RSP+0x208] vs -1.0；相等（无缓存）→ 0xd2aa50
        wg.Wait()                                                   // 0xd2aa58 CALL Wait——阻塞等 goroutine 刷新完成
        u = -1.0
        if v, ok := config.ModelGpuUsageFallback.Load(modelType); ok {  // 0xd2aa7d-0xd2aa93 重读（第三处 Load）
            if f, ok2 := v.(float64); ok2 { u = f }                  // 0xd2aaa5/0xd2aab8 复检 + 0xd2aaba MOVSD
        }
        return GpuUsageResponse{Usage: u}, nil, 0                     // 0xd2aad4-0xd2aaeb：XMM0=u、Model=""（XOR EAX/EBX）、err nil、code 0
    }
    elapsed3 := time.Now().Unix() - t                                 // 0xd2a9e4 第三次 time.Now（有缓存路径复检）
    if int64(timeout) <= elapsed3 {                                   // 0xd2aa47 CMP R8,RDX；JGE 0xd2aaec——fresh（elapsed3<=timeout）直接返回缓存
    // 【R5V 勘误（S-20261211-002）】上行为报告面伪代码自相矛盾处：行文「timeout<=elapsed3」与注释/JGE 语义（fresh 判据 elapsed3<=timeout 时跳过）方向相反；asm 0xd2aa47 CMP+JGE 0xd2aaec 为准——交付侧已按 asm 落码（stale-if-fresh 直接返回），伪代码行不修改只挂勘误。
        return GpuUsageResponse{Usage: u}, nil, 0                     // 0xd2aaec-0xd2ab09：XMM0=[RSP+0x208]=u（stale-if-fresh 命中）
    }
    wg.Wait()                                                         // 0xd2aa58（过期路径：等刷新）
    /* 同上重读 ModelGpuUsageFallback → 返回 */                        // 0xd2aad4 出口共用
}
```
- 缓存协议（本函数+func1 两方共同行为，func1 侧细节见其报告）：config.ModelGpuUsageFallback（sync.Map[string]float64）存用量、config.ModelGpuUsageFallbackTimestamp（sync.Map[string]int64）存写入 Unix 秒；过期阈值取 ext 配置 TimeoutConfig["gpu_usage_local_expire_second"]（默认 10）。
- 返回语义矩阵：IsPrivate→零值；无缓存→wg.Wait+重读（刷新结果或 -1.0 兜底）；有缓存且 elapsed3<=timeout→直接返回缓存；有缓存但已过期→wg.Wait+重读。
- 返回寄存器映射：~r0 GpuUsageResponse{Model string @RAX/RBX, Usage float64 @XMM0}；~r1 error @RCX/RDI；~r2 int @RSI（0xd2aad4-0xd2aae0 加载序列）。
- time.Now().Unix() 分解常数：0xdd7b17f80（wall→internal 偏移）与 0xe7791f700（unixToInternal=6216721920）在三处 Now 分解中一致使用（0xd2a874-0xd2a8a3、0xd2a90a-0xd2a92d、0xd2aa19-0xd2aa3c）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| IsPrivate 早退 | 0xd2a593 CALL 0xd1a0a0；0xd2a5a2 JNZ 0xd2ab0a |
| 用量缓存 Load | 0xd2a5c8 LEA 0x2265cc0；0xd2a5e0 Load；float64 复检 0xd2a5ee/0xd2a600（0xf3a600） |
| 时间戳缓存 Load | 0xd2a656 LEA 0x2265ce0；0xd2a66c Load；int64 复检 0xd2a67a/0xd2a683（0xf3a700） |
| wg+goroutine 派生 | 0xd2a6a9 wg newobject；0xd2a6c0 Add(1)；0xd2a6cc 闭包 newobject（F=0xd2ab80）；0xd2a780 newproc |
| 超时查表 | 0xd2a80d-0xd2a833（key "gpu_usage_local_expire_second" 29B @0x110ff85；默认 10） |
| Unix 秒分解常数 | 0xdd7b17f80 @0xd2a874/0xd2a90a/0xd2aa19；-0xe7791f700 @0xd2a899/0xd2a923/0xd2a9b7 |
| 过期日志 | 0xd2a8c8-0xd2a9a0（gostr 0x1af4850，28B 含尾空格） |
| 三次 time.Now | 0xd2a840 / 0xd2a8d5 / 0xd2a9e4 |
| -1.0 哨兵 | 0x1af0f48（float64 -1.0，ELF 直读）；UCOMISD @0xd2a9da |
| Wait+重读出口 | 0xd2aa58 Wait；0xd2aa93 Load；0xd2aad4 返回；fresh 出口 0xd2aaec |

## 并发面（Go 专项）
- **P10 候选（PARTIAL）**：跨 goroutine 共享 sync.Map（config.ModelGpuUsageFallback/Timestamp，Load×3 本函数；Swap 写在 func1）——sync.Map 自身并发安全（runtime 直呼，无数据竞争）。本函数内 wg.Add(1)+go func1+wg.Wait 构成一次性同步；新鲜路径派生 goroutine 后不等待即返回（后台刷新）。判定：函数内同步模式完整可证（VERIFIED）；func1 的 Swap 与本函数 Load 间经 sync.Map 同步（VERIFIED，存在 happens-before 经 sync.Map 内部锁）。
- 无 channel；无 defer（wait/重读为顺序代码）；无 panic 构造（nil map/类型断言均用 ok 形式）。
- 全局读（无锁）：两个 sync.Map 全局指针本体（初始化后只读）、runtime.writeBarrier @0x22995e0（写屏障分支）、duffzero 前 RBP 链保护模式。

## 未决问题
1.（非阻塞）每次调用（含缓存新鲜路径）都无条件 wg.Add(1)+go func1：func1 内部自行判过期再决定是否请求（见 func1 报告 getTimeout("get_gpu_usage")），二进制事实如此；「刷新风暴」是否为源级意图不可判定。
2.（非阻塞）GetModelConfig 结果（InnerModel）仅 func1 使用；本函数不涉及。

## 证据分级
E1 nm symtab（IsPrivateBool/Map.Load/WaitGroup.Add/Wait/newproc/time.Now/FormatInt/convTstring/zap.Info/GetCnf/mapaccess2_faststr + 全局 config.ModelGpuUsageFallback@0x2265cc0、config.ModelGpuUsageFallbackTimestamp@0x2265ce0）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（0 DETERMINED 如实声明）+ rtti 方法签名；E5 ELF 数据直读（float64/int64/-1.0 哨兵/29B 超时 key/28B 日志 key/GpuUsageResponse 24B/WG 16B/闭包 56B 类型名）。
