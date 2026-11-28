// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionNotStream.func2（敏感词输入 goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:2481 |
| 指令数 | 170（entry 0xe11b40，排他端 0xe11f0b，body 971B；槽位 992B） |
| 派生点 | NotStream 父核 0xe10ec0（newproc）（newproc） |
| 本闭包 CALL | 17 条直呼==DB 集合精确相等 |

## 角色与捕获
goroutine 体。捕获 8 字段（闭包对象 X0..X7）：params(*CompletionsParam)、whiteAnswer(sensitive 串槽)、tmpErr、tmpErrCode、self、c(拷贝 Context)、dispatchMap、errorInfo。
defer funcN.1（panic-recover）经静态 funcval（本实例对应 cs.(*service).doProcessQuestionNotStream.func2.1）+ open-coded deferBits 标志（asm flag byte @栈槽，1=armed）。

## 执行序列
1. duffzero 0x474334 + duffcopy 0x47461a（params 局部）
2. t0 := time.Now
3. processSensitiveInput(0xe02ae0，D 组) 调用（RDI=dispatchMap 传参已证——NotStream.func1：闭包槽位 unpack [RDX+0x38]=X6=dispatchMap→[RSP+0x358]，RDI=[RSP+0x358]@0xe12053→CALL@0xe12072，RAX=[RSP+0x2f8]/RBX=itab 0x1b13918/RCX=[RSP+0x300]；Stream.func1 RDI=[RSP+0x358]@0xe068b3→CALL@0xe068d2（与 NotStream 实例指令流同构，33 处仅 reloc 差异）；112B 栈参片段=从 &params.Model.len 起 7×16B duffcopy 块）
4. 返回写回：params.Model 写回、*whiteAnswer=ret1、*tmpErr=ret2、*tmpErrCode=ret3；err!=nil → errorInfo.Error/ErrorCode 共享槽发布
5. elapsed := time.Since(t0) → c.Set("sensitive_input_cost", ms)（convT64+Context.Set itab 分发）
6. deferBits=0 → CALL cs.(*service).doProcessQuestionNotStream.func2.1（panic-recover 收尾）

## 被调族
D 组：processSensitiveInput@0xe02ae0（dispatchMap 标志写者，语义衔接见 D 组）；gin Set（itab，ART-P06-094）；time.Now/Sub；convT64；morestack。
## 未决/证据
dispatchMap "2-x"/"3-x" 键由 processSensitiveInput 写入（本闭包无 mapassign 直呼）——键值语义（错误/白答案/未命中三态推断）归属 D 组定案。置信 A（asm 全坐标）。
