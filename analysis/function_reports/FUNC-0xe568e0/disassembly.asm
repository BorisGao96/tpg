// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesOcrTable.func1
// function_id: FUNC-0xe568e0
// entry: 0xe568e0  body_end(excl): 0xe5712a
// instructions: 384

00e568e0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e568e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e568ec  0f861b080000            JBE 0x00e5710d
00e568f2  55                      PUSH RBP
00e568f3  4889e5                  MOV RBP,RSP
00e568f6  4881ec68010000          SUB RSP,0x168
00e568fd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e56905  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e5690d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e56914  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e56918  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e56920  4889d8                  MOV RAX,RBX
00e56923  ffd1                    CALL RCX
00e56925  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5692a  7508                    JNZ 0x00e56934
00e5692c  31c9                    XOR ECX,ECX
00e5692e  31db                    XOR EBX,EBX
00e56930  31c0                    XOR EAX,EAX
00e56932  eb42                    JMP 0x00e56976
00e56934  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5693c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e56943  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5694b  ffd2                    CALL RDX
00e5694d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e56951  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e56955  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5695d  488d053cf11400          LEA RAX,[0xfa5aa0]
00e56964  e817955bff              CALL 0x0040fe80
00e56969  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e56971  e8aab162ff              CALL 0x00481b20
00e56976  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e5697b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e56980  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e56988  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e56990  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e56997  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5699f  90                      NOP
00e569a0  ffd6                    CALL RSI
00e569a2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e569aa  488d052f3e1b00          LEA RAX,[0x100a7e0]
00e569b1  e8cab95bff              CALL 0x00412380
00e569b6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e569bb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e569bf  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e569c4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e569c8  833d112c440100          CMP dword ptr [0x022995e0],0x0
00e569cf  750f                    JNZ 0x00e569e0
00e569d1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e569d9  eb15                    JMP 0x00e569f0
00e569e0  e8bbd261ff              CALL 0x00473ca0
00e569e5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e569ed  498933                  MOV qword ptr [R11],RSI
00e569f0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e569f8  488930                  MOV qword ptr [RAX],RSI
00e569fb  488d1d9e00ca00          LEA RBX,[0x1af6aa0]
00e56a02  4889c1                  MOV RCX,RAX
00e56a05  488d0594f51400          LEA RAX,[0xfa5fa0]
00e56a0c  e86f955bff              CALL 0x0040ff80
00e56a11  4885c0                  TEST RAX,RAX
00e56a14  7445                    JZ 0x00e56a5b
00e56a16  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e56a1f  488d0d7a00ca00          LEA RCX,[0x1af6aa0]
00e56a26  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e56a2e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e56a36  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e56a3e  488d059b341b00          LEA RAX,[0x1009ee0]
00e56a45  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e56a4d  e86e905bff              CALL 0x0040fac0
00e56a52  488d0d3f49ca00          LEA RCX,[0x1afb398]
00e56a59  eb43                    JMP 0x00e56a9e
00e56a5b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e56a64  488d0d3500ca00          LEA RCX,[0x1af6aa0]
00e56a6b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e56a73  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e56a7b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e56a83  488d05f65f1a00          LEA RAX,[0xffca80]
00e56a8a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e56a92  e829905bff              CALL 0x0040fac0
00e56a97  488d0d2249ca00          LEA RCX,[0x1afb3c0]
00e56a9e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e56aa6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e56aaa  833d2f2b440100          CMP dword ptr [0x022995e0],0x0
00e56ab1  7410                    JZ 0x00e56ac3
00e56ab3  e808d261ff              CALL 0x00473cc0
00e56ab8  498903                  MOV qword ptr [R11],RAX
00e56abb  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e56abf  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e56ac3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e56ac7  488d0512d72100          LEA RAX,[0x10741e0]
00e56ace  e8adb85bff              CALL 0x00412380
00e56ad3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e56adb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56ae3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e56aea  488d1daff20b00          LEA RBX,[0xf15da0]
00e56af1  4889c6                  MOV RSI,RAX
00e56af4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e56afc  4889f1                  MOV RCX,RSI
00e56aff  90                      NOP
00e56b00  ffd2                    CALL RDX
00e56b02  4885c0                  TEST RAX,RAX
00e56b05  0f84b9020000            JZ 0x00e56dc4
00e56b0b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e56b0f  4889d8                  MOV RAX,RBX
00e56b12  ffd1                    CALL RCX
00e56b14  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e56b1c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e56b24  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56b2c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e56b33  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e56b3b  ffd2                    CALL RDX
00e56b3d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e56b45  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e56b4a  488d05cf570f00          LEA RAX,[0xf4c320]
00e56b51  e82ab85bff              CALL 0x00412380
00e56b56  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e56b5e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e56b66  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e56b6e  e8ad915bff              CALL 0x0040fd20
00e56b73  488d0d46390e00          LEA RCX,[0xf3a4c0]
00e56b7a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e56b82  48890a                  MOV qword ptr [RDX],RCX
00e56b85  833d542a440100          CMP dword ptr [0x022995e0],0x0
00e56b8c  7410                    JZ 0x00e56b9e
00e56b8e  e82dd161ff              CALL 0x00473cc0
00e56b93  498903                  MOV qword ptr [R11],RAX
00e56b96  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e56b9a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e56b9e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e56ba2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e56baa  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e56baf  e86c915bff              CALL 0x0040fd20
00e56bb4  488d0d05390e00          LEA RCX,[0xf3a4c0]
00e56bbb  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e56bc3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e56bc7  833d122a440100          CMP dword ptr [0x022995e0],0x0
00e56bce  7410                    JZ 0x00e56be0
00e56bd0  e8ebd061ff              CALL 0x00473cc0
00e56bd5  498903                  MOV qword ptr [R11],RAX
00e56bd8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e56bdc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e56be0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e56be4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e56bec  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e56bf4  4889d1                  MOV RCX,RDX
00e56bf7  bf02000000              MOV EDI,0x2
00e56bfc  4889fe                  MOV RSI,RDI
00e56bff  90                      NOP
00e56c00  e89b52ecff              CALL 0x00d1bea0
00e56c05  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e56c0d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e56c14  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e56c1c  41ffd0                  CALL R8
00e56c1f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e56c23  4889d8                  MOV RAX,RBX
00e56c26  ffd2                    CALL RDX
00e56c28  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e56c30  90                      NOP
00e56c31  bb0c000000              MOV EBX,0xc
00e56c36  488d05602f2a00          LEA RAX,[0x10f9b9d]
00e56c3d  0f1f00                  NOP dword ptr [RAX]
00e56c40  e8bba68eff              CALL 0x00741300
00e56c45  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e56c4d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e56c55  488d05a46b0f00          LEA RAX,[0xf4d800]
00e56c5c  0f1f4000                NOP dword ptr [RAX]
00e56c60  e81bb75bff              CALL 0x00412380
00e56c65  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e56c6d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e56c75  488d1592b62b00          LEA RDX,[0x111230e]
00e56c7c  488910                  MOV qword ptr [RAX],RDX
00e56c7f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e56c87  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e56c8f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e56c97  488d05c21c1e00          LEA RAX,[0x1038960]
00e56c9e  6690                    NOP
00e56ca0  e8bb115cff              CALL 0x00417e60
00e56ca5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e56cad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e56cb5  833d2429440100          CMP dword ptr [0x022995e0],0x0
00e56cbc  750a                    JNZ 0x00e56cc8
00e56cbe  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e56cc6  eb17                    JMP 0x00e56cdf
00e56cc8  e8f3cf61ff              CALL 0x00473cc0
00e56ccd  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e56cd5  49890b                  MOV qword ptr [R11],RCX
00e56cd8  488b10                  MOV RDX,qword ptr [RAX]
00e56cdb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e56cdf  488908                  MOV qword ptr [RAX],RCX
00e56ce2  b8e9030000              MOV EAX,0x3e9
00e56ce7  bb0a000000              MOV EBX,0xa
00e56cec  e86f6463ff              CALL 0x0048d160
00e56cf1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e56cf9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e56cfe  488b0d93b64001          MOV RCX,qword ptr [0x02262398]
00e56d05  488d05b4851300          LEA RAX,[0xf8f2c0]
00e56d0c  4889cb                  MOV RBX,RCX
00e56d0f  b9e9030000              MOV ECX,0x3e9
00e56d14  e827f85bff              CALL 0x00416540
00e56d19  488b18                  MOV RBX,qword ptr [RAX]
00e56d1c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e56d20  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e56d29  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e56d32  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e56d3a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e56d42  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e56d47  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e56d4f  31c0                    XOR EAX,EAX
00e56d51  488d3dd86ec900          LEA RDI,[0x1aedc30]
00e56d58  be01000000              MOV ESI,0x1
00e56d5d  4c8d05782c2c00          LEA R8,[0x11199dc]
00e56d64  41b924000000            MOV R9D,0x24
00e56d6a  e8b12760ff              CALL 0x00459520
00e56d6f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e56d77  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e56d7f  488d051a081700          LEA RAX,[0xfc75a0]
00e56d86  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e56d8e  e82d8d5bff              CALL 0x0040fac0
00e56d93  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56d9b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e56d9f  bb90010000              MOV EBX,0x190
00e56da4  4889c7                  MOV RDI,RAX
00e56da7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e56daf  4889ca                  MOV RDX,RCX
00e56db2  488d0de7071700          LEA RCX,[0xfc75a0]
00e56db9  ffd2                    CALL RDX
00e56dbb  4881c468010000          ADD RSP,0x168
00e56dc2  5d                      POP RBP
00e56dc3  c3                      RET
00e56dc4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56dcc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e56dd3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e56ddb  ffd2                    CALL RDX
00e56ddd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e56de5  488d05f4391b00          LEA RAX,[0x100a7e0]
00e56dec  e88fb55bff              CALL 0x00412380
00e56df1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e56df6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e56dfa  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e56dff  48894810                MOV qword ptr [RAX + 0x10],RCX
00e56e03  833dd627440100          CMP dword ptr [0x022995e0],0x0
00e56e0a  750a                    JNZ 0x00e56e16
00e56e0c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e56e14  eb10                    JMP 0x00e56e26
00e56e16  e885ce61ff              CALL 0x00473ca0
00e56e1b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e56e23  498913                  MOV qword ptr [R11],RDX
00e56e26  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e56e2e  488910                  MOV qword ptr [RAX],RDX
00e56e31  488d1d68fcc900          LEA RBX,[0x1af6aa0]
00e56e38  4889c1                  MOV RCX,RAX
00e56e3b  488d055ef11400          LEA RAX,[0xfa5fa0]
00e56e42  e839915bff              CALL 0x0040ff80
00e56e47  4885c0                  TEST RAX,RAX
00e56e4a  743c                    JZ 0x00e56e88
00e56e4c  488d0d4dfcc900          LEA RCX,[0x1af6aa0]
00e56e53  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e56e5b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e56e63  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e56e6b  488d056e301b00          LEA RAX,[0x1009ee0]
00e56e72  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e56e7a  e8418c5bff              CALL 0x0040fac0
00e56e7f  488d0d1245ca00          LEA RCX,[0x1afb398]
00e56e86  eb3a                    JMP 0x00e56ec2
00e56e88  488d0d11fcc900          LEA RCX,[0x1af6aa0]
00e56e8f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e56e97  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e56e9f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e56ea7  488d05d25b1a00          LEA RAX,[0xffca80]
00e56eae  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e56eb6  e8058c5bff              CALL 0x0040fac0
00e56ebb  488d0dfe44ca00          LEA RCX,[0x1afb3c0]
00e56ec2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e56eca  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e56ece  833d0b27440100          CMP dword ptr [0x022995e0],0x0
00e56ed5  7410                    JZ 0x00e56ee7
00e56ed7  e8e4cd61ff              CALL 0x00473cc0
00e56edc  498903                  MOV qword ptr [R11],RAX
00e56edf  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e56ee3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e56ee7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e56eeb  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e56ef4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e56efc  488b3a                  MOV RDI,qword ptr [RDX]
00e56eff  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e56f03  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e56f0b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e56f13  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e56f1b  4c8d442460              LEA R8,[RSP + 0x60]
00e56f20  e89b2bffff              CALL 0x00e49ac0
00e56f25  483dc8000000            CMP RAX,0xc8
00e56f2b  0f84d3010000            JZ 0x00e57104
00e56f31  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e56f36  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e56f3e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e56f43  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e56f48  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56f50  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e56f57  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e56f5f  90                      NOP
00e56f60  ffd2                    CALL RDX
00e56f62  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e56f66  4889d8                  MOV RAX,RBX
00e56f69  ffd1                    CALL RCX
00e56f6b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e56f73  90                      NOP
00e56f74  bb0c000000              MOV EBX,0xc
00e56f79  488d051d2c2a00          LEA RAX,[0x10f9b9d]
00e56f80  e87ba38eff              CALL 0x00741300
00e56f85  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e56f8d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e56f95  488d0564680f00          LEA RAX,[0xf4d800]
00e56f9c  0f1f4000                NOP dword ptr [RAX]
00e56fa0  e8dbb35bff              CALL 0x00412380
00e56fa5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e56fad  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e56fb5  488d0d52b32b00          LEA RCX,[0x111230e]
00e56fbc  488908                  MOV qword ptr [RAX],RCX
00e56fbf  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e56fc7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e56fcf  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e56fd7  488d0582191e00          LEA RAX,[0x1038960]
00e56fde  6690                    NOP
00e56fe0  e87b0e5cff              CALL 0x00417e60
00e56fe5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e56fed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e56ff5  833de425440100          CMP dword ptr [0x022995e0],0x0
00e56ffc  750a                    JNZ 0x00e57008
00e56ffe  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e57006  eb17                    JMP 0x00e5701f
00e57008  e8b3cc61ff              CALL 0x00473cc0
00e5700d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e57015  49890b                  MOV qword ptr [R11],RCX
00e57018  488b10                  MOV RDX,qword ptr [RAX]
00e5701b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5701f  488908                  MOV qword ptr [RAX],RCX
00e57022  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e57027  bb0a000000              MOV EBX,0xa
00e5702c  e82f6163ff              CALL 0x0048d160
00e57031  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e57039  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5703e  488b0d53b34001          MOV RCX,qword ptr [0x02262398]
00e57045  488d0574821300          LEA RAX,[0xf8f2c0]
00e5704c  4889cb                  MOV RBX,RCX
00e5704f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e57054  e8e7f45bff              CALL 0x00416540
00e57059  488b18                  MOV RBX,qword ptr [RAX]
00e5705c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e57060  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e57069  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e57072  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5707a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e57082  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e57087  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e5708f  31c0                    XOR EAX,EAX
00e57091  488d3d986bc900          LEA RDI,[0x1aedc30]
00e57098  be01000000              MOV ESI,0x1
00e5709d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e570a5  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e570aa  e8712460ff              CALL 0x00459520
00e570af  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e570b7  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e570bf  488d05da041700          LEA RAX,[0xfc75a0]
00e570c6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e570ce  e8ed895bff              CALL 0x0040fac0
00e570d3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e570db  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e570df  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e570e4  4889c7                  MOV RDI,RAX
00e570e7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e570ef  4889ca                  MOV RDX,RCX
00e570f2  488d0da7041700          LEA RCX,[0xfc75a0]
00e570f9  ffd2                    CALL RDX
00e570fb  4881c468010000          ADD RSP,0x168
00e57102  5d                      POP RBP
00e57103  c3                      RET
00e57104  4881c468010000          ADD RSP,0x168
00e5710b  5d                      POP RBP
00e5710c  c3                      RET
00e5710d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e57112  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e57117  e824ac61ff              CALL 0x00471d40
00e5711c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e57121  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e57126  e9b5f7ffff              JMP 0x00e568e0
