// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionForEval（MOD-033 chat_service 流式评测编排核心·Eval 变体，六核之一）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:805 |
| 指令数 | 2123（entry 0xdfc300，排他端 0xdfee45，body 11077B；槽位 11104B） |
| 反编译 | OK；本核 CALL 143 条==DB 集合精确相等 |

## 与 ForEvaluate（0xdf9040）的同构矩阵
骨架 13 段一一对应，差集仅：
| 维度 | ForEvaluate | ForEval |
|---|---|---|
| 模型参获取 | func1→getModelParamForEvaluate(0xe15000) | func1→getModelParamForEval(0xe156c0)（B 组） |
| 汇总日志文案 | "completions evaluate response:"（箱 0x1af3e40） | "completions eval response:"（箱 0x1af3e50） |
| 入口参数拷贝 | wbMove@0xdf90c0+duffcopy 内部入口 0x47468a@0xdf90ea（22 字段 MessageForEvaluate 全量拷贝） | makechan×5 先行 @0xdfc359-0xdfc3af；wbMove@0xdfc461 有、无 0x47468a duffcopy 内部入口调用（参数拷贝形态差异实证） |
| 段锚点偏移 | makechan 0xdf9100-0xdf9156 / newproc(func1) 0xdf9220 / selectgo 0xdf9276 / chanrecv2 0xdf932c / Unmarshal 0xdf93e1/0xdf96e0 / 审核门 0xdf9510+0xdf9589 / Publish 0xdf9a78/0xdf9df6/0xdfa8eb / GetRandomSensitiveAnswerReply 0xdf9c65 / token 族 0xdfab20-0xdfabe0 / Sleep 0xdfaeda / Marshal 0xdf9d73/0xdfae73 | makechan 0xdfc359-0xdfc3af / newproc(func1) 0xdfc4c2 / selectgo 0xdfc518 / chanrecv2 0xdfc5d0 / Unmarshal 0xdfc681/0xdfc980 / 审核门 0xdfc7a9+0xdfc829 / Publish 0xdfcd22/0xdfd08d/0xdfdb8b / GetRandomSensitiveAnswerReply 0xdfcf0c / token 族 0xdfddc0-0xdfde80 / Sleep 0xdfe16d / Marshal 0xdfcca0/0xdfd00f/0xdfe108 |
| 指令差 | 2134 | 2123（差 11，全部落在参数拷贝段与日志文案常量） |

## 被调族
同 ForEvaluate（坐标见上表）；func1 调 getModelParamForEval@0xdfef01(0xe156c0，B 组)；sensitive_word_repo.GetRandomSensitiveAnswerReply@0xdfcf0c；其余同。

## 错误出口与信封
同 ForEvaluate（错误经报告块+信封返回；事件通道关闭语义同上未在本组钉扎；成功终帧 Marshal）。

## 未决/证据
同 ForEvaluate ①②④；另：ForEval 无 22 字段参数 wbMove（vs ForEvaluate 有）——两变体参数拷贝形态差异已实证（duffcopy 0x47468a 有无），源码级原因留 P07。
