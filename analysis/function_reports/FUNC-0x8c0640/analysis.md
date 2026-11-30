# FUNC-0x8c0640 — `configs.Init`（配置装载主编排）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func Init()`（DWARF：void app/configs.Init(void)；Golang stacktrace: func app/configs.Init()） |
| 源位 | configs.go:212（DWARF） |
| 指令数 | 121（entry 0x8c0640，body_end(excl) 0x8c084a，body 522B；master pclntab 槽位 544B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | main.main @0xea972c（DB CALL_DIRECT 入边=1，唯一直接调用方） |
| 出边 | 15 条全 CALL_DIRECT |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
func Init() {
    configfile := flag.String("configfile", "/var/cmconfig/configs.toml",
        "the configurations of app, default: /etc/app/config.toml")        // 0x8c0680
    configtype := flag.String("configtype", "toml",
        "the configurations type of app, eg: toml, yaml, json, default: toml") // 0x8c06ba
    flag.Parse(os.Args[1:])                                               // 0x8c0702；len(os.Args)<1 → runtime.panicSliceB @0x8c0835
    if *configfile != "" { viper.SetConfigFile(*configfile) }             // 内联存 v.configFile(v+0x60) @0x8c0707-0x8c073c
    if *configtype != "" { viper.SetConfigType(*configtype) }             // 内联存 v.configType(v+0x70) @0x8c0740-0x8c0775
    if err := v.ReadInConfig(); err != nil { panic(err) }                 // 0x8c0780；panic @0x8c0829
    if err := v.Unmarshal(config); err != nil { panic(err) }              // 0x8c07b1；panic @0x8c0820
    if err := checkConfigValidation(); err != nil { panic(err) }          // 0x8c07c0；panic @0x8c0813
    v.WatchConfig()                                                       // 0x8c07d2
    v.OnConfigChange(Init.func1)                                          // 内联：静态 funcval 0x19bf308 存 v.onConfigChange(v+0x188) @0x8c07f9
}
```
- 全局：viper 单例 `v` = github.com/spf13/viper.v @0x2261ae8；配置对象全局 `config` = app/configs.config @0x2261700（symtab 28765，8B 指针）。
- `v.Unmarshal(config)` 实参 iface{type=*configs.Config @0xf0caa0（elem 类型描述符 0x1085240）, data=config}（0x8c07a3 `LEA RBX,[0xf0caa0]`，opts 切片 nil）。
- panic 值为 error 接口，转 any 后 gopanic（itab→_type + data，伪代码 E2 直证）；三个 panic 位点 0x8c0813/0x8c0820/0x8c0829。
- OnConfigChange 为小方法，被编译器内联成对 v+0x188 的直接 funcval 存储；funcval 内容 0x8c08c0（rodata 直读自证）= FUNC-0x8c08c0（Init.func1）。

## 配置结构对照表（P08 config_dictionary 素材）
`configs.Config`（608B）布局与 mapstructure 标签，全部自 DWARF（@0x10189a）恢复；`original/tpg_common_service.json`（47712B）顶层 32 键与 Config **零交集**（对照列均无）：

| 字段 | 偏移 | 类型 / mapstructure 子键 | tpg_common_service.json |
|---|---|---|---|
| MySQL | 0 | struct{Read,Write{addr,user,pass,name}; Base{maxOpenConn,maxIdleConn int, connMaxLifeTime time.Duration}}（read/write/base） | 无 |
| Redis | 152 | struct{Read,Write RedisConfig{addr,pass string, db,maxRetries,poolSize,minIdleConns int, dialTimeout int64}}（read/write） | 无 |
| JWT | 312 | struct{Secret string(secret), ExpireDuration time.Duration(expireDuration)} | 无 |
| Prometheus | 336 | PrometheusConfig{Appname, WatchPath []string, Buckets []float64, MetricsPath}（88B，无标签→默认小写匹配） | 无 |
| Sentry | 424 | SentryConfig{Dsn string}（16B） | 无 |
| ApiConfig | 440 | struct{RobotApi(robot_api), IpAddressApi(ip_address_api)} | 无 |
| Trans | 472 | TransConfig{Api, BusinessCode, MerchantId, UseAccount}（80B，无标签） | 无 |
| ConfigExt | 552 | struct{CnfFile(cnf_file), ImgCnfFile(img_cnf_file) string} | 无（字段值为外部配置文件路径） |
| ReversProxy | 584 | []ReverseConfig{Name, Endpoint, Hosts map[string]string, Maps}（64B 项） | 无 |

ext 链：`tpg_common_service.json` 的 32 个顶层键与 `configs.ConfigExtCnfFile`（512B，44 字段，DWARF @0x16b93f）逐键一一对应（uni_sensitive_ability→UniSensitiveAbility、model_dispatch→ModelDispatch、tpm_switch_level→TpmSwitchLevel 等 32/32；二进制中不存在 "tpg_common_service.json" 文件名字面量，唯一 "tpg_common_service" 串 @0x1100765 由 main.main 用于 fmt.Sprintf("%s[%s]")（非文件名装配））。判定：**tpg_common_service.json 是 ConfigExt.CnfFile 指向的 ext 配置文件**（结构与部署文件形状 32/32 吻合），viper 主配置由 --configfile（默认 /var/cmconfig/configs.toml，configtype 默认 toml）装载进 Config。ext 配置的解析函数不在本组 6 函数内（见未决）。

## 消费方关系（configs.config 全局直接 DATA 引用，DB references v1.2）
| 消费方 | 关系 |
|---|---|
| app/internal/pkg/cache.New（×2 引用） | New 装配期读取 config |
| app/internal/pkg/config.GetCnf（FUNC-0xd17160） | 跨包访问器（其余包经此取配置） |
| app/internal/router.NewHTTPServer | HTTP 服务装配期读取 |
| main.main | 装配链读取（0xea9865） |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 两个 flag 定义 | 0x8c0680 / 0x8c06ba（flag.(*FlagSet).String，串名 10B×2） |
| os.Args[1:] 切片与越界 panic | 0x8c06c7-0x8c0702；panicSliceB @0x8c0835 |
| SetConfigFile/SetConfigType 内联存储 | v+0x60 @0x8c073c；v+0x70 @0x8c0775 |
| Unmarshal 的 iface 类型字 | 0x8c07a3 `LEA RBX,[0xf0caa0]` |
| OnConfigChange funcval | 0x8c07f9 `LEA RAX,[0x19bf308]` → `MOV [RCX+0x188],RAX` |

## 未决问题
1. ConfigExt.CnfFile/ImgCnfFile 指向的 ext 配置解析/加载函数（ConfigExtCnfFile 全局写入方）不在本组范围，建议登记为 P08 config_dictionary 任务线索（feature：按结构形状与部署文件 32/32 对照判定，运行时装载函数待证）。
2. viper 字段偏移 0x60(configFile)/0x70(configType)/0x188(onConfigChange) 来自 Ghidra DWARF 应用类型，viper 具体版本号以 dependencies 表（DEP 登记）为准，本报告不重复声明。
3. 主配置文件（configs.toml 形状）未随仓库提供；MySQL/Redis/JWT 等键的观察值缺失，P08 需按"配置文件中出现键≠运行时使用"规则仅登记代码侧消费。

## 证据分级
E1 ELF 字符串/符号（flag 串、app/configs.config、viper.v、tpg_common_service 串）；E2 asm/伪代码逐坐标；E3 DB 调用边+references；E5 DWARF 结构+部署 JSON+ELF 数据直读交叉。
