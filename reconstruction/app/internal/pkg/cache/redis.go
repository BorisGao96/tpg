// Reconstruction of app/internal/pkg/cache — MOD-003（P07-B21 R-A）
// 27 functions rebuilt from P06-B18 deliverables:
//
//	analysis/function_reports/FUNC-0xa5dc60..FUNC-0xa5fb80/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 语义复刻要点（全部以 ELF 直读值为准，逐函数坐标见函数头注释）：
//   - 读写分离双客户端：rclient=Read（redisConnect(cfg.Redis.Read)）、wclient=Write（New 装配）。
//     读语义函数的路由分组如实保留原程序事实：Get/TTL/Exists/HGetAll 走 rclient，
//     而 ZCard/ZScore/HGet/ZRangeWithScores 走 wclient（「读走写实例」异常组，钉扎不“修复”）；
//   - 错误策略非均匀性如实复刻：Set/SetNX/ZAdd/ZRem/ZCard/ZRemRangeByRank/ZScore/ZIncrBy/
//     ZRangeWithScores/TTL/Get 错误可见（Wrapf 包装，SetNX 例外=打印不包装）；Expire/ExpireAt/
//     Del/Incr/IncrBy/HSet/HGet/HGetAll 吞错（cmd.err 不读）；
//   - redis.Nil 吞错仅 Get 有（未命中返回空串+nil，errors.Is 特判）；其余函数不特判；
//   - 错误文案复制痕迹按原程序行为钉扎：ZRangeWithScores 复用 zincrby 串（0x1109c48）、
//     TTL 复用 get 串（0x1104a41）——E2 同址证据，为源码级复制粘贴缺陷的忠实复刻；
//   - TTL 错误哨兵 -1；Del/Exists 空键短路；Exists 空切片短路 true、IntCmd val>0 折叠；
//   - Del/Incr/IncrBy 的延迟追踪闭包（Handle=del/incr/incrby，rodata 0x10e993d/0x10ea53f/0x10f24ee）
//     以 defer 函数字面量逐坐标复刻（CSTLayoutString 时间戳、dur 秒+亚秒合成、(*Trace).AppendRedis）。
//
// 依赖（版本以 reconstruction/go.mod 登记为准）：github.com/go-redis/redis/v8 v8.11.5（DEP-023）、
// github.com/pkg/errors v0.9.1（DEP-039）、v.src.corp.qihoo.net/soweb/go-lego v1.12.38（DEP-082，
// go.mod 待补登记——B21 R-A 终报已提请）。不拷贝任何第三方上游源码（AGENTS §5.6）：
// redis/errors/go-lego 仅经真实依赖 import 调用其公开 API。
package cache

import (
	"app/configs"
	"context"
	"fmt"
	"os"
	"time"

	"github.com/go-redis/redis/v8"
	"github.com/pkg/errors"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/time_parse"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/trace"
)

// 原 cache.New 对 app/configs 未导出全局 config（@0x2261700，symtab 28765）为跨包直接 DATA 引用
// （DB references：cache.New ×2 / config.GetCnf / router.NewHTTPServer / main.main；configs 包无导出 getter）。
// B21 统一惯例（主会话裁定）：经受控访问器 configs.GetConfig()（TODO_RECONSTRUCTION 标注的重建命名，
// 编译内联为等价直读）表达——每次调用点现读全局，热更新可见性与 B14 读侧无同步窗口（P10 候选）原样保留。

// Repo — cache 包对外服务接口。方法集与 itab 0x1b0dec8 fun[0..21] 逐项对应（E5 直读，字母序）：
// Client/Close/Del/Exists/Expire/ExpireAt/Get/HGet/HGetAll/HSet/Incr/IncrBy/Set/SetNX/TTL/
// ZAdd/ZCard/ZIncrBy/ZRangeWithScores/ZRem/ZRemRangeByRank/ZScore（22 方法）。
type Repo interface {
	Client() *redis.Client
	Close() error
	Del(key string, options ...Option) bool
	Exists(keys ...string) bool
	Expire(key string, ttl time.Duration) bool
	ExpireAt(key string, ttl time.Time) bool
	Get(key string) (string, error)
	HGet(key string, field string) string
	HGetAll(key string) map[string]string
	HSet(key string, values ...interface{}) int64
	Incr(key string, options ...Option) int64
	IncrBy(key string, val int64, options ...Option) int64
	Set(key string, value string, ttl time.Duration) error
	SetNX(key string, value string, ttl time.Duration) (bool, error)
	TTL(key string) (time.Duration, error)
	ZAdd(key string, members []*redis.Z) error
	ZCard(key string) (int64, error)
	ZIncrBy(key string, increment float64, member string) (float64, error)
	ZRangeWithScores(key string, start int64, stop int64) ([]redis.Z, error)
	ZRem(key string, members ...interface{}) error
	ZRemRangeByRank(key string, start int64, stop int64) error
	ZScore(key string, member string) (float64, error)
}

// cacheRepo — Repo 的唯一实现（DWARF @0x101be4：16B；字段偏移经 New 装配 asm 直证 +0x00/+0x08）。
type cacheRepo struct {
	rclient *redis.Client // +0x00：读实例（redisConnect(cfg.Redis.Read) 产物）
	wclient *redis.Client // +0x08：写实例（redisConnect(cfg.Redis.Write) 产物）
}

// Option — 功能式选项（DWARF DIE 0x101df4 typedef）。Del/Incr/IncrBy 经它接收调用方注入的追踪指针。
type Option func(*option)

// option — 选项载荷（DWARF @0x101c81：16B）。Trace/Redis 指针由调用方提供的 Option 闭包注入；
// 注入方不在 MOD-003 批内（上层模块范围）。opt.Redis 的 nil 解引用契约与原程序一致：
// 仅判 opt.Trace 非 nil，opt.Redis 直接解引用（Del.func1 未决项 1，原样保留）。
// trace 包为 go-lego（DEP-082）真实依赖；trace.Redis 80B 布局（P06 go-lego 分析 DWARF）：
// Timestamp string@0 / Handle string@16 / Key string@32 / CostSeconds float64@72。
type option struct {
	Trace *trace.Trace // +0x00
	Redis *trace.Redis // +0x08
}

// Reconstruction of FUNC-0xa5dc60 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// Redis 读写双客户端构造器（redis.go:62）。两次对全局 *config 的独立读取（608B 全 Config 栈拷贝
// @0xa5dcaa/0xa5dd0a，第二次发生在首个 redisConnect 之后——两段式读取如实保留，不合并快照）；
// Read 先、Write 后，任一失败短路 (nil, err)（0xa5ddaa/0xa5dd97 寄存器平移）；cacheRepo 装配
// （newobject+写屏障两字段写入 @0xa5dd49-0xa5dd6e）后经 itab 0x1b0dec8 以 Repo 接口返回（0xa5dd87）。
func New() (Repo, error) {
	rclient, err := redisConnect(configs.GetConfig().Redis.Read) // 拷贝内偏移 0x98=Redis.Read（RedisConfig 80B）
	if err != nil {
		return nil, err
	}
	wclient, err := redisConnect(configs.GetConfig().Redis.Write) // 偏移 0xe8=Redis.Write
	if err != nil {
		return nil, err
	}
	return &cacheRepo{
		rclient: rclient, // +0x0（写屏障 @0xa5dd63）
		wclient: wclient, // +0x8
	}, nil
}

// Reconstruction of FUNC-0xa5dde0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E4/E5); R-state: R06
// go-redis 连接工厂 + Ping 探活（redis.go:81）：RedisConfig→redis.Options 逐字段翻译
// （Addr@opt+0x10、Pass→Password@+0x40、Db→DB@+0x50、MaxRetries@+0x58、PoolSize@+0x90、
// MinIdleConns@+0x98——asm 0xa5de22-0xa5dea6）；拨号/读超时未配置（<=0）时兜底 300ms/600ms
// （0xa5de2b/0xa5de3c 常量 0x12c/0x258 + CMOVG），经 IMUL 0xf4240（×1e6）ms→ns 写入
// （0xa5dead/0xa5deb8 → DialTimeout@+0x70/ReadTimeout@+0x78）；NewClient 后立即 Ping（ctx=TODO，
// itab 0x1b008c8+zerobase 0x2298dc0 @0xa5ded1-0xa5dedb），失败以 errors.Wrap("ping redis err") 上抛
// （串 0x10fbd53 len 0xe），连接失败在装配期即暴露（New 直接短路放弃整个 Repo）。
func redisConnect(cfg configs.RedisConfig) (*redis.Client, error) {
	opt := new(redis.Options) // 描述符 0x10bafe0（ELF：224B kind25 redis.Options）
	opt.Addr = cfg.Addr
	opt.Password = cfg.Pass
	opt.DB = cfg.Db
	opt.MaxRetries = cfg.MaxRetries
	opt.PoolSize = cfg.PoolSize
	opt.MinIdleConns = cfg.MinIdleConns
	dt := cfg.DialTimeout
	if dt <= 0 {
		dt = 300 // 兜底常量 0x12c=300（ms）
	}
	rt := cfg.ReadTimeout
	if rt <= 0 {
		rt = 600 // 兜底常量 0x258=600（ms）
	}
	opt.DialTimeout = time.Duration(dt) * time.Millisecond
	opt.ReadTimeout = time.Duration(rt) * time.Millisecond
	client := redis.NewClient(opt)           // CALL 0x9ab460；Ping 经 client 内嵌 cmdable（client+0x8 @0xa5decd）
	err := client.Ping(context.TODO()).Err() // StatusCmd 错误槽 baseCmd.err tab@+0x28/data@+0x30（0xa5dee7/0xa5def0）
	if err != nil {
		return nil, errors.Wrap(err, "ping redis err") // CALL 0xa57240；rodata 0x10fbd53 len 0xe
	}
	return client, nil
}

// Reconstruction of FUNC-0xa5df40 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// SET 写缓存（redis.go:109）：写路径走 wclient（0xa5df7f-0xa5df88 两重间接 c→[c+8]→[wclient+8]=cmdable）；
// value 装箱 interface{}（convTstring @0xa5df74，类型字 string 0xf3a4c0）；ttl 直传。
// 错误统一 errors.Wrapf 上抛（串 0x1104a2c len 0x15 "redis set key: %s err"），args=[key]。
func (c *cacheRepo) Set(key string, value string, ttl time.Duration) error {
	err := c.wclient.Set(context.TODO(), key, value, ttl).Err() // CALL cmdable.Set 0x980740
	if err != nil {
		return errors.Wrapf(err, "redis set key: %s err", key) // CALL 0xa573a0；0xa5e012/0x15
	}
	return nil
}

// Reconstruction of FUNC-0xa5e0a0 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// SETNX 互斥写（redis.go:118）：写路径走 wclient（0xa5e0e5-0xa5e0f1）；BoolCmd val@+0x48、
// err@+0x28/0x30（0xa5e12a-0xa5e132）。错误处理与本包 Set 族相反：不包装，而是 err.Error()
// 打印到 stdout（fmt.Fprintln @0xa5e186，os.Stdout 0x2261b70、itab *os.File→io.Writer 0x1af65e0）
// ——调试痕迹按原样复刻，原始 err 仍原样返回；ok（val）与 err 独立返回，err 非零时 ok 不强制清零。
func (c *cacheRepo) SetNX(key string, value string, ttl time.Duration) (bool, error) {
	ok, err := c.wclient.SetNX(context.TODO(), key, value, ttl).Result() // CALL cmdable.SetNX 0x9813a0
	if err != nil {
		fmt.Fprintln(os.Stdout, err.Error()) // err.Error() 经 itab fun[0]（0xa5e149/0xa5e14d CALL RCX）
	}
	return ok, err
}

// Reconstruction of FUNC-0xa5e200 (P06-B18) — evidence: analysis.md (E2/E5); R-state: R06
// 写客户端存取器（redis.go:126）：返回 wclient（非读客户端）——0xa5e200 MOV RAX,[RAX+0x8] 为全部语义。
// 调用方可绕过封装直接操作 *redis.Client；itab fun[0]（接口方法集首项）。
func (c *cacheRepo) Client() *redis.Client {
	return c.wclient
}

// Reconstruction of FUNC-0xa5e220 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// GET 读缓存（redis.go:131）：读路径走 rclient（0xa5e242 MOV RDX,[RAX] 偏移 +0x0）；StringCmd
// val@+0x48/0x50。redis.Nil 特判（errors.Is @0xa5e2a0，目标 iface{itab 0x1af7720 proto.RedisError→error,
// 数据 0x1af1910="redis: nil"}）：未命中吞错返回 (空串, nil)；其他错误 Wrapf 上抛
// （串 0x1104a41 len 0x15 "redis get key: %s err"，与 TTL 共用——复制痕迹）。调用方以空串判未命中。
func (c *cacheRepo) Get(key string) (string, error) {
	value, err := c.rclient.Get(context.TODO(), key).Result() // CALL cmdable.Get 0x97f340
	if err != nil {
		if errors.Is(err, redis.Nil) {
			return value, nil // 未命中吞错：返回 val 槽（go-redis 出错时为零串）+nil（0xa5e2b3）
		}
		return "", errors.Wrapf(err, "redis get key: %s err", key) // CALL 0xa573a0；0xa5e2f7/0x15
	}
	return value, nil
}

// Reconstruction of FUNC-0xa5e360 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// ZADD 写有序集合（redis.go:140）：写路径走 wclient（0xa5e38f-0xa5e393）；members []*redis.Z
// 切片原样转递（DWARF DIE 0xfdf90），不拆箱重组；无成员数下限检查。错误 Wrapf 上抛
// （串 0x1105c28 len 0x16 "redis zadd key: %s err"），IntCmd 计数不取。无 trace 闭包。
func (c *cacheRepo) ZAdd(key string, members []*redis.Z) error {
	err := c.wclient.ZAdd(context.TODO(), key, members...).Err() // CALL cmdable.zAdd 0x9931e0（小写内部名，NX/XX/GT/LT/Ch/Incr 皆零值）
	if err != nil {
		return errors.Wrapf(err, "redis zadd key: %s err", key) // CALL 0xa573a0；0xa5e412/0x16
	}
	return nil
}

// Reconstruction of FUNC-0xa5e4a0 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// ZREM 删有序集合成员（redis.go:147）：写路径走 wclient（0xa5e4c7-0xa5e4cb）；members 为
// variadic []interface{}（DWARF DIE 0x93207）。IntCmd 删除计数被丢弃（无计数返回槽——封装层
// 信息损失，原样保留）。错误 Wrapf 上抛（串 0x1105c3e len 0x16 "redis zrem key: %s err"）。
func (c *cacheRepo) ZRem(key string, members ...interface{}) error {
	err := c.wclient.ZRem(context.TODO(), key, members...).Err() // CALL cmdable.ZRem 0x9976c0
	if err != nil {
		return errors.Wrapf(err, "redis zrem key: %s err", key) // CALL 0xa573a0；0xa5e540/0x16
	}
	return nil
}

// Reconstruction of FUNC-0xa5e5c0 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// ZCARD 有序集合基数（redis.go:154）：读语义但走写客户端（0xa5e5df MOV RDX,[RAX+0x8]=wclient，
// 对比 Get 的 +0x0——「读走写实例」异常组，意图推断（主从新鲜度）非定案，原样保留）。
// IntCmd val@+0x48 在错误分支前读出（0xa5e609），错误路径回传该 val 槽（0xa5e67d）——
// err 非 nil 时 val 值调用方不应消费。错误 Wrapf 上抛（串 0x1107276 len 0x17 "redis zcard key: %s err"）。
func (c *cacheRepo) ZCard(key string) (int64, error) {
	val, err := c.wclient.ZCard(context.TODO(), key).Result() // CALL cmdable.ZCard 0x993b80
	if err != nil {
		return val, errors.Wrapf(err, "redis zcard key: %s err", key) // CALL 0xa573a0；0xa5e658/0x17
	}
	return val, nil
}

// Reconstruction of FUNC-0xa5e6c0 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// ZREMRANGEBYRANK 按排名区间删除（redis.go:162）：写路径走 wclient（0xa5e6dc-0xa5e6e0）；
// start/stop 原生 int64 直递（无 convT64 装箱）；IntCmd 计数丢弃。错误 Wrapf 上抛
// （串 0x11153dd len 0x21 "redis zremrangebyrank key: %s err"，本批最长错误文案 33B）。
func (c *cacheRepo) ZRemRangeByRank(key string, start int64, stop int64) error {
	err := c.wclient.ZRemRangeByRank(context.TODO(), key, start, stop).Err() // CALL 0x9978e0
	if err != nil {
		return errors.Wrapf(err, "redis zremrangebyrank key: %s err", key) // CALL 0xa573a0；0xa5e74c/0x21
	}
	return nil
}

// Reconstruction of FUNC-0xa5e7c0 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// ZSCORE 成员分数查询（redis.go:169）：读语义走写客户端（0xa5e7e4-0xa5e7e8，同 ZCard 异常组）；
// FloatCmd val@+0x48（MOVSD 0xa5e87a），错误路径显式浮点清零 XORPS（0xa5e871）→ return 0。
// 不做 redis.Nil 特判（成员不存在以 Wrapf 错误上抛，调用方自行识别底层 Nil）。
// 错误 Wrapf 上抛（串 0x110884c len 0x18 "redis zscore key: %s err"）。
func (c *cacheRepo) ZScore(key string, member string) (float64, error) {
	val, err := c.wclient.ZScore(context.TODO(), key, member).Result() // CALL cmdable.ZScore 0x998d20
	if err != nil {
		return 0, errors.Wrapf(err, "redis zscore key: %s err", key) // CALL 0xa573a0；0xa5e852/0x18
	}
	return val, nil
}

// Reconstruction of FUNC-0xa5e8e0 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// ZINCRBY 分数增量（redis.go:177）：写路径走 wclient（0xa5e907-0xa5e90b）；increment 为第一浮点
// 形参 XMM0 直传（morestack 慢路径 spill/restore 0xa5e9bf/0xa5e9e3 自证）；FloatCmd val@+0x48
// （0xa5e9a1）。返回增后分数；错误浮点清零（0xa5e997）→ return 0。错误 Wrapf 上抛
// （串 0x1109c48 len 0x19 "redis zincrby key: %s err"——本串定义位点，后被 ZRangeWithScores 复用）。
func (c *cacheRepo) ZIncrBy(key string, increment float64, member string) (float64, error) {
	val, err := c.wclient.ZIncrBy(context.TODO(), key, increment, member).Result() // CALL cmdable.ZIncrBy 0x994140
	if err != nil {
		return 0, errors.Wrapf(err, "redis zincrby key: %s err", key) // CALL 0xa573a0；0xa5e978/0x19
	}
	return val, nil
}

// Reconstruction of FUNC-0xa5ea00 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// ZRANGE WITHSCORES 带分查询（redis.go:185）：写路径走 wclient（0xa5ea2f-0xa5ea33）；本批唯一
// 复合参数构造——redis.ZRangeArgs 72B（XMM15 五段清零 0xa5ea3c-0xa5ea60；Key@0/Start@16/Stop@32
// convT64 装箱 ×2 0xa5ea80/0xa5eaa1；ByScore/ByLex/Rev/Offset/Count 保持零值 → 退化基础 ZRANGE）；
// ZSliceCmd val []redis.Z@+0x48/0x50/0x58。错误路径返回非 nil 空切片（ptr=runtime.zerobase
// 0x2298dc0 @0xa5eba0，len/cap=0）——Go 零长切片字面量形态。错误文案复制痕迹钉扎：复用
// ZIncrBy 的 "redis zincrby key: %s err"（同串同址 0x1109c48 len 0x19 @0xa5eb76，rodata 窗口
// 确认无 zrangewithscores 变体）——源码级复制粘贴缺陷的忠实复刻。
func (c *cacheRepo) ZRangeWithScores(key string, start int64, stop int64) ([]redis.Z, error) {
	val, err := c.wclient.ZRangeArgsWithScores(context.TODO(), redis.ZRangeArgs{ // CALL 0x996540
		Key:   key,
		Start: start,
		Stop:  stop,
	}).Result()
	if err != nil {
		// 原程序错误文案（复制自 ZIncrBy，E2 同址证据）——按行为钉扎复刻，不“修正”。
		return []redis.Z{}, errors.Wrapf(err, "redis zincrby key: %s err", key)
	}
	return val, nil
}

// Reconstruction of FUNC-0xa5ec20 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// TTL 键剩余存活时间（redis.go:194）：读路径走 rclient（0xa5ec3c MOV RDX,[RAX]）；DurationCmd
// val@+0x48（0xa5ecd8 int64 ns）。错误哨兵 -1（0xa5eccb MOV RAX,-1，与 redis 协议 -1=无过期/
// -2=键不存在的来源区分属调用方语义）；错误文案复制痕迹钉扎：复用 Get 的
// "redis get key: %s err"（同址 0x1104a41 len 0x15 @0xa5eca3，rodata 无 ttl 变体串）。
func (c *cacheRepo) TTL(key string) (time.Duration, error) {
	ttl, err := c.rclient.TTL(context.TODO(), key).Result() // CALL cmdable.TTL 0x97eb40
	if err != nil {
		return -1, errors.Wrapf(err, "redis get key: %s err", key) // 原程序文案（复制自 Get）钉扎复刻
	}
	return ttl, nil
}

// Reconstruction of FUNC-0xa5ed20 (P06-B18) — evidence: analysis.md (E1/E2/E4); R-state: R06
// EXPIRE 重设过期时间（redis.go:204）：写路径走 wclient（0xa5ed33-0xa5ed37）；无错误返回——
// bool 过载（false=键不存在 ∨ redis 错误 ∨ 命令失败，err 不读）；无 key 装箱、无 trace 闭包。
// BoolCmd val@+0x48（MOVZX byte 0xa5ed5d）直接返回。
func (c *cacheRepo) Expire(key string, ttl time.Duration) bool {
	ok := c.wclient.Expire(context.TODO(), key, ttl).Val() // CALL cmdable.expire 0x97bfc0（小写内部展开，R9/R10 零参数尾 0xa5ed41/0xa5ed44）
	return ok
}

// Reconstruction of FUNC-0xa5eda0 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// EXPIREAT 按绝对时间设过期（redis.go:210）：与 Expire 同构（bool only、无 Wrapf、err 不读）；
// 差异仅 ttl 形参类型 time.Time（24B：wall/ext/loc 三寄存器拆解转递 0xa5edc0/0xa5edc3/0xa5edc9，
// DWARF DIE 0x913df 布局交叉吻合）。BoolCmd val@+0x48 直接返回（0xa5ede5）。
func (c *cacheRepo) ExpireAt(key string, ttl time.Time) bool {
	ok := c.wclient.ExpireAt(context.TODO(), key, ttl).Val() // CALL cmdable.ExpireAt 0x97c220
	return ok
}

// Reconstruction of FUNC-0xa5ee40 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// EXISTS 键存在性批量检查（redis.go:215）：空键短路（len==0 → true，0xa5ee53/0xa5ee58，不发 redis 命令）；
// 读路径走 rclient（0xa5ee63）；IntCmd val@+0x48 经 >0 折叠为 bool（CMP/SETG 0xa5ee86/0xa5ee8b）——
// 「任一存在即 true」语义（val=len 与 val>0 调用方不可区分）；错误吞掉（err 不读，val=0→false）。
func (c *cacheRepo) Exists(keys ...string) bool {
	if len(keys) == 0 {
		return true // 空键短路（原样保留）
	}
	return c.rclient.Exists(context.TODO(), keys...).Val() > 0 // CALL cmdable.Exists 0x97bb20
}

// Reconstruction of FUNC-0xa5eee0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E4/E5); R-state: R06
// DEL 删键 + 功能式选项 + 延迟追踪（redis.go:223）。装配序与 asm 一致：time.Now→new(option)→
// defer 闭包（56B 栈闭包，开放编码 defer 两出口手动调用 @0xa5f042/0xa5f0ac——Go 源级 defer
// 语义等价）→Option 循环（0xa5eff5-0xa5effc 逐个调用，注入 Trace/Redis 指针）→空键短路
// （key=="" → true，0xa5f028/0xa5f02d，不发 redis 命令但 defer 追踪照发）→cmdable.Del
// （keys=[key] 切片 {ptr,len,1} 0xa5f052-0xa5f08d）→val>0 折叠（0xa5f092/0xa5f097）。
// err 不读：错误归并 false。
func (c *cacheRepo) Del(key string, options ...Option) bool {
	start := time.Now()
	opt := new(option)
	defer func() {
		// Reconstruction of FUNC-0xa5f120 (P06-B18) — evidence: analysis.md (E1/E2/E3/E4/E5); R-state: R06
		// (*cacheRepo).Del.func1（redis.go:226）：Del 的延迟追踪闭包——opt.Trace 非 nil 闸
		//（CMP [RAX],0 @0xa5f14a）内装配 trace.Redis{Timestamp=CSTLayoutString()（0xa58b80），
		// Handle="del"（rodata 0x10e993d 3B）、Key=closure.key、CostSeconds=(dur/1e9)+(dur%1e9)/1e9
		//（编译器强度约简：魔法数 0x44b82fa09b5a52cc+SAR 0x1c+IMUL 0x3b9aca00 求商余，0x1af0e88=1e9
		// float64 常量除余数，@0xa5f229-0xa5f26a）}→(*Trace).AppendRedis（0xa5d340）。
		// opt.Redis 直接解引用（仅判 Trace 非 nil）——nil Redis 崩溃契约同原程序（Del 未决项 1）。
		if opt.Trace != nil {
			r := opt.Redis
			r.Timestamp = time_parse.CSTLayoutString()
			r.Handle = "del"
			r.Key = key
			dur := time.Since(start)
			r.CostSeconds = float64(dur/1e9) + float64(dur%1e9)/1e9
			opt.Trace.AppendRedis(r)
		}
	}()
	for _, f := range options {
		f(opt) // Option 注入（闭包 F 字段间接调用 CALL RSI）
	}
	if key == "" {
		return true // 空键短路：追踪仍发（defer 已装配）
	}
	return c.wclient.Del(context.TODO(), key).Val() > 0 // CALL cmdable.Del 0x97b560
}

// Reconstruction of FUNC-0xa5f2a0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E5); R-state: R06
// INCR 计数自增（redis.go:248）：与 Del 同构的功能式选项+延迟追踪形态，差异：无空键短路
// （空 key 照发 INCR）、返回 IntCmd.val 原值（0xa5f408 [RAX+0x48]→暂存 0xa5f40c→defer 后回读
// 0xa5f424）、armed 标志帧位不同（编译器记账，源级无差异）。err 不读：错误归并返回 0
// （语义过载：0=新键首增 ∨ 错误，原样保留）。
func (c *cacheRepo) Incr(key string, options ...Option) int64 {
	start := time.Now()
	opt := new(option)
	defer func() {
		// Reconstruction of FUNC-0xa5f4a0 (P06-B18) — evidence: analysis.md (E1/E2/E3/E4/E5); R-state: R06
		// (*cacheRepo).Incr.func1（redis.go:251）：与 Del.func1 机器码同构，唯一稳定差异
		// Handle="incr"（rodata 0x10ea53f 4B，长度立即数 4 @0xa5f523）。
		if opt.Trace != nil {
			r := opt.Redis
			r.Timestamp = time_parse.CSTLayoutString()
			r.Handle = "incr"
			r.Key = key
			dur := time.Since(start)
			r.CostSeconds = float64(dur/1e9) + float64(dur%1e9)/1e9
			opt.Trace.AppendRedis(r)
		}
	}()
	for _, f := range options {
		f(opt) // 0xa5f3b0-0xa5f3b7 CALL RSI
	}
	value := c.wclient.Incr(context.TODO(), key).Val() // CALL cmdable.Incr 0x97fce0
	return value
}

// Reconstruction of FUNC-0xa5f620 (P06-B18) — evidence: analysis.md (E1/E2/E3/E4/E5); R-state: R06
// INCRBY 定量自增（redis.go:268）：与 Incr 同构；差异：第三位置参数 val int64 直传
// （0xa5f794 暂存槽回填 R8）；morestack 慢路径 6 整型寄存器保存（0xa5f7f9，形参数量证据）。
// err 不读：错误归并返回 0（负 val=减分可用性待上层，本函数无符号/范围检查，原样保留）。
func (c *cacheRepo) IncrBy(key string, val int64, options ...Option) int64 {
	start := time.Now()
	opt := new(option)
	defer func() {
		// Reconstruction of FUNC-0xa5f840 (P06-B18) — evidence: analysis.md (E1/E2/E3/E4/E5); R-state: R06
		// (*cacheRepo).IncrBy.func1（redis.go:271）：与 Del.func1/Incr.func1 同构，唯一稳定差异
		// Handle="incrby"（rodata 0x10f24ee 6B，长度立即数 6 @0xa5f8c3）。三闭包串互不相同（rodata 直读各自核验）。
		if opt.Trace != nil {
			r := opt.Redis
			r.Timestamp = time_parse.CSTLayoutString()
			r.Handle = "incrby"
			r.Key = key
			dur := time.Since(start)
			r.CostSeconds = float64(dur/1e9) + float64(dur%1e9)/1e9
			opt.Trace.AppendRedis(r)
		}
	}()
	for _, f := range options {
		f(opt) // 0xa5f743-0xa5f74a CALL RSI
	}
	value := c.wclient.IncrBy(context.TODO(), key, val).Val() // CALL cmdable.IncrBy 0x97fe60
	return value
}

// Reconstruction of FUNC-0xa5f9c0 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// HSET 写哈希字段（redis.go:288）：写路径走 wclient（0xa5f9d8-0xa5f9dc）；values 为 variadic
// []interface{}（DWARF DIE 0x93207，调用方按 (field,value,…) 成对传参，成对性由库内处理）；
// 返回 IntCmd.val@+0x48（新增字段数，0xa5fa05）。err 不读：错误归并 0。无 Wrapf、无装箱、无 trace。
func (c *cacheRepo) HSet(key string, values ...interface{}) int64 {
	ret := c.wclient.HSet(context.TODO(), key, values...).Val() // CALL cmdable.HSet 0x985f20
	return ret
}

// Reconstruction of FUNC-0xa5fa60 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// HGET 读哈希字段（redis.go:293）：读语义但走写客户端（0xa5fa78-0xa5fa7c MOV RDX,[RAX+0x8]，
// 对比 HGetAll 的 rclient——哈希族读写路由不一致的另一半直接证据，原样保留）；无错误返回：
// err 不读，键/字段不存在（redis.Nil）与 redis 错误统一归并空串（两态合并，StringCmd
// val@+0x48/0x50 0xa5fa9f/0xa5faa3）。无 Wrapf、无 trace。
func (c *cacheRepo) HGet(key string, field string) string {
	ret := c.wclient.HGet(context.TODO(), key, field).Val() // CALL cmdable.HGet 0x985200
	return ret
}

// Reconstruction of FUNC-0xa5fb00 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// HGETALL 读全哈希（redis.go:298）：读路径走 rclient（0xa5fb13 MOV RDX,[RAX]，正确组）；
// MapStringStringCmd val map[string]string@+0x48（0xa5fb33）。本批最短功能方法（25 指令）：
// err 不读，错误时返回 nil map（空哈希与错误调用方不可区分；nil map 只读遍历安全，写入会 panic
// ——只读契约原样保留）。无 Wrapf、无 trace。
func (c *cacheRepo) HGetAll(key string) map[string]string {
	ret := c.rclient.HGetAll(context.TODO(), key).Val() // CALL cmdable.HGetAll 0x9853c0
	return ret
}

// Reconstruction of FUNC-0xa5fb80 (P06-B18) — evidence: analysis.md (E1/E2/E4/E5); R-state: R06
// 双客户端关闭（redis.go:304）：关闭顺序先写后读（wclient @0xa5fba1→rclient @0xa5fbc0，
// 各自 (*baseClient).Close 经 client+0 内嵌基类）；第二次关闭无条件执行（第一个错误不短路，
// 资源释放完备性优先）；两错误均 nil → nil，任一非 nil → errors.Errorf 合并
// （串 0x1101eb6 len 0x13 "close error: %v; %v"，err→any 的 itab._type 换算 0xa5fbe5/0xa5fc05）。
// 与 New 装配/销毁配对；无防重入（并发 Close 行为属 go-redis 库内，原样保留）。
func (c *cacheRepo) Close() error {
	err1 := c.wclient.Close()
	err2 := c.rclient.Close()
	if err1 == nil && err2 == nil {
		return nil
	}
	return errors.Errorf("close error: %v; %v", err1, err2) // CALL errors.Errorf 0xa56da0
}
