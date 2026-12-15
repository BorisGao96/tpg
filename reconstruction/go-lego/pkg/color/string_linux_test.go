package color

import (
	"regexp"
	"testing"
)

// RandomColor 正向：0xc3af80 形态 = "#"+FormatInt(Intn(0x1000000),16)——
// 无补零，输出形状 ^#[0-9a-f]{1,6}$（24bit 上界内最短 1 位）。
var colorRe = regexp.MustCompile(`^#[0-9a-f]{1,6}$`)

func TestRandomColorShape(t *testing.T) {
	for i := 0; i < 200; i++ {
		got := RandomColor()
		if !colorRe.MatchString(got) {
			t.Fatalf("RandomColor() = %q, want ^#[0-9a-f]{1,6}$", got)
		}
	}
}

// 上界钉扎：Intn(0x1000000) 值域 [0,0xffffff)——格式化值 < 0x1000000。
func TestRandomColorRange(t *testing.T) {
	for i := 0; i < 200; i++ {
		got := RandomColor()
		if got == "#1000000" || len(got) > 7 {
			t.Fatalf("RandomColor() = %q exceeds Intn(0x1000000) range", got)
		}
	}
}

// var _ = RandomColor() 生成 init 的存在性：包导入即触发（init 调用后弃值
// 零存储，无可观测状态——间接钉扎=本文件能编译运行且 RandomColor 已在
// init 时被调用过一次，不改变行为面，如实披露无独立断言面）。
func TestInitFaceRuns(t *testing.T) {
	_ = RandomColor()
}
