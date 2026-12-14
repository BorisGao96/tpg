// P07-B44 param_validate 第一波交付测试（middle_param_validate.go 73 函数装配面）。
// 36 wrapper 逐件接线断言：handler 非空 + 真实 stub mux dispatch 后 func1 精确命中
// 目标 check 核心占位（panic 消息携带 FUNC id，recover 逐件对位）；Files 空 func1
// 恒放行 body 透传断言。信封/放行门行为断言随第二波核心落码补齐（如实披露：
// 核心占位 panic 先于信封段，本轮不可达）。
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
		{"ParamValidateForNoFilter", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForNoFilter() }, "FUNC-0xe60be0"},
		{"ParamValidateForEvaluate", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForEvaluate() }, "FUNC-0xe63400"},
		{"ParamValidateForOpenaiImagesGenerations", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForOpenaiImagesGenerations() }, "FUNC-0xe628c0"},
		{"ParamValidateForImages", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImages() }, "FUNC-0xe66200"},
		{"ParamValidateForFiles", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForFiles() }, ""},
		{"ParamValidateForImagesStyleTransfer", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesStyleTransfer() }, "FUNC-0xe675e0"},
		{"ParamValidateForImagesDoodle", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesDoodle() }, "FUNC-0xe6a780"},
		{"ParamValidateForImagesPanoramaGen", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesPanoramaGen() }, "FUNC-0xe6b7a0"},
		{"ParamValidateForImagesBoxTextGen", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesBoxTextGen() }, "FUNC-0xe6c680"},
		{"ParamValidateForImagesDocument", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesDocument() }, "FUNC-0xe6d620"},
		{"ParamValidateForImagesIDPicture", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesIDPicture() }, "FUNC-0xe6e440"},
		{"ParamValidateForImagesAdsPicture", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesAdsPicture() }, "FUNC-0xe6f240"},
		{"ParamValidateForImagesSR", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSR() }, "FUNC-0xe70180"},
		{"ParamValidateForImagesInPaint", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesInPaint() }, "FUNC-0xe70f60"},
		{"ParamValidateForImagesInfer", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesInfer() }, "FUNC-0xe71e60"},
		{"ParamValidateForImagesExtractImageFeature", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesExtractImageFeature() }, "FUNC-0xe72c40"},
		{"ParamValidateForImagesSamClickMatting", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSamClickMatting() }, "FUNC-0xe735a0"},
		{"ParamValidateForImagesSamAutoMask", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSamAutoMask() }, "FUNC-0xe744a0"},
		{"ParamValidateForAudioSpeech", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForAudioSpeech() }, "FUNC-0xe7a7c0"},
		{"ParamValidateForModerations", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForModerations() }, "FUNC-0xe7c5a0"},
		{"ParamValidateForImagesChangeBg", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesChangeBg() }, "FUNC-0xe74f60"},
		{"ParamValidateForImagesColor", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesColor() }, "FUNC-0xe75d80"},
		{"ParamValidateForImagesOcr", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesOcr() }, "FUNC-0xe76dc0"},
		{"ParamValidateForImagesAutoRmWatermark", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesAutoRmWatermark() }, "FUNC-0xe77b00"},
		{"ParamValidateForImagesOcrTable", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesOcrTable() }, "FUNC-0xe78840"},
		{"ParamValidateForImagesSimpleDraw", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSimpleDraw() }, "FUNC-0xe79700"},
		{"ParamValidateForCreateAssistant", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateAssistant() }, "FUNC-0xe7e4e0"},
		{"ParamValidateForListAssistants", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForListAssistants() }, "FUNC-0xe7fe20"},
		{"ParamValidateForModifyAssistant", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForModifyAssistant() }, "FUNC-0xe80960"},
		{"ParamValidateForCreateThread", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateThread() }, "FUNC-0xe81de0"},
		{"ParamValidateForCreateMessage", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateMessage() }, "FUNC-0xe82820"},
		{"ParamValidateForListMessages", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForListMessages() }, "FUNC-0xe831e0"},
		{"ParamValidateForCreateRun", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateRun() }, "FUNC-0xe83d80"},
		{"ParamValidateForCreateThreadAndRun", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForCreateThreadAndRun() }, "FUNC-0xe85180"},
		{"ParamValidateForListRuns", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForListRuns() }, "FUNC-0xe86340"},
		{"ParamValidateForProxyModelPermission", func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForProxyModelPermission() }, "FUNC-0xe86e80"},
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

// TestW47ModerationsDeferWiring — Moderations func1 defer 打点接线：panic 路径同样
// 经过 defer（LatencyLog 在核心占位 panic 前无法断言标签值，随第二波核心落码补齐；
// 本件断言 panic 仍按 defer 语义穿透 mux 且命中目标核心）。
func TestW47ModerationsDeferWiring(t *testing.T) {
	logger := zap.NewNop()
	tc := newTestCache()
	m := New(logger, tc).(*middleware)
	h := m.ParamValidateForModerations()
	panicked := func() (msg string) {
		defer func() { msg = fmt.Sprint(recover()) }()
		w12Chain(t, logger, tc, []gin_core.HandlerFunc{h}, "/w12/echo", "", nil)
		return ""
	}()
	if !strings.Contains(panicked, "FUNC-0xe7c5a0") {
		t.Fatalf("moderations dispatch: %q", panicked)
	}
}
