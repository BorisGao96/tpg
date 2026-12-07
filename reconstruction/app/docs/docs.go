// Reconstruction of app/docs — MOD-002（P07-B32，1 函数全量）。
// 语义依据（P06-B14）：
//
//	analysis/function_reports/FUNC-0x962940/{analysis.md,disassembly.asm,metadata.json,evidence.json,pseudocode_ghidra.c}
//
// 函数映射：init.0（DWARF 行号 docs.go:5057，swag 生成文件口径；本重建 docs.init.0 @0x962940，
// 15 指令）→ 文件尾 init()。SwaggerInfo 为包级 var（app/docs.SwaggerInfo 全局 @0x2241760 8B
// 指针 → 静态复合字面量 @0x22542c0，.data ELF 直读逐字段解码，B32 补全 RightDelim——P06 报告
// 字段表未列），编译器静态初始化无运行时构造逻辑——源码级为 var SwaggerInfo = &swag.Spec{...}
// 复合字面量（沿 MOD-008 init/var 拆分形态先例）。
//
// 依赖 API-shape 亲读核对（B32，上游 swag v1.16.3 源码亲读 vs 二进制 DWARF/symtab）：
//   - spec.go Spec 结构 10 字段 Version@0/Host@16/BasePath@32/Schemes@48/Title@72/Description@88/
//     InfoInstanceName@104/SwaggerTemplate@120/LeftDelim@136/RightDelim@152（168B）与二进制 DWARF
//     @0xf75c7 逐字段名+偏移吻合；
//   - InstanceName() 为无分支 getter（return i.InfoInstanceName）——二进制 init.0 内联形态
//     [RDI+0x68]/[RDI+0x70] 直读无分支吻合；
//   - Register(name string, swagger Swagger) 签名吻合（RAX/RBX=name，RCX/RDI=iface）；
//   - GetSwagger(name) 为注册表取回器（v1.16.3 上游新增，测试面用）。
//
// SwaggerTemplate 处置裁定（P07-B32）：原值 215,746B（ELF .rodata 0x1183126 直读；P06 报告记
// 215,490B，与字面量 len 字段直读不符，以直读为准）§12 扫描命中 4 处 token 形状串（3 处公网
// CDN 示例图片文件名 + 1 处 qihoo 系内部存储域名示例 URL，命中字节与坐标留 P10 处置记录，
// 本文件不复述不嵌入），沿 configs.go 受控占位惯例：字段留空 + TODO_RECONSTRUCTION 显式占位，
// 待 P10 凭据轮提取+脱敏裁决后恢复原值；不伪造模板内容。
//
// §12 注记：本文件不含真实凭据；Description 中 "your-api-key-value" 为原 API 文档自带的调用
// 示例占位符（ELF 0x113f042 402B 逐字直读），非真实凭据；ai.360.cn 为公开 apikey 申请页。
package docs

import "github.com/swaggo/swag" // DEP-057 v1.16.3（B32 API-shape 亲读核对通过，见文件头注）

// TODO_RECONSTRUCTION(function_id=FUNC-0x962940, issue_id=N/A,
// 原因=SwaggerTemplate 原值 215,746B（ELF .rodata 0x1183126 直读；P06 报告 215,490B 与直读
// 不符）§12 扫描 4 处 token 形状串命中（公网 CDN 示例图片文件名×3 + qihoo 系内部存储域名
// 示例 URL×1），按 configs.go 受控占位惯例暂缓全量落码, 预期替换条件=P10 凭据轮提取+脱敏
// 裁决后恢复原值, 可能影响=仅模板字段值（Spec.ReadDoc 渲染输出暂为空串），不影响注册语义/
// InstanceName/Register 路径)
var SwaggerInfo = &swag.Spec{ // @0x2241760 → 字面量 @0x22542c0（.data 直读）
	Version:  "1.0",        // +0，0x10e9352 len 3
	Host:     "api.360.cn", // +16，0x10f7a20 len 10
	BasePath: "/v1",        // +32，0x10e9355 len 3
	Schemes:  []string{},   // +48，len=0 cap=0（ptr 0x2298dc0）
	Title:    "API 接口文档",   // +72，0x10fde78 len 16
	Description: `## 认证
接口使用apikey进行认证，apikey可以通过[apikey申请页面](https://ai.360.cn/platform/keys)进行申请。

**apikey需要严格保密！** 不要通过任何途径分享。对API接口的调用应通过业务服务端，apikey可以保存在配置，KMS等。

所有的API调用应将apikey放到header中，格式如下：
> header('Authorization',"Bearer your-api-key-value")`,
	InfoInstanceName: "swagger", // +104，0x10f3ae4 len 7
	SwaggerTemplate:  "",        // +120，原值 215,746B 待 P10（见上 TODO_RECONSTRUCTION）
	LeftDelim:        "{{",      // +136，0x10e8dfb len 2
	RightDelim:       "}}",      // +152，0x10e8dfd len 2（B32 ELF 直读补全）
}

// Reconstruction of FUNC-0x962940 (P06-B14) — evidence: analysis.md (E1/E2/E5); R-state: R06
// docs.go:5057（DWARF；swag 生成文件行号）。docs.init.0 @0x962940（15 指令，body 54B；pclntab
// 槽位 64B 两口径并存）：RDI=[0x2241760] SwaggerInfo @0x96294e → [RDI+0x68]/[RDI+0x70]
// InfoInstanceName 字段读（InstanceName getter 内联，无分支）@0x962955 → itab 0x1af6500
// （*swag.Spec implements swag.Swagger）@0x96295d → CALL swag.Register 0x961a20 @0x962964。
// 注册语义：把名为 "swagger" 的 Spec 实例写入 swag 全局注册表（上游 Register 对双注册/nil
// panic——单次 init 调用安全）；路由侧挂载（/swagger/*any）属 P08 域，本函数只完成注册表写入。
func init() {
	swag.Register(SwaggerInfo.InstanceName(), SwaggerInfo) // 0x96294e-0x962964
}
