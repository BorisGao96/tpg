// Reconstruction of app/internal/router/middleware — WebSearch+Retrieval 组合链
// （P07-B44 W12 波2b：FUNC-0xe9d0c0/0xe9d140/0xe9d4a0/0xe9dfa0/0xe9e3a0/0xea0e40/
// 0xea0f60，asm-first）。
//
// getter（26 指令）：闭包型 0xfd86e0；func1 0xe9d0bf LEA rel32 自证；m 捕获 [fv+0x8]
// ——与 ProcessRetrieval getter 同构。
//
// 编排（0xe9d4a0）：makechan ×3（chan bool 0xf3cf00/elem 0xf3a500 缓冲 1，0xe9d985-0xe9d9b9
// 直证；make 序 chSearch→chRetrieve→chRetrieveHit）+ newproc ×2 + selectgo（0xe9dc00）。
// 信道语义：IsRetrievalEmptyBool==true（检索空）→chRetrieve；==false（命中）→chRetrieveHit。
// select 裁决（asm 0xe9dbcc-0xe9dc11 直证）：scase0=chRetrieve 命中→再收 chSearch；
// scase1=chRetrieveHit→不等 webSearch——命中路读 *errWebSearch/*replyWebSearch 与 func1
// 存在跨程数据竞争（asm 原样保真，披露见交付报告，登记动议交 registrar）。
//
// §12 注记：本文件不含凭据/内网地址。
package middleware

import (
	"bytes"
	"encoding/json"
	"io"
	"runtime/debug"
	"time"

	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util"
	"app/internal/web/code"
	"app/internal/web/service/chat_service"

	"go.uber.org/zap"
	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// ProcessWebSearchAndRetrieval — FUNC-0xe9d0c0（middle_process_web_search_and_retrieval.go:21）。
func (m *middleware) ProcessWebSearchAndRetrieval() gin_core.HandlerFunc {
	return func(c gin_core.Context) { // 捕获 m（asm [fv+0x8] 直证）
		m.processWebSearchAndRetrievalBody(c)
	}
}

// processWebSearchAndRetrievalBody — FUNC-0xe9d140 体（middle_process_web_search_and_retrieval.go:22；
// 153 指令）。与 processRetrievalBody 同构骨架，差异：do 核心（0xe9d4a0）与 cost 键
// "process_web_search_and_retrieval_cost"（37B@0x111b2cf，0xe9d215 LEA 实锚）；非 200 路
// 无条件 zap/trace 段（0xe9d380/0xe9d3c7/0xe9d420，无分支守卫——兄弟面 e8ec20 无此段，
// 差异亲证 R5AA P2-1 整改落码）。
func (m *middleware) processWebSearchAndRetrievalBody(c gin_core.Context) {
	t0 := time.Now()                                                 // 0xe9d156 段
	httpCode, errCode, reason := m.doProcessWebSearchAndRetrieval(c) // 0xe9d4a0@0xe9d18c 段 CALL
	ms := time.Since(t0).Milliseconds()                              // Sub 0x4d7c40 + 魔数除 1e6
	c.Set("process_web_search_and_retrieval_cost", ms)               // fun[43]@+0x170（0xe9d20e/0xe9d215）；200 前打点
	if httpCode == 200 {                                             // CMP 0xc8（0xe9d240）→ RET
		return
	}
	writeJSONContentType(c)                                          // fun[42]@+0x168/fun[2]@+0x28（0xe9d254-0xe9d265）
	errRes := notStreamErrRes(errCode, reason)                       // FormatInt 0x48d160（0xe9d32c）+ reason 直拼（无 code.Text 前缀）
	logger := log.NewLogger(c)                                       // 0xd1b960@0xe9d380（无条件段）
	trace := getCompletionTraceLogData(c, httpCode, errCode, errRes) // 0xe592a0@0xe9d3c7
	logger.Info(trace)                                               // zap.log 0xad58c0@0xe9d420
	c.AbortWithStatusJSON(httpCode, errRes)                          // fun[2]@+0x28（0xe9d441）
}

// doProcessWebSearchAndRetrieval — FUNC-0xe9d4a0 体（middle_process_web_search_and_retrieval.go:40；
// 533 指令）。前置（读体→复位①→绑定→错误三元组→复位②）与单族完全同构（同 36B 错误串）；
// 两 goroutine 各自 JSON 往返深拷贝出独立 reply 后跑 updateParamByWebSearch/updateParamByRetrieval；
// 错误合并 retrieval 优先；结果合并全量结构拷贝（typedmemmove 0x418b20 0xe9dd49/0xe9ddb5 直证）。
//
// forward 依赖：m.updateParamByWebSearch（0xe93500，middle_process_web_search.go:99，波3 面）——
// 本轮按受控前置面 shim 落编译面（middle_process_web_search_forward.go 头注披露）。
func (m *middleware) doProcessWebSearchAndRetrieval(c gin_core.Context) (int, int, string) {
	var bodyBytes []byte
	if c.Request().Body != nil { // fun[37]@+0x140（0xe9d4e0）
		bodyBytes, _ = io.ReadAll(c.Request().Body) // 0x40fe80/0x481b20 对（0xe9d521/0xe9d52e）
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // ★ 复位①0xe9d55c-0xe9d642 段
	reply := new(chat_service.CompletionsParam)                 // newobject(0x10c59e0)→[0xc8]（0xe9d680）
	if err := c.ShouldBindJSON(reply); err != nil {             // fun[50]@+0x1a8（0xe9d6b1）
		log.Error(c, err.Error(), c.Mid()) // 0xe9d700-0xe9d7b1（[2]any convTstring）
		return 400, 1001, "请检查参数类型和必传参数"   // 36B@0x11199dc（同族常量）
	}
	c.Request().Body = io.NopCloser(bytes.NewBuffer(bodyBytes)) // ★ 复位②0xe9d7ec-0xe9d8e4 段（bind 后原文可复读）
	replyWebSearch := new(chat_service.CompletionsParam)        // [0xb8]（0xe9d8f8）
	replyRetrieval := new(chat_service.CompletionsParam)        // [0xc0]（0xe9d90d）
	errWebSearch := new(error)                                  // [0xd0]（0xe9d921 MOVUPS 零化）
	errRetrieval := new(error)                                  // [0xd8]（0xe9d939）
	errCodeWebSearch := new(int)                                // [0xe0]（0xe9d951）
	errCodeRetrieval := new(int)                                // [0xe8]（0xe9d965）
	chSearch := make(chan bool, 1)                              // chan 型 0xf3cf00/elem 0xf3a500 size1（0xe9d97e-0xe9d985）
	chRetrieve := make(chan bool, 1)                            // make 序 2→[0x88]（0xe9d994-0xe9d9a0）
	chRetrieveHit := make(chan bool, 1)                         // make 序 3→[0x80]（0xe9d9ad-0xe9d9b9）
	go func() {                                                 // FUNC-0xe9e3a0（源行 58；闭包型 0x107a2a0 8 捕获）
		defer func() { // FUNC-0xea0e40（共享 panic-recover 模板；gorecover 0x43d300）
			if r := recover(); r != nil {
				zap.S().Error("panic recover. err:", r, string(debug.Stack())) // 19B@串箱 0x1af1c60；lvl2=Error
			}
		}()
		t0 := time.Now()                                                                                 // 0xe9e3?? 段
		b, _ := json.Marshal(*reply)                                                                     // convT 0x40fac0+Marshal 0x521c60（0xe9e480-0xe9e48f）
		json.Unmarshal(b, replyWebSearch)                                                                // 0x51b400（0xe9e4a3）；err 丢弃——JSON 往返深拷贝
		*replyWebSearch, *errWebSearch, *errCodeWebSearch = m.updateParamByWebSearch(c, *replyWebSearch) // 0xe93500@0xe9e52b
		if !util.ContextIsNil(c) {                                                                       // 0xd174c0@0xe9e681
			c.Set("process_web_search_cost", time.Since(t0).Milliseconds()) // 键 23B@0x1107317（0xe9e6e4）；fun[43]@+0x170
		}
		chSearch <- true // chansend1 0x40a4e0@0xe9e716（LEA 0xe9e70f）elem=&static true 0x1aed8b8——P3-4 勘误 R5AA
	}()
	go func() { // FUNC-0xe9dfa0（源行 73；闭包型 0x1084340 9 捕获）
		defer func() { // FUNC-0xea0f60（共享模板第二实例）
			if r := recover(); r != nil {
				zap.S().Error("panic recover. err:", r, string(debug.Stack()))
			}
		}()
		t0 := time.Now()                                                                                 // 0xe9e060
		b, _ := json.Marshal(*reply)                                                                     // 0xe9e08c-0xe9e0a0
		json.Unmarshal(b, replyRetrieval)                                                                // 0xe9e0b4；err 丢弃——JSON 往返深拷贝（与 webSearch 路互不污染）
		*replyRetrieval, *errRetrieval, *errCodeRetrieval = m.updateParamByRetrieval(c, *replyRetrieval) // 0xe8f760@0xe9e14b
		if !util.ContextIsNil(c) {                                                                       // 0xe9e2a1
			c.Set("process_retrieval_cost", time.Since(t0).Milliseconds()) // 键 22B@0x1105d5c（0xe9e304）
		}
		if intid.IsRetrievalEmptyBool(c) { // 0xd19e60@0xe9e334
			chRetrieve <- true // true（检索空）→ [0x300]（0xe9e33d）——P3-3 勘误（R5AA）
		} else {
			chRetrieveHit <- true // 命中 → [0x2f8]（0xe9e353）——P3-3 勘误（R5AA）
		}
	}()
	// selectgo 0x450080@0xe9dc00（scase0=[0x110]=chRetrieve/scase1=[0x120]=chRetrieveHit，
	// 0xe9dbcc/0xe9dbd4 装载直证）：chosen==0→再收 chSearch；!=0→直落（0xe9dc05-0xe9dc11）
	select {
	case <-chRetrieve: // 检索空 → 等 webSearch 完成再合并
		<-chSearch // chanrecv1 0x40b200（0xe9dc11）
	case <-chRetrieveHit: // 检索命中 → 不等 webSearch（读 errWebSearch 侧竞争原样保真）
	}
	err := *errWebSearch         // 0xe9dc21 [0xd0] 解引用
	errCode := *errCodeWebSearch // 0xe9dc2c [0xe0] 解引用
	if *errRetrieval != nil {    // 0xe9dc37 TEST [0xd8] 解引用——retrieval 错误优先
		err = *errRetrieval
		errCode = *errCodeRetrieval // 0xe9dc3c-0xe9dc44
	}
	if err != nil { // 0xe9dc4c TEST
		switch errCode { // CMP 八常量（0xe9dc55-0xe9dca7：0x2784/85/87/78/a9/aa/79/86）
		case 10116, 10117, 10119, 10104, 10153, 10154, 10105, 10118:
			return 400, 1001, code.Text(errCode) // 0x190/0x3e9（0xe9dca9 段）
		default:
			return 500, errCode, code.Text(errCode) // 0x1f4（0xe9dcd9-0xe9dcfb）
		}
	}
	if intid.IsRetrievalEmptyBool(c) { // 0xd19e60@0xe9dd20
		*reply = *replyWebSearch // 全量 344B 拷贝（typedmemmove 0x418b20 0xe9dd49 段）
	} else {
		*reply = *replyRetrieval // 0xe9ddb5 段
	}
	b, _ := json.Marshal(*reply)                        // convT+Marshal（0xe9de00-0xe9de0f）
	c.Request().Body = io.NopCloser(bytes.NewBuffer(b)) // ★ 复位③0xe9de14-0xe9dea1 段
	return 200, 0, ""
}
