// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe89140 — `middleware.(*middleware).updateParamByBrowser.func1`（goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(idx int, url string)`；闭包捕获（RDX 指向）：+0x8=wg、+0x10/0x18=urlContent slice、+0x28=m、+0x30/0x38=c(tab/data)、+0x40=rstLen *int、+0x48=urlCnt int |
| 源位 | middle_process_browser.go:117（DWARF） |
| 指令数 | 84（entry 0xe89140，body_end(excl) 0xe892a6，body 358B；master 槽位 384B，两口径并存） |
| 调用方 | func2 trampoline（间接）；下游 getUrlContent 0xe89320 @0xe89207（rel32 自证 ✓） |

## 语义（伪源码重建；asm+伪代码一致）
```go
for 生成的闭包（每个 URL 一个）:
func(idx int, url string) {
    defer wg.Done()                      // :123 → func1.2（open-coded defer，注册@0xe8919f）
    defer func(){ if err:=recover(); err!=nil { zap.S().Error(string(debug.Stack())) } }()  // :118 → func1.1（注册更早，后行）
    budget := *rstLen / urlCnt           // 0xe891d8 MOV RAX,[rstLen]；0xe891e0 TEST R10(urlCnt),0→0xe8926d panicdivide(0x43b6a0)；0xe891ef IDIV
    content := m.getUrlContent(c, url, budget)  // 0xe89207 CALL 0xe89320（实参整理 0xe891f2-0xe89204：RAX=m,RBX=c.tab,RCX=c.data,RDI=url.ptr,RSI=url.len,R8=budget）
    urlContent[idx] = content            // 0xe89216 边界检查 idx<len；0xe89224/0xe89242 写 ptr/len（WriteBarrier2）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| panicdivide 守卫 | 0xe891c0 TEST R10,R10；JZ 0xe8926d→CALL 0x43b6a0 |
| 预算除法 | 0xe891d8-0xe891f2（*rstLen / urlCnt，IDIV） |
| defer 注册 | 0xe89188 deferrec 0x19bfc98；0xe8919f LEA 0xe892c0（func1.2 funcval）+X0=wg |
| defer 触发序 | 0xe89246 置标志1→0xe8924b CALL func1.2（wg.Done 先行）→0xe8925a CALL 0xea1620（func1.1 recover 后行，LIFO ✓） |
| 写结果 | 0xe8921b SHL RDX,0x4（16B/元素）；0xe89224 MOV [RCX+RDX+8],RBX(len)；0xe89242 MOV [RCX+RDX],RAX(ptr) |

## 未决问题
1. 并发写不相交下标的内存模型安全性 → 同父函数未决 3（P10）。

## 证据分级
E2 asm/伪代码逐坐标；E3 funcval 间接边（CALL_COMPUTED 候选，12 条）；E5 asm+伪代码一致。
