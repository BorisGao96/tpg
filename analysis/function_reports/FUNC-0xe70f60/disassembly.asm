// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesInPaint
// function_id: FUNC-0xe70f60
// entry: 0xe70f60  body_end(excl): 0xe71e58
// instructions: 673

00e70f60  4c8da42400fbffff        LEA R12,[RSP + -0x500]
00e70f68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e70f6c  0f86ba0e0000            JBE 0x00e71e2c
00e70f72  55                      PUSH RBP
00e70f73  4889e5                  MOV RBP,RSP
00e70f76  4881ec78050000          SUB RSP,0x578
00e70f7d  4889842488050000        MOV qword ptr [RSP + 0x588],RAX
00e70f85  48899c2490050000        MOV qword ptr [RSP + 0x590],RBX
00e70f8d  48898c2498050000        MOV qword ptr [RSP + 0x598],RCX
00e70f95  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e70f9c  4889c8                  MOV RAX,RCX
00e70f9f  90                      NOP
00e70fa0  ffd2                    CALL RDX
00e70fa2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e70fa7  7508                    JNZ 0x00e70fb1
00e70fa9  31c9                    XOR ECX,ECX
00e70fab  31db                    XOR EBX,EBX
00e70fad  31c0                    XOR EAX,EAX
00e70faf  eb42                    JMP 0x00e70ff3
00e70fb1  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e70fb9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e70fc0  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e70fc8  ffd2                    CALL RDX
00e70fca  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e70fce  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e70fd2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e70fda  488d05bf4a1300          LEA RAX,[0xfa5aa0]
00e70fe1  e89aee59ff              CALL 0x0040fe80
00e70fe6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e70fee  e82d0b61ff              CALL 0x00481b20
00e70ff3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e70ffb  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e71003  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7100b  488b942490050000        MOV RDX,qword ptr [RSP + 0x590]
00e71013  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7101a  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e71022  ffd6                    CALL RSI
00e71024  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e7102c  488d05ad971900          LEA RAX,[0x100a7e0]
00e71033  e848135aff              CALL 0x00412380
00e71038  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e71040  48894808                MOV qword ptr [RAX + 0x8],RCX
00e71044  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e7104c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e71050  833d8985420100          CMP dword ptr [0x022995e0],0x0
00e71057  750a                    JNZ 0x00e71063
00e71059  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e71061  eb10                    JMP 0x00e71073
00e71063  e8382c60ff              CALL 0x00473ca0
00e71068  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e71070  498933                  MOV qword ptr [R11],RSI
00e71073  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7107b  488930                  MOV qword ptr [RAX],RSI
00e7107e  488d1d1b5ac800          LEA RBX,[0x1af6aa0]
00e71085  4889c1                  MOV RCX,RAX
00e71088  488d05114f1300          LEA RAX,[0xfa5fa0]
00e7108f  e8ecee59ff              CALL 0x0040ff80
00e71094  4885c0                  TEST RAX,RAX
00e71097  7445                    JZ 0x00e710de
00e71099  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e710a2  488d0df759c800          LEA RCX,[0x1af6aa0]
00e710a9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e710b1  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e710b9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e710c1  488d05188e1900          LEA RAX,[0x1009ee0]
00e710c8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e710d0  e8ebe959ff              CALL 0x0040fac0
00e710d5  488d0dbca2c800          LEA RCX,[0x1afb398]
00e710dc  eb43                    JMP 0x00e71121
00e710de  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e710e7  488d0db259c800          LEA RCX,[0x1af6aa0]
00e710ee  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e710f6  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e710fe  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e71106  488d0573b91800          LEA RAX,[0xffca80]
00e7110d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e71115  e8a6e959ff              CALL 0x0040fac0
00e7111a  488d0d9fa2c800          LEA RCX,[0x1afb3c0]
00e71121  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e71129  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7112d  833dac84420100          CMP dword ptr [0x022995e0],0x0
00e71134  7410                    JZ 0x00e71146
00e71136  e8852b60ff              CALL 0x00473cc0
00e7113b  498903                  MOV qword ptr [R11],RAX
00e7113e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e71142  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e71146  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7114a  488d056f7f2100          LEA RAX,[0x10890c0]
00e71151  e82a125aff              CALL 0x00412380
00e71156  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e7115e  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e71166  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7116d  488d1d6c4b0a00          LEA RBX,[0xf15ce0]
00e71174  4889c6                  MOV RSI,RAX
00e71177  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e7117f  4889f1                  MOV RCX,RSI
00e71182  ffd2                    CALL RDX
00e71184  4885c0                  TEST RAX,RAX
00e71187  0f841e010000            JZ 0x00e712ab
00e7118d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e71191  4889d8                  MOV RAX,RBX
00e71194  ffd1                    CALL RCX
00e71196  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e7119e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e711a6  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e711ae  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e711b5  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e711bd  ffd2                    CALL RDX
00e711bf  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e711c7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e711cf  488d054ab10d00          LEA RAX,[0xf4c320]
00e711d6  e8a5115aff              CALL 0x00412380
00e711db  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e711e3  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e711eb  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e711f3  e828eb59ff              CALL 0x0040fd20
00e711f8  488d0dc1920c00          LEA RCX,[0xf3a4c0]
00e711ff  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e71207  48890a                  MOV qword ptr [RDX],RCX
00e7120a  833dcf83420100          CMP dword ptr [0x022995e0],0x0
00e71211  7410                    JZ 0x00e71223
00e71213  e8a82a60ff              CALL 0x00473cc0
00e71218  498903                  MOV qword ptr [R11],RAX
00e7121b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7121f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e71223  48894208                MOV qword ptr [RDX + 0x8],RAX
00e71227  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e7122f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e71237  e8e4ea59ff              CALL 0x0040fd20
00e7123c  488d0d7d920c00          LEA RCX,[0xf3a4c0]
00e71243  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e7124b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7124f  833d8a83420100          CMP dword ptr [0x022995e0],0x0
00e71256  7410                    JZ 0x00e71268
00e71258  e8632a60ff              CALL 0x00473cc0
00e7125d  498903                  MOV qword ptr [R11],RAX
00e71260  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e71264  4d894308                MOV qword ptr [R11 + 0x8],R8
00e71268  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7126c  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e71274  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e7127c  4889d1                  MOV RCX,RDX
00e7127f  bf02000000              MOV EDI,0x2
00e71284  4889fe                  MOV RSI,RDI
00e71287  e814aceaff              CALL 0x00d1bea0
00e7128c  b890010000              MOV EAX,0x190
00e71291  bbe9030000              MOV EBX,0x3e9
00e71296  488d0d3f872a00          LEA RCX,[0x11199dc]
00e7129d  bf24000000              MOV EDI,0x24
00e712a2  4881c478050000          ADD RSP,0x578
00e712a9  5d                      POP RBP
00e712aa  c3                      RET
00e712ab  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e712b3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e712ba  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e712c2  ffd2                    CALL RDX
00e712c4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e712cc  488d050d951900          LEA RAX,[0x100a7e0]
00e712d3  e8a8105aff              CALL 0x00412380
00e712d8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e712e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e712e4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e712ec  48894810                MOV qword ptr [RAX + 0x10],RCX
00e712f0  833de982420100          CMP dword ptr [0x022995e0],0x0
00e712f7  750a                    JNZ 0x00e71303
00e712f9  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e71301  eb10                    JMP 0x00e71313
00e71303  e8982960ff              CALL 0x00473ca0
00e71308  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e71310  498913                  MOV qword ptr [R11],RDX
00e71313  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7131b  488910                  MOV qword ptr [RAX],RDX
00e7131e  488d1d7b57c800          LEA RBX,[0x1af6aa0]
00e71325  4889c1                  MOV RCX,RAX
00e71328  488d05714c1300          LEA RAX,[0xfa5fa0]
00e7132f  e84cec59ff              CALL 0x0040ff80
00e71334  4885c0                  TEST RAX,RAX
00e71337  743c                    JZ 0x00e71375
00e71339  488d0d6057c800          LEA RCX,[0x1af6aa0]
00e71340  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e71348  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e71350  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e71358  488d05818b1900          LEA RAX,[0x1009ee0]
00e7135f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e71367  e854e759ff              CALL 0x0040fac0
00e7136c  488d0d25a0c800          LEA RCX,[0x1afb398]
00e71373  eb3a                    JMP 0x00e713af
00e71375  488d0d2457c800          LEA RCX,[0x1af6aa0]
00e7137c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e71384  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e7138c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e71394  488d05e5b61800          LEA RAX,[0xffca80]
00e7139b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e713a3  e818e759ff              CALL 0x0040fac0
00e713a8  488d0d11a0c800          LEA RCX,[0x1afb3c0]
00e713af  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e713b7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e713bb  833d1e82420100          CMP dword ptr [0x022995e0],0x0
00e713c2  7410                    JZ 0x00e713d4
00e713c4  e8f72860ff              CALL 0x00473cc0
00e713c9  498903                  MOV qword ptr [R11],RAX
00e713cc  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e713d0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e713d4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e713d8  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e713e0  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e713e8  e83397eaff              CALL 0x00d1ab20
00e713ed  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e713f5  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e713fd  440f11bc24c8030000      MOVUPS xmmword ptr [RSP + 0x3c8],XMM15
00e71406  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00e7140e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e71417  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e71420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e71425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7142a  e8532f60ff              CALL 0x00474382
00e7142f  488b6d00                MOV RBP,qword ptr [RBP]
00e71433  488b8c2488050000        MOV RCX,qword ptr [RSP + 0x588]
00e7143b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7143f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e71443  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e71447  4889c7                  MOV RDI,RAX
00e7144a  4889f0                  MOV RAX,RSI
00e7144d  4889de                  MOV RSI,RBX
00e71450  488b9c2490050000        MOV RBX,qword ptr [RSP + 0x590]
00e71458  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e71460  ffd2                    CALL RDX
00e71462  488b1424                MOV RDX,qword ptr [RSP]
00e71466  48899424c8030000        MOV qword ptr [RSP + 0x3c8],RDX
00e7146e  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00e71476  488d742408              LEA RSI,[RSP + 0x8]
00e7147b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e71480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e71485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7148a  e8413260ff              CALL 0x004746d0
00e7148f  488b6d00                MOV RBP,qword ptr [RBP]
00e71493  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e7149b  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e714a3  488dbc2448030000        LEA RDI,[RSP + 0x348]
00e714ab  488db424d0030000        LEA RSI,[RSP + 0x3d0]
00e714b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e714bc  0f1f4000                NOP dword ptr [RAX]
00e714c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e714c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e714ca  e8013260ff              CALL 0x004746d0
00e714cf  488b6d00                MOV RBP,qword ptr [RBP]
00e714d3  4885c0                  TEST RAX,RAX
00e714d6  0f859d000000            JNZ 0x00e71579
00e714dc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e714e4  48837e3800              CMP qword ptr [RSI + 0x38],0x0
00e714e9  751f                    JNZ 0x00e7150a
00e714eb  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e714f3  4c8b842478030000        MOV R8,qword ptr [RSP + 0x378]
00e714fb  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e71503  31c0                    XOR EAX,EAX
00e71505  e9ff070000              JMP 0x00e71d09
00e7150a  488d050fae0d00          LEA RAX,[0xf4c320]
00e71511  e86a0e5aff              CALL 0x00412380
00e71516  488d0da38f0c00          LEA RCX,[0xf3a4c0]
00e7151d  488908                  MOV qword ptr [RAX],RCX
00e71520  488d15e904c800          LEA RDX,[0x1af1a10]
00e71527  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7152b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7152f  488d0dca05c800          LEA RCX,[0x1af1b00]
00e71536  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7153a  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e71542  4889c1                  MOV RCX,RAX
00e71545  bf02000000              MOV EDI,0x2
00e7154a  4889fe                  MOV RSI,RDI
00e7154d  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e71555  e846a9eaff              CALL 0x00d1bea0
00e7155a  b890010000              MOV EAX,0x190
00e7155f  bbe9030000              MOV EBX,0x3e9
00e71564  488d0d789c2900          LEA RCX,[0x110b1e3]
00e7156b  bf1a000000              MOV EDI,0x1a
00e71570  4881c478050000          ADD RSP,0x578
00e71577  5d                      POP RBP
00e71578  c3                      RET
00e71579  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e71581  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e71589  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e71591  488b05180e3f01          MOV RAX,qword ptr [0x022623b0]
00e71598  f20f10058802c900        MOVSD XMM0,qword ptr [0x01b01828]
00e715a0  488b1d8902c900          MOV RBX,qword ptr [0x01b01830]
00e715a7  488b0d8a02c900          MOV RCX,qword ptr [0x01b01838]
00e715ae  488b3d8b02c900          MOV RDI,qword ptr [0x01b01840]
00e715b5  488b358c02c900          MOV RSI,qword ptr [0x01b01848]
00e715bc  4c8b058d02c900          MOV R8,qword ptr [0x01b01850]
00e715c3  4c8b0d8e02c900          MOV R9,qword ptr [0x01b01858]
00e715ca  4c8b158f02c900          MOV R10,qword ptr [0x01b01860]
00e715d1  e86a83e8ff              CALL 0x00cf9940
00e715d6  488d0543101d00          LEA RAX,[0x1042620]
00e715dd  488d9c2440030000        LEA RBX,[RSP + 0x340]
00e715e5  e8d6e459ff              CALL 0x0040fac0
00e715ea  4889c3                  MOV RBX,RAX
00e715ed  488d052c101d00          LEA RAX,[0x1042620]
00e715f4  e867066bff              CALL 0x00521c60
00e715f9  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e71601  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e71609  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e71611  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e71619  e842a3eaff              CALL 0x00d1b960
00e7161e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e71626  488dbc2458020000        LEA RDI,[RSP + 0x258]
00e7162e  488d7fe0                LEA RDI,[RDI + -0x20]
00e71632  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7163b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e71640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e71645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7164a  e83c2d60ff              CALL 0x0047438b
00e7164f  488b6d00                MOV RBP,qword ptr [RBP]
00e71653  488d15668e0c00          LEA RDX,[0xf3a4c0]
00e7165a  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e71662  4c8d1df702c800          LEA R11,[0x1af1960]
00e71669  4c899c2460020000        MOV qword ptr [RSP + 0x260],R11
00e71671  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e71679  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e71681  31c0                    XOR EAX,EAX
00e71683  e878815eff              CALL 0x00459800
00e71688  e893e659ff              CALL 0x0040fd20
00e7168d  488d152c8e0c00          LEA RDX,[0xf3a4c0]
00e71694  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e7169c  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e716a4  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e716ac  4c8d1dcd02c800          LEA R11,[0x1af1980]
00e716b3  4c899c2480020000        MOV qword ptr [RSP + 0x280],R11
00e716bb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e716c3  4d85db                  TEST R11,R11
00e716c6  7406                    JZ 0x00e716ce
00e716c8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e716cc  eb03                    JMP 0x00e716d1
00e716ce  4c89d8                  MOV RAX,R11
00e716d1  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e716d9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e716e1  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e716e9  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e716f1  488d0d9802c800          LEA RCX,[0x1af1990]
00e716f8  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e71700  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e71708  e893e559ff              CALL 0x0040fca0
00e7170d  488d0d2c8f0c00          LEA RCX,[0xf3a640]
00e71714  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e7171c  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e71724  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e71729  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e71732  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e7173a  bb02000000              MOV EBX,0x2
00e7173f  31ff                    XOR EDI,EDI
00e71741  488db42458020000        LEA RSI,[RSP + 0x258]
00e71749  41b806000000            MOV R8D,0x6
00e7174f  4d89c1                  MOV R9,R8
00e71752  31c9                    XOR ECX,ECX
00e71754  e86741c6ff              CALL 0x00ad58c0
00e71759  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e71761  488b0e                  MOV RCX,qword ptr [RSI]
00e71764  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e7176c  488d4e08                LEA RCX,[RSI + 0x8]
00e71770  488dbc24c0020000        LEA RDI,[RSP + 0x2c0]
00e71778  4889f0                  MOV RAX,RSI
00e7177b  4889ce                  MOV RSI,RCX
00e7177e  6690                    NOP
00e71780  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e71785  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7178a  e8412f60ff              CALL 0x004746d0
00e7178f  488b6d00                MOV RBP,qword ptr [RBP]
00e71793  4883bc240003000000      CMP qword ptr [RSP + 0x300],0x0
00e7179c  0f1f4000                NOP dword ptr [RAX]
00e717a0  0f84de000000            JZ 0x00e71884
00e717a6  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e717af  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e717b8  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e717c1  440f11bc24e0040000      MOVUPS xmmword ptr [RSP + 0x4e0],XMM15
00e717ca  488dbc24e8040000        LEA RDI,[RSP + 0x4e8]
00e717d2  488d7fd0                LEA RDI,[RDI + -0x30]
00e717d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e717df  90                      NOP
00e717e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e717e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e717ea  e88a2b60ff              CALL 0x00474379
00e717ef  488b6d00                MOV RBP,qword ptr [RBP]
00e717f3  488d8424e0040000        LEA RAX,[RSP + 0x4e0]
00e717fb  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e71803  e8f88d5eff              CALL 0x0045a600
00e71808  898424d4010000          MOV dword ptr [RSP + 0x1d4],EAX
00e7180f  488d058aac1100          LEA RAX,[0xf8c4a0]
00e71816  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e7181e  488d0d7a3e2800          LEA RCX,[0x10f569f]
00e71825  bf08000000              MOV EDI,0x8
00e7182a  e831665aff              CALL 0x00417e60
00e7182f  c60001                  MOV byte ptr [RAX],0x1
00e71832  488d0567ac1100          LEA RAX,[0xf8c4a0]
00e71839  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e71841  488d0d98d62700          LEA RCX,[0x10eeee0]
00e71848  bf05000000              MOV EDI,0x5
00e7184d  e80e665aff              CALL 0x00417e60
00e71852  c60001                  MOV byte ptr [RAX],0x1
00e71855  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e7185d  488b08                  MOV RCX,qword ptr [RAX]
00e71860  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e71864  488d0535ac1100          LEA RAX,[0xf8c4a0]
00e7186b  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e71873  e808625aff              CALL 0x00417a80
00e71878  84db                    TEST BL,BL
00e7187a  7410                    JZ 0x00e7188c
00e7187c  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e71884  31c9                    XOR ECX,ECX
00e71886  31d2                    XOR EDX,EDX
00e71888  31db                    XOR EBX,EBX
00e7188a  eb19                    JMP 0x00e718a5
00e7188c  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e71894  b901000000              MOV ECX,0x1
00e71899  ba12000000              MOV EDX,0x12
00e7189e  488d1db4f12800          LEA RBX,[0x1100a59]
00e718a5  84c9                    TEST CL,CL
00e718a7  0f85e1030000            JNZ 0x00e71c8e
00e718ad  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e718b5  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e718bd  0f1f00                  NOP dword ptr [RAX]
00e718c0  e87bc5eaff              CALL 0x00d1de40
00e718c5  488dbc2450040000        LEA RDI,[RSP + 0x450]
00e718cd  488d7fd0                LEA RDI,[RDI + -0x30]
00e718d1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e718da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e718e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e718e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e718ea  e88a2a60ff              CALL 0x00474379
00e718ef  488b6d00                MOV RBP,qword ptr [RBP]
00e718f3  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e718fb  48898c2450040000        MOV qword ptr [RSP + 0x450],RCX
00e71903  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e7190b  48898c2458040000        MOV qword ptr [RSP + 0x458],RCX
00e71913  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e7191b  488b11                  MOV RDX,qword ptr [RCX]
00e7191e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e71922  4889942460040000        MOV qword ptr [RSP + 0x460],RDX
00e7192a  48898c2468040000        MOV qword ptr [RSP + 0x468],RCX
00e71932  48c784248004000001000000  MOV qword ptr [RSP + 0x480],0x1
00e7193e  48c784249004000000020000  MOV qword ptr [RSP + 0x490],0x200
00e7194a  48c784248804000000020000  MOV qword ptr [RSP + 0x488],0x200
00e71956  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00e7195e  48899c24c0040000        MOV qword ptr [RSP + 0x4c0],RBX
00e71966  488b8c2488050000        MOV RCX,qword ptr [RSP + 0x588]
00e7196e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e71972  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e71976  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7197a  4889e7                  MOV RDI,RSP
00e7197d  488db42450040000        LEA RSI,[RSP + 0x450]
00e71985  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7198a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7198f  e82e2d60ff              CALL 0x004746c2
00e71994  488b6d00                MOV RBP,qword ptr [RBP]
00e71998  488b9c2490050000        MOV RBX,qword ptr [RSP + 0x590]
00e719a0  4889ca                  MOV RDX,RCX
00e719a3  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e719ab  ffd2                    CALL RDX
00e719ad  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e719b5  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e719bd  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e719c5  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e719cd  4885f6                  TEST RSI,RSI
00e719d0  0f85bf000000            JNZ 0x00e71a95
00e719d6  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e719de  6690                    NOP
00e719e0  4881fa98750000          CMP RDX,0x7598
00e719e7  747a                    JZ 0x00e71a63
00e719e9  4881fa97750000          CMP RDX,0x7597
00e719f0  743f                    JZ 0x00e71a31
00e719f2  4889f8                  MOV RAX,RDI
00e719f5  e8a6e259ff              CALL 0x0040fca0
00e719fa  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e71a02  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e71a09  488d1d9c422900          LEA RBX,[0x1105cac]
00e71a10  488d3d298c0c00          LEA RDI,[0xf3a640]
00e71a17  4889c6                  MOV RSI,RAX
00e71a1a  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e71a22  4889ca                  MOV RDX,RCX
00e71a25  b916000000              MOV ECX,0x16
00e71a2a  ffd2                    CALL RDX
00e71a2c  e948020000              JMP 0x00e71c79
00e71a31  488b1d60093f01          MOV RBX,qword ptr [0x02262398]
00e71a38  488d0581d81100          LEA RAX,[0xf8f2c0]
00e71a3f  b9ee030000              MOV ECX,0x3ee
00e71a44  e8f74a5aff              CALL 0x00416540
00e71a49  488b08                  MOV RCX,qword ptr [RAX]
00e71a4c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e71a50  b891010000              MOV EAX,0x191
00e71a55  bbee030000              MOV EBX,0x3ee
00e71a5a  4881c478050000          ADD RSP,0x578
00e71a61  5d                      POP RBP
00e71a62  c3                      RET
00e71a63  488b1d2e093f01          MOV RBX,qword ptr [0x02262398]
00e71a6a  488d054fd81100          LEA RAX,[0xf8f2c0]
00e71a71  b9ec030000              MOV ECX,0x3ec
00e71a76  e8c54a5aff              CALL 0x00416540
00e71a7b  488b08                  MOV RCX,qword ptr [RAX]
00e71a7e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e71a82  b891010000              MOV EAX,0x191
00e71a87  bbec030000              MOV EBX,0x3ec
00e71a8c  4881c478050000          ADD RSP,0x578
00e71a93  5d                      POP RBP
00e71a94  c3                      RET
00e71a95  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e71a9d  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e71aa5  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e71aad  488b05fc083f01          MOV RAX,qword ptr [0x022623b0]
00e71ab4  f20f10052cfec800        MOVSD XMM0,qword ptr [0x01b018e8]
00e71abc  488b1d2dfec800          MOV RBX,qword ptr [0x01b018f0]
00e71ac3  488b0d2efec800          MOV RCX,qword ptr [0x01b018f8]
00e71aca  488b3d2ffec800          MOV RDI,qword ptr [0x01b01900]
00e71ad1  488b3530fec800          MOV RSI,qword ptr [0x01b01908]
00e71ad8  4c8b0531fec800          MOV R8,qword ptr [0x01b01910]
00e71adf  4c8b0d32fec800          MOV R9,qword ptr [0x01b01918]
00e71ae6  4c8b1533fec800          MOV R10,qword ptr [0x01b01920]
00e71aed  e84e7ee8ff              CALL 0x00cf9940
00e71af2  488d0567dc1900          LEA RAX,[0x100f760]
00e71af9  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e71b01  e8badf59ff              CALL 0x0040fac0
00e71b06  4889c3                  MOV RBX,RAX
00e71b09  488d0550dc1900          LEA RAX,[0x100f760]
00e71b10  e84b016bff              CALL 0x00521c60
00e71b15  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e71b1d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e71b25  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e71b2d  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e71b35  e8269eeaff              CALL 0x00d1b960
00e71b3a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e71b42  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00e71b4a  488d7fe0                LEA RDI,[RDI + -0x20]
00e71b4e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e71b57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e71b60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e71b65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e71b6a  e81c2860ff              CALL 0x0047438b
00e71b6f  488b6d00                MOV RBP,qword ptr [RBP]
00e71b73  488d1546890c00          LEA RDX,[0xf3a4c0]
00e71b7a  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e71b82  4c8d1d87ffc700          LEA R11,[0x1af1b10]
00e71b89  4c899c2400020000        MOV qword ptr [RSP + 0x200],R11
00e71b91  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e71b99  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e71ba1  31c0                    XOR EAX,EAX
00e71ba3  e8587c5eff              CALL 0x00459800
00e71ba8  e873e159ff              CALL 0x0040fd20
00e71bad  488d150c890c00          LEA RDX,[0xf3a4c0]
00e71bb4  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e71bbc  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e71bc4  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e71bcc  4c8d1dadfdc700          LEA R11,[0x1af1980]
00e71bd3  4c899c2420020000        MOV qword ptr [RSP + 0x220],R11
00e71bdb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e71be3  4d85db                  TEST R11,R11
00e71be6  7406                    JZ 0x00e71bee
00e71be8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e71bec  eb03                    JMP 0x00e71bf1
00e71bee  4c89de                  MOV RSI,R11
00e71bf1  4889b42428020000        MOV qword ptr [RSP + 0x228],RSI
00e71bf9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e71c01  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e71c09  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e71c11  488d0d78fdc700          LEA RCX,[0x1af1990]
00e71c18  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e71c20  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e71c28  e873e059ff              CALL 0x0040fca0
00e71c2d  488d0d0c8a0c00          LEA RCX,[0xf3a640]
00e71c34  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e71c3c  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e71c44  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e71c49  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e71c52  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e71c5a  bb02000000              MOV EBX,0x2
00e71c5f  31c9                    XOR ECX,ECX
00e71c61  31ff                    XOR EDI,EDI
00e71c63  488db424f8010000        LEA RSI,[RSP + 0x1f8]
00e71c6b  41b806000000            MOV R8D,0x6
00e71c71  4d89c1                  MOV R9,R8
00e71c74  e8473cc6ff              CALL 0x00ad58c0
00e71c79  b8c8000000              MOV EAX,0xc8
00e71c7e  31db                    XOR EBX,EBX
00e71c80  31c9                    XOR ECX,ECX
00e71c82  4889df                  MOV RDI,RBX
00e71c85  4881c478050000          ADD RSP,0x578
00e71c8c  5d                      POP RBP
00e71c8d  c3                      RET
00e71c8e  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e71c96  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e71c9e  488d059bab0d00          LEA RAX,[0xf4c840]
00e71ca5  e8d6065aff              CALL 0x00412380
00e71caa  488d0d0f880c00          LEA RCX,[0xf3a4c0]
00e71cb1  488908                  MOV qword ptr [RAX],RCX
00e71cb4  488d0df5fdc700          LEA RCX,[0x1af1ab0]
00e71cbb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e71cbf  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e71cc7  4889c1                  MOV RCX,RAX
00e71cca  bf01000000              MOV EDI,0x1
00e71ccf  4889fe                  MOV RSI,RDI
00e71cd2  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e71cda  e8c1a1eaff              CALL 0x00d1bea0
00e71cdf  b890010000              MOV EAX,0x190
00e71ce4  bbe9030000              MOV EBX,0x3e9
00e71ce9  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e71cf1  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e71cf9  4881c478050000          ADD RSP,0x578
00e71d00  5d                      POP RBP
00e71d01  c3                      RET
00e71d02  4883c220                ADD RDX,0x20
00e71d06  48ffc0                  INC RAX
00e71d09  4c39c0                  CMP RAX,R8
00e71d0c  7d66                    JGE 0x00e71d74
00e71d0e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e71d12  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e71d16  75ea                    JNZ 0x00e71d02
00e71d18  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e71d20  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e71d28  488b1a                  MOV RBX,qword ptr [RDX]
00e71d2b  488b06                  MOV RAX,qword ptr [RSI]
00e71d2e  e84d5a59ff              CALL 0x00407780
00e71d33  84c0                    TEST AL,AL
00e71d35  7522                    JNZ 0x00e71d59
00e71d37  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e71d3f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e71d47  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e71d4f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e71d57  eba9                    JMP 0x00e71d02
00e71d59  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e71d61  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e71d69  4839d1                  CMP RCX,RDX
00e71d6c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e71d74  0f8cdff9ffff            JL 0x00e71759
00e71d7a  488d059fa50d00          LEA RAX,[0xf4c320]
00e71d81  e8fa055aff              CALL 0x00412380
00e71d86  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e71d8e  488d0d2b870c00          LEA RCX,[0xf3a4c0]
00e71d95  488908                  MOV qword ptr [RAX],RCX
00e71d98  488d1591fcc700          LEA RDX,[0x1af1a30]
00e71d9f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e71da3  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e71dab  488b1a                  MOV RBX,qword ptr [RDX]
00e71dae  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e71db2  4889d8                  MOV RAX,RBX
00e71db5  4889d3                  MOV RBX,RDX
00e71db8  e863df59ff              CALL 0x0040fd20
00e71dbd  488d0dfc860c00          LEA RCX,[0xf3a4c0]
00e71dc4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e71dcc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e71dd0  833d0978420100          CMP dword ptr [0x022995e0],0x0
00e71dd7  7410                    JZ 0x00e71de9
00e71dd9  e8e21e60ff              CALL 0x00473cc0
00e71dde  498903                  MOV qword ptr [R11],RAX
00e71de1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e71de5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e71de9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e71ded  488b842490050000        MOV RAX,qword ptr [RSP + 0x590]
00e71df5  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e71dfd  4889d1                  MOV RCX,RDX
00e71e00  bf02000000              MOV EDI,0x2
00e71e05  4889fe                  MOV RSI,RDI
00e71e08  e893a0eaff              CALL 0x00d1bea0
00e71e0d  b890010000              MOV EAX,0x190
00e71e12  bbe9030000              MOV EBX,0x3e9
00e71e17  488d0da71b2a00          LEA RCX,[0x11139c5]
00e71e1e  bf20000000              MOV EDI,0x20
00e71e23  4881c478050000          ADD RSP,0x578
00e71e2a  5d                      POP RBP
00e71e2b  c3                      RET
00e71e2c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e71e31  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e71e36  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e71e3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e71e40  e89bff5fff              CALL 0x00471de0
00e71e45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e71e4a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e71e4f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e71e54  e907f1ffff              JMP 0x00e70f60
