// MOD-040 波2（S-20261215-004）asm-first 重建；DWARF decl 行：AppendResponse@24
// （dialog.go）。Dialog 结构 = ELF structType 0x1055b20 直读（0x38 五字段，
// mux 同 Trace 首槽）。
package trace

import "sync"

// Dialog — ELF structType 0x1055b20 直读（0x38：mux/Request/Responses/
// Success/CostSeconds 自然序逐槽吻合）。
type Dialog struct {
	mux         sync.Mutex
	Request     *Request    `json:"request"`
	Responses   []*Response `json:"responses"`
	Success     bool        `json:"success"`
	CostSeconds float64     `json:"cost_seconds"`
}

// AppendResponse — 0xa5ca40：nil 入参先于锁早退；Lock→append Responses
// （elem *Response 0xf144e0）→Unlock 内联快路径（lock xadd+unlockSlow，
// 无 defer 记录——与 Trace.Append* 族 defer 形态相反，逐函数如实区分）；
// 返回值空（asm 末尾无接收者重载入 rax——void 签名裁决）。
func (d *Dialog) AppendResponse(resp *Response) {
	if resp == nil {
		return
	}
	d.mux.Lock()
	d.Responses = append(d.Responses, resp)
	d.mux.Unlock()
}
