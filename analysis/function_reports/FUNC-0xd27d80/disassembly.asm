// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.(*repo).Crawl
// function_id: FUNC-0xd27d80
// entry: 0xd27d80  body_end(excl): 0xd28615
// instructions: 383

00d27d80  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00d27d88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d27d8c  0f8648080000            JBE 0x00d285da
00d27d92  55                      PUSH RBP
00d27d93  4889e5                  MOV RBP,RSP
00d27d96  4881ec68010000          SUB RSP,0x168
00d27d9d  4889bc2490010000        MOV qword ptr [RSP + 0x190],RDI
00d27da5  66440fd6bc2460010000    MOVQ qword ptr [RSP + 0x160],XMM15
00d27daf  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d27db7  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00d27dbf  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d27dc4  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d27dcd  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d27dd6  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d27ddf  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d27de8  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d27df1  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d27dfa  4889bc2438010000        MOV qword ptr [RSP + 0x138],RDI
00d27e02  4889b42440010000        MOV qword ptr [RSP + 0x140],RSI
00d27e0a  48c7842448010000008d2700  MOV qword ptr [RSP + 0x148],0x278d00
00d27e16  488d157d043d00          LEA RDX,[0x10f829a]
00d27e1d  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00d27e25  48c78424580100000a000000  MOV qword ptr [RSP + 0x158],0xa
00d27e31  488d05687e2e00          LEA RAX,[0x100fca0]
00d27e38  488d9c2438010000        LEA RBX,[RSP + 0x138]
00d27e40  e87b7c6eff              CALL 0x0040fac0
00d27e45  4889c3                  MOV RBX,RAX
00d27e48  488d05517e2e00          LEA RAX,[0x100fca0]
00d27e4f  e80c9e7fff              CALL 0x00521c60
00d27e54  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d27e59  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d27e61  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d27e66  488d05136f2c00          LEA RAX,[0xfeed80]
00d27e6d  e80ea56eff              CALL 0x00412380
00d27e72  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d27e7a  48c70000000000          MOV qword ptr [RAX],0x0
00d27e81  48c7401000000000        MOV qword ptr [RAX + 0x10],0x0
00d27e89  b96170696b              MOV ECX,0x6b697061
00d27e8e  81f96170696b            CMP ECX,0x6b697061
00d27e94  750e                    JNZ 0x00d27ea4
00d27e96  bb1a000000              MOV EBX,0x1a
00d27e9b  488d0d4b3c3e00          LEA RCX,[0x110baed]
00d27ea2  eb35                    JMP 0x00d27ed9
00d27ea4  488d842480000000        LEA RAX,[RSP + 0x80]
00d27eac  488d1df5bc3c00          LEA RBX,[0x10f3ba8]
00d27eb3  b907000000              MOV ECX,0x7
00d27eb8  488d3d2c743c00          LEA RDI,[0x10ef2eb]
00d27ebf  be05000000              MOV ESI,0x5
00d27ec4  4c8d050e443d00          LEA R8,[0x10fc2d9]
00d27ecb  41b90e000000            MOV R9D,0xe
00d27ed1  e84a1673ff              CALL 0x00459520
00d27ed6  4889c1                  MOV RCX,RAX
00d27ed9  31c0                    XOR EAX,EAX
00d27edb  488d3d19553d00          LEA RDI,[0x10fd3fb]
00d27ee2  be0f000000              MOV ESI,0xf
00d27ee7  4889da                  MOV RDX,RBX
00d27eea  4889cb                  MOV RBX,RCX
00d27eed  4889d1                  MOV RCX,RDX
00d27ef0  e88b1573ff              CALL 0x00459480
00d27ef5  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d27efd  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d27f02  488d05de433d00          LEA RAX,[0x10fc2e7]
00d27f09  bb0e000000              MOV EBX,0xe
00d27f0e  e8cde0ffff              CALL 0x00d25fe0
00d27f13  488d1da60e5701          LEA RBX,[0x2298dc0]
00d27f1a  4889c1                  MOV RCX,RAX
00d27f1d  488d058c88dd00          LEA RAX,[0x1b007b0]
00d27f24  e8376b81ff              CALL 0x0053ea60
00d27f29  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d27f31  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00d27f36  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d27f3e  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d27f43  488d35ad1f3c00          LEA RSI,[0x10e9ef7]
00d27f4a  41b804000000            MOV R8D,0x4
00d27f50  e8eb02feff              CALL 0x00d08240
00d27f55  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d27f5d  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d27f61  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d27f65  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d27f6d  90                      NOP
00d27f6e  90                      NOP
00d27f6f  bb0c000000              MOV EBX,0xc
00d27f74  488d05221c3d00          LEA RAX,[0x10f9b9d]
00d27f7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d27f80  e87b93a1ff              CALL 0x00741300
00d27f85  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d27f8d  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d27f92  488d0567582200          LEA RAX,[0xf4d800]
00d27f99  e8e2a36eff              CALL 0x00412380
00d27f9e  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d27fa6  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d27fae  488d15d3613d00          LEA RDX,[0x10fe188]
00d27fb5  488910                  MOV qword ptr [RAX],RDX
00d27fb8  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d27fc0  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d27fc8  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d27fcd  488d058c093100          LEA RAX,[0x1038960]
00d27fd4  e887fe6eff              CALL 0x00417e60
00d27fd9  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d27fe1  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d27fe9  833df015570100          CMP dword ptr [0x022995e0],0x0
00d27ff0  750e                    JNZ 0x00d28000
00d27ff2  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d27ffa  eb1b                    JMP 0x00d28017
00d28000  e8bbbc74ff              CALL 0x00473cc0
00d28005  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d2800d  498913                  MOV qword ptr [R11],RDX
00d28010  488b30                  MOV RSI,qword ptr [RAX]
00d28013  49897308                MOV qword ptr [R11 + 0x8],RSI
00d28017  488910                  MOV qword ptr [RAX],RDX
00d2801a  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d28022  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d28027  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d2802c  e88f7d6eff              CALL 0x0040fdc0
00d28031  488d1da8132000          LEA RBX,[0xf293e0]
00d28038  4889c1                  MOV RCX,RAX
00d2803b  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d28043  e83805feff              CALL 0x00d08580
00d28048  90                      NOP
00d28049  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00d28051  488b1578a65101          MOV RDX,qword ptr [0x022426d0]
00d28058  488b3579a65101          MOV RSI,qword ptr [0x022426d8]
00d2805f  48895058                MOV qword ptr [RAX + 0x58],RDX
00d28063  833d7615570100          CMP dword ptr [0x022995e0],0x0
00d2806a  7410                    JZ 0x00d2807c
00d2806c  e84fbc74ff              CALL 0x00473cc0
00d28071  498933                  MOV qword ptr [R11],RSI
00d28074  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d28078  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2807c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d28084  48897060                MOV qword ptr [RAX + 0x60],RSI
00d28088  48c78424d800000000000000  MOV qword ptr [RSP + 0xd8],0x0
00d28094  488d05451f2b00          LEA RAX,[0xfd9fe0]
00d2809b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d280a0  e8dba26eff              CALL 0x00412380
00d280a5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d280ad  488d0d0cd7ffff          LEA RCX,[0xd257c0]
00d280b4  488908                  MOV qword ptr [RAX],RCX
00d280b7  488d0542b02c00          LEA RAX,[0xff3100]
00d280be  6690                    NOP
00d280c0  e8bba26eff              CALL 0x00412380
00d280c5  48c740080f000000        MOV qword ptr [RAX + 0x8],0xf
00d280cd  488d0d27533d00          LEA RCX,[0x10fd3fb]
00d280d4  488908                  MOV qword ptr [RAX],RCX
00d280d7  48c740180e000000        MOV qword ptr [RAX + 0x18],0xe
00d280df  488d0d01423d00          LEA RCX,[0x10fc2e7]
00d280e6  48894810                MOV qword ptr [RAX + 0x10],RCX
00d280ea  833def14570100          CMP dword ptr [0x022995e0],0x0
00d280f1  750d                    JNZ 0x00d28100
00d280f3  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d280fb  eb1b                    JMP 0x00d28118
00d28100  e8bbbb74ff              CALL 0x00473cc0
00d28105  498903                  MOV qword ptr [R11],RAX
00d28108  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d28110  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d28114  4d894308                MOV qword ptr [R11 + 0x8],R8
00d28118  48894208                MOV qword ptr [RDX + 0x8],RAX
00d2811c  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00d28124  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d2812c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d28133  4c8d4301                LEA R8,[RBX + 0x1]
00d28137  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d2813e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d28145  4c39c1                  CMP RCX,R8
00d28148  7323                    JNC 0x00d2816d
00d2814a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d2814f  4c89c3                  MOV RBX,R8
00d28152  bf01000000              MOV EDI,0x1
00d28157  488d35c2c62500          LEA RSI,[0xf84820]
00d2815e  6690                    NOP
00d28160  e87bd572ff              CALL 0x004556e0
00d28165  4989d8                  MOV R8,RBX
00d28168  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2816d  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d28172  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d2817a  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d2817f  4889da                  MOV RDX,RBX
00d28182  4829cb                  SUB RBX,RCX
00d28185  4929d0                  SUB R8,RDX
00d28188  48c1e203                SHL RDX,0x3
00d2818c  48c1fb3f                SAR RBX,0x3f
00d28190  4821da                  AND RDX,RBX
00d28193  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d28197  488dbc24d8000000        LEA RDI,[RSP + 0xd8]
00d2819f  be01000000              MOV ESI,0x1
00d281a4  488d0575c62500          LEA RAX,[0xf84820]
00d281ab  4c89c1                  MOV RCX,R8
00d281ae  e8ad0a6fff              CALL 0x00418c60
00d281b3  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d281b8  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00d281c0  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d281c7  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d281cc  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d281d3  833d0614570100          CMP dword ptr [0x022995e0],0x0
00d281da  750a                    JNZ 0x00d281e6
00d281dc  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d281e4  eb1b                    JMP 0x00d28201
00d281e6  e8d5ba74ff              CALL 0x00473cc0
00d281eb  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d281f3  49890b                  MOV qword ptr [R11],RCX
00d281f6  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d281fd  49895308                MOV qword ptr [R11 + 0x8],RDX
00d28201  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d28208  e85323feff              CALL 0x00d0a560
00d2820d  4885ff                  TEST RDI,RDI
00d28210  0f8475010000            JZ 0x00d2838b
00d28216  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d2821b  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00d28223  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d28227  4889f0                  MOV RAX,RSI
00d2822a  ffd1                    CALL RCX
00d2822c  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d28234  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d28239  488d0540722200          LEA RAX,[0xf4f480]
00d28240  e83ba16eff              CALL 0x00412380
00d28245  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d2824d  488d0d6c222100          LEA RCX,[0xf3a4c0]
00d28254  488908                  MOV qword ptr [RAX],RCX
00d28257  488d1512c5dc00          LEA RDX,[0x1af4770]
00d2825e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d28262  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d28267  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2826f  e8ac7a6eff              CALL 0x0040fd20
00d28274  488d0d45222100          LEA RCX,[0xf3a4c0]
00d2827b  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d28283  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d28287  833d5213570100          CMP dword ptr [0x022995e0],0x0
00d2828e  7410                    JZ 0x00d282a0
00d28290  e82bba74ff              CALL 0x00473cc0
00d28295  498903                  MOV qword ptr [R11],RAX
00d28298  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d2829c  49897308                MOV qword ptr [R11 + 0x8],RSI
00d282a0  48894218                MOV qword ptr [RDX + 0x18],RAX
00d282a4  31c0                    XOR EAX,EAX
00d282a6  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d282ae  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d282b3  e8481573ff              CALL 0x00459800
00d282b8  e8637a6eff              CALL 0x0040fd20
00d282bd  488d15fc212100          LEA RDX,[0xf3a4c0]
00d282c4  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d282cc  48895120                MOV qword ptr [RCX + 0x20],RDX
00d282d0  833d0913570100          CMP dword ptr [0x022995e0],0x0
00d282d7  7410                    JZ 0x00d282e9
00d282d9  e8e2b974ff              CALL 0x00473cc0
00d282de  498903                  MOV qword ptr [R11],RAX
00d282e1  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d282e5  49895308                MOV qword ptr [R11 + 0x8],RDX
00d282e9  48894128                MOV qword ptr [RCX + 0x28],RAX
00d282ed  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00d282f5  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00d282fd  bf03000000              MOV EDI,0x3
00d28302  4889fe                  MOV RSI,RDI
00d28305  e8963bffff              CALL 0x00d1bea0
00d2830a  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d2830f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d28317  488d0d85ce3d00          LEA RCX,[0x11051a3]
00d2831e  bf15000000              MOV EDI,0x15
00d28323  e818efd2ff              CALL 0x00a57240
00d28328  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d28331  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d28339  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d28341  48c74424407d270000      MOV qword ptr [RSP + 0x40],0x277d
00d2834a  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d2834f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d28357  4c8b02                  MOV R8,qword ptr [RDX]
00d2835a  41ffd0                  CALL R8
00d2835d  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d28362  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d2836a  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d28372  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d2837a  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d28382  4881c468010000          ADD RSP,0x168
00d28389  5d                      POP RBP
00d2838a  c3                      RET
00d2838b  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d28390  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d28398  488d3d41ea1e00          LEA RDI,[0xf16de0]
00d2839f  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d283a7  e854307fff              CALL 0x0051b400
00d283ac  4885c0                  TEST RAX,RAX
00d283af  0f8476010000            JZ 0x00d2852b
00d283b5  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00d283bd  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d283c2  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d283c6  4889d8                  MOV RAX,RBX
00d283c9  ffd1                    CALL RCX
00d283cb  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d283d3  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d283d8  488d05a1702200          LEA RAX,[0xf4f480]
00d283df  90                      NOP
00d283e0  e89b9f6eff              CALL 0x00412380
00d283e5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d283ed  488d0dcc202100          LEA RCX,[0xf3a4c0]
00d283f4  488908                  MOV qword ptr [RAX],RCX
00d283f7  488d1582c3dc00          LEA RDX,[0x1af4780]
00d283fe  48895008                MOV qword ptr [RAX + 0x8],RDX
00d28402  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d28407  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2840f  e80c796eff              CALL 0x0040fd20
00d28414  488d0da5202100          LEA RCX,[0xf3a4c0]
00d2841b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d28423  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d28427  833db211570100          CMP dword ptr [0x022995e0],0x0
00d2842e  7410                    JZ 0x00d28440
00d28430  e88bb874ff              CALL 0x00473cc0
00d28435  498903                  MOV qword ptr [R11],RAX
00d28438  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d2843c  49897308                MOV qword ptr [R11 + 0x8],RSI
00d28440  48894218                MOV qword ptr [RDX + 0x18],RAX
00d28444  31c0                    XOR EAX,EAX
00d28446  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d2844e  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d28453  e8a81373ff              CALL 0x00459800
00d28458  e8c3786eff              CALL 0x0040fd20
00d2845d  488d155c202100          LEA RDX,[0xf3a4c0]
00d28464  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d2846c  48895120                MOV qword ptr [RCX + 0x20],RDX
00d28470  833d6911570100          CMP dword ptr [0x022995e0],0x0
00d28477  7410                    JZ 0x00d28489
00d28479  e842b874ff              CALL 0x00473cc0
00d2847e  498903                  MOV qword ptr [R11],RAX
00d28481  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d28485  49895308                MOV qword ptr [R11 + 0x8],RDX
00d28489  48894128                MOV qword ptr [RCX + 0x28],RAX
00d2848d  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00d28495  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00d2849d  bf03000000              MOV EDI,0x3
00d284a2  4889fe                  MOV RSI,RDI
00d284a5  e8f639ffff              CALL 0x00d1bea0
00d284aa  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d284af  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d284b7  488d0d1a1f3f00          LEA RCX,[0x111a3d8]
00d284be  bf24000000              MOV EDI,0x24
00d284c3  e878edd2ff              CALL 0x00a57240
00d284c8  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d284d1  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d284d9  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d284e1  48c74424409a270000      MOV qword ptr [RSP + 0x40],0x279a
00d284ea  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d284ef  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d284f7  4c8b02                  MOV R8,qword ptr [RDX]
00d284fa  41ffd0                  CALL R8
00d284fd  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d28502  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d2850a  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d28512  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d2851a  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d28522  4881c468010000          ADD RSP,0x168
00d28529  5d                      POP RBP
00d2852a  c3                      RET
00d2852b  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d28533  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d28537  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00d2853b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d28540  e8db000000              CALL 0x00d28620
00d28545  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d2854d  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d28555  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d2855e  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d28567  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d2856c  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d28574  488b0a                  MOV RCX,qword ptr [RDX]
00d28577  ffd1                    CALL RCX
00d28579  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d2857e  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d28586  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d2858e  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d28596  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d2859e  4881c468010000          ADD RSP,0x168
00d285a5  5d                      POP RBP
00d285a6  c3                      RET
00d285da  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d285df  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d285e4  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d285e9  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d285ee  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d285f3  e8e89774ff              CALL 0x00471de0
00d285f8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d285fd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d28602  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d28607  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2860c  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d28611  e96af7ffff              JMP 0x00d27d80
