# FUNC-0xd33f40 — `(*repo).getDomain`（模型路由域解析，私有化门）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func (*repo) getDomain(r *repo, c gin_core.Context, scene string, modelType string) string`（DWARF DIE @0x827111 参数序 r/c/scene/modelType/~r0；局部 dependency/err@:110、val/ok@:112） |
| 源位 | repo_result.go:107（DWARF decl_line；dependency :110、val/ok :112） |
| 指令数 | 92（entry 0xd33f40，排他端 0xd340b6=末条 JMP(5B) 推导，body 374B；asm 头部标签 0xd340b5 含端口径偏小 1（P06-CAL）；pclntab 槽位 384B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=4（≤5 全列）：FUNC-0xd340c0 GetResult @0xd341f9、FUNC-0xd376c0 GetResultNotStream @0xd377ed、FUNC-0xd3aea0 GetEmbeddingResult @0xd3b1f6、FUNC-0xd3bba0 GetImagesGenerationsResult @0xd3bd51（冻结 DB call_graph_determined v1.2） |
| 出边 | CALL_DIRECT：0xd1a0a0=intid.IsPrivateBool @0xd33f71、0x417a80=runtime.mapaccess2_faststr @0xd33fb0、0xd1ab20=intid.ApiKeyString @0xd33fd5/0xd34002、0x4176c0=runtime.mapaccess1_faststr ×2 @0xd33fec/0xd34019；INDIRECT 2：admManageApi.GetModelRoute（`MOV RDX,[RSI+0x28]` @0xd33f87 → CALL RDX @0xd33f95，itab fun[2]@+0x28）、env.active（[0x2263160/0x2263168] iface → `MOV RCX,[RCX+0x28]` @0xd3403c → CALL RCX @0xd34040）；morestack_noctxt @0xd34089 |

## 语义（伪源码重建；asm+伪代码+DWARF+ELF itab 直读四方一致，E5）
```go
func (r *repo) getDomain(c core.Context, scene string, modelType string) string {
    if intid.IsPrivateBool(c) {                                  // 0xd33f71
        dependency, err := r.admManageApi.GetModelRoute(c)       // :110；repo.admManageApi @r+0x10/+0x18（DWARF repo 布局 cache@0/admManageApi@0x10）
        if err == nil {                                          // TEST RBX(err.tab) @0xd33f97
            if val, ok := dependency[modelType]; ok {            // :112；mapaccess2_faststr(0xf8c5c0=map[string]map[string]string)，key=[RSP+0x60/0x68]=第4参 modelType（0xd33f9c-0xd33fb0）
                if v := val[intid.ApiKeyString(c)]; v != "" {    // mapaccess1_faststr(0xf8c260=map[string]string) @0xd33fec；len!=0 → return v（0xd3401e-0xd3402d）
                    return v
                }
                return val[env.Active()]                         // env.active 全局 iface @0x2263160/0x2263168，方法 itab+0x28 @0xd3403c-0xd34040；mapaccess1 @0xd34054 → return（0xd34059-0xd34065）
            }
        }
    }
    return ""                                                    // 0xd33fb9-0xd33fc2
}
```
- **scene 参数编译期死值**（E2 直接观察）：入口仅保存 RAX/RBX/RCX/R8/R9（0xd33f52-0xd33f6b），RDI/RSI（第 3 参 scene）全程无读取；路由外层键=第 4 参 modelType。四个调用点传入的 scene 静态串（GetResult 0xd341d3：`openai_model` 12B@0x10fa73d / `so_model` 8B@0x10f5b77，ELF 直读核对）在编译产物中被丢弃——源码意图（按 scene 分组，参照 processSensitiveQuestionNew 的 `routes["zhinao"]` 同构）与编译行为（按 modelType 键）分叉，见未决项。
- GetModelRoute itab 钉扎（E5）：接口类型 `adm_manage_api_repo.Repo`（DWARF typedef，repo.admManageApi 字段）；ELF .rodata itab @0x1b05848 直读：type=*adm_manage_api_repo.repo（0x104b440）、fun[0]@+0x18=0xd1e720（GetKeyInfo）、fun[2]@+0x28=0xd23c00（GetModelRoute），与调用位偏移 +0x28 吻合。
- itab 方法与 Context 分发：c 为 gin-core.Context 接口（RBX/RCX 双字），本函数内未用其方法。

## 协议语义（模型路由配置层）
私有化（IsPrivateBool）专用：向 adm_manage 服务取模型路由表（map[string]map[string]string），先按 modelType 取组，组内优先按请求 apikey（ApiKeyString）取域名，空则退回环境名（env.Active()）键；非私有化或查无配置返回空串，调用方（GetResult 等 4 个）以空串触发"未找到业务模型路由配置"错误路径。

## 闭包谱系
非闭包：repo 指针方法（方法值仅在接口方法表内引用）。

## 并发面
无 goroutine/锁/channel；读 repo.admManageApi（装配期赋值后只读）与外部服务返回的新 map；无共享可变状态写。静态无竞争，不作 P10。

## 未决项
1. **scene 死值/路由键分叉**（E2 实测）：编译行为=routes[modelType]；若 adm_manage 数据按 scene（openai_model/so_model）组织则查空 → GetResult 10100 错误。建议登记 issue 跟踪（P09 数据映射/动态验证确认 GetModelRoute 返回键空间；实现 FUNC-0xd23c00 属 adm_manage_api_repo 批次）。
2. env.Active() 兜底键的实现函数与值域未在本组钉扎（接口全局 @0x2263160，属 go-lego pkg/env）。
3. GetModelRoute 返回值中随 error 附带的 int 返回值（asm RBX 后续未用）语义未定，不影响本函数。
