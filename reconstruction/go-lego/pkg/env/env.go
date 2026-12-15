// MOD-040 波1（S-20261215-003）asm-first 重建；DWARF decl 行：Value@27 /
// IsDev@31 / IsPro@35 / init.0@41（env.go）。Environment 接口 = goresym
// Types 0xfd3be0 直读 {IsDev,IsPro,Value}（字典序 = itab 0x1b009a8
// fun[0..2] 双证）；environment 结构 = desc 0xfc0ba0 直读 {value string}
// 16B。dev = 静态装配接口全局 0x2242c90/8（init 零代码）；active = 接口
// 全局 0x2263160/8。init.0：os.Getenv("QIHOO_IDC")（0x10f6803 9B 亲读）→
// TrimSpace→ToLower→"dev" 命中落 dev / 否则 newobject(environment{value})。
// 包级访问器（Active/IsTest/IsDev/Value）= 消费面受控命名——二进制中全量
// 内联无独立符号；槽位锚点：fun[2]=Value（openai_model_repo 0xd3403c）、
// fun[0]=IsDev（robot_repo 0xd4398f / datasets_repo 0xd26262 受控名 IsTest）。
// ActiveOverride/IsTestOverride = harness 桩注入面契约（已冻结 app 测试
// 消费），非二进制面，如实披露。
package env

import (
	"os"
	"strings"
)

// Environment — goresym Types VA 0xfd3be0 直读（三方法字典序）。
type Environment interface {
	IsDev() bool
	IsPro() bool
	Value() string
}

// environment — ELF structType desc 0xfc0ba0 直读（单字段 value string）。
type environment struct {
	value string
}

// dev — 静态初始化（init.0 命中分支仅拷贝 dev 接口双字，无构造代码）。
var dev Environment = &environment{value: "dev"}

// active — 二进制接口全局 0x2263160/0x2263168。
var active Environment

// init.0 — 0xade400 逐段（Getenv 串 0x10f6803 / TrimSpace / ToLower /
// "dev" 三字节内联比对 / dev 接口拷贝或 newobject(0xfc0ba0)+itab 装配）。
func init() {
	name := strings.ToLower(strings.TrimSpace(os.Getenv("QIHOO_IDC")))
	if name == "dev" {
		active = dev
	} else {
		active = &environment{value: name}
	}
}

func (e *environment) Value() string { return e.value }

// IsDev — 0xade3a0：len==3 && "de" && [2]=='v' 内联形态。
func (e *environment) IsDev() bool { return e.value == "dev" }

// IsPro — 0xade3c0：与 IsDev 取反同形（!IsDev 内联等价，两形态不可二值
// 定谳，取直等式）。
func (e *environment) IsPro() bool { return e.value != "dev" }

// ---- 包级访问器（受控命名 + 桩注入面，见文件头披露）----

// ActiveOverride — 注入面（桩契约：非空覆盖）。
var ActiveOverride string

// IsTestOverride — 注入面（桩契约：true 强真）。
var IsTestOverride bool

// Active — 受控命名（=active.Value()，fun[2] 槽位锚 0xd3403c）。
func Active() string {
	if ActiveOverride != "" {
		return ActiveOverride
	}
	return active.Value()
}

// IsTest — 受控命名（=active.IsDev()，fun[0] 槽位锚 0xd26262——与 IsDev
// 同槽别名，沿已冻结 app 面）。
func IsTest() bool {
	if IsTestOverride {
		return true
	}
	return active.IsDev()
}

// IsDev — 包级访问器（=active.IsDev()，robot_repo 0xd4398f 同槽）。
func IsDev() bool { return active.IsDev() }

// Value — 包级访问器（=active.Value()）。
func Value() string { return active.Value() }
