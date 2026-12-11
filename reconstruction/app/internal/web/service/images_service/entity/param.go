// Reconstruction of app/internal/web/service/images_service/entity (MOD-036, P07-B43).
// Functions registered (3 business rows + 20 GENERATED 照录):
//   - FUNC-0xd45ae0 map.init.0 → param.go:57（R06_IMPLEMENTED：编译器生成的 imageTypeMap
//     21 键值构造器；源级形态=下方包级 map 字面量，不落显式函数体——
//     makemap(hint=21)@0xd45b00 + 21×mapassign_faststr 与字面量条目一一对应）
//   - FUNC-0xd45ac0 init → param.go:57（R06_IMPLEMENTED：编译器生成的包 init 壳，
//     0xd45aca CALL 0xd45ae0；字面量形态下同为编译器生成物，不入源码）
//   - FUNC-0xd45a00 GetImageType → param.go:81（R06_IMPLEMENTED，下方函数体）
// GENERATED 照录 20 件（不入源码，MOD-022/B41/B42 先例）：type:.eq 族 —
// MMApiBaseParam(0xd460e0)/ImagesAdsPictureParam(0xd461a0)/
// ImagesAutoRmWatermarkParam(0xd462c0)/ImagesChangeBgParam(0xd463a0)/
// ImagesColorParam(0xd464c0)/ImagesDocumentParam(0xd465a0)/
// ImagesDoodleParam(0xd466e0)/ImagesExtractImageFeatureParam(0xd46820)/
// ImagesIDPictureParam(0xd46940)/ImagesInPaintParam(0xd46a20)/
// ImagesInferParam(0xd46b40)/ImagesOcrParam(0xd46c20)/
// ImagesOcrTableParam(0xd46d00)/ImagesPanoramaGenParam(0xd46e00)/
// ImagesSRParam(0xd46ec0)/ImagesSamAutoMaskParam(0xd46fa0)/
// ImagesSimpleDrawParam(0xd470e0)/ImagesStyleTransferParam(0xd47200)/
// ImagesText2ImgParam(0xd47320)/OpenaiImagesGenerationsParam(0xd474a0)。
// 【R5Y P2 勘误（S-20261211-011）】初稿清单自首对起系统性错位一位（19/20 对错、
// MMApiBaseParam 被挤出、误含 BoxTextGen/SamClickMatting 两不存在件）——本清单已按
// function_master nm 全量重排逐对改正（20/20 与登记面一致）。VA↔类型对齐经 goresym
// Types 表 ptr 族 0xf15aa0-0xf15fa0 ↔ *_type 0x1056680-0x10afe40 双向核对（E5）。
// Evidence: analysis/function_reports/FUNC-0xd45ae0|0xd45ac0|0xd45a00/analysis.md (E1/E2/E3/E5)。
// decl_file=DWARF param.go:57/:81。结构体面=runtime._type 字段表 ELF 直读
// （_type.name nameOff@+40 相对 rodata 0xeab000；structField 24B：name 绝对 VA/
// type 绝对 VA/offset；字段 offset 与 json tag 逐字段直读，22 型 0 缺口）。
// R-state: R06（三业务函数）/ GENERATED 照录（20 件）

package entity

import (
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082 v1.12.38

	"app/internal/pkg/util"
)

// param.go:57 — 包级全局 imageTypeMap（符号槽 [0x22623a8]，E1 symtab 实名），
// 按请求路径查图片类型名；map.init.0 于 init 阶段一次性发布后全程序只读
// （GetImageType 与中间件 6 个调用点均为读侧，init happens-before）。

var imageTypeMap = map[string]string{
	"/v1/images/text2img":              "text2img",       // mapassign 0xd45b20；值 @0x10f5b4f
	"/v1/images/img2img":               "img2img",        // mapassign 0xd45b63
	"/v1/images/panorama_gen":          "panoramaGen",    // mapassign 0xd45baa；值 @0x10f931a
	"/v1/images/doodle":                "doodle",         // mapassign 0xd45bef
	"/v1/images/box_text_gen":          "boxTextGen",     // mapassign 0xd45c32；值 @0x10f8268
	"/v1/images/style_transfer":        "styleTransfer",  // mapassign 0xd45c75；值 @0x10fb3ea
	"/v1/images/sr":                    "sr",             // mapassign 0xd45cb8
	"/v1/images/infer":                 "infer",          // mapassign 0xd45d00
	"/v1/images/extract_image_feature": "samFeatureMask", // mapassign 0xd45d43
	"/v1/images/sam_click_matting":     "samFeatureMask", // mapassign 0xd45d8a
	"/v1/images/sam_auto_mask":         "samFeatureMask", // mapassign 0xd45dcf
	"/v1/images/clean":                 "clean",          // mapassign 0xd45e12
	"/v1/images/article_image":         "articleImage",   // mapassign 0xd45e55
	"/v1/images/id_photo":              "idPhoto",        // mapassign 0xd45e98
	"/v1/images/ad_image":              "adImage",        // mapassign 0xd45ee0
	"/v1/images/scene_image":           "sceneImage",     // mapassign 0xd45f23
	"/v1/images/change_bg":             "changeBG",       // mapassign 0xd45f6a
	"/v1/images/color":                 "color",          // mapassign 0xd45faf
	"/v1/images/ocr":                   "ocr",            // mapassign 0xd45ff2；值 @0x10e9aba
	"/v1/images/ocr_table":             "ocrTable",       // mapassign 0xd46035
	"/v1/images/simple_draw":           "simpleDraw",     // mapassign 0xd46078；值 @0x10f827c
}

// Reconstruction of FUNC-0xd45a00 (P07-B43) — evidence: analysis.md (E2/E5); R-state: R06
// param.go:81。哨兵串 "notFound"（0x10f5b37/8，E5 直读）；Request() 为 itab+0x140
// 槽间接调用（0xd45a3a，身份=Ghidra 推断），返回 *http.Request 后取 URL.Path
// （+0x10/+0x38/+0x40 链 0xd45a3c-0xd45a44）。
func GetImageType(c gin_core.Context) string {
	if util.ContextIsNil(c) { // 0xd45a20 CALL ContextIsNil
		return "notFound" // 0xd45a86 字面量副本
	}
	req := c.Request()                  // 0xd45a3a CALL [itab+0x140]
	v, ok := imageTypeMap[req.URL.Path] // 0xd45a59 mapaccess2_faststr，全局槽读 0xd45a48
	if !ok {
		return "notFound" // 0xd45a74
	}
	return v
}

// MMApiBaseParam — 48B 结构（_type 0x100f520 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	ApiUser string@0 tag="json:"api_user,omitempty" example:"360_llq" enums:"360_llq,360_kt,360_pic""
//	Qid string@16 tag="json:"qid,omitempty" example:"174786429""
//	Mid string@32 tag="json:"mid,omitempty" example:"2414b02e7ed0f8b67afadf2066beea7257384c812bd4""
type MMApiBaseParam struct {
	ApiUser string `json:"api_user,omitempty" example:"360_llq" enums:"360_llq,360_kt,360_pic"`
	Qid     string `json:"qid,omitempty" example:"174786429"`
	Mid     string `json:"mid,omitempty" example:"2414b02e7ed0f8b67afadf2066beea7257384c812bd4"`
}

// ImagesAdsPictureParam — 120B 结构（_type 0x1073fa0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5""
//	Kw string@16 tag="json:"kw" binding:"required" minLength:"1" maxLength:"20" example:"鲜花""
//	Whratio *int@32 tag="json:"whratio" enums:"0,161,56,100,178,235" example:"161""
//	Samples *int@40 tag="json:"samples" minimum:"1" maximum:"30" example:"3""
//	Src string@48 tag="json:"src" binding:"required" enums:"new_chacha" example:"new_chacha""
//	SafetyChecker *bool@64 tag="json:"safety_checker" default:"true" example:"true""
//	MMApiBaseParam struct@72 tag=无
type ImagesAdsPictureParam struct {
	Model          string `json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5"`
	Kw             string `json:"kw" binding:"required" minLength:"1" maxLength:"20" example:"鲜花"`
	Whratio        *int   `json:"whratio" enums:"0,161,56,100,178,235" example:"161"`
	Samples        *int   `json:"samples" minimum:"1" maximum:"30" example:"3"`
	Src            string `json:"src" binding:"required" enums:"new_chacha" example:"new_chacha"`
	SafetyChecker  *bool  `json:"safety_checker" default:"true" example:"true"`
	MMApiBaseParam MMApiBaseParam
}

// ImagesAutoRmWatermarkParam — 120B 结构（_type 0x107e980 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"https://p0.qhimg.com/t018ab3a4d4d53299e3.jpg""
//	ImageFormat *string@32 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	SafetyChecker *bool@40 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@48 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@56 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@64 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@72 tag=无
type ImagesAutoRmWatermarkParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"https://p0.qhimg.com/t018ab3a4d4d53299e3.jpg"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesBoxTextGenParam — 152B 结构（_type 0x107eaa0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5""
//	Prompt string@16 tag="json:"prompt" binding:"required" minLength:"1" maxLength:"500" example:"花朵""
//	Boxes [][]float64@32 tag="json:"boxes" binding:"required""
//	Phrases []string@56 tag="json:"phrases" binding:"required" example:"小狗""
//	Samples *int@80 tag="json:"samples" minimum:"1" maximum:"4" example:"1""
//	AlphaType *[3]float64@88 tag="json:"alpha_type""
//	SafetyChecker *bool@96 tag="json:"safety_checker" default:"true" example:"true""
//	MMApiBaseParam struct@104 tag=无
type ImagesBoxTextGenParam struct {
	Model          string      `json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5"`
	Prompt         string      `json:"prompt" binding:"required" minLength:"1" maxLength:"500" example:"花朵"`
	Boxes          [][]float64 `json:"boxes" binding:"required"`
	Phrases        []string    `json:"phrases" binding:"required" example:"小狗"`
	Samples        *int        `json:"samples" minimum:"1" maximum:"4" example:"1"`
	AlphaType      *[3]float64 `json:"alpha_type"`
	SafetyChecker  *bool       `json:"safety_checker" default:"true" example:"true"`
	MMApiBaseParam MMApiBaseParam
}

// ImagesChangeBgParam — 152B 结构（_type 0x1097a20 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"https://p0.ssl.qhimgs1.com/sdr/400__/t0170734a62c15bc020.jpg""
//	InitMask string@32 tag="json:"init_mask" binding:"required" example:"https://p0.qhimg.com/t11098f6bcd3f187e6847ab778d.png""
//	ImageFormat *string@48 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	Size *int@56 tag="json:"size" binding:"required" enums:"0,1,2,3,4,5,6,7,8,9,10""
//	BgKeyword *string@64 tag="json:"bg_keyword" enums:"温馨室内,岩石海岸,简约绿植,秋日晨霜,雪山雪景,植物展台,黑曜奢韵,节日缤纷,缤纷花卉,废土工业,彩色几何,秋叶灿烂,清新风格,城市街道,森林幽境,茫茫沙丘,室内窗边,木质地板,蓝色海洋,室外露营,奢华展台,夏日湖泊,毛绒布料,浪花轻舞,操场一角,绿色展台,粉色空间,厨房台面,简约平面" example:"温馨室内""
//	SafetyChecker *bool@72 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@80 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@88 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@96 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@104 tag=无
type ImagesChangeBgParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"https://p0.ssl.qhimgs1.com/sdr/400__/t0170734a62c15bc020.jpg"`
	InitMask          string  `json:"init_mask" binding:"required" example:"https://p0.qhimg.com/t11098f6bcd3f187e6847ab778d.png"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	Size              *int    `json:"size" binding:"required" enums:"0,1,2,3,4,5,6,7,8,9,10"`
	BgKeyword         *string `json:"bg_keyword" enums:"温馨室内,岩石海岸,简约绿植,秋日晨霜,雪山雪景,植物展台,黑曜奢韵,节日缤纷,缤纷花卉,废土工业,彩色几何,秋叶灿烂,清新风格,城市街道,森林幽境,茫茫沙丘,室内窗边,木质地板,蓝色海洋,室外露营,奢华展台,夏日湖泊,毛绒布料,浪花轻舞,操场一角,绿色展台,粉色空间,厨房台面,简约平面" example:"温馨室内"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesColorParam — 136B 结构（_type 0x1090780 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg""
//	ImageFormat *string@32 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	ColorType *string@40 tag="json:"color_type" enums:"colorful,real" example:"real""
//	SafetyChecker *bool@48 tag="json:"safety_checker" default:"true" example:"true""
//	ApplyType *string@56 tag="json:"apply_type" enums:"noface" example:"noface""
//	SafetyCheckScene *string@64 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@72 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@80 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@88 tag=无
type ImagesColorParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	ColorType         *string `json:"color_type" enums:"colorful,real" example:"real"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	ApplyType         *string `json:"apply_type" enums:"noface" example:"noface"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesDocumentParam — 152B 结构（_type 0x10908e0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5""
//	Sector string@16 tag="json:"sector" binding:"required" minLength:"1" maxLength:"10" example:"旅游""
//	Keyword string@32 tag="json:"keyword" binding:"required" minLength:"1" maxLength:"50" example:"桂林山水""
//	Content string@48 tag="json:"content" binding:"required" example:"桂林山水美，冠绝全天下。""
//	SafetyChecker *bool@64 tag="json:"safety_checker" default:"true" example:"true""
//	Samples *int@72 tag="json:"samples" default:"10" maximum:"10" example:"3" "
//	Src *string@80 tag="json:"src" enums:"kuaizixun_ai,new_chacha" example:"new_chacha""
//	DocNum *string@88 tag="json:"doc_num" minLength:"1" maxLength:"50" example:"花朵""
//	DocKeypoint *string@96 tag="json:"doc_keypoint" minLength:"0" maxLength:"50" example:"花朵""
//	MMApiBaseParam struct@104 tag=无
type ImagesDocumentParam struct {
	Model          string  `json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5"`
	Sector         string  `json:"sector" binding:"required" minLength:"1" maxLength:"10" example:"旅游"`
	Keyword        string  `json:"keyword" binding:"required" minLength:"1" maxLength:"50" example:"桂林山水"`
	Content        string  `json:"content" binding:"required" example:"桂林山水美，冠绝全天下。"`
	SafetyChecker  *bool   `json:"safety_checker" default:"true" example:"true"`
	Samples        *int    `json:"samples" default:"10" maximum:"10" example:"3" `
	Src            *string `json:"src" enums:"kuaizixun_ai,new_chacha" example:"new_chacha"`
	DocNum         *string `json:"doc_num" minLength:"1" maxLength:"50" example:"花朵"`
	DocKeypoint    *string `json:"doc_keypoint" minLength:"0" maxLength:"50" example:"花朵"`
	MMApiBaseParam MMApiBaseParam
}

// ImagesDoodleParam — 128B 结构（_type 0x107ebc0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5""
//	Prompt string@16 tag="json:"prompt" binding:"required" minLength:"1" maxLength:"500" example:"花朵""
//	InitImage string@32 tag="json:"init_image" binding:"required" example:"https://p0.ssl.qhimgs1.com/sdr/400__/t0170734a62c15bc020.jpg""
//	ImageFormat *string@48 tag="json:"image_format" default:"url" example:"url""
//	SafetyChecker *bool@56 tag="json:"safety_checker" default:"true" example:"true""
//	Style *string@64 tag="json:"style" enums:"dopamine_tuya,fu" example:"dopamine_tuya""
//	Ratio *int@72 tag="json:"ratio" enums:"1,2" example:"1""
//	MMApiBaseParam struct@80 tag=无
type ImagesDoodleParam struct {
	Model          string  `json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5"`
	Prompt         string  `json:"prompt" binding:"required" minLength:"1" maxLength:"500" example:"花朵"`
	InitImage      string  `json:"init_image" binding:"required" example:"https://p0.ssl.qhimgs1.com/sdr/400__/t0170734a62c15bc020.jpg"`
	ImageFormat    *string `json:"image_format" default:"url" example:"url"`
	SafetyChecker  *bool   `json:"safety_checker" default:"true" example:"true"`
	Style          *string `json:"style" enums:"dopamine_tuya,fu" example:"dopamine_tuya"`
	Ratio          *int    `json:"ratio" enums:"1,2" example:"1"`
	MMApiBaseParam MMApiBaseParam
}

// ImagesExtractImageFeatureParam — 120B 结构（_type 0x10740c0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	ImgId string@16 tag="json:"imgid" binding:"required" example:"test1""
//	InitImage string@32 tag="json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg""
//	ImageFormat *string@48 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	SafetyChecker *bool@56 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@64 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	MMApiBaseParam struct@72 tag=无
type ImagesExtractImageFeatureParam struct {
	Model            string  `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	ImgId            string  `json:"imgid" binding:"required" example:"test1"`
	InitImage        string  `json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg"`
	ImageFormat      *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	SafetyChecker    *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	MMApiBaseParam   MMApiBaseParam
}

// ImagesIDPictureParam — 176B 结构（_type 0x109dba0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"https://p0.qhimg.com/t0155e71c6cb3ed47f1.jpg""
//	ImageFormat *string@32 tag="json:"image_format" default:"url" example:"url""
//	Samples *int@40 tag="json:"samples" minimum:"1" maximum:"10"  example:"1""
//	BgColor [3]int@48 tag="json:"bg_color" binding:"required""
//	GradientColor *bool@72 tag="json:"gradient_color" binding:"required""
//	Size [2]int@80 tag="json:"size" maximum:"8000" binding:"required""
//	SafetyChecker *bool@96 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@104 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@112 tag="json:"src_s3" enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@120 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@128 tag=无
type ImagesIDPictureParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"https://p0.qhimg.com/t0155e71c6cb3ed47f1.jpg"`
	ImageFormat       *string `json:"image_format" default:"url" example:"url"`
	Samples           *int    `json:"samples" minimum:"1" maximum:"10"  example:"1"`
	BgColor           [3]int  `json:"bg_color" binding:"required"`
	GradientColor     *bool   `json:"gradient_color" binding:"required"`
	Size              [2]int  `json:"size" maximum:"8000" binding:"required"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3" enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesInPaintParam — 136B 结构（_type 0x10890c0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"https://zm-sd-bj.oss-cn-beijing.aliyuncs.com/cm/img/cut/1720683735293_05e758b9aaa432f986eabeaac3cd9eea.png""
//	MaskImage string@32 tag="json:"mask_image" binding:"required" example:"https://zm-sd-bj.oss-cn-beijing.aliyuncs.com/cm/img/cut/1720683752775_724732a6a55ca15df78227c7e131bc1a.png""
//	ImageFormat *string@48 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	SafetyChecker *bool@56 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@64 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@72 tag="json:"src_s3" enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@80 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@88 tag=无
type ImagesInPaintParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"https://zm-sd-bj.oss-cn-beijing.aliyuncs.com/cm/img/cut/1720683735293_05e758b9aaa432f986eabeaac3cd9eea.png"`
	MaskImage         string  `json:"mask_image" binding:"required" example:"https://zm-sd-bj.oss-cn-beijing.aliyuncs.com/cm/img/cut/1720683752775_724732a6a55ca15df78227c7e131bc1a.png"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3" enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesInferParam — 160B 结构（_type 0x10a2500 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg""
//	ImageFormat *string@32 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	ApplyType *string@40 tag="json:"apply_type" enums:"human,object" example:"human""
//	SafetyChecker *bool@48 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@56 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	ImageOutputFormat *string@64 tag="json:"image_output_format" example:"matting_only" "
//	SelectOutput *string@72 tag="json:"select_output" enums:"url,base64" default:"url" example:"url""
//	SrcS3 *string@80 tag="json:"src_s3" enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@88 tag="json:"src_s3_original_name" example:"enlarge""
//	SkipCache *bool@96 tag="json:"skip_cache" default:"false" example:"false""
//	ReqModelProtocol *string@104 tag="json:"req_model_protocl" enums:"http,rpc" example:"http""
//	MMApiBaseParam struct@112 tag=无
type ImagesInferParam struct {
	Model             string  `json:"model" binding:"required" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	ApplyType         *string `json:"apply_type" enums:"human,object" example:"human"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	ImageOutputFormat *string `json:"image_output_format" example:"matting_only" `
	SelectOutput      *string `json:"select_output" enums:"url,base64" default:"url" example:"url"`
	SrcS3             *string `json:"src_s3" enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	SkipCache         *bool   `json:"skip_cache" default:"false" example:"false"`
	ReqModelProtocol  *string `json:"req_model_protocl" enums:"http,rpc" example:"http"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesOcrParam — 120B 结构（_type 0x107ece0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"https://p0.qhimg.com/t01a0503844c7360b8c.jpg""
//	ImageFormat *string@32 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	SafetyChecker *bool@40 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@48 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@56 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@64 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@72 tag=无
type ImagesOcrParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5"`
	InitImage         string  `json:"init_image" binding:"required" example:"https://p0.qhimg.com/t01a0503844c7360b8c.jpg"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesOcrTableParam — 112B 结构（_type 0x10741e0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"https://p0.qhimg.com/t11098f6bcd5161b0d3583a2d54.png""
//	ImageFormat *string@32 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	ApplyType *string@40 tag="json:"apply_type" enums:"table,chart" example:"table""
//	SafetyChecker *bool@48 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@56 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	MMApiBaseParam struct@64 tag=无
type ImagesOcrTableParam struct {
	Model            string  `json:"model" binding:"required" enums:"360CV_W0_V5" example:"360CV_W0_V5"`
	InitImage        string  `json:"init_image" binding:"required" example:"https://p0.qhimg.com/t11098f6bcd5161b0d3583a2d54.png"`
	ImageFormat      *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	ApplyType        *string `json:"apply_type" enums:"table,chart" example:"table"`
	SafetyChecker    *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	MMApiBaseParam   MMApiBaseParam
}

// ImagesPanoramaGenParam — 96B 结构（_type 0x1056680 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5""
//	Prompt string@16 tag="json:"prompt" binding:"required" minLength:"1" maxLength:"500" example:"中国山水""
//	Width int@32 tag="json:"width" binding:"required" example:"1024""
//	SafetyChecker *bool@40 tag="json:"safety_checker" default:"true" example:"true""
//	MMApiBaseParam struct@48 tag=无
type ImagesPanoramaGenParam struct {
	Model          string `json:"model" binding:"required" enums:"360CV_S0_V5" example:"360CV_S0_V5"`
	Prompt         string `json:"prompt" binding:"required" minLength:"1" maxLength:"500" example:"中国山水"`
	Width          int    `json:"width" binding:"required" example:"1024"`
	SafetyChecker  *bool  `json:"safety_checker" default:"true" example:"true"`
	MMApiBaseParam MMApiBaseParam
}

// ImagesSRParam — 144B 结构（_type 0x1097ba0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	InitImage string@16 tag="json:"init_image" binding:"required" example:"http://p2.so.qhimgs1.com/t018668af6220216b48.jpg""
//	ImageFormat *string@32 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	Factor *float64@40 tag="json:"factor" minimum:"1" maximum:"4" example:"2""
//	SafetyChecker *bool@48 tag="json:"safety_checker" default:"true" example:"true""
//	ApplyType *string@56 tag="json:"apply_type" enums:"noface" example:"noface""
//	SafetyCheckScene *string@64 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@72 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@80 tag="json:"src_s3_original_name" example:"enlarge""
//	SkipCache *bool@88 tag="json:"skip_cache" default:"false" example:"false""
//	MMApiBaseParam struct@96 tag=无
type ImagesSRParam struct {
	Model             string   `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	InitImage         string   `json:"init_image" binding:"required" example:"http://p2.so.qhimgs1.com/t018668af6220216b48.jpg"`
	ImageFormat       *string  `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	Factor            *float64 `json:"factor" minimum:"1" maximum:"4" example:"2"`
	SafetyChecker     *bool    `json:"safety_checker" default:"true" example:"true"`
	ApplyType         *string  `json:"apply_type" enums:"noface" example:"noface"`
	SafetyCheckScene  *string  `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string  `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string  `json:"src_s3_original_name" example:"enlarge"`
	SkipCache         *bool    `json:"skip_cache" default:"false" example:"false"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesSamAutoMaskParam — 160B 结构（_type 0x1097d20 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	ImgId string@16 tag="json:"imgid" binding:"required" example:"test1""
//	SamStep string@32 tag="json:"sam_step" binding:"required" enums:"sam_auto_mask" example:"sam_auto_mask""
//	InitImage string@48 tag="json:"init_image" binding:"required" example:"https://p0.qhimg.com/t011736f3f07c07df8b.jpg""
//	ImageFormat *string@64 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	SafetyChecker *bool@72 tag="json:"safety_checker" default:"true" example:"true""
//	OutputFormat *string@80 tag="json:"output_format" enums:"mask_auto_generate_cnt,mask_auto_generate_matting" example:"mask_auto_generate_cnt""
//	SafetyCheckScene *string@88 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@96 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@104 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@112 tag=无
type ImagesSamAutoMaskParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	ImgId             string  `json:"imgid" binding:"required" example:"test1"`
	SamStep           string  `json:"sam_step" binding:"required" enums:"sam_auto_mask" example:"sam_auto_mask"`
	InitImage         string  `json:"init_image" binding:"required" example:"https://p0.qhimg.com/t011736f3f07c07df8b.jpg"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	OutputFormat      *string `json:"output_format" enums:"mask_auto_generate_cnt,mask_auto_generate_matting" example:"mask_auto_generate_cnt"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesSamClickMattingParam — 264B 结构（_type 0x10afe40 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	ImgId string@16 tag="json:"imgid" binding:"required" example:"test1""
//	SamStep string@32 tag="json:"sam_step" binding:"required" enums:"sam_mask_with_imgfea" example:"sam_mask_with_imgfea""
//	InitImage string@48 tag="json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg""
//	ImageFormat *string@64 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	PointCoords [][2]float64@72 tag="json:"point_coords" binding:"required""
//	PointLabels []int@96 tag="json:"point_labels" binding:"required""
//	Boxes []float64@120 tag="json:"boxes" binding:"required""
//	OrigImSize [2]int@144 tag="json:"orig_im_size" binding:"required""
//	ClickFinish bool@160 tag="json:"click_finish" example:"true""
//	SafetyChecker *bool@168 tag="json:"safety_checker" default:"true" example:"true""
//	OutputFormat *string@176 tag="json:"output_format" enums:"matting_result,matting_result_contours" example:"matting_result""
//	SafetyCheckScene *string@184 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	MasksIndex *[]int@192 tag="json:"masks_index""
//	SrcS3 *string@200 tag="json:"src_s3"  enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@208 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@216 tag=无
type ImagesSamClickMattingParam struct {
	Model             string       `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	ImgId             string       `json:"imgid" binding:"required" example:"test1"`
	SamStep           string       `json:"sam_step" binding:"required" enums:"sam_mask_with_imgfea" example:"sam_mask_with_imgfea"`
	InitImage         string       `json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaintc29bd5f296e524d5cf83873dc3e0e271.jpg"`
	ImageFormat       *string      `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	PointCoords       [][2]float64 `json:"point_coords" binding:"required"`
	PointLabels       []int        `json:"point_labels" binding:"required"`
	Boxes             []float64    `json:"boxes" binding:"required"`
	OrigImSize        [2]int       `json:"orig_im_size" binding:"required"`
	ClickFinish       bool         `json:"click_finish" example:"true"`
	SafetyChecker     *bool        `json:"safety_checker" default:"true" example:"true"`
	OutputFormat      *string      `json:"output_format" enums:"matting_result,matting_result_contours" example:"matting_result"`
	SafetyCheckScene  *string      `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	MasksIndex        *[]int       `json:"masks_index"`
	SrcS3             *string      `json:"src_s3"  enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string      `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesSimpleDrawParam — 136B 结构（_type 0x1090a40 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5""
//	InitImage *string@16 tag="json:"init_image" example:"https://p0.qhimg.com/t11098f6bcd4fed96b352baa60a.jpg""
//	ImageFormat *string@24 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	InitText *string@32 tag="json:"init_text" minLength:"1" maxLength:"50" example:"鲜花""
//	ApplyType string@40 tag="json:"apply_type" binding:"required" enums:"image,文本" example:"image""
//	SafetyChecker *bool@56 tag="json:"safety_checker" default:"true" example:"true""
//	SafetyCheckScene *string@64 tag="json:"safety_check_scene" enums:"1,2,3" example:"1""
//	SrcS3 *string@72 tag="json:"src_s3" enums:"aimember,zhitu" example:"aimember""
//	SrcS3OriginalName *string@80 tag="json:"src_s3_original_name" example:"enlarge""
//	MMApiBaseParam struct@88 tag=无
type ImagesSimpleDrawParam struct {
	Model             string  `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"`
	InitImage         *string `json:"init_image" example:"https://p0.qhimg.com/t11098f6bcd4fed96b352baa60a.jpg"`
	ImageFormat       *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	InitText          *string `json:"init_text" minLength:"1" maxLength:"50" example:"鲜花"`
	ApplyType         string  `json:"apply_type" binding:"required" enums:"image,文本" example:"image"`
	SafetyChecker     *bool   `json:"safety_checker" default:"true" example:"true"`
	SafetyCheckScene  *string `json:"safety_check_scene" enums:"1,2,3" example:"1"`
	SrcS3             *string `json:"src_s3" enums:"aimember,zhitu" example:"aimember"`
	SrcS3OriginalName *string `json:"src_s3_original_name" example:"enlarge"`
	MMApiBaseParam    MMApiBaseParam
}

// ImagesStyleTransferParam — 120B 结构（_type 0x1074300 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" example:"360CV_C0_V5""
//	Style string@16 tag="json:"style" binding:"required" enums:"default,dopamine_style,RetroAnime_style,chunjie_style,Blindbox_style,american_anime,colorful_tuya,vintage_anime" example:"dopamine""
//	InitImage string@32 tag="json:"init_image" binding:"required" example:"https://p0.ssl.qhimgs1.com/sdr/400__/t0170734a62c15bc020.jpg""
//	ImageFormat *string@48 tag="json:"image_format" enums:"url,base64" default:"url" example:"url""
//	SafetyChecker *bool@56 tag="json:"safety_checker" default:"true" example:"true""
//	Ratio *int@64 tag="json:"ratio" enums:"1,2""
//	MMApiBaseParam struct@72 tag=无
type ImagesStyleTransferParam struct {
	Model          string  `json:"model" binding:"required" example:"360CV_C0_V5"`
	Style          string  `json:"style" binding:"required" enums:"default,dopamine_style,RetroAnime_style,chunjie_style,Blindbox_style,american_anime,colorful_tuya,vintage_anime" example:"dopamine"`
	InitImage      string  `json:"init_image" binding:"required" example:"https://p0.ssl.qhimgs1.com/sdr/400__/t0170734a62c15bc020.jpg"`
	ImageFormat    *string `json:"image_format" enums:"url,base64" default:"url" example:"url"`
	SafetyChecker  *bool   `json:"safety_checker" default:"true" example:"true"`
	Ratio          *int    `json:"ratio" enums:"1,2"`
	MMApiBaseParam MMApiBaseParam
}

// ImagesText2ImgParam — 200B 结构（_type 0x10aa2c0 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Model string@0 tag="json:"model" binding:"required" example:"360CV_S0_V5""
//	Style string@16 tag="json:"style" binding:"required" enums:"papercut,realistic,cartoon,CG,realistic3" example:"realistic""
//	Prompt string@32 tag="json:"prompt" binding:"required" minLength:"1" maxLength:"1000" example:"画一个蓝天白云的图片""
//	NegativePrompt string@48 tag="json:"negative_prompt" example:"""
//	InitImage string@64 tag="json:"init_image" example:"""
//	Width *int@80 tag="json:"width" minimum:"8" maximum:"2048" example:"512""
//	Height *int@88 tag="json:"height" minimum:"8" maximum:"2048" example:"512""
//	Samples *int@96 tag="json:"samples" minimum:"1" maximum:"4" example:"1""
//	NumInferenceSteps *int@104 tag="json:"num_inference_steps" minimum:"20" maximum:"50" example:"25""
//	Seed *int@112 tag="json:"seed" example:"49022""
//	GuidanceScale *float64@120 tag="json:"guidance_scale" minimum:"7.5" maximum:"15" example:"7.5""
//	SafetyChecker *bool@128 tag="json:"safety_checker" example:"false""
//	EnhancePrompt *bool@136 tag="json:"enhance_prompt" example:"false""
//	Strength *float64@144 tag="json:"strength" minimum:"0" maximum:"1" example:"0.8""
//	MMApiBaseParam struct@152 tag=无
type ImagesText2ImgParam struct {
	Model             string   `json:"model" binding:"required" example:"360CV_S0_V5"`
	Style             string   `json:"style" binding:"required" enums:"papercut,realistic,cartoon,CG,realistic3" example:"realistic"`
	Prompt            string   `json:"prompt" binding:"required" minLength:"1" maxLength:"1000" example:"画一个蓝天白云的图片"`
	NegativePrompt    string   `json:"negative_prompt" example:""`
	InitImage         string   `json:"init_image" example:""`
	Width             *int     `json:"width" minimum:"8" maximum:"2048" example:"512"`
	Height            *int     `json:"height" minimum:"8" maximum:"2048" example:"512"`
	Samples           *int     `json:"samples" minimum:"1" maximum:"4" example:"1"`
	NumInferenceSteps *int     `json:"num_inference_steps" minimum:"20" maximum:"50" example:"25"`
	Seed              *int     `json:"seed" example:"49022"`
	GuidanceScale     *float64 `json:"guidance_scale" minimum:"7.5" maximum:"15" example:"7.5"`
	SafetyChecker     *bool    `json:"safety_checker" example:"false"`
	EnhancePrompt     *bool    `json:"enhance_prompt" example:"false"`
	Strength          *float64 `json:"strength" minimum:"0" maximum:"1" example:"0.8"`
	MMApiBaseParam    MMApiBaseParam
}

// OpenaiImagesGenerationsParam — 72B 结构（_type 0x107ee00 字段表 ELF 直读，字段 offset 对齐 8B 界）：
//
//	Prompt string@0 tag="json:"prompt" binding:"required""
//	Model *string@16 tag="json:"model""
//	N *int@24 tag="json:"n""
//	Quality *string@32 tag="json:"quality""
//	ResponseFormat *string@40 tag="json:"response_format""
//	Size *string@48 tag="json:"size""
//	Style *string@56 tag="json:"style""
//	User *string@64 tag="json:"user""
type OpenaiImagesGenerationsParam struct {
	Prompt         string  `json:"prompt" binding:"required"`
	Model          *string `json:"model"`
	N              *int    `json:"n"`
	Quality        *string `json:"quality"`
	ResponseFormat *string `json:"response_format"`
	Size           *string `json:"size"`
	Style          *string `json:"style"`
	User           *string `json:"user"`
}
