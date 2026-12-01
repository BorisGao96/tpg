# FUNC-0xd45ae0 — `images_service/entity.map.init.0`（imageTypeMap 静态映射构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func map.init.0()`（编译器生成的包级 map 字面量初始化函数；无参无返回值） |
| 源位 | /go/src/app/internal/web/service/images_service/entity/param.go:57（DWARF 归属行=map 字面量所在包级行） |
| 指令数 | 303（entry 0xd45ae0，排他端 0xd460d5，body 1525B=0x5F5；asm 头部标签 body_end(excl)=0xd460d4 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=1536（=0x600，pclntab 槽位口径 entry..next entry 0xd460e0，含对齐填充 11B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：entity.init（FUNC-0xd45ac0）@0xd45aca（本包） |
| 出边 | 直呼 44 条全 DETERMINED：runtime.makemap(0x412e60)@0xd45b00；runtime.mapassign_faststr(0x417e60)×21 @0xd45b20/0xd45b63/0xd45baa/0xd45bef/0xd45c32/0xd45c75/0xd45cb8/0xd45d00/0xd45d43/0xd45d8a/0xd45dcf/0xd45e12/0xd45e55/0xd45e98/0xd45ee0/0xd45f23/0xd45f6a/0xd45faf/0xd45ff2/0xd46035/0xd46078；runtime.gcWriteBarrier1(0x473ca0)×19；runtime.gcWriteBarrier3(0x473ce0)@0xd46098；runtime.morestack_noctxt.abi0(0x471de0)@0xd460cb；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// param.go:57（包级 map 字面量）
var imageTypeMap = map[string]string{          // 0xd45af2 LEA RAX,[0xf8c260]（map[string]string rtype，E5 直读）+ EBX=0x15（hint 21）→ 0xd45b00 CALL makemap
    "/v1/images/text2img":            "text2img",        // 0xd45b0d/0xd45b14 key → 0xd45b20 mapassign；值 0x10f5b4f/8
    "/v1/images/img2img":             "img2img",         // 0xd45b57/0xd45b5e → 0xd45b63；值 0x10f424d/7
    "/v1/images/panorama_gen":        "panoramaGen",     // 0xd45b9e/0xd45ba5 → 0xd45baa；值 0x10f931a/0xb
    "/v1/images/doodle":              "doodle",          // 0xd45be3/0xd45bea → 0xd45bef；值 0x10f297a/6
    "/v1/images/box_text_gen":        "boxTextGen",      // 0xd45c2e?（本块 assign 0xd45c32）；值 0x10f8268/0xa
    "/v1/images/style_transfer":      "styleTransfer",   // assign 0xd45c75；值 0x10fb3ea/0xd
    "/v1/images/sr":                  "sr",              // assign 0xd45cb8（key 0x10fb3f7/0xd）；值 len 0x2
    "/v1/images/infer":               "infer",           // assign 0xd45d00（key 0x10fe7d8/0x10）；值 len 0x5
    "/v1/images/extract_image_feature": "samFeatureMask",// assign 0xd45d43（key len 0x20）；值 len 0xe
    "/v1/images/sam_click_matting":   "samFeatureMask",  // assign 0xd45d8a；值 len 0xe（与前同串常量，同型映射）
    "/v1/images/sam_auto_mask":       "samFeatureMask",  // assign 0xd45dcf；值 len 0xe
    "/v1/images/clean":               "clean",           // assign 0xd45e12；值 len 0x5
    "/v1/images/article_image":       "articleImage",    // assign 0xd45e55；值 len 0xc
    "/v1/images/id_photo":            "idPhoto",         // assign 0xd45e98；值 len 0x7
    "/v1/images/ad_image":            "adImage",         // assign 0xd45ee0；值 len 0x7
    "/v1/images/scene_image":         "sceneImage",      // assign 0xd45f23；值 len 0xa
    "/v1/images/change_bg":           "changeBG",        // assign 0xd45f6a；值 len 0x8
    "/v1/images/color":               "color",           // assign 0xd45faf；值 len 0x5
    "/v1/images/ocr":                 "ocr",             // assign 0xd45ff2；值 0x10fc269/3
    "/v1/images/ocr_table":           "ocrTable",        // assign 0xd46035；值 len 0x8
    "/v1/images/simple_draw":         "simpleDraw",      // assign 0xd46078（key 0x1106502/0x16）；值 0x10f827c/0xa
}
imageTypeMap = h                               // 0xd460be MOV [0x22623a8],RCX（写屏障 0xd46098 gcWriteBarrier3，三槽：hmap+键值区指针），发布全局
```
- 21 条键值对全部经 ELF 直读逐一核对（键与值均为 .rodata 静态串；上表值为直读结果）：
  text2img→text2img、img2img→img2img、panorama_gen→panoramaGen、doodle→doodle、box_text_gen→boxTextGen、style_transfer→styleTransfer、sr→sr、infer→infer、extract_image_feature→samFeatureMask、sam_click_matting→samFeatureMask、sam_auto_mask→samFeatureMask、clean→clean、article_image→articleImage、id_photo→idPhoto、ad_image→adImage、scene_image→sceneImage、change_bg→changeBG、color→color、ocr→ocr、ocr_table→ocrTable、simple_draw→simpleDraw。
- 三个 sam_* 路径共享同一值槽指针 0x10fc25b（len 0xe，直读 "samFeatureMask"）：值写回 LEA RDX,[0x10fc25b] 坐标 0xd45d68 / 0xd45dad / 0xd45df0（同串常量复用，非三次独立拷贝）。
- 全局发布时机：函数末尾单次写 [0x22623a8]（0xd460be），init 阶段执行，之后包内只读（见 FUNC-0xd45a00 GetImageType 并发面分析）。
- Ghidra 伪代码仅还原出 21 条 mapassign 与一处可符号化的值（"ocr"）；本报告其余 20 值由 asm LEA+立即数长度配对后 ELF 直读补全（上表 assign 坐标逐一对应）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| makemap(hint=21) | 0xd45af2 LEA 0xf8c260；0xd45af9 `MOV EBX,0x15`；0xd45b00 CALL 0x412e60 |
| 首条插入（text2img） | 0xd45b0d LEA RCX,[0x11027b1]；0xd45b14 `MOV EDI,0x13`；0xd45b20 mapassign；0xd45b25 值 len 8；0xd45b41 值 ptr 0x10f5b4f |
| 末条插入（simple_draw） | 0xd4606c LEA RCX,[0x1106502]；0xd46073 `MOV EDI,0x16`；0xd46078 mapassign；0xd4607d 值 len 0xa；0xd460b4 值 ptr 0x10f827c |
| 全局发布 | 0xd460a9 `MOV RDX,[0x22623a8]`（旧值读入屏障槽）；0xd460be `MOV [0x22623a8],RCX`；屏障 0xd46098 CALL gcWriteBarrier3 |
| 栈扩容 | 0xd45ae0-0xd45ae8 前导；0xd460cb-0xd460d4 慢路径 |

## 并发面（Go 专项）
- init 单 goroutine 阶段执行；本函数内无并发原语（303 指令逐查，仅 makemap/assign/写屏障）。发布后的全局只读语义见 GetImageType 报告。

## 未决问题
- 无未决项（21 键值全量恢复，与消费方 GetImageType 闭环）。

## 证据分级
E1 symtab（imageTypeMap 全局实名）；E2 asm/伪代码逐坐标（21 个 mapassign 全列）；E3 DB 调用边（1 入边 44 出边）；E5 ELF 数据直读（map[string]string rtype、21 键 + 21 值字符串全部读出核对）。
