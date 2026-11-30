# FUNC-0xd1de40 — `app/internal/web/repository/api_repo/adm_manage_api_repo.GetPreReportAction`（路由路径→API 动作映射表）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func GetPreReportAction(c gin_core.Context) string`（DWARF 原型：void ...GetPreReportAction(...gin-core.Context c, string ~r0)；Golang stacktrace: func ...(struct? {8, 8}) ???。包级导出函数，无接收者） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:78（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 375（entry 0xd1de40，排他端 0xd1e594，body 1876B=0x754；asm 头部标签 body_end(excl)=0xd1e593 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=1888（=0x760，pclntab 槽位口径 entry..next entry 0xd1e5a0，含对齐填充 12B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 19 条全 DETERMINED（19 个去重调用方，1 个包 = app/internal/router/middleware）：FUNC-0xe58580 @0xe588da、0xe66200 @0xe66ab1、0xe675e0 @0xe67fe4、0xe6a780 @0xe6b158、0xe6b7a0 @0xe6c03a、0xe6c680 @0xe6cf18、0xe6d620 @0xe6dea2、0xe6e440 @0xe6ecc2、0xe6f240 @0xe6fbe1、0xe70180 @0xe709b8、0xe70f60 @0xe718c0、0xe71e60 @0xe72698、0xe735a0 @0xe73f0a、0xe74f60 @0xe757e0、0xe75d80 @0xe767d8、0xe76dc0 @0xe775c9、0xe77b00 @0xe78309、0xe78840 @0xe7916d、0xe79700 @0xe79f58 |
| 出边 | 直呼 5 类 53 条：runtime.makemap(0x412e60) @0xd1de85 ×1 / runtime.mapassign_faststr(0x417e60) ×23（0xd1dea5 起逐条目）/ util.ContextIsNil(0xd174c0) @0xd1e4c7 / runtime.mapaccess2_faststr(0x417a80) @0xd1e504 / runtime.convTstring(0x40fd20) @0xd1e52b ×1 / morestack_noctxt.abi0(0x471de0) @0xd1e580；间接 2 条：CALL RDX @0xd1e4e7（Context itab fun[37]=itab+0x140 = (*context).Request @0xd0d4c0，E5 itab 解析）与 CALL RDX @0xd1e560（fun[43]=itab+0x170 = (*context).Set @0xd0bc00） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:78
func GetPreReportAction(c gin_core.Context) string {
    pathActionMap := make(map[string]string, 23)   // 0xd1de79 LEA RAX,[0xf8c260]（map[string]string 类型，E5 直读）；0xd1de80 MOV EBX,0x17（容量 23）
                                                   // 0xd1de85 CALL makemap(0x412e60)；h 存 [RSP+0x30]
    pathActionMap["/v1/images/text2img"] = "AI_tti"          // 0xd1de92-0xd1decf（键 0x11027b1/19，值 {0x10f2986,6}，E5 直读 23 组键值，带写屏障分支 [0x22995e0]）
    pathActionMap["/v1/images/img2img"] = "AI_iti_prompt"    // 0xd1dede-…（0x110101d/18 → {0x10fb404,13}）
    pathActionMap["/v1/images/panorama_gen"] = "AI_panorama"          // 0x1107ad1/23 → {0x10f9325,11}
    pathActionMap["/v1/images/doodle"] = "AI_drawing"                 // 0x10ffc5f/17 → {0x10f8286,10}
    pathActionMap["/v1/images/box_text_gen"] = "AI_position"          // 0x1107ae8/23 → {0x10f9330,11}
    pathActionMap["/v1/images/style_transfer"] = "tools_neural_style" // 0x110a44a/25 → {0x110102f,18}
    pathActionMap["/v1/images/sr"] = "tools_enlarge"                  // 0x10fb3f7/13 → {0x10faee3,13}
    pathActionMap["/v1/images/infer"] = "tools_removebg"              // 0x10fe7d8/16 → {0x10fc277,14}
    pathActionMap["/v1/images/extract_image_feature"] = "tools_removebg_p" // 0x1114085/32 → {0x10fe818,16}
    pathActionMap["/v1/images/sam_click_matting"] = "tools_removebg_p"     // 0x110e7af/28 → {0x10fe818,16}（与上一条同值，单函数内复用）
    pathActionMap["/v1/images/sam_auto_mask"] = "tools_removebg_p"         // 0x1108f9c/24 → {0x10fe818,16}（同上）
    pathActionMap["/v1/images/clean"] = "tools_remove"                     // 0x10fe7e8/16 → {0x10fa3b9,12}
    pathActionMap["/v1/images/article_image"] = "tools_article"            // 0x1108fb4/24 → {0x10fb411,13}
    pathActionMap["/v1/images/id_photo"] = "tools_idimage"                 // 0x11027c4/19 → {0x10fb41e,13}
    pathActionMap["/v1/images/ad_image"] = "tools_ad"                      // 0x11027d7/19 → {0x10f5b67,8}
    pathActionMap["/v1/images/scene_image"] = "tools_scene"                // 0x11064ec/22 → {0x10f933b,11}
    pathActionMap["/v1/images/change_bg"] = "AI_change_bg"                 // 0x1103cf0/20 → {0x10fa3c5,12}
    pathActionMap["/v1/images/color"] = "tools_color"                      // 0x10fe7f8/16 → {0x10f9346,11}
    pathActionMap["/v1/images/ocr"] = "tools_ocr"                          // 0x10fc269/14 → {0x10f7046,9}
    pathActionMap["/v1/images/auto_rm_watermark"] = "tools_auto_rm_watermark" // 0x110e7e7/28 → {0x1107aff,23}
    pathActionMap["/v1/images/ocr_table"] = "tools_ocr_table"              // 0x1103d04/20 → {0x10fd374,15}
    pathActionMap["/v1/audio/speech"] = "tools_audio_speech"               // 0x10fe788/16 → {0x1101041,18}
    pathActionMap["/v1/images/simple_draw"] = "tools_simple_draw"          // 0xd1e47e-0xd1e4b4（0x1106502/22 → {0x10ffc70,17}）
    if util.ContextIsNil(c) { return "" }          // 0xd1e4b7/0xd1e4c7 CALL 0xd174c0；0xd1e4cc TEST AL；0xd1e4ce JNZ 0xd1e50d
                                                   // 0xd1e50d XOR EAX/EAX; RET（空串）
    path := c.Path()                               // 内联展开：0xd1e4d0 MOV RCX,c.tab；0xd1e4d8 MOV RDX,[RCX+0x140]（itab fun[37]）
                                                   // 0xd1e4e7 CALL RDX = (*context).Request（E5 itab 解析）→ *http.Request
                                                   // 0xd1e4e9 MOV RCX,[RAX+0x10]（req.URL）；0xd1e4ed MOV RDX,[RCX+0x38]；0xd1e4f1 MOV RDI,[RCX+0x40]（URL Path 串，与 go-lego (*context).Path @0xd0d5a0 逐指令同一取值链，E5）
    if action, ok := pathActionMap[path]; ok {     // 0xd1e4f5 LEA RAX,[0xf8c260]；0xd1e4fc MOV RBX,h；0xd1e504 CALL mapaccess2_faststr(0x417a80)；0xd1e509 TEST BL
        c.Set("api-key-action", action)            // 0xd1e517-0xd1e52b convTstring(action) 装箱；0xd1e538 MOV RCX,[RCX+0x170]（itab fun[43]）
                                                   // 0xd1e53f LEA RBX,[0x10fc24d]；0xd1e55b MOV ECX,0xe（键 14B，ELF 直读="api-key-action"，E5）
                                                   // 0xd1e546 LEA RDI,[0xf3a4c0]（string 类型描述符，E5）；0xd1e560 CALL RDX = (*context).Set（E5 itab 解析）
        return action                              // 0xd1e517/0xd1e523 暂存 [RSP+0x38]/[RSP+0x28]；0xd1e562/0xd1e567 回载 RAX/RBX 返回
    }
    return ""                                      // 0xd1e50d XOR EAX/EAX; XOR EBX,EBX; RET
}
```
- 全部 23 组键值串逐一 ELF .rodata 直读核对（off=VA−0x400000），键为模型服务路由路径、值为上报用动作名；`/v1/images/extract_image_feature`、`/v1/images/sam_click_matting`、`/v1/images/sam_auto_mask` 三键共享同一值串 `tools_removebg_p`（{0x10fe818,16}）——单函数内复用事实。
- c.Path() 的取值链（Request→URL→Path@+0x38/+0x40）与 go-lego 库 (*context).Path 的机器码逐指令一致（0xd0d5a0：`mov (%rax),%rcx; mov 0x20(%rcx),%rcx; mov 0x10(%rcx),%rcx; mov 0x38(%rcx),%rax; mov 0x40(%rcx),%rbx`），判定为编译器内联 c.Path()（E5 互证）。
- 映射表每次调用重建（19 个中间件调用点逐请求 makemap+23 次写入），无包级缓存全局。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| makemap（容量 23） | 0xd1de79 `LEA RAX,[0xf8c260]`（E5：map[string]string）；0xd1de80 `MOV EBX,0x17`；0xd1de85 CALL 0x412e60 |
| 23 组 mapassign | 0xd1dea5..0xd1e48a CALL 0x417e60 ×23；写屏障分支 `CMP [0x22995e0],0` + gcWriteBarrier1（0xd1deb2/0xd1dec0 首例） |
| ContextIsNil | 0xd1e4c7 CALL 0xd174c0；0xd1e4cc `TEST AL,AL` |
| c.Path() 内联（E5 互证） | 0xd1e4d8 `MOV RDX,[RCX+0x140]`；0xd1e4e7 `CALL RDX`；0xd1e4e9 `MOV RCX,[RAX+0x10]`；0xd1e4ed/0xd1e4f1 `[RCX+0x38]/[RCX+0x40]`（对照 0xd0d5a0 同链） |
| mapaccess2 + ok | 0xd1e504 CALL 0x417a80；0xd1e509 `TEST BL,BL`；0xd1e50b `JNZ 0xd1e517` |
| c.Set("api-key-action",…)（E5） | 0xd1e538 `MOV RCX,[RCX+0x170]`（fun[43]）；0xd1e53f 键 0x10fc24d/14="api-key-action"；0xd1e546 装箱类型 0xf3a4c0；0xd1e560 `CALL RDX` |
| itab 锚 | 0x1b13918 fun[37]=0xd0d4c0（Request）/fun[43]=0xd0bc00（Set），nm+ELF 直读 |

## 并发面（Go 专项）
- 无锁共享：映射表为每次调用的局部 map（makemap @0xd1de85），请求间无共享；无 goroutine/channel/defer/panic 构造（375 指令逐查）。c.Set 写入 gin context，其内部 gin.(*Context).Set 走 RWMutex 写锁（与 Get 同族锁路径，属 gin-core 范围，本函数仅见间接 CALL）。

## 未决问题
1. 19 个调用方（middleware 包 FUNC-0xe58580..0xe79700）各自把返回值用于何处，属 middleware 分析范围。
2. `AI_*`/`tools_*` 动作名的下游消费（adm 管理端协议）无本仓库内证据，未决。

## 证据分级
E1 symtab（makemap/mapassign/mapaccess/convTstring/itab 目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（19 全 DETERMINED）；E5 ELF 数据直读（23 组键值串、map[string]string 类型 0xf8c260、"api-key-action" 键串、string 类型 0xf3a4c0、itab 0x1b13918 fun[37]/fun[43]、(*context).Path 对照）。
