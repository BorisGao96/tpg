// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesColor.func1
// function_id: FUNC-0xe54e40
// entry: 0xe54e40  body_end(excl): 0xe5568a
// instructions: 384

00e54e40  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e54e48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e54e4c  0f861b080000            JBE 0x00e5566d
00e54e52  55                      PUSH RBP
00e54e53  4889e5                  MOV RBP,RSP
00e54e56  4881ec68010000          SUB RSP,0x168
00e54e5d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e54e65  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e54e6d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e54e74  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e54e78  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e54e80  4889d8                  MOV RAX,RBX
00e54e83  ffd1                    CALL RCX
00e54e85  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e54e8a  7508                    JNZ 0x00e54e94
00e54e8c  31c9                    XOR ECX,ECX
00e54e8e  31db                    XOR EBX,EBX
00e54e90  31c0                    XOR EAX,EAX
00e54e92  eb42                    JMP 0x00e54ed6
00e54e94  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e54e9c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e54ea3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e54eab  ffd2                    CALL RDX
00e54ead  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e54eb1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e54eb5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e54ebd  488d05dc0b1500          LEA RAX,[0xfa5aa0]
00e54ec4  e8b7af5bff              CALL 0x0040fe80
00e54ec9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e54ed1  e84acc62ff              CALL 0x00481b20
00e54ed6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e54edb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e54ee0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e54ee8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e54ef0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e54ef7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e54eff  90                      NOP
00e54f00  ffd6                    CALL RSI
00e54f02  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e54f0a  488d05cf581b00          LEA RAX,[0x100a7e0]
00e54f11  e86ad45bff              CALL 0x00412380
00e54f16  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e54f1b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e54f1f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e54f24  48895010                MOV qword ptr [RAX + 0x10],RDX
00e54f28  833db146440100          CMP dword ptr [0x022995e0],0x0
00e54f2f  750f                    JNZ 0x00e54f40
00e54f31  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e54f39  eb15                    JMP 0x00e54f50
00e54f40  e85bed61ff              CALL 0x00473ca0
00e54f45  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e54f4d  498933                  MOV qword ptr [R11],RSI
00e54f50  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e54f58  488930                  MOV qword ptr [RAX],RSI
00e54f5b  488d1d3e1bca00          LEA RBX,[0x1af6aa0]
00e54f62  4889c1                  MOV RCX,RAX
00e54f65  488d0534101500          LEA RAX,[0xfa5fa0]
00e54f6c  e80fb05bff              CALL 0x0040ff80
00e54f71  4885c0                  TEST RAX,RAX
00e54f74  7445                    JZ 0x00e54fbb
00e54f76  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e54f7f  488d0d1a1bca00          LEA RCX,[0x1af6aa0]
00e54f86  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e54f8e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e54f96  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e54f9e  488d053b4f1b00          LEA RAX,[0x1009ee0]
00e54fa5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e54fad  e80eab5bff              CALL 0x0040fac0
00e54fb2  488d0ddf63ca00          LEA RCX,[0x1afb398]
00e54fb9  eb43                    JMP 0x00e54ffe
00e54fbb  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e54fc4  488d0dd51aca00          LEA RCX,[0x1af6aa0]
00e54fcb  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e54fd3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e54fdb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e54fe3  488d05967a1a00          LEA RAX,[0xffca80]
00e54fea  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e54ff2  e8c9aa5bff              CALL 0x0040fac0
00e54ff7  488d0dc263ca00          LEA RCX,[0x1afb3c0]
00e54ffe  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e55006  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5500a  833dcf45440100          CMP dword ptr [0x022995e0],0x0
00e55011  7410                    JZ 0x00e55023
00e55013  e8a8ec61ff              CALL 0x00473cc0
00e55018  498903                  MOV qword ptr [R11],RAX
00e5501b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5501f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e55023  48894248                MOV qword ptr [RDX + 0x48],RAX
00e55027  488d0552b72300          LEA RAX,[0x1090780]
00e5502e  e84dd35bff              CALL 0x00412380
00e55033  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5503b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e55043  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5504a  488d1d4f0b0c00          LEA RBX,[0xf15ba0]
00e55051  4889c6                  MOV RSI,RAX
00e55054  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5505c  4889f1                  MOV RCX,RSI
00e5505f  90                      NOP
00e55060  ffd2                    CALL RDX
00e55062  4885c0                  TEST RAX,RAX
00e55065  0f84b9020000            JZ 0x00e55324
00e5506b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5506f  4889d8                  MOV RAX,RBX
00e55072  ffd1                    CALL RCX
00e55074  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5507c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e55084  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5508c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e55093  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5509b  ffd2                    CALL RDX
00e5509d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e550a5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e550aa  488d056f720f00          LEA RAX,[0xf4c320]
00e550b1  e8cad25bff              CALL 0x00412380
00e550b6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e550be  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e550c6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e550ce  e84dac5bff              CALL 0x0040fd20
00e550d3  488d0de6530e00          LEA RCX,[0xf3a4c0]
00e550da  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e550e2  48890a                  MOV qword ptr [RDX],RCX
00e550e5  833df444440100          CMP dword ptr [0x022995e0],0x0
00e550ec  7410                    JZ 0x00e550fe
00e550ee  e8cdeb61ff              CALL 0x00473cc0
00e550f3  498903                  MOV qword ptr [R11],RAX
00e550f6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e550fa  49897308                MOV qword ptr [R11 + 0x8],RSI
00e550fe  48894208                MOV qword ptr [RDX + 0x8],RAX
00e55102  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e5510a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5510f  e80cac5bff              CALL 0x0040fd20
00e55114  488d0da5530e00          LEA RCX,[0xf3a4c0]
00e5511b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e55123  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e55127  833db244440100          CMP dword ptr [0x022995e0],0x0
00e5512e  7410                    JZ 0x00e55140
00e55130  e88beb61ff              CALL 0x00473cc0
00e55135  498903                  MOV qword ptr [R11],RAX
00e55138  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5513c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e55140  48894218                MOV qword ptr [RDX + 0x18],RAX
00e55144  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e5514c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e55154  4889d1                  MOV RCX,RDX
00e55157  bf02000000              MOV EDI,0x2
00e5515c  4889fe                  MOV RSI,RDI
00e5515f  90                      NOP
00e55160  e83b6decff              CALL 0x00d1bea0
00e55165  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e5516d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e55174  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5517c  41ffd0                  CALL R8
00e5517f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e55183  4889d8                  MOV RAX,RBX
00e55186  ffd2                    CALL RDX
00e55188  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e55190  90                      NOP
00e55191  bb0c000000              MOV EBX,0xc
00e55196  488d05004a2a00          LEA RAX,[0x10f9b9d]
00e5519d  0f1f00                  NOP dword ptr [RAX]
00e551a0  e85bc18eff              CALL 0x00741300
00e551a5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e551ad  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e551b5  488d0544860f00          LEA RAX,[0xf4d800]
00e551bc  0f1f4000                NOP dword ptr [RAX]
00e551c0  e8bbd15bff              CALL 0x00412380
00e551c5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e551cd  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e551d5  488d1532d12b00          LEA RDX,[0x111230e]
00e551dc  488910                  MOV qword ptr [RAX],RDX
00e551df  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e551e7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e551ef  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e551f7  488d0562371e00          LEA RAX,[0x1038960]
00e551fe  6690                    NOP
00e55200  e85b2c5cff              CALL 0x00417e60
00e55205  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5520d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e55215  833dc443440100          CMP dword ptr [0x022995e0],0x0
00e5521c  750a                    JNZ 0x00e55228
00e5521e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e55226  eb17                    JMP 0x00e5523f
00e55228  e893ea61ff              CALL 0x00473cc0
00e5522d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e55235  49890b                  MOV qword ptr [R11],RCX
00e55238  488b10                  MOV RDX,qword ptr [RAX]
00e5523b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5523f  488908                  MOV qword ptr [RAX],RCX
00e55242  b8e9030000              MOV EAX,0x3e9
00e55247  bb0a000000              MOV EBX,0xa
00e5524c  e80f7f63ff              CALL 0x0048d160
00e55251  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e55259  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5525e  488b0d33d14001          MOV RCX,qword ptr [0x02262398]
00e55265  488d0554a01300          LEA RAX,[0xf8f2c0]
00e5526c  4889cb                  MOV RBX,RCX
00e5526f  b9e9030000              MOV ECX,0x3e9
00e55274  e8c7125cff              CALL 0x00416540
00e55279  488b18                  MOV RBX,qword ptr [RAX]
00e5527c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e55280  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e55289  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e55292  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e5529a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e552a2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e552a7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e552af  31c0                    XOR EAX,EAX
00e552b1  488d3d7889c900          LEA RDI,[0x1aedc30]
00e552b8  be01000000              MOV ESI,0x1
00e552bd  4c8d0518472c00          LEA R8,[0x11199dc]
00e552c4  41b924000000            MOV R9D,0x24
00e552ca  e8514260ff              CALL 0x00459520
00e552cf  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e552d7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e552df  488d05ba221700          LEA RAX,[0xfc75a0]
00e552e6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e552ee  e8cda75bff              CALL 0x0040fac0
00e552f3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e552fb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e552ff  bb90010000              MOV EBX,0x190
00e55304  4889c7                  MOV RDI,RAX
00e55307  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5530f  4889ca                  MOV RDX,RCX
00e55312  488d0d87221700          LEA RCX,[0xfc75a0]
00e55319  ffd2                    CALL RDX
00e5531b  4881c468010000          ADD RSP,0x168
00e55322  5d                      POP RBP
00e55323  c3                      RET
00e55324  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5532c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e55333  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5533b  ffd2                    CALL RDX
00e5533d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e55345  488d0594541b00          LEA RAX,[0x100a7e0]
00e5534c  e82fd05bff              CALL 0x00412380
00e55351  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e55356  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5535a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e5535f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e55363  833d7642440100          CMP dword ptr [0x022995e0],0x0
00e5536a  750a                    JNZ 0x00e55376
00e5536c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e55374  eb10                    JMP 0x00e55386
00e55376  e825e961ff              CALL 0x00473ca0
00e5537b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e55383  498913                  MOV qword ptr [R11],RDX
00e55386  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e5538e  488910                  MOV qword ptr [RAX],RDX
00e55391  488d1d0817ca00          LEA RBX,[0x1af6aa0]
00e55398  4889c1                  MOV RCX,RAX
00e5539b  488d05fe0b1500          LEA RAX,[0xfa5fa0]
00e553a2  e8d9ab5bff              CALL 0x0040ff80
00e553a7  4885c0                  TEST RAX,RAX
00e553aa  743c                    JZ 0x00e553e8
00e553ac  488d0ded16ca00          LEA RCX,[0x1af6aa0]
00e553b3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e553bb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e553c3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e553cb  488d050e4b1b00          LEA RAX,[0x1009ee0]
00e553d2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e553da  e8e1a65bff              CALL 0x0040fac0
00e553df  488d0db25fca00          LEA RCX,[0x1afb398]
00e553e6  eb3a                    JMP 0x00e55422
00e553e8  488d0db116ca00          LEA RCX,[0x1af6aa0]
00e553ef  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e553f7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e553ff  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e55407  488d0572761a00          LEA RAX,[0xffca80]
00e5540e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e55416  e8a5a65bff              CALL 0x0040fac0
00e5541b  488d0d9e5fca00          LEA RCX,[0x1afb3c0]
00e55422  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e5542a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5542e  833dab41440100          CMP dword ptr [0x022995e0],0x0
00e55435  7410                    JZ 0x00e55447
00e55437  e884e861ff              CALL 0x00473cc0
00e5543c  498903                  MOV qword ptr [R11],RAX
00e5543f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e55443  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e55447  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5544b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e55454  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e5545c  488b3a                  MOV RDI,qword ptr [RDX]
00e5545f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e55463  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e5546b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e55473  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e5547b  4c8d442460              LEA R8,[RSP + 0x60]
00e55480  e83b46ffff              CALL 0x00e49ac0
00e55485  483dc8000000            CMP RAX,0xc8
00e5548b  0f84d3010000            JZ 0x00e55664
00e55491  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e55496  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e5549e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e554a3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e554a8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e554b0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e554b7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e554bf  90                      NOP
00e554c0  ffd2                    CALL RDX
00e554c2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e554c6  4889d8                  MOV RAX,RBX
00e554c9  ffd1                    CALL RCX
00e554cb  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e554d3  90                      NOP
00e554d4  bb0c000000              MOV EBX,0xc
00e554d9  488d05bd462a00          LEA RAX,[0x10f9b9d]
00e554e0  e81bbe8eff              CALL 0x00741300
00e554e5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e554ed  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e554f5  488d0504830f00          LEA RAX,[0xf4d800]
00e554fc  0f1f4000                NOP dword ptr [RAX]
00e55500  e87bce5bff              CALL 0x00412380
00e55505  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5550d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e55515  488d0df2cd2b00          LEA RCX,[0x111230e]
00e5551c  488908                  MOV qword ptr [RAX],RCX
00e5551f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e55527  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5552f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e55537  488d0522341e00          LEA RAX,[0x1038960]
00e5553e  6690                    NOP
00e55540  e81b295cff              CALL 0x00417e60
00e55545  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5554d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e55555  833d8440440100          CMP dword ptr [0x022995e0],0x0
00e5555c  750a                    JNZ 0x00e55568
00e5555e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e55566  eb17                    JMP 0x00e5557f
00e55568  e853e761ff              CALL 0x00473cc0
00e5556d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e55575  49890b                  MOV qword ptr [R11],RCX
00e55578  488b10                  MOV RDX,qword ptr [RAX]
00e5557b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5557f  488908                  MOV qword ptr [RAX],RCX
00e55582  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e55587  bb0a000000              MOV EBX,0xa
00e5558c  e8cf7b63ff              CALL 0x0048d160
00e55591  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e55599  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5559e  488b0df3cd4001          MOV RCX,qword ptr [0x02262398]
00e555a5  488d05149d1300          LEA RAX,[0xf8f2c0]
00e555ac  4889cb                  MOV RBX,RCX
00e555af  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e555b4  e8870f5cff              CALL 0x00416540
00e555b9  488b18                  MOV RBX,qword ptr [RAX]
00e555bc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e555c0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e555c9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e555d2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e555da  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e555e2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e555e7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e555ef  31c0                    XOR EAX,EAX
00e555f1  488d3d3886c900          LEA RDI,[0x1aedc30]
00e555f8  be01000000              MOV ESI,0x1
00e555fd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e55605  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e5560a  e8113f60ff              CALL 0x00459520
00e5560f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e55617  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e5561f  488d057a1f1700          LEA RAX,[0xfc75a0]
00e55626  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e5562e  e88da45bff              CALL 0x0040fac0
00e55633  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5563b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5563f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e55644  4889c7                  MOV RDI,RAX
00e55647  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5564f  4889ca                  MOV RDX,RCX
00e55652  488d0d471f1700          LEA RCX,[0xfc75a0]
00e55659  ffd2                    CALL RDX
00e5565b  4881c468010000          ADD RSP,0x168
00e55662  5d                      POP RBP
00e55663  c3                      RET
00e55664  4881c468010000          ADD RSP,0x168
00e5566b  5d                      POP RBP
00e5566c  c3                      RET
00e5566d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e55672  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e55677  e8c4c661ff              CALL 0x00471d40
00e5567c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e55681  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e55686  e9b5f7ffff              JMP 0x00e54e40
