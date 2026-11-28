# FUNC-0xe5cba0 — `middleware.(*middleware).updateParamByModelDispatch`（Dispatch 参数改写核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) updateParamByModelDispatch(c core.Context, param chat_service.CompletionsParam) (chat_service.CompletionsParam, error, int)`（Ghidra DWARF multireturn 类型名 + 汇编 ABI 双证） |
| 源位 | middle_model_dispatch.go:62（DWARF） |
| 边界 | entry 0xe5cba0，end_va_exclusive 0xe5d246（末条 `JMP 0xe5cba0`@0xe5d241+5B），body 1702B，318 指令；master 槽位 1728B=entry..next entry 含对齐填充，两口径并存已声明 |
| ABI | 入参：m→RAX、c{tab,data}→RBX,RCX、param CompletionsParam 344B（43 字）按栈 [RSP+0x930..0xa88)（帧 0x920+8+8）；返回：param 344B 栈 [0xa88..0xa90)=[0x158]调 caller 侧 + [0xa90..0xbe0) 336B duffcopy、error→RAX,RBX、errCode→RCX。caller（doModelDispatch @0xe5c8cb，rel32 自证）读回 result.word0@[0x158]+body@[0x160] 与 RAX/RCX 一致 |
| 调用方 | doModelDispatch @0xe5c8cb（本组，唯一 DB 入边） |
| 被调 | config.GetCnf 0xd17160、mapaccess2_faststr 0x417a80、intid.ApiKeyShortString 0xd1ad60、intid.AdmQidInt 0xd1aa60、strconv.FormatInt 0x48d160、memequal 0x407780、getPromptTokens 0xe64460（B4 已证）、getModelRedirect 0xe5e960（本组）、strings.Index 0x515200、GetModelConfig fun[1]@itab+0x20（0xe5cec0 间接）、duffzero/duffcopy×N、morestack_noctxt |

## CompletionsParam 字段偏移表（E2 实证偏移；全字段 E1 解码留 P08）
| 偏移 | 类型 | 实参用途 | 坐标 |
|---|---|---|---|
| +0x00 | string | Model（决策主键） | [0x930]/[0x938]；改写点见下 |
| +0x10 | []Message | Messages → getPromptTokens 第 3 参 | [0x940]/[0x948]/[0x950] |
| +0x28 | []FunctionStruct | Functions → getPromptTokens 第 4 参（栈传 [RSP+0]/8/0x10） | [0x958]/[0x960]/[0x968] |
| +0xa0 | *int | MaxTokens 指针（预算判据 2/3 解引用） | [0x9d0] |
| 结构体总长 | 344B=43 字 | 栈参数/返回区 0x158 | duffcopy@0x47461a（+0x25a，21 块×16B=336B + word0） |

## 语义（伪源码重建；asm+伪代码+DB 三方一致 E5）
```go
func (m *middleware) updateParamByModelDispatch(c core.Context, param CompletionsParam) (CompletionsParam, error, int) {
    cfg, err := config.GetCnf()                                  // 0xe5cc18；512B ConfigExtCnfFile 栈结果×2 拷贝（duffcopy@0x474580=512B）；err 门 0xe5cd22 TEST RAX
    if param.Model != "360gpt-pro" && param.Model != "360gpt-turbo" && param.Model != "360gpt2-pro" {
        return param, nil, 0                                     // 0xe5cc6e-0xe5ccd1 三常量内联比较（8B 立即数 0x702d747067303633"360gpt-p"+0x6f72"ro" / 0x742d747067303633"360gpt-t"+0x6f627275"urbo" / 0x2d32747067303633"360gpt2-"+0x7270"pr"+0x6f"o"）；不命中→原样返回
    }
    flag := false
    if err == nil {                                              // GetCnf err 门（解释置信 B，见未决 1）
        if val, ok := cfg.dispatchMap(@copy2+0xb8)[param.Model]; ok {   // map[string][]string 0xf8c560，0xe5cd27-0xe5cd4e
            short := intid.ApiKeyShortString(c)                   // 0xe5d1b5（循环内逐元素调用）
            for _, v := range val { if v == short { flag = true } }   // memequal 0xe5d1e2；flag 载体 [0x207]
        }
        qid := strconv.FormatInt(intid.AdmQidInt(c), 10)          // 0xe5d110/0xe5d11a
        for _, v := range cfg.???(@copy2+0xd0) {                  // []string 第二循环 0xe5d086-0xe5d145
            _ = v == qid                                          // memequal 0xe5d140 结果未落存储（JMP 0xe5d0a9 直接绕过 TEST）——asm 层死值，见未决 2
        }
    }
    if !flag { return param, nil, 0 }                             // 0xe5cd60 TEST AL / 0xe5d044 原样返回
    is360 := strings.HasPrefix(param.Model, "360GPT") || strings.Index(param.Model, "360gpt") >= 0
    // 0xe5cd68-0xe5cdbe（memequal(0x10f2506,6) 0xe5cd87 / Index(0x10f250c,6) 0xe5cdb3 SETGE）——B11-C 同构判据
    if is360 {
        tokens := m.getPromptTokens(c, param.Model, param.Messages, param.Functions)   // 0xe64460 @0xe5ce2e（B4 契约）；结果 [0x220]
        redirected := m.getModelRedirect(c, param.Model)          // 0xe5e960 @0xe5ce63（本组展开）
        modelConfig, err2, _ := m.admManageApi.GetModelConfig(c, redirected)   // fun[1]@+0x20 0xe5cec0（与 B11-C 同槽）；320B ModelConfigData 栈结果（duffcopy@0x474628=20 块×16B=320B）
        if err2 != nil { return param, nil, 0 }                   // 0xe5cf16 TEST RAX→0xe5d002 原样返回（静默，不上抛）
        cfgA := modelConfig[@copy2+0xe0]（[0x238]）; cfgB := [+0xe8]（[0x240]）; cfgC := [+0xf0]（[0x248]）   // 80B 字段块拷贝 duffcopy@0x4746fa（5 块×16B）
        if cfgA < tokens ||
           (param.MaxTokens != nil && cfgC < *param.MaxTokens) ||
           (param.MaxTokens != nil && cfgB < tokens + *param.MaxTokens) {
            // 0xe5cf60 CMP [0x238],tokens JL / 0xe5cf6a-0xe5cf88 nil 门+CMP [0x248] / 0xe5cf8f ADD+CMP [0x240] JGE
            param.Model = "360gpt-pro-32k-240530"                 // ★ 唯一参数改写点：0xe5cf9c LEA 0x1104a56 + MOV [0x930],RDX + len 0x15@0xe5cfab
        }
    }
    return param, nil, 0                                          // 四个出口全部 XOR EAX/EBX/ECX：error 恒 nil、errCode 恒 0（0xe5cd13/0xe5cd57间接/0xe5cff3/0xe5d035/0xe5d077）
}
```

## 决策表（源模型→目标模型映射 + 改写点）
| # | 条件 | 判据坐标 | 动作 |
|---|---|---|---|
| 1 | Model ∉ {360gpt-pro, 360gpt-turbo, 360gpt2-pro} | 0xe5cc6e..0xe5ccd1 | 原样返回 (param, nil, 0) |
| 2 | GetCnf err≠nil（RAX≠0） | 0xe5cd22 JNZ→0xe5cd5e | flag=false → 原样返回 |
| 3 | dispatchMap[Model] 不存在 | mapaccess2 BL=0 0xe5cd3b | flag=false → 原样返回 |
| 4 | ApiKeyShortString(c) ∈ dispatchMap[Model] | memequal 0xe5d1e2 | flag=true → 继续 |
| 5 | flag=false | 0xe5cd60 TEST AL | 原样返回 |
| 6 | Model 无 360GPT/360gpt 字样 | 0xe5cd68/0xe5cd87/0xe5cdb3 | 跳过预算检查，原样返回 |
| 7 | GetModelConfig err≠nil | 0xe5cf16 TEST RAX | 原样返回（不报错） |
| 8 | tokens>cfgA 或 *MaxTokens>cfgC 或 tokens+*MaxTokens>cfgB | 0xe5cf60/0xe5cf80/0xe5cf92 | **param.Model ← "360gpt-pro-32k-240530"（0x1104a56, 21B）** |
| 9 | 其余（预算内） | — | 原样返回 |

数据源层级：无 Redis/请求头直读——映射数据全部来自 config.GetCnf() 的 ConfigExtCnfFile（dispatchMap 白名单 +0xb8、第二 []string +0xd0、aliasMap 不在本函数）与 admManageApi 远程配置（GetKeyInfo 经 getModelRedirect、GetModelConfig fun[1]）。写点仅一处：param.Model 字符串头替换（改写随返回值栈区传回 caller，由 doModelDispatch 重 marshaled 后写回 c.Request().Body——非 c.Set）。

## 与 B11 getModelRedirect 契约衔接
0xe5ce63 调用 getModelRedirect(c, param.Model)（rel32 自证==DB 边），返回三元组按 (string, error, int) 寄存器读回；err≠nil 时本函数不读 errCode 直接原样返回（ASM：0xe5cf16 TEST 后 0xe5d002 出口不解 codeText）——与 B11-C「返回值仅作 GetModelConfig 实参」的用法互证。

## CALL 统计
DIRECT 24（含 duffzero/duffcopy 内条目 5 处；全部 rel32 字节级自证==DB 边，双向精确相等）；INDIRECT 1（GetModelConfig fun[1]@+0x20 0xe5cec0）。

## 未决问题（置信声明）
1. GetCnf err 门（0xe5cd22 TEST RAX）：RAX 判读为 GetCnf 返回的 error itab（512B 结构体走栈结果区 + (error,int) 寄存器区），GetCnf 本体不在本批范围（置信 A：门存在与极性=err 时跳过白名单；B：RAX=error 的签名解释）。
2. AdmQidInt+FormatInt+memequal 第二循环（0xe5d086-0xe5d145）比较结果未落任何存储（0xe5d140 CALL 后直接 JMP 0xe5d0a9，EAX 于循环头 0xe5d0c0 重载 [0x207]）——asm 如实落档：该循环对 flag 无贡献（死值循环）；是否源码级残留/待实现语义留 P10 隔离验证（置信 A：asm 事实）。
3. ConfigExtCnfFile +0xb8/+0xd0、ModelConfigData +0xe0/+0xe8/+0xf0 字段名未解（E1 补充）；CompletionsParam 其余 38 字字段未逐一落表（P08 素材）。
4. dispatchMap 键空间假设「key=模型名，value=允许的 apiKey 短串列表」由 mapaccess2_faststr 的 key=param.Model 与比较对象 ApiKeyShortString(c) 推得（E3 数据流，置信 B）。

## 证据分级
E2 asm/伪代码逐坐标（三常量模型门内联立即数逐字节解码、改写点 LEA+MOV+len 立即数对自证、四出口零值自证）；E3 DB 调用边（入 1/出 24 全坐标）；E5 三方一致；E1 类型名（CompletionsParam/ConfigExtCnfFile/ModelConfigData）承 Ghidra DWARF/伪代码，槽位 fun[1] 引 ART-P06-094。
