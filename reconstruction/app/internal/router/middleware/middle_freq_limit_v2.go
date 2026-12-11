// Reconstruction of app/internal/router/middleware — 图片限流 v2（Redis Lua 滑动窗口）
// （P07-B44 W12 波1：FUNC-0xe582e0/0xe58580，asm-first；依赖包 face 中的
// images_service.GetImageType、adm_manage_api_repo.GetPreReportAction 已交付复用）。
//
// §12 注记：本文件不含凭据/内网地址；Lua 脚本为限流逻辑原文（509B@0x113f8d2 ELF 直读），
// 无凭据面。
package middleware

import (
	"context"
	"encoding/json"
	"fmt"
	"strconv"
	"time"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/service/images_service/entity"

	"github.com/go-redis/redis/v8"
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// slidingWindowLua — 509B@0x113f8d2（0xe5898a MOV EBX,0x1fd + 0xe5898f LEA 实锚）。
// 返回语义：true=cnt>=threshold（超限命中）；false=未达阈值（已 ZADD 记本次+PEXPIRE）。
const slidingWindowLua = `
-- 限流对象
local key = KEYS[1]
-- 窗口大小
local window = tonumber(ARGV[1])
-- 阈值
local threshold = tonumber(ARGV[2])
local now = tonumber(ARGV[3])
-- 窗口的起始时间
local min = now - window

redis.call('ZREMRANGEBYSCORE', key, '-inf', min)
local cnt = redis.call('ZCOUNT', key, '-inf', '+inf')
if cnt >= threshold then
    return "true"
else
    -- 把 score 和 member 都设置成 now
    redis.call('ZADD', key, now, now)
    redis.call('PEXPIRE', key, window)
    return "false"
end
`

// SlidingWindowLimiter — 32B 载体（+0x0 rdb / +0x8 script / +0x10 window / +0x18 limit）。
// +0x0 首字段在构造点装入 cache.Client()（0xe589e3 区段 [RCX+0x148] fun 间接调用取
// client），Limit 内作 Script.Run 执行载体；window=0xdf8475800（60s，0xe589c5 实锚）、
// limit=0x2710=10000（0xe589d7 实锚）。
type SlidingWindowLimiter struct {
	rdb    redis.Scripter // +0x00
	script *redis.Script  // +0x08
	window time.Duration  // +0x10（纳秒）
	limit  int64          // +0x18
}

// Limit — FUNC-0xe582e0（middle_freq_limit_v2.go:60；133 指令）。
// ctx 参数为请求上下文：调用点实参 = c.RequestContext()（gin slot38 fun[38]@+0x148，
// [0x218]/[0x220] 两字装载 0xe58a54/0xe58a5c 实锚）——外审整改 S-20261211-016 恢复
// 请求 Context 传递（原 context.Background() 为错误形态）。
func (l *SlidingWindowLimiter) Limit(ctx context.Context, key string) (bool, error) {
	nowMs := time.Now().UnixMilli() // 0xe58346 time.Now + 0xdd7b17f80 秒换算 + 0x3883122cd800 纪元修正
	return l.script.Run(ctx, l.rdb, // Script.Run 0x9ad520@0xe58520
		[]string{key},
		int64(l.window/time.Millisecond), l.limit, nowMs, // ARGV 三参 convT64 ×3
	).Bool() // Cmd.Bool 0x96e140@0xe58525
}

// checkApikeyLimitForImagesV2 — FUNC-0xe58580 体（middle_freq_limit_v2.go:74；524 指令）。
// 第三参为调用方 samples 计额指针 *int（两调用点 0xe54b9b/0xe577fb 均 LEA R8,[RSP+0x60]
// 取 &samples，samples=栈局部 int 常量 1——e54560/e571c0 报告逐指令核实）；本函数体内
// R8 零读取（asm 全窗无 (R8) 解引用），用途未决（报告未决 2，置信 B）。外审整改
// S-20261211-016 恢复指针形态。
// Type/Del 的 ctx 实参同 Limit = c.RequestContext()（0xe58c1b/0xe58e81 两字装载实锚）。
func (m *middleware) checkApikeyLimitForImagesV2(c gin_core.Context, scene string, extra *int) (int, int, string) {
	_ = extra
	apiKey := intid.ApiKeyString(c)                               // 0xe585cb
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]（0xe58621 区段）
	action := ""
	if err != nil {
		// GetKeyInfo 错误不中止——回退动作名后继续限流判定（报告未决 3，置信 A）
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Code: errCode}) // 0xe586f4（字段矩阵未决）
		b, _ := json.Marshal(keyInfo)                                                   // 0xe58717
		log.NewLogger(c).Info("admManageApi GetKeyInfo response", string(b), "model", scene,
			"err", err.Error(), "errCode", errCode) // zap.log 0xad58c0 形态（五参）
		action = "tools_enlarge" // 13B@0x10faee3（错误回退动作名）
	} else {
		action = adm_manage_api_repo.GetPreReportAction(c) // 0xd1de40@0xe588da
	}
	admQid := strconv.Itoa(intid.AdmQidInt(c))      // 0xe58900/0xe5890a
	limitKey := scene + "_" + admQid + "_" + action // concatstring5 0xe58952
	rdb := m.cache.Client()                         // cache fun[0]
	limiter := SlidingWindowLimiter{
		rdb:    rdb,
		script: redis.NewScript(slidingWindowLua), // NewScript 0x9ad340@0xe58996
		window: 60 * time.Second,                  // 0xdf8475800
		limit:  10000,                             // 0x2710
	}
	allowed, err2 := limiter.Limit(c.RequestContext(), limitKey) // 0xe58a80 CALL 0xe582e0；ctx=c.RequestContext()（整改 S-20261211-016）
	if err2 != nil {
		logger := log.NewLogger(c)
		logger.Info("images limit err", err2, "limitKey:", limitKey) // 0xe58axx 段
		t, e := rdb.Type(c.RequestContext(), limitKey).Result()      // cmdable.Type 0x97ecc0@0xe58c47（ctx 同上 0xe58c1b 实锚）
		if e != nil {
			logger.Info("images checking key type error:", e, "keyType:", t)
		}
		if t != "none" && t != "zset" { // 0x656e6f6e/0x7465737a 4B 比较（0xe58d9f/0xe58db1 实锚）
			if _, e2 := rdb.Del(c.RequestContext(), limitKey).Result(); e2 != nil { // 0x97b560@0xe58ea5（类型自愈删除；ctx 0xe58e81 实锚）
				logger.Info("images deleting key error:", e2)
			}
		}
	}
	if !allowed { // Lua false=未达阈值 → 放行
		return 200, 0, ""
	}
	// 超限（Lua true）：
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{Times: 1.0, Api: "checkApikeyLimitForImages" + intid.ApiKeyNameString(c)}) // 0x1109c61 25B 前缀 + concatstring2
	imgType := entity.GetImageType(c)                                                                                              // 0xd45a00@0xe590a6
	log.NewLogger(c).Info(imgType, limitKey, 10000,
		fmt.Sprintf(" images hit minute req limit limitKey:%s imagesPerMin:%d,", limitKey, 10000)) // Sprintf（0xe59139 区段）
	return 429, 1005, "api-key请求图片数超出分钟限制" // (0x1ad,0x3ed,40B@0x111f74f——0xe591ee/0xe591f3 实锚)
}
