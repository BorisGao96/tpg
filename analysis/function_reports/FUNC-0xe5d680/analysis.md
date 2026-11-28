# FUNC-0xe5d680 — `middleware.(*middleware).doModelRedirect`（Redirect 请求体改写编排核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) doModelRedirect(c core.Context) (int, int, string)`（Ghidra DWARF multireturn_int_int_string_） |
| 源位 | middle_model_redirect.go:39（DWARF） |
| 边界 | entry 0xe5d680，end_va_exclusive 0xe5df59（末条 `JMP 0xe5d680`@0xe5df54+5B），body 2265B，426 指令；master 槽位 2272B=entry..next entry 含对齐填充，两口径并存已声明 |
| 调用方 | ModelRedirect.func1 @0xe5d348（本组，唯一 DB 入边）；链位：POST /v1/chat/completions 中间件序[3] InitParam→Whitelist→FreqLimit→**ModelRedirect**→ParamValidate（P05 route_registration_evidence，EV-P05-002） |
| 被调 | io.ReadAll 0x481b20、newobject 0x412380、convI2I 0x40fe80、assertI2I2 0x40ff80、convT 0x40fac0、convTstring 0x40fd20、log.Error 0xd1bea0、getModelRedirect 0xe5e960（本组）、config.GetCnf 0xd17160、mapaccess2_faststr 0x417a80、json.Marshal 0x521c60、memequal 0x407780、duffzero/duffcopy×N、morestack_noctxt |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) doModelRedirect(c core.Context) (int, int, string) {
    var bodyBytes []byte
    if c.Request().Body != nil {                               // fun[37]@+0x140 0xe5d6c0 间接
        bodyBytes, _ = io.ReadAll(c.Request().Body)            // 0xe5d7af/0xe5d7f0；error 丢弃
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes)) // ★ 复位①0xe5d78f 段（WriterTo 分流同 e5c3c0）
    reply := new(chat_service.CompletionsParam)                 // newobject(0x10c59e0) 0xe5d871
    if err := c.ShouldBindJSON(reply); err != nil {            // fun[50]@+0x1a8 0xe5d8a2 间接（型 *CompletionsParam 0xf15760）
        log.Error(c, err.Error(), c.Mid())                     // 0xe5da66 err fun[0]；Mid fun[27] 0xe5da96；log.Error 0xe5db60
        return 400, 1001, "请检查参数类型和必传参数"             // 0xe5db65-0xe5db76（串 36B@0x11199dc）
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes)) // ★ 复位②0xe5d8ce-0xe5d9xx 段
    c.Set("request_model", reply.Model)                        // ★ 写点：fun[43]@+0x170 0xe5da1b 间接；key 19B...13B@0x10faefd len 0xd；值=convTstring(bind 后原 Model) 0xe5db10 —— 改写前快照，供下游（ParamValidate/handler）读取
    if reply.Model == "360gpt-pro" {                           // 0xe5da25 len==0xa + 0xe5da40/0xe5da49 内联立即数
        existToolsFunction := false
        for _, val := range reply.Tools(@+0x50) {               // 0xe5da55 ptr / 0xe5de61 循环
            if val.Type == "function" { existToolsFunction = true }   // 8B 立即数 0x6e6f6974636e7566（0xe5de9c/0xe5deb2）
        }
        // ToolChoice @+0x68(tab)/+0x70(data)：nil→改写；型 hash==string(0x778cdb8)且 !=*string 型 0xf3a4c0→改写；=="none"(0x656e6f6e,len4)→不改写
        if existToolsFunction && !(toolChoiceIsNone) {
            reply.Model = "360gpt-turbo-32k-agent"              // ★ 改写①：0xe5df06 len=0x16 + 0xe5df22 LEA 0x1105c96（22B）
        }
    }
    redirected, err, errCode := m.getModelRedirect(c, reply.Model)   // 0xe5dba3 CALL（本组展开）
    if err != nil {                                             // 0xe5dba8 TEST RCX（err.tab）
        return 500, errCode, codeText[errCode]                  // 0xe5de1f 段 mapaccess1(codeText 0x02262398, errCode)
    }
    reply.Model = redirected                                    // 0xe5dbb1-0xe5dbd5
    cfg, err2 := config.GetCnf()                                // 0xe5dbf3；512B 双拷贝（duffcopy@0x474580）
    if err2 == nil {                                            // 0xe5dc39 TEST RAX
        if val, ok := cfg.aliasMap(@copy2+0x58)[reply.Model]; ok {   // map[string]string 0xf8c260 0xe5dc66
            reply.Model = val                                   // ★ 改写②：0xe5dc7e（配置别名映射）
        }
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(json.Marshal(reply)))   // ★ 复位③0xe5dcd5-0xe5df1x（convT 0xe5dca7 + Marshal 0xe5dcc0 + 新 Reader）
    return 200, 0, ""
}
```

## 重定向/分发决策表
| # | 条件 | 判据坐标 | 源→目标 |
|---|---|---|---|
| 1 | bind 失败 | 0xe5d8a7 TEST RAX | (400,1001,"请检查参数类型和必传参数") |
| 2 | Model=="360gpt-pro" 且 Tools[].Type=="function" 存在 且 ToolChoice 非字符串"none"（含 nil/非 string 型） | 0xe5da25..0xe5defc | Model←"360gpt-turbo-32k-agent"（本地改写，不落 c.Set） |
| 3 | getModelRedirect err≠nil（GetKeyInfo 远程失败） | 0xe5dba8 TEST RCX | (500, errCode, codeText[errCode])；改写①不回滚（已落 reply） |
| 4 | GetKeyInfo resp+0x40 map 命中 | （被调内部 0xe5ebe4） | Model←map 值（keyinfo 级重定向） |
| 5 | GetCnf err==nil 且 aliasMap[Model] 命中 | 0xe5dc39/0xe5dc6b | Model←alias 值（配置级别名） |
| 6 | 其余 | — | Model 原样（或仅 ②后值），(200,0,"") |

映射数据源：三层叠加——本地源码常量（"360gpt-turbo-32k-agent"）、远程 KeyInfo（GetKeyInfo resp+0x40 map，经 getModelRedirect）、本地配置 GetCnf aliasMap（ConfigExtCnfFile+0x58）。请求头仅经 getModelRedirect 内部读 Authorization（本函数不直接读头）。写点：c.Set("request_model", 原 Model)（唯一 Context 写）+ c.Request().Body 三次重绑；reply.Model 三次可能改写全部随 Body 重绑传递，不落 c.Set。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| "request_model" 13B | 0x10faefd（0xe5d9fd/len 0xd 0xe5da16） |
| "360gpt-pro" 10B | 内联立即数 0x702d747067303633+0x6f72（0xe5da33/0xe5da49） |
| Tools 切片 @reply+0x50 | 0xe5da55/0xe5da59 |
| ToolChoice eface @+0x68/+0x70 | 0xe5dec8/0xe5dee8；string 型判定 hash 0x778cdb8 + 指针==0xf3a4c0（0xe5ded3/0xe5dedc）；"none" 4B 0x656e6f6e（0xe5def6） |
| "360gpt-turbo-32k-agent" 22B | 0x1105c96（0xe5df22，len 0x16 0xe5df06） |
| aliasMap @ConfigExtCnfFile+0x58 | copy2 基 [0x2c8]+0x58=[0x320]（0xe5dc48） |
| 500 口 codeText | mapaccess1 0xe5de4x 段（同 e5c3c0 形） |

## 与 func1 契约
func1（0xe5d2e0）@0xe5d348 rel32 自证；三元组读回序同 e5c3c0。func1 消费 httpCode≠200 时 reason=codeText[errCode]+":"+FormatInt(errCode) 组装 OpenaiNotStreamErrorResponse。

## CALL 统计
DIRECT 41（duffzero/duffcopy 内条目 4 处；全部 rel32 字节级自证==DB 边，双向精确相等）；INDIRECT 10（Request×4 fun[37]、ShouldBindJSON fun[50]、Set fun[43]、Mid fun[27]、err.Error fun[0] 等，槽位引自 ART-P06-094）。

## 未决问题（置信声明）
1. ToolChoice 型判定双门（hash 0x778cdb8 与指针 0xf3a4c0 连续 CMP 0xe5ded3/0xe5dee3）：asm 层为「型为 string 才取值」，字符串型指针即 string 型 eface data——两门在运行时等价（置信 A：判据存在；比较次序语义 B）。
2. Tools 循环中 Function/WebSearch/Retrieval/Browser 四字段载入（0xe5de7d MOVUPS [elem+0x20] 等）未见消费——asm 如实落档（疑似 Ghidra 栈建模伪影或死载入，不影响判定）（置信 A：无消费）。
3. aliasMap 值空间（alias→canonical）方向由 mapaccess key=当前 Model 推得：命中即把键名换为值名（置信 B）。
4. "request_model" 的下游消费者（ParamValidate checker 或 handler）不在本批范围，P08 数据流映射素材（置信 A：写点事实）。

## 证据分级
E2 asm/伪代码逐坐标（三常量立即数逐字节、Set 键 LEA+len 对、三段 Body 重绑）；E3 DB 调用边（入 1/出 41）；E5 三方一致；E1 槽位引自 ART-P06-094；链位引自 P05 route_registration_evidence（EV-P05-002）。
