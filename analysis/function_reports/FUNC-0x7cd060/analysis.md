# FUNC-0x7cd060 — `sync/atomic.(*Pointer[net/http.response]).Store`

## 身份与归类
同组口径（stdlib 泛型实例，type.go:57，归类勘误同）。宿主 net/http.conn.curReq；go1.21.5 conn.serve 在请求前后各 Store 一次（E4）。

## 行为（E2）
```
nil 检查: TEST byte[RAX],AL
CALL 0x46c4c0 sync/atomic.StorePointer
```
## 编译器前导说明（四个包装共性）
入口处 `MOV R12,[R14+0x20]; TEST; ...; CMP [R12],frame_slot; MOV [R12],RSP`——即 g._panic（Go1.21 g+0x20）非零且 `p.argp`（_panic+0x00，"pointer to arguments of deferred call run during panic"）指向本帧槽位时，把 argp 再锚定为当前 RSP。为编译器生成的 panic-argp 调整序列，非业务逻辑；本二进制共 11 个函数含此前导（本组 4 个原子包装 + main/路由全部 go 语句闭包），行为上仅在 panic 展开栈期间可达。

## 零调用点实证
独立副本无任何调用点/入边（objdump 全量 + DB）；实际 Store 语义由 net/http 调用点的内联实现承担。重建无需显式恢复。

## CALL 统计
total 2 = 直呼 2（StorePointer、morestack）。
