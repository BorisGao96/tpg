// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForListAssistants
// function_id: FUNC-0xe7fe20
// entry: 0xe7fe20  body_end(excl): 0xe8069a
// instructions: 402

00e7fe20  4c8da42408ffffff        LEA R12,[RSP + -0xf8]
00e7fe28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7fe2c  0f8641080000            JBE 0x00e80673
00e7fe32  55                      PUSH RBP
00e7fe33  4889e5                  MOV RBP,RSP
00e7fe36  4881ec70010000          SUB RSP,0x170
00e7fe3d  48899c2488010000        MOV qword ptr [RSP + 0x188],RBX
00e7fe45  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e7fe4d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e7fe54  4889c8                  MOV RAX,RCX
00e7fe57  ffd2                    CALL RDX
00e7fe59  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e7fe5e  6690                    NOP
00e7fe60  7508                    JNZ 0x00e7fe6a
00e7fe62  31c9                    XOR ECX,ECX
00e7fe64  31db                    XOR EBX,EBX
00e7fe66  31c0                    XOR EAX,EAX
00e7fe68  eb42                    JMP 0x00e7feac
00e7fe6a  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e7fe72  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7fe79  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e7fe81  ffd2                    CALL RDX
00e7fe83  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7fe87  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e7fe8b  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e7fe93  488d05065c1200          LEA RAX,[0xfa5aa0]
00e7fe9a  e8e1ff58ff              CALL 0x0040fe80
00e7fe9f  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e7fea7  e8741c60ff              CALL 0x00481b20
00e7feac  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e7feb1  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e7feb6  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7febb  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e7fec3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7feca  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e7fed2  ffd6                    CALL RSI
00e7fed4  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e7fedc  488d05fda81800          LEA RAX,[0x100a7e0]
00e7fee3  e8982459ff              CALL 0x00412380
00e7fee8  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e7feed  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7fef1  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7fef6  48895010                MOV qword ptr [RAX + 0x10],RDX
00e7fefa  833ddf96410100          CMP dword ptr [0x022995e0],0x0
00e7ff01  7507                    JNZ 0x00e7ff0a
00e7ff03  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e7ff08  eb0d                    JMP 0x00e7ff17
00e7ff0a  e8913d5fff              CALL 0x00473ca0
00e7ff0f  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e7ff14  498933                  MOV qword ptr [R11],RSI
00e7ff17  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e7ff1c  488930                  MOV qword ptr [RAX],RSI
00e7ff1f  488d1d7a6bc700          LEA RBX,[0x1af6aa0]
00e7ff26  4889c1                  MOV RCX,RAX
00e7ff29  488d0570601200          LEA RAX,[0xfa5fa0]
00e7ff30  e84b0059ff              CALL 0x0040ff80
00e7ff35  4885c0                  TEST RAX,RAX
00e7ff38  7442                    JZ 0x00e7ff7c
00e7ff3a  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e7ff43  488d0d566bc700          LEA RCX,[0x1af6aa0]
00e7ff4a  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e7ff52  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e7ff57  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e7ff5f  488d057a9f1800          LEA RAX,[0x1009ee0]
00e7ff66  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e7ff6e  e84dfb58ff              CALL 0x0040fac0
00e7ff73  488d0d1eb4c700          LEA RCX,[0x1afb398]
00e7ff7a  eb40                    JMP 0x00e7ffbc
00e7ff7c  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e7ff85  488d0d146bc700          LEA RCX,[0x1af6aa0]
00e7ff8c  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e7ff94  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e7ff99  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e7ffa1  488d05d8ca1700          LEA RAX,[0xffca80]
00e7ffa8  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e7ffb0  e80bfb58ff              CALL 0x0040fac0
00e7ffb5  488d0d04b4c700          LEA RCX,[0x1afb3c0]
00e7ffbc  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e7ffc4  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7ffc8  833d1196410100          CMP dword ptr [0x022995e0],0x0
00e7ffcf  7410                    JZ 0x00e7ffe1
00e7ffd1  e8ea3c5fff              CALL 0x00473cc0
00e7ffd6  498903                  MOV qword ptr [R11],RAX
00e7ffd9  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7ffdd  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7ffe1  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7ffe5  488d0574281c00          LEA RAX,[0x1042860]
00e7ffec  e88f2359ff              CALL 0x00412380
00e7fff1  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e7fff9  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e80001  488b91b8010000          MOV RDX,qword ptr [RCX + 0x1b8]
00e80008  488d1d91690900          LEA RBX,[0xf169a0]
00e8000f  4889c6                  MOV RSI,RAX
00e80012  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e8001a  4889f1                  MOV RCX,RSI
00e8001d  ffd2                    CALL RDX
00e8001f  90                      NOP
00e80020  4885c0                  TEST RAX,RAX
00e80023  0f8412010000            JZ 0x00e8013b
00e80029  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e8002d  4889d8                  MOV RAX,RBX
00e80030  ffd1                    CALL RCX
00e80032  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e8003a  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e8003f  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e80047  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e8004e  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e80056  ffd2                    CALL RDX
00e80058  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e80060  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e80065  488d05b4c20c00          LEA RAX,[0xf4c320]
00e8006c  e80f2359ff              CALL 0x00412380
00e80071  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e80079  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e8007e  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e80086  e895fc58ff              CALL 0x0040fd20
00e8008b  488d0d2ea40b00          LEA RCX,[0xf3a4c0]
00e80092  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e8009a  48890a                  MOV qword ptr [RDX],RCX
00e8009d  833d3c95410100          CMP dword ptr [0x022995e0],0x0
00e800a4  7410                    JZ 0x00e800b6
00e800a6  e8153c5fff              CALL 0x00473cc0
00e800ab  498903                  MOV qword ptr [R11],RAX
00e800ae  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e800b2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e800b6  48894208                MOV qword ptr [RDX + 0x8],RAX
00e800ba  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e800c2  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e800c7  e854fc58ff              CALL 0x0040fd20
00e800cc  488d0deda30b00          LEA RCX,[0xf3a4c0]
00e800d3  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e800db  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e800df  833dfa94410100          CMP dword ptr [0x022995e0],0x0
00e800e6  7410                    JZ 0x00e800f8
00e800e8  e8d33b5fff              CALL 0x00473cc0
00e800ed  498903                  MOV qword ptr [R11],RAX
00e800f0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e800f4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e800f8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e800fc  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e80104  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e8010c  4889d1                  MOV RCX,RDX
00e8010f  bf02000000              MOV EDI,0x2
00e80114  4889fe                  MOV RSI,RDI
00e80117  e884bde9ff              CALL 0x00d1bea0
00e8011c  b890010000              MOV EAX,0x190
00e80121  bbe9030000              MOV EBX,0x3e9
00e80126  488d0daf982900          LEA RCX,[0x11199dc]
00e8012d  bf24000000              MOV EDI,0x24
00e80132  4881c470010000          ADD RSP,0x170
00e80139  5d                      POP RBP
00e8013a  c3                      RET
00e8013b  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e80143  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e8014a  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e80152  ffd2                    CALL RDX
00e80154  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8015c  488d057da61800          LEA RAX,[0x100a7e0]
00e80163  e8182259ff              CALL 0x00412380
00e80168  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8016d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e80171  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e80176  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8017a  833d5f94410100          CMP dword ptr [0x022995e0],0x0
00e80181  7507                    JNZ 0x00e8018a
00e80183  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e80188  eb0d                    JMP 0x00e80197
00e8018a  e8113b5fff              CALL 0x00473ca0
00e8018f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e80194  498913                  MOV qword ptr [R11],RDX
00e80197  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e8019c  488910                  MOV qword ptr [RAX],RDX
00e8019f  488d1dfa68c700          LEA RBX,[0x1af6aa0]
00e801a6  4889c1                  MOV RCX,RAX
00e801a9  488d05f05d1200          LEA RAX,[0xfa5fa0]
00e801b0  e8cbfd58ff              CALL 0x0040ff80
00e801b5  4885c0                  TEST RAX,RAX
00e801b8  7439                    JZ 0x00e801f3
00e801ba  488d0ddf68c700          LEA RCX,[0x1af6aa0]
00e801c1  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e801c9  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e801ce  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e801d6  488d05039d1800          LEA RAX,[0x1009ee0]
00e801dd  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e801e5  e8d6f858ff              CALL 0x0040fac0
00e801ea  488d0da7b1c700          LEA RCX,[0x1afb398]
00e801f1  eb39                    JMP 0x00e8022c
00e801f3  488d0da668c700          LEA RCX,[0x1af6aa0]
00e801fa  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e80202  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e80207  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e8020f  488d056ac81700          LEA RAX,[0xffca80]
00e80216  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e8021e  6690                    NOP
00e80220  e89bf858ff              CALL 0x0040fac0
00e80225  488d0d94b1c700          LEA RCX,[0x1afb3c0]
00e8022c  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e80234  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e80238  833da193410100          CMP dword ptr [0x022995e0],0x0
00e8023f  90                      NOP
00e80240  7410                    JZ 0x00e80252
00e80242  e8793a5fff              CALL 0x00473cc0
00e80247  498903                  MOV qword ptr [R11],RAX
00e8024a  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e8024e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e80252  48894248                MOV qword ptr [RDX + 0x48],RAX
00e80256  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e8025e  488b11                  MOV RDX,qword ptr [RCX]
00e80261  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00e80269  0f104108                MOVUPS XMM0,xmmword ptr [RCX + 0x8]
00e8026d  0f11842440010000        MOVUPS xmmword ptr [RSP + 0x140],XMM0
00e80275  0f104118                MOVUPS XMM0,xmmword ptr [RCX + 0x18]
00e80279  0f11842450010000        MOVUPS xmmword ptr [RSP + 0x150],XMM0
00e80281  0f104128                MOVUPS XMM0,xmmword ptr [RCX + 0x28]
00e80285  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00e8028d  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e80296  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00e8029f  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e802a8  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e802b1  4883bc243801000000      CMP qword ptr [RSP + 0x138],0x0
00e802ba  750c                    JNZ 0x00e802c8
00e802bc  48c784243801000014000000  MOV qword ptr [RSP + 0x138],0x14
00e802c8  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e802d0  48ffc9                  DEC RCX
00e802d3  4883f963                CMP RCX,0x63
00e802d7  7656                    JBE 0x00e8032f
00e802d9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e802e1  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e802e9  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00e802f1  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e802f9  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00e80301  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e80309  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e80311  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e80319  b801000000              MOV EAX,0x1
00e8031e  b92d000000              MOV ECX,0x2d
00e80323  488d154b4f2a00          LEA RDX,[0x1125275]
00e8032a  e9f0000000              JMP 0x00e8041f
00e8032f  4883bc244801000000      CMP qword ptr [RSP + 0x148],0x0
00e80338  751b                    JNZ 0x00e80355
00e8033a  488d0d36a22600          LEA RCX,[0x10ea577]
00e80341  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e80349  48c784244801000004000000  MOV qword ptr [RSP + 0x148],0x4
00e80355  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e8035d  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e80365  4883f903                CMP RCX,0x3
00e80369  750d                    JNZ 0x00e80378
00e8036b  66813a6173              CMP word ptr [RDX],0x7361
00e80370  7506                    JNZ 0x00e80378
00e80372  807a0263                CMP byte ptr [RDX + 0x2],0x63
00e80376  740e                    JZ 0x00e80386
00e80378  4883f904                CMP RCX,0x4
00e8037c  7550                    JNZ 0x00e803ce
00e8037e  813a64657363            CMP dword ptr [RDX],0x63736564
00e80384  7548                    JNZ 0x00e803ce
00e80386  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e8038e  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e80396  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00e8039e  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e803a6  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00e803ae  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e803b6  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e803be  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e803c6  31c0                    XOR EAX,EAX
00e803c8  31c9                    XOR ECX,ECX
00e803ca  31d2                    XOR EDX,EDX
00e803cc  eb51                    JMP 0x00e8041f
00e803ce  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e803d6  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e803de  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00e803e6  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e803ee  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00e803f6  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e803fe  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e80406  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e8040e  b801000000              MOV EAX,0x1
00e80413  b921000000              MOV ECX,0x21
00e80418  488d1563502900          LEA RDX,[0x1115482]
00e8041f  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e80427  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00e8042f  0f108424d0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xd0]
00e80437  0f11842408010000        MOVUPS xmmword ptr [RSP + 0x108],XMM0
00e8043f  0f108424e0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xe0]
00e80447  0f11842418010000        MOVUPS xmmword ptr [RSP + 0x118],XMM0
00e8044f  0f108424f0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xf0]
00e80457  0f11842428010000        MOVUPS xmmword ptr [RSP + 0x128],XMM0
00e8045f  90                      NOP
00e80460  84c0                    TEST AL,AL
00e80462  0f84ab000000            JZ 0x00e80513
00e80468  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00e8046d  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e80472  488d05a7be0c00          LEA RAX,[0xf4c320]
00e80479  e8021f59ff              CALL 0x00412380
00e8047e  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e80483  488d0d36a00b00          LEA RCX,[0xf3a4c0]
00e8048a  488908                  MOV qword ptr [RAX],RCX
00e8048d  488d15ac15c700          LEA RDX,[0x1af1a40]
00e80494  48895008                MOV qword ptr [RAX + 0x8],RDX
00e80498  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e8049d  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e804a2  e879f858ff              CALL 0x0040fd20
00e804a7  488d0d12a00b00          LEA RCX,[0xf3a4c0]
00e804ae  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e804b3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e804b7  833d2291410100          CMP dword ptr [0x022995e0],0x0
00e804be  6690                    NOP
00e804c0  7410                    JZ 0x00e804d2
00e804c2  e8f9375fff              CALL 0x00473cc0
00e804c7  498903                  MOV qword ptr [R11],RAX
00e804ca  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e804ce  4d894308                MOV qword ptr [R11 + 0x8],R8
00e804d2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e804d6  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e804de  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e804e6  4889d1                  MOV RCX,RDX
00e804e9  bf02000000              MOV EDI,0x2
00e804ee  4889fe                  MOV RSI,RDI
00e804f1  e8aab9e9ff              CALL 0x00d1bea0
00e804f6  b890010000              MOV EAX,0x190
00e804fb  bbe9030000              MOV EBX,0x3e9
00e80500  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e80505  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e8050a  4881c470010000          ADD RSP,0x170
00e80511  5d                      POP RBP
00e80512  c3                      RET
00e80513  488d0546231c00          LEA RAX,[0x1042860]
00e8051a  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e80522  e899f558ff              CALL 0x0040fac0
00e80527  4889c3                  MOV RBX,RAX
00e8052a  488d052f231c00          LEA RAX,[0x1042860]
00e80531  e82a176aff              CALL 0x00521c60
00e80536  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e8053b  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e80540  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e80545  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e8054d  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e80554  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e8055c  ffd2                    CALL RDX
00e8055e  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e80566  488d0573a21800          LEA RAX,[0x100a7e0]
00e8056d  e80e1e59ff              CALL 0x00412380
00e80572  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e80577  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8057b  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e80580  48894810                MOV qword ptr [RAX + 0x10],RCX
00e80584  833d5590410100          CMP dword ptr [0x022995e0],0x0
00e8058b  7507                    JNZ 0x00e80594
00e8058d  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e80592  eb0d                    JMP 0x00e805a1
00e80594  e807375fff              CALL 0x00473ca0
00e80599  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e8059e  498913                  MOV qword ptr [R11],RDX
00e805a1  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e805a6  488910                  MOV qword ptr [RAX],RDX
00e805a9  488d1df064c700          LEA RBX,[0x1af6aa0]
00e805b0  4889c1                  MOV RCX,RAX
00e805b3  488d05e6591200          LEA RAX,[0xfa5fa0]
00e805ba  e8c1f958ff              CALL 0x0040ff80
00e805bf  90                      NOP
00e805c0  4885c0                  TEST RAX,RAX
00e805c3  7439                    JZ 0x00e805fe
00e805c5  488d0dd464c700          LEA RCX,[0x1af6aa0]
00e805cc  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e805d4  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e805d9  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e805e1  488d05f8981800          LEA RAX,[0x1009ee0]
00e805e8  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e805f0  e8cbf458ff              CALL 0x0040fac0
00e805f5  488d0d9cadc700          LEA RCX,[0x1afb398]
00e805fc  eb37                    JMP 0x00e80635
00e805fe  488d0d9b64c700          LEA RCX,[0x1af6aa0]
00e80605  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e8060d  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e80612  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e8061a  488d055fc41700          LEA RAX,[0xffca80]
00e80621  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e80629  e892f458ff              CALL 0x0040fac0
00e8062e  488d0d8badc700          LEA RCX,[0x1afb3c0]
00e80635  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e8063d  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e80641  833d988f410100          CMP dword ptr [0x022995e0],0x0
00e80648  7410                    JZ 0x00e8065a
00e8064a  e871365fff              CALL 0x00473cc0
00e8064f  498903                  MOV qword ptr [R11],RAX
00e80652  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e80656  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8065a  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8065e  b8c8000000              MOV EAX,0xc8
00e80663  31db                    XOR EBX,EBX
00e80665  31c9                    XOR ECX,ECX
00e80667  4889df                  MOV RDI,RBX
00e8066a  4881c470010000          ADD RSP,0x170
00e80671  5d                      POP RBP
00e80672  c3                      RET
00e80673  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e80678  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8067d  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e80682  e859175fff              CALL 0x00471de0
00e80687  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8068c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e80691  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e80696  e985f7ffff              JMP 0x00e7fe20
