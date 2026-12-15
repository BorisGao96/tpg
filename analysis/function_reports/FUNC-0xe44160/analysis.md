// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::resolveAppMetadata
// function_id: FUNC-0xe44160
# FUNC-0xe44160 — `middleware.resolveAppMetadata`（应用元数据解析）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func resolveAppMetadata(r appInfoGetter, rawApp string) (app, externalApp, appName string)` |
| 源位 | app_info.go:15（DWARF；app_info.go:15——本批 DWARF 源文件首现） |
| 指令数 | 102（entry 0xe44160，body_end(excl) 0xe442e5，body 389B；master pclntab 槽位 416B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkApikeyLimit @0xe459e7（P06-B3；以 m.cache 经 convI2I(appInfoGetter) 传入） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func resolveAppMetadata(r appInfoGetter, rawApp string) (app, externalApp, appName string) {
    if r == nil || rawApp == "" { return rawApp, "", "" }
    v, err := r.Get("llmsec.cache.app_info:" + rawApp)   // fun[0]（0xe441d9）；键前缀 22B@0x1105c54 + concatstring2 0xe441c0
    if err != nil || v == "" { return rawApp, "", "" }
    info := &appInfo{}                                  // newobject 0xe44215
    if json.Unmarshal([]byte(v), info) != nil { return rawApp, "", "" }   // 0xe4422b stringtoslicebyte + 0xe44240
    app := rawApp
    if info.AppId != "" { app = info.AppId }
    return app, info.ExternalId, info.AppName
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 缓存键 | 0xe441c0 concatstring2（前缀 "llmsec.cache.app_info:" 22B@0x1105c54）+0xe441d9 `CALL RDX`（appInfoGetter fun[0]=Get；cache.Repo itab 经 convI2I 窄化——B3 已证） |
| JSON 解码 | 0xe44215 newobject(appInfo)；0xe4422b stringtoslicebyte；0xe44240 json.Unmarshal(0x51b400) |
| 三元组 | 伪代码尾部：app=AppId‖rawApp；externalApp=ExternalId；appName=AppName（三路 nil/空回退 rawApp,"",""） |
| 失败路径 | 接口 nil/键空/Get err/值空/Unmarshal err 五路均 (rawApp,"","") |

## 未决问题（置信声明）
1. `appInfo` 结构三字段（AppId/ExternalId/AppName，string）由伪代码字段访问直接可证；完整 struct rtype 命名留类型清单批次。
2. appInfoGetter 接口方法集（fun[0]=Get）与 cache.Repo 的 itab 窄化关系已在 P06-B3 报告登记。

## 证据分级
E1/E2/E3/E5 同批惯例。

## 勘误：appInfo json tag 族（S-20261214-011 整改轮修复）

本报告"未决问题 1"时点未解码 tag。B44 收口波（S-20261214-010）双源核对披露：ELF structType desc 0x10096a0 直读（name 区绝对 VA 解码，name 基 0xeab000）三字段 tag = `json:"appId"` / `json:"externalId"` / `json:"appName"`（goresym Types 互证），而交付面 resolveAppMetadata 的 Unmarshal 目标误作 `app_id/external_id/app_name`——行为面 erratum：缓存值键名不匹配时三字段解析落空，ExternalId/AppName 丢失、AppId 回退 rawApp。

**修复记录（业主定夺后整改轮）**：交付面 middleware_handlers.go appInfo tag 翻正为 ELF 直读键名（ART-P07-0225 v5）。测试重锚：middleware_handlers_test.go 新增 TestResolveAppMetadataTagBinding——正向（appId/externalId/appName 三字段全绑定，AppId 覆盖 rawApp；部分键路径 rawApp 回退）、负向（旧 app_id 族键名不得绑定）、缺键五路回退。防假绿双向实证：harness 内临时翻回旧 tag——正向绑定假红（got ("app-pos","","")，恰为 erratum 预言行为），FAIL 记录后按 sha256 字节一致恢复。
