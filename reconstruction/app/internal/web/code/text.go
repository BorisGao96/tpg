// Reconstruction of app/internal/web/code — B40 前置追加（MOD-012 增量面，新文件追加，
// 既有 code.go 零字节改动）。
//
// Text — 错误码文案查询访问器（P07-B40 实施轮独立取证补全，MOD-012 原登记面遗漏）：
//
//   - DWARF abstract DIE 0x3169d7：app/internal/web/code.Text，DW_AT_inline=1，
//     decl_line 841（code.go:841），形参 code（int）；
//   - 全量内联形态：nm/ELF 符号表无独立函数符号（38+ 调用点全部内联展开，独立体被
//     链接器死码消除——与 code.Text 同机制的先例：DIE 保留、符号消失）；
//   - 内联副本直证：chat_service.getErrorEventDataFromErrCode FUNC-0xe18fe0
//     call_line 3304（DWARF 0x3169d7 抽象源）；chat_service.preReportUse FUNC-0xdff2e0
//     0xdff6fe..0xdffd0f 六处、getModelParam FUNC-0xe16380 0xe16bf9 等共 212 读点
//     （references.jsonl.gz 对全局 codeText@0x2262398 的 READ 引用面）；
//   - 机器行为：mapaccess1_fast64(0x416540) 直读全局 codeText（hmap @0x2262398，
//     map[int]string 类型 0xf8f2c0），缺键返回 string 零值 ""（FUNC-0xe18fe0 asm
//     0xe19002-0xe19018 直证）。
//
// 未决：真实函数体内是否含额外分支不可考（全部调用点内联展开、独立体不存在）——
// 按 mapaccess1 语义落码 `return codeText[code]`，与 38+ 内联副本机器形态一致。
//
// §12 注记：本文件不含凭据/内网地址；文案表内容见 code.go（MOD-012 既有面）。
package code

// code.go:841 — 错误码 → 中文文案（缺键空串）。全量内联（DWARF 0x3169d7 直证）。
func Text(code int) string {
	return codeText[code]
}
