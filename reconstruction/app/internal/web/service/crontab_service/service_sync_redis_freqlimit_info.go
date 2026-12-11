// Reconstruction of app/internal/web/service/crontab_service
// — MOD-035（P07-B42 实施轮 w42b：包唯一源文件 service_sync_redis_freqlimit_info.go，
// 2 业务函数全量零占位 + 1 匿名 struct type:.eq 照录登记不落源码）。
//
// 语义依据（P06-B20 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xea2da0, FUNC-0xea2ce0/
//	    {analysis.md, disassembly.asm, metadata.json, evidence.json, pseudocode_ghidra.c}
//	交叉：FUNC-0xea5420（P06-B14 MOD-010，router.go:88 后台 goroutine，唯一业务调用
//	即 SyncRedisLicenseInfo @0xea5489——本包为 Redis 许可状态心跳后台任务）。
//
// 本文件面（源位 = DWARF decl_line）：
//
//	SyncRedisLicenseInfo  service_sync_redis_freqlimit_info.go:56  FUNC-0xea2ce0（192B 槽位）
//	checkLicense          service_sync_redis_freqlimit_info.go:69  FUNC-0xea2da0（2624B 槽位）
//
// 结构体面：service 载体唯一被触及字段 cache（cache.Repo 接口，offset 0）。证据：
// 0xea2d19-0xea2d80 两分支 Set 调用 itab=[RDX]/data=[RDX+8]（recv 即 iface 双字）；
// FUNC-0xea5420 asm 0xea546c-0xea5484 由 resource+0x28/+0x30 直接在调用者栈上构造
// 16B 接收者（{itab,data} 零分配）——service 除 cache 外无其他字段被任何已归档证据触及，
// 本文件按最小触及面落码；其余字段如 P08 router 轮暴露再扩。
//
// 受控前置面（shim）披露：包级构造器（New）在 pclntab/function_master 无独立符号
// （3 行 = 2 业务 + 1 type:.eq），调用面被整体内联进 FUNC-0xea5420（0xea546c-0xea5484
// 栈上复合字面量直证）。原始构造表达式名不可考，按 openai_tokenize_repo 受控前置面
// 先例落 New(repo cache.Repo) *service——产出的接收者与 asm 逐字等价（单字段 iface），
// router 轮交付时按其 asm 复核。
//
// 报告面勘误/落定（本批独立证据裁定，不改 analysis/ 报告文件）：
//   - FUNC-0xea2da0 报告伪代码将 timestamp/server_name 参数写入记为 req.params 直接
//     mapaccess2/mapassign——beego v2.1.6 BeegoHTTPRequest.params 为非导出字段
//     （httplib.go:118，亲读），app 侧源码不可直访；beego.Param(key,value)
//     （httplib.go:268-272）体即「mapaccess2 命中 append / 未命中 []string{value}」，
//     与 asm 0xea2ff7-0xea32f4 的 mapaccess2_faststr×2+mapassign_faststr×4+growslice
//     形态逐一吻合 → 源级形态为 req.Param("timestamp", timestamp) /
//     req.Param("server_name", "gateway")（beego.Param 整体内联展开）。
//   - transport/TLS 装配（0xea3341-0xea33bb newobject×2 + 字段写）为
//     &http.Transport{} + &tls.Config{...} 字面量 + SetTransport 内联（beego v2.1.6
//     SetTransport 单行 setter，openai_model_repo B37 轮已定性）。
//
// 安全观察如实注记（FUNC-0xea2da0 报告第 60 行直证）：tls.Config 同时设 RootCAs 与
// InsecureSkipVerify=true（[tls+0xa0]=1 @0xea3381）——Go 语义下跳过证书链校验，
// RootCAs 实际不生效；重建保持行为等价（P10 建议开关矩阵验证）。
//
// R-state：R06（2 业务函数 + service 载体 + 受控前置面 New）。
//
// 行为偏差：无。编译器样板（newobject/写屏障/morestack/defer cancel 编译展开
// 0xea2fad 标志）由 Go 源级语义天然涵盖。
//
// §12 注记：本文件不含凭据/内网地址（api 来自运行时配置 LicenseApi @472，非静态字面量；
// "/go/src/certs/ca.crt" 为容器内证书路径部署面事实，FUNC-0xea2da0 报告 E5 直读）。
package crontab_service

import (
	"context"
	"crypto/tls"
	"crypto/x509"
	"encoding/json"
	"net/http"
	"os"
	"strconv"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"go.uber.org/zap"                          // DEP-068 v1.24.0

	"app/internal/pkg/cache"
	"app/internal/pkg/config"
)

// service — 单字段载体（cache.Repo iface 双字，offset 0；见头注结构体面证据）。
type service struct {
	cache cache.Repo
}

// New — 受控前置面 shim（无独立符号；调用面整体内联进 FUNC-0xea5420，
// 披露见头注）。
func New(repo cache.Repo) *service {
	return &service{cache: repo}
}

// service_sync_redis_freqlimit_info.go:56。许可状态后台同步循环（39 指令/188B body/192B
// 槽位；入边 router NewHTTPServer.func1 @0xea5489，B14 FUNC-0xea5420 实证后台 goroutine）。
// 每 10s（0xea2cf7 MOV RAX,0x2540be400）轮询 checkLicense，结果以 60s TTL 覆盖写 Redis 键
// license_status（"1"@0x1aedeb8 / "0"@0x10e8df9，E5 直读；Set=cache.Repo itab fun[12]
// @0xea2d46/0xea2d80；TTL 60s>轮询 10s，键不会在两轮之间过期）。
func (s *service) SyncRedisLicenseInfo() {
	for {
		time.Sleep(10 * time.Second)
		if s.checkLicense() {
			s.cache.Set("license_status", "1", 60*time.Second)
		} else {
			s.cache.Set("license_status", "0", 60*time.Second)
		}
	}
}

// service_sync_redis_freqlimit_info.go:69。许可服务检查（465 指令/2597B body/2624B 槽位；
// 入边 SyncRedisLicenseInfo @0xea2d0b，包外零入边）。
// 链路：GetCnf → LicenseApi@472（err→空串 @0xea2e3e）→ 读 /go/src/certs/ca.crt
// （失败 zap fail-closed false）→ timestamp=FormatInt(Now().Unix()) → CA 池 →
// 1s 超时 ctx（0xea2f99 MOV ECX,0x3b9aca00）→ GET api + Param timestamp/server_name
// → Transport{TLS InsecureSkipVerify=true @0xea3381} → Bytes → Unmarshal 匿名
// {code,timestamp,msg} → 判定 Code==0（@0xea3471）且 Timestamp 回显逐字相等
// （len @0xea3483 + memequal @0xea3498，防重放设计）。
func (s *service) checkLicense() bool {
	var cancel context.CancelFunc
	response := &struct {
		Code      int    `json:"code"`
		Timestamp string `json:"timestamp"`
		Msg       string `json:"msg"`
	}{} // 匿名结构 40B，类型 0x10023e0；其 type:.eq=FUNC-0xea37e0（照录不落源码）
	cfgContent, err := config.GetCnf() // 0xea2df3 CALL + 512B duffcopy ×2
	api := ""
	if err == nil {
		api = cfgContent.LicenseApi // 副本 +0x1D8=472 @0xea2e44/0xea2e4c；err→空串 @0xea2e3e
	}
	caCert, err := os.ReadFile("/go/src/certs/ca.crt") // 0xea2e65 LEA 0x1103584 + EBX=0x14；0xea2e71 CALL
	if err != nil {
		zap.S().Error("check license read crt file fail ", err.Error()) // tag 头 @0x1af1c70→33B；Error @0xea378a
		return false
	}
	timestamp := strconv.FormatInt(time.Now().Unix(), 10)                   // Now @0xea2e97；FormatInt @0xea2eec
	caCertPool := x509.NewCertPool()                                        // makemap_small ×2（byName/haveSum 内联）+ newobject @0xea2f23
	caCertPool.AppendCertsFromPEM(caCert)                                   // 0xea2f86 CALL 0x6d34a0
	ctx, cancel := context.WithTimeout(context.Background(), 1*time.Second) // 0xea2f99/0xea2fa0；defer 标志 @0xea2fad
	defer cancel()
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET") // 0xea2fd2（"GET" 3B）
	req.Param("timestamp", timestamp)                      // beego.Param 内联：mapaccess2 @0xea2ff7 + append/mapassign @0xea30a7
	req.Param("server_name", "gateway")                    // "gateway" 7B @0x10f3cf1；@0xea31c2/0xea3160
	transport := &http.Transport{}                         // newobject Transport 类型 0x10c8f00 @0xea3341
	tlsCfg := &tls.Config{                                 // newobject tls.Config 类型 0x10c5320 @0xea3355
		RootCAs:            caCertPool, // [tls+0x60] @0xea337d
		InsecureSkipVerify: true,       // [tls+0xa0]=1 @0xea3381（直证；见头注安全观察）
	}
	transport.TLSClientConfig = tlsCfg // [transport+0xa0] @0xea33bb
	req.SetTransport(transport)        // itab 0x1af7200 @0xea33c2；req.setting+0x58/+0x60
	res, err := req.Bytes()            // 0xea33f4 CALL
	if err != nil {
		zap.S().Error("request license check fail ", err.Error()) // tag 头 @0x1af1c80→27B；Error @0xea36c0
		return false
	}
	if err := json.Unmarshal(res, response); err != nil { // 0xea3457（目标指针类型 0xf28920）
		zap.S().Error("unmarshal license check response err res :", err.Error(), string(res)) // tag 头 @0x1af1c90→42B；Error @0xea35f4
		return false
	}
	return response.Code == 0 && response.Timestamp == timestamp
}
