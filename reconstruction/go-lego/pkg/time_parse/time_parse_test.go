package time_parse

import (
	"os"
	"os/exec"
	"testing"
	"time"
)

// CSTLayoutString 正向：形状 + CST 偏移钉扎。解析输出（无时区布局 → 按
// UTC 解读）与 now 的 unix 差 ≈ +8h——证明 In(cst) 偏移确实落位（0xa58b80
// utcLoc 比对 + ext 调整内联形态的行为面）。
func TestCSTLayoutStringShapeAndOffset(t *testing.T) {
	got := CSTLayoutString()
	parsed, err := time.Parse("2006-01-02 15:04:05", got)
	if err != nil {
		t.Fatalf("output %q not parseable by CST layout: %v", got, err)
	}
	now := time.Now()
	diff := parsed.Sub(now)
	wantDiff := 8 * time.Hour
	if d := diff - wantDiff; d < -5*time.Second || d > 5*time.Second {
		t.Fatalf("CST offset drift: parsed-now = %v, want ~8h±5s", diff)
	}
}

// init.0 面板钉扎：包 init 已将 cst 装为 Asia/Shanghai——经 In(cst) 的
// 输出在任意时刻满足偏移 8h（上一测试）；此处再钉 cst 非零（nil 会走
// time.Time.In 内联 panic 面）。
func TestInitLoadedLocation(t *testing.T) {
	if cst == nil {
		t.Fatal("init must have loaded cst")
	}
	if cst.String() != "Asia/Shanghai" {
		t.Fatalf("cst = %q want Asia/Shanghai", cst.String())
	}
}

// TZ 中立偏移钉扎（子进程 TZ=UTC）：In(cst) 强制 +8h 与进程时区无关；
// 去掉 In 的实现（time.Now().Format）在 TZ=UTC 下偏移漂移为 0h 必被本
// 测试抓住——防在 TZ=Asia/Shanghai 主机上 In 缺失不可观测。
func TestCSTOffsetTZNeutralSubprocess(t *testing.T) {
	if os.Getenv("M040_TZ_UTC") != "1" {
		cmd := exec.Command(os.Args[0], "-test.run", "^TestCSTOffsetTZNeutralSubprocess$")
		cmd.Env = append(os.Environ(), "M040_TZ_UTC=1", "TZ=UTC")
		out, err := cmd.CombinedOutput()
		if err != nil {
			t.Fatalf("TZ=UTC replay failed:\n%s", out)
		}
		return
	}
	got := CSTLayoutString()
	parsed, err := time.Parse("2006-01-02 15:04:05", got)
	if err != nil {
		t.Fatalf("output %q not parseable: %v", got, err)
	}
	diff := parsed.Sub(time.Now())
	if d := diff - 8*time.Hour; d < -5*time.Second || d > 5*time.Second {
		t.Fatalf("TZ=UTC offset drift: parsed-now = %v, want ~8h±5s", diff)
	}
}
