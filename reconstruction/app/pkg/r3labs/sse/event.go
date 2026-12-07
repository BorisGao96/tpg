// Reconstruction of app/pkg/r3labs/sse — MOD-038 event.go 子族（P07-B29 交付轮，4 函数全量 +
// EventStreamReader 类型重建，零占位零偏差）。
// 语义依据（P06-B16 五件套，逐函数坐标见函数头注释；报告面冻结于 R01，R02+ 状态推进由登记轮执行）：
//
//	analysis/function_reports/FUNC-0xd2f200, FUNC-0xd2f3a0, FUNC-0xd2f5a0, FUNC-0xd31e80/
//	    {analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射（DWARF id → 源码折叠关系；func1 为分词闭包，不设顶层函数）：
//
//	NewEventStreamReader           event.go:35（FUNC-0xd2f200，93 指令/416B 槽位）— Scanner 封装工厂
//	NewEventStreamReader.func1     event.go:40（FUNC-0xd31e80，74 指令/256B）— scanner.split 闭包，
//	                               折叠为 bufio.SplitFunc 内联字面量（无捕获静态 funcval 0x19bfcd0
//	                               形态保持，ELF .rodata 直读 8B 仅含代码指针 0xd31e80 自证）
//	containsDoubleNewline          event.go:67（FUNC-0xd2f3a0，124 指令/512B）— 包内未导出顶层函数
//	(*EventStreamReader).ReadEvent event.go:102（FUNC-0xd2f5a0，85 指令/320B）— 单事件读取 +
//	                               错误归一化
//
// 类型重建（本批核心新面）：EventStreamReader —— 唯一字段 scanner *bufio.Scanner @+0x00
// （类型描述符 0xfc17a0 rtype.size=8 ⇒ 无其他字段；逐字段证据坐标见类型注释段）。
// Event 事件结构体本批 4 函数签名与实现均未触及（ReadEvent 返回 ([]byte, error)，DWARF 原型 +
// RTTI 签名 "func (*EventStreamReader) ReadEvent() ([]uint8, error)"；data:/id:/event:/retry:
// 字段级解析在 (*Client).processEvent）——P07-B30 批已按 DWARF <172dfc> 全表落位（见下方
// Event 类型声明；落位依据与披露语见该类型注释）。
//
// 模块上下文（MOD-038，40 函数）：文件构成 client 11/server 12/stream 8/event 4/event_log 3/
// http 2，本批为 event.go 子族全量。包路径保留上游名 github.com/r3labs/sse 的目录形态
// r3labs/sse（B16 在案：本地化派生码，import 路径 app/pkg/r3labs/sse）；DEP-012
// github.com/gin-contrib/sse 为另一不同包，勿混。
//
// 行为偏差：无。调用次序注记：本二进制 scanner.Buffer 先于 scanner.Split（scanCalled 守卫
// 存储序实证 0xd2f2b1→0xd2f2ef；FUNC-0xd2f200 报告未决 2，E4 存证不判上游差异，语义不受影响）。
// 编译器样板（morestack_noctxt 0x471de0 栈扩分支、gcWriteBarrier1/2 0x473ca0/0x473cc0 写屏障、
// 分词闭包 data[:i] 越界守卫 panicSliceAcap 0x4740e0）由 Go 源级切片/调用语义天然涵盖，不逐条
// 复刻（沿 MOD-007/MOD-008 先例）；bufio scanCalled panic 守卫为 stdlib Scanner.Buffer/Split
// 方法自身行为（E4：go1.21.5/1.23.2/1.24.9 三方 Scanner 布局一致，stdlib 未修改），经公开 API
// 调用原样保留。
//
// 依赖：纯标准库 bufio/bytes/context/io；reconstruction/go.mod 零改动（无 dependency_master
// 新增项）。
//
// §12 注记：本文件不含任何真实凭据/内网地址；五路双换行字面量为 SSE wire 协议分隔符
// （ELF 栈立即数直读 0xd2f3c4-0xd2f47f），无敏感面。
package sse

import (
	"bufio"
	"bytes"
	"context"
	"io"
	"time"
)

// EventStreamReader —— SSE 事件流读取器（类型重建，本批核心新面）。
//
// 字段表（逐字段证据坐标，全部 ELF/DWARF 直证，无凭记忆补全；上游 github.com/r3labs/sse
// 仅作字段序交叉核对，一切以 ELF/DWARF 为准）：
//
//	scanner *bufio.Scanner @+0x00
//	    类型描述符 0xfc17a0（newobject 实参 LEA RAX,[0xfc17a0] @0xd2f315 → CALL 0x412380
//	    @0xd2f320），ELF 直读 rtype.size=8 ⇒ 全结构恰一个 8B 指针字段、无其他字段；
//	    写入 [ret+0x00]=scanner @0xd2f342（FUNC-0xd2f200）；读侧 receiver 解引用
//	    MOV RCX,[RAX] @0xd2f5b7（FUNC-0xd2f5a0）；字段名与字段类型经 Ghidra DWARF 派生
//	    字段引用钉扎（pseudocode paVar2->scanner / self->scanner，FUNC-0xd2f200/0xd2f5a0
//	    五件套），并经被指对象布局旁证（split@+0x10/maxTokenSize@+0x18/token@+0x20/
//	    buf@+0x38/err@+0x60/scanCalled@+0x78，Scanner 类型 0x10966a0 rtype.size ELF 直读
//	    =128）+ Scan 方法调用 CALL 0x5a9120 @0xd2f5c0。RTTI 方法表 @*sse.EventStreamReader
//	    （0xf81640，ReadEvent pseudocode 头 "Golang method in type"）。
type EventStreamReader struct {
	scanner *bufio.Scanner // +0x00；rtype 0xfc17a0 size=8（ELF 直读），无其他字段
}

// Event —— SSE 事件结构体（类型重建，P07-B30 批核心新面；B29 头注预留位落位）。
//
// 字段表（DWARF 结构 DIE <172dfc> byte_size=144 全表直证，rtype 0x1bb020；简报面「ID 偏移与
// 全 size 待独立核实」结论：ID@0x18 []byte（非 string——DWARF <0x779ae>=[]uint8，且 Add 的
// stringtoslicebyte 三字组存储 @0xd2f735-0xd2f760 直证）、全 size=144B=24(time.Time)+24×5
// ([]byte)；跨函数消费面：EventLog.Add/Replay 以 ev.ID 做重放定位（@0xd2f73f/0xd2f8e4）、
// ServeHTTP 推流循环读 Data/Event/Retry/Comment/timestamp）：
//
//	timestamp time.Time @+0x00（wall/ext/loc；写侧 Add @0xd2f76e-0xd2f790，读侧 TTL 过滤 @0xd30127-0xd3012e）
//	ID        []byte    @+0x18
//	Data      []byte    @+0x30
//	Event     []byte    @+0x48
//	Retry     []byte    @+0x60
//	Comment   []byte    @+0x78
//
// 落位披露：DWARF 类型 DIE 不携带 decl_file 属性（readelf 直证：structure_type abbrev 仅
// name/byte_size/go_kind/go_runtime_type 四属性，本构建 readelf 2.34 不解 DWARF5 行表文件面），
// 落 event.go 依据=B29 本文件头注预留位+上游同名包交叉核对（旁证级）；非 DWARF 直证，如实披露。
type Event struct {
	timestamp time.Time // +0x00
	ID        []byte    // +0x18
	Data      []byte    // +0x30
	Event     []byte    // +0x48
	Retry     []byte    // +0x60
	Comment   []byte    // +0x78
}

// Reconstruction of FUNC-0xd2f200 (P06-B16) — evidence: analysis.md (E2/E5); R-state: R06
// event.go:35。SSE 事件流读取器工厂（93 指令；唯一入边 (*Client).SubscribeWithContext.func1
// @0xd2d240）：bufio.NewScanner 内联（newobject(Scanner 类型 0x10966a0,size 128) CALL 0x412380
// @0xd2f22e；r={tab,data}@+0x00/+0x08 @0xd2f238/0xd2f25d（写屏障 wb1 CALL 0x473ca0 @0xd2f24b）；
// split=bufio.ScanLines funcval 0x19bfcd8→0x5a9a00 @0xd2f261-0xd2f268；maxTokenSize=0x10000
// @0xd2f26c）→ initBufferSize clamp @0xd2f274-0xd2f298 → makeslice CALL 0x455600 @0xd2f2a7
// → scanner.Buffer 内联（scanCalled 守卫 [sc+0x78] @0xd2f2b1 → 冷路径 gopanic "Buffer called
// after Scan" gostr 0x1af1ca0,24B @0xd2f365/CALL 0x43cbc0 @0xd2f36c；buf={array@+0x38,len@+0x40,
// cap@+0x48} @0xd2f2c0-0xd2f2e1（wb2 CALL 0x473cc0 @0xd2f2d1）；maxTokenSize=maxBufferSize
// @0xd2f2ea）→ scanner.Split 内联（守卫 @0xd2f2ef → 冷路径 gopanic "Split called after Scan"
// gostr 0x1af1cb0,23B @0xd2f352/CALL @0xd2f359；split=闭包 funcval 0x19bfcd0 @0xd2f30a-0xd2f311
// （wb1 @0xd2f302））→ 返回 newobject(EventStreamReader 类型 0xfc17a0,size 8) @0xd2f315-0xd2f320
// （wb1 @0xd2f335）[ret+0x00]=scanner @0xd2f342，RET @0xd2f34a。本二进制 Buffer 先于 Split
// （守卫存储序实证，见头注）。
func NewEventStreamReader(eventStream io.Reader, maxBufferSize int) *EventStreamReader {
	scanner := bufio.NewScanner(eventStream) // 内联：newobject CALL @0xd2f22e；r@+0x00/+0x08 @0xd2f233-0xd2f25d；split=ScanLines(0x19bfcd8) @0xd2f261-0xd2f268；maxTokenSize=0x10000 @0xd2f26c

	// 内联 minNonNegInt(maxBufferSize, 4096)（asm 无独立符号，助手名为行为等价推断——报告未决 1）：
	var initBufferSize int
	if maxBufferSize < 0 { // TEST RDX,RDX @0xd2f279；JGE @0xd2f27c
		initBufferSize = 4096 // MOV ECX,0x1000 @0xd2f27e
	} else if maxBufferSize < 4096 { // CMP RDX,0x1000 @0xd2f285；JGE @0xd2f28c
		initBufferSize = maxBufferSize // MOV RCX,RDX @0xd2f28e
	} else {
		initBufferSize = 4096 // MOV ECX,0x1000 @0xd2f293
	}

	scanner.Buffer(make([]byte, initBufferSize), maxBufferSize) // makeslice(uint8 elem 0xf3a800) CALL @0xd2f2a7；内联 Buffer：守卫 [sc+0x78] @0xd2f2b1→gopanic @0xd2f36c；buf{array@+0x38 @0xd2f2e1,len@+0x40 @0xd2f2c0,cap@+0x48 @0xd2f2c4}；maxTokenSize=max @0xd2f2ea
	scanner.Split(func(data []byte, atEOF bool) (advance int, token []byte, err error) {
		// Reconstruction of FUNC-0xd31e80 (P06-B16) — evidence: analysis.md (E2/E4/E5); R-state: R06
		// event.go:40。scanner.split 分词闭包（74 指令，static funcval 0x19bfcd0 无捕获——ELF
		// .rodata 直读 8B 仅代码指针 0xd31e80 自证；入边 0，由 bufio.(*Scanner).Scan 经接口
		// 间接调用；唯一业务出边 containsDoubleNewline @0xd31ece）。bufio.SplitFunc 契约三段
		// 控制流：EOF+空→终止；找到双换行边界→切事件；EOF 无边界→剩余字节整体作末 token；
		// 否则请求更多输入。token=data[:i] 即一个完整 SSE 事件文本（行字段 data:/id:/event:/
		// retry: 由 (*Client).processEvent 后续拆分，不在本族）。
		if atEOF && len(data) == 0 { // TEST DIL @0xd31ea0；TEST RBX @0xd31ea5；双真→
			return 0, nil, nil // 全零终止 @0xd31eaa-0xd31ebe
		}
		i, nlen := containsDoubleNewline(data) // CALL 0xd2f3a0 @0xd31ece
		if i >= 0 {                            // TEST RAX @0xd31ed3；JL→EOF 分支 @0xd31ed6
			// data[:i] 越界守卫（i vs cap(data)，编译器插入）：CMP RAX,RDX @0xd31ee0；JA→
			// panicSliceAcap CALL 0x4740e0 @0xd31f40（防御性不可达，切片语义天然涵盖）。
			return i + nlen, data[:i], nil // advance=LEA R9,[RAX+RBX] @0xd31ee5；token={ptr=[RSP+0x28],len=i,cap(data)} @0xd31ee9-0xd31ef1；err=nil @0xd31ef4-0xd31ef6
		}
		if atEOF { // MOVZX DL,[RSP+0x40] @0xd31f02；TEST @0xd31f07；JZ @0xd31f09
			return len(data), data, nil // advance=len(data) @0xd31f0b-0xd31f15；token=整段 data（len/cap 保留）@0xd31f10-0xd31f18；err=nil @0xd31f1d-0xd31f1f
		}
		return 0, nil, nil // 数据不足，请求更多输入 @0xd31f28-0xd31f3c
	}) // 内联 Split：守卫 @0xd2f2ef→gopanic "Split called after Scan" @0xd2f359；split=funcval 0x19bfcd0 @0xd2f30a-0xd2f311（wb1 CALL @0xd2f302）

	return &EventStreamReader{ // newobject(EventStreamReader 类型 0xfc17a0,size 8) @0xd2f315-0xd2f320；wb1 @0xd2f335
		scanner: scanner, // [ret+0x00] @0xd2f342；RET @0xd2f34a
	}
}

// Reconstruction of FUNC-0xd2f3a0 (P06-B16) — evidence: analysis.md (E2/E3); R-state: R06
// event.go:67。SSE 事件终结符定位（124 指令；唯一入边 = 分词闭包 FUNC-0xd31e80 @0xd31ece）：
// 五路双换行序列全部为栈上立即数构造（编译器对小 []byte 字面量免分配，ELF .rodata 无对应
// 串对象——钉扎以 asm 立即数为准），bytes.Index CALL 0x51a3a0 ×5 取各索引后折叠出最早出现
// 的终结符位置 minPos 与其长度 nlen（2/3/4 字节）。asm 折叠以相等交换（CMP 后 JGE/JG 即取
// 新值）实现；等值情形对两个均已找到的终结符不可达（五路序列两两互斥：\r\r/\r\n* 差第 2 字节、
// \r\n\n/\r\n\r\n 差第 3 字节、\n\n/\n\r\n 差第 2 字节——首字节仅 \r/\n 两值，同位可同），
// 故按报告注册伪源码 `<` 形态书写，观测行为一致。全匹配失败时 minPos=-1 且 nlen=4（minPos
// 与折叠保留的 crlfcrlf 同为 -1 相等成立，CMP RCX,RAX @0xd2f537 直证）——闭包侧 i<0 分支
// 不消费 nlen，直呼本函数时可观测（测试钉扎）。
func containsDoubleNewline(data []byte) (int, int) {
	crcr := bytes.Index(data, []byte("\r\r"))         // word imm 0x0d0d [RSP+0x34] @0xd2f3c4；len=2 @0xd2f3d0；CALL @0xd2f3d8
	lflf := bytes.Index(data, []byte("\n\n"))         // word imm 0x0a0a [RSP+0x32] @0xd2f3e2；len=2 @0xd2f3fb；CALL @0xd2f408
	crlflf := bytes.Index(data, []byte("\r\n\n"))     // word 0x0a0d [RSP+0x39] @0xd2f412 + byte 0x0a [RSP+0x3b] @0xd2f419；len=3 @0xd2f430；CALL @0xd2f440
	lfcrlf := bytes.Index(data, []byte("\n\r\n"))     // word 0x0d0a [RSP+0x36] @0xd2f44a + byte 0x0a [RSP+0x38] @0xd2f451；len=3 @0xd2f468；CALL @0xd2f475
	crlfcrlf := bytes.Index(data, []byte("\r\n\r\n")) // dword 0x0a0d0a0d [RSP+0x3c] @0xd2f47f；len=4 @0xd2f499；CALL @0xd2f4a6

	minPos := crlfcrlf                                  // 折叠起点：RAX=crlfcrlf @0xd2f4a6，RCX 保留副本 @0xd2f4ab-0xd2f4d4
	if lfcrlf >= 0 && (minPos < 0 || lfcrlf < minPos) { // RDX=[RSP+0x48] TEST/JGE @0xd2f4b0-0xd2f4b3；寄存器交换 {RCX,RAX} @0xd2f4b5-0xd2f4d4
		minPos = lfcrlf
	}
	if crlflf >= 0 && (minPos < 0 || crlflf < minPos) { // RSI=[RSP+0x50] @0xd2f4d7；TEST/CMP/JG @0xd2f4e0-0xd2f4f4
		minPos = crlflf
	}
	if lflf >= 0 && (minPos < 0 || lflf < minPos) { // RDI=[RSP+0x40] @0xd2f4f7；TEST/CMP/JG @0xd2f500-0xd2f514
		minPos = lflf
	}
	if crcr >= 0 && (minPos < 0 || crcr < minPos) { // RDI=[RSP+0x58] @0xd2f517；TEST/CMP/JG @0xd2f520-0xd2f534
		minPos = crcr
	}

	nlen := 2               // 默认尾选 MOV ECX,2 @0xd2f554（RCX 折叠期承载 crlfcrlf）
	if minPos == crlfcrlf { // CMP RCX,RAX @0xd2f537；JNZ @0xd2f53a
		nlen = 4 // MOV ECX,4 @0xd2f53c
	} else if minPos == crlflf || minPos == lfcrlf { // CMP RSI,RAX @0xd2f543；CMP RDX,RAX @0xd2f548
		nlen = 3 // MOV ECX,3 @0xd2f54d
	}
	return minPos, nlen // RAX=minPos，RBX=nlen（MOV RBX,RCX @0xd2f559）；RET @0xd2f561
}

// Reconstruction of FUNC-0xd2f5a0 (P06-B16) — evidence: analysis.md (E2/E3/E5); R-state: R06
// event.go:102。单事件读取 + 错误归一化（85 指令；唯一入边 (*Client).readLoop @0xd2dae0，
// 单 goroutine 消费约束成立）：scanner.Scan CALL 0x5a9120 @0xd2f5c0 真分支返回 token 三字组
// {+0x20/+0x28/+0x30} + nil err @0xd2f69c-0xd2f6b9。假分支三出口：Err()==nil（Err 内联把
// s.err==io.EOF 归一为 nil——itab 快路径 CMP @0xd2f5e0 + ifaceeq CALL 0x408980 @0xd2f5f9，
// 数据字 [0x2242e18] @0xd2f5f2；出口判定 TEST R8,R8 @0xd2f618 → JZ 0xd2f681，覆盖原始
// io.EOF 与 nil）→ (nil, io.EOF) @0xd2f681-0xd2f69b；err==context.Canceled（全局 0x2242350，
// 快路径 @0xd2f620 + ifaceeq @0xd2f640，数据字 @0xd2f633）→ (nil, io.EOF) @0xd2f666-0xd2f680；
// 其余原样透传 @0xd2f653-0xd2f665。源码级折叠注记：asm 对 Scanner 非导出字段 token/err 的
// 直读是公开 API Bytes()/Err() 被内联后的机器形态，本重建经公开 API 表达、机器码恒等（沿
// MOD-007 kafka.TCP≡makeNetAddr 折叠先例）；Err() 比较装载恰一次 @0xd2f5d5（0xd2f610 为
// 返回值物化装载，非比较读）。语义要点：context.Canceled（readLoop 取消订阅/关连接的常规信号）被吞改写为
// io.EOF，与自然流结束不可区分。注：golang.org/x/net/context.Canceled @0x2263c90 同存于
// 二进制但未被本函数比较（坐标直证，报告注记）。
func (e *EventStreamReader) ReadEvent() ([]byte, error) {
	if e.scanner.Scan() { // [e] 解引用 scanner @0xd2f5b7；CALL @0xd2f5c0；TEST AL/JNZ @0xd2f5c5-0xd2f5c7
		return e.scanner.Bytes(), nil // Bytes() 内联返回 s.token 三字组 {+0x20/+0x28/+0x30} @0xd2f69c-0xd2f6ac；err=nil @0xd2f6b0-0xd2f6b2
	}
	err := e.scanner.Err() // Err() 内联：err.tab 恰一次装载 [sc+0x60] @0xd2f5d5；s.err==io.EOF→nil 归一（快路径 @0xd2f5e0/ifaceeq @0xd2f5f9）
	if err != nil {        // TEST R8,R8 @0xd2f618；JZ 0xd2f681
		if err == context.Canceled { // 全局 0x2242350 itab 快路径 @0xd2f620 + ifaceeq @0xd2f640
			return nil, io.EOF // @0xd2f666-0xd2f680（Canceled 支，编译器复制出口）
		}
		return nil, err // 其余原样透传：nil slice @0xd2f653-0xd2f655；err.tab→RDI/err.data→RSI @0xd2f65a-0xd2f65d；RET @0xd2f665
	}
	return nil, io.EOF // @0xd2f681-0xd2f69b（Err()==nil 出口：原始 s.err==io.EOF 与 nil 归一同出口）
}
