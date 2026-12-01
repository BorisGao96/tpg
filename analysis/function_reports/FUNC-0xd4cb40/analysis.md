# FUNC-0xd4cb40 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetResult`（敏感词结果路由：遗留 key→Check / 其余→getApiResult）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResult(c core.Context, word string, source string) (bool, string, error, int)`（DWARF 原型：(*repo).GetResult(repo *r, gin_core.Context c, string word, string source, bool ~r0, string ~r1, error ~r2, int ~r3)；RTTI 方法签名 `func (*repo) GetResult(core.Context, string, string) (bool, string, error, int)`，方法属 *sensitive_word_repo.repo @0x1058d00。导出方法） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:577（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 140（entry 0xd4cb40，排他端 0xd4cd85，body 581B=0x245；asm 头部标签 body_end(excl)=0xd4cd84 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=608（=0x260，pclntab 槽位口径 entry..next entry 0xd4cda0，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——导出方法在本包内无静态直呼方，跨包调用经接口 itab 动态派发（repo 接口方法），静态边集不收录；不视为缺失（同批 UniSensitive/UniSensitiveImage/InterventionAnswer/GetAiCloudImageResult 同形态） |
| 出边 | 直呼 7 条：intid.ApiKeyString(0xd1ab20) @0xd4cb84 / runtime.memequal(0x407780) @0xd4cba9、@0xd4cbe0、@0xd4cc16、@0xd4cc41 / (*repo).Check(0xd47ac0) @0xd4cc76 / getShortAnswer(0xd4cda0) @0xd4ccc3 / (*repo).getApiResult(0xd4cf60) @0xd4cd00 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4cd57；间接 0 条。内部 JMP 0xd4cb9b/0xd4cbc3/0xd4cbcd→0xd4cbf1、0xd4cbfa/0xd4cc08→0xd4cc27、0xd4cc33→0xd4cc46（四段 key 比较链）；0xd4ccb4/0xd4ccc8/0xd4ccd7→0xd4cce6（answer 短答后汇合）；morestack 回环 0xd4cd80→入口。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5；凭据字面量按 §12 只记坐标+形状）
```go
// repo_result.go:577
func (r *repo) GetResult(c core.Context, word string, source string) (bool, string, error, int) {
    apiKey := intid.ApiKeyString(c)                // 0xd4cb84 CALL intid.ApiKeyString(0xd1ab20)（从 Context 取 API key 串）
    if apiKey == <K2> || apiKey == <K3> ||         // 0xd4cb93 CMP RBX,0x35（len==53）→ 0xd4cba9 memequal vs K2@0x112c338
       apiKey == <K4> || apiKey == <K5> {          // 0xd4cbc5/0xd4cba4 链式比较（写屏障无关）：K3@0x112c36d(0xd4cbcf LEA/0xd4cbe0 memequal)、
                                                   //   K4@0x112c3a2(0xd4cc0a/0xd4cc16)、K5@0x112c3d7(0xd4cc35/0xd4cc41)
                                                   //   <K*> = 53B 凭据形体字面量 "fk"+10数字+"."+40字符（§12 脱敏，导出件已标记）
        return r.Check(c, word, source)            // 0xd4cc76 CALL (*repo).Check(0xd47ac0)：遗留 key 直通内部检查流程
    }
    if source == "answer" {                        // 0xd4cc89 CMP RDX,0x6；0xd4cc97 CMP dword [RDX],0x77736e61（"answ"）；0xd4cc9f CMP word [RDX+4],0x7265（"er"）
        getShortAnswer(word)                       // 0xd4ccc3 CALL getShortAnswer(0xd4cda0)——返回值被丢弃（仅触发副作用？无；原样调用后不接返回值，编译器保留调用）
    }
    return r.getApiResult(c, word, source)         // 0xd4cd00 CALL (*repo).getApiResult(0xd4cf60)：外部 SO 服务流程
}
```
- 路由语义：apiKey 命中四个 53B 遗留凭据（本组 5 个 fk 形体字面量中的后 4 个，坐标 0x112c338/0x112c36d/0x112c3a2/0x112c3d7；第 1 个 0x112c303 仅被 Check 引用）→ 走 (*repo).Check（内部产品敏感词流程）；否则走 (*repo).getApiResult（外部 SO 敏感词服务流程）。source=="answer" 时先调 getShortAnswer(word)——其返回值在本函数被丢弃（asm 0xd4ccc3 CALL 后无接收），属调用即弃；真实截短效果由 getApiResult 内部自行再调（见 getApiResult 报告）时生效，此处为冗余调用形态，如实登记。
- DWARF 未解析局部名：isHit（bool）、errCode（int）、apiKey（string）、sensitiveWord（string）、err。
- 四元组返回 (bool,string,error,int) 由 Check/getApiResult 的返回值直接转发（寄存器级透传，Ghidra multireturn 结构）。
- 帧大小 0x70。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ApiKeyString 调用 | 0xd4cb84 CALL 0xd1ab20 |
| 遗留 key 判定（4 段） | len 检查 0xd4cb93/0xd4cbc5/0xd4cc00/0xd4cc2b（CMP RBX,0x35）；memequal 0xd4cba9/0xd4cbe0/0xd4cc16/0xd4cc41 CALL 0x407780；字面量坐标 0xd4cb9d→0x112c338、0xd4cbcf→0x112c36d、0xd4cc0a→0x112c3a2、0xd4cc35→0x112c3d7（§12：值已从导出件脱敏为 <redacted:53B@…> 标记，len 0x35 保留） |
| Check 转发 | 0xd4cc76 CALL 0xd47ac0 |
| source=="answer" 判定 | 0xd4cc89 `CMP RDX,0x6`；0xd4cc97 `CMP dword [RDX],0x77736e61`；0xd4cc9f `CMP word [RDX+0x4],0x7265`（内联立即数比较，无 rodata 引用） |
| getShortAnswer 冗余调用 | 0xd4ccc3 CALL 0xd4cda0（返回值不接收） |
| getApiResult 转发 | 0xd4cd00 CALL 0xd4cf60 |
| 栈扩容检查 | 0xd4cb40-0xd4cb4c 前导；0xd4cd57 CALL 0x471de0 + 0xd4cd80 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 构造（140 指令逐查）；纯路由逻辑。

## 未决问题
1. 四个 53B 遗留 API key 的发放主体与失效状态属凭据管理问题，非逆向语义问题；已按 §12 在导出件脱敏并在 ISSUE 体系留痕建议（本报告不重复登记 issue_id，待 registrar 汇总）。
2. getShortAnswer 在本函数的调用即弃形态是否为源码笔误（应使用其返回值）不可从二进制判定，如实登记为行为事实。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标（含内联立即数 "answer" 比较）；E3 DB 调用边（0 静态入边——接口派发形态说明）；E5 ELF 数据直读（四个 53B 凭据形体字面量坐标+长度核实，值不落撰写面）。
