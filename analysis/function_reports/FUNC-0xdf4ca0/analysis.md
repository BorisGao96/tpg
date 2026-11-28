# FUNC-0xdf4ca0 — `chat_service.New`（服务构造器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func New(cache cache.Repo, es *sse.Server) chat_service.Service`（DWARF 原型） |
| 源位 | service.go:56 |
| 指令数 | 388（entry 0xdf4ca0，body_end(excl) 0xdf5425，body 1925B；槽位 1952B 含填充） |
| 调用方 | 0xea55c0（setWebRouter，MOD-010 路由注册）@DB 唯一直呼入边——与 B1 handler 构造同源调用点 |

## 装配表（newobject 15 连；伪源码 E2，itab 地址 Ghidra 类型符号 E1）
```go
func New(cache cache.Repo, es *sse.Server) Service {
    admRepo := &adm_manage_api_repo.repo{cache: cache}                                  // ①
    soModel := &so_model_repo.repo{cache: cache, admManageApi: admRepo}                 // ②（admRepo implements-itab 复用）
    openaiModel := &openai_model_repo.repo{cache: cache, admManageApi: admRepo}         // ③
    sensitiveWord := &sensitive_word_repo.repo{cache: cache}                            // ④
    robotRepo := &robot_repo.repo{apiAddr: ""}                                          // ⑤（无 cache 字段，仅零值 apiAddr）
    searchRepo := &search_result_repo.repo{cache: cache}                                // ⑥
    vectorRepo := &vector_model_repo.repo{cache: cache}                                 // ⑦（MOD-031）
    soModelTokenize := &so_model_tokenize_repo.repo{admManageApi: admRepo}              // ⑧（无 cache）
    gpuUsage := &gpu_usage_api_repo.repo{cache: cache, admManageApi: admRepo}           // ⑨
    pushToPingCe := &push_to_pingce_repo.repo{cache: cache}                             // ⑩
    potApi := &pot_api_repo.repo{cache: cache}                                          // ⑪
    datasets := &datasets_repo.repo{cache: cache}                                       // ⑫
    llmModelApi := &llm_model_repo.repo{cache: cache}                                   // ⑬
    randomRejectLibrary := &freq_limit_info_repo.repo{cache: cache}                     // ⑭
    s := &service{cache, es, soModel, openaiModel, sensitiveWord, robotRepo, searchRepo,
                  vectorRepo, admRepo, soModelTokenize,
                  openaiTokenize: openai_tokenize_repo.repo{},   // 接口 data=&runtime.zerobase（零尺寸单例）
                  gpuUsage, pushToPingCe, potApi, datasets, llmModelApi, randomRejectLibrary}
    return Service{s}   // service__implements__chat_service_Service__itab
}
```
service 17 接口字段全部经 `repo__implements__Xxx_Repo__itab` 静态 itab 填充（Ghidra `_…implements…__itab` 符号，E1/E2）；除 openaiTokenize 外均为运行时 newobject 实例。

## 与 MOD-011 middleware.New 三分法对照
| 维度 | middleware.New（FUNC-0xea02e0，P06-B12） | chat_service.New（本函数） |
|---|---|---|
| 参数 | (logger *zap.Logger, cache cache.Repo) | (cache cache.Repo, es *sse.Server) |
| 装配规模 | 12 仓库实例 + 14 字段结构 | 14 仓库实例 + 17 接口字段 service |
| 依赖复用 | admRepo1/admRepo2/promptTpl 三实例分离 | admRepo 单实例被 5 个仓库+service 复用；openaiTokenize 走 zerobase 零尺寸单例 |
| 返回 | Middleware itab（78 槽全解码） | Service itab（接口字段访问器链） |
| 注册链 | NewHTTPServer 调 New（0xea5319） | setWebRouter 调 New（唯一入边） |
同构结论：两包 New 均为「仓库装配表 + implements-itab 接口填充 + 返回包级接口」的注册期构造器，无业务逻辑（MOD-011 B12 报告同口径）。

## 证据分级
直接证据：asm 388 条（15×newobject + 34×gcWriteBarrier 族 + 实现 itab LEA）、DB 唯一入边 0xea55c0。推断：各仓库构造仅注入注释字段（Ghidra 类型字段名）。

## 未决问题
1. openaiTokenize=&runtime.zerobase：零尺寸单例语义（E2 确定），其 GetResult(fun[0]) 实现体属仓库包批次。
2. robotRepo 无 cache 注入是结构本然（无该字段）还是赋值省略，以 Ghidra 结构体字段表为准（未落盘该结构 offset 表，不阻塞）。
