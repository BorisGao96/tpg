// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe8f760 — `middleware.(*middleware).updateParamByRetrieval`（Retrieval 巨核；1962 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) updateParamByRetrieval(c gin-core.Context, param chat_service.CompletionsParam) (CompletionsParam, error, int)` |
| 源位 | middle_process_retrieval.go:93（DWARF；局部 retrievalCnt/retrievalIndex/rstLen int、cfgContent ConfigExtCnfFile、isHasContext bool、realModel、retrievalPromptTpl、searchRst、query、tplTmp、modelPromptTokensMap、openaiModelConfig 全数恢复） |
| 指令数 | 1962（entry 0xe8f760，body_end(excl) 0xe91fa6，body 10310B；master 槽位 10336B，两口径并存） |
| 调用方 | doProcessRetrieval @0xe8f40b（唯一 DB 直接入边）；下游 getRetrievalResult 0xe92200 @0xe906ed（同步，rel32 自证 ✓）、getModelRedirect 0xe5e960 @0xe90482（跨批）、util.ContextIsNil 0xd174c0 @0xe90720、intid.RetrievalWhiteAnswer 0xd1aca0 @0xe9076d、defer func1 0xe91fc0（注册 @0xe8f7f1） |
| 异步性 | **无 newproc**——与 browser 扇出不同，检索为同步调用（newproc 0 命中） |

## 分段表（段锚点法；反编译 OK；每段：起始坐标/主题/关键字段写入/分支出口）

| 段 | 起始锚点 | 操作主题 | 关键写入 | 分支出口 |
|---|---|---|---|---|
| S-defer | 0xe8f7c0-0xe8f828 | **入口注册 open-coded defer**：funcval{F=0xe91fc0, X0=&param}→[RSP+0xdb8]，标志 [RSP+0x207]=1 | — | 所有出口触发 func1 剥残余 {{#context#}} |
| S1 工具扫描 | 0xe8f8ec 循环头 | 遍历 param.Tools（48B 元素），Name=="retrieval"（len9 0x6176656972746572+'l'）计数 | retrievalCnt/Index | cnt==0→透传返回；cnt>1→errors.New(codeText[0x2786=**10118**]) |
| S2 RetrievalStruct 校验① | 0xe8f91b（len9 门）/0xe8f938（always 比对）；none/其他→0xe9016c 10117 | cfg.Switch?(首 string len6)：=="always"(0x61776c61+0x7379) 或空→继续；=="none"(0x656e6f6e)→**透传返回**；其他→errors(codeText[0x2785=**10117**]) | — | 3 出口 |
| S3 校验② query/cfg 字段 | 0xe8ffda（MOV ECX,0x2779=10105） | cfg.<查询串>(元素第 4/5 qword) 为空→errors(codeText[0x2779=**10105**])（后续以尾 user 消息兜底） | — | — |
| S4 校验③ 数值域 | top_k=[R8+0x30]（CMP 0 @0xe8f9f4/CMP 0x14 @0xe8fa03→0xe8feda 10119）；score=[R8+0x38] @0xe8fa0e（vs 1.0 常量 0x1af0e78→0xe8fdda 10104）；rerank 阈值=[R8+0x40] @0xe8fa38→0xe8fcdc 10153；rerank 模式 @0xe8fa90→0xe8fab4 10154 | top_k(cfg qword[6])==0→**默认 3**；>20(0x14)→errors(0x2787=**10119**)；score 阈值(cfg[7] float)<0 或 >1→errors(0x2778=**10104**)；rerank 阈值(cfg[8])<0 或 >1→errors(0x27a9=**10153**)；rerank 模式(cfg[9]/[10] string)∉{"", "normal"(6B), "interleave"(9B)}→errors(0x27aa=**10154**) | top_k 默认 3 | 5 错误出口（错误码与 doProcessRetrieval 特判集一一对应 ✓） |
| S5 query 兜底 | 0xe8fc96 | query 空→扁平化尾 user 消息 Content（string/[]interface{} 分型，同族助手） | query | query 仍空→透传返回 |
| S6 预算 | 360GPT 门→0xe90482 getModelRedirect；rstLen 兜底 0x1f4 @0xe9067f | 360GPT 门（memequal "360GPT"/Index "360gpt"，与 browser 同序列）→getModelRedirect(m,c,model) @0xe90482+admManageApi.GetModelConfig(fun[1]@+0x20)；else config.GetCnf()@0xd17160→OpenaiModelConfig["prompt_tokens"]→map[model] | rstLen（默认 0x1f4=500 兜底 @0xe9067f） | — |
| S7 同步检索 | 0xe906ba-0xe906ed | m.getRetrievalResult(c, query, retrievalCfg, rstLen) @0xe906ed；返回串即 searchRst | searchRst | len==0→0xe908e3 **透传返回**（无注入无 Set） |
| S8 状态打点 | 0xe90720 | util.ContextIsNil(c)==false→c.Set("is_retrieval_empty"(18B@0x1100a8f), **false**(静态 0x2212ac0 字节=0)，bool 型 0xf3a500) fun[43]@+0x170 | c.Set | — |
| S9 白名单答短路 | 0xe9076d | intid.RetrievalWhiteAnswer(c) 非空→0xe90865 **透传返回**（跳过注入；白名单应答由下游经 context 键消费） | — | 2 出口 |
| S10 注入① system 含标记 | 0xe9077b（system len6 门）-0xe90845（标记 Index 分支） | messages[0].Role=="system" 且 Content 分型扁平化含 "{{#context#}}"（strings.Index>=0）→newContent=扁平串.Replace("{{#context#}}", searchRst)（strings.Replace 0x514980×2）；messages[0].Content=iface(newContent) | messages[0].Content | — |
| S11 注入② 其他 | 0xe90c1d-0xe90df5（convTstring 序列 0xe90c40/0xe90cea/0xe90f11；LAB_00e90df5 汇合） | 模板兜底：fmt.Sprintf(retrievalPromptTpl, searchRst)（Sprintf 0x5001c0×2 之一）+concatstring3(前缀,"\n",格式化)→messages[0].Content=iface(...)（无 system 或无标记路的写回；LAB_00e90df5 汇合） | messages[0].Content | — |
| S12 返回 | 0xe908c2 等三处 epilogue | duffcopy 回传 param（[0xdb8] funcval=返回值拷贝桩+defer 触发） | — | return param,nil,0 |

## 与 updateParamByBrowser 归一化对比（段级）
同构：S1 工具唯一性（名不同）、S6 预算双路（同 360GPT/prompt_tokens 序列）、S10/S11 注入（同 85B 格式族系）。差异：retrieval **同步**（无 goroutine/wg）、**七项校验段**（browser 无）、白名单答短路（browser 无）、defer 占位符清理（browser 无）、is_retrieval_empty 状态键（browser 无对应）。

## 关键证据坐标（补）
| 事实 | 坐标 |
|---|---|
| defer 注册 | 0xe8f7f1 LEA func1；0xe8f818 存 [0xdb8]；0xe8f820 标志=1 |
| 校验错误码 | MOV ECX 序列 0xe90265 0x2786/0xe9016c 0x2785/0xe8ffda 0x2779/0xe8feda 0x2787/0xe8fdda 0x2778/0xe8fcdc 0x27a9/0xe8fab4 0x27aa（与 doProcessRetrieval 0xe8f4a0-0xe8f4e0 对齐） |
| top_k 默认 3 | cfg[6]==0→MOV 3；>0x14→10119 |
| Set 键 | 0xe90740 LEA 0x1100a8f（18B "is_retrieval_empty"）；0xe9074c bool 型 0xf3a500；0xe90753 值 0x2212ac0（原图 0x00=false） |
| 注入 | strings.Replace 0x514980 ×2；Sprintf 0x5001c0 ×2；"
" 1B 汇接 @0xe90df5 段 |

## 未决问题（置信声明）
1. RetrievalStruct 字段名（switch/query/top_k/score 阈值/rerank 模式+阈值）→ E1 类型专项（偏移+校验序 A；命名 C）。
2. 白名单答非空即"透传返回"的下游消费路径（is_retrieval_empty/retrieval_white_answer/datasets 三键的读取方）→ P08 数据流/仓储批（写入事实 A；消费 C）。
3. S11 无标记兜底格式的 retrievalPromptTpl 文案 → 格式串 LEA 坐标已锚（0xe90cea/0xe90f11 convTstring 邻域），全文解码留证据补充（B）。
4. 静态 false 的 is_retrieval_empty：空搜索路径不设键（0xe908e3 透传）——"键存在=false"语义由消费方解释（asm A；设计意图 C）。

## 证据分级
E1 原图字符串/型地址解码；E2 asm/伪代码逐坐标（1962 指令全段锚定）；E3 DB 边（←0xe8eea0 DIRECT；→0xe92200 DIRECT；func1 经 defer funcval）；E5 三方一致；接口槽位 fun[43]/GetModelConfig fun[1] 引自 ART-P06-094 与 B11 契约。


> 复审勘误注记（B12 复审 P2，2026-11-28）：本文件此前将 errno 0x27a9/0x27aa 误标为 10121/10122；正确值 10153/10154（10121/10122=0x2789/0x278a，全组 asm 零存在）。hex 锚点与控制流未改动。

【勘误 S-20261214-001（R5AA）】「rerank 阈值 cfg[8]→10153」字段定性勘误——实为 Setting.FaqScore（+0x40，UCOMISD 0.0/1.0@0x1af0e78）；rstLen 兜底两路均 /2（0xe90548/0xe906ad 除 2 折叠）；TopK 边界 CMP 0x14 JA（无符号折叠：<0‖>20）。
