package errno

import (
	"errors"
	"strings"
	"testing"

	pkgerrors "github.com/pkg/errors"
)

// 正向：getter 四件套逐字段（0xba88c0..0xba8920 32B 直读形态）。
func TestErrGetters(t *testing.T) {
	base := &err{HttpCode: 400, BusinessCode: 30104, Message: "invalid param"}
	if base.GetHttpCode() != 400 || base.GetBusinessCode() != 30104 {
		t.Fatalf("codes got %d/%d", base.GetHttpCode(), base.GetBusinessCode())
	}
	if base.GetMsg() != "invalid param" {
		t.Fatalf("msg got %q", base.GetMsg())
	}
	if base.GetErr() != nil {
		t.Fatalf("initial Err must be nil, got %v", base.GetErr())
	}
}

// WithErr 正向两路（0xba87c0）：nil 入参 → Err 落 nil 接口；非 nil →
// errors.WithStack 形态（*errors.withStack 包裹，外层错误链保留原错误）。
func TestWithErrNilAndStack(t *testing.T) {
	var e Error = &err{HttpCode: 1}
	res := e.WithErr(nil)
	if res.GetErr() != nil {
		t.Fatalf("WithErr(nil) must leave nil Err, got %v", res.GetErr())
	}
	sentinel := errors.New("boom")
	res = e.WithErr(sentinel)
	w := res.GetErr()
	if w == nil {
		t.Fatal("WithErr(non-nil) must wrap")
	}
	if errors.Unwrap(w) != sentinel {
		t.Fatalf("GetErr must wrap original one level, got %v", w)
	}
	// withStack 形态 = error + *stack：StackTrace 能力面可检。
	type stackTracer interface{ StackTrace() pkgerrors.StackTrace }
	var st stackTracer
	if !errors.As(w, &st) {
		t.Fatalf("GetErr must carry pkg/errors stack shape, got %T", w)
	}
	if len(st.StackTrace()) == 0 {
		t.Fatal("withStack must carry non-empty stack")
	}
	if res.GetHttpCode() != 1 {
		t.Fatal("WithErr must return same receiver as Error interface")
	}
}

// WithErr 原始语义：nil 入参显式重置既有 Err（asm 0x20/0x28 双零存直证）。
func TestWithErrNilResetsPriorErr(t *testing.T) {
	var e Error = &err{}
	e = e.WithErr(errors.New("first"))
	if e.GetErr() == nil {
		t.Fatal("precondition: first WithErr must set Err")
	}
	e = e.WithErr(nil)
	if e.GetErr() != nil {
		t.Fatalf("WithErr(nil) must reset Err to nil, got %v", e.GetErr())
	}
}

// ToString 正向：JSON 逐字节（desc 0x1003740 tag http_code/business_code/
// message ELF 亲读；Err 字段不入 Marshal 面）；Marshal err 丢弃语义下
// 正常输入恒出串。
func TestToStringJSONShape(t *testing.T) {
	var e Error = &err{HttpCode: 401, BusinessCode: 1004, Message: "unauthorized"}
	got := e.ToString()
	want := `{"http_code":401,"business_code":1004,"message":"unauthorized"}`
	if got != want {
		t.Fatalf("ToString got %q want %q", got, want)
	}
	if strings.Contains(got, "Err") {
		t.Fatal("Err field must not appear in ToString JSON")
	}
}

// GENERATED type:.eq.pkg/errno.err（0xba89e0）再生锚：err 值比较触发具体型
// eq（rax/rbx=值指针约定）；语义集 = cmp@0/cmp@8/cmp@0x18 + memequal@0x10 +
// cmp tab@0x20 + ifaceeq@0x28。指针形态语义同轮钉扎：Error 接口值（动态型
// *err）== 比指针身份，同指针等、异指针内容等价亦不等。
func TestEqErrnoErrValueEquality(t *testing.T) {
	v := err{HttpCode: 500, BusinessCode: 10111, Message: "x"}
	if v != (err{HttpCode: 500, BusinessCode: 10111, Message: "x"}) {
		t.Fatal("equal-content err values must be ==")
	}
	mutations := []func(*err){
		func(v *err) { v.HttpCode = 501 },
		func(v *err) { v.BusinessCode = 10112 },
		func(v *err) { v.Message = "y" },
		func(v *err) { v.Err = errors.New("z") },
	}
	for i, mut := range mutations {
		c := err{HttpCode: 500, BusinessCode: 10111, Message: "x"}
		mut(&c)
		if v == c {
			t.Fatalf("mutation %d must break value equality", i)
		}
	}
	m := map[err]int{}
	k := err{HttpCode: 404, BusinessCode: 10114, Message: "nf"}
	m[k] = 1
	if m[err{HttpCode: 404, BusinessCode: 10114, Message: "nf"}] != 1 {
		t.Fatal("equal-content map key must hit")
	}
	if m[err{HttpCode: 404, BusinessCode: 10114, Message: "other"}] != 0 {
		t.Fatal("mutated key must miss")
	}
}

// 指针形态：Error 接口（动态型 *err）== 语义 = 指针身份。
func TestErrnoErrPointerIdentitySemantics(t *testing.T) {
	shared := &err{HttpCode: 500, BusinessCode: 10111, Message: "x"}
	var a, b Error = shared, shared
	if a != b {
		t.Fatal("same pointer Error values must be ==")
	}
	if a == Error(&err{HttpCode: 500, BusinessCode: 10111, Message: "x"}) {
		t.Fatal("distinct pointers must not be == regardless of content")
	}
}

// GENERATED type:.eq 匿名 Marshal 结构（0xba8a80）再生锚：map 键往返
// （真实触发 eq 的运行路径）。
func TestEqAnonStructMapKey(t *testing.T) {
	type jsonFace = struct {
		HttpCode     int    `json:"http_code"`
		BusinessCode int    `json:"business_code"`
		Message      string `json:"message"`
	}
	m := map[jsonFace]bool{}
	k := jsonFace{HttpCode: 404, BusinessCode: 10114, Message: "not found"}
	m[k] = true
	if !m[jsonFace{HttpCode: 404, BusinessCode: 10114, Message: "not found"}] {
		t.Fatal("equal-content map key must hit")
	}
	if m[jsonFace{HttpCode: 404, BusinessCode: 10114, Message: "other"}] {
		t.Fatal("mutated key must miss")
	}
}
