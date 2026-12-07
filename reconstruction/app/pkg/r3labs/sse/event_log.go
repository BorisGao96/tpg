// Reconstruction of app/pkg/r3labs/sse — MOD-038 event_log.go 子族（P07-B30 交付轮，3 函数全量 +
// EventLog 类型重建，零占位零偏差）。
// 语义依据（P06-B16 五件套，逐函数坐标见函数头注释；报告面冻结于 R01，R02+ 状态推进由登记轮执行）：
//
//	analysis/function_reports/FUNC-0xd2f6e0, FUNC-0xd2f840, FUNC-0xd2f8a0/
//	    {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码行）：
//
//	(*EventLog).Add    event_log.go:16（FUNC-0xd2f6e0，86 指令/352B 槽位）
//	(*EventLog).Clear  event_log.go:27（FUNC-0xd2f840，18 指令/96B）
//	(*EventLog).Replay event_log.go:32（FUNC-0xd2f8a0，52 指令/224B）
//
// 类型重建（本批核心新面之一）：EventLog —— 命名 slice 类型 type EventLog []*Event（DWARF 结构
// <1732da> byte_size=24 + go_kind=23 Slice + go_elem=*Event <172dd4> 直证；非 struct 包 slice——
// DWARF 成员面即 array/len/cap 三字展开，asm 侧 [e]/[e+8]/[e+0x10] 直读同形；rtype 0xa0240）。
// 事件日志服务于 SSE Last-Event-ID 重连重放：Add 以入队序号给事件写十进制字符串 ID（wire 协议
// id: 行载荷），Replay 以同一数值序比较补投（FormatInt→Atoi 往返）。所有权模型：EventLog 仅被
// 泵 goroutine（run.func1 的 register/event case）经 Add/Replay 触达，confinement 代替互斥
// （24B 布局无 mutex 字段，DWARF 直证）；Clear 本构建零调用方（DB CALL_DIRECT 入边=0），按
// 保留 API 原样落码。
//
// 依赖：纯标准库 strconv/time；reconstruction/go.mod 零改动。
//
// §12 注记：本文件不含任何真实凭据/内网地址；零敏感面。
package sse

import (
	"strconv"
	"time"
)

// EventLog —— SSE 事件日志（类型重建，本批核心新面之一）。
//
// 命名 slice 类型（DWARF 结构 DIE <1732da> byte_size=24 + go_kind=23 Slice + go_elem=*Event
// <172dd4> 直证，rtype 0xa0240；非 struct 包 slice——DWARF 成员面即 array/len/cap 三字展开，
// asm 侧 [e]/[e+8]/[e+0x10] 直读同形）。事件日志服务于 SSE Last-Event-ID 重连重放：Add 以入队
// 序号给事件写十进制字符串 ID（wire 协议 id: 行载荷），Replay 以同一数值序比较补投。所有权模型：
// 仅被泵 goroutine（run.func1 的 register/event case）经 Add/Replay 触达，confinement 代替互斥
// （24B 布局无 mutex 字段，DWARF 直证）；Clear 本构建零调用方，按保留 API 原样落码。
//
// 落位披露：DWARF 类型 DIE 不携带 decl_file 属性（readelf 直证，同 Event/Stream/Subscriber/
// Server），落 event_log.go 依据=本文件三方法即其全部方法集（RTTI 方法表 @*sse.EventLog 0xfddda0）
// +上游同名包交叉核对（旁证级）。
type EventLog []*Event

// Reconstruction of FUNC-0xd2f6e0 (P06-B16) — evidence: analysis.md (E1/E2/E5); R-state: R06
// event_log.go:16。事件日志追加（86 指令；唯一入边 (*Stream).run.func1 @0xd318c2，AutoReplay
// 门控）：空事件门（四个文本字段 len 全零直返，Comment 不参与判定）→ ID=itoa(队列长度)（Itoa
// 内联为 FormatInt(v,10)，再 stringtoslicebyte 转 []byte——ID 在本派生版为 []byte 非 string，
// DWARF <0x779ae>=[]uint8 + 三字组存储直证）→ time.Now 盖戳 → append 尾插（cap 不足按 *Event
// 元素 growslice）。注意：ID 无条件覆盖（即便调用方已设 ID——asm @0xd2f717-0xd2f760 无守卫直写）。
func (e *EventLog) Add(ev *Event) {
	if len(ev.ID) == 0 && len(ev.Data) == 0 && len(ev.Event) == 0 && len(ev.Retry) == 0 {
		return // 空事件门：CMP [ev+0x20]/[ev+0x38]/[ev+0x50]/[ev+0x68],0 @0xd2f6f7-0xd2f711；全零直返 @0xd2f812（Comment@0x78 不参与）
	}
	ev.ID = []byte(strconv.Itoa(len(*e))) // len(*e)=[e+0x8] @0xd2f71c；base=10 @0xd2f720；FormatInt CALL 0x48d160 @0xd2f728；stringtoslicebyte CALL 0x4599c0 @0xd2f735；ID 三字组 [ev+0x18]/[ev+0x20]/[ev+0x28] @0xd2f760/0xd2f73f/0xd2f743（wb2 CALL 0x473cc0 @0xd2f750）
	ev.timestamp = time.Now()             // CALL 0x4d8300 @0xd2f764；wall/ext/loc → [ev+0]/[ev+8]/[ev+0x10] @0xd2f76e/0xd2f771/0xd2f790（loc 写屏障 wb2 CALL 0x473cc0 @0xd2f780）
	*e = append(*e, ev)                   // newLen=len+1 @0xd2f7a1；cap 不足 → growslice(oldPtr,newLen,cap,1,elem=*Event 0xf815e0 rtype.size=8 ELF 直读 @0xd2f7b1) CALL 0x4556e0 @0xd2f7b8；cap/ptr/len 回写 [e+0x10]/[e+0x00]/[e+0x08] @0xd2f7c2/0xd2f7de/0xd2f7e9（wb2 @0xd2f7cf/0xd2f7f6）；尾写 [RAX+RBX*8-8]=ev @0xd2f807
}

// Reconstruction of FUNC-0xd2f840 (P06-B16) — evidence: analysis.md (E2); R-state: R06
// event_log.go:27。事件日志清空（18 指令；DB CALL_DIRECT 入边=0——本构建不可达保留方法）：
// 整表弃用语义，slice 头三字清零（先 len/cap 后 ptr，旧 ptr 经写屏障通知 GC），原 events 切片
// 与其中 *Event 一并交 GC，无逐元素释放。
func (e *EventLog) Clear() {
	*e = nil // len/cap 联合清零 MOVUPS [e+0x8],XMM15 @0xd2f84a；ptr 清零写屏障分支：CMP [0x22995e0],0 @0xd2f84f → 旧值装载 @0xd2f858 → wb1 CALL 0x473ca0 @0xd2f860 → MOV [e],0 @0xd2f868
}

// Reconstruction of FUNC-0xd2f8a0 (P06-B16) — evidence: analysis.md (E1/E2/E5); R-state: R06
// event_log.go:32。Last-Event-ID 补投（52 指令；唯一入边 (*Stream).run.func1 register case
// @0xd319b8，AutoReplay 门控）：遍历日志，把 ID 十进制数值 >= subscriber.eventid 的事件按序
// 投递 subscriber.connection（chan *Event，64 缓冲）。Atoi 错误被忽略（返回后无 err 检查，
// @0xd2f903 直用 RAX）——解析失败时 id=0，行为=全量重放（仅 eventid<0 才会跳过，调用方不钳制，
// 在库事实）。对 connection 的 chansend1 为裸阻塞发送（无 select 包裹 @0xd2f92a）：64 缓冲满且
// 订阅者消费停滞时阻塞泵整条流水线——单点放大观察项（与上游 r3labs 同构，批次 P10 候选评审）。
func (e *EventLog) Replay(s *Subscriber) {
	for i := 0; i < len(*e); i++ { // 循环头 CMP [e+0x8],i @0xd2f8d2；JLE 出口 @0xd2f8d6
		id, _ := strconv.Atoi(string((*e)[i].ID)) // events[i] @0xd2f8e0；ID ptr/len [ev+0x18]/[ev+0x20] @0xd2f8e4/0xd2f8e8；slicebytetostring(栈 tmpBuf [RSP+0x20]) CALL 0x459800 @0xd2f8f4；Atoi CALL 0x488980 @0xd2f8f9；err（RBX/RCX）被忽略
		if s.eventid <= id {                      // CMP [s+0x18],RAX @0xd2f903（Subscriber.eventid @+0x18 DWARF 证实）；JG 跳过 @0xd2f907
			s.connection <- (*e)[i] // chan=[s+0x8]（Subscriber.connection）@0xd2f91c；发送值=&events[i] LEA RBX,[RDI+RAX*8] @0xd2f923；chansend1 CALL 0x40a4e0 @0xd2f92a；发送前边界防御 panicIndex CALL 0x474060 @0xd2f940（CMP/JNC @0xd2f917/0xd2f91a）
		}
	}
}
