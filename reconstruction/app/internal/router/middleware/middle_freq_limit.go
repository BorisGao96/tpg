// Reconstruction of app/internal/router/middleware — middle_freq_limit.go 全族
// （P07-B44 波4：57 函数 R06 落码，asm-first 逐语义恢复。
//
// 范围：25 wrapper（0xe44740/0xe486c0/0xe49200 + 图片风格族 17 + ChangeBg/SimpleDraw + Proxy/Moderations
// 三元组 + AudioSpeech）+ 25 func1 + 2 func1.1（Proxy/Moderations defer 打点）+ 5 check 核心
// （ForImages v1 0xe49ac0 / ForEvaluate 0xe46ea0 / ForAudioSpeech 0xe4ab00 / ForModerations 0xe53860 /
// ForProxies 0xe53320）。已交付面零改动（FreqLimit/checkApikeyLimit/freqLimitFunc/trimMessagesImgBase64
// 留 middleware.go/middleware_handlers.go；checkApikeyLimitForImagesV2/SlidingWindowLimiter 留
// middle_freq_limit_v2.go）。
//
// 族模板（图片闭包族 20 对 func1 逐字节同构，差异=参数型/check 目标/AdsPicture Samples 覆盖块）：
// imagesLimitBody 泛型模板 + imagesBindFailEnvelope/imagesRejectEnvelope 两信封件
// （FUNC-0xe49280 模板报告：ReadAll→回卷①→bind→[fail 信封]→回卷②→samples=1→check→
// 200 放行→信封拒绝）。
//
// 受控披露（asm 直证之外的等价/未决面，逐条落注）：
//  1. body 回卷双分支（assertI2I2 io.WriterTo → nopCloserWriterTo/nopCloser 二态，
//     itab 0x1afb398/0x1afb3c0）以单式 NopCloser(bytes.NewBuffer) 承载——*bytes.Buffer
//     恒实现 WriterTo，运行时恒取 WriterTo 分支（process 族交付先例同形）。
//  2. 三窗口核心（v1 图片/Evaluate/AudioSpeech/Moderations）status 折算的 ELF 常量链
//     （±0x5e4dfc14c2e60000 内部时间换算 + ÷60/÷1e9 魔数对 + 位加浮点技巧
//     0x39b91502c7a00000）为编译器时间表示内部形态；源级以对称 nowNano−ts0 与
//     refill=elapsed·rate/60s（÷60·÷1e9 魔数链源级形）表达——P06 报告未决 1/2
//     置信 B 承继；判定门序/上限 0x2710/减额/回写三段/文案/打点全 asm 直证（置信 A）。
//  3. checkApikeyLimitForImages 第三参 samples==nil 缺省 4（0xe49b2a MOV EDX,0x4
//     实锚；闭包族传参恒 &samples（栈局部 1），nil 缺省值 4 为核心自身语义）。
//  4. Evaluate getPromptTokens 第 4 参：CompletionsEvalParam 无 Functions 字段，
//     4 参取 nil（asm 0xe47a87 区段寄存器为循环残量，唯一类型化取值）。
//  5. GetKeyInfo 错误日志级别：0xad58c0 调用 EBX=2（zap Error 级）——v1 图片/AudioSpeech
//     均 .Error（B42 checkApikeyLimit 同址 EBX=0→.Info 一致性互证；V2 同族位交付为
//     .Info，属已冻结面既有形态，本轮不改）。
//  6. ModerationsParam JSON tag 为编码/json 字段名约定（报告面无 tag 证据，置信 B；
//     偏移表/值类型/空默认块为硬证据）。
//
// ISSUE-P07-010 保持 OPEN：本轮零生产同步机制新增。
//
// §12 注记：本文件不含凭据/内网地址；限流文案/键名/格式串全部 ELF 直读转写。
package middleware

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"strconv"
	"strings"
	"time"
	"unicode/utf8"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/code"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	audio_entity "app/internal/web/service/audio_service/entity"
	"app/internal/web/service/chat_service"
	images_entity "app/internal/web/service/images_service/entity"
	"app/internal/web/service/moderations_service"

	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// ---------------------------------------------------------------------------
// 族公共信封件（FUNC-0xe49280 模板报告 0xe494b2-0xe4976x 段）
// ---------------------------------------------------------------------------

// imagesBindFailEnvelope — 图片族 func1 绑定失败信封（400 + 1001 + codeText[1001]:
// 请检查参数类型和必传参数；Content-Type 直写先于 AbortWithStatusJSON，
// 0xe495b5-0xe49745 段坐标）。
func imagesBindFailEnvelope(c gin_core.Context, err error) {
	log.Error(c, err.Error(), c.Mid())                                                 // 0xe494b2 err.Error + 0xe494d8 Mid（slot27@+0xf0）
	writeJSONContentType(c)                                                            // 0xe495d7 map 直写形态
	c.AbortWithStatusJSON(400, notStreamErrRes(1001, code.Text(1001)+":请检查参数类型和必传参数")) // 0xe49677（0x3e9）+0xe49745
}

// imagesRejectEnvelope — 图片族 func1 超限拒绝信封（httpCode 透传 + errCode 信封；
// 0xe498d2-0xe49a71 段坐标）。
func imagesRejectEnvelope(c gin_core.Context, httpCode, errCode int, reason string) {
	writeJSONContentType(c)                                                                  // 0xe498ea
	c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // 0xe4999f+0xe49a22+0xe49a71
}

// freqLimitReadBody — func1 族公共前段（slot37@+0x140 Request + ReadAll 错误忽略 +
// 回卷①；0xe492c3-0xe4946x 段）。
func freqLimitReadBody(c gin_core.Context) []byte {
	req := c.Request()
	var bodyBytes []byte
	if req.Body != nil { // 0xe492c5 CMP [RAX+0x40],0
		bodyBytes, _ = io.ReadAll(req.Body) // 0xe492fd convI2I + 0xe49311 ReadAll；错误忽略
	}
	req = c.Request()                                   // 0xe49340 二次
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（披露 1 二态 nopCloser；itab 0x1afb398 分支）
	return bodyBytes
}

// freqLimitRewindBody — 绑定后回卷②（0xe49767-0xe49873 段；同披露 1 形态）。
func freqLimitRewindBody(c gin_core.Context, bodyBytes []byte) {
	req := c.Request()
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes))
}

// imagesLimitBody — 图片闭包族 func1 公共骨架（20 对 func1 逐字节同构 384 指令，
// FUNC-0xe49280 模板；泛型参数 T=各端点参数型，check=本 func1 的限流核心目标
// （v1 0xe49ac0 / V2 0xe58580），modelOf 抽取 Model 串与计额指针
// （AdsPicture Samples 覆盖块经 modelOf 承载，其余恒栈局部 1））。
func imagesLimitBody[T any](m *middleware, c gin_core.Context, check func(model string, samples *int) (int, int, string), modelOf func(*T) (string, *int)) {
	bodyBytes := freqLimitReadBody(c)
	reply := new(T)
	if err := c.ShouldBindJSON(reply); err != nil { // slot50 @+0x1a8（0xe494a0）
		imagesBindFailEnvelope(c, err)
		return
	}
	freqLimitRewindBody(c, bodyBytes) // 0xe49771
	model, samples := modelOf(reply)
	httpCode, errCode, reason := check(model, samples) // 0xe498a2 CALL 族
	if httpCode == 200 {                               // 0xe498a7 CMP RAX,0xc8 / JZ
		return
	}
	imagesRejectEnvelope(c, httpCode, errCode, reason)
}

// ---------------------------------------------------------------------------
// 25 wrapper（闭包工厂：型 0xfd86e0 newobject + func1 槽 + m 捕获写屏障；
// 逐字节同构仅 func1 地址不同——各报告 E2 坐标）+ 25 func1 体 + 2 func1.1
// ---------------------------------------------------------------------------

// FreqLimitForEvaluate — FUNC-0xe44740（middle_freq_limit.go:48；26 指令；funcval
// 0xe44753 LEA 0xfd86e0/newobject；F=0xe447c0 @闭包槽；m 捕获写屏障）。
func (m *middleware) FreqLimitForEvaluate() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.freqLimitForEvaluateBody(c) }
}

// freqLimitForEvaluateBody — FUNC-0xe447c0 体（middle_freq_limit.go:49；104 指令；
// 放行判定取 errCode==0（与 FreqLimit 的 httpCode 判定不同位，报告直证）；
// HTTP 200 包裹 OpenaiForEvaluateResponse{Status:"failed"} 信封（0xc8 硬编码
// 0xe4498f；"failed" 6B@0x10f2500 与 B1 Evaluate 端点字段偏移互证））。
func (m *middleware) freqLimitForEvaluateBody(c gin_core.Context) {
	_, errCode, reason := m.checkApikeyLimitForEvaluate(c) // 0xe46ea0（放行判定取 errCode，httpCode 恒 200 信封）
	if errCode == 0 {
		return
	}
	writeJSONContentType(c)
	errRes := openai_model_entity.OpenaiForEvaluateResponse{ // duffzero 88B；型 0x1056140
		Status: "failed",                          // 6B@0x10f2500
		Reason: code.Text(errCode) + ":" + reason, // mapaccess1_fast64（0x2262398）+ concatstring3
	}
	c.AbortWithStatusJSON(200, errRes) // fun[2]@+0x28；EBX=0xc8 硬编码
}

// FreqLimitForOpenaiImagesGenerations — FUNC-0xe486c0（middle_freq_limit.go:379；
// func1 装配 0xe486df LEA [0xe48740]）。
func (m *middleware) FreqLimitForOpenaiImagesGenerations() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.freqLimitForOpenaiImagesGenerationsBody(c) }
}

// freqLimitForOpenaiImagesGenerationsBody — FUNC-0xe48740 体（middle_freq_limit.go:380；
// 511 指令；骨架=imagesLimitBody 差异：①全指针参数型 7 字段 nil 默认值块
// （0xe4896b-0xe48bb8 逐字段 CMP 0→newobject+写屏障）②默认后 Marshal 整体回填 body
// （0xe48bc7 json.Marshal + 0xe48bf5 回卷）③check 第三参透传 reply.N 指针（非栈局部 1））。
func (m *middleware) freqLimitForOpenaiImagesGenerationsBody(c gin_core.Context) {
	_ = freqLimitReadBody(c)                               // 读体+回卷①（回卷②以默认化 Marshal 结果整体替换）
	reply := &images_entity.OpenaiImagesGenerationsParam{} // newobject 0x107ee00
	if err := c.ShouldBindJSON(reply); err != nil {
		imagesBindFailEnvelope(c, err)
		return
	}
	// 默认值块（asm 执行序；仅 nil 指针生效，默认后 body 以 Marshal 结果整体替换）
	if reply.Model == nil { // 0xe48973
		reply.Model = new(string) // 0xe4898e newobject+写屏障
		*reply.Model = "dall-e-3" // 8B@0x10f564f
	}
	if reply.N == nil { // 0xe489c8
		reply.N = new(int) // 0xe489db
		*reply.N = 1
	}
	if reply.Quality == nil { // 0xe48a11
		reply.Quality = new(string)
		*reply.Quality = "standard" // 8B@0x10f5657
	}
	if reply.Size == nil { // 0xe48a68
		reply.Size = new(string)
		*reply.Size = "1024x1024" // 9B@0x10f6935
	}
	if reply.ResponseFormat == nil { // 0xe48abe
		reply.ResponseFormat = new(string)
		*reply.ResponseFormat = "url" // 3B@0x10e98fe
	}
	if reply.Style == nil { // 0xe48b12
		reply.Style = new(string)
		*reply.Style = "vivid" // 5B@0x10eeecc
	}
	if reply.User == nil { // 0xe48b68
		reply.User = new(string)
		*reply.User = "" // 空串
	}
	b, _ := json.Marshal(*reply) // 0xe48bc7 Marshal(0x521c60)；错误忽略（报告未决 2）
	req := c.Request()
	req.Body = io.NopCloser(bytes.NewBuffer(b))                                        // 0xe48bf5 默认参数回写 body
	httpCode, errCode, reason := m.checkApikeyLimitForImages(c, *reply.Model, reply.N) // 0xe48d38（Model 串+N 指针）
	if httpCode == 200 {                                                               // 0xe48d40 CMP 0xc8
		return
	}
	imagesRejectEnvelope(c, httpCode, errCode, reason)
}

// FreqLimitForImages — FUNC-0xe49200（middle_freq_limit.go:445；func1 装配
// 0xe4921f LEA [0xe49280]；模板首例）。
func (m *middleware) FreqLimitForImages() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.freqLimitForImagesBody(c) }
}

// freqLimitForImagesBody — FUNC-0xe49280 体（middle_freq_limit.go:446；379 指令；
// 图片通用端点（text2img）；check 目标=checkApikeyLimitForImages v1（0xe498a2）；
// samples 恒栈局部 1（0xe4c1cb 同族实锚））。
func (m *middleware) freqLimitForImagesBody(c gin_core.Context) {
	imagesLimitBody(m, c,
		func(model string, samples *int) (int, int, string) {
			return m.checkApikeyLimitForImages(c, model, samples)
		},
		func(p *images_entity.ImagesText2ImgParam) (string, *int) {
			samples := 1 // MOV qword [RSP+0x60],0x1（族常量）
			return p.Model, &samples
		})
}

// FreqLimitForImagesStyleTransfer — FUNC-0xe4bb40（middle_freq_limit.go:647）。
func (m *middleware) FreqLimitForImagesStyleTransfer() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesStyleTransferParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe4c200 前栈局部（0xe4c1cb 区段）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesDoodle — FUNC-0xe4c420（middle_freq_limit.go:684）。
func (m *middleware) FreqLimitForImagesDoodle() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesDoodleParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe4cae0
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesPanoramaGen — FUNC-0xe4cd00（middle_freq_limit.go:721）。
func (m *middleware) FreqLimitForImagesPanoramaGen() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesPanoramaGenParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe4d3c0
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesBoxTextGen — FUNC-0xe4d5e0（middle_freq_limit.go:758）。
func (m *middleware) FreqLimitForImagesBoxTextGen() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesBoxTextGenParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe4dca0
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesDocument — FUNC-0xe4dec0（middle_freq_limit.go:795）。
func (m *middleware) FreqLimitForImagesDocument() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesDocumentParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe4e580
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesIDPicture — FUNC-0xe4e7a0（middle_freq_limit.go:832）。
func (m *middleware) FreqLimitForImagesIDPicture() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesIDPictureParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe4ee60
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesAdsPicture — FUNC-0xe4f080（middle_freq_limit.go:869；族内唯一
// Samples 覆盖块（389 指令=384+5，0xe4f714-0xe4f728：MOV R9,[RDX+0x28]/TEST/JZ/
// 解引用回存））。
func (m *middleware) FreqLimitForImagesAdsPicture() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesAdsPictureParam) (string, *int) {
				samples := 1          // 0xe4f70b MOV qword [RSP+0x60],0x1（默认 1）
				if p.Samples != nil { // 0xe4f714 TEST R9 / JZ
					samples = *p.Samples // 0xe4f728 覆盖
				}
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesSR — FUNC-0xe4f980（middle_freq_limit.go:909）。
func (m *middleware) FreqLimitForImagesSR() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesSRParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe50040
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesInPaint — FUNC-0xe50260（middle_freq_limit.go:946）。
func (m *middleware) FreqLimitForImagesInPaint() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesInPaintParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe50920
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesInfer — FUNC-0xe50b40（middle_freq_limit.go:983）。
func (m *middleware) FreqLimitForImagesInfer() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesInferParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe51200
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesExtractImageFeature — FUNC-0xe51420（middle_freq_limit.go:1020）。
func (m *middleware) FreqLimitForImagesExtractImageFeature() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesExtractImageFeatureParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe51ae0（rel32 -0x8025 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesSamClickMatting — FUNC-0xe51d00（middle_freq_limit.go:1057）。
func (m *middleware) FreqLimitForImagesSamClickMatting() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesSamClickMattingParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe523c0（rel32 -0x8905 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesSamAutoMask — FUNC-0xe525e0（middle_freq_limit.go:1094）。
func (m *middleware) FreqLimitForImagesSamAutoMask() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesSamAutoMaskParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe52ca0（rel32 -0x91e5 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesChangeBg — FUNC-0xe544e0（middle_freq_limit.go:1263）；
// V2 族（Lua 滑动窗）：check 目标=checkApikeyLimitForImagesV2（CALL 0xe58580
// @0xe54ba0，rel32 +0x39db 自证；第三参 &samples 常量 1——V2 体内 R8 零读取在案）。
func (m *middleware) FreqLimitForImagesChangeBg() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImagesV2(c, model, samples)
			},
			func(p *images_entity.ImagesChangeBgParam) (string, *int) {
				samples := 1 // 0xe54b9b LEA R8,[RSP+0x60]
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesColor — FUNC-0xe54dc0（middle_freq_limit.go:1300）。
func (m *middleware) FreqLimitForImagesColor() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesColorParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe55480（rel32 -0xb9c5 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesOcr — FUNC-0xe556a0（middle_freq_limit.go:1337）。
func (m *middleware) FreqLimitForImagesOcr() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesOcrParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe55d60（rel32 -0xc2a5 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesAutoRmWatermark — FUNC-0xe55f80（middle_freq_limit.go:1374）。
func (m *middleware) FreqLimitForImagesAutoRmWatermark() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesAutoRmWatermarkParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe56640（rel32 -0xcb85 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesOcrTable — FUNC-0xe56860（middle_freq_limit.go:1411）。
func (m *middleware) FreqLimitForImagesOcrTable() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImages(c, model, samples)
			},
			func(p *images_entity.ImagesOcrTableParam) (string, *int) {
				samples := 1 // CALL 0xe49ac0 @0xe56f20（rel32 -0xd465 自证）
				return p.Model, &samples
			})
	}
}

// FreqLimitForImagesSimpleDraw — FUNC-0xe57140（middle_freq_limit.go:1448）；
// V2 族：CALL 0xe58580 @0xe57800（rel32 +0x0d7b 自证，0xe577fb LEA R8,[RSP+0x60]）。
func (m *middleware) FreqLimitForImagesSimpleDraw() gin_core.HandlerFunc {
	return func(c gin_core.Context) {
		imagesLimitBody(m, c,
			func(model string, samples *int) (int, int, string) {
				return m.checkApikeyLimitForImagesV2(c, model, samples)
			},
			func(p *images_entity.ImagesSimpleDrawParam) (string, *int) {
				samples := 1 // 0xe577fb LEA R8,[RSP+0x60]
				return p.Model, &samples
			})
	}
}

// FreqLimitForProxy — FUNC-0xe52ec0（middle_freq_limit.go:1131；func1 0xe52f40）。
func (m *middleware) FreqLimitForProxy() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.freqLimitForProxyBody(c) }
}

// freqLimitForProxyBody — FUNC-0xe52f40 体（middle_freq_limit.go:1132；129 指令；
// 无 body/bind，open-coded defer 延时打点（func1.1）+ checkApikeyLimitForProxies）。
func (m *middleware) freqLimitForProxyBody(c gin_core.Context) {
	t := time.Now() // 0xe52f82 CALL 0x4d8300
	defer func() {  // func1.1=FUNC-0xe53220（捕获 t 3 词）
		prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60@0xe532ec；寄存器布局
			// RBX=d/RCX,RDI="FreqLimit"/RSI,R8="moderations_api"/R9,R10=Method 空——B42
			// LatencyRecord 形态（Time/Api/Module/Method 槽位逐寄存器对应）。
			Time:   time.Since(t),     // 0xe53261 Now + 0xe53275 Sub
			Api:    "FreqLimit",       // 9B@0x10f693e
			Module: "moderations_api", // 15B@0x10fce10（Proxy 路打 moderations 标签=源码级复用痕迹，asm 坐标实证）
		})
	}()
	if httpCode, errCode, reason := m.checkApikeyLimitForProxies(c); httpCode != 200 { // 0xe52fea CALL；0xe52fef CMP 0xc8
		writeJSONContentType(c)                                                                  // 0xe53017
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason)) // 0xe530e7+0xe53161+0xe531b0
	}
}

// freqLimitForProxyDeferLog — FUNC-0xe53220 体（middle_freq_limit.go:1134；43 指令）。
// 源级形态经上行 defer 闭包承载（t 捕获 3 词 [ctx+8..0x18]；prom 全局 @0x22623b0）。

// FreqLimitForModerations — FUNC-0xe53400（middle_freq_limit.go:1167；func1 0xe53480）。
func (m *middleware) FreqLimitForModerations() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.freqLimitForModerationsBody(c) }
}

// freqLimitForModerationsBody — FUNC-0xe53480 体（middle_freq_limit.go:1168；129 指令；
// 与 Proxy func1 逐字节同构差异仅核心目标（CALL 0xe53860 @0xe5352a）——本链即
// moderations，"moderations_api" 标签合法（func1.1 报告未决 1）。
func (m *middleware) freqLimitForModerationsBody(c gin_core.Context) {
	t := time.Now() // 同 e52f40
	defer func() {  // func1.1=FUNC-0xe53760
		prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60；0xe537da/0xe537ef 标签
			Time:   time.Since(t),
			Api:    "FreqLimit",       // 9B@0x10f693e
			Module: "moderations_api", // 15B@0x10fce10
		})
	}()
	if httpCode, errCode, reason := m.checkApikeyLimitForModerations(c); httpCode != 200 { // 0xe5352a
		writeJSONContentType(c)
		c.AbortWithStatusJSON(httpCode, notStreamErrRes(errCode, code.Text(errCode)+":"+reason))
	}
}

// freqLimitForModerationsDeferLog — FUNC-0xe53760 体（middle_freq_limit.go:1170；43 指令）。
// 源级形态经上行 defer 闭包承载（同 e53220 形）。

// FreqLimitForAudioSpeech — FUNC-0xe57a20（middle_freq_limit.go:1485；func1 0xe57aa0）。
func (m *middleware) FreqLimitForAudioSpeech() gin_core.HandlerFunc {
	return func(c gin_core.Context) { m.freqLimitForAudioSpeechBody(c) }
}

// freqLimitForAudioSpeechBody — FUNC-0xe57aa0 体（middle_freq_limit.go:1486；381 指令；
// 骨架=imagesLimitBody 差异：AudioSpeechParam 双串传参（Model@0x0/Input@0x10 值串，
// 0xe5809f-0xe580ae 逐寄存器），无默认值块/Marshal 回填（asm 缺省核对））。
func (m *middleware) freqLimitForAudioSpeechBody(c gin_core.Context) {
	bodyBytes := freqLimitReadBody(c)
	reply := &audio_entity.AudioSpeechParam{} // newobject 0x1088f80
	if err := c.ShouldBindJSON(reply); err != nil {
		imagesBindFailEnvelope(c, err)
		return
	}
	freqLimitRewindBody(c, bodyBytes)                                                          // 0xe5807x 段
	httpCode, errCode, reason := m.checkApikeyLimitForAudioSpeech(c, reply.Model, reply.Input) // 0xe580c6
	if httpCode == 200 {
		return
	}
	imagesRejectEnvelope(c, httpCode, errCode, reason)
}

// ---------------------------------------------------------------------------
// check 核心 5 件
// ---------------------------------------------------------------------------

// qpsAdmGetKeyInfoErr — GetKeyInfo 错误打点静态记录（rodata 0x1b01828 64B ELF 直读：
// Times 1.0/Api "admManageApi"/Module "GetKeyInfo"/Method "err"/Code 0；v1 图片与
// AudioSpeech 错误块共用同一静态记录——0xe49c54/0xe4ad17 两 CALL 0xcf9940 同源）。
var qpsAdmGetKeyInfoErr = prometheus.QPSRecord{Times: 1.0, Api: "admManageApi", Module: "GetKeyInfo", Method: "err"}

// checkApikeyLimitForImages — FUNC-0xe49ac0 体（middle_freq_limit.go:481；689 指令；
// 图片限流 v1：自管理 status 缓存（model_admQid_status 三段）+ SetNX flag 仅记日志不短路
// （asm 双路径汇合 0xe49fd6 实证，与 ForEvaluate 的 SetNX 拒绝策略对照）；
// 反编译 FAILED（报告登记），全语义出自 asm 清单逐行读。
func (m *middleware) checkApikeyLimitForImages(c gin_core.Context, model string, samples *int) (int, int, string) {
	apiKey := intid.ApiKeyString(c) // 0xe49b13
	sampleCount := 4                // 0xe49b2a MOV EDX,0x4（第三参 nil 缺省——披露 3）
	if samples != nil {             // 0xe49b20 TEST RCX,RCX
		sampleCount = *samples // 0xe49b25
	}
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]（0xe49b88 区段）
	if err != nil {
		// 错误不中止：错误块尾直落主路径（全函数唯一返回点 3 个=200/429/429，asm 实证）
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr) // 0xe49c54 CALL 0xcf9940（静态记录）
		b, _ := json.Marshal(keyInfo)                       // 0xe49c6d convT + 0xe49c77 Marshal
		log.NewLogger(c).Error("admManageApi GetKeyInfo response", string(b), "model", model,
			"err", err, "errCode", errCode) // 0xad58c0 EBX=2 八变参（0xe49dfd；披露 5）
	}
	admQid := strconv.FormatInt(int64(intid.AdmQidInt(c)), 10) // 0xe49e2c/0xe49e36
	flagKey := model + "_" + admQid + "_flag"                  // concatstring4（"_"1B@0x1af0ef8/"_flag"5B@0x10eeec7）
	if ok, _ := m.cache.SetNX(flagKey, "|", 5000000); !ok {    // fun[13]@+0x80（0xe49ebd）；值 1B "|"@0x1aedeb8；TTL 0x4c4b40
		// SetNX 命中（键已存在）仅记日志不短路——0xe49ec2 JNZ 与 Info 块尾 0xe49fd6 汇合实证
		logger := log.NewLogger(c)                 // 0xe49ec8
		imgType := images_entity.GetImageType(c)   // 0xd45a00@0xe49ef5
		flagKey2 := model + "_" + admQid + "_flag" // concatstring4 二次装配（0xe49f83）
		logger.Info(imgType, flagKey2)             // 0xad58c0 EBX=0 两变参
	}
	now := time.Now()                                   // 0xe49fd6
	nowNano := now.Unix()*1e9 + int64(now.Nanosecond()) // wall/mono 分支 0xe49ffb-0xe4a032（披露 2 对称形）
	statusKey := model + "_" + admQid + "_status"       // concatstring4（"_status"7B@0x10f3cd5）
	v, _ := m.cache.Get(statusKey)                      // fun[6]@+0x48（0xe4a0ae）；err 返回未测（asm 实证）
	rpm0, img0, ts0 := int64(0), int64(0), int64(0)
	adjRpm, adjImg := int64(10000), int64(10000) // 0xe4a0b6/0xe4a0c6 R10D/ESI=0x2710（miss 缺省双上限）
	if len(v) != 0 {                             // 0xe4a0b1 TEST RBX,RBX（Get 返回串长，非 err）+JNZ（v2 修正门控）
		parts := strings.Split(v, "_")                 // 0xe4a0e6 genSplit（len≤1/2 → panicIndex 0xe4aa9e/0xe4aa91 防御）
		rpm0, _ = strconv.ParseInt(parts[0], 10, 64)   // 0xe4a118
		img0, _ = strconv.ParseInt(parts[1], 10, 64)   // 0xe4a151
		ts0, _ = strconv.ParseInt(parts[2], 10, 64)    // 0xe4a18c
		elapsed := nowNano - ts0                       // 0xe4a199 SUB（披露 2）
		refill := elapsed * 10000 / int64(time.Minute) // 0xe4a19c ×0x2710 + ÷60/÷1e9 魔数对（÷60e9/分窗源级形）
		adjRpm = rpm0 + refill                         // 0xe4a1fe
		adjImg = img0 + refill                         // 0xe4a20a
		if adjRpm > 10000 {                            // 0xe4a21a CMP/0xe4a227 CMOVL——min(…,0x2710)
			adjRpm = 10000
		}
		if adjImg > 10000 { // 0xe4a22b/0xe4a237 CMOVL
			adjImg = 10000
		}
	}
	switch { // 判定门序（0xe4a26b/0xe4a280/0xe4a289 逐坐标）
	case adjRpm <= 0: // 0xe4a26b TEST R10/R10 JLE → 0xe4a73d 次数路径
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 0xe4a746 区段
			Times:  1.0,                                    // 0x1af0e78
			Api:    "checkApikeyLimitForImages",            // 25B@0x1109c61
			Module: "ReqLimit" + intid.ApiKeyNameString(c), // concat2("ReqLimit"8B@0x10f5667, ApiKeyNameString)
			Method: "hit",                                  // 3B@0x10e9952
		})
		logger := log.NewLogger(c)               // 0xe4a849
		imgType := images_entity.GetImageType(c) // 0xd45a00@0xe4a866
		logger.Info(imgType, fmt.Sprintf(        // Sprintf 132B@0x113a3bb 七参（0xe4a9af）
			" images hit minute req limit reqCountLeft:%d,imageCountLeft:%d,lastTimeLeft:%d,timeDiff:%d,imagesPerMin:%d,reqCount:%d,imageCount:%d",
			rpm0, img0, ts0, elapsedForLog(nowNano, ts0), 10000, adjRpm, adjImg))
		return 429, 1005, "api-key请求次数超出分钟限制" // (0x1ad,0x3ed,37B@0x111b260)（0xe4aa65）
	case adjImg >= int64(sampleCount): // 0xe4a280 CMP RSI,RDX（RDX=sampleCount）/JGE → 放行（0xe4a5dd）
		newStatus := strconv.FormatInt(adjRpm-1, 10) + "_" + // 0xe4a5dd DEC R10 + FormatInt
			strconv.FormatInt(adjImg-int64(sampleCount), 10) + "_" + // 0xe4a5fb SUB sampleCount + FormatInt
			strconv.FormatInt(nowNano, 10) // 0xe4a62b [0xc0] 时间段（披露 2）
		m.cache.Set(statusKey, newStatus, 60*time.Second) // fun[12]@+0x78（0xe4a6ff/0xe4a709 TTL 0xdf8475800）
		return 200, 0, ""                                 // 0xe4a728
	default: // 图片额度路径（0xe4a289 复检 R10 后落 0xe4a292 块）
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 0xe4a292 区段
			Times:  1.0,                                    // 0x1af0e78
			Api:    "checkApikeyLimitForImages",            // 25B@0x1109c61
			Module: "ImgLimit" + intid.ApiKeyNameString(c), // concat2("ImgLimit"8B@0x10f566f, ApiKeyNameString)
			Method: "hit",                                  // 3B@0x10e9952
		})
		logger := log.NewLogger(c)               // 0xe4a39a
		imgType := images_entity.GetImageType(c) // 0xd45a00@0xe4a3b7
		logger.Info(imgType, fmt.Sprintf(
			" images hit minute req limit reqCountLeft:%d,imageCountLeft:%d,lastTimeLeft:%d,timeDiff:%d,imagesPerMin:%d,reqCount:%d,imageCount:%d",
			rpm0, img0, ts0, elapsedForLog(nowNano, ts0), 10000, adjRpm, adjImg))
		return 429, 1005, "api-key请求图片数超出分钟限制" // (0x1ad,0x3ed,40B@0x111f74f)（0xe4a5be）
	}
}

// elapsedForLog — Sprintf 第 4 参 timeDiff（asm [0xf8]=elapsed−0x5e4dfc14c2e60000
// 常量链，披露 2 内部表示形态；日志字段直证承载）。
func elapsedForLog(nowNano, ts0 int64) int64 {
	return nowNano - ts0 - 0x5e4dfc14c2e60000
}

// checkApikeyLimitForEvaluate — FUNC-0xe46ea0 体（middle_freq_limit.go:283；1117 指令；
// 评估路径限流核心；反编译 FAILED（报告登记），语义全部出自 asm 逐行读（报告 v4 全闭环）。
// SetNX 拒绝策略=键已存在即 429（与 v1 图片的 SetNX 仅记日志对照）。
func (m *middleware) checkApikeyLimitForEvaluate(c gin_core.Context) (int, int, string) {
	req := c.Request() // fun[37]@+0x140（0xe46ee0/0xe46f08 两次）
	var body []byte
	if req.Body != nil {
		body, _ = io.ReadAll(req.Body) // 0xe46f1a-0xe46f2e；错误忽略
	}
	req.Body = io.NopCloser(bytes.NewBuffer(body)) // 0xe46fbe 回卷①（披露 1）
	ep := &chat_service.CompletionsEvalParam{}     // 5 字段 @0x10564c0
	if err := c.ShouldBindJSON(ep); err != nil {   // fun[50]@+0x1a8（0xe470c2；型 0xf157a0）
		log.Error(c, err.Error(), c.Mid()) // 0xe470d4/0xe470fd/0xe471c7
		return 400, 1001, "请检查参数类型和必传参数"   // (0x190,0x3e9,0x24@0x11199dc)（0xe471cc）
	}
	req.Body = io.NopCloser(bytes.NewBuffer(body))                // 0xe4720c 回卷②（原始体重回）
	ep.Model = "360gpt-pro"                                       // 0xe47318 MOV qword [RBX+8],0xa + 0xe4733c（10B@0x10f7c50）
	b2, _ := json.Marshal(ep)                                     // 0xe47346 区段
	req.Body = io.NopCloser(bytes.NewBuffer(b2))                  // 模型强制后规范化回写
	c.Set("model", ep.Model)                                      // fun[43]@+0x170（0xe474eb）
	apiKey := intid.ApiKeyString(c)                               // 0xe47500
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // fun[0]（0xe47533-0xe47560）
	if err != nil {
		return 500, errCode, code.Text(errCode) // 0xe47606-0xe47641
	}
	rpm, tpm := 100, 120000                     // 0xe475fa ECX=0x64 / 0xe475ff EBX=0x1d4c0
	for _, rl := range keyInfo.Data.RateLimit { // 0xe47649-0xe47715 步长 0x20 memequal；命中即出（0xe47679/JNZ 回环+命中直落）
		if rl.Model == ep.Model {
			rpm, tpm = rl.Rpm, rl.Tpm
			break
		}
	}
	admQid := strconv.FormatInt(int64(intid.AdmQidInt(c)), 10)           // 0xe4772a/0xe47734
	roleMap := map[string]string{"USER": "user", "BOT": "system"}        // mapassign 0xe477ca（"USER"4B@0x10ea54f→"user"4B@0x10ea553）/0xe47812（"BOT"3B@0x10e994c→"system"6B@0x10f2512）
	dialogue := make([]openai_model_entity.Message, 0, len(ep.Dialogue)) // 0x70B Message（0x1068120）
	for _, msg := range ep.Dialogue {                                    // 0xe47865-0xe47a45 growslice+wbMove
		msg.Role = roleMap[msg.Role] // mapaccess1_faststr 0xe47960
		dialogue = append(dialogue, msg)
	}
	promptTokens := m.getPromptTokens(c, ep.Model, dialogue, nil) // 0xe47a87 → 0xe64460（披露 4）
	budget := 0
	if strings.HasPrefix(ep.Model, "360GPT") || strings.Contains(ep.Model, "360gpt") { // 0xe47a9c-0xe47b40（同族）
		budget = 1024 // 0x400
	} else if len(ep.Model) >= 3 && strings.HasPrefix(ep.Model, "gpt") { // len<3 短路
		budget = 4000
	}
	if ep.MaxTokens != nil { // 0xe47b42-0xe47b4e（@0x30）
		budget = *ep.MaxTokens
	}
	needed := int64(promptTokens + budget)                                     // 0xe47c22-0xe47c36
	logger := log.NewLogger(c)                                                 // 0xe47b66
	flagKey := ep.Model + "_" + admQid + "_flag"                               // concatstring4 0xe47bb9
	logger.Info(fmt.Sprintf("freq limit check start key:%s", flagKey))         // Sprintf（29B@0x110f5e4）+ zap 0xe47c6b
	if ok, setnxErr := m.cache.SetNX(flagKey, "|", 5000000); setnxErr != nil { // fun[13]@itab+0x80（0xe47cba-0xe47cf0）；值 1B "|"@0x1aedeb8；TTL 0x4c4b40
		log.Error(c, setnxErr.Error(), c.Mid()) // 0xe4858d err.Error + 0xe48631 log.Error（[2]interface{}）
		return 500, 1003, code.Text(1003)       // 0xe48644 codeText 键 0x3eb；0xe48655 返回 (0x1f4,0x3eb)
	} else if !ok {
		logger.Info("hit minute req limit")   // 20B@0x11034e4（0xe484dd-0xe48569）
		return 429, 1005, "api-key请求次数超出分钟限制" // 0xe4856e-0xe4857f（37B@0x111b260）
	}
	nowNano := nowUnixNano()                                  // 分钟取整基準（0xe47d08-0xe47d93 BT/SAR 链——本核心取整到分钟窗）
	sv, _ := m.cache.Get(ep.Model + "_" + admQid + "_status") // Get fun[6]@+0x48 0xe47de3；"_status"7B@0x10f3cd5；err 未测
	rpm0, tpm0, ts0 := int64(0), int64(0), int64(0)
	adjRpm, adjTpm := int64(rpm), int64(tpm) // miss 路径（0xe47deb-0xe47e00 取预存配置槽→JMP 0xe47fa0 汇合，唯一入汇合跳转）
	if len(sv) != 0 {                        // 0xe47de6 TEST RBX,RBX（返回串长，非 err）+JNZ（R2 补守卫/R3 拆路径）
		parts := strings.Split(sv, "_")                       // 0xe47e20 genSplit（len≤1/2/3 → panicIndex 0xe48685/0xe48675/0xe48668 防御）
		rpm0, _ = strconv.ParseInt(parts[0], 10, 64)          // 0xe47e52
		tpm0, _ = strconv.ParseInt(parts[1], 10, 64)          // 0xe47e8c
		ts0, _ = strconv.ParseInt(parts[2], 10, 64)           // 0xe47ecc
		elapsed := nowNano - ts0                              // 0xe47ed1 SUB（仅命中路径）
		adjRpm = rpm0 + int64(rpm)*elapsed/int64(time.Minute) // 0xe47ee9-0xe47f9c ÷60e9 魔数除法+CMOVG 取 min（披露 2）
		adjTpm = tpm0 + int64(tpm)*elapsed/int64(time.Minute)
		if adjRpm > int64(rpm) { // 0xe47f92 CMOVG
			adjRpm = int64(rpm)
		}
		if adjTpm > int64(tpm) { // 0xe47f99 CMOVG
			adjTpm = int64(tpm)
		}
	}
	logger.Info(fmt.Sprintf("token use data %d,prompt_token:%d,max_token:%d,token_count:%d,req_count:%d",
		needed, promptTokens, budget, adjTpm, adjRpm)) // 74B@0x11360fb 五参 convT64（0xe480c8）
	if adjRpm <= 0 { // 0xe48125-0xe48130 读 [0xf8] RPM 槽 TEST/JLE（v4 槽位追认）
		logger.Info(fmt.Sprintf("hit minute req limit req_count:%d", adjRpm)) // 33B@0x11153fe（0xe483fc-0xe484b9）
		return 429, 1005, "api-key请求次数超出分钟限制"                                 // 0xe484be-0xe484cf
	}
	if adjTpm < needed { // 0xe48136-0xe48149 读 [0xe0] TPM 槽 vs [0x158] needed；JGE 放行
		if adjRpm <= 0 { // 0xe4814f TEST RAX 复用 RPM 槽
			logger.Info(fmt.Sprintf("hit minute req limit req_count:%d", adjRpm))
			return 429, 1005, "api-key请求次数超出分钟限制"
		}
		logger.Info(fmt.Sprintf("hit minute token limit prompt_token:%d,max_token:%d,token_count:%d",
			promptTokens, budget, adjTpm)) // 66B@0x113385d（token_count 实参 [0xe0]=adjTpm 0xe481dc）
		return 429, 1005, "api-key请求token数超出分钟限制" // 0xe4827c-0xe4828d（39B@0x111e218）
	}
	newStatus := strconv.FormatInt(adjRpm-1, 10) + "_" + // 0xe4829b DEC RAX + FormatInt（0xe482a3）
		strconv.FormatInt(adjTpm-needed, 10) + "_" + // 0xe482b8 SUB needed + FormatInt（0xe482d3）
		strconv.FormatInt(nowNano, 10) // 0xe482e8 [0xc0] 时间段
	m.cache.Set(ep.Model+"_"+admQid+"_status", newStatus, 60*time.Second) // fun[12]@itab+0x78 0xe483be；TTL 0xdf8475800（0xe483c8）
	return 200, 0, ""                                                     // 0xe483e7-0xe483fb
}

// nowUnixNano — 时间取整基準（0xe47d08-0xe47d93 BT RAX,0x3f/wall-mono 分支 + 0xdd7b17f80
// 纪元修正 + sec·1e9+nsec 装配；三窗口核心共用形态，披露 2 对称源级形）。
func nowUnixNano() int64 {
	now := time.Now()
	return now.Unix()*1e9 + int64(now.Nanosecond())
}

// checkApikeyLimitForAudioSpeech — FUNC-0xe4ab00 体（middle_freq_limit.go:562；692 指令；
// 语音合成限流核心：GetKeyInfo 错误不中止（错误块尾直落主路径，全函数仅 3 返回点 200/429/429）
// + countrunes 计额 + GetImageType 复用痕迹（音频核心引用 images_service，伪代码+符号互证）。
func (m *middleware) checkApikeyLimitForAudioSpeech(c gin_core.Context, model, input string) (int, int, string) {
	apiKey := intid.ApiKeyString(c)                               // 0xe4ab6x 区段
	promptTokens := utf8.RuneCountInString(input)                 // runtime.countrunes（0xe4acxx）
	c.Set("prompt_tokens", promptTokens)                          // slot43 @+0x170（0xe4ab9f）
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey) // itab fun[0]@+0x18（0xe4abfb）
	rpm, tpm := 1000, 12000000                                    // 0xe4aedc EAX=0x3e8 / 0xe4aee1 ECX=0xb71b00（默认双阈值）
	if err != nil {
		// ★ 错误不中止（与 Moderations 中止策略对照）：打点+Marshal+zap 后落主路径
		prometheus.Wrapper.QpsCountLog(qpsAdmGetKeyInfoErr) // 0xe4acd7/0xe4ad17（静态记录同 v1）
		b, _ := json.Marshal(keyInfo)                       // Marshal（KeyInfoResponse 型 0x1af1990 邻区）
		log.NewLogger(c).Error("admManageApi GetKeyInfo response", string(b), "model", model,
			"err", err, "errCode", errCode) // 0xad58c0 EBX=2 八变参（0xe4aebd；披露 5）
	} else {
		for _, rl := range keyInfo.Data.RateLimit { // 0xe4ba48 ADD RDX,0x20；memequal 0x407780@0xe4ba94；出口 0xe4bad7/0xe4bae6（break）
			if rl.Model == model {
				rpm, tpm = rl.Rpm, rl.Tpm
				break
			}
		}
	}
	admQid := strconv.FormatInt(int64(intid.AdmQidInt(c)), 10) // 0xe4af0b 区段 FormatInt
	nowNano := nowUnixNano()                                   // 0xe4af6e IMUL 1e9 区段
	statusKey := model + "_" + admQid + "_status"              // concatstring4（"_status"7B@0x10f3cd5）
	v, _ := m.cache.Get(statusKey)                             // fun[6]@+0x48（0xe4b000）
	rpm0, tpm0, ts0 := int64(0), int64(0), int64(0)
	adjRpm, adjTpm := int64(rpm), int64(tpm) // miss（0xe4b008-0xe4b027 清零取配置→JMP 0xe4b1bb 汇合）
	if len(v) != 0 {                         // ★ 空串守卫 0xe4b003 TEST RBX,RBX+0xe4b006 JNZ
		parts := strings.Split(v, "_")                        // 0xe4b042 genSplit（panicIndex JBE 0xe4ba3e 防御）
		rpm0, _ = strconv.ParseInt(parts[0], 10, 64)          // 0xe4b074
		tpm0, _ = strconv.ParseInt(parts[1], 10, 64)          // 0xe4b0ad
		ts0, _ = strconv.ParseInt(parts[2], 10, 64)           // 0xe4b0ec
		elapsed := nowNano - ts0                              // 0xe4b120 区段 SUB+浮点折算（披露 2）
		adjRpm = rpm0 + int64(rpm)*elapsed/int64(time.Minute) // ÷60/÷60 双魔数（0xe4b14d/0xe4b18b；M=-0x7777.. SAR5=÷60）
		adjTpm = tpm0 + int64(tpm)*elapsed/int64(time.Minute)
		if adjRpm > int64(rpm) { // 0xe4b1a7 CMP/0xe4b1ad CMOVG
			adjRpm = int64(rpm)
		}
		if adjTpm > int64(tpm) { // 0xe4b1b1/0xe4b1b7 CMOVG
			adjTpm = int64(tpm)
		}
	}
	if adjRpm > 0 { // 0xe4b1eb TEST RSI/0xe4b1ee JLE → 0xe4b6c7 次数路径
		if int64(promptTokens) <= adjTpm { // 0xe4b1f4 RDX=[0xd0]（promptTokens）/0xe4b200 CMP R9/0xe4b203 JLE → 0xe4b564 放行
			newStatus := strconv.FormatInt(adjRpm-1, 10) + "_" + strconv.FormatInt(adjTpm-int64(promptTokens), 10) + "_" +
				strconv.FormatInt(nowNano, 10) // FormatInt×3 + concatstring5（0xe4b5xx 区段）
			m.cache.Set(statusKey, newStatus, 60*time.Second) // TTL 0xdf8475800（0xe4b693）
			return 200, 0, ""
		}
		if adjRpm > 0 { // 内层复检 0xe4b209 TEST/0xe4b20c JLE
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 0xe4b212-0xe4b305
				Times:  1.0,                                      // 0x1af0e78
				Api:    "checkApikeyLimitForAudio",               // 24B@0x1108864（ELF 直读）
				Module: "TokenLimit" + intid.ApiKeyNameString(c), // concat2("TokenLimit"10B@0x10f7c64, ApiKeyNameString)
				Method: "hit",                                    // 3B@0x10e9952
			})
			logger := log.NewLogger(c)               // 0xe4b31x 区段
			imgType := images_entity.GetImageType(c) // ★ 复用痕迹（0xd45a00）
			logger.Info(imgType, fmt.Sprintf(
				" audio hit minute token limit reqCountLeft:%d,tokenCountLeft:%d,lastTimeLeft:%d,timeDiff:%d,tokensPerMin:%d,reqCount:%d,tokenCount:%d", // 133B@0x113a650 七参
				rpm0, tpm0, ts0, elapsedForLog(nowNano, ts0), tpm, adjRpm, adjTpm)) // 0xe4b474/0xe4b490
			return 429, 1005, "api-key请求token数超出分钟限制" // 39B@0x111e218（0xe4b54a）
		}
	}
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // 0xe4b6c7-0xe4b7ba
		Times:  1.0,
		Api:    "checkApikeyLimitForAudio",
		Module: "ReqLimit" + intid.ApiKeyNameString(c), // concat2("ReqLimit"8B@0x10f5667, ApiKeyNameString)
		Method: "hit",
	})
	logger := log.NewLogger(c)
	imgType := images_entity.GetImageType(c)
	logger.Info(imgType, fmt.Sprintf(
		" audio hit minute req limit reqCountLeft:%d,tokenCountLeft:%d,lastTimeLeft:%d,timeDiff:%d,requestsPerMin:%d,reqCount:%d,tokenCount:%d", // 133B@0x113a5cb 七参（0xe4b934/0xe4b950）
		rpm0, tpm0, ts0, elapsedForLog(nowNano, ts0), rpm, adjRpm, adjTpm))
	return 429, 1005, "api-key请求次数超出分钟限制" // 37B@0x111b260（0xe4ba0a）
}

// checkApikeyLimitForModerations — FUNC-0xe53860 体（middle_freq_limit.go:1192；596 指令；
// =audio 骨架+自含 body/bind+三处策略差异：GetKeyInfo err 中止 500、token 超限直返无日志、
// 全函数零 prometheus 打点（asm 缺省核对）。
func (m *middleware) checkApikeyLimitForModerations(c gin_core.Context) (int, int, string) {
	req := c.Request()
	var bodyBytes []byte
	if req.Body != nil {
		bodyBytes, _ = io.ReadAll(req.Body) // 核心**自含** body 保回填
	}
	req = c.Request()
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 回卷①（WriterTo 双分支同构）
	reply := &moderations_service.ModerationsParam{}    // newobject；6 字段（型偏移表 0x00-0x58）
	if err := c.ShouldBindJSON(reply); err != nil {     // slot50 @+0x1a8（0xe53a66）
		log.Error(c, err.Error(), c.Mid())
		return 400, 1001, "请检查参数类型和必传参数" // 0xe53axx（24B@0x11199dc）
	}
	req = c.Request()
	req.Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // 0xe53cxx 二次回填
	if reply.Model == "" {                              // ★ 空默认块 asm 0xe53ce0 CMP [RCX+8],0 直改串头（值串实证）
		reply.Model = "360gpt-turbo-riskdetection" // 26B@0x110b161
	}
	c.Set("model", reply.Model)                                                  // 0xe53d2d（"model" 5B@0x10eeec2）
	keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, intid.ApiKeyString(c)) // 0xe53d60 ApiKeyString + fun[0]
	if err != nil {                                                              // ★ 与 audio 对照：中止
		return 500, errCode, code.Text(errCode) // mapaccess1_fast64（0x2262398）
	}
	rpm, tpm := 100, 120000                     // 0xe53f1d EAX=0x64/0xe53f22 ECX=0x1d4c0
	for _, rl := range keyInfo.Data.RateLimit { // memequal 0x407780@0xe53ee0；break（出口双落点）
		if rl.Model == reply.Model {
			rpm, tpm = rl.Rpm, rl.Tpm
			break
		}
	}
	promptTokens := utf8.RuneCountInString(strings.Join(reply.Input, "")) // Input 拼接后 rune 数（countrunes）
	c.Set("prompt_tokens", promptTokens)                                  // slot43
	nowNano := nowUnixNano()
	statusKey := reply.Model + "_" + strconv.FormatInt(int64(intid.AdmQidInt(c)), 10) + "_status" // concatstring4
	v, _ := m.cache.Get(statusKey)
	rpm0, tpm0, ts0 := int64(0), int64(0), int64(0)
	adjRpm, adjTpm := int64(rpm), int64(tpm) // miss 0xe5411b-0xe5412b→JMP 0xe542b2 汇合
	if len(v) != 0 {                         // ★ 空串守卫 0xe54116 TEST RBX+0xe54119 JNZ
		parts := strings.Split(v, "_")                        // 0xe54146（panicIndex 0xe54493/0xe54486/0xe54479 防御）
		rpm0, _ = strconv.ParseInt(parts[0], 10, 64)          // 0xe54178
		tpm0, _ = strconv.ParseInt(parts[1], 10, 64)          // 0xe541b1
		ts0, _ = strconv.ParseInt(parts[2], 10, 64)           // 0xe541ec
		elapsed := nowNano - ts0                              // 0xe541f9 SUB
		adjRpm = rpm0 + int64(rpm)*elapsed/int64(time.Minute) // 浮点折算 0xe5420c-0xe54296（披露 2）
		adjTpm = tpm0 + int64(tpm)*elapsed/int64(time.Minute)
		if adjRpm > int64(rpm) { // min 收尾 CMOVG 0xe542a4-0xe542ae
			adjRpm = int64(rpm)
		}
		if adjTpm > int64(tpm) {
			adjTpm = int64(tpm)
		}
	}
	if adjRpm > 0 { // 0xe542b2 TEST RCX/0xe542b5 JLE → 0xe5445a 次数
		if int64(promptTokens) <= adjTpm { // 0xe542c3 CMP RDX,RSI/0xe542c6 JLE → 0xe542f0 放行
			newStatus := strconv.FormatInt(adjRpm-1, 10) + "_" + strconv.FormatInt(adjTpm-int64(promptTokens), 10) + "_" +
				strconv.FormatInt(nowNano, 10) // 0xe542f8 FormatInt(adjRpm-1) 起 concatstring5
			m.cache.Set(statusKey, newStatus, 60*time.Second) // TTL 0xdf8475800（0xe54426；fun[12]@+0x78）
			return 200, 0, ""                                 // 0xe54445
		}
		if adjRpm > 0 { // 内层复检 0xe542c8
			// token 超限**直接返回**（0xe542d1-0xe542ef 无日志/打点——与 audio 对照，asm 缺省核对）
			return 429, 1005, "api-key请求token数超出分钟限制" // 39B@0x111e218
		}
	}
	return 429, 1005, "api-key请求次数超出分钟限制" // 0xe5445a（37B@0x111b260）
}

// checkApikeyLimitForProxies — FUNC-0xe53320 体（middle_freq_limit.go:1156；51 指令；
// 代理限流核心：ref_prom 透传，无阈值/无 Redis，恒放行（唯一返回块 0xe533bf 实证）。
func (m *middleware) checkApikeyLimitForProxies(c gin_core.Context) (int, int, string) {
	q := c.Request().URL.Query() // 0xe53348 [req+0x10] URL + 0x58f400 Query
	refProm := q.Get("ref_prom") // 0x58dc00 Values.Get（"ref_prom" 8B@0x10f5677）
	if refProm == "" {           // 0xe53365 TEST RBX,RBX/JNZ
		refProm = c.GetHeader("Ref-Prom") // slot14 @+0x88（0xe5336f；"Ref-Prom" 8B@0x10f567f）
	}
	if refProm != "" { // 0xe53389 TEST RBX/JZ
		c.Set("model", refProm) // slot43 @+0x170（0xe53393）；convTstring 0xe5338e
	}
	return 200, 0, "" // 0xe533bf MOV EAX,0xc8 + 零返回
}
