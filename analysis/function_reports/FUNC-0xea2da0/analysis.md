# FUNC-0xea2da0 — `app/internal/web/service/crontab_service.(*service).checkLicense`（许可服务检查，TLS GET）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (s *service) checkLicense() bool`（DWARF 原型 [recv_artificial]：bool ~r0） |
| 源位 | /go/src/app/internal/web/service/crontab_service/service_sync_redis_freqlimit_info.go:69（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 465（entry 0xea2da0，排他端 0xea37c5，body 2597B；asm 头部标签 body_end(excl)=0xea37c4 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 2624B（function_master.function_size 口径），含对齐填充 27B） |
| 入边 | DB 冻结调用图 1 条 DETERMINED：本包 SyncRedisLicenseInfo @0xea2d0b（小写未导出，包外零入边） |
| 出边 | 直呼 52 条全 DETERMINED（见 evidence）；关键业务边：config.GetCnf(0xd17160) @0xea2df3 / os.ReadFile(0x4f6520) @0xea2e71 / time.Now @0xea2e97 / strconv.FormatInt @0xea2eec / x509.CertPool.AppendCertsFromPEM(0x6d34a0) @0xea2f86 / context.WithTimeout @0xea2fa0 / httplib.NewBeegoRequestWithCtx @0xea2fd2 / mapaccess2_faststr ×2 @0xea2ff7/0xea31c2 / mapassign_faststr ×4 @0xea30a7/0xea3160/0xea3260/0xea32f4 / httplib.Bytes(0xd0a560) @0xea33f4 / json.Unmarshal(0x51b400) @0xea3457 / memequal @0xea3498 / zap.S(0xad1580) ×3 @0xea3511/0xea3637/0xea3703 / SugaredLogger.Error ×3 @0xea35f4/0xea36c0/0xea378a；间接 0（cancel 为 (*cancel.F) 直接调用形态） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// service_sync_redis_freqlimit_info.go:69
func (s *service) checkLicense() bool {
    var cancel context.CancelFunc
    response := &struct{ Code int `json:"code"`; Timestamp string `json:"timestamp"`; Msg string `json:"msg"` }{}
        // 0xea3341 区域 newobject；匿名结构类型 0x10023e0（40B，E5 字段表+tag 直读；其 type:.eq 见 FUNC-0xea37e0）
    cfgContent, err := config.GetCnf()               // 0xea2dea duffzero 512B（E5）+ 0xea2df3 CALL + duffcopy 512B ×2 @0xea2e0d/0xea2e30
    api := cfgContent.<string 字段@472>              // 0xea2e39 TEST RAX,RAX；err!=nil → EDX/ECX=0（空串）@0xea2e3e-0xea2e40；
                                                     // 成功：RCX=[RSP+0x520]/RDX=[RSP+0x528]（副本 [RSP+0x348]+0x1D8=472 ptr / +0x1E0=480 len）
                                                     // 字段名归 B14 MOD-001 ConfigExtCnfFile 布局（DWARF @0x16b93f），本报告按偏移引用
    caCert, err := os.ReadFile("/go/src/certs/ca.crt")   // 0xea2e65 LEA RAX,[0x1103584] + 0xea2e6c MOV EBX,0x14（20B，E5 直读）+ 0xea2e71 CALL
    if err != nil {                                  // 0xea2e76 TEST RDI,RDI；0xea2e79 JNZ 0xea36f3
        zap.S().Error("check license read crt file fail ", err.Error())   // zap.S @0xea3703；tag 头 @0x1af1c70 → 33B @0x11154a3（E5）；Error @0xea378a（2 参）
        return false
    }
    timestamp := strconv.FormatInt(time.Now().Unix(), 10)   // 0xea2e97 Now + unix 提取（0xea2e9c-0xea2ee6 溢出/除算）+ 0xea2eec FormatInt
    caCertPool := x509.NewCertPool()                 // 0xea2f02/0xea2f0f makemap_small ×2（CertPool.byName/haveSum 内联）+ 0xea2f23 newobject
    caCertPool.AppendCertsFromPEM(caCert)            // 0xea2f86 CALL 0x6d34a0
    ctx, cancel := context.WithTimeout(context.Background(), 1*time.Second)   // 0xea2f8b LEA 0x1b007b0(backgroundCtx) + 0xea2f92 LEA 0x2298dc0(zerobase) + 0xea2f99 MOV ECX,0x3b9aca00（1e9 ns=1s）+ 0xea2fa0 CALL；defer 标志 [RSP+0x207]=1 @0xea2fad
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")   // 0xea2fd2（method="GET" 3B）
    if _, ok := req.params["timestamp"]; !ok { req.params["timestamp"] = []string{timestamp} }   // 0xea2ff7 mapaccess + 0xea30a7 mapassign（[]string 1 元素）
    else { append 现有 }                              // 0xea3027 growslice 路径
    if _, ok := req.params["server_name"]; !ok { req.params["server_name"] = []string{"gateway"} }   // 0xea31c2 mapaccess + 0xea3160/0xea3260 mapassign；"gateway" 7B @0x10f3cf1（E5）；append @0xea31f1/0xea32b6
    transport := &http.Transport{}
    tlsCfg := &tls.Config{RootCAs: caCertPool, InsecureSkipVerify: true}
                                                     // 0xea3341 newobject(Transport 类型 0x10c8f00)；0xea3355 newobject(tls.Config 类型 0x10c5320)
                                                     // [tlsCfg+0x60]=pool（RootCAs@96）@0xea337d；[tlsCfg+0xa0]=1（InsecureSkipVerify@160）@0xea3381
                                                     // [transport+0xa0]=tlsCfg（TLSClientConfig）@0xea33bb
    req.setting.Transport = transport               // 0xea33c2 LEA RDX,[0x1af7200]（RoundTripper itab）+ [req.setting+0x58]/[+0x60] 装配
    res, err := req.Bytes()                          // 0xea33f4 CALL
    if err != nil {
        zap.S().Error("request license check fail ", err.Error())   // zap.S @0xea3637；tag 头 @0x1af1c80 → 27B @0x110c843（E5）；Error @0xea36c0（2 参）
        cancel(); return false
    }
    err = json.Unmarshal(res, response)              // 0xea3457（目标指针类型 0xf28920 @0xea3445）
    if err != nil {
        zap.S().Error("unmarshal license check response err res :", err.Error(), string(res))   // zap.S @0xea3511；tag 头 @0x1af1c90 → 42B @0x1121cbb（E5）；Error @0xea35f4（3 参）
        cancel(); return false
    }
    return response.Code == 0 && response.Timestamp == timestamp
        // 0xea3471 CMP qword [RSI],0（Code@0）；0xea3477/0xea3483 len CMP；0xea3498 memequal（Timestamp@8 与本地 timestamp 串比较）
        // 成功 [RSP+0x206]=1 @0xea34a5；各出口显式 (*cancel)(cancel)（defer 编译展开）
}
```
- 判定语义：许可服务响应 `code==0` 且响应回显的 `timestamp` 与本地生成的 Unix 秒串**逐字相等** → true。防重放设计（服务端回显请求携带的 timestamp）。
- 请求形态：GET api（来自配置@472），query 参数 timestamp=<Unix 秒>、server_name=gateway；TLS 自定义 CA（/go/src/certs/ca.crt）。
- **安全观察（如实落档）**：tls.Config 同时设置 RootCAs 与 `InsecureSkipVerify=true`（@0xea3381 直证）——Go 语义下跳过证书链校验，RootCAs 实际不生效；P07 重建须保持行为等价，P10 验证时作为配置开关项。ReadFile 失败（证书缺失）→ false（许可失效方向，fail-closed）。
- 凭据面：无静态凭据（CA 文件+时间戳即可，靠 server_name 标识）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 配置 URL 字段 | 0xea2e44/0xea2e4c `[RSP+0x520]/[RSP+0x528]`（副本+0x1D8=472/+0x1E0=480）；err→空串 0xea2e3e |
| CA 读取 | 0xea2e65 LEA 0x1103584 + 0x14（"/go/src/certs/ca.crt"，E5）；0xea2e71 CALL；失败分支 0xea2e79 JNZ 0xea36f3 |
| 时间戳 | 0xea2e97 Now；0xea2eec FormatInt |
| CA 池 | 0xea2f86 CALL AppendCertsFromPEM |
| 1s 超时 | 0xea2f99 `MOV ECX,0x3b9aca00`；0xea2fa0 CALL；defer 标志 0xea2fad |
| 参数写入 | timestamp @0xea2ff7/0xea30a7；server_name="gateway" @0x10f3cf1（E5）+ 0xea3160/0xea3260 |
| TLS 装配 | 0xea3341/0xea3355 newobject；[tls+0x60]=pool @0xea337d；**[tls+0xa0]=1 @0xea3381（InsecureSkipVerify）**；itab 0x1af7200 @0xea33c2 |
| 判定 | 0xea3471 Code==0；0xea3483 len CMP；0xea3498 memequal；成功 0xea34a5 |
| zap 三出口 | @0xea35f4（3 参 unmarshal）/0xea36c0（2 参 api）/0xea378a（2 参 crt）；tag 头 0x1af1c70/0x1af1c80/0x1af1c90（E5） |

## 端点/协议语义
GET `<配置字段@472>`?timestamp=<Unix 秒>&server_name=gateway（beego params 形态）；TLS：自定义 CA + InsecureSkipVerify=true；响应 {code,timestamp,msg} JSON；code==0 且 timestamp 回显一致 → 许可有效。

## 并发面（Go 专项）
- 无 goroutine/channel/mutex；defer cancel 编译展开为各出口显式调用（标志 [RSP+0x207]）；运行于 SyncRedisLicenseInfo 的 10s 轮询循环（单 goroutine，B14 实证的 router 后台 goroutine 链），无并发重入。

## 未决问题
1. 配置字段@472 的键名与取值（许可服务 URL）归 B14 MOD-001 config 字典；ISSUE-P01-001 谱系（ext 外部配置）不变。
2. InsecureSkipVerify=true + RootCAs 的意图矛盾（配置迁移遗留或刻意内网放行）——源码不可考，P07 保持行为等价并注记；建议 P10 以开关矩阵验证两种 TLS 形态。
3. /go/src/certs/ca.crt 为容器内路径——部署面事实，P08 配置字典登记。

## 证据分级
E1 symtab/DWARF；E2 asm/伪代码逐坐标；E3 DB 出边 52 条全 DETERMINED + 入边（轮询循环）；E5 ELF 直读（CA 路径/gateway/三个 zap tag、tls.Config 字段偏移写、1s/60s 立即数、匿名结构 0x10023e0 字段+tag）。

> 【勘误（R5W 对抗复核，S-20261211-004 裁定成立）】本报告伪代码 `req.params` 直访形态不可编译——源级形态为 beego Param() 整体内联（httplib.go:268 与 asm mapaccess2×2/mapassign×4/growslice×2 逐一吻合）；交付侧已按内联形态落码。
