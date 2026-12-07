// P07-B30 交付轮测试面（event_log.go 重建件语义测试，同包白盒以直达未导出字段）。
// 依据 P06-B16 冻结报告：FUNC-0xd2f6e0（空事件门/ID 无条件覆盖/append 尾插）、FUNC-0xd2f8a0
// （eventid 比较补投/Atoi 错误忽略→id=0）、FUNC-0xd2f840（整表弃用）。
// 运行性披露：B30 轮声明未运行（P09 go.sum/DEP-082 阻塞口径）；B31 轮起单包测试实证可运行并
// 实际执行（`go test ./app/pkg/r3labs/sse/ -v` 全绿，2026-12-07）。本文件测试体零改动。
// 测试全部限 stdlib；不含凭据/内网地址（§12）。
package sse

import (
	"bytes"
	"strconv"
	"testing"
	"time"
)

// Add 基本路径：非空事件入队，ID 被无条件覆盖为入队序号十进制串（FUNC-0xd2f6e0 @0xd2f71c-0xd2f760），
// timestamp 被盖为 time.Now（非零值）。
func TestEventLogAddAssignsSequentialIDs(t *testing.T) {
	var log EventLog
	for i := 0; i < 3; i++ {
		log.Add(&Event{ID: []byte("preset"), Data: []byte("payload")})
	}
	if len(log) != 3 {
		t.Fatalf("len(log) = %d, want 3", len(log))
	}
	for i, ev := range log {
		if !bytes.Equal(ev.ID, []byte(strconv.Itoa(i))) {
			t.Fatalf("event %d: ID = %q, want %q", i, ev.ID, strconv.Itoa(i))
		}
		if !bytes.Equal(ev.Data, []byte("payload")) {
			t.Fatalf("event %d: Data = %q, want %q", i, ev.Data, "payload")
		}
		if ev.timestamp.Equal(time.Time{}) {
			t.Fatalf("event %d: timestamp not stamped", i)
		}
	}
}

// 空事件门：ID/Data/Event/Retry 四字段全空的事件不入日志（@0xd2f6f7-0xd2f711，Comment 不参与判定）。
func TestEventLogSkipsEmptyEvent(t *testing.T) {
	var log EventLog
	log.Add(&Event{})
	if len(log) != 0 {
		t.Fatalf("len(log) = %d, want 0", len(log))
	}
	// 仅 Comment 非空仍视为空事件（四门不含 Comment）。
	log.Add(&Event{Comment: []byte("c")})
	if len(log) != 0 {
		t.Fatalf("len(log) = %d, want 0 (comment-only event must be skipped)", len(log))
	}
}

// Replay 补投定位（FUNC-0xd2f8a0）：ID 数值 >= subscriber.eventid 的事件按序投递
// subscriber.connection；非数字 ID 经 Atoi 错误忽略路径归 0（@0xd2f903 直用返回值）。
func TestEventLogReplayRespectsSubscriberEventid(t *testing.T) {
	log := EventLog{
		{ID: []byte("0"), Data: []byte("a")},
		{ID: []byte("1"), Data: []byte("b")},
		{ID: []byte("zz"), Data: []byte("c")}, // Atoi 失败 → id=0
		{ID: []byte("5"), Data: []byte("d")},
	}
	t.Run("eventid-1", func(t *testing.T) {
		sub := &Subscriber{eventid: 1, connection: make(chan *Event, 16)}
		log.Replay(sub) // 0 跳过、1 投、zz(0) 跳过、5 投
		var ids []string
		for {
			ev, ok := <-sub.connection
			if !ok {
				t.Fatal("connection closed unexpectedly")
			}
			ids = append(ids, string(ev.ID))
			if len(ids) == 2 {
				break
			}
		}
		if ids[0] != "1" || ids[1] != "5" {
			t.Fatalf("replayed IDs = %v, want [1 5]", ids)
		}
		select {
		case ev := <-sub.connection:
			t.Fatalf("unexpected extra event %q", ev.ID)
		default:
		}
	})
	t.Run("eventid-0-receives-all", func(t *testing.T) {
		sub := &Subscriber{eventid: 0, connection: make(chan *Event, 16)}
		log.Replay(sub) // 全量：0、1、zz(0)、5 均满足 0<=id
		if n := len(sub.connection); n != 4 {
			t.Fatalf("buffered events = %d, want 4", n)
		}
	})
	t.Run("eventid-9-receives-none", func(t *testing.T) {
		sub := &Subscriber{eventid: 9, connection: make(chan *Event, 16)}
		log.Replay(sub)
		if n := len(sub.connection); n != 0 {
			t.Fatalf("buffered events = %d, want 0", n)
		}
	})
}

// Clear 整表弃用（FUNC-0xd2f840）：slice 头清零，本构建零调用方的保留 API。
func TestEventLogClear(t *testing.T) {
	var log EventLog
	log.Add(&Event{Data: []byte("x")})
	log.Add(&Event{Data: []byte("y")})
	log.Clear()
	if len(log) != 0 || cap(log) != 0 {
		t.Fatalf("after Clear: len=%d cap=%d, want 0/0", len(log), cap(log))
	}
}
