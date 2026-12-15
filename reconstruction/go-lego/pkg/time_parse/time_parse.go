// MOD-040 波1（S-20261215-003）asm-first 重建；DWARF decl 行：init.0@16 /
// CSTLayoutString@36（time_parse.go）。cst = *time.Location 全局 0x2262348。
// 16→36 行间距为原始文件中未编译出独立函数的区段（内联族或注释，如实披露
// 未决——本波仅 2 个编译函数，decl 行均为 DWARF 亲读）。
package time_parse

import "time"

var cst *time.Location

// init.0 — 0xa58b00：LoadLocation("Asia/Shanghai")（0x10fb38f 13B 亲读）→
// cst 带写屏障落全局；err 非nil → gopanic(err)（iface→eface itab._type
// 转换形态 0xa58b4f mov 0x8(%rbx) 亲读）。
func init() {
	var err error
	cst, err = time.LoadLocation("Asia/Shanghai")
	if err != nil {
		panic(err)
	}
}

// CSTLayoutString — 0xa58b80：time.Now().In(cst).Format("2006-01-02 15:04:05")
// （布局 19B 0x1101b39 亲读）。nil-cst panic 串 "time: missing Location in
// call to Time.In" = time.Time.In 内联体自带（非源级显式判空）；utcLoc 比对
// +cmove 零 = In→setLoc 语义。
func CSTLayoutString() string {
	return time.Now().In(cst).Format("2006-01-02 15:04:05")
}
