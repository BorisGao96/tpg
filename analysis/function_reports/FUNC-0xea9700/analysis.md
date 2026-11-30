# FUNC-0xea9700 — `main.main`（进程启动序列）

## 初始化顺序（E2，地址逐条；与 P05 entry_trace 932 节点树 1:1 互证）
| 步 | 地址 | 调用 | 说明 |
|---|---|---|---|
| 1 | 0xea972c | `app/configs.Init`(0x8c0640) | 配置装载（全局 0x2261700 被 cache.New 等消费） |
| 2 | 0xea9749 | `env.active` 接口 itab+0x28(slot2) | go-lego pkg/env 全局（0x2263160，.bss 运行期 init 填充）；slot2 返回 string。方法集 {IsDev,IsPro,Value}（function_master 枚举）+ 返回值经 convTstring → **Value()（推断，非 itab 直读）** |
| 3 | 0xea9773/0xea9799 | `runtime.convTstring`×2 | "tpg_common_service"(0x1100765/18) 与 env 值装箱 |
| 4 | 0xea97d1 | `fmt.Sprintf`(0x5001c0) | 格式 "%s[%s]"(0x10eff5c/6) → domain 形如 `tpg_common_service[<env>]` |
| 5 | 0xea9945 | `logger.NewJSONLogger`(0xade660) | [4]Option：WithField.func5(0xeaa560, key="domain"@0x10eff62/6 + domain 值)、WithTimeLayout.func6(0xeaa500, "2006-01-02 15:04:05"@0x1101b39/19)、WithInfoLevel.func7(funcval 0x19bf2f0→0xeaa5e0)、WithSentry.func8(0xeaa4a0, 捕获 2 字 + byte 2)。err→gopanic(0xea9bee 路径) |
| 6 | 0xea997b | defer `main.main.func9(logger)` | 开放编码 defer 槽 [RSP+0x378]/标志 [RSP+0x2f] |
| 7 | 0xea9988 | `router.NewHTTPServer(logger)`(0xea4e00) | err→gopanic(0xea9bdd 路径) |
| 8 | 0xea99a2-0xea9a09 | newobject `*http.Server`(0x10ba800) | `&http.Server{Addr: ":8001"(0x10eb0d3/5), Handler: convI2I(srv.Mux→http.Handler, 类型 0xfa3220)}`（+0x10 itab/+0x18 data） |
| 9 | 0xea9a56 | `runtime.newproc` | **go main.main.func1(httpSrv, logger)**——HTTP 服务 goroutine（main.go:55） |
| 10 | 0xea9a60 | `shutdown.NewHook`(0xea9480) | → `Hook` 接口（DWARF typedef→runtime.iface；hook 结构={ctx}8B） |
| 11 | 0xea9a80-0xea9ba5 | newobject×4 | 关闭钩子 [3]func()(0xf4bcc0)={func2(httpSrv,logger), func3(srv,logger), func4(srv,logger)} |
| 12 | 0xea9bc0 | hook 接口 slot0 | (recv, &[3]func, 3, 3)——**=(*hook).Close**（推断：具体方法 0xea9660 shutdown.go:41 为唯一 func 切片参数方法；调用后阻塞至信号，随后执行钩子——否则 main 返回即进程退出，服务无从运行） |
| 13 | 0xea9bd2 | deferred `func9(logger)` | logger.Sync()（进程退出前） |

## 与 P05 启动树互证结论
P05 entry_trace.json 的 main.main **全部 23 条深度 1 确定边与本 asm 逐地址 1:1 吻合**（configs.Init@0xea972c、convTstring×2@0xea9773/0xea9799、Sprintf@0xea97d1、NewJSONLogger@0xea9945、NewHTTPServer@0xea9988、newobject×4@0xea99a2/0xea9a14/0xea9a87/0xea9ae8、convI2I@0xea99d6、gcWriteBarrier2/4×6、newproc@0xea9a56、NewHook@0xea9a60、gopanic×2@0xea9be9/0xea9bf8、morestack@0xea9c0e）。"932 节点/业务函数仅 10 个、请求期链路经接口分发"的定性成立：本函数新增确认的 3 个接口分发调用（env.Value、hook.Close、deferred func9）均不在确定边上，为预期形态。**修正 1 项**：P05 注释 "runtime.newproc(NewHTTPServer.func1) 服务运行 goroutine" 不准确——func1 为 crontab Redis 同步（见 FUNC-0xea5420），服务运行 goroutine 是 main.main.func1（ListenAndServe :8001）。

## 端口与监听
监听地址 **:8001**（字面量，非配置读取——E2；配置驱动端口未见于本函数，P08 可对照 config 字典核实是否有 server.port 类键被消费）。

## CALL 统计
total 27 = 直呼 24 + 间接 3（env slot2、hook slot0、deferred func9 CALL RSI/RDX）。
