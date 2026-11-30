# FUNC-0x7cd0c0 — `sync/atomic.(*Pointer[net/http.response]).Load`

## 身份与归类
同组口径（stdlib 泛型实例，type.go:54，归类勘误同）。宿主 net/http.conn.curReq；go1.21.5 (*connReader).closeNotify 经 curReq.Load() 读取（E4）。

## 行为（E2，叶函数）
```
MOV RAX,[RAX]; RET      // 原子读 = 普通对齐读
```
## 编译器前导说明（四个包装共性）
入口处 `MOV R12,[R14+0x20]; TEST; ...; CMP [R12],frame_slot; MOV [R12],RSP`——即 g._panic（Go1.21 g+0x20）非零且 `p.argp`（_panic+0x00，"pointer to arguments of deferred call run during panic"）指向本帧槽位时，把 argp 再锚定为当前 RSP。为编译器生成的 panic-argp 调整序列，非业务逻辑；本二进制共 11 个函数含此前导（本组 4 个原子包装 + main/路由全部 go 语句闭包），行为上仅在 panic 展开栈期间可达。

## 零调用点实证
无调用点/入边（objdump 全量 + DB）；实际 Load 语义在 net/http 调用点内联。重建无需显式恢复。

## CALL 统计
total 0（叶函数，无调用；无 morestack——11 指令内含编译器 argp 前导与 RET）。
