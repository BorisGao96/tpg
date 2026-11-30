# FUNC-0x7cd000 — `sync/atomic.(*Pointer[net/http.response]).Swap`

## 身份与归类
同 FUNC-0x7ccfa0：sync/atomic.Pointer[net/http.response] 实例，type.go:60；归类勘误同（应为 GO_STDLIB 实例）。宿主 net/http.conn.curReq。

## 行为（E2）
```
nil 检查: TEST byte[RAX],AL
CALL 0x46c500 sync/atomic.SwapPointer    // XCHG（隐式锁）
```
## 编译器前导说明（四个包装共性）
入口处 `MOV R12,[R14+0x20]; TEST; ...; CMP [R12],frame_slot; MOV [R12],RSP`——即 g._panic（Go1.21 g+0x20）非零且 `p.argp`（_panic+0x00，"pointer to arguments of deferred call run during panic"）指向本帧槽位时，把 argp 再锚定为当前 RSP。为编译器生成的 panic-argp 调整序列，非业务逻辑；本二进制共 11 个函数含此前导（本组 4 个原子包装 + main/路由全部 go 语句闭包），行为上仅在 panic 展开栈期间可达。

## 零调用点实证
objdump 全量扫描与 DB 调用图均无调用/入边（go1.21.5 源 curReq 亦无 Swap 调用点）——链接器保留的死泛型实例。重建无需显式恢复。

## CALL 统计
total 2 = 直呼 2（SwapPointer、morestack）。
