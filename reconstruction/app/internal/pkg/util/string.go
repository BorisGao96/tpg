// Reconstruction of app/internal/pkg/util — string.go 增量面（P07-B40 W2 前置追加，新文件追加，
// 既有 common.go 零字节改动）。
//
// String — interface{} → string 取值助手（MOD-009 增量函数；DWARF abstract DIE 0x826c42，
// decl_file common.go、decl_line 36）。全量内联函数：nm/ELF 符号表无独立符号（107 处内联副本，
// 独立体被链接器死码消除——与 code.Text 同机制先例）。本文件为 P07-B40 W2
// getModelParam（FUNC-0xe16380）三处内联消费（call_line 3217/3226/3059）的依赖前置。
//
// 依据与口径（asm-first，三处内联副本逐段互证）：
//   - 局部变量表（abstract DIE 0x826c6f/0x826c7e/0x826c88）：inputStr string @37 /
//     val interface{} @42 / val2 interface{} @47——函数体行 36-49 的骨架证据。
//   - string 直通分支：FUNC-0xe16380 0xe1713e-0xe171e5（hash 0x778cdb8 + itab==0xf3a4c0
//     → ptr/len 直取）与 0xe179fe-0xe17a52、0xe18b05-0xe18b7f 同构三副本。
//   - []interface{} 连接分支：0xe17db6-0xe17ef1 / 0xe17b34-0xe17c60 / 0xe18c21-0xe18d51
//     三副本逐指令同构——元素 string 直连（concatstring2 0x459480 累加，无分隔符）；
//     元素为 map[string]interface{}（hash 0x38a195a4 + itab 0xf8c800，mapiterinit
//     0x4141c0/mapiternext 0x414460）时迭代 value、string 值同序累加。
//   - 其余类型（含 nil Content）→ "" 零值（三副本 XOR 清空直证）。
//
// R-state：R06（类型/函数面；消费方 getModelParam 三处 + 全二进制 107 内联点）。
//
// §12 注记：本文件不含凭据/内网地址。
package util

// common.go:36 — interface{} → string 取值助手（全量内联，DWARF 0x826c42 直证）。
// string 输入恒等返回；[]interface{} 元素按序连接（string 元素直连；map[string]interface{}
// 元素迭代 value 连接 string 值）；其余类型返回 ""。
func String(param interface{}) string {
	inputStr, ok := param.(string) // 37（内联副本 hash/itab 双判直证）
	if ok {
		return inputStr
	}
	switch val := param.(type) { // 42
	case []interface{}:
		rst := ""
		for _, val2 := range val { // 47
			if s, ok2 := val2.(string); ok2 {
				rst += s // concatstring2 0x459480 累加（无分隔符）
				continue
			}
			if m, ok3 := val2.(map[string]interface{}); ok3 { // hash 0x38a195a4/itab 0xf8c800
				for _, v := range m {
					if s2, ok4 := v.(string); ok4 {
						rst += s2
					}
				}
			}
		}
		return rst
	}
	return "" // 其余类型（含 nil）零值
}
