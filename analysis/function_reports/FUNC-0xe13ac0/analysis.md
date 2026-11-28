// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionNotStreamForEval（MOD-033 chat_service 非流式评测编排核心·Eval 变体，六核之一）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:2689 |
| 指令数 | 937（entry 0xe13ac0，排他端 0xe14ff9，body 5433B；槽位 5440B） |
| 反编译 | OK；本核 CALL 100 条==DB 集合精确相等 |

## 与 NotStreamForEvaluate（0xe12300）的同构矩阵
骨架 12 段一一对应，差集：
| 维度 | NotStreamForEvaluate | NotStreamForEval |
|---|---|---|
| 模型参获取 | getModelParamForEvaluate@0xe12353 | getModelParamForEval@0xe13b28（B 组 0xe156c0） |
| 发送方映射 | {"USER"→"user","BOT"→"bot"} @0xe1242a/0xe12472 | {"user"(4B)→?,"model"(5B)→?} @0xe13bea/0xe13c32（键值常量 0x10ea553/0x10eeec2 已解码，映射值解码留 P07） |
| 汇总日志文案 | "completions evaluate response:"（箱 0x1af3e40） | "completions eval response:"（箱 0x1af3e50） |
| 报告块数 | 5 | 4（0xe13cad-0xe13e0f / 0xe14370-0xe144cf / 0xe14520-0xe14681 / 0xe14c41-0xe14da1） |
| 指令差 | 1044 | 937（差 107：报告块×1+消息循环形态差异） |
| 段锚点 | Unmarshal 0xe124?? 区 / 审核门 0xe123a0 / 敏感核 0xe1286b→Eval: 0xe14028 / redirect 0xe12996→0xe14156 / 模型分发 0xe12ac5 区→0xe143xx 区 / 答案审核 0xe13244+0xe13280→0xe147b5+0xe147e8 / 终帧 0xe1356b/0xe13624→0xe14ae0/0xe14b96 | |

## 被调族
同 NotStreamForEvaluate，坐标按上表替换；getModelParamForEval@0xe13b28(0xe156c0)；getCompletionTraceLogData×6。

## 错误出口与信封
同 NotStreamForEvaluate；报告块模板 ×4。

## 未决/证据
同 NotStreamForEvaluate ①②；另 Eval 变体无 getCompletionTokens 调用差（Evaluate 有 @0xe13224，Eval 有 @0xe14795——两变体均有，仅坐标异）——勘误：两核均有 token 打点。
