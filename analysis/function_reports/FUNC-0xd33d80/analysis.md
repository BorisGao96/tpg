# FUNC-0xd33d80 — `openai_model_repo.lookupLocalHosts`（/etc/hosts 解析）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func lookupLocalHosts(string host) string`（原型 `lookupLocalHosts(string host, string ~r0)`；局部 hostsPath/data/err） |
| 源位 | repo_result.go:73（DWARF） |
| 指令数 | 113（entry 0xd33d80，排他端 0xd33f3d=末条 JMP(5B) 推导，body 189B；asm 头部标签 0xd33f3c 含端口径偏小 1（P06-CAL）；pclntab 槽位 448B 含对齐填充，三口径并存） |
| 入边 | DB CALL_DIRECT=1：FUNC-0xd33ba0（hostsFirstDialContext）@0xd33c00（唯一调用方） |
| 出边 | CALL_DIRECT：0x4f6520=os.ReadFile @0xd33daf、0x459800=runtime.slicebytetostring @0xd33dc1、0x511740=strings.genSplit @0xd33de0、0x514780=strings.TrimSpace @0xd33e2b、0x515200=strings.Index @0xd33e60、0x511a00=strings.Fields @0xd33e86、0x514f80=strings.EqualFold @0xd33efa、0x4740a0=runtime.panicSliceAlen @0xd33f19、0x471de0=morestack_noctxt @0xd33f29 |

## 语义（伪源码重建；asm+伪代码+ELF 字符串直读三方一致，E5）
```go
func lookupLocalHosts(host string) string {
    data, err := os.ReadFile("/etc/hosts")               // 串 10B @0x10f7fb6（ELF 直读）；err!=nil → return ""（0xd33dee）
    for _, line := range strings.Split(string(data), "\n") { // genSplit(sep="\n"@0x1aed8f8, sepSave=0, n=-1) @0xd33de0
        s := strings.TrimSpace(line)                     // 0xd33e2b
        if s == "" || s[0] == '#' { continue }           // len==0 或首字节 0x23 → 下一行（0xd33e30-0xd33e44）
        if idx := strings.Index(s, "#"); idx >= 0 {      // "#" @0x1aede18 @0xd33e60
            s = s[:idx]                                  // idx>len → panicSliceAlen @0xd33f16（守卫 0xd33e6a-0xd33e7e）
        }
        fields := strings.Fields(s)                      // 0xd33e86
        if len(fields) > 1 {
            for i := 1; i < len(fields); i++ {           // 循环上界 RSI=len-1（0xd33e9e）
                if strings.EqualFold(fields[i], host) {  // 大小写不敏感 @0xd33efa
                    return fields[0]                     // 返回行首 IP（0xd33f04-0xd33f10）
                }
            }
        }
    }
    return ""
}
```

## 协议语义（/etc/hosts 本地映射解析）
hostsFirstDialContext 的地址改写依据：逐行解析 /etc/hosts，跳过空行/注释行、按 `#` 截断行内注释；字段数 ≥2 时对除首列外的所有主机名做大小写不敏感匹配（hosts 语义=首列地址、其余列别名），命中返回首列（IP），否则返回空串。返回空时 hostsFirstDialContext 保持原 addr 直连。

## 闭包谱系
非闭包：包级普通函数，无 funcval 引用。

## 并发面
无 goroutine/锁/channel；全部为栈局部与临时切片，输入文件每次重读；静态无竞争，不作 P10。

## 未决项
无。
