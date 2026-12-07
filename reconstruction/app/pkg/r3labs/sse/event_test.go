// P07-B29 交付轮测试面（event.go 重建件语义测试，同包白盒以直达未导出函数）。
// 依据 P06-B16 冻结报告：FUNC-0xd2f3a0（五路终结符/nlen 选择/零匹配 quirk）、FUNC-0xd31e80
// （SplitFunc 三段契约：边界切事件/EOF 尾包/请求更多）、FUNC-0xd2f5a0（错误归一化：
// io.EOF 与 context.Canceled → io.EOF，其余透传）、FUNC-0xd2f200（工厂封装）。
// 运行性披露：B30 轮声明未运行（P09 go.sum/DEP-082 阻塞口径）；B31 轮起单包测试实证可运行并
// 实际执行（`go test ./app/pkg/r3labs/sse/ -v` 全绿，2026-12-07）。本文件测试体零改动。
// 测试全部限 stdlib；不含凭据/内网地址（§12）。
package sse

import (
	"context"
	"errors"
	"io"
	"strings"
	"testing"
)

// containsDoubleNewline 五路终结符逐一钉扎（FUNC-0xd2f3a0 字面量表：\r\r=2/\n\n=2/\r\n\n=3/
// \n\r\n=3/\r\n\r\n=4，最早者胜跨风格混合；零匹配 → (-1,4)，minPos 与折叠保留的 crlfcrlf
// 同为 -1 相等成立 @0xd2f537）。
func TestContainsDoubleNewlineTerminators(t *testing.T) {
	cases := []struct {
		name     string
		data     string
		wantPos  int
		wantNlen int
	}{
		{"cr-cr", "\r\r", 0, 2},
		{"cr-cr-later", "a\rb\r\r", 3, 2},
		{"lf-lf", "\n\n", 0, 2},
		{"lf-lf-later", "ab\n\nc", 2, 2},
		{"crlf-lf", "\r\n\n", 0, 3},
		{"crlf-lf-later", "ab\r\n\n", 2, 3},
		{"lf-crlf", "\n\r\n", 0, 3},
		{"lf-crlf-later", "ab\n\r\n", 2, 3},
		{"crlf-crlf", "\r\n\r\n", 0, 4},
		{"crlf-crlf-later", "ab\r\n\r\nc", 2, 4},
		{"earliest-lf-over-crlfcrlf", "ab\n\ncd\r\n\r\n", 2, 2},
		{"earliest-crlfcrlf-over-lf", "ab\r\n\r\ncd\n\n", 2, 4},
		{"earliest-crcr", "a\r\rbc\r\n\n", 1, 2},
		{"earliest-crlflf", "a\r\n\nbc\r\r", 1, 3},
		{"earliest-lfcrlf", "a\n\r\nbc\n\n", 1, 3},
		{"none", "abc", -1, 4},
		{"empty", "", -1, 4},
	}
	for _, tc := range cases {
		pos, nlen := containsDoubleNewline([]byte(tc.data))
		if pos != tc.wantPos || nlen != tc.wantNlen {
			t.Errorf("%s: containsDoubleNewline(%q) = (%d, %d), want (%d, %d)",
				tc.name, tc.data, pos, nlen, tc.wantPos, tc.wantNlen)
		}
	}
}

// 事件切分：token 为终结符前的原始字节（行尾换行保留在 token 内，仅双换行分隔被 advance
// 跳过）；EOF 无分隔的剩余字节整体作末 token（FUNC-0xd31e80 EOF 尾包路径 @0xd31f0b-0xd31f27），
// 随后错误归一化返回 io.EOF。
func TestReadEventSplitting(t *testing.T) {
	// "a\r\n\r\nb\n\nc"：crlfcrlf@1(nlen 4) → "a"；lflf@1(nlen 2) → "b"；EOF 尾包 → "c"。
	r := NewEventStreamReader(strings.NewReader("a\r\n\r\nb\n\nc"), 4096)
	want := []string{"a", "b", "c"}
	for i, w := range want {
		got, err := r.ReadEvent()
		if err != nil {
			t.Fatalf("event %d: ReadEvent() err = %v, want nil", i, err)
		}
		if string(got) != w {
			t.Fatalf("event %d: ReadEvent() = %q, want %q", i, got, w)
		}
	}
	if got, err := r.ReadEvent(); err != io.EOF {
		t.Fatalf("after last event: ReadEvent() = (%q, %v), want (_, io.EOF)", got, err)
	}
}

// 分隔符消费：CRLF/LF 两式双换行终结符（\r\n\r\n、\n\n）均被识别且被 advance 整体消费，
// 事件载荷不含行尾字节（FUNC-0xd2f3a0 报告：五路终结符按行风格各自匹配，不归一）。
func TestReadEventLineEndingFidelity(t *testing.T) {
	r := NewEventStreamReader(strings.NewReader("ev1\r\n\r\nev2\n\n"), 4096)
	got1, err := r.ReadEvent()
	if err != nil || string(got1) != "ev1" {
		t.Fatalf("first: ReadEvent() = (%q, %v), want (%q, nil)", got1, err, "ev1")
	}
	got2, err := r.ReadEvent()
	if err != nil || string(got2) != "ev2" {
		t.Fatalf("second: ReadEvent() = (%q, %v), want (%q, nil)", got2, err, "ev2")
	}
	if _, err := r.ReadEvent(); err != io.EOF {
		t.Fatalf("third: err = %v, want io.EOF", err)
	}
}

// errorReader — 数据耗尽后恒返 err 的注入式 Reader（测试辅助，非重建对象）。
type errorReader struct {
	data []byte
	err  error
}

func (r *errorReader) Read(p []byte) (int, error) {
	if len(r.data) > 0 {
		n := copy(p, r.data)
		r.data = r.data[n:]
		return n, nil
	}
	return 0, r.err
}

// 错误归一化（FUNC-0xd2f5a0 @0xd2f653-0xd2f69b）：io.EOF → io.EOF；context.Canceled 被吞
// 改写为 io.EOF（语义要点）；其余错误原样透传（同一 error 实例）。Canceled 携带未消费数据
// 时，闭包 EOF 尾包路径先交出剩余 token（SplitFunc 契约），下一次 ReadEvent 才返回 io.EOF。
func TestReadEventErrorNormalization(t *testing.T) {
	t.Run("eof-empty", func(t *testing.T) {
		r := NewEventStreamReader(&errorReader{err: io.EOF}, 4096)
		if got, err := r.ReadEvent(); err != io.EOF || got != nil {
			t.Fatalf("ReadEvent() = (%v, %v), want (nil, io.EOF)", got, err)
		}
	})
	t.Run("canceled-without-data", func(t *testing.T) {
		r := NewEventStreamReader(&errorReader{err: context.Canceled}, 4096)
		if got, err := r.ReadEvent(); err != io.EOF || got != nil {
			t.Fatalf("ReadEvent() = (%v, %v), want (nil, io.EOF)", got, err)
		}
	})
	t.Run("canceled-with-pending-data", func(t *testing.T) {
		r := NewEventStreamReader(&errorReader{data: []byte("tail"), err: context.Canceled}, 4096)
		got, err := r.ReadEvent()
		if err != nil || string(got) != "tail" {
			t.Fatalf("first ReadEvent() = (%q, %v), want (%q, nil)", got, err, "tail")
		}
		if got, err := r.ReadEvent(); err != io.EOF || got != nil {
			t.Fatalf("second ReadEvent() = (%v, %v), want (nil, io.EOF)", got, err)
		}
	})
	t.Run("passthrough", func(t *testing.T) {
		boom := errors.New("scan boom")
		r := NewEventStreamReader(&errorReader{err: boom}, 4096)
		got, err := r.ReadEvent()
		if got != nil || err != boom {
			t.Fatalf("ReadEvent() = (%v, %v), want (nil, %v)", got, err, boom)
		}
	})
}
