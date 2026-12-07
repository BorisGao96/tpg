// P07-B36 交付轮测试面（fallbacks.go 9 Fallback sync.Map 全局，同包白盒）。
// 语义依据：nm B 符号 ELF 直证（0x2265be0..0x2265ce0，fallbacks.go 头注）+ sync.Map 零值可用
// 契约（标准库语义：零值 Load 零命中、Store/Load/Delete 往返成立）。GetCnf 共存编译经函数值
// 引用断言（不调用——GetCnf 每次读盘，测试面不依赖宿主配置文件状态，与二进制无缓存全局口径一致）。
//
// §12 注记：本文件不含凭据/内网地址。
package config

import (
	"sync"
	"testing"

	"app/configs"
)

// 全局全集（fallbacks.go 头注 nm 表的镜像；新增全局须同步维护）。
var fallbackGlobals = []struct {
	name string
	m    *sync.Map
}{
	{"KeyInfoFallback", &KeyInfoFallback},
	{"KeyInfoFallbackTimestamp", &KeyInfoFallbackTimestamp},
	{"ModelConfigFallback", &ModelConfigFallback},
	{"ModelConfigFallbackTimestamp", &ModelConfigFallbackTimestamp},
	{"ModelRouteFallback", &ModelRouteFallback},
	{"ModelRouteFallbackTimestamp", &ModelRouteFallbackTimestamp},
	{"PromptTemplateFallback", &PromptTemplateFallback},
	{"ModelGpuUsageFallback", &ModelGpuUsageFallback},
	{"ModelGpuUsageFallbackTimestamp", &ModelGpuUsageFallbackTimestamp},
}

// TestFallbackGlobalsZeroValueLoadMiss — 零值 Load 零命中（.bss 零初始化直证的运行面表达）。
func TestFallbackGlobalsZeroValueLoadMiss(t *testing.T) {
	for _, g := range fallbackGlobals {
		v, ok := g.m.Load("b36-nonexistent-key")
		if ok {
			t.Fatalf("%s: zero-value Load returned ok=true (v=%v)", g.name, v)
		}
		if v != nil {
			t.Fatalf("%s: zero-value Load returned non-nil v=%v", g.name, v)
		}
	}
}

// TestFallbackGlobalsStoreLoadDelete — 零值可用性往返（Store→Load→Delete→Load miss），
// 证明各全局是功能完整的 sync.Map 而非仅可寻址；结束态清空，不残留测试键。
func TestFallbackGlobalsStoreLoadDelete(t *testing.T) {
	const key, val = "b36-roundtrip-key", "b36-roundtrip-val"
	for _, g := range fallbackGlobals {
		g.m.Store(key, val)
		v, ok := g.m.Load(key)
		if !ok || v != val {
			t.Fatalf("%s: Store/Load roundtrip broken (ok=%v v=%v)", g.name, ok, v)
		}
		g.m.Delete(key)
		if _, ok := g.m.Load(key); ok {
			t.Fatalf("%s: Delete did not remove test key", g.name)
		}
	}
}

// TestGetCnfCoexists — 与 GetCnf 同包共存编译（签名面函数值引用，不调用——理由见文件头注；
// 直接 nil 比较被 vet 判恒假，改用签名绑定断言）。
func TestGetCnfCoexists(t *testing.T) {
	var _ func() (configs.ConfigExtCnfFile, error) = GetCnf
}
