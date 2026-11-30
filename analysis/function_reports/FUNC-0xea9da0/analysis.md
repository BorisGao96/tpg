# FUNC-0xea9da0 — `main.main.func3`（关闭钩子 2：DB 关闭）

## 行为（E2）
```
RDX=ctx; srv=X0(+8); logger=X1(+0x10)
repo := srv.Db                       // router.Server+0x10(itab)/+0x18(data)，DWARF 成员 Db @16 = app/internal/pkg/db.Repo
if repo == nil: return               // 0xea9dc5 TEST→JZ 0xeaa079 静默返回
err := repo.<slot1>(recv)            // [itab+0x20]=fun[1]（第一调用）
  err → logger.Error("dbw close err"(0x10fabbd/13), field)  // 0xad2260
  ok  → logger.Info("dbw close success"(0x10ff258/17))      // 0xad2120
err := repo.<slot0>(recv)            // [itab+0x18]=fun[0]（第二调用）
  err → logger.Error("dbr close err"(0x10fabca/13), field)
  ok  → logger.Info("dbr close success"(0x10ff269/17))
```

## 关键结论：运行时空转（E5）
- `*router.Server` 全仓唯一构造点 = NewHTTPServer（main.main 唯一调用者；返回对象仅写 Mux+0x00/0x08）→ **Db/Cache 字段运行期恒 nil** → 本钩子每次关闭都走静默返回分支。
- 静态证据边界：call graph 中 NewHTTPServer 仅 main.main 一条入边（P05/B13 口径），无其他 *router.Server 写入点；"运行时空转"为静态全覆盖推断（构造点唯一 + 字段无赋值 + 钩子 nil 守卫）。
- 语义：消息串 "dbw/dbr close"（write/read 双通道）与 db.Repo 双 slot 调用吻合；slot 名（如 DbrClose/DbwClose）按字母序映射 slot0=Dbr、slot1=Dbw（**推断**——db.Repo 为 runtime.iface，方法名无静态落点，app/internal/pkg/db 包内 0 个函数）。
- 行为影响（P10 对照素材）：优雅关闭不关 DB 连接，依赖进程退出回收。

## CALL 统计
total 11 = 直呼 9 + 间接 2（repo slot1、repo slot0）。
