// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::New
// function_id: FUNC-0xea02e0
# FUNC-0xea02e0 — `middleware.New`（模块注册构造器：仓库装配+接口返回）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func New(logger *zap.Logger, cache cache.Repo) middleware.Middleware` |
| 源位 | middleware.go:124 |
| 指令数 | 336（entry 0xea02e0，排他端 0xea0919，body 1593B；master 槽位 1600B 含对齐填充，两口径并存） |
| 调用方 | DB **1 条入边：FUNC-0xea4e00（NewHTTPServer）@0xea5319** ——与 P05 route_registration_evidence 步骤 3（middleware.New 存入 resource+0x38/0x40，store 0xea5323/0xea5340）直接互证（call 在 0xea5319，紧邻 store） |
| 出边 | 41 直呼（12×newobject+duffcopy/duffzero/gcWriteBarrier）==asm E8 清单 |

## 语义（伪源码重建；反编译一致 E5）
```go
func New(logger *zap.Logger, cache cache.Repo) middleware.Middleware {
    admRepo1 := &adm_manage_api_repo.Repo{cache: cache}        // newobject 0xfc7720@0xea0310
    admRepo2 := &adm_manage_api_repo.Repo{cache: cache}        // @0xea0350（**独立第二实例**）
    soTok      := &so_model_tokenize_repo.Repo{admManageApi: admRepo1}     // 0xfc7fa0@0xea0390
    gpu        := &gpu_usage_api_repo.Repo{cache: cache, admManageApi: admRepo1}  // 0xfeef60@0xea03cc
    promptTpl  := &adm_manage_api_repo.Repo{cache: cache}      // @0xea0440（第三实例）
    soModel    := &so_model_repo.Repo{cache: cache, admManageApi: admRepo1}     // 0xfee920@0xea047b
    datasets   := &datasets_repo.Repo{cache: cache}            // 0xfc7ba0@0xea04e7
    searchApi  := &search_result_repo.Repo{cache: cache}       // 0xfc7ea0@0xea0527
    llmModel   := &llm_model_repo.Repo{cache: cache}           // 0xfc7da0@0xea0567
    location   := &location_info_repo.Repo{cache: cache}       // 0xfc7e20@0xea05a7
    browser    := &browser_result_repo.Repo{cache: cache}      // 0xfc7c20@0xea05e7
    freqInfo   := &freq_limit_info_repo.Repo{cache: cache}     // 0xfc7d20@0xea0627
    m := &middleware.middleware{                                // newobject 0x10a6620@0xea066e（struct 0xd8=216B）
        logger, cache,
        admManageApi: admRepo2, soModelTokenize: soTok,
        openaiTokenize: <empty(openai_tokenize_repo.Repo)>,     // data=&runtime.zerobase@0x2298dc0（空结构体单例）
        gpuUsage: gpu, promptTemplate: promptTpl, soModel: soModel,
        datasets: datasets, searchApi: searchApi, llmModelApi: llmModel,
        locationApi: location, browserApi: browser, freqLimitInfoApi: freqInfo,
    }
    return middleware.Middleware(m)                             // itab 0x1b13de8 → RAX；m → RBX（0xea08de-0xea08e1）
}
```

## middleware 结构字段偏移表（store 逐条实证，0xea0696-0xea08d7）
| 偏移 | 字段 | 装配 |
|---|---|---|
| +0x00 | logger | 参数 |
| +0x08/+0x10 | cache (itab,data) | 参数 |
| +0x18/+0x20 | admManageApi | admRepo2；itab **0x1b05848**（adm_manage_api_repo.Repo，8 方法，fun[0]=GetKeyInfo） |
| +0x28/+0x30 | soModelTokenize | soTok；itab 0x1afe940 |
| +0x38/+0x40 | openaiTokenize | zerobase 空实例；itab 0x1afb6d0 |
| +0x48/+0x50 | gpuUsage | gpu；itab 0x1afb6f8 |
| +0x58/+0x60 | promptTemplate | promptTpl（复用 admManageApi itab 0x1b05848） |
| +0x68/+0x70 | soModel | soModel；itab 0x1b00a50 |
| +0x78/+0x80 | datasets | datasets；itab 0x1b00a88 |
| +0x88/+0x90 | searchApi | searchApi；itab 0x1afb720 |
| +0x98/+0xa0 | llmModelApi | llmModel；itab 0x1afb748 |
| +0xa8/+0xb0 | locationApi | location；itab 0x1afb770 |
| +0xb8/+0xc0 | browserApi | browser；itab 0x1afb798 |
| +0xc8/+0xd0 | freqLimitInfoApi | freqInfo；itab 0x1afe970 |

## Middleware itab 全景（0x1b13de8：inter 0x10c0660/_type 0x10d6da0(*middleware)/hash 0xfd164351；78 槽，slot77=runtime.unreachableMethod sentinel）
槽位→getter→闭包形态（P07 重建关键表）：
| 槽位/偏移 | 方法 | 返回闭包形态（本批实证=粗体；它批报告引用=注批次） |
|---|---|---|
| 0 / +0x18 | DisableLog | **静态 funcval（无捕获）** |
| 1 / +0x20 | FreqLimit | m 捕获 newobject（B2 前缀族报告） |
| 2-26 / … | FreqLimitFor* ×25 | m 捕获 newobject（B6/B8/B9，middle_freq_limit.go 64/64 已闭环） |
| 27 / +0xf0 | InitParam | **静态 funcval（无捕获）——P05 链位1** |
| 28 / +0xf8 | InitProxyParam | **map 捕获 newobject 型 0xfd85e0** |
| 29 / +0x100 | ModelDispatch | 已分析（P06-B12 B 组：FUNC-0xe5bfa0） |
| 30 / +0x108 | ModelRedirect | 已分析（P06-B12 B 组：FUNC-0xe5d260）——P05 链位4 |
| 31 / +0x110 | ModelRedirectForEvaluate | 已分析（P06-B12 B 组：FUNC-0xe5df60） |
| 32 / +0x118 | ParamValidate | （B2/B10）——P05 链位5 |
| 33-68 | ParamValidateFor* ×36 | B10/B11 前缀族/checker 核心层（71+44 已闭环） |
| 69-73 | Process* ×5 | 已分析（P06-B12 C/D 组：FUNC-0xe87300/0xe89560/0xe8eba0/0xe92b00/0xe9d0c0） |
| 74 / +0x268 | UpdateLog | **静态 funcval（无捕获）** |
| 75 / +0x270 | Whitelist | **m 捕获 newobject 型 0xfd86e0——P05 链位2** |
| 76 / +0x278 | WhitelistForEvaluate | **m 捕获 newobject 型 0xfd86e0** |
| 77 / +0x280 | runtime.unreachableMethod | 接口哨兵（itab 生成器标记） |

三种 getter 装配形态（本批实证三分法）：①无捕获→rodata 静态 funcval（2 指令 LEA+RET）；②捕获 m→newobject 闭包型 0xfd86e0（26 指令）；③捕获 map→newobject 闭包型 0xfd85e0（38 指令含 makemap）。**注册期装配全景=NewHTTPServer 调 New（1 直呼）→itab 接口分派调各 getter（DB 0 直呼入 getter）→getter 产 HandlerFunc 闭包→mux 顺序执行。**

## 与 P05 链序互证（E5）
五链槽位（27/75/1/30/32）与本 itab 全表解码逐项一致；New 入边坐标 0xea5319 与 P05 证据的 0xea5323/0xea5340 store 相邻衔接——**注册链（step1-3）复算闭合**。

## 未决问题
1. slot 29/30/31（ModelDispatch/ModelRedirect/ModelRedirectForEvaluate）与 slot 69-73（Process×5）已由 P06-B12 B/C/D 组并行交付（function_id 见装配表，报告目录均已存在）；本组不复分析。
2. admRepo1/admRepo2/promptTpl 三实例分离（非单例复用）的业务动机未追认（装配实证，命名不落）。

## 证据分级
E1 结构类型/itab 全表 ELF 实读；E2 asm；E3 DB 边（41 出/1 入）；E5 反编译一致+P05 互证。
