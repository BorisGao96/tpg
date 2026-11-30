# FUNC-0xd375c0 — `openai_model_repo.removeImageMarkdown`（响应后处理：剥离 markdown 图片语法）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func removeImageMarkdown(input string) string`（DWARF prototype：包级函数，无接收者） |
| 源位 | repo_result.go:338（DWARF decl） |
| 指令数 | 67（entry 0xd375c0，排他端 0xd376aa=funcs_full.tsv end 列；asm 头部 body_end(excl) 0xd376a9 恒小 1 禁用），body 0xea=234B；pclntab 槽位 0xd375c0..0xd376c0=256B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd376c0（GetResultNotStream，组 b） |
| 入边 | 1 条 CALL_DIRECT（DB）：GetResultNotStream @0xd3a2eb（FUNC-0xd376c0，组 b） |
| 出边 | 5 条全 CALL_DIRECT（DB）：regexp.MustCompile @0xd375e8、regexp.(*Regexp).ReplaceAllString @0xd37600、runtime.panicSliceB @0xd37679/0xd37686、runtime.morestack_noctxt @0xd37696 |

## 语义（伪源码重建；asm+伪代码+ELF 直读一致，E5）
```go
func removeImageMarkdown(input string) string {
    re := regexp.MustCompile(`!\[.*?\]\(.*?\)`)          // 0xd375dc 模式 0x10fd824/0xf（15B，ELF 直读 `!\[.*?\]\(.*?\)`）→ 0xd375e8 MustCompile(0x61b740)
    result := re.ReplaceAllString(input, "")             // 0xd37600 ReplaceAllString(0x61c2c0)，替换串为零串
    if len(result) >= 2 && result[:2] == "![" {          // 0x5b21 小端立即比较（'!'=0x21,'['=0x5b）
        result = result[2:]                              // 越界 → panicSliceB @0xd37679
    }
    if len(result) >= 1 && result[0] == '!' {            // 单字节 0x21 比较
        result = result[1:]                              // 越界 → panicSliceB @0xd37686
    }
    return result
}
```
- 每次调用重新 `regexp.MustCompile`（非包级缓存正则）——功能正确但有重复编译开销（性能观察，非正确性问题）。
- 三段式清洗：①正则删除完整 markdown 图片 `![alt](url)`；②残留前缀 `![` 再切（正则未命中的截断输入）；③残留前导 `!` 再切。边界检查为编译器生成下标保护，len 已先判、panicSliceB 为理论防御路径（静态不可达于正常输入）。
- 伪代码 `sVar3.len < 2` 分支的 `*(short*)str == 0x5b21` 为两字节前缀比较的直接证据（E2）。

## 端点/协议语义
- 非端点函数：纯字符串后处理。调用场景：GetResultNotStream（组 b）在返回前对模型响应文本剥离图片 markdown（即模型若以 `![...](...)` 形式回图，则该语法被移除——实际图片数据不经此文本通路）。
- 与 images 族端点互补：GetImagesGenerationsResult 负责出图请求，removeImageMarkdown 负责文本响应的图片语法清理；二者在 MOD-022 内共同构成图片链路（推断，最终拼接关系在 GetResultNotStream/组 b 报告确认）。

## 并发面
- 无共享状态（包级函数，全部栈局部）；regexp.Regexp 并发安全（标准库保证）；无 goroutine/channel/defer。静态无竞争嫌疑。

## 未决项
1. `!\[.*?\]\(.*?\)` 用非贪婪匹配，多图片/跨行场景行为（`.` 不匹配 \n）待 P07 重建时用样例回归；2. 残留 `![`/`!` 前缀清理分支的触发输入形状（截断响应）建议 P10 用合成样本覆盖。

## 证据分级
E1 ELF（模式串直读）；E2 asm/伪代码逐坐标；E3 DB 调用边（入 1 出 5）；E5 三源交叉（串内容、立即数 0x5b21/0x21、调用链）。
