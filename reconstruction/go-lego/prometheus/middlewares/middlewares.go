// MOD-040 波1（S-20261215-003）asm-first 重建；inArray 0xcf9fe0（DWARF
// decl_file 空、decl_line 11——独立编译体在册，文件名未回收）。签名序 =
// 调用点寄存器形态裁决（gin-core.New.PrometheusAccessLogger.func7.1
// 0xd145c0：rax/rbx=string、rcx/rdi/rsi=[]string——s 先 arr 后）。
package middlewares

// InArray — 消费面受控命名导出包装（gin-core PrometheusAccessLogger.func7.1
// 0xd145c0 跨包直呼 inArray = 导出包装全量内联展开形态；包装名无二进制
// 痕迹，受控命名如实披露）。
func InArray(s string, arr []string) bool { return inArray(s, arr) }

// inArray — 0xcf9fe0：len 预比（cmp 0x8(%rcx) vs s.len）+ memequal
// （rax=s.ptr, rbx=elem.ptr, rcx=s.len）→ 命中 true / 尽 false。
func inArray(s string, arr []string) bool {
	for _, v := range arr {
		if v == s {
			return true
		}
	}
	return false
}
