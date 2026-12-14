// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe87f00 — `middleware.(*middleware).updateParamByBrowser`（Browser 核；859 指令）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (m *middleware) updateParamByBrowser(c gin-core.Context, param chat_service.CompletionsParam) (CompletionsParam, error, int)` |
| 源位 | middle_process_browser.go:71（DWARF；局部变量 browserCnt/browserIndex/browserCfg BrowserStruct/wg sync.WaitGroup/rstLen *int/dayOfWeek/urlContent []string/searchRst/currentTime/weekdays [7]string 全数恢复） |
| 指令数 | 859（entry 0xe87f00，body_end(excl) 0xe890d8，body 4568B；master 槽位 4576B，两口径并存） |
| 调用方 | doProcessBrowser @0xe87beb（唯一 DB 直接入边）；下游 getUrlContent 0xe89320（经 func1）、func1 0xe89140/func2 0xe890e0/func1.1 0xea1620/func1.2 0xe892c0（间接/defer） |

## 分段表（段锚点法：每段=起始坐标/操作主题/关键字段写入/分支出口）

| 段 | 起始锚点 | 操作主题 | 关键写入 | 分支出口 |
|---|---|---|---|---|
| S1 工具扫描 | 0xe87fc2 循环头（len==7 门 @0xe87fff；名比较 0xe88012 0x776f7262/0xe8801b 0x6573/0xe88024 'r'；边界 0xe88083-0xe88086） | 遍历 param.Tools（元素 48B=6 qword）；`Name=="browser"`（len7：0x776f7262"brow"+0x6573"se"+'r'，0xe88012-0xe88024 三段立即数比较）计数 browserCnt、记 browserIndex | 局部 | cnt==0→返回原 param,nil,0（透传）；cnt>1→codeText[10108] mapaccess @0xe88490（MOV ECX,0x277c）+0xe88495 CALL→errors.errorString newobject；Index 越界→panicIndex |
| S2 配置解引用 | 0xe88098-0xe8809c（元素+0x28→cfg；len==0→0xe880a8 JZ 0xe8843e 透传） | browserCfg=Tools[browserIndex].Config（元素第 5 qword 指针）；len==0→透传 | — | len==0→透传返回 |
| S3 并发预算 | 0xe880d6 newobject(sync.WaitGroup 0x1009b20)+0xe880f5 wg.Add(n) 0x480560；0xe88101 newobject(int)+0xe8810e *rstLen=500 | 默认预算 500 | *rstLen=500 | 360GPT 门：0xe88115 len>=6+memequal(model[:6],"360GPT" @0x10f2506) ‖ strings.Index(model,"360gpt" @0x10f250c) 0xe88162 |
| S3a 360GPT 路 | 0xe881a0 getModelRedirect 0xe5e960（rel32 自证）→ GetModelConfig（admManageApi itab fun[1]@+0x20）→ cfg.?>0 则 *rstLen=?/2 | *rstLen | — |
| S3b 配置文件路 | else 分支 | config.GetCnf 0xd17160 @0xe88313→cfg.OpenaiModelConfig["prompt_tokens"]（map[string]map[string]int，err==nil 门）→ m=model 名 mapaccess1_faststr → v>0 则 *rstLen=v/2 | *rstLen | — |
| S4 扇出 | makeslice([]string,n)（wg newobject @0xe880d6-0xe880e0；wg.Add @0xe880f5；rstLen newobject @0xe88101） → 循环 newobject(closure{F,X0=wg,X1=[]string,X2=m,X3=c,X4=rstLen,X5=n})+newobject(fn{F=func2,X0,X1=idx,X2=val})+newproc | 每 URL 一 goroutine | urlContent 预分配 | — |
| S5 汇聚 | wg.Wait → 循环拼接：`"["+itoa(i+1)+"]"+msg[i].Role+"(url:"+url+")\n"`（0x10eeef4 "(url:" 5B；")\n" 2B；concatstrings×8 参数） | searchRst | — | searchRst==""→透传返回 |
| S6 时间/星期 | 0xe88958 duffcopy(0x4746de)；time.Now @0xe8897a 星期表 0x1b06d10（星期日..星期六 7×16B）；0xe8897a time.Now；0xe88980 time.Time.abs→周日序数（0x93a80=86400×… 模 7 算术）；Format 0x4ce960 @0xe889f6（LEA 0x1104aaa @0xe889ea）；全角逗号 concatstring3 @0xe88a35 | dateLine=currentTime+"，"+weekdays[dow]（concatstring3，"，"3B@0x10e9961 全角逗号） | — | dow>6→panicIndex |
| S7a 无 system 消息 | messages[0].Role!="system"（len6/0x74737973/0x6d65 门） | tmp=fmt.Sprintf("现在是%s。用户问题里的网址经过解析后提取出来的文本如下：%s" 85B@0x1137bd3, dateLine, searchRst)；messageTmp=[Message{Role:"system"(6B@0x10f2512),Content:iface(tmp)}]；growslice+typedslicecopy **前置插入** | param.Messages[0]=新 system | →返回 |
| S7b 已有 system 消息 | messages[0].Role=="system" | content 分型（string 直接取；[]interface{} 逐元素：string 拼接 / map[string]interface{} 值迭代拼接）→inputStr；fmt.Sprintf(85B 同)→newContent=concatstring3(inputStr,"\n",sTmp)；messages[0].Content=iface(newContent) | messages[0].Content | →返回（LAB 0xe88d22 汇合） |

## 与 updateParamByRetrieval 归一化对比（段级）
同构段：S1 工具唯一性扫描（browser/retrieval 名）、S3 预算双路（360GPT/配置文件）、扇出-汇聚（retrieval 为**同步**调用无 goroutine）、时间/星期、S7 注入（同样 85B 现在是…文本如下 格式）。差异：browser 异步 wg+func1 预算切分、外部 URL 抓取；retrieval 同步知识库 Search、七项配置校验、白名单答短路、defer 占位符清理。

## 关键证据坐标（补）
| 事实 | 坐标 |
|---|---|
| "browser" 比较字节 | 0xe88012/0xe8801b/0xe88024（0x776f7262/0x6573/'r'；len==7 门 @0xe87fff） |
| *rstLen=500 | 0xe8810e MOV qword [RAX],0x1f4 |
| 星期表 | 0xe88960 LEA RSI,[0x1b06d10]；0xe88971 duffcopy 0x4746de |
| 85B 格式串 | 0xe88b4a / 0xe88dce LEA 0x1137bd3（原图解码：现在是%s。用户问题里的网址经过解析后提取出来的文本如下：%s） |

## 未决问题（置信声明）
1. S3a GetModelConfig 返回的预算字段名（cfg.?>0→/2）→ 接口字段偏移 E2 实证，命名留 E1/接口表专项（B）。
2. S1 tools 元素 48B 结构（ToolStruct）字段名 → E1 类型解码专项（步长/比较偏移 A）。
3. goroutine 内写 urlContent[i] 无锁——依赖各 goroutine 写不相交下标（Go slice 元素并发写安全边界）→ P10 动态并发验证（asm A；竞争安全性 B）。

## 证据分级
E1 型 0x1009b20（WaitGroup）+ 原图字符串解码（星期表/格式串/时间格式）；E2 asm/伪代码逐坐标；E3 DB 边（←0xe876e0 DIRECT；func1/func2 经 funcval）；E5 三方一致。

【勘误 S-20261214-001（R5AA 波2 复核裁示成立×4）】S1 扫描比较字段=ToolStruct.Type（+0x00）非 Name；S3a 预算=ModelConfigData.SuperParams.To.PromptTokens（+0xe0 DWARF 链）非 cfg 直取；回写形态=全结构 typedmemmove 344B *reply=replyNew；datasets.Crawl 为三元 (string,int,error)（errno 丢弃）。
