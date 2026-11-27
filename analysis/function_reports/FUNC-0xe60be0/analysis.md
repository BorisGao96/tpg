// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamForNoFilter
// function_id: FUNC-0xe60be0
# FUNC-0xe60be0 — `middleware.(*middleware).checkParamForNoFilter`（无过滤变体参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamForNoFilter(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | middle_param_validate.go:203（DWARF） |
| 指令数 | 1234（entry 0xe60be0，body_end(excl) 0xe625fd，body 6685B；master pclntab 槽位 6688B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | ParamValidateForNoFilter.func1（FUNC-0xe5f120，B2；放行判定 httpCode==200） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
与 `checkParam`（FUNC-0xe5f600）同构，差异逐条：
```go
// ① content_filter 门更严：只要字段出现即拒（无 == false 判定）
if p.ContentFilter != nil {
    log.Error(c, "check param part param not allow", "content_filter")
    return 400, 1001, "非法参数content_filter"                  // 26B（0xe611ee MOV EDI,0x1a）
}
// ② 白名单循环同构（param.Model / RequestModelString 双比对）
// ③ checkParamRange 同构
// ④ token 预算同构（360GPT→GetModelConfig；否则 cnf 两级 map；默认 1024/2048）
//    messages 过长（49B）与 总额超限（86B）两条 400/1001 文案路径同构
// ⑤ 新增 PreReportUse 配额预扣（admManageApi fun[4]@itab+0x38）：
reqModel := intid.RequestModelString(c); reqId := intid.RequestIdString(c)
resp, code := m.admManageApi.PreReportUse(c, PreReportUseParam{...})   // 0xe61cab [RDX+0x38]=fun[4]；call 0xe61ce6
switch code {
case 0x7598: log.Error(c, "pre report apikey not enough", 30072); return 401, 1004, codeText[1004]
case 0x7597: log.Error(c, "pre report apikey day limit", 30071); return 401, 1006, codeText[1006]
case 0x7595: log.Error(c, "pre report apikey not exist", 30069); return 401, 1007, codeText[1007]
case 0x7596: log.Error(c, "pre report apikey expire", 30070);  return 401, 1008, codeText[1008]
default:     log.Error(c, "pre report error unknown", code);   return 500, 1003, codeText[1003]
}
c.Set("adm_pre_report_use_pid", resp.Data.Pid)
// ⑥ VIP QID 表同构（9 QID + is_vip_qid Set）→ default_max_tokens/completions_param_n Sets
// ⑦ 规范化回写 → (200, 0, "")
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 主体区段 | fun[37] 0xe60c27/0xe60c4f；ReadAll 后还原 assertI2I2 区段；ShouldBindJSON 0xe60ca9；绑定失败链 0xe60e12-0xe60f52 |
| GetKeyInfo | 0xe610bb `[RCX+0x18]`（fun[0]）；call 0xe610e0；err→500（0xe6121e MOV EAX,0x1f4） |
| content_filter 门 | 仅 `!= nil`（伪代码 439-455 行区段；与 checkParam `==false` 的差异）；0xe611ee `MOV EDI,0x1a`（26B@0x110b195） |
| checkParamRange err | 0xe61660 `MOV EAX,0x1f4`；12B"非法参数"返回 0xe617ce `MOV EDI,0xc` |
| GetModelConfig err | 0xe61de4 `MOV EAX,0x1f4` |
| PreReportUse | 0xe61cab `[RDX+0x38]`=fun[4]；call 0xe61ce6；参数结构 duffzero 0x474379+duffcopy 0x4746c2（KeyVal/Model/UseTokensReq/UseTokensRep/Images/ImgW/ImgH/ReqId/UserId/Action） |
| 401 族 | 0xe62235/0xe622ec/0xe623a4/0xe6245b `MOV EAX,0x191` 四分支（(401,1004/1006/1007/1008)，reason=codeText 查表键 0x3ec/0x3ee/0x3ef/0x3f0）；default→(500,1003)（键 0x3eb） |
| pid Set | "adm_pre_report_use_pid" 22B（伪代码 887 行区段，convT64(Data.Pid)） |
| VIP/Sets/回写 | makemap hint 9+mapassign ×9；Sets；Marshal→NopCloser→(0xc8,0,0) 0xe6217a |

## 未决问题（置信声明）
1. PreReportUseParam 字段名由 Ghidra DWARF 重建（KeyVal/Model/UseTokensReq/UseTokensRep/Images/ImgW/ImgH/ReqId/UserId/Action，置信 B）；resp.Data.Pid 路径同前。
2. 401 族 5 个 codeText 键值内容属 MOD-012 code 包（沿用 EV-P06-016 沿革）。
3. `checkParamRange`/`GetModelConfig` 内部同 checkParam 未决项。

## 证据分级
E1 类型/接口（PreReportUse 接口槽位 fun[4]@itab+0x38、map 类型）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
