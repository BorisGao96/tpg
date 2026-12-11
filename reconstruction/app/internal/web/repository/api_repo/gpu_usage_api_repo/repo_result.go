// Reconstruction of app/internal/web/repository/api_repo/gpu_usage_api_repo — P07-B41
// 实施轮（B41 repos 残量收尾批，6 函数全量实现：getTimeout/getDomain/GetGpuUsage/
// GetGpuUsage.func1/func1.1/func1.2，asm-first R06，零占位零 Mock；Repo 接口/repo 载体/
// New 构造器已由 B40 前置面交付，本轮仅以本文件替换 repo_stub.go 中受控 panic 占位方法体，
// stub 文件其余字节零改动）。
//
// 语义依据（五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd2a540, FUNC-0xd2ab80, FUNC-0xd2b6e0, FUNC-0xd2b680,
//	FUNC-0xd2a420, FUNC-0xd2a400/
//	    {analysis.md, disassembly.asm, evidence.json, metadata.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序）：getTimeout:55 / getDomain:27 / GetGpuUsage:67 /
// GetGpuUsage.func1:96 / func1.1:97 / func1.2:102。
//
// ── 关键判定 ────────────────────────────────────────────────────────────────
//
//  1. 缓存协议（GetGpuUsage + func1 两方共同行为）：config.ModelGpuUsageFallback
//     （sync.Map[string]float64，@0x2265cc0）/ ModelGpuUsageFallbackTimestamp
//     （[string]int64，@0x2265ce0）双全局（nm B 直证，MOD-004 fallbacks.go 已交付）；
//     过期阈值 TimeoutConfig["gpu_usage_local_expire_second"]（0x110ff85/29）缺省 10。
//
//  2. goroutine 协议：每次 GetGpuUsage 调用无条件派生 func1（新鲜缓存路径亦派生——
//     0xd2a780 newproc 位于缓存判定之前，刷新供后续调用）；u==-1.0（无缓存）或缓存过期
//     时 wg.Wait() 阻塞等刷新后重读；新鲜缓存直返。func1 以 defer func1.1（recover 守卫，
//     slot0）/defer wg.Done()（func1.2 包装，slot1）/defer cancel()（slot2）保证 WaitGroup
//     归零与 ctx 释放；open-coded defer 出口 LIFO 序 = cancel→Done→守卫（deferBits
//     [RSP+0x16f] 序列 0xd2ada7..0xd2b657 直证）。GetModelConfig 错误出口先于 cancel 注册，
//     只跑 Done+守卫。
//
//  3. func1.1 recover 守卫（FUNC-0xd2b6e0）：zap.S() 全局实例（非 log 包装）Error 级
//     输出 "panic recover. err: <值> <debug.Stack()>"——吞掉 goroutine 体内任意 panic，
//     防进程崩溃；无 panic 零开销。func1.2（FUNC-0xd2b680）为 defer wg.Done() 的方法值
//     包装（runtime 生成形态，源码即 defer wg.Done()）。
//
//  4. GENERATED 不落源码：FUNC-0xd2b800 type:.eq gpu_usage_api_repo.repo（160B，
//     ifaceeq 等值比较）为编译器对载体类型的自动生成物——repo 结构落码后重建编译器自行
//     生成（沿 openai_model_repo B37 先例）；PrometheusBuilder.FilterChain 方法值包装
//     0xd257c0 同口径（B32）。
//
//  5. func1 的 URL：domain 恒空（getDomain 存根）→ api 实为相对路径
//     "/getUsage?model=<name>"；name=modelType，modelConfig.InnerModel 非空时替换
//     （0xd2ae08 区）。Usage 钳制 >1.0→1.0（0xd2b50b 常量 1.0@0x1af0e78）。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log}、
// adm_manage_api_repo（Repo 接口面）、beego v2.1.6（DEP-003）、pkg/errors v0.9.1、
// go.uber.org/zap（DEP-068）、gin-core（DEP-082 类型面）。
//
// §12 注记：本文件不含凭据/内网地址。
package gpu_usage_api_repo

import (
	"context"
	"encoding/json"
	"net/http"
	"net/textproto"
	"strconv"
	"strings"
	"sync"
	"time"

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6
	"go.uber.org/zap"                          // DEP-068（func1.1 recover 守卫直用 zap.S 全局实例，头注判 3）
	"runtime/debug"

	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
)

// Reconstruction of FUNC-0xd2a420 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:55。场景超时查询助手（52 指令，与 datasets 包指令级同构）：缺省 500
// （0xd2a4be/0xd2a4f2 MOV ESI,0x1f4）；本组唯一调用方 func1 以字面量 "get_gpu_usage"
// （0x10fb46c/13）调用。
func getTimeout(scene string) time.Duration {
	cfg, err := config.GetCnf() // 0xd2a473 CALL config.GetCnf + 双 512B duffcopy（0xd2a48d/0xd2a4b0）
	if err != nil {             // 0xd2a4b9 TEST RAX；0xd2a4bc JZ
		return 500 * time.Millisecond // 0xd2a4be MOV ESI,0x1f4
	}
	ms, ok := cfg.TimeoutConfig[scene] // 0xd2a4c5 字段@192；0xd2a4e4 CALL mapaccess2_faststr
	if !ok {
		ms = 500 // 0xd2a4f2 MOV ESI,0x1f4 缺省（0xd2a4f7 CMOVNZ）
	}
	return time.Duration(ms) * time.Millisecond // 0xd2a4fb IMUL RAX,RSI,0xf4240
}

// Reconstruction of FUNC-0xd2a400 (P06-B41) — evidence: analysis.md (E2); R-state: R06
// repo_result.go:27。恒空串存根（3 指令 XOR/XOR/RET 0xd2a400-0xd2a404），Context 参数
// 未消费；func1 的请求 URL 实为相对路径（头注判 5）。
func getDomain(c gin_core.Context) string {
	return "" // 0xd2a400 XOR EAX,EAX；0xd2a402 XOR EBX,EBX；0xd2a404 RET
}

// Reconstruction of FUNC-0xd2a540 (P06-B41) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:67。GPU 用量查询（~600 指令）：IsPrivateBool 门卫（缺省 true → 零值出口
// 0xd2ab0a）→ 双缓存 Load（float64 0xf3a600/int64 0xf3a700 断言）→ 无条件派生 func1
// （头注判 2）→ 过期日志（"gpu usage local data expire " 28B 含尾空格，0x1af4850）→
// 返回矩阵：无缓存（u==-1.0 精确比较，哨兵 -1.0@0x1af0f48）→ wg.Wait+重读；有缓存且
// elapsed3<=timeout → 直返缓存；有缓存过期 → wg.Wait+重读。三次 time.Now（0xd2a840/
// 0xd2a8d5/0xd2a9e4——过期日志分支内第二次 Now 取差值串）。
func (r *repo) GetGpuUsage(c gin_core.Context, modelType string) (gpu_usage_api_entity.GpuUsageResponse, error, int) {
	if intid.IsPrivateBool(c) { // 0xd2a593 CALL；0xd2a5a0 TEST AL
		return gpu_usage_api_entity.GpuUsageResponse{}, nil, 0 // 0xd2ab0a 零值出口
	}
	u := -1.0                                                      // 0xd2a61b/0xd2a625 缺省哨兵（0x1af0f48 float64 -1.0）
	if v, ok := config.ModelGpuUsageFallback.Load(modelType); ok { // 0xd2a5e0 Load（@0x2265cc0）
		if f, ok2 := v.(float64); ok2 { // 0xd2a600 类型==0xf3a600
			u = f // 0xd2a605 MOVSD
		}
	}
	t := int64(0)
	if v, ok := config.ModelGpuUsageFallbackTimestamp.Load(modelType); ok { // 0xd2a66c Load（@0x2265ce0）
		if i, ok2 := v.(int64); ok2 { // 0xd2a683 类型==0xf3a700
			t = i
		}
	}
	var wg sync.WaitGroup // 0xd2a6a2 newobject（16B sync.WaitGroup，0x1009b20）
	wg.Add(1)             // 0xd2a6c0
	go func() {           // 0xd2a780 CALL runtime.newproc（每次调用无条件派生——新鲜缓存路径亦派生，头注判 2）
		getGpuUsageFetch(&wg, modelType, r, c) // 闭包 0x104e9a0 56B{F=0xd2ab80;X0 wg;X1 modelType;X2 r;X3 c}
	}()
	timeout := 10 // 0xd2a7fe MOV 缺省 10
	cfg, err := config.GetCnf()
	if err == nil {
		if v, ok := cfg.TimeoutConfig["gpu_usage_local_expire_second"]; ok { // 0xd2a814（键 0x110ff85/29）
			timeout = v // 0xd2a833 CMOVNZ
		}
	}
	now := time.Now()                  // 0xd2a840
	if int64(timeout) < now.Unix()-t { // 0xd2a8af CMP R8,RDI；JGE 0xd2a9c9（新鲜则跳过日志）
		log.NewLogger(c).Info("gpu usage local data expire ", strconv.FormatInt(time.Now().Unix()-t, 10)) // R5V P1-3 勘误：28B 含尾空格（0x1af4850 gostr 直读 len=0x1c）——初稿 27B 缺尾空格
		// 0xd2a8c8 NewLogger + 0xd2a8d5 第二次 time.Now + 0xd2a936 FormatInt + 0xd2a9a0 zap.Info（0x1af4850/28B）
	}
	if u == -1.0 { // 0xd2a9da UCOMISD vs -1.0（无缓存）
		wg.Wait() // 0xaa58 → 0xd2aa58 阻塞等刷新
		u = -1.0
		if v, ok := config.ModelGpuUsageFallback.Load(modelType); ok { // 0xd2aa93 重读（第三处 Load）
			if f, ok2 := v.(float64); ok2 {
				u = f
			}
		}
		return gpu_usage_api_entity.GpuUsageResponse{Usage: u}, nil, 0 // 0xd2aad4（Model="" XOR 装配）
	}
	if int64(timeout) >= time.Now().Unix()-t { // 0xd2aa47 CMP R8,RDX；JGE 0xd2aaec（timeout>=elapsed3 → fresh 直返缓存） // 0xd2a9e4 第三次 time.Now + 0xd2aa47 CMP；JGE 0xd2aaec
		return gpu_usage_api_entity.GpuUsageResponse{Usage: u}, nil, 0 // 0xd2aaec fresh 缓存命中直返
	}
	wg.Wait() // 过期路径：等刷新
	u = -1.0
	if v, ok := config.ModelGpuUsageFallback.Load(modelType); ok { // 与 0xd2aad4 出口共用重读
		if f, ok2 := v.(float64); ok2 {
			u = f
		}
	}
	return gpu_usage_api_entity.GpuUsageResponse{Usage: u}, nil, 0
}

// getGpuUsageFetch — Reconstruction of FUNC-0xd2ab80 (P06-B41)，GetGpuUsage.func1 闭包体
// （evidence: analysis.md (E2/E3/E5); R-state: R06；repo_result.go:96）。异步刷新 goroutine：
// defer 三件套 LIFO（头注判 2）→ r.admManageApi.GetModelConfig（接口方法 0xd2acb3 CALL RDX）
// 失败仅日志早退 → GET domain+"/getUsage?model=<name>"（domain 恒空，头注判 5）→ 双
// cancel 静默过滤/log → Unmarshal 失败日志早退 → Usage 钳制 ≤1.0（0xd2b519 写回）→
// Swap 写回用量与 Unix 秒时间戳（0xd2b575/0xd2b620）。
func getGpuUsageFetch(wg *sync.WaitGroup, modelType string, r *repo, c gin_core.Context) {
	defer func() { // FUNC-0xd2b6e0 func1.1（repo_result.go:97，slot0）——recover 守卫
		if rec := recover(); rec != nil { // 0xd2b702 CALL gorecover；0xd2b70a JZ 快速出口
			zap.S().Error("panic recover. err:", rec, string(debug.Stack())) // 0xd2b71a zap.S + 0xd2b724 debug.Stack + 0xd2b7cb log(ErrorLevel=2,[3]any)
		}
	}()
	defer wg.Done()                                                               // FUNC-0xd2b680 func1.2（repo_result.go:102，slot1）——方法值包装形态
	responseTmp := new(gpu_usage_api_entity.GpuUsageResponse)                     // 0xd2ac4d newobject（24B，0xff37e0）
	modelConfig, modelConfigErr, _ := r.admManageApi.GetModelConfig(c, modelType) // 0xd2acb3 接口方法（duffzero/duffcopy 320B 返回暂存 @0xd2ac73/0xd2acca/0xd2aced）
	if modelConfigErr != nil {
		log.Error(c, "get model config err:", modelConfigErr.Error()) // 0xd2ada2（gostr 0x1af4860/21B）
		return                                                        // 出口 1：仅 wg.Done+守卫（cancel 未注册，头注判 2）
	}
	domain := getDomain(c) // 0xd2ae03（恒空串）
	name := modelType
	if modelConfig.InnerModel != "" { // 0xd2ae08 区（InnerModel@+0x10）
		name = modelConfig.InnerModel
	}
	api := domain + "/getUsage" + "?model=" + name                    // 0xd2ae63 concatstring4（"/getUsage" 0x10f707c/9 + "?model=" 0x10f4270/7）
	log.NewLogger(c).Info("get model gpu usage api:", api)            // 0xd2ae88 + 0xd2af09（0x1af4870/24B）
	timeout := getTimeout("get_gpu_usage")                            // 0xd2af1a（0x10fb46c/13）
	ctx, cancel := context.WithTimeout(context.Background(), timeout) // 0xd2af30
	defer cancel()                                                    // slot2（注册最后，执行最先）
	req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")            // 0xd2af62
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"}
	// 0xd2af8d；值 0x10fe188/16（仅此一头）
	req.Retries(1)                                                             // [RAX+0x78]=1
	req.SetTransport(http.DefaultTransport)                                    // iface 双字
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "get_gpu_usage"} // 0xd2b080 区；Module 0x10fb46c 复用
	req.AddFilters(pb.FilterChain)                                             // 0xd2b161 + 0xd2b1b8
	res, err := req.Bytes()                                                    // 0xd2b218
	if err != nil {
		if strings.Index(err.Error(), "context canceled") < 0 { // 0xd2b24e（0x10fde88/16）——超时取消静默
			log.Error(c, "get gpu usage api err:", err.Error()) // 0xd2b311（0x1af4880/22B）
		}
		return // 出口 2：0xd2b329/0xd2b340（cancel→Done→守卫）
	}
	if err := json.Unmarshal(res, responseTmp); err != nil { // 0xd2b377（iface{*GpuUsageResponse}）
		log.Error(c, "unmarshal gpu usage response err res:", string(res)) // 0xd2b419（0x1af4890/37B）
		return                                                             // 出口 3：0xd2b431/0xd2b447
	}
	log.NewLogger(c).Info("get gpu usage:", string(res)) // 0xd2b471 + 0xd2b4f9（0x1af48a0/14B）
	if responseTmp.Usage > 1.0 {                         // 0xd2b513 UCOMISD vs 1.0（0x1af0e78）；0xd2b517 JBE
		responseTmp.Usage = 1.0 // 0xd2b519 写回 [RCX+0x10]
	}
	config.ModelGpuUsageFallback.Swap(modelType, responseTmp.Usage)          // 0xd2b575 Swap（@0x2265cc0，float64）
	config.ModelGpuUsageFallbackTimestamp.Swap(modelType, time.Now().Unix()) // 0xd2b57a time.Now + 0xd2b620 Swap（@0x2265ce0，int64）
	// 出口 4：0xd2b638 cancel → 0xd2b64d Done → 0xd2b657 守卫（deferBits 序列直证）
}
