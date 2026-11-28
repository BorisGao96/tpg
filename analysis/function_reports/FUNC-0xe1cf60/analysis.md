// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe1cf60 — `chat_service.getCompletionTraceLogData.func1`（异步 safe-review goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func1(content string)`——func2 trampoline 转发（AX:BX=串）；funcval 型 **0x1061200 = `struct{F uintptr; X0 *chat_service.service; X1 core.Context; X2 *string; X3 *string; X4 *error}`** |
| 源位 | service_completions.go:3621 |
| 指令数 | 395（entry 0xe1cf60，排他端 0xe1d72c，body 1996B；槽位 2016B=20B 填充） |
| 调用关系 | DB 入边 0（funcval 型）；出边 33 直呼+4 间接；捕获 X0=s、X1/X2=c、X2=*string（out1，装配 [RSP+0x8b8]）、X3=*string（out2，[RSP+0x8c0]）、X4=*error（[RSP+0x8c8]） |

## 语义（伪源码重建；asm 逐坐标 E2）
```go
func1(content string) {                                  // 入口 AX:BX=content（func2 转发）
    defer func1.1()                                      // 静态 funcval 0x19c0a30；落地垫@0xe1d247-0xe1d24c
    rst := getTraceFieldData(c, "reply_rst")             // 9B@0x10f6947；0xe1d007
    if !s.isNeedSafeReview(c, rst) { return }            // 0xe1d027（0xe1d740=FUNC-0xe1d740）；false→0xe1d247 返回
    *out1 = "api安全审核"                                 // 15B@0x10fd365；0xe1d034-0xe1d060
    *out2 = content                                       // 入口串存入捕获 X3@0xe1d062-0xe1d0a0
    m := map[string]string{}                              // makemap_small@0xe1d0a3
    m["request_id"] = intid.RequestIdString(c)            // 10B 键@0x10f7ce6；0xe1d0c0
    message := intid.ParamMessageString(c)                // 0xd17d20@0xe1d140
    var msgs []openai_model_entity.Message                // newobject@0xe1d159，[obj]=zerobase 空切片头
    json.Unmarshal([]byte(message), &msgs)                // 二次读 message@0xe1d180；0xe1d18d-0xe1d1a1
    content2 := message                                   // [obj+8]==0 回退原始 message@0xe1d238
    if len(msgs) > 0 {
        last := msgs[len(msgs)-1]                         // IMUL 0x70@0xe1d1be
        switch v := last.Content.(type) {                 // eface@elem+0x10；hash 0x778cdb8=string/0xd99de76=[]interface{}
        case string: content2 = v
        case []interface{}: content2 = joinParts(v)       // 迭代+map[string]interface{} itab(0xf8c800)+concatstring2@0xe1d520-0xe1d6f9
        default: content2 = ""
        }
    }
    m["messages"] = content2                              // 8B 键@0x10f568f；0xe1d25a-0xe1d2bd
    m["reply"] = intid.<getter 0xd184e0>(c)               // 5B 键 "reply"@0x10eeed1；0xe1d2ca
    body, _ := json.Marshal(m)                            // 0xe1d349
    form := c.RequestPostFormParams()                     // fun[41]@0xe1d36f（ART-P06-094 slot41）
    iface := form.+0xe8 any 字段                          // nil→(0x1b007b0, zerobase) 默认
    err := s.robotRepo.SendMessage(iface, string(body), content, 0, 0)   // s+0x48 接口 fun[0]@0xe1d3f5；R8/R9=body、R10/R11=*out2(=content)、RDI=0、SI=0
    *outErr = err                                         // 0xe1d3f7-0xe1d41b
    if err == nil { return }
    if strings.Contains(err.Error(), "context canceled") { return }   // 16B@0x10fde88；0xe1d434-0xe1d448
    log.Error(c, "send robot message failed:"(0x1af4010), err.Error()) // 2 元@0xe1d473-0xe1d4f9
}
```

## 字段/键表
| 键 | 来源 | 坐标 |
|---|---|---|
| request_id | intid.RequestIdString(c) | 0xe1d0c0 |
| messages | msgs 末元素 Content（string / []interface{} 拼接）或原始 ParamMessageString 回退 | 0xe1d1a6-0xe1d6f9 |
| reply | intid getter 0xd184e0 | 0xe1d2ca |
| 出参 out1 | 常量 "api安全审核" | 0xe1d052 |
| 出参 out2 | 入参 content | 0xe1d062 |
| 出参 err | SendMessage 返回 | 0xe1d3f7 |

## SendMessage 契约
robotRepo 为 service+0x48 处 **robot_repo.Repo 接口**（service 结构 E1 解码，16B 接口字段族与 asm [s+0x48]/[s+0x50] itab/data 对逐字段吻合）；fun[0]=SendMessage、fun[1]=i（方法表全解码见 evidence）。调用实参：RBX:RCX=eface（RequestPostFormParams 的 +0xe8 字段，nil 默认 (0x1b007b0, zerobase)）、R8:R9=jsonBody、R10:R11=content 串、RDI=0、SI=0——接口签名寄存器映射留 P07。

## 未决问题
1. getTraceFieldData(c,"reply_rst") 返回值的语义（回复结果文本）+ isNeedSafeReview（FUNC-0xe1d740，2084B，B13-C/A 组范围）的判定规则本批未展开。
2. []interface{} 拼接分支中 map[string]interface{} 元素的处理（0xe1d5ec mapiterinit）为 content-parts 合并，键集未逐项枚举（骨架已录）。
3. RequestPostFormParams 返回结构 +0xe8 字段名留 P07。

## 证据分级
E1 funcval 型/service 结构/robotRepo 方法表 typelink 实证；E2 asm 395 指令全读；E3 DB 出边 33 直呼 1:1+funcval 数据引用；E5 与 Eval 家族 content 类型分支同构、与 FUNC-0xe29840 defer 互证。
