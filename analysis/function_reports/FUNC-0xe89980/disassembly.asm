// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessPrompt
// function_id: FUNC-0xe89980
// entry: 0xe89980  body_end(excl): 0xe8a2b2
// instructions: 429

00e89980  4c8da42458faffff        LEA R12,[RSP + -0x5a8]
00e89988  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8998c  0f86f9080000            JBE 0x00e8a28b
00e89992  55                      PUSH RBP
00e89993  4889e5                  MOV RBP,RSP
00e89996  4881ec20060000          SUB RSP,0x620
00e8999d  48899c2438060000        MOV qword ptr [RSP + 0x638],RBX
00e899a5  48898c2440060000        MOV qword ptr [RSP + 0x640],RCX
00e899ad  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e899b5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e899bc  4889c8                  MOV RAX,RCX
00e899bf  90                      NOP
00e899c0  ffd2                    CALL RDX
00e899c2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e899c7  7508                    JNZ 0x00e899d1
00e899c9  31c9                    XOR ECX,ECX
00e899cb  31db                    XOR EBX,EBX
00e899cd  31c0                    XOR EAX,EAX
00e899cf  eb42                    JMP 0x00e89a13
00e899d1  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e899d9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e899e0  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e899e8  ffd2                    CALL RDX
00e899ea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e899ee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e899f2  48898c2438030000        MOV qword ptr [RSP + 0x338],RCX
00e899fa  488d059fc01100          LEA RAX,[0xfa5aa0]
00e89a01  e87a6458ff              CALL 0x0040fe80
00e89a06  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e89a0e  e80d815fff              CALL 0x00481b20
00e89a13  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e89a1b  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e89a23  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e89a2b  488b942438060000        MOV RDX,qword ptr [RSP + 0x638]
00e89a33  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e89a3a  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e89a42  ffd6                    CALL RSI
00e89a44  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e89a4c  488d058d0d1800          LEA RAX,[0x100a7e0]
00e89a53  e8288958ff              CALL 0x00412380
00e89a58  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e89a60  48894808                MOV qword ptr [RAX + 0x8],RCX
00e89a64  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00e89a6c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e89a70  833d69fb400100          CMP dword ptr [0x022995e0],0x0
00e89a77  750a                    JNZ 0x00e89a83
00e89a79  488bb42410030000        MOV RSI,qword ptr [RSP + 0x310]
00e89a81  eb10                    JMP 0x00e89a93
00e89a83  e818a25eff              CALL 0x00473ca0
00e89a88  488bb42410030000        MOV RSI,qword ptr [RSP + 0x310]
00e89a90  498933                  MOV qword ptr [R11],RSI
00e89a93  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e89a9b  488930                  MOV qword ptr [RAX],RSI
00e89a9e  488d1dfbcfc600          LEA RBX,[0x1af6aa0]
00e89aa5  4889c1                  MOV RCX,RAX
00e89aa8  488d05f1c41100          LEA RAX,[0xfa5fa0]
00e89aaf  e8cc6458ff              CALL 0x0040ff80
00e89ab4  4885c0                  TEST RAX,RAX
00e89ab7  7445                    JZ 0x00e89afe
00e89ab9  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e89ac2  488d0dd7cfc600          LEA RCX,[0x1af6aa0]
00e89ac9  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e89ad1  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e89ad9  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e89ae1  488d05f8031800          LEA RAX,[0x1009ee0]
00e89ae8  488d9c2460030000        LEA RBX,[RSP + 0x360]
00e89af0  e8cb5f58ff              CALL 0x0040fac0
00e89af5  488d0d9c18c700          LEA RCX,[0x1afb398]
00e89afc  eb43                    JMP 0x00e89b41
00e89afe  440f11bc2450030000      MOVUPS xmmword ptr [RSP + 0x350],XMM15
00e89b07  488d0d92cfc600          LEA RCX,[0x1af6aa0]
00e89b0e  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e89b16  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e89b1e  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00e89b26  488d05532f1700          LEA RAX,[0xffca80]
00e89b2d  488d9c2450030000        LEA RBX,[RSP + 0x350]
00e89b35  e8865f58ff              CALL 0x0040fac0
00e89b3a  488d0d7f18c700          LEA RCX,[0x1afb3c0]
00e89b41  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e89b49  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e89b4d  833d8cfa400100          CMP dword ptr [0x022995e0],0x0
00e89b54  7410                    JZ 0x00e89b66
00e89b56  e865a15eff              CALL 0x00473cc0
00e89b5b  498903                  MOV qword ptr [R11],RAX
00e89b5e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e89b62  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e89b66  48894248                MOV qword ptr [RDX + 0x48],RAX
00e89b6a  488d056fbe2300          LEA RAX,[0x10c59e0]
00e89b71  e80a8858ff              CALL 0x00412380
00e89b76  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e89b7e  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e89b86  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e89b8d  488d1dccbb0800          LEA RBX,[0xf15760]
00e89b94  4889c6                  MOV RSI,RAX
00e89b97  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e89b9f  4889f1                  MOV RCX,RSI
00e89ba2  ffd2                    CALL RDX
00e89ba4  4885c0                  TEST RAX,RAX
00e89ba7  0f841e010000            JZ 0x00e89ccb
00e89bad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e89bb1  4889d8                  MOV RAX,RBX
00e89bb4  ffd1                    CALL RCX
00e89bb6  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e89bbe  48899c24f0020000        MOV qword ptr [RSP + 0x2f0],RBX
00e89bc6  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e89bce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e89bd5  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e89bdd  ffd2                    CALL RDX
00e89bdf  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e89be7  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e89bef  488d052a270c00          LEA RAX,[0xf4c320]
00e89bf6  e8858758ff              CALL 0x00412380
00e89bfb  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e89c03  488b9c24f0020000        MOV RBX,qword ptr [RSP + 0x2f0]
00e89c0b  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e89c13  e8086158ff              CALL 0x0040fd20
00e89c18  488d0da1080b00          LEA RCX,[0xf3a4c0]
00e89c1f  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e89c27  48890a                  MOV qword ptr [RDX],RCX
00e89c2a  833daff9400100          CMP dword ptr [0x022995e0],0x0
00e89c31  7410                    JZ 0x00e89c43
00e89c33  e888a05eff              CALL 0x00473cc0
00e89c38  498903                  MOV qword ptr [R11],RAX
00e89c3b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e89c3f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e89c43  48894208                MOV qword ptr [RDX + 0x8],RAX
00e89c47  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e89c4f  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e89c57  e8c46058ff              CALL 0x0040fd20
00e89c5c  488d0d5d080b00          LEA RCX,[0xf3a4c0]
00e89c63  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e89c6b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e89c6f  833d6af9400100          CMP dword ptr [0x022995e0],0x0
00e89c76  7410                    JZ 0x00e89c88
00e89c78  e843a05eff              CALL 0x00473cc0
00e89c7d  498903                  MOV qword ptr [R11],RAX
00e89c80  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e89c84  4d894308                MOV qword ptr [R11 + 0x8],R8
00e89c88  48894218                MOV qword ptr [RDX + 0x18],RAX
00e89c8c  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e89c94  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e89c9c  4889d1                  MOV RCX,RDX
00e89c9f  bf02000000              MOV EDI,0x2
00e89ca4  4889fe                  MOV RSI,RDI
00e89ca7  e8f421e9ff              CALL 0x00d1bea0
00e89cac  b890010000              MOV EAX,0x190
00e89cb1  bbe9030000              MOV EBX,0x3e9
00e89cb6  488d0d1ffd2800          LEA RCX,[0x11199dc]
00e89cbd  bf24000000              MOV EDI,0x24
00e89cc2  4881c420060000          ADD RSP,0x620
00e89cc9  5d                      POP RBP
00e89cca  c3                      RET
00e89ccb  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e89cd3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e89cda  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e89ce2  ffd2                    CALL RDX
00e89ce4  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e89cec  488d05ed0a1800          LEA RAX,[0x100a7e0]
00e89cf3  e8888658ff              CALL 0x00412380
00e89cf8  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e89d00  48894808                MOV qword ptr [RAX + 0x8],RCX
00e89d04  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e89d0c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e89d10  833dc9f8400100          CMP dword ptr [0x022995e0],0x0
00e89d17  750a                    JNZ 0x00e89d23
00e89d19  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e89d21  eb10                    JMP 0x00e89d33
00e89d23  e8789f5eff              CALL 0x00473ca0
00e89d28  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e89d30  498913                  MOV qword ptr [R11],RDX
00e89d33  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e89d3b  488910                  MOV qword ptr [RAX],RDX
00e89d3e  488d1d5bcdc600          LEA RBX,[0x1af6aa0]
00e89d45  4889c1                  MOV RCX,RAX
00e89d48  488d0551c21100          LEA RAX,[0xfa5fa0]
00e89d4f  e82c6258ff              CALL 0x0040ff80
00e89d54  4885c0                  TEST RAX,RAX
00e89d57  743c                    JZ 0x00e89d95
00e89d59  488d0d40cdc600          LEA RCX,[0x1af6aa0]
00e89d60  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e89d68  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e89d70  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e89d78  488d0561011800          LEA RAX,[0x1009ee0]
00e89d7f  488d9c2460030000        LEA RBX,[RSP + 0x360]
00e89d87  e8345d58ff              CALL 0x0040fac0
00e89d8c  488d0d0516c700          LEA RCX,[0x1afb398]
00e89d93  eb3a                    JMP 0x00e89dcf
00e89d95  488d0d04cdc600          LEA RCX,[0x1af6aa0]
00e89d9c  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e89da4  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e89dac  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00e89db4  488d05c52c1700          LEA RAX,[0xffca80]
00e89dbb  488d9c2450030000        LEA RBX,[RSP + 0x350]
00e89dc3  e8f85c58ff              CALL 0x0040fac0
00e89dc8  488d0df115c700          LEA RCX,[0x1afb3c0]
00e89dcf  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e89dd7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e89ddb  833dfef7400100          CMP dword ptr [0x022995e0],0x0
00e89de2  7410                    JZ 0x00e89df4
00e89de4  e8d79e5eff              CALL 0x00473cc0
00e89de9  498903                  MOV qword ptr [R11],RAX
00e89dec  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e89df0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e89df4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e89df8  488d05e1bb2300          LEA RAX,[0x10c59e0]
00e89dff  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e89e07  e8b45c58ff              CALL 0x0040fac0
00e89e0c  4889c3                  MOV RBX,RAX
00e89e0f  488d05cabb2300          LEA RAX,[0x10c59e0]
00e89e16  e8457e69ff              CALL 0x00521c60
00e89e1b  4889d9                  MOV RCX,RBX
00e89e1e  4889c3                  MOV RBX,RAX
00e89e21  31c0                    XOR EAX,EAX
00e89e23  e8d8f95cff              CALL 0x00459800
00e89e28  e8f35e58ff              CALL 0x0040fd20
00e89e2d  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e89e35  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e89e3c  488d1ddc2f2700          LEA RBX,[0x10fce1f]
00e89e43  488d3d76060b00          LEA RDI,[0xf3a4c0]
00e89e4a  4889c6                  MOV RSI,RAX
00e89e4d  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e89e55  b90f000000              MOV ECX,0xf
00e89e5a  ffd2                    CALL RDX
00e89e5c  440f11bc24c8040000      MOVUPS xmmword ptr [RSP + 0x4c8],XMM15
00e89e65  488dbc24d0040000        LEA RDI,[RSP + 0x4d0]
00e89e6d  488d7fd0                LEA RDI,[RDI + -0x30]
00e89e71  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e89e7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e89e80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e89e85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e89e8a  e8a5a45eff              CALL 0x00474334
00e89e8f  488b6d00                MOV RBP,qword ptr [RBP]
00e89e93  488bb42448030000        MOV RSI,qword ptr [RSP + 0x348]
00e89e9b  488b0e                  MOV RCX,qword ptr [RSI]
00e89e9e  48890c24                MOV qword ptr [RSP],RCX
00e89ea2  488d4e08                LEA RCX,[RSI + 0x8]
00e89ea6  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e89eae  488d7c2408              LEA RDI,[RSP + 0x8]
00e89eb3  4889ce                  MOV RSI,RCX
00e89eb6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e89ebf  90                      NOP
00e89ec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e89ec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e89eca  e84ba75eff              CALL 0x0047461a
00e89ecf  488b6d00                MOV RBP,qword ptr [RBP]
00e89ed3  488b9c2438060000        MOV RBX,qword ptr [RSP + 0x638]
00e89edb  31ff                    XOR EDI,EDI
00e89edd  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e89ee5  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e89eed  e8ce030000              CALL 0x00e8a2c0
00e89ef2  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e89efa  48899424c8040000        MOV qword ptr [RSP + 0x4c8],RDX
00e89f02  488dbc24d0040000        LEA RDI,[RSP + 0x4d0]
00e89f0a  488db42460010000        LEA RSI,[RSP + 0x160]
00e89f12  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e89f1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e89f20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e89f25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e89f2a  e8eba65eff              CALL 0x0047461a
00e89f2f  488b6d00                MOV RBP,qword ptr [RBP]
00e89f33  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e89f3b  4889942470030000        MOV qword ptr [RSP + 0x370],RDX
00e89f43  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e89f4b  488db424d0040000        LEA RSI,[RSP + 0x4d0]
00e89f53  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e89f5c  0f1f4000                NOP dword ptr [RAX]
00e89f60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e89f65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e89f6a  e8aba65eff              CALL 0x0047461a
00e89f6f  488b6d00                MOV RBP,qword ptr [RBP]
00e89f73  4885c0                  TEST RAX,RAX
00e89f76  0f8486000000            JZ 0x00e8a002
00e89f7c  0f1f4000                NOP dword ptr [RAX]
00e89f80  4881f990270000          CMP RCX,0x2790
00e89f87  7412                    JZ 0x00e89f9b
00e89f89  4881f980270000          CMP RCX,0x2780
00e89f90  7409                    JZ 0x00e89f9b
00e89f92  4881f981270000          CMP RCX,0x2781
00e89f99  752d                    JNZ 0x00e89fc8
00e89f9b  488b1df6833d01          MOV RBX,qword ptr [0x02262398]
00e89fa2  488d0517531000          LEA RAX,[0xf8f2c0]
00e89fa9  e892c558ff              CALL 0x00416540
00e89fae  488b08                  MOV RCX,qword ptr [RAX]
00e89fb1  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e89fb5  b890010000              MOV EAX,0x190
00e89fba  bbe9030000              MOV EBX,0x3e9
00e89fbf  4881c420060000          ADD RSP,0x620
00e89fc6  5d                      POP RBP
00e89fc7  c3                      RET
00e89fc8  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e89fd0  488b1dc1833d01          MOV RBX,qword ptr [0x02262398]
00e89fd7  488d05e2521000          LEA RAX,[0xf8f2c0]
00e89fde  6690                    NOP
00e89fe0  e85bc558ff              CALL 0x00416540
00e89fe5  488b08                  MOV RCX,qword ptr [RAX]
00e89fe8  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e89fec  b8f4010000              MOV EAX,0x1f4
00e89ff1  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e89ff9  4881c420060000          ADD RSP,0x620
00e8a000  5d                      POP RBP
00e8a001  c3                      RET
00e8a002  833dd7f5400100          CMP dword ptr [0x022995e0],0x0
00e8a009  741c                    JZ 0x00e8a027
00e8a00b  488d05ceb92300          LEA RAX,[0x10c59e0]
00e8a012  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e8a01a  488d8c2470030000        LEA RCX,[RSP + 0x370]
00e8a022  e8f9ea58ff              CALL 0x00418b20
00e8a027  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e8a02f  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e8a037  48890a                  MOV qword ptr [RDX],RCX
00e8a03a  488bbc2418030000        MOV RDI,qword ptr [RSP + 0x318]
00e8a042  488db42478030000        LEA RSI,[RSP + 0x378]
00e8a04a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8a04f  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8a054  e8c1a55eff              CALL 0x0047461a
00e8a059  488b6d00                MOV RBP,qword ptr [RBP]
00e8a05d  488b02                  MOV RAX,qword ptr [RDX]
00e8a060  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e8a064  e8b75c58ff              CALL 0x0040fd20
00e8a069  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e8a071  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8a078  488d1d7e0e2700          LEA RBX,[0x10faefd]
00e8a07f  488d3d3a040b00          LEA RDI,[0xf3a4c0]
00e8a086  4889c6                  MOV RSI,RAX
00e8a089  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e8a091  b90d000000              MOV ECX,0xd
00e8a096  ffd2                    CALL RDX
00e8a098  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e8a0a0  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e8a0a4  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00e8a0a8  488b5120                MOV RDX,qword ptr [RCX + 0x20]
00e8a0ac  4889d1                  MOV RCX,RDX
00e8a0af  e80c5d58ff              CALL 0x0040fdc0
00e8a0b4  4889c3                  MOV RBX,RAX
00e8a0b7  488d05e2e50900          LEA RAX,[0xf286a0]
00e8a0be  6690                    NOP
00e8a0c0  e89b7b69ff              CALL 0x00521c60
00e8a0c5  4889d9                  MOV RCX,RBX
00e8a0c8  4889c3                  MOV RBX,RAX
00e8a0cb  31c0                    XOR EAX,EAX
00e8a0cd  e82ef75cff              CALL 0x00459800
00e8a0d2  e8495c58ff              CALL 0x0040fd20
00e8a0d7  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e8a0df  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8a0e6  488d1df21c2700          LEA RBX,[0x10fbddf]
00e8a0ed  488d3dcc030b00          LEA RDI,[0xf3a4c0]
00e8a0f4  4889c6                  MOV RSI,RAX
00e8a0f7  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e8a0ff  b90e000000              MOV ECX,0xe
00e8a104  ffd2                    CALL RDX
00e8a106  488d05d3b82300          LEA RAX,[0x10c59e0]
00e8a10d  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e8a115  e8a65958ff              CALL 0x0040fac0
00e8a11a  4889c3                  MOV RBX,RAX
00e8a11d  488d05bcb82300          LEA RAX,[0x10c59e0]
00e8a124  e8377b69ff              CALL 0x00521c60
00e8a129  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e8a131  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e8a139  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e8a141  488b942438060000        MOV RDX,qword ptr [RSP + 0x638]
00e8a149  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e8a150  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e8a158  ffd2                    CALL RDX
00e8a15a  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e8a162  488d0577061800          LEA RAX,[0x100a7e0]
00e8a169  e8128258ff              CALL 0x00412380
00e8a16e  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e8a176  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8a17a  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e8a182  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8a186  833d53f4400100          CMP dword ptr [0x022995e0],0x0
00e8a18d  750a                    JNZ 0x00e8a199
00e8a18f  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e8a197  eb10                    JMP 0x00e8a1a9
00e8a199  e8029b5eff              CALL 0x00473ca0
00e8a19e  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e8a1a6  498913                  MOV qword ptr [R11],RDX
00e8a1a9  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e8a1b1  488910                  MOV qword ptr [RAX],RDX
00e8a1b4  488d1de5c8c600          LEA RBX,[0x1af6aa0]
00e8a1bb  4889c1                  MOV RCX,RAX
00e8a1be  488d05dbbd1100          LEA RAX,[0xfa5fa0]
00e8a1c5  e8b65d58ff              CALL 0x0040ff80
00e8a1ca  4885c0                  TEST RAX,RAX
00e8a1cd  743f                    JZ 0x00e8a20e
00e8a1cf  488d0dcac8c600          LEA RCX,[0x1af6aa0]
00e8a1d6  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e8a1de  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e8a1e6  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00e8a1ee  488d05ebfc1700          LEA RAX,[0x1009ee0]
00e8a1f5  488d9c2460030000        LEA RBX,[RSP + 0x360]
00e8a1fd  0f1f00                  NOP dword ptr [RAX]
00e8a200  e8bb5858ff              CALL 0x0040fac0
00e8a205  488d0d8c11c700          LEA RCX,[0x1afb398]
00e8a20c  eb3e                    JMP 0x00e8a24c
00e8a20e  488d0d8bc8c600          LEA RCX,[0x1af6aa0]
00e8a215  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e8a21d  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e8a225  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e8a22d  488d054c281700          LEA RAX,[0xffca80]
00e8a234  488d9c2450030000        LEA RBX,[RSP + 0x350]
00e8a23c  0f1f4000                NOP dword ptr [RAX]
00e8a240  e87b5858ff              CALL 0x0040fac0
00e8a245  488d0d7411c700          LEA RCX,[0x1afb3c0]
00e8a24c  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e8a254  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e8a258  833d81f3400100          CMP dword ptr [0x022995e0],0x0
00e8a25f  90                      NOP
00e8a260  7410                    JZ 0x00e8a272
00e8a262  e8599a5eff              CALL 0x00473cc0
00e8a267  498903                  MOV qword ptr [R11],RAX
00e8a26a  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e8a26e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8a272  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8a276  b8c8000000              MOV EAX,0xc8
00e8a27b  31db                    XOR EBX,EBX
00e8a27d  31c9                    XOR ECX,ECX
00e8a27f  4889df                  MOV RDI,RBX
00e8a282  4881c420060000          ADD RSP,0x620
00e8a289  5d                      POP RBP
00e8a28a  c3                      RET
00e8a28b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e8a290  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8a295  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8a29a  e8417b5eff              CALL 0x00471de0
00e8a29f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8a2a4  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8a2a9  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e8a2ae  e9cdf6ffff              JMP 0x00e89980
