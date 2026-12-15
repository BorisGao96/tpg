// MOD-040 波1（S-20261215-003）asm-first 重建；DWARF decl 行：init@11 /
// RandomColor@14（string_linux.go）。init@11 = `var _ = RandomColor()` 的
// var-init 生成形态（0xc3b000：call RandomColor 后返回值无存储——`_` 弃值
// 保留调用副作用）。
package color

import (
	"fmt"
	"math/rand"
	"strconv"
)

var _ = RandomColor() // 行11 锚：init(0xc3b000) 调用后弃值、零存储

// RandomColor — 0xc3af80 逐段：rand.Intn(0x1000000) → strconv.FormatInt(..,16)
// → convTstring 装箱 → fmt.Sprintf("#%s",..)（格式串 0x10e9b3b 3 字节 "#%s"
// ELF 亲读；无补零——短值输出少于 6 位十六进制为原始形态）。
func RandomColor() string {
	return fmt.Sprintf("#%s", strconv.FormatInt(int64(rand.Intn(0x1000000)), 16))
}
