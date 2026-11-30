# FUNC-0xea9c20 — `main.main.func4`（关闭钩子 3：cache 关闭）

## 行为（E2）
```
RDX=ctx; srv=X0(+8); logger=X1(+0x10)
repo := srv.Cache                     // router.Server+0x20(itab)/+0x28(data)，DWARF 成员 Cache @32 = app/internal/pkg/cache.Repo
if repo == nil: return                // 0xea9c42 TEST→JZ 0xea9d85 静默返回
err := repo.<slot1>(recv)             // [itab+0x20]=fun[1]
  err → logger.Error("cache close err"(0x10fcb8b/15), field)    // 0xad2260
  ok  → logger.Info("cache close success"(0x1101b4c/19))        // 0xad2120
```

## 关键结论
1. 与 func3 同因：`router.Server.Cache` 无任何赋值点 → **运行时空转**。
2. slot1 方法名：cache.Repo 方法集字母序 Client(0)/Close(1)/Del(2)…（function_master 枚举 26 方法）→ slot1=**Close**（推断）；"cache close" 消息串直证语义。
3. cache.Repo 具体实现 `cacheRepo{rclient, wclient}`（DWARF）——读/写双 redis 客户端结构，Close 未被运行期调用。
4. 行为影响（P10 素材）：优雅关闭不关 Redis 连接。

## CALL 统计
total 6 = 直呼 5 + 间接 1（repo slot1）。
