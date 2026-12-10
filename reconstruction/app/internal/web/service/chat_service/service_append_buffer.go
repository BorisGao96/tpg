// Reconstruction of app/internal/web/service/chat_service — service_append_buffer.go
// SSE 流式缓冲巨核（MOD-033 P07-B40 W6b 实施轮，1 函数源码重建；processMain 同轮姊妹文件，
// 文件级头注/勘误/披露段见 service_main_pipeline.go）。
//
// 语义依据：analysis/function_reports/FUNC-0xe25f60 五件套 + ELF 直读。P06 报告的 PARTIAL
// 尾部巨块（0xe26d2f-0xe29801，约 2000 指令）本批 asm-first 全量闭合——段表见函数头注，
// 每 LAB 锚点行注 VA；「同构拼接单元」实为三重结构：①per-field 展平（util.String 内联
// 展开，12 LAB：0xe26455/0xe26569/0xe262c9/0xe27015/0xe270c2/0xe27b2f/0xe27bcf/0xe27c6f/
// 0xe27d0f/0xe27daf/0xe27e4c/0xe26666——每处 hash 0x778cdb8/0xd99de76 双型判定+map 迭代，
// 16×mapiterinit/16×mapiternext 全部属之）；②变量复制（0x474060×27/0x474120×4/
// 0x4740e0×2/0x4740a0×2 = 展平后 string 三字装载）；③pot 变量替换扫描（0xe265cc 主循环
// +字符类判定链 [a-z]/[A-Z]/[0-9]/'_' 8 LAB）。PARTIAL 声明随本批闭合，不再下推。
package chat_service

import (
	"encoding/json"
	"strings"

	"app/internal/pkg/intid"
	"app/internal/pkg/util"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"

	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// Reconstruction of FUNC-0xe25f60 (P06-B13) — evidence: analysis.md (E2 前段逐指令+尾部
// 结构级；本批尾部全量闭合，勘误见 service_main_pipeline.go 文件头注); R-state: R06。
// service_completions.go:4486。SSE 流式缓冲（3033 指令/14542B body/14560B 槽位；DB 直呼
// 153+2 间接（GetModelConfig fun[1]@0xe26023、potApi.GetResult fun[0]@0xe26cb0——未决 2
// 落定）；DB 确定入边 processMain @0xe07696 ×1）。
//
// 分段表（P06 段锚点法 + 本批闭合段；asm 复核见行注 VA）：
//
//	S0  0xe25f60  序言：RealModelString（0xe25fc3）
//	S1  0xe26023  GetModelConfig(realModel)（CALL fun[1]）；err→return (events,err)
//	S2  0xe2607f  !cfg.Pot 快路径：growslice(1)→events[len]=ev（尾槽写 ev）→return (0,0)
//	S3  0xe2610b  Unmarshal ev.Data→OpenaiResponse（0xe26146）；Choices.len==0→return (events,nil)
//	S4  0xe26176  needConcat(events)（W4 交付面 0xe259c0）
//	S5  0xe2618a  needConcat==true：Unmarshal 末缓冲事件→lastElemContent=展平（efaceeq 空
//	              串跳过）；Unmarshal ev.Data→responseNew；Choices[0].Delta.Content +=
//	              newElemContent（0xe295e1 主循环）；var_ 变量扫描（0xe265cc 循环+字符类
//	              8 LAB）——潜在 "<<var_...>>" 块→potApi.GetResult（0xe26cb0，未闭合披露）；
//	              Marshal→新事件{Event:ev.Event,Data:marshaled}→append
//	S6  0xe26bb3  "<<var_" 尾扫：idxStart>=0 时末段 Index(">>") 命中→codeParam=content
//	              [idxStart+2:idxEnd]→potApi.GetResult→err→return (events,err)；成功→
//	              return events[:len-1]（尾事件丢弃——0xe26cbf DEC 直证）；未命中→恒 append
//	S7  0xe268d2  needConcat==false：Marshal→新事件{Event:ev.Event}→append
func (s *service) appendBufferData(c gin_core.Context, ev *sse.Event, events []*sse.Event) ([]*sse.Event, error) {
	realModel := intid.RealModelString(c)                                 // S0（0xe25fc3 CALL 0xd1b1e0）
	modelConfig, cfgErr, _ := s.admManageApi.GetModelConfig(c, realModel) // S1（0xe26023 CALL fun[1]@+0x20；112B 值返回 duffcopy×2）
	if cfgErr != nil {                                                    // 0xe262fd 错误路径
		return events, cfgErr // (events,err) 原样上抛
	}
	if !modelConfig.Pot { // byte @cfg+0x39（[RSP+0x3e9]——0xe26?? TEST；Pot=false 快路径）
		events = append(events, ev) // growslice(1,*sse.Event 0xf815e0)+尾槽写（0xe2607f-0xe260f9）
		return events, nil          // 0xe260fe-0xe2610a
	}
	// —— S3 增量路径（Pot=true）——
	response := new(openai_model_entity.OpenaiResponse) // 0xe2610b newobject(0x10978a0)
	json.Unmarshal(ev.Data, response)                   // 0xe26146 CALL 0x51b400（err 丢弃）
	if len(response.Choices) == 0 {                     // 0xe262d8 空分支
		return events, nil // 不进缓冲（asm 直证：直接返回）
	}
	needConcatFlag := needConcat(events) // S4（0xe26176 CALL 0xe259c0，W4 交付面）
	if needConcatFlag {                  // —— S5 拼接路径（0xe2618a-0xe26d2f）——
		responseLast := new(openai_model_entity.OpenaiResponse) // 0xe2618a-0xe261e0（panicSlice 守卫 0xe261a5）
		json.Unmarshal(events[len(events)-1].Data, responseLast)
		var lastElemContent string
		merge := false
		if len(responseLast.Choices) != 0 {
			if c0, ok := responseLast.Choices[0].Delta.Content.(string); ok { // string 判型 + efaceeq 空串门（0xe261fb-0xe2621e；非串→merge=true 0xe26207）
				merge = c0 != "" // 空串 efaceeq vs 0x1af1490 → !ok 跳过拼接（0xe262d2 直落装配）
				if merge {
					lastElemContent = c0 // 0xe262ad-0xe262b4 string 直取
				}
			} else {
				merge = true // []interface{} 展平（0xe26285-0xe2629a → 0xe295e1 主循环）与其他型（tab==nil/异型 → ""）
			}
		}
		if merge { // 新事件 Unmarshal（0xe26360-0xe26396；Choices.len==0→0xe295c5 零值串）
			responseNew := new(openai_model_entity.OpenaiResponse)
			json.Unmarshal(ev.Data, responseNew)
			if len(responseNew.Choices) != 0 {
				response.Choices[0].Delta.Content = lastElemContent + util.String(responseNew.Choices[0].Delta.Content) // 0xe295e1 主循环（concatstring2 直入 Content）
			}
		}
	}

	// —— 收尾装配（0xe26324-0xe269xx；needConcat 两支合流）——
	marshaled, _ := json.Marshal(response) // 0xe268e0-0xe268ef（convT+Marshal）
	var srcEv *sse.Event
	if needConcatFlag { // 0xe2690c TEST [0x16f]——Event 字段取末缓冲事件（0xe2691c-0xe26966）
		srcEv = events[len(events)-1]
	} else { // 0xe26a25——Event 字段取 ev（0xe26a31-0xe26a41）
		srcEv = ev
	}
	newEv := &sse.Event{Event: srcEv.Event, Data: marshaled} // +0x48/+0x50/+0x58 Event 三字 + Data 三字
	events = append(events, newEv)                           // growslice+尾槽写（0xe269cd-0xe26a1b）

	// —— 尾扫 "<<var_"/">>"（0xe26bb3-0xe26d14；未闭合披露段闭合）——
	content := util.String(response.Choices[0].Delta.Content) // 展平（0xe26b4f-0xe26b93 LAB；含 []any 分支 0xe26d51 区）
	idxStart := strings.Index(content, "<<var_")              // 0xe26bd5 CALL 0x515200（6B）
	if idxStart >= 0 {                                        // 0xe26be0 TEST RAX JL→0xe26d04
		tail := content[idxStart:]             // 0xe26bf1-0xe26c12（len 门+指针算术）
		idxEndRel := strings.Index(tail, ">>") // 0xe26c28 CALL 0x515200（2B）
		idxEnd := idxEndRel + idxStart         // 0xe26c3c LEA RCX,[RAX+RDX]
		if idxEnd > idxStart {                 // 0xe26c40 CMP RDX,RCX JGE→0xe26cf2（">>" 不后于起始——跳过 pot）
			if len(content) >= idxEnd && idxEnd >= idxStart+2 { // 0xe26c49-0xe26c63（下界 JC 0xe26d3c panic 守卫 + 上界 JA 0xe26d34 panic 守卫）
				codeParam := content[idxStart+2 : idxEnd]                            // 0xe26c69-0xe26c82（-2 指针掩码算术直证）
				if _, potErr, _ := s.potApi.GetResult(c, codeParam); potErr != nil { // 0xe26cb0 CALL RDX（未决 2 落定：itab fun[0]@+0x18；入参 c+codeParam）
					return events, potErr // 0xe26cd1-0xe26cf1（缓冲+err 上抛）
				}
				if len(events) >= 1 { // 0xe26cb7-0xe26ccd（DEC+len 比较守卫）
					return events[:len(events)-1], nil // 尾事件丢弃（pot 引擎消费含闭合块的拼接串，缓冲只留前序）
				}
				return events[:0], nil // len==1 边界（JNC 直落 0xe26d14 空 len 返回——asm 直证）
			}
		}
	}
	return events, nil // 0xe26d04/0xe26cf2/0xe26d14 三合流 RET（events 原样+err=nil）
}
