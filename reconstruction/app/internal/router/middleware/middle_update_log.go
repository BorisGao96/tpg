// Reconstruction of app/internal/router/middleware — UpdateLog 打点中间件
// （P07-B44 W12 波1：FUNC-0xe9e760/0xea0920，asm-first）。
//
// FUNC-0xe9e760 getter（8B）：LEA RAX,[0x19bfc80]+RET；ELF 实读 0x19bfc80={0xea0920}
// ——静态 funcval 无捕获（itab slot74，不在 chat 五链）。
//
// FUNC-0xea0920 func1（222 指令）：image_and_audio_api 路由组 trace 打点——先 c.Next
// （slot28@+0xf8，0xea094d 实锚）续链后读 11 个 intid 键组装 MultiModelApiTraceStruct
// （类型字 0x10a1320/168B/13 字段 E1 全解码），zap Info 打点；Marshal 失败走 log.Error。
// 全路径无 c.Set/无 abort/无 Header 写（纯日志观察者——副作用矩阵实证）。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"encoding/json"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// multiModelApiTraceStruct — FUNC-0xea0920 报告字段表（structType 0x10a1320，偏移
// +0x00..+0x98；json tag 于 ELF 0xee6a55 起连续区）。middleware 包本地型。
// S-20261214-011 勘误轮按 ELF desc 直读补齐 omitempty（9 项：ApiUser/Qid/Mid/四 int
// 成本/S3/ModelName/KeyName；TotalCost 与前三串不在其中——零值 trace 不再多打字段）。
type multiModelApiTraceStruct struct {
	LogScene           string `json:"log_scene"`                        // +0x00
	RequestId          string `json:"request_id"`                       // +0x10
	ApiKey             string `json:"api_key"`                          // +0x20
	ApiUser            string `json:"api_user,omitempty"`               // +0x30
	Qid                string `json:"qid,omitempty"`                    // +0x40
	Mid                string `json:"mid,omitempty"`                    // +0x50
	MMApiTextSensiCost int    `json:"mm_api_text_sensi_cost,omitempty"` // +0x60
	MMApiImgSensiCost  int    `json:"mm_api_img_sensi_cost,omitempty"`  // +0x68
	MMApiModelCost     int    `json:"mm_api_model_cost,omitempty"`      // +0x70
	MMApiS3Cost        int    `json:"mm_api_s3_cost,omitempty"`         // +0x78（=DoProcessCost−ModelCost 派生，SUB@0xea0b7d）
	MMApiTotalCost     int    `json:"mm_api_total_cost"`                // +0x80（ELF 无 omitempty）
	MMApiModelName     string `json:"mm_api_model_name,omitempty"`      // +0x88（实装 modelAction，asm 实证）
	MMApiKeyName       string `json:"mm_api_key_name,omitempty"`        // +0x98
}

// updateLogHandler — FUNC-0xea0920 体（middle_update_log.go:33）。
func updateLogHandler(c gin_core.Context) {
	c.Next()                                   // slot28@+0xf8（0xea094d）——先续链，后打点
	modelAction := intid.ApiKeyActionString(c) // 0xd1b060@0xea0969
	switch modelAction {                       // 0xea0980-0xea09f3 len 0xd/0xe/0xc 三分支逐字比较
	case "tools_enlarge", "tools_removebg", "tools_remove":
	default:
		return
	}
	requestId := intid.RequestIdString(c)       // 0xd17720@0xea0a16
	apiKey := intid.ApiKeyShortString(c)        // 0xd1ad60@0xea0a40
	apiUser := intid.MMApiUserString(c)         // 0xd1b360@0xea0a65
	qid := intid.MMApiQidString(c)              // 0xd1b420@0xea0a8a
	mid := intid.MMApiMidString(c)              // 0xd1b4e0@0xea0aac
	textSensi := intid.MMApiTextSensiCostInt(c) // 0xd1b5a0@0xea0ace
	imgSensi := intid.MMApiImgSensiCostInt(c)   // 0xd1b660@0xea0ae8
	modelCost := intid.MMApiModelCostInt(c)     // 0xd1b720@0xea0b02
	doProc := intid.MMApiDoProcessCostInt(c)    // 0xd1b7e0@0xea0b20
	modelCost2 := intid.MMApiModelCostInt(c)    // 0xd1b720@0xea0b3a（二次独立读取，asm 实证）
	total := intid.MMApiTotalCostInt(c)         // 0xd1b8a0@0xea0b54
	keyName := intid.ApiKeyNameString(c)        // 0xd1afa0@0xea0b6e
	trace := multiModelApiTraceStruct{
		LogScene:           "image_and_audio_api", // {0x1101fe6,19}@rodata 0x1b0b0e0（0xea0dac LEA 实锚）
		RequestId:          requestId,
		ApiKey:             apiKey,
		ApiUser:            apiUser,
		Qid:                qid,
		Mid:                mid,
		MMApiTextSensiCost: textSensi,
		MMApiImgSensiCost:  imgSensi,
		MMApiModelCost:     modelCost,
		MMApiS3Cost:        doProc - modelCost2, // 派生字段（SUB@0xea0b7d 直证）
		MMApiTotalCost:     total,
		MMApiModelName:     modelAction,
		MMApiKeyName:       keyName,
	}
	if b, err := json.Marshal(trace); err == nil { // Marshal 0x521c60@0xea0cd4
		log.New("image_and_audio_api").Info(string(b)) // log.New 0xd1c0c0 + zap Logger.Info 0xad2120
	} else {
		log.Error(c, "marshal trace log data err: ", err.Error()) // 0xd1bea0@0xea0d91
	}
}

// UpdateLog — FUNC-0xe9e760（middle_update_log.go:32）。
func (m *middleware) UpdateLog() gin_core.HandlerFunc {
	return updateLogHandler // 静态 funcval（asm 无捕获直证）
}
