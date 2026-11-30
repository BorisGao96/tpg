# FUNC-0x8c08c0 — `configs.Init.func1`（viper 热重载闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(e fsnotify.Event)`（DWARF 原型：void Init.func1(github.com/fsnotify/fsnotify.Event e)；闭包） |
| 源位 | configs.go:233（DWARF；位于 Init 212 与 checkConfigValidation 241 之间，与 Init 内定义位置一致） |
| 指令数 | 22（entry 0x8c08c0，body_end(excl) 0x8c090d，body 77B；master pclntab 槽位 96B，两口径并存） |
| 调用方 | DB 0 直接边——经静态 funcval 0x19bf308 由 Init 内联写入 viper.onConfigChange（v+0x188），fsnotify 事件触发时由 viper WatchConfig 回调链间接调用（funcval 装配实证，同 B6/B8 wrapper 口径） |
| 出边 | 3 条 CALL_DIRECT：viper.(*Viper).Unmarshal / runtime.gopanic / morestack_noctxt |

## 语义（伪源码重建；E5）
```go
v.OnConfigChange(func(e fsnotify.Event) {   // configs.go:233
    if err := v.Unmarshal(config); err != nil {
        panic(err)
    }
})
```
- 闭包身份自证：静态 funcval @0x19bf308 的首 qword = 0x8c08c0（ELF rodata 直读），无捕获上下文（funcval 仅 8B 函数指针，无闭包环境字；asm 中亦无 [RAX+8] 环境读取）。
- 函数体与 Init 主体共享同一段 Unmarshal 调用形态：RCX=[0x2261700]（config 全局）、RBX=0xf0caa0（*configs.Config 类型字）、opts=nil（0x8c08ce-0x8c08e7）——热重载路径与启动路径写同一个全局 config。
- 错误语义：err 转 any（itab→_type + data）后 gopanic（0x8c0900）。**不重跑 checkConfigValidation**：配置文件变更后的热重载只做 Unmarshal+panic，校验闸只在启动路径生效——重建时须保持此不对称。
- 热重载链：Init: WatchConfig() → viper 内部 fsnotify 监听 → 配置文件变更事件 → onConfigChange(v+0x188) 即本闭包 → 全局 config 被替换为新解析值。消费方（cache.New / config.GetCnf / NewHTTPServer / main.main）读同一全局指针，热重载对他们立即可见。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| funcval 目标 | ELF rodata 0x19bf308 → qword 0x8c08c0 |
| config 全局读取 | 0x8c08ce `MOV RCX,[0x2261700]` |
| Unmarshal 调用 | 0x8c08ea `CALL 0x8bc8c0` |
| panic 闸 | 0x8c0900 `CALL 0x43cbc0`（gopanic） |

## 未决问题
1. viper WatchConfig→fsnotify 事件→回调的分发属第三方库内部（viper 识别版本即止，AGENTS §5，不做函数级恢复）。

## 证据分级
E2 asm/伪代码逐坐标；E3 DB 调用边（0 直接入边=funcval 装配实证）；E5 rodata funcval 直读 + DWARF 原型 + 与 Init 主体调用形态一致性交叉。
