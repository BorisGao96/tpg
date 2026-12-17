// P07-B43 测试面 — imageTypeMap 21 键值（map.init.0 ELF 对拍 1:1）与 GetImageType
// 三分支（nil Context / 路径未注册 / 命中）经 stub mux 真实分发验证。
// Evidence: FUNC-0xd45ae0/0xd45ac0/0xd45a00 analysis.md (E2/E5)。
package entity

import (
	"net/http"
	"net/http/httptest"
	"testing"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"

	"go.uber.org/zap"
)

var wantMap = map[string]string{
	"/v1/images/text2img":              "text2img",
	"/v1/images/img2img":               "img2img",
	"/v1/images/panorama_gen":          "panoramaGen",
	"/v1/images/doodle":                "doodle",
	"/v1/images/box_text_gen":          "boxTextGen",
	"/v1/images/style_transfer":        "styleTransfer",
	"/v1/images/sr":                    "sr",
	"/v1/images/infer":                 "infer",
	"/v1/images/extract_image_feature": "samFeatureMask",
	"/v1/images/sam_click_matting":     "samFeatureMask",
	"/v1/images/sam_auto_mask":         "samFeatureMask",
	"/v1/images/clean":                 "clean",
	"/v1/images/article_image":         "articleImage",
	"/v1/images/id_photo":              "idPhoto",
	"/v1/images/ad_image":              "adImage",
	"/v1/images/scene_image":           "sceneImage",
	"/v1/images/change_bg":             "changeBG",
	"/v1/images/color":                 "color",
	"/v1/images/ocr":                   "ocr",
	"/v1/images/ocr_table":             "ocrTable",
	"/v1/images/simple_draw":           "simpleDraw",
}

func TestImageTypeMapLiteral(t *testing.T) {
	if len(imageTypeMap) != len(wantMap) {
		t.Fatalf("len(imageTypeMap)=%d, want %d", len(imageTypeMap), len(wantMap))
	}
	for k, v := range wantMap {
		got, ok := imageTypeMap[k]
		if !ok || got != v {
			t.Fatalf("imageTypeMap[%q]=%q,%v; want %q", k, got, ok, v)
		}
	}
}

func TestGetImageTypeNilContext(t *testing.T) {
	if got := GetImageType(nil); got != "notFound" {
		t.Fatalf("GetImageType(nil)=%q, want notFound", got)
	}
}

func TestGetImageTypeViaMux(t *testing.T) {
	mux, err := gin_core.New(zap.NewNop(), gin_core.WithPrometheusOptions(gin_core.PrometheusOpts{
		AppName:          "p09b1-image-entity-test",
		HistogramBuckets: []float64{1, 10, 100},
	}))
	if err != nil {
		t.Fatalf("gin_core.New: %v", err)
	}
	var got string
	g := mux.Group("/v1/images")
	for _, p := range []string{"ocr", "text2img", "sam_click_matting", "no_such_endpoint"} {
		g.POST("/"+p, func(c gin_core.Context) { got = GetImageType(c) })
	}
	cases := map[string]string{
		"/v1/images/ocr":               "ocr",
		"/v1/images/text2img":          "text2img",
		"/v1/images/sam_click_matting": "samFeatureMask",
		"/v1/images/no_such_endpoint":  "notFound",
	}
	for path, want := range cases {
		req, err := http.NewRequest(http.MethodPost, path, nil)
		if err != nil {
			t.Fatalf("new request: %v", err)
		}
		mux.ServeHTTP(httptest.NewRecorder(), req)
		if got != want {
			t.Fatalf("GetImageType(%q)=%q, want %q", path, got, want)
		}
	}
}
