// Reconstruction of app/pkg/r3labs/sse — server_new.go（B42 前置追加面，新文件追加，
// 既有交付文件零字节改动）。
//
// NewServer — Server 构造前置 shim（受控前置面，沿 openai_tokenize_repo.New 先例）：
//
//   - FUNC-0xea4e00（app/internal/router.NewHTTPServer）asm 0xea4ec6-0xea4f6c 在路由包内
//     内联展开 Server 构造：newobject(*sse.Server 0x10957a0) + makemap_small×2
//     （0xea4ec6→streams [s+0x30]、0xea4f16→Headers [s+0x00]）+ [s+0x10]=0x400
//     （BufferSize=1024）+ SplitData [s+0x19]=1 + AutoStream [s+0x1a]=1 + AutoReplay
//     [s+0x1b]=0。跨包构造含 unexported streams 字段，源码级必为 sse 包内构造器被全量
//     内联（无独立 pclntab 符号/DIE——与 code.Text 同机制：DIE 保留、符号消失；
//     上游 r3labs/sse NewServer() 形态吻合）。
//   - 本 shim 机器形态 = 上述内联副本逐槽一致；未决：原始构造器体内是否含额外分支
//     不可考（独立体不存在），按内联副本落码。
//
// §12 注记：本文件不含凭据/内网地址。
package sse

// FUNC-0xea4e00 内联副本直证的构造值（坐标见头注）。
func NewServer() *Server {
	return &Server{
		Headers:    make(map[string]string),  // 0xea4f16 makemap_small → [s+0x00]
		BufferSize: 1024,                     // 0xea4edc MOV [RAX+0x10],0x400
		SplitData:  true,                     // 0xea4f64 MOV byte [RAX+0x19],1
		AutoStream: true,                     // 0xea4f5c MOV byte [RCX+0x1a],1
		AutoReplay: false,                    // 0xea4f6c MOV byte [RAX+0x1b],0
		streams:    make(map[string]*Stream), // 0xea4ec6 makemap_small → [s+0x30]
	}
}
