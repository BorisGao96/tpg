// P07-B44 param_validate 第一波交付测试（middle_param_validate.go 73 函数装配面）。
// 36 wrapper 逐件接线断言：handler 非空 + 真实 stub mux dispatch 后 func1 精确命中
// 目标 check 核心占位（panic 消息携带 FUNC id，recover 逐件对位）；Files 空 func1
// 恒放行 body 透传断言。信封/放行门行为断言随第二波核心落码补齐；第二波 A/B/C 批已摘除
// ProxyModelPermission 与 assistant/thread/run 族 9 核心+AudioSpeech/Evaluate/Moderations/
// OpenaiImagesGenerations 4 核心占位（w47 表相应移除，
// 接线断言由 w48/w49/w50 真实请求行为测试承接——dispatch 达核+三分支输出即最强接线证明；C 批 21 件摘除后占位断言面清零（本表仅存 Files 空实现特例行）。
package middleware

import (
	"fmt"
	"net/http"
	"strings"
	"testing"

	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w47Case — wrapper 接线用例（core 空串=Files 空实现件）。
type w47Case struct {
	name string
	get  func(*middleware) gin_core.HandlerFunc
	core string
}

func w47Cases() []w47Case {
	return []w47Case{
		{"ParamValidateForFiles", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForFiles() }, ""},
		// ProxyModelPermission 核心已于第二波 A 批真实现落码（middle_param_validate_w2a_range.go），
		// 空请求放行不再 panic——接线占位断言随摘除失效，行为断言移交 w48（披露）。
	}
}

// TestW47WrapperWiring — 36 件逐件：非空 handler + mux dispatch 命中目标核心占位。
func TestW47WrapperWiring(t *testing.T) {
	logger := zap.NewNop()
	for _, cs := range w47Cases() {
		t.Run(cs.name, func(t *testing.T) {
			tc := newTestCache()
			m := New(logger, tc).(*middleware)
			h := cs.get(m)
			if h == nil {
				t.Fatal("nil handler")
			}
			if cs.core == "" {
				// Files：func1 纯 RET 空实现——恒放行，终站 handler 正常执行。
				w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{h}, "/w12/echo", "ping", nil)
				if w.Code != http.StatusOK {
					t.Fatalf("code = %d", w.Code)
				}
				if !strings.Contains(w.Body.String(), "ping") {
					t.Fatalf("body not passthrough: %q", w.Body.String())
				}
				return
			}
			panicked := func() (msg string) {
				defer func() { msg = fmt.Sprint(recover()) }()
				w12Chain(t, logger, tc, []gin_core.HandlerFunc{h}, "/w12/echo", "", nil)
				return ""
			}()
			if !strings.Contains(panicked, cs.core) {
				t.Fatalf("dispatch did not reach core %s: panic=%q", cs.core, panicked)
			}
		})
	}
}
