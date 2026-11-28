// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe16380 — `chat_service.(*service).getModelParam`（主链模型参数组装·巨核）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:2947 |
| 指令数 | 2174（entry 0xe16380，排他端 0xe18fd3，body 11347B；槽位 11360B=13B 填充） |
| 出边 | 130 直呼+8 间接==DB；入边 2：processModelGenerate @0xe0358e、processModelGenerateNotStream @0xe03f8b |
| decompile | FAILED（Ghidra `Join address range not covered`）→ asm-first |

## 主干流程（前 2/3 段逐指令实读；尾段骨架级——深度声明见末节）
```go
func (s *service) getModelParam(c core.Context, ...) (model string, x string, ... , err error, code int, ...) {
    // ① 配置快照 0xe163b5-0xe1641c：GetCnf() 56B 值返回 duffcopy×2；err→默认集返回
    //    默认集：EBX=5、XMM0=1.0、ESI=7（@0xe1641e-0xe16438）
    // ② QID/模型配置查表 0xe1643d-0xe165ef
    //    cfg 布尔对 [cfg+0x1b0/+0x1b1]→[0x204]/[0x205]
    //    map[string]int(0xf8c440)[FormatInt(AdmQidInt(c),10)] → int 参数（mapaccess2，miss→默认 5）
    //    map[string]int[RequestModelString] → 覆盖；map[string]float64(0xf8c3e0)[同键] → Temperature（miss→1.0）
    //    map[string][]string(0xf8c560) + map[string]map[string]int(0xf8c500) 同法
    // ③ 模型重定向 0xe16709/0xe16789：getModelRedirect(0xe16060) 键 "360gpt-pro"/"360gpt-pro-perf"
    //    命中→模型变量替换 @0xe168b4
    // ④ GPU 门控 0xe167d1-0xe16b65 与 0xe169cd-0xe16a71（360/非 360 两路各一次）
    //    gpu := s.gpuUsage.fun[0](model...)（s+0xa8 接口）；==-1.0(0x1af0f48 哨兵)→跳过
    //    ContextIsNil(c) 后 c.Set("model_usage", convT64(gpu))（fun[43] 间接 @0xe16836/0xe16a32）
    //    gpu > 阈值([0x288] 配置或默认)或 > *[0xfa0] → 超限：
    //      log.Error(c,"model gpu usage exceed limit ",gpu) @0xe16b6a-0xe16bf4
    //      codeText[10146]@0x2262398 → errors.callers → 24B 错误对象(0x1005b80)
    //      return (model, "", 0, <0x1af6520 静态空值>, err, 10146) @0xe16c8f-0xe16cc0
    // ⑤ GetModelConfig(重定向模型, c) fun[1] @0xe16cf0：112B 值返回；err→0xe17345
    //    cfg+0x3a 旗标 特型分支（同 Eval 家族）：特型模型 "360GPT_S2_V10.2.72"(18B)/"360GPT_S2_V10.2.1.72"(20B)
    //    且 *arg 非空 → 0xe18ab5 切片装配
    // ⑥ zhinao 提示注入 0xe16e30-0xe171xx
    //    promptMap := GetCnf 值>0 ? cfg.map : 本地 map{"zhinao":<64B 提示>, "360zhinao-turbo-safetyguard-bf16-16k-250807":同}
    //    prompt := promptMap[model]（mapaccess1_faststr @0xe17045）
    //    model∈{zhinao, 360zhinao-turbo-safetyguard} → messages[0].Role=="system" 且 Content≠nil 时
    //      Content 类型分支（string 直取 / []interface{} itab 0xf29fe0）与 prompt 合并（0xe1713e-0xe171e5→0xe17d45/0xe17db6）
    // ⑦ function 字段门控 0xe18e9d-0xe18ed0：len ≤ 0x800 否则模型回退 "360GPT_S2_V10.1_AGENT"
    // ⑧ ApiKeyShortString(c) 白名单扫描 0xe18ed5-0xe18f92（列表元素 memequal，旗标 [0x207]）
    // ⑨ 返回装配：RAX:RBX=model、错误对象 R9、错误码 R10（GPU=10146；marshal 族=10120，Marshal 块 @0xe17615/0xe18611/0xe186d6）
}
```

## 参数源矩阵（已实证部分）
| 参数 | 来源 | 坐标 |
|---|---|---|
| 全局默认 | config.GetCnf 快照 | 0xe163d3/0xe16fb3 |
| QID 级 int/float/[]string/map | mapaccess2_faststr(FormatInt(AdmQidInt(c),10)) | 0xe16475/0xe1656d |
| 模型级覆盖 | mapaccess2_faststr(RequestModelString(c)) | 0xe164c0/0xe16587 |
| 模型重定向 | getModelRedirect("360gpt-pro"/"360gpt-pro-perf") | 0xe16709/0xe16789 |
| GPU 额度 | gpuUsage.fun[0]（-1.0=不可用哨兵） | 0xe167d1/0xe169cd |
| 模型配置旗标 | admManageApi.GetModelConfig fun[1]（cfg+0x3a byte） | 0xe16cf0 |
| zhinao 系统提示 | GetCnf 覆盖>0 ? cfg.map : 本地 {"zhinao"/43B 模型: 64B 提示 `29a1ad27 policy:cn 你是360公司开发的智能聊天助手`} | 0xe16f15-0xe17045 |
| function 载荷上限 | "function" 串长 ≤0x800 | 0xe18e9d-0xe18eb5 |
| 回退模型 | "360GPT_S2_V10.1_AGENT"(21B@0x1104a6b) | 0xe18eb5-0xe18ec4 |
| ApiKey 白名单 | ApiKeyShortString(c) vs 列表 memequal | 0xe18f48-0xe18f8d |

## 与 Eval/ForEvaluate 变体差异
见 FUNC-0xe156c0 报告三变体差异表。要点：本函数为唯一带 GPU 门控（10146 错误契约+errors.callers 错误对象）、zhinao 系统提示注入、function 载荷门控与模型回退的变体；Eval/ForEvaluate 均为纯参数组装。

## 未决问题
1. 【骨架级声明】0xe17113-0xe179a5 消息装配细节、0xe17fd3-0xe18ab5 特型切片装配、0xe18e40 N 分支循环未逐指令展开（出边/入口坐标全录，evidence 标 PARTIAL）——复审增补后才能宣称该区 F06。
2. 返回值寄存器全表（RAX/RBX=model、R8=静态空值 0x1af6520、R9=err、R10=code 外的槽位）与调用方 processModelGenerate 的消费映射留对接批次互证。
3. map[string]map[string]int(0xf8c500) 键值语义（QID→模型→int）未逐项。
4. 0x1af6520 静态空值常量的字面量内容未解码（rtype 相邻区）。

## 证据分级
E2 asm 前 2/3（0xe16380-0xe18ed5）逐指令+尾段结构级；E3 DB 边 1:1；E1 rodata 全量串+配置 map 四型 typelink；E5 与 Eval 双变体结构对照+codeText/gpuUsage 接口同源互证。**深度声明：PARTIAL 区（上列 1）不得计入全分支 F06 完成度，已如实标注。**
