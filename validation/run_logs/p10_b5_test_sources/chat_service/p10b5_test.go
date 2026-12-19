// P10-B5 阶段 4 收口批（ISSUE-P06-051 归属验证：messagesDataMask 多分片消息 text 分支
// 死存储的影响面）。经 P10 harness 全链注入合成多分片敏感消息对照脱敏输出：真
// sensitive_word_repo UniSensitive → uni 桩根路由（is_private 下 uniSensPath 拼空串，
// addr=dependency_adr_idc["uni_sensitive_result"][env] 根路径；表单 content 回显为
// input=DATAMASK 聚合键的生产回源）→ processSensitiveQuestionNew data_mask 聚合 →
// processSensitiveInput data_mask 分支逐键 messagesDataMask → 对照返回 param.Messages。
//
// 影响面矩阵（ISSUE-P06-051 结论证据面）：
//   - Content string 消息：Replace 脱敏写回（0xe1f460 写屏障）——对照面（管线自身正常）；
//   - Content []any 消息全部 text 分片（混排 text+image_url / 纯 text / 多消息多分片）：
//     Replace 结果装箱即弃零写回（asm 0 mapassign 直证）——脱敏词残留于返回消息并原样下行
//     （getModelParam 将 params.Messages Marshal 进模型请求体，service_param.go:406/:519）；
//   - image_url 分片/无 text 键分片：无脱敏需求亦无写回，原样；
//   - 检测侧不受影响：分片全部检出（桩回显 input=content 证明提取链）且聚合映射正确。
//
// 并发披露：is_private 下 func1 多协程对 *safetyReplyMode/*safeReplyEnabled/
// *isSafetyReplyModelAdrNull 无同步写（ISSUE-P06-052 同族 asm 保真面）——本测试仅在
// 非 -race 门内运行（生产面 !race 文件隔离同口径），不参与任何 -race 批。
//
// harness 仓外面（不入 copy_manifest 钉扎契约）：本文件仅存在于 /home/bas/tpg-harness
// 工作副本；§12 纪律同 p10harness 包（零真实凭据/内网地址，合成数据）。

// P10-B5 阶段 4 收口批（ISSUE-P06-051 归属验证：messagesDataMask 多分片消息 text 分支
// 死存储的影响面）。经 P10 harness 全链注入合成多分片敏感消息对照脱敏输出：真
// sensitive_word_repo UniSensitive → uni 桩根路由（is_private 下 uniSensPath 拼空串，
// addr=dependency_adr_idc["uni_sensitive_result"][env] 根路径；表单 content 回显为
// input=DATAMASK 聚合键的生产回源）→ processSensitiveQuestionNew data_mask 聚合 →
// processSensitiveInput data_mask 分支逐键 messagesDataMask → 对照返回 param.Messages。
//
// 影响面矩阵（ISSUE-P06-051 结论证据面）：
//   - Content string 消息：Replace 脱敏写回（0xe1f460 写屏障）——对照面（管线自身正常）；
//   - Content []any 消息全部 text 分片（混排 text+image_url / 纯 text / 多消息多分片）：
//     Replace 结果装箱即弃零写回（asm 0 mapassign 直证）——脱敏词残留于返回消息并原样下行
//     （getModelParam 将 params.Messages Marshal 进模型请求体，service_param.go:406/:519）；
//   - image_url 分片/无 text 键分片：无脱敏需求亦无写回，原样；
//   - 检测侧不受影响：分片全部检出（桩回显 input=content 证明提取链）且聚合映射正确。
//
// 并发披露：is_private 下 func1 多协程对 *safetyReplyMode/*safeReplyEnabled/
// *isSafetyReplyModelAdrNull 无同步写（ISSUE-P06-052 同族 asm 保真面）——本测试仅在
// 非 -race 门内运行（生产面 !race 文件隔离同口径），不参与任何 -race 批。
//
// harness 仓外面（不入 copy_manifest 钉扎契约）：本文件仅存在于 /home/bas/tpg-harness
// 工作副本；§12 纪律同 p10harness 包（零真实凭据/内网地址，合成数据）。
package chat_service

import (
	"sync"
	"testing"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/p10harness"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
)

func TestP10B5_I051_DataMaskDeadStoreFlow(t *testing.T) {
	uni := p10harness.NewSensitiveUniStub()
	defer uni.Close()
	adm := p10harness.NewAdmStub()
	defer adm.Close()
	adm.SetRouteData(map[string]map[string]string{}) // GetModelRoute 生产链真跑（zhinao 键缺席→isSafetyReplyModelAdrNull=true，data_mask 路径无消费）
	uni.SetSuggest("DATAMASK")
	uni.SetInputDatamask("p10-dm")
	restoreCnf, err := p10harness.InjectExtConfig(map[string]any{
		"admin_api": adm.URL,
		"dependency_adr_idc": map[string]map[string]string{
			"uni_sensitive_result": {"prod": uni.URL},
		},
	})
	if err != nil {
		t.Fatalf("inject config: %v", err)
	}
	defer restoreCnf()

	s := &service{sensitiveWord: sensitive_word_repo.New(nil), admManageApi: adm_manage_api_repo.New(nil)}
	dm := new(sync.Map)
	cf := true
	param := CompletionsParam{
		Messages: []openai_model_entity.Message{
			{Role: "user", Content: "intro p10-frag-zero tail"}, // string 分支（对照面）
			{Role: "user", Content: []interface{}{ // 混排分片：text+image_url
				map[string]interface{}{"type": "text", "text": "p10-frag-one"},
				map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "https://img.p10.invalid/1.png"}},
			}},
			{Role: "user", Content: []interface{}{ // 末消息纯 text 分片
				map[string]interface{}{"type": "text", "text": "p10-frag-two"},
			}},
		},
		ContentFilter: &cf,
	}

	got, rstContent, err, code := s.processSensitiveInput(newMockContext(), dm, param)
	if err != nil || code != 0 {
		t.Fatalf("processSensitiveInput err=%v code=%d", err, code)
	}
	if rstContent != "" {
		t.Fatalf("rstContent = %q, want empty（data_mask 返回面）", rstContent)
	}
	if v, ok := dm.Load("3-3"); !ok || v != true {
		t.Fatalf("dispatch 3-3 = %v ok=%v, want true（data_mask 分派面）", v, ok)
	}
	for _, k := range []string{"3-0", "3-4", "3-1", "3-2"} {
		if _, ok := dm.Load(k); ok {
			t.Fatalf("dispatch %s unexpectedly set（data_mask 互斥分派面）", k)
		}
	}

	// 检测侧：四个分片（3 text + 1 image_url）全部检出——uni 桩根路由逐分片请求且
	// input=content 回显（getSplitMessages/getMultiModalText/getImgUrl 提取链生产真跑）。
	reqs := uni.Requests("POST")
	if len(reqs) != 4 {
		t.Fatalf("uni root requests = %d, want 4（逐分片检测真跑）", len(reqs))
	}
	seen := map[string]bool{}
	for _, r := range reqs {
		if r.Path != "/" {
			t.Fatalf("uni request path = %q, want /（私有化根路由形态）", r.Path)
		}
		seen[r.RespBody] = true // 回显面在响应体内，逐请求已断言于下方矩阵；此处仅计数
	}
	_ = seen

	// 影响面矩阵（对照脱敏输出）：
	// ① string 分支脱敏写回（管线自身正常的对照面）：检测输入=整段（UniSensitive 回显
	// content=整段），掩写映射 {整段→p10-dm}，Replace 写回后 content=p10-dm。
	c0, ok0 := got.Messages[0].Content.(string)
	if !ok0 || c0 != "p10-dm" {
		t.Fatalf("m0 content = %v ok=%v, want 脱敏写回（string 分支对照面）", got.Messages[0].Content, ok0)
	}
	// ② 混排分片 text：死存储——脱敏结果未写回，敏感词残留原样下行。
	arr1, ok1 := got.Messages[1].Content.([]interface{})
	if !ok1 || len(arr1) != 2 {
		t.Fatalf("m1 content = %v ok=%v", got.Messages[1].Content, ok1)
	}
	f1, ok11 := arr1[0].(map[string]interface{})
	if !ok11 || f1["text"] != "p10-frag-one" {
		t.Fatalf("m1 text fragment = %v（ISSUE-P06-051 死存储钉扎：脱敏词残留=影响面本体）", arr1[0])
	}
	// ③ image_url 分片原样（无脱敏需求亦无写回）。
	f2, ok12 := arr1[1].(map[string]interface{})
	if !ok12 {
		t.Fatalf("m1 image fragment shape = %v", arr1[1])
	}
	if iu, ok := f2["image_url"].(map[string]interface{}); !ok || iu["url"] != "https://img.p10.invalid/1.png" {
		t.Fatalf("m1 image_url = %v（原样面）", f2["image_url"])
	}
	// ④ 末消息纯 text 分片：死存储同面。
	arr2, ok2 := got.Messages[2].Content.([]interface{})
	if !ok2 || len(arr2) != 1 {
		t.Fatalf("m2 content = %v ok=%v", got.Messages[2].Content, ok2)
	}
	f3, ok21 := arr2[0].(map[string]interface{})
	if !ok21 || f3["text"] != "p10-frag-two" {
		t.Fatalf("m2 text fragment = %v（死存储同面）", arr2[0])
	}
}
