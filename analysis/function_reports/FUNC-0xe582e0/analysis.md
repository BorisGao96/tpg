// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::Limit
// function_id: FUNC-0xe582e0
# FUNC-0xe582e0 — `(*SlidingWindowLimiter).Limit`（Redis Lua 滑动窗口限流执行器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (l *SlidingWindowLimiter) Limit(ctx context.Context, key string) (bool, error)` |
| 源位 | middle_freq_limit_v2.go:60（DWARF；middle_freq_limit_v2.go:60——新源文件首现） |
| 指令数 | 133（entry 0xe582e0，body_end(excl) 0xe5856f，body 655B；master pclntab 槽位 672B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkApikeyLimitForImagesV2（FUNC-0xe58580 @0xe58a80） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
type SlidingWindowLimiter struct {
    _       // +0x0
    script  *redis.Script      // +0x8
    window  time.Duration      // +0x10（纳秒）
    limit   int64              // +0x18（阈值）
}

func (l *SlidingWindowLimiter) Limit(ctx, key string) (bool, error) {
    nowMs := time.Now().UnixMilli 等价（0xe58346 time.Now；wall>>30+0xdd7b17f80 秒 → ×1000+纳秒/1e6 − 0x3883122cd800 毫秒）
    return l.script.Run(ctx, rdb.cmdable, []string{key},       // 0xe58520 Script.Run（0x9ad520）
        int64(l.window/1e6), l.limit, nowMs).Bool()              // 0xe58525 Cmd.Bool（0x96e140）
}
```
Lua 脚本全文（509B @0x113f8d2，checkApikeyLimitForImagesV2 经 redis.NewScript @0xe58996 装载，本批整串提取）：
```lua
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
```
返回语义：**true = cnt≥threshold（超限命中）**；false = 未达阈值（已 ZADD 记本次 + PEXPIRE window）。调用方 V2 以 `false→放行 / true→429` 解释（与 0xe58a80 后 TEST 一致）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 结构字段 | +0x8 script / +0x10 window / +0x18 limit（伪代码 `*(self+0x10)/(self+0x18)`，置信 A） |
| 毫秒时钟 | 0xe58346 time.Now；0xdd7b17f80 常量与 B3/B4 分钟取整同源；0x3883122cd800 纪元修正 |
| EVAL | 0xe58520 Script.Run；KEYS=[key]；ARGV=[window/1e6, limit, nowMs]（0xe58425 convT64 ×3） |
| Bool | 0xe58525 Cmd.Bool（字符串 "true"/"false" → bool） |

## 未决问题（置信声明）
1. ZADD member=score=now 的边界语义：同毫秒并发请求合并为一条 ZSET 条目（Lua 注释「把 score 和 member 都设置成 now」原文直证，置信 A）——精确并发计数粒度为毫秒。
2. +0x0 首字段用途未定（Limit 未引用，置信 B）。

## 证据分级
E1/E2/E3/E5 同批惯例（Lua 全文为本批 ELF 直读新增证据）。
