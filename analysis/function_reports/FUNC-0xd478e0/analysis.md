# FUNC-0xd478e0 — `app/internal/web/repository/api_repo/sensitive_word_repo.getSoSensitiveDomain`（SO 敏感词服务域名表）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getSoSensitiveDomain() string`（DWARF 原型：void ...getSoSensitiveDomain(string ~r0)；Golang stacktrace: func ...() ???。包内小写未导出，无参） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:203（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 96（entry 0xd478e0，排他端 0xd47ab6，body 470B=0x1d6；asm 头部标签 body_end(excl)=0xd47ab5 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=480（=0x1e0，pclntab 槽位口径 entry..next entry 0xd47ac0，含对齐填充 10B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).getApiResult @0xd4cfd1（包外无入边——小写未导出） |
| 出边 | 直呼 12 条：duffzero 入口 0x47434b（272B）@0xd4792a / runtime.fastrand(0x45a600) @0xd47940 / runtime.mapassign_faststr(0x417e60) @0xd47961、@0xd479a4、@0xd479ea、@0xd47a2f / runtime.gcWriteBarrier1(0x473ca0) @0xd4797a、@0xd479c0、@0xd47a05、@0xd47a48 / runtime.mapaccess1_faststr(0x4176c0) @0xd47a80 / runtime.morestack_noctxt.abi0(0x471de0) @0xd47aac；**间接 1 条**：0xd47a6c `CALL RCX`——全局变量 `v.src.corp.qihoo.net/soweb/go-lego/pkg/env.active`（nm B 符号 @0x2263160）双字 [0x2263160]/[0x2263168] 经 [RCX+0x28] 槽位调用（与 getUniSensitiveDomain@0xd47873 同一全局符号，机制同构）。另有内部 JMP @0xd47ab1→入口（morestack 回环） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:203
func getSoSensitiveDomain() string {
    domain := make(map[string]string)              // 0xd478fd-0xd4790f MOVUPS X15 内联清零栈上 hmap 头 [RSP+0x20..0x50]（48B）
                                                   // 0xd4790f+0xd47914 LEA RDI=[RSP+0x20] → 0xd4792a CALL duffzero(0x47434b，272B：栈分配 bmap 桶区 [RSP+0x50..0x160)，E5 实测)
                                                   // 0xd47933 buckets=[RSP+0x50] 存 hmap.buckets 槽 [RSP+0x30]；0xd47940 CALL fastrand → 0xd47945 hash0=[RSP+0x2c]
    domain["shbt"] = "http://10.202.5.65:9601"     // 0xd47949 LEA RAX,[0xf8c260]；0xd47955 LEA RCX,[0x10eaa03] len4；0xd47961 CALL mapassign_faststr
                                                   // 0xd47966 MOV [RAX+8],0x17（len 23）；0xd47982 LEA RDX,[0x110807a]；0xd47989 MOV [RAX],RDX（E5 直读 23B URL）
    domain["shyc"] = "http://27.115.124.200:9601"  // 0xd47998 key=0x10eaa17；0xd479a4 mapassign；0xd479a9 len=0x1a(26)；0xd479c8 val=0x110bf65（写屏障 CMP [0x22995e0]+gcWriteBarrier1@0xd479c0）
    domain["zzzc"] = "http://10.172.95.211:9601"   // 0xd479de key=0x10eaa07；0xd479ea mapassign；0xd479ef len=0x19(25)；0xd47a0d val=0x110a9c2
    domain["zzdt"] = "http://10.146.251.112:9601"  // 0xd47a23 key=0x10eaa0b；0xd47a2f mapassign；0xd47a34 len=0x1a(26)；0xd47a50 val=0x110bf7f
    env := env.active()                            // 0xd47a5a/0xd47a61 读全局 0x2263160/0x2263168；0xd47a68 MOV RCX,[RCX+0x28]；0xd47a6c CALL RCX（间接）
    rst := domain[env]                             // 0xd47a74 LEA RAX,[0xf8c260]；0xd47a7b RBX=[RSP+0x20]；0xd47a80 CALL mapaccess1_faststr
                                                   // 0xd47a85/0xd47a89 取 {ptr,len}
    if len(rst) == 0 {                             // 0xd47a8c TEST RBX,RBX
        rst = "http://10.202.5.65:9601"            // 0xd47a8f MOV ECX,0x17；0xd47a94 CMOVZ RBX,RCX；0xd47a98 LEA RCX,[0x110807a]；0xd47a9f CMOVZ RAX,RCX（缺省 shbt）
    }
    return rst                                     // 0xd47aa3 尾声：ADD RSP,0x160；POP RBP；RET
}
```
- 返回值语义：硬编码四环境（shbt/shyc/zzzc/zzdt）→ SO 敏感词服务内网 URL 的映射表（栈上 map[string]string，每调用重建），按 `env.active()` 返回的环境名取值；未知环境名/取值为空时缺省 shbt 的 URL（0x110807a，len 23）。该映射为业务端点配置数据（内网地址），非凭据，如实登记。
- 栈分配 map 证据（E5）：hmap 头 48B 内联 XMM15 清零（0xd478fd-0xd47909 四条 MOVUPS [RSP+0x20/0x30/0x40]）+ buckets 槽 [RSP+0x30]=[RSP+0x50]（0xd47933/0xd47938）+ hash0=[RSP+0x2c]（0xd47945 fastrand 返回）；duffzero 0x47434b 实测覆盖 272B = map[string]string 单桶 bmap 尺寸（8 tophash + 8×16B key + 8×16B val + 8B overflow = 272B），整桶区在栈帧 [RSP+0x50..0x160) 内，无堆分配。
- 写屏障：4 次赋值均经 CMP runtime.writeBarrier(0x22995e0) 门控 + gcWriteBarrier1(0x473ca0)（0xd4796e/0xd479b1/0xd479f7/0xd47a3c），编译器惯例。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 栈 hmap 头清零 | 0xd478fd/0xd47903/0xd47909 `MOVUPS XMM15,[RSP+0x20/0x30/0x40]`（48B 内联） |
| 桶区清零 | 0xd4790f+0xd47914 `LEA RDI,[RSP+0x20]` → 0xd4792a CALL 0x47434b（duffzero base 0x474240 入口 0x47434b 实测 272B/22 指令 = 单桶 272B，E5） |
| buckets/hash0 装配 | 0xd47933 `LEA RAX,[RSP+0x50]`→0xd47938 `[RSP+0x30]`；0xd47940 CALL 0x45a600→0xd47945 `[RSP+0x2c]` |
| 四条映射赋值 | 0xd47955/0xd47966/0xd47982/0xd47989（shbt→23B@0x110807a）；0xd47998/0xd479a9/0xd479c8/0xd479cf（shyc→26B@0x110bf65）；0xd479de/0xd479ef/0xd47a0d/0xd47a14（zzzc→25B@0x110a9c2）；0xd47a23/0xd47a34/0xd47a50/0xd47a57（zzdt→26B@0x110bf7f） |
| env.active 间接调用 | 0xd47a5a `MOV RCX,[0x2263160]`；0xd47a61 `MOV RAX,[0x2263168]`；0xd47a68 `MOV RCX,[RCX+0x28]`；0xd47a6c `CALL RCX` |
| domain[env] 与缺省 | 0xd47a74 `LEA RAX,[0xf8c260]`；0xd47a80 CALL 0x4176c0；0xd47a8c `TEST RBX,RBX`；0xd47a94/0xd47a9f `CMOVZ`（缺省 23B@0x110807a） |
| 栈扩容检查 | 0xd478e0-0xd478ec 前导；0xd47aac CALL 0x471de0 + 0xd47ab1 JMP 回入口 |

## 并发面（Go 专项）
- 无显式并发构造（96 指令逐查：无锁/原子/sync、goroutine/channel/defer/panic 主动构造）。map 为每调用栈上新建局部对象，无跨调用共享；env.active 全局读取无锁，自身并发语义归 go-lego 包分析。

## 未决问题
1. env.active 的接口/函数值结构与 [itab+0x28] 槽位方法名归 go-lego 包批次（与 FUNC-0xd47760 未决问题同源，各自独立登记）。
2. 四个 URL 对应部署环境名（shbt/shyc/zzzc/zzdt）的运维语义仅按字面登记，属配置数据语义，归 P08 配置映射复核。

## 证据分级
E1 symtab/段表（调用目标名、env.active B 符号、runtime.writeBarrier 0x22995e0）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED）；E5 ELF 数据直读（4 条 URL 字面量与长度、map 类型 0xf8c260、duffzero 272B 逐指令实测、栈 hmap/bmap 布局推演）。
