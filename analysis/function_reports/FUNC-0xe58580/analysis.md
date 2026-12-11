// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimitForImagesV2
// function_id: FUNC-0xe58580
# FUNC-0xe58580 — `middleware.(*middleware).checkApikeyLimitForImagesV2`（图片限流 v2 核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForImagesV2(c core.Context, scene string, extra *T) (httpCode int, errCode int, reason string)`（第三参为调用方传入的场景标识串；*T 指针参用途未定，置信 B） |
| 源位 | middle_freq_limit_v2.go:74（DWARF） |
| 指令数 | 524（entry 0xe58580，body_end(excl) 0xe59268，body 3304B；master pclntab 槽位 3328B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FreqLimitForImages* 闭包族（DB 调用边直证：FreqLimitForImagesChangeBg.func1 @0xe54ba0、FreqLimitForImagesSimpleDraw.func1 @0xe57800 等——调用点传参 `MOV (%rdx),%rdi; 0x8(%rdx),%rsi` 取请求参数结构内字符串） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkApikeyLimitForImagesV2(c core.Context, scene string, …) (int, int, string) {
    apiKey := intid.ApiKeyString(c)                                  // 0xe585cb
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)    // fun[0]（0xe58621 区段，栈返回 duffcopy）
    action := ""
    if err != nil {
        prometheus.QpsCountLog(Wrapper)                              // 0xe586f4
        b, _ := json.Marshal(keyInfo)                                // 0xe58717
        log.NewLogger(c).log("admManageApi GetKeyInfo response", string(b), "model", scene, "err", msg, "errCode", errCode)
        action = "tools_enlarge"                                     // 13B@0x10faee3（错误回退动作名）
    } else {
        action = adm_manage_api_repo.GetPreReportAction(c)           // 0xe588da（0xd1de40）
    }
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)              // 0xe58900/0xe5890a
    limitKey := scene + "_" + admQid + "_" + action                  // concatstring5 0xe58952
    rdb := m.cache.Client()                                          // cache fun[0]
    script := redis.NewScript(luaSource 509B@0x113f8d2)              // 0xe58996
    limiter := SlidingWindowLimiter{cmdable: rdb, script: script, window: 60000000000, limit: 10000}   // 60s/10000 @0xe589a4 区段
    allowed, err2 := limiter.Limit(c, limitKey)                      // 0xe58a80 → FUNC-0xe582e0
    if err2 != nil {
        log.NewLogger(c).log("images limit err", err2, "limitKey:", limitKey)
        t, e := rdb.Type(c, limitKey)                                 // cmdable.Type 0xe58c47（0x97ecc0）
        if e != nil { log…("images checking key type error:", e, "keyType:", t) }
        if t != "none" && t != "zset" {                              // 0x656e6f6e/0x7465737a 4字节比较 @0xe58exx
            if _, e2 := rdb.Del(c, limitKey); e2 != nil { log…("images deleting key error:", e2) }   // 0xe58ea5（0x97b560）
        }
    }
    if !allowed { return 200, 0, "" }                               // Lua 返 false（未达阈值）→ 放行
    // 超限（Lua 返 true）：
    prometheus.QpsCountLog(1.0, "checkApikeyLimitForImages"+intid.ApiKeyNameString(c))   // 0x1109c61 25B 前缀 + concatstring2
    imgType := images_service.GetImageType(c)                        // 0xe590a6（0xd45a00）
    log.NewLogger(c).log(imgType, limitKey, 10000,
        fmt.Sprintf(" images hit minute req limit limitKey:%s imagesPerMin:%d,", limitKey, 10000))   // 57B@0xe59139 区段
    return 429, 1005, "api-key请求图片数超出分钟限制"                  // 0xe5923x（0x1ad/0x3ed；40B@0x111f74f）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetKeyInfo | 0xe585cb ApiKeyString；0xe58621 区段 fun[0] 间接调用 + duffcopy 0xe585eb/0xe5864a |
| action 回退 | 0xe588da GetPreReportAction；错误分支 zap 五参 + "tools_enlarge" 13B@0x10faee3 |
| 限流键 | 0xe58900/0xe5890a AdmQidInt+FormatInt；0xe58952 concatstring5（scene/「_」/admQid/「_」/action） |
| Lua/limiter | 0xe5898a EBX=0x1fd(509B)+0xe5898f `LEA RAX,[0x113f8d2]`+0xe58996 NewScript；window=0xdf8475800(60s)/limit=10000 @0xe5899b-0xe589a4 区段 |
| Limit | 0xe58a80 `CALL 0xe582e0`；返回 bool：false→0xe58exx 放行 (0xc8,0,"") |
| 类型自愈 | 0xe58c47 cmdable.Type；0x656e6f6e("none")/0x7465737a("zset") 4B 比较；0xe58ea5 cmdable.Del |
| 超限返回 | 0xe59139 Sprintf(57B)；0xe5923x (0x1ad,0x3ed,40B@0x111f74f "api-key请求图片数超出分钟限制") |

## 未决问题（置信声明）
1. scene 参数语义 = 调用方闭包从请求参数结构取出的场景/应用标识串（直证寄存器流；具体字段名置信 B）。
2. extra 指针参（R8，调用点 `LEA R8,[RSP+0x60]`）用途未定（置信 B；不参与限流键与判定主链）。
3. GetKeyInfo 错误不中止——action 回退 "tools_enlarge" 后继续限流判定（置信 A，伪代码控制流）。

## 证据分级
E1/E2/E3/E5 同批惯例；Lua 全文为跨函数共享证据（见 FUNC-0xe582e0 报告）。

【整改注记 S-20261211-016（波1 外审 P2×2）】①报告面 Limit(c,…)/Type(c,…)/Del(c,…) 与 asm 一致——ctx 实参精确形态为 c.RequestContext()（gin slot38 fun[38]@+0x148，调用前 [0x218]/[0x220] 两字装载 0xe58a54/0xe58a5c；Type/Del 同源 0xe58c1b/0xe58e81）；波1 初稿误落 context.Background()，已恢复请求 Context 传递。②第三参恢复 *int 指针形态（调用点 0xe54b9b/0xe577fb LEA R8,[RSP+0x60]=&samples，samples=栈局部 int 常量 1；函数体内 R8 零读取，用途未决维持置信 B）。
