# FUNC-0xdf62a0 — `(*service).GetChatPrompt`（搜索结果拼 prompt）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) GetChatPrompt(c core.Context, query string) (string, error, int)`（DWARF 原型 (string,error,int)；query 参数寄存器 in_stack 域） |
| 源位 | service_completions.go:274 |
| 指令数 | 242（entry 0xdf62a0，body_end(excl) 0xdf675c，body 1212B；槽位 1216B） |
| 调用方 | DB 零直呼入边——导出方法，经接口/方法值调用（调用方在 C/D 组主体内按方法值引用，入边形态见未决 1） |

## 语义（伪源码 E2；asm 阈值常量复核）
```go
func (s *service) GetChatPrompt(c core.Context, query string) (string, error, int) {
    searchRst, err, errCode := s.searchRepo.GetResult(c, query)      // searchRepo itab（Ghidra 方法名 GetResult）
    if err != nil { return "", err, errCode }                         // 0xdf62ed TEST RDI(err.tab)
    if searchRst == nil/len==0 {                                      // 0xdf62f6 TEST RBX
        return "", errors.New("reply search result empty"), 0x278b    // 10123；errors.fundamental+callers @0xa58220
    }
    joinRst := []string{}
    for i, r := range searchRst {
        joinRst = append(joinRst, fmt.Sprintf("[%d] "%s"\nURL: %s\n\n", i+1, r.Content, r.Url))  // 格式串@0x110278b(19)
    }
    rst := ""
    for len(joinRst) > 0 {
        rst = fmt.Sprintf("%s", strings.Join(joinRst, ""))            // Join@0x511f40；"%s"@0x10e9058
        if len(rst) <= 3000 { break }                                  // asm CMP RBX,0xbb8; JG 重拼（>3000 丢尾）
        joinRst = joinRst[:len(joinRst)-1]
    }
    if len(rst) > 3000 {                                               // 单条仍超
        content := searchRst[0].Content
        cut := content[:len(content)-(len(rst)-3000)]                  // panicSliceAlen 守卫 @0xdf671a
        rst = fmt.Sprintf("[%d] "%s"\nURL: %s\n\n", 1, cut, searchRst[0].Url)   // 索引常量 1 @0x1aed8b8（E1 实读）
        rst = fmt.Sprintf("%s", rst)
    }
    return rst, nil, 0
}
```
- 错误码 0x278b=10123（asm MOV ESI,0x278b @0xdf6376）。

## 证据分级
直接证据：asm 242 条、DB 20 出边（直呼 19）、格式串/错误文案/0x278b/索引常量 1 ELF 直读、3000 阈值（0xbb8）。推断：GetResult 具名（Ghidra 方法名解析，接口全表不在 ART-P06-094 范围）。

## 未决问题
1. 零直呼入边的调用形态（方法值/接口）待 C 组调用图补充；不阻塞语义。
