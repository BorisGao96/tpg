// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8a2c0 — `middleware.(*middleware).updateParamByPrompt`（Prompt 巨核，全模块最大函数；3213 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) updateParamByPrompt(c gin-core.Context, param chat_service.CompletionsParam, isDispatch bool) (CompletionsParam, error, int)` |
| 源位 | middle_process_prompt.go:78（DWARF；局部 promptParamsMapAll map[string]string / promptParamsMapInTpl / promptParamsMapInSystemTpl map[string]bool / tokenNum / promptPrefixFlag / promptPrefixSystem / promptPrefixUser / promptPrefix、PromptJsonStruct、messageTpl/paramTpl/varParamTpl/toolsParamTpl/version/modelTypeTpl、tplArr/tplArr2/startArr/realVal 全数恢复） |
| 指令数 | 3213（entry 0xe8a2c0，body_end(excl) 0xe8e1cf=末条指令+1B，body 16143B；master pclntab 槽位 16160B 含填充，两口径并存） |
| 调用方 | doProcessPrompt @0xe89eed（isDispatch=false，XOR EDI,EDI）；本批另 2 直呼下游 replaceToolsQueryValue×2（0xe8b333/0xe8baf3）；207 直呼 CALL（32 目标）全 rel32 自证 ✓（全组 21 函数直呼合计 665，0 失败） |

## 分段表（段锚点法；反编译 OK，三方一致 E5；每段：起始坐标/主题/关键字段写入/分支出口）

| 段 | 起始锚点 | 操作主题 | 关键写入/键 | 分支出口 |
|---|---|---|---|---|
| S0 初始化 | 0xe8a340 起 | makemap_small(promptParamsMapAll)+duffzero×4+fastrand（map 迭代器） | — | — |
| S1 system JSON 解析 | 0xe8a4e8 | messages[0].Role=="system"（len6/0x74737973/0x6d65）→content 分型扁平化（string/[]interface{}→string+map[string]interface{} 值拼接，mapiterinit×1）→json.Valid→PromptJsonStruct{PromptId,PromptTemplateParams} newobject(0xfe6ea0 型+0xf8c260 map)+Unmarshal→params 非空则 Unmarshal(map[string]string)→逐键 copy 入 promptParamsMapAll | promptParamsMapAll | Unmarshal err→log.Error(c,["unmarshal prompt template params err"@0x1af1b30, err, params]) + **return err,10128**（0xe8a803 MOV ECX,0x2790） |
| S2 user JSON 解析 | 0xe8a811（len==4/0x72657375 "user"，取 messages[len-1]） | 同 S1 结构（第二实例；0xe8ac03 同返回 err,10128） | promptParamsMapAll 追加 | 同 S1 |
| S3 前缀角色判定 | 0xe8acd6 起 | system 消息再扁平化+json.Valid：valid→(promptPrefixFlag/Role)=(6,"system"@0x10f2512)；否则尾 user 消息 valid→(4,"user"@0x10ea553)；均否→空 | promptPrefixFlag | — |
| S4 模板取数+system 分支 | 0xe8afd5（Set 键 "system_prompt_id" 16B） | 再解析 system PromptJsonStruct→PromptTemplateParams 非空则：!isDispatch→c.Set("system_prompt_id",PromptId)+c.Set("system_prompt_tpl_param"(23B@0xe8b023),params 串)；**replaceToolsQueryValue #1** @0xe8b333（web_search/retrieval query 改写，空→10112 上抛）；**GetPromptTemplate #1** @0xe8b0b9（m.promptTemplate=m+0x58/+0x60，itab fun[3]@+0x30，传 promptId 串；返回 9 元组 messageTpl/modelTypeTpl/paramTpl/varParamTpl/datasetsParams/toolsParamTpl/version/err/errCode）→err 直透 | c.Set×2；messageTpl 等 | params miss→log.Error(["prompt_template_params_miss",key])+errors.fundamental("prompt template params miss" 27B@0x1af1b40+callers)→**return err,10112**（0xe8b516 MOV ECX,0x2780） |
| S5 模板渲染（system） | 0xe8b3c3 起 | 逐模板消息内容 strings.Split(content,"{{"（2B@0x10e8dfb））→2 段时：promptParamsMapInTpl[key]=true；key=="#context#”（0x747865746e6f6323+’#'）→改写字面 "{{#context#}}"(13B)；否则 mapaccess2(promptParamsMapAll,key) 缺失→(log+fundamental+**return 10112**)；命中→val 替换；strings.Join 重装 | 渲染后 content；promptParamsMapInTpl | — |
| S6 system 写回+裁剪 | 0xe8ca20（efaceeq）-0xe8ca67 | messages[0].Content=iface(渲染串)；efaceeq(空串 0x1af1490) 相等→messages 弹出末元素（len-1） | messages[0].Content；messages len | 空渲染→pop 尾消息 |
| S7 user 分支 | 0xe8b7a2（Set "user_prompt_id" 14B）/0xe8b7f4（"user_prompt_tpl_param" 21B） | 尾 user PromptJsonStruct 同构处理：!isDispatch→Set×2；**replaceToolsQueryValue #2** @0xe8baf3；**GetPromptTemplate #2** @0xe8b881；渲染同 S5（miss→0xe8bcf6/0xe8c436 **return 10112**）；messages[len-1].Content=iface(渲染串)（写回 @0xe8ce0c/0xe8ce29：Content.type=0xf3a4c0/+0x18=data） | c.Set×2；messages 尾 Content | 同 S4/S5 |
| S8 版本+风险标记（user） | 0xe8c037（"user_prompt_id_version" 22B） | !isDispatch→c.Set("user_prompt_id_version",version)；模板 vars 迭代：不在 promptParamsMapInTpl 的键→c.Set("is_risk_control_pre_"+key（20B 前缀@0x110355c）,false@0x2212ac0 静态 bool) | c.Set N 键 | — |
| S9 前缀 token 计数 | 0xe8bdd9（"prompt_prefix_tokens" 20B） | promptPrefix 组装后 countrunes(0x468f20)→convT64→c.Set("prompt_prefix_tokens",n) | c.Set | — |
| S10 风险标记（system） | 0xe8bf6b/0xe8cb31（"is_system_risk_control_pre_" 27B 前缀@0x110c828） | promptParamsMapAll 迭代：不在 promptParamsMapInTpl→c.Set("is_system_risk_control_pre_"+key,false)；0xe8cabd Set("user_prompt_id_version") 收尾 | c.Set N 键 | — |
| S11 返回 | 0xe8e1c0 汇合 | duffcopy 回传 param；err=nil | — | return param,nil,0 |

## 字段改写矩阵（本核产出）
| 目标 | 条件 | 写入 |
|---|---|---|
| messages[0].Content | system 分支命中模板 | 渲染串（{{var}}→promptParamsMapAll 值）；空渲染→pop messages 尾 |
| messages[len-1].Content | user 分支命中模板 | 渲染串 |
| tools[web_search].<cfg+0x10> | replaceToolsQueryValue #1 | getToolsQueryValue 渲染值 |
| tools[retrieval].<cfg+0x20> | replaceToolsQueryValue #2 | 同上 |
| c.Set 上下文键 | !isDispatch | system_prompt_id / system_prompt_tpl_param / user_prompt_id / user_prompt_tpl_param / user_prompt_id_version / prompt_prefix_tokens / is_risk_control_pre_* / is_system_risk_control_pre_* |

## 错误码产出（与 doProcessPrompt 特判集对齐）
| errCode | 产出点 | 伴随 |
|---|---|---|
| 10128 (0x2790) | S1/S2 模板参数 Unmarshal 失败 ×2（0xe8a803/0xe8ac03） | log "unmarshal prompt template params err" |
| 10112 (0x2780) | S4/S5/S7/S10 模板参数缺失 ×4（0xe8b516/0xe8bcf6/0xe8c436/0xe8ced6）+ replaceToolsQueryValue 上抛 | log "prompt_template_params_miss"/"..._tool" + errors.fundamental+callers |
| 10113 (0x2781) | **本函数无生产点**（MOV ECX,0x2781 零命中）→ 开放问题 | — |

## 关键证据坐标（补）
| 事实 | 坐标 |
|---|---|
| promptTemplate 接口 | 0xe8b85e MOV R9,[m+0x58]；0xe8b866 fun[3]@+0x30；CALL 0xe8b881（#2）/0xe8b0b9（#1，同偏移序列 0xe8b08e-0xe8b0b9） |
| "{{" 拆分 | 0xe8b3c3/0xe8bb9a/0xe8c1bf/0xe8cc68 LEA 0x10e8dfb（2B） |
| 风险前缀 | 0xe8be8b/0xe8c0b1 0x110355c(20B)；0xe8bf6b/0xe8cb31 0x110c828(27B) |
| 静态 bool | c.Set(...,false) 值=0x2212ac0（原图字节 0x00） |

## 未决问题（置信声明）
1. GetPromptTemplate 入参（RDI=[RDX]/RSI=[RDX+8] 单 string）与 9 元组返回各字段名 → 接口表/E1 专项（槽位 fun[3] 与字段偏移实证 A；命名 C）。
2. 10113 生产点缺失 → 见错误码表（asm A；推测=isDispatch 路或历史遗留 C）。
3. S6 空渲染弹出尾消息的业务动机（模板渲染失败静默降级？）→ asm 事实 A；语义意图 B，留 P10 行为对照。
4. tokenNum DWARF 变量与 prompt_prefix_tokens 的精确对应（countrunes= rune 数）→ E2 A。

## 证据分级
E1 PromptJsonStruct/模板实体型地址+原图字符串解码（27 项常量全解）；E2 asm/伪代码逐坐标（3213 指令全段锚定）；E3 DB 边（←0xe89980 DIRECT；→replaceToolsQueryValue×2 DIRECT）；E5 三方一致；接口槽位 fun[3]/fun[43] 引自 ART-P06-094。

【勘误 S-20261214-001（R5AA）】模板缺省合并段（modelTypeTpl/paramTpl 双实例全槽 mergeTemplateDefaults）报告面未列——asm 覆盖补记；PromptJsonStruct 为本包本地异型（非共享型）；t.Name→Type 字段定性勘误。字符串锚 0x1af1b30/40/50 为 string 头表槽，数据本体 0x110c80d/0x1127261/0x1119a48。
