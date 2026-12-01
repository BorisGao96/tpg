// Reconstruction of app/internal/pkg/util (MOD-009, P06-B18).
// Function reconstructed (R06_IMPLEMENTED):
//   - FUNC-0xd174c0 ContextIsNil → common.go:10（174 条 DETERMINED 入边，8 包；intid 88 方与 B15 88 族计数互证）
// Evidence: analysis/function_reports/FUNC-0xd174c0/analysis.md (E2/E4/E5)；
// 内联 IsNil/unpackEface/Elem 与上游 go1.21.5 reflect 源码逐行吻合（E4）。
// R-state: R06

package util

import (
	"reflect"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082 v1.12.38
)

// Reconstruction of FUNC-0xd174c0 (P06-B18) — evidence: analysis.md (E2/E4/E5); R-state: R06
// common.go:10。两级 nil 判定：(1) 接口级 nil（itab==0）→ true（0xd174e0 TEST RAX,RAX）；
// (2) typed-nil → reflect 链，Elem 对 nil 指针返回零值 Value，Kind=Invalid≠Struct → false。
// 成功路径要求动态类型为含 `ctx` 指针字段的结构体（go-lego gin-core.Context 实现类型）。
func ContextIsNil(ctx gin_core.Context) bool {
	if ctx == nil { // 0xd174e0 TEST RAX,RAX（仅查 itab，与 data 无关）
		return true // 0xd175c3 MOV EAX,1
	}
	rv := reflect.ValueOf(ctx)    // 0xd174eb unpackEface 内联（flagIndir BTS/CMOVZ 0xd17517-0xd17526）
	if rv.Kind() == reflect.Ptr { // 0xd17546 CMP kind&0x1f,0x16
		rv = rv.Elem() // 0xd17552；nil 指针 → 零值 Value
	}
	if rv.Kind() != reflect.Struct { // 0xd17565 CMP kind&0x1f,0x19
		return false // 0xd175bb/0xd175b3
	}
	f := rv.FieldByName("ctx")   // 0xd17571 "ctx" 3B @0x10e9ab7；0xd17580
	if f.Kind() != reflect.Ptr { // 0xd17588/0xd1758c——字段缺失（零值 Value）或非指针 → false
		return false // 0xd175b3
	}
	return f.IsNil() // 内联（0xd17592-0xd175ad）：flagMethod→flagIndir 解引用→ptr==nil SETZ
}
