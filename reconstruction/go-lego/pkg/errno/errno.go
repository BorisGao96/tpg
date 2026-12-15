// MOD-040 波1（S-20261215-003）asm-first 重建；DWARF decl 行：WithErr@45 /
// GetHttpCode@50 / GetBusinessCode@54 / GetMsg@58 / GetErr@62 / ToString@67。
// errno.err 结构 = ELF structType 0x1043160 直读（48B：HttpCode int@0 /
// BusinessCode int@8 / Message string@0x10 / Err error@0x20，与 .eq
// 0xba89e0 比较序列互证）；errno.Error 接口 = goresym Types 0xffde80 +
// itab 0x1b04b78 fun 序（字典序）双源。Marshal 目标匿名结构 = desc 0x1003740
// 直读（32B，json tag http_code/business_code/message ELF 亲读）。
package errno

import (
	"encoding/json"

	"github.com/pkg/errors"
)

// Error — 接口方法集 = goresym Types VA 0xffde80 直读（六方法）。
type Error interface {
	GetBusinessCode() int
	GetErr() error
	GetHttpCode() int
	GetMsg() string
	ToString() string
	WithErr(err error) Error
}

// err — ELF structType desc 0x1043160 直读；字段名 Err 由同一描述符名编码
// 亲读（goresym Reconstructed 互证）。
type err struct {
	HttpCode     int
	BusinessCode int
	Message      string
	Err          error
}

// WithErr — 0xba87c0：nil 路径显式落 nil 接口（0x20/0x28 双零存）=
// errors.WithStack(nil)==nil 的内联展开（callers+newobject(withStack) 在
// 非nil 路径内联），非显式 else 分支；decl 行距（45→50 两行体）同证。
func (e *err) WithErr(err error) Error {
	e.Err = errors.WithStack(err)
	return e
}

func (e *err) GetHttpCode() int     { return e.HttpCode }
func (e *err) GetBusinessCode() int { return e.BusinessCode }
func (e *err) GetMsg() string       { return e.Message }
func (e *err) GetErr() error        { return e.Err }

// ToString — 0xba8940：newobject(0x1003740)+逐字段拷贝（HttpCode/BusinessCode/
// Message，Err 不入）→ json.Marshal → slicebytetostring；Marshal err 丢弃
// （asm 无 err 检查）。
func (e *err) ToString() string {
	b, _ := json.Marshal(struct {
		HttpCode     int    `json:"http_code"`
		BusinessCode int    `json:"business_code"`
		Message      string `json:"message"`
	}{e.HttpCode, e.BusinessCode, e.Message})
	return string(b)
}
