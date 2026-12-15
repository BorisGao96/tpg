// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::(*middleware).UpdateLog.func1
// function_id: FUNC-0xea0920
# FUNC-0xea0920 — `UpdateLog.func1`（image_and_audio_api trace 打点中间件体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(c core.Context)`（静态 funcval 无捕获——**不使用 m**，编译器由此产出静态 funcval 装配） |
| 源位 | middle_update_log.go:33 |
| 指令数 | 222（entry 0xea0920，排他端 0xea0e25，body 1285B；master 槽位 1312B 含对齐填充，两口径并存） |
| 调用方 | DB 0 入边；出边 **24 直呼+2 间接 ==DB 边** |

## 语义（伪源码重建；反编译一致 E5）
```go
func(c core.Context) {
    c.Next()                                          // slot28@+0xf8（0xea094d 实锚）——先续链，后打点
    modelAction := intid.ApiKeyActionString(c)        // 0xd1b060@0xea0969
    if modelAction ∉ {"tools_enlarge","tools_removebg","tools_remove"} { return }  // 0xea0980-0xea09f3 逐字比较（13/14/12B：len==0xd/0xe/0xc 三分支）
    requestId := intid.RequestIdString(c)             // 0xd17720@0xea0a16
    apiKey    := intid.ApiKeyShortString(c)           // 0xd1ad60@0xea0a40
    apiUser   := intid.MMApiUserString(c)             // 0xd1b360@0xea0a65
    qid       := intid.MMApiQidString(c)              // 0xd1b420@0xea0a8a
    mid       := intid.MMApiMidString(c)              // 0xd1b4e0@0xea0aac
    textSensi := intid.MMApiTextSensiCostInt(c)       // 0xd1b5a0@0xea0ace
    imgSensi  := intid.MMApiImgSensiCostInt(c)        // 0xd1b660@0xea0ae8
    modelCost := intid.MMApiModelCostInt(c)           // 0xd1b720@0xea0b02
    doProc    := intid.MMApiDoProcessCostInt(c)       // 0xd1b7e0@0xea0b20
    modelCost2 := intid.MMApiModelCostInt(c)          // 0xd1b720@0xea0b3a（**二次独立读取**）
    total     := intid.MMApiTotalCostInt(c)           // 0xd1b8a0@0xea0b54
    keyName   := intid.ApiKeyNameString(c)            // 0xd1afa0@0xea0b6e
    trace := MultiModelApiTraceStruct{                 // 类型字 0x10a1320（168B/13 字段 E1 全解码）
        LogScene: "image_and_audio_api",               // 全局串 {0x1101fe6,19} @rodata 0x1b0b0e0
        RequestId: requestId, ApiKey: apiKey, ApiUser: apiUser, Qid: qid, Mid: mid,
        MMApiTextSensiCost: textSensi, MMApiImgSensiCost: imgSensi,
        MMApiModelCost: modelCost,
        MMApiS3Cost: doProc - modelCost2,              // **派生字段**（SUB@0xea0b7d）
        MMApiTotalCost: total,
        MMApiModelName: modelAction,                   // 动作名写入 ModelName 字段（源码如此，实证）
        MMApiKeyName: keyName,
    }
    if b, err := json.Marshal(trace); err == nil {     // convT 0x40fac0@0xea0cc5 + Marshal 0x521c60@0xea0cd4
        log.New("image_and_audio_api").Info(string(b)) // log.New 0xd1c0c0 + zap Logger.Info 0xad2120
    } else {
        log.Error(c, "marshal trace log data err: ", err.Error())  // 0xd1bea0@0xea0d91（2 元 interface）
    }
}
```

## MultiModelApiTraceStruct 字段表（E1 解码：structType 0x10a1320，name 基 0xeab001）
| 偏移 | 字段 | 类型 | json tag |
|---|---|---|---|
| +0x00 | LogScene | string | log_scene |
| +0x10 | RequestId | string | request_id |
| +0x20 | ApiKey | string | api_key |
| +0x30 | ApiUser | string | api_user |
| +0x40 | Qid | string | qid(omitempty) |
| +0x50 | Mid | string | mid(omitempty) |
| +0x60 | MMApiTextSensiCost | int | mm_api_text_sensi_cost… |
| +0x68 | MMApiImgSensiCost | int | … |
| +0x70 | MMApiModelCost | int | … |
| +0x78 | MMApiS3Cost | int | mm_api_s3_cost…（**=DoProcessCost−ModelCost 派生**） |
| +0x80 | MMApiTotalCost | int | … |
| +0x88 | MMApiModelName | string | …（实装 modelAction） |
| +0x98 | MMApiKeyName | string | … |

（size=168B/ptrdata=160；tag 尾段截断处为 json 名前缀实证，完整 tag 串于 ELF 0xee6a55 起连续区可复核。）

## 副作用矩阵
| 副作用 | 证据 |
|---|---|
| c.Next（先续链） | slot28@+0xf8（0xea094d） |
| zap Info 打点（成功） | 静态 logger "image_and_audio_api"；零字段 Info |
| log.Error（Marshal 失败） | 2 元 interface：字面量+err |
| 无 c.Set/无 abort/无 Header 写 | 全路径实证（纯日志观察者） |

## 与 P05 链序互证
slot74；不在 chat 五链——image_and_audio 路由组打点成员（LogScene 常量自证组名语义）。

## 未决问题
1. 11 个 intid context 键的具体键名（XxxString→context key 映射）属 intid 包域（helper 已具名，键名留对应批次/P07）。
2. MMApiS3Cost=doProc−modelCost 的业务命名动机（S3 vs doProcess）未追认（差值算式实证）。

## 证据分级
E1 结构类型全字段解码；E2 asm；E3 DB 边（24 直呼+2 间接）；E5 反编译一致。

## 勘误：multiModelApiTraceStruct omitempty 族（S-20261214-011 整改轮修复）

上表 json tag 列为前缀实证（截断记法）。B44 收口波（S-20261214-010）全字段解码披露：ELF structType desc 0x10a1320 直读 omitempty 恰 9 项——ApiUser(+0x30)/Qid(+0x40)/Mid(+0x50)/MMApiTextSensiCost(+0x60)/MMApiImgSensiCost(+0x68)/MMApiModelCost(+0x70)/MMApiS3Cost(+0x78)/MMApiModelName(+0x88)/MMApiKeyName(+0x98)；LogScene/RequestId/ApiKey/MMApiTotalCost(+0x80) 无 omitempty。交付面此前仅 Qid/Mid 带之，缺 7 处——trace 日志零值字段多打行为面 erratum。

**修复记录（业主定夺后整改轮）**：交付面 middle_update_log.go 按上列 9 项补齐 omitempty（TotalCost 经 ELF 亲读确认不属 9 项，保持无 omitempty——避免反向过度整改）（ART-P07-0231 v2）。测试重锚：middleware_w12_test.go 新增 TestUpdateLogTraceOmitEmpty——零值结构 Marshal 仅 log_scene/request_id/api_key/mm_api_total_cost 四键在场、满字段结构 13 键全在场。防假绿双向实证：harness 内临时撤销 7 项 omitempty——零值结构假红（多打 mm_api_s3_cost/mm_api_key_name 等 7 键），FAIL 记录后按 sha256 字节一致恢复。
