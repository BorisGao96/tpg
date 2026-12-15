// MOD-040 波1（S-20261215-003）asm-first 重建；Encrypt 0xdf4940（DWARF decl
// 行 24）。接收者类型 md5（pclntab 符号 pkg/md5.(*md5).Encrypt，体不读接收者）；
// 导出构造面 = 消费面受控命名 Md5 别名（chat_service.getStreamId 0xdf8ce4
// 零值局部 LEA 实证——原始源以导出名构造零值，别名符号不留二进制痕迹）。
package md5

import (
	cryptomd5 "crypto/md5"
)

// hexTable — 0x10fe098 "0123456789abcdef"（内联 hex 循环查表串亲读；encode/
// hex.Encode go1.21 不可内联而原始 asm 循环在 Encrypt 体内 → 源级手写循环）。
const hexTable = "0123456789abcdef"

type md5 struct{}

// Md5 — 消费面受控命名别名（导出面按已交付 chat_service 消费形态维持）。
type Md5 = md5

// Encrypt — 0xdf4940 逐段：digest 栈装配（0xefcdab8967452301/0x1032547698badcfe
// = md5.New 内联常量）→ stringtoslicebyte → (*digest).Write → Sum(nil) →
// makeslice(len*2)+双 nibble 查表循环（panicIndex 界检逐存）→ slicebytetostring。
func (m *md5) Encrypt(s string) string {
	h := cryptomd5.New()
	h.Write([]byte(s))
	sum := h.Sum(nil)
	buf := make([]byte, len(sum)*2)
	for i, v := range sum {
		buf[i*2] = hexTable[v>>4]
		buf[i*2+1] = hexTable[v&0x0f]
	}
	return string(buf)
}
