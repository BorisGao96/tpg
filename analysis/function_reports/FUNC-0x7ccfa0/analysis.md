# FUNC-0x7ccfa0 — `sync/atomic.(*Pointer[net/http.response]).CompareAndSwap`

## 身份与归类
sync/atomic.Pointer[T] 泛型方法实例（T=net/http.response，pclntab 名直证；DWARF=sync/atomic/type.go:63）。**function_master 现归 PROJECT_BUSINESS/package main，应为 GO_STDLIB 泛型实例（实例化归属 net/http）——归类勘误待登记**。宿主字段（E4，go1.21.5 server.go 交叉）：`net/http.conn.curReq atomic.Pointer[response]`（服务端连接当前响应指针）。

## 行为（E2，objdump 复核）
```
nil 检查: TEST byte[RAX],AL（接收者解引用防护）
CALL 0x46c540 sync/atomic.CompareAndSwapPointer   // runtime/atomic_pointer.go:106（LOCK CMPXCHG）
```
## 编译器前导说明（四个包装共性）
入口处 `MOV R12,[R14+0x20]; TEST; ...; CMP [R12],frame_slot; MOV [R12],RSP`——即 g._panic（Go1.21 g+0x20）非零且 `p.argp`（_panic+0x00，"pointer to arguments of deferred call run during panic"）指向本帧槽位时，把 argp 再锚定为当前 RSP。为编译器生成的 panic-argp 调整序列，非业务逻辑；本二进制共 11 个函数含此前导（本组 4 个原子包装 + main/路由全部 go 语句闭包），行为上仅在 panic 展开栈期间可达。

## 零调用点实证（死实例）
- 全二进制反汇编扫描（objdump -d 全量）：**无任何 CALL 以 0x7ccfa0 为目标**；
- DB v1.2 确定调用图：**无入边**（仅自身出边 2 条：CompareAndSwapPointer、morestack）；
- go1.21.5 源中 curReq 无 CompareAndSwap 调用点。
结论：本函数为链接器保留的泛型实例死代码；curReq 的实际原子操作发生在 net/http 内联点（conn.serve 的 Store×2、closeNotify 的 Load，E4）。重建工程无需显式恢复本函数（stdlib 泛型随类型自然产生）。

## CALL 统计
total 2 = 直呼 2（CompareAndSwapPointer、morestack 0x471de0）。
