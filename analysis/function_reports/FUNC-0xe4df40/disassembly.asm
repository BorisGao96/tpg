// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesDocument.func1
// function_id: FUNC-0xe4df40
// entry: 0xe4df40  body_end(excl): 0xe4e78a
// instructions: 384

00e4df40  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4df48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4df4c  0f861b080000            JBE 0x00e4e76d
00e4df52  55                      PUSH RBP
00e4df53  4889e5                  MOV RBP,RSP
00e4df56  4881ec68010000          SUB RSP,0x168
00e4df5d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4df65  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4df6d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4df74  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4df78  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4df80  4889d8                  MOV RAX,RBX
00e4df83  ffd1                    CALL RCX
00e4df85  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4df8a  7508                    JNZ 0x00e4df94
00e4df8c  31c9                    XOR ECX,ECX
00e4df8e  31db                    XOR EBX,EBX
00e4df90  31c0                    XOR EAX,EAX
00e4df92  eb42                    JMP 0x00e4dfd6
00e4df94  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4df9c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4dfa3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4dfab  ffd2                    CALL RDX
00e4dfad  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4dfb1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4dfb5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4dfbd  488d05dc7a1500          LEA RAX,[0xfa5aa0]
00e4dfc4  e8b71e5cff              CALL 0x0040fe80
00e4dfc9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4dfd1  e84a3b63ff              CALL 0x00481b20
00e4dfd6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4dfdb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4dfe0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4dfe8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4dff0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4dff7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4dfff  90                      NOP
00e4e000  ffd6                    CALL RSI
00e4e002  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4e00a  488d05cfc71b00          LEA RAX,[0x100a7e0]
00e4e011  e86a435cff              CALL 0x00412380
00e4e016  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4e01b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4e01f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4e024  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4e028  833db1b5440100          CMP dword ptr [0x022995e0],0x0
00e4e02f  750f                    JNZ 0x00e4e040
00e4e031  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4e039  eb15                    JMP 0x00e4e050
00e4e040  e85b5c62ff              CALL 0x00473ca0
00e4e045  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4e04d  498933                  MOV qword ptr [R11],RSI
00e4e050  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4e058  488930                  MOV qword ptr [RAX],RSI
00e4e05b  488d1d3e8aca00          LEA RBX,[0x1af6aa0]
00e4e062  4889c1                  MOV RCX,RAX
00e4e065  488d05347f1500          LEA RAX,[0xfa5fa0]
00e4e06c  e80f1f5cff              CALL 0x0040ff80
00e4e071  4885c0                  TEST RAX,RAX
00e4e074  7445                    JZ 0x00e4e0bb
00e4e076  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4e07f  488d0d1a8aca00          LEA RCX,[0x1af6aa0]
00e4e086  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4e08e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4e096  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4e09e  488d053bbe1b00          LEA RAX,[0x1009ee0]
00e4e0a5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4e0ad  e80e1a5cff              CALL 0x0040fac0
00e4e0b2  488d0ddfd2ca00          LEA RCX,[0x1afb398]
00e4e0b9  eb43                    JMP 0x00e4e0fe
00e4e0bb  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4e0c4  488d0dd589ca00          LEA RCX,[0x1af6aa0]
00e4e0cb  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4e0d3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4e0db  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4e0e3  488d0596e91a00          LEA RAX,[0xffca80]
00e4e0ea  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4e0f2  e8c9195cff              CALL 0x0040fac0
00e4e0f7  488d0dc2d2ca00          LEA RCX,[0x1afb3c0]
00e4e0fe  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4e106  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4e10a  833dcfb4440100          CMP dword ptr [0x022995e0],0x0
00e4e111  7410                    JZ 0x00e4e123
00e4e113  e8a85b62ff              CALL 0x00473cc0
00e4e118  498903                  MOV qword ptr [R11],RAX
00e4e11b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4e11f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4e123  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4e127  488d05b2272400          LEA RAX,[0x10908e0]
00e4e12e  e84d425cff              CALL 0x00412380
00e4e133  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4e13b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e143  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4e14a  488d1d8f7a0c00          LEA RBX,[0xf15be0]
00e4e151  4889c6                  MOV RSI,RAX
00e4e154  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e15c  4889f1                  MOV RCX,RSI
00e4e15f  90                      NOP
00e4e160  ffd2                    CALL RDX
00e4e162  4885c0                  TEST RAX,RAX
00e4e165  0f84b9020000            JZ 0x00e4e424
00e4e16b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4e16f  4889d8                  MOV RAX,RBX
00e4e172  ffd1                    CALL RCX
00e4e174  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4e17c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4e184  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e18c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4e193  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e19b  ffd2                    CALL RDX
00e4e19d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4e1a5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4e1aa  488d056fe10f00          LEA RAX,[0xf4c320]
00e4e1b1  e8ca415cff              CALL 0x00412380
00e4e1b6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4e1be  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4e1c6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4e1ce  e84d1b5cff              CALL 0x0040fd20
00e4e1d3  488d0de6c20e00          LEA RCX,[0xf3a4c0]
00e4e1da  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4e1e2  48890a                  MOV qword ptr [RDX],RCX
00e4e1e5  833df4b3440100          CMP dword ptr [0x022995e0],0x0
00e4e1ec  7410                    JZ 0x00e4e1fe
00e4e1ee  e8cd5a62ff              CALL 0x00473cc0
00e4e1f3  498903                  MOV qword ptr [R11],RAX
00e4e1f6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4e1fa  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4e1fe  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4e202  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4e20a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4e20f  e80c1b5cff              CALL 0x0040fd20
00e4e214  488d0da5c20e00          LEA RCX,[0xf3a4c0]
00e4e21b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4e223  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4e227  833db2b3440100          CMP dword ptr [0x022995e0],0x0
00e4e22e  7410                    JZ 0x00e4e240
00e4e230  e88b5a62ff              CALL 0x00473cc0
00e4e235  498903                  MOV qword ptr [R11],RAX
00e4e238  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4e23c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4e240  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4e244  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4e24c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4e254  4889d1                  MOV RCX,RDX
00e4e257  bf02000000              MOV EDI,0x2
00e4e25c  4889fe                  MOV RSI,RDI
00e4e25f  90                      NOP
00e4e260  e83bdcecff              CALL 0x00d1bea0
00e4e265  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4e26d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4e274  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e27c  41ffd0                  CALL R8
00e4e27f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4e283  4889d8                  MOV RAX,RBX
00e4e286  ffd2                    CALL RDX
00e4e288  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4e290  90                      NOP
00e4e291  bb0c000000              MOV EBX,0xc
00e4e296  488d0500b92a00          LEA RAX,[0x10f9b9d]
00e4e29d  0f1f00                  NOP dword ptr [RAX]
00e4e2a0  e85b308fff              CALL 0x00741300
00e4e2a5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4e2ad  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4e2b5  488d0544f50f00          LEA RAX,[0xf4d800]
00e4e2bc  0f1f4000                NOP dword ptr [RAX]
00e4e2c0  e8bb405cff              CALL 0x00412380
00e4e2c5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4e2cd  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4e2d5  488d1532402c00          LEA RDX,[0x111230e]
00e4e2dc  488910                  MOV qword ptr [RAX],RDX
00e4e2df  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4e2e7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4e2ef  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4e2f7  488d0562a61e00          LEA RAX,[0x1038960]
00e4e2fe  6690                    NOP
00e4e300  e85b9b5cff              CALL 0x00417e60
00e4e305  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4e30d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4e315  833dc4b2440100          CMP dword ptr [0x022995e0],0x0
00e4e31c  750a                    JNZ 0x00e4e328
00e4e31e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4e326  eb17                    JMP 0x00e4e33f
00e4e328  e8935962ff              CALL 0x00473cc0
00e4e32d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4e335  49890b                  MOV qword ptr [R11],RCX
00e4e338  488b10                  MOV RDX,qword ptr [RAX]
00e4e33b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4e33f  488908                  MOV qword ptr [RAX],RCX
00e4e342  b8e9030000              MOV EAX,0x3e9
00e4e347  bb0a000000              MOV EBX,0xa
00e4e34c  e80fee63ff              CALL 0x0048d160
00e4e351  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4e359  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4e35e  488b0d33404101          MOV RCX,qword ptr [0x02262398]
00e4e365  488d05540f1400          LEA RAX,[0xf8f2c0]
00e4e36c  4889cb                  MOV RBX,RCX
00e4e36f  b9e9030000              MOV ECX,0x3e9
00e4e374  e8c7815cff              CALL 0x00416540
00e4e379  488b18                  MOV RBX,qword ptr [RAX]
00e4e37c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4e380  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4e389  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4e392  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4e39a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4e3a2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4e3a7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4e3af  31c0                    XOR EAX,EAX
00e4e3b1  488d3d78f8c900          LEA RDI,[0x1aedc30]
00e4e3b8  be01000000              MOV ESI,0x1
00e4e3bd  4c8d0518b62c00          LEA R8,[0x11199dc]
00e4e3c4  41b924000000            MOV R9D,0x24
00e4e3ca  e851b160ff              CALL 0x00459520
00e4e3cf  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4e3d7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4e3df  488d05ba911700          LEA RAX,[0xfc75a0]
00e4e3e6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4e3ee  e8cd165cff              CALL 0x0040fac0
00e4e3f3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e3fb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4e3ff  bb90010000              MOV EBX,0x190
00e4e404  4889c7                  MOV RDI,RAX
00e4e407  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e40f  4889ca                  MOV RDX,RCX
00e4e412  488d0d87911700          LEA RCX,[0xfc75a0]
00e4e419  ffd2                    CALL RDX
00e4e41b  4881c468010000          ADD RSP,0x168
00e4e422  5d                      POP RBP
00e4e423  c3                      RET
00e4e424  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e42c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4e433  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e43b  ffd2                    CALL RDX
00e4e43d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4e445  488d0594c31b00          LEA RAX,[0x100a7e0]
00e4e44c  e82f3f5cff              CALL 0x00412380
00e4e451  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4e456  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4e45a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4e45f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4e463  833d76b1440100          CMP dword ptr [0x022995e0],0x0
00e4e46a  750a                    JNZ 0x00e4e476
00e4e46c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4e474  eb10                    JMP 0x00e4e486
00e4e476  e8255862ff              CALL 0x00473ca0
00e4e47b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4e483  498913                  MOV qword ptr [R11],RDX
00e4e486  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4e48e  488910                  MOV qword ptr [RAX],RDX
00e4e491  488d1d0886ca00          LEA RBX,[0x1af6aa0]
00e4e498  4889c1                  MOV RCX,RAX
00e4e49b  488d05fe7a1500          LEA RAX,[0xfa5fa0]
00e4e4a2  e8d91a5cff              CALL 0x0040ff80
00e4e4a7  4885c0                  TEST RAX,RAX
00e4e4aa  743c                    JZ 0x00e4e4e8
00e4e4ac  488d0ded85ca00          LEA RCX,[0x1af6aa0]
00e4e4b3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4e4bb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4e4c3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4e4cb  488d050eba1b00          LEA RAX,[0x1009ee0]
00e4e4d2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4e4da  e8e1155cff              CALL 0x0040fac0
00e4e4df  488d0db2ceca00          LEA RCX,[0x1afb398]
00e4e4e6  eb3a                    JMP 0x00e4e522
00e4e4e8  488d0db185ca00          LEA RCX,[0x1af6aa0]
00e4e4ef  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4e4f7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4e4ff  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4e507  488d0572e51a00          LEA RAX,[0xffca80]
00e4e50e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4e516  e8a5155cff              CALL 0x0040fac0
00e4e51b  488d0d9ececa00          LEA RCX,[0x1afb3c0]
00e4e522  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4e52a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4e52e  833dabb0440100          CMP dword ptr [0x022995e0],0x0
00e4e535  7410                    JZ 0x00e4e547
00e4e537  e8845762ff              CALL 0x00473cc0
00e4e53c  498903                  MOV qword ptr [R11],RAX
00e4e53f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4e543  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4e547  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4e54b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4e554  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4e55c  488b3a                  MOV RDI,qword ptr [RDX]
00e4e55f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4e563  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4e56b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4e573  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4e57b  4c8d442460              LEA R8,[RSP + 0x60]
00e4e580  e83bb5ffff              CALL 0x00e49ac0
00e4e585  483dc8000000            CMP RAX,0xc8
00e4e58b  0f84d3010000            JZ 0x00e4e764
00e4e591  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4e596  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4e59e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4e5a3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4e5a8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e5b0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4e5b7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e5bf  90                      NOP
00e4e5c0  ffd2                    CALL RDX
00e4e5c2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4e5c6  4889d8                  MOV RAX,RBX
00e4e5c9  ffd1                    CALL RCX
00e4e5cb  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4e5d3  90                      NOP
00e4e5d4  bb0c000000              MOV EBX,0xc
00e4e5d9  488d05bdb52a00          LEA RAX,[0x10f9b9d]
00e4e5e0  e81b2d8fff              CALL 0x00741300
00e4e5e5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4e5ed  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4e5f5  488d0504f20f00          LEA RAX,[0xf4d800]
00e4e5fc  0f1f4000                NOP dword ptr [RAX]
00e4e600  e87b3d5cff              CALL 0x00412380
00e4e605  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4e60d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4e615  488d0df23c2c00          LEA RCX,[0x111230e]
00e4e61c  488908                  MOV qword ptr [RAX],RCX
00e4e61f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4e627  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4e62f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4e637  488d0522a31e00          LEA RAX,[0x1038960]
00e4e63e  6690                    NOP
00e4e640  e81b985cff              CALL 0x00417e60
00e4e645  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4e64d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4e655  833d84af440100          CMP dword ptr [0x022995e0],0x0
00e4e65c  750a                    JNZ 0x00e4e668
00e4e65e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4e666  eb17                    JMP 0x00e4e67f
00e4e668  e8535662ff              CALL 0x00473cc0
00e4e66d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4e675  49890b                  MOV qword ptr [R11],RCX
00e4e678  488b10                  MOV RDX,qword ptr [RAX]
00e4e67b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4e67f  488908                  MOV qword ptr [RAX],RCX
00e4e682  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4e687  bb0a000000              MOV EBX,0xa
00e4e68c  e8cfea63ff              CALL 0x0048d160
00e4e691  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4e699  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4e69e  488b0df33c4101          MOV RCX,qword ptr [0x02262398]
00e4e6a5  488d05140c1400          LEA RAX,[0xf8f2c0]
00e4e6ac  4889cb                  MOV RBX,RCX
00e4e6af  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4e6b4  e8877e5cff              CALL 0x00416540
00e4e6b9  488b18                  MOV RBX,qword ptr [RAX]
00e4e6bc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4e6c0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4e6c9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4e6d2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4e6da  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4e6e2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4e6e7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4e6ef  31c0                    XOR EAX,EAX
00e4e6f1  488d3d38f5c900          LEA RDI,[0x1aedc30]
00e4e6f8  be01000000              MOV ESI,0x1
00e4e6fd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4e705  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4e70a  e811ae60ff              CALL 0x00459520
00e4e70f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4e717  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4e71f  488d057a8e1700          LEA RAX,[0xfc75a0]
00e4e726  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4e72e  e88d135cff              CALL 0x0040fac0
00e4e733  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e73b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4e73f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4e744  4889c7                  MOV RDI,RAX
00e4e747  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e74f  4889ca                  MOV RDX,RCX
00e4e752  488d0d478e1700          LEA RCX,[0xfc75a0]
00e4e759  ffd2                    CALL RDX
00e4e75b  4881c468010000          ADD RSP,0x168
00e4e762  5d                      POP RBP
00e4e763  c3                      RET
00e4e764  4881c468010000          ADD RSP,0x168
00e4e76b  5d                      POP RBP
00e4e76c  c3                      RET
00e4e76d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4e772  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4e777  e8c43562ff              CALL 0x00471d40
00e4e77c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4e781  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4e786  e9b5f7ffff              JMP 0x00e4df40
