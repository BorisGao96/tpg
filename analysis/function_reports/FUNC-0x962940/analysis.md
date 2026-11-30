# FUNC-0x962940 — `docs.init.0`（Swagger 文档注册）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()` 变体 init.0（swag 生成 docs.go 中的 init；包内另有变量初始化由编译器静态完成） |
| 源位 | docs.go:5057（DWARF；docs.go 为 swaggo/swag 生成文件，5057 行） |
| 指令数 | 15（entry 0x962940，body_end(excl) 0x962976，body 54B；master pclntab 槽位 64B，两口径并存） |
| 调用方 | DB 0 直接入边（Go runtime init 链，包初始化语义） |
| 出边 | 2 条 CALL_DIRECT：swag.Register / morestack_noctxt |

## 语义（伪源码重建；E5）
```go
// docs.go:5057（swag 生成）
func init() {
    swag.Register(SwaggerInfo.InstanceName(), SwaggerInfo)
}
```
- 调用形态：RDI=SwaggerInfo.InfoInstanceName 字段读（swag.Spec+104，getter 内联）实参 name；RAX/ RBX... iface{tab=swag.Spec implements swag.Swagger itab, data=SwaggerInfo}（伪代码直证）。
- `app/docs.SwaggerInfo` 全局 @0x2241760（symtab 28767，8B 指针）→ 静态复合字面量 @0x22542c0（.data，编译期初始化），swag.Spec（168B，DWARF @0xf75c6）字段逐项解码：

| Spec 字段 | 偏移 | 值 |
|---|---|---|
| Version | 0 | "1.0" |
| Host | 16 | "api.360.cn" |
| BasePath | 32 | "/v1" |
| Schemes | 48 | []string 空（len=0） |
| Title | 72 | "API 接口文档" |
| Description | 88 | 402B 认证说明（apikey 申请页 ai.360.cn/platform/keys；调用方经业务服务端携带；header 形如 `Authorization: Bearer your-api-key-value`） |
| InfoInstanceName | 104 | "swagger" |
| SwaggerTemplate | 120 | 215,490B swagger 2.0 JSON 模板（`"schemes": {{ marshal .Schemes }}` 起始） |
| LeftDelim | 136 | "{{" |

- 注册语义：把名为 "swagger" 的 Spec 实例登记进 swag 全局注册表，供 gin-swagger / httpSwagger 处理器按名取文档渲染 Swagger UI。**docs.init.0 本身不涉及挂载路径**——路由侧挂载（如 /swagger/*any）属 router 包/P08 路由映射域，本函数只完成注册表写入。
- docs 包在 pclntab 仅此一个函数（function_master 全包 1 行）——文档对象全部是静态数据，无其他运行时逻辑。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| swag.Register 调用 | 0x962964 `CALL 0x961a20` |
| SwaggerInfo 全局 | 0x2241760 → 字面量 0x22542c0（.data 直读） |
| instanceName 字段读 | Spec+104="swagger"（调用实参） |

## 未决问题
1. Swagger UI 挂载路径与 gin-swagger handler 绑定在 router 包（建议 P08 routes 登记时关联本 artifact）。

## 证据分级
E1 symtab（SwaggerInfo/swag.Register）；E2 asm/伪代码；E5 .data 字面量逐字段直读 + swag.Spec DWARF 布局 + 串内容核对。
