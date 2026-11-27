// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesAdsPicture
// function_id: FUNC-0xe6f240
// entry: 0xe6f240  body_end(excl): 0xe70178
// instructions: 688

00e6f240  4c8da42450fbffff        LEA R12,[RSP + -0x4b0]
00e6f248  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6f24c  0f86fa0e0000            JBE 0x00e7014c
00e6f252  55                      PUSH RBP
00e6f253  4889e5                  MOV RBP,RSP
00e6f256  4881ec28050000          SUB RSP,0x528
00e6f25d  4889842438050000        MOV qword ptr [RSP + 0x538],RAX
00e6f265  48899c2440050000        MOV qword ptr [RSP + 0x540],RBX
00e6f26d  48898c2448050000        MOV qword ptr [RSP + 0x548],RCX
00e6f275  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6f27c  4889c8                  MOV RAX,RCX
00e6f27f  90                      NOP
00e6f280  ffd2                    CALL RDX
00e6f282  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e6f287  7508                    JNZ 0x00e6f291
00e6f289  31c9                    XOR ECX,ECX
00e6f28b  31db                    XOR EBX,EBX
00e6f28d  31c0                    XOR EAX,EAX
00e6f28f  eb42                    JMP 0x00e6f2d3
00e6f291  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e6f299  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6f2a0  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e6f2a8  ffd2                    CALL RDX
00e6f2aa  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6f2ae  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e6f2b2  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e6f2ba  488d05df671300          LEA RAX,[0xfa5aa0]
00e6f2c1  e8ba0b5aff              CALL 0x0040fe80
00e6f2c6  488b9c24d0010000        MOV RBX,qword ptr [RSP + 0x1d0]
00e6f2ce  e84d2861ff              CALL 0x00481b20
00e6f2d3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e6f2db  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e6f2e3  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e6f2eb  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00e6f2f3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6f2fa  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e6f302  ffd6                    CALL RSI
00e6f304  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e6f30c  488d05cdb41900          LEA RAX,[0x100a7e0]
00e6f313  e868305aff              CALL 0x00412380
00e6f318  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6f320  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6f324  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e6f32c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6f330  833da9a2420100          CMP dword ptr [0x022995e0],0x0
00e6f337  750a                    JNZ 0x00e6f343
00e6f339  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e6f341  eb10                    JMP 0x00e6f353
00e6f343  e8584960ff              CALL 0x00473ca0
00e6f348  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e6f350  498933                  MOV qword ptr [R11],RSI
00e6f353  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e6f35b  488930                  MOV qword ptr [RAX],RSI
00e6f35e  488d1d3b77c800          LEA RBX,[0x1af6aa0]
00e6f365  4889c1                  MOV RCX,RAX
00e6f368  488d05316c1300          LEA RAX,[0xfa5fa0]
00e6f36f  e80c0c5aff              CALL 0x0040ff80
00e6f374  4885c0                  TEST RAX,RAX
00e6f377  7445                    JZ 0x00e6f3be
00e6f379  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00e6f382  488d0d1777c800          LEA RCX,[0x1af6aa0]
00e6f389  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e6f391  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e6f399  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e6f3a1  488d0538ab1900          LEA RAX,[0x1009ee0]
00e6f3a8  488d9c24f0010000        LEA RBX,[RSP + 0x1f0]
00e6f3b0  e80b075aff              CALL 0x0040fac0
00e6f3b5  488d0ddcbfc800          LEA RCX,[0x1afb398]
00e6f3bc  eb43                    JMP 0x00e6f401
00e6f3be  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00e6f3c7  488d0dd276c800          LEA RCX,[0x1af6aa0]
00e6f3ce  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e6f3d6  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e6f3de  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e6f3e6  488d0593d61800          LEA RAX,[0xffca80]
00e6f3ed  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e6f3f5  e8c6065aff              CALL 0x0040fac0
00e6f3fa  488d0dbfbfc800          LEA RCX,[0x1afb3c0]
00e6f401  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e6f409  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6f40d  833dcca1420100          CMP dword ptr [0x022995e0],0x0
00e6f414  7410                    JZ 0x00e6f426
00e6f416  e8a54860ff              CALL 0x00473cc0
00e6f41b  498903                  MOV qword ptr [R11],RAX
00e6f41e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6f422  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6f426  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6f42a  488d056f4b2000          LEA RAX,[0x1073fa0]
00e6f431  e84a2f5aff              CALL 0x00412380
00e6f436  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e6f43e  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e6f446  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6f44d  488d1d4c660a00          LEA RBX,[0xf15aa0]
00e6f454  4889c6                  MOV RSI,RAX
00e6f457  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e6f45f  4889f1                  MOV RCX,RSI
00e6f462  ffd2                    CALL RDX
00e6f464  4885c0                  TEST RAX,RAX
00e6f467  0f841e010000            JZ 0x00e6f58b
00e6f46d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e6f471  4889d8                  MOV RAX,RBX
00e6f474  ffd1                    CALL RCX
00e6f476  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e6f47e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e6f486  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e6f48e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e6f495  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e6f49d  ffd2                    CALL RDX
00e6f49f  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e6f4a7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6f4af  488d056ace0d00          LEA RAX,[0xf4c320]
00e6f4b6  e8c52e5aff              CALL 0x00412380
00e6f4bb  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e6f4c3  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6f4cb  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e6f4d3  e848085aff              CALL 0x0040fd20
00e6f4d8  488d0de1af0c00          LEA RCX,[0xf3a4c0]
00e6f4df  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e6f4e7  48890a                  MOV qword ptr [RDX],RCX
00e6f4ea  833defa0420100          CMP dword ptr [0x022995e0],0x0
00e6f4f1  7410                    JZ 0x00e6f503
00e6f4f3  e8c84760ff              CALL 0x00473cc0
00e6f4f8  498903                  MOV qword ptr [R11],RAX
00e6f4fb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6f4ff  49897308                MOV qword ptr [R11 + 0x8],RSI
00e6f503  48894208                MOV qword ptr [RDX + 0x8],RAX
00e6f507  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e6f50f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e6f517  e804085aff              CALL 0x0040fd20
00e6f51c  488d0d9daf0c00          LEA RCX,[0xf3a4c0]
00e6f523  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e6f52b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6f52f  833daaa0420100          CMP dword ptr [0x022995e0],0x0
00e6f536  7410                    JZ 0x00e6f548
00e6f538  e8834760ff              CALL 0x00473cc0
00e6f53d  498903                  MOV qword ptr [R11],RAX
00e6f540  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6f544  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6f548  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6f54c  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6f554  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6f55c  4889d1                  MOV RCX,RDX
00e6f55f  bf02000000              MOV EDI,0x2
00e6f564  4889fe                  MOV RSI,RDI
00e6f567  e834c9eaff              CALL 0x00d1bea0
00e6f56c  b890010000              MOV EAX,0x190
00e6f571  bbe9030000              MOV EBX,0x3e9
00e6f576  488d0d5fa42a00          LEA RCX,[0x11199dc]
00e6f57d  bf24000000              MOV EDI,0x24
00e6f582  4881c428050000          ADD RSP,0x528
00e6f589  5d                      POP RBP
00e6f58a  c3                      RET
00e6f58b  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e6f593  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6f59a  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e6f5a2  ffd2                    CALL RDX
00e6f5a4  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e6f5ac  488d052db21900          LEA RAX,[0x100a7e0]
00e6f5b3  e8c82d5aff              CALL 0x00412380
00e6f5b8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6f5c0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6f5c4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6f5cc  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6f5d0  833d09a0420100          CMP dword ptr [0x022995e0],0x0
00e6f5d7  750a                    JNZ 0x00e6f5e3
00e6f5d9  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e6f5e1  eb10                    JMP 0x00e6f5f3
00e6f5e3  e8b84660ff              CALL 0x00473ca0
00e6f5e8  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e6f5f0  498913                  MOV qword ptr [R11],RDX
00e6f5f3  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6f5fb  488910                  MOV qword ptr [RAX],RDX
00e6f5fe  488d1d9b74c800          LEA RBX,[0x1af6aa0]
00e6f605  4889c1                  MOV RCX,RAX
00e6f608  488d0591691300          LEA RAX,[0xfa5fa0]
00e6f60f  e86c095aff              CALL 0x0040ff80
00e6f614  4885c0                  TEST RAX,RAX
00e6f617  743c                    JZ 0x00e6f655
00e6f619  488d0d8074c800          LEA RCX,[0x1af6aa0]
00e6f620  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e6f628  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e6f630  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e6f638  488d05a1a81900          LEA RAX,[0x1009ee0]
00e6f63f  488d9c24f0010000        LEA RBX,[RSP + 0x1f0]
00e6f647  e874045aff              CALL 0x0040fac0
00e6f64c  488d0d45bdc800          LEA RCX,[0x1afb398]
00e6f653  eb3a                    JMP 0x00e6f68f
00e6f655  488d0d4474c800          LEA RCX,[0x1af6aa0]
00e6f65c  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e6f664  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e6f66c  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e6f674  488d0505d41800          LEA RAX,[0xffca80]
00e6f67b  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e6f683  e838045aff              CALL 0x0040fac0
00e6f688  488d0d31bdc800          LEA RCX,[0x1afb3c0]
00e6f68f  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e6f697  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6f69b  833d3e9f420100          CMP dword ptr [0x022995e0],0x0
00e6f6a2  7410                    JZ 0x00e6f6b4
00e6f6a4  e8174660ff              CALL 0x00473cc0
00e6f6a9  498903                  MOV qword ptr [R11],RAX
00e6f6ac  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6f6b0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6f6b4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6f6b8  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6f6c0  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6f6c8  e853b4eaff              CALL 0x00d1ab20
00e6f6cd  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e6f6d5  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e6f6dd  440f11bc2410040000      MOVUPS xmmword ptr [RSP + 0x410],XMM15
00e6f6e6  488dbc2418040000        LEA RDI,[RSP + 0x418]
00e6f6ee  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6f6f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6f700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6f705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6f70a  e8734c60ff              CALL 0x00474382
00e6f70f  488b6d00                MOV RBP,qword ptr [RBP]
00e6f713  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e6f71b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6f71f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e6f723  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e6f727  4889c7                  MOV RDI,RAX
00e6f72a  4889f0                  MOV RAX,RSI
00e6f72d  4889de                  MOV RSI,RBX
00e6f730  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e6f738  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e6f740  ffd2                    CALL RDX
00e6f742  488b1424                MOV RDX,qword ptr [RSP]
00e6f746  4889942410040000        MOV qword ptr [RSP + 0x410],RDX
00e6f74e  488dbc2418040000        LEA RDI,[RSP + 0x418]
00e6f756  488d742408              LEA RSI,[RSP + 0x8]
00e6f75b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6f760  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6f765  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6f76a  e8614f60ff              CALL 0x004746d0
00e6f76f  488b6d00                MOV RBP,qword ptr [RBP]
00e6f773  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e6f77b  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e6f783  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e6f78b  488db42418040000        LEA RSI,[RSP + 0x418]
00e6f793  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6f79c  0f1f4000                NOP dword ptr [RAX]
00e6f7a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6f7a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6f7aa  e8214f60ff              CALL 0x004746d0
00e6f7af  488b6d00                MOV RBP,qword ptr [RBP]
00e6f7b3  4885c0                  TEST RAX,RAX
00e6f7b6  0f859d000000            JNZ 0x00e6f859
00e6f7bc  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e6f7c4  48837e4000              CMP qword ptr [RSI + 0x40],0x0
00e6f7c9  751f                    JNZ 0x00e6f7ea
00e6f7cb  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e6f7d3  4c8b8424c0030000        MOV R8,qword ptr [RSP + 0x3c0]
00e6f7db  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e6f7e3  31c0                    XOR EAX,EAX
00e6f7e5  e93f080000              JMP 0x00e70029
00e6f7ea  488d052fcb0d00          LEA RAX,[0xf4c320]
00e6f7f1  e88a2b5aff              CALL 0x00412380
00e6f7f6  488d0dc3ac0c00          LEA RCX,[0xf3a4c0]
00e6f7fd  488908                  MOV qword ptr [RAX],RCX
00e6f800  488d150922c800          LEA RDX,[0x1af1a10]
00e6f807  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6f80b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6f80f  488d0dea22c800          LEA RCX,[0x1af1b00]
00e6f816  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6f81a  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6f822  4889c1                  MOV RCX,RAX
00e6f825  bf02000000              MOV EDI,0x2
00e6f82a  4889fe                  MOV RSI,RDI
00e6f82d  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6f835  e866c6eaff              CALL 0x00d1bea0
00e6f83a  b890010000              MOV EAX,0x190
00e6f83f  bbe9030000              MOV EBX,0x3e9
00e6f844  488d0d98b92900          LEA RCX,[0x110b1e3]
00e6f84b  bf1a000000              MOV EDI,0x1a
00e6f850  4881c428050000          ADD RSP,0x528
00e6f857  5d                      POP RBP
00e6f858  c3                      RET
00e6f859  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00e6f861  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e6f869  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e6f871  488b05382b3f01          MOV RAX,qword ptr [0x022623b0]
00e6f878  f20f1005a81fc900        MOVSD XMM0,qword ptr [0x01b01828]
00e6f880  488b1da91fc900          MOV RBX,qword ptr [0x01b01830]
00e6f887  488b0daa1fc900          MOV RCX,qword ptr [0x01b01838]
00e6f88e  488b3dab1fc900          MOV RDI,qword ptr [0x01b01840]
00e6f895  488b35ac1fc900          MOV RSI,qword ptr [0x01b01848]
00e6f89c  4c8b05ad1fc900          MOV R8,qword ptr [0x01b01850]
00e6f8a3  4c8b0dae1fc900          MOV R9,qword ptr [0x01b01858]
00e6f8aa  4c8b15af1fc900          MOV R10,qword ptr [0x01b01860]
00e6f8b1  e88aa0e8ff              CALL 0x00cf9940
00e6f8b6  488d05632d1d00          LEA RAX,[0x1042620]
00e6f8bd  488d9c2488030000        LEA RBX,[RSP + 0x388]
00e6f8c5  e8f6015aff              CALL 0x0040fac0
00e6f8ca  4889c3                  MOV RBX,RAX
00e6f8cd  488d054c2d1d00          LEA RAX,[0x1042620]
00e6f8d4  e887236bff              CALL 0x00521c60
00e6f8d9  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e6f8e1  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6f8e9  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6f8f1  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6f8f9  e862c0eaff              CALL 0x00d1b960
00e6f8fe  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6f906  488dbc24b0020000        LEA RDI,[RSP + 0x2b0]
00e6f90e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6f912  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6f91b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6f920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6f925  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6f92a  e85c4a60ff              CALL 0x0047438b
00e6f92f  488b6d00                MOV RBP,qword ptr [RBP]
00e6f933  488d1586ab0c00          LEA RDX,[0xf3a4c0]
00e6f93a  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00e6f942  4c8d1d1720c800          LEA R11,[0x1af1960]
00e6f949  4c899c24b8020000        MOV qword ptr [RSP + 0x2b8],R11
00e6f951  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00e6f959  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e6f961  31c0                    XOR EAX,EAX
00e6f963  e8989e5eff              CALL 0x00459800
00e6f968  e8b3035aff              CALL 0x0040fd20
00e6f96d  488d154cab0c00          LEA RDX,[0xf3a4c0]
00e6f974  48899424c0020000        MOV qword ptr [RSP + 0x2c0],RDX
00e6f97c  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00e6f984  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e6f98c  4c8d1ded1fc800          LEA R11,[0x1af1980]
00e6f993  4c899c24d8020000        MOV qword ptr [RSP + 0x2d8],R11
00e6f99b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6f9a3  4d85db                  TEST R11,R11
00e6f9a6  7406                    JZ 0x00e6f9ae
00e6f9a8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6f9ac  eb03                    JMP 0x00e6f9b1
00e6f9ae  4c89d8                  MOV RAX,R11
00e6f9b1  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e6f9b9  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e6f9c1  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e6f9c9  48899424f0020000        MOV qword ptr [RSP + 0x2f0],RDX
00e6f9d1  488d0db81fc800          LEA RCX,[0x1af1990]
00e6f9d8  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e6f9e0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6f9e8  e8b3025aff              CALL 0x0040fca0
00e6f9ed  488d0d4cac0c00          LEA RCX,[0xf3a640]
00e6f9f4  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e6f9fc  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e6fa04  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6fa09  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6fa12  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e6fa1a  bb02000000              MOV EBX,0x2
00e6fa1f  31ff                    XOR EDI,EDI
00e6fa21  488db424b0020000        LEA RSI,[RSP + 0x2b0]
00e6fa29  41b806000000            MOV R8D,0x6
00e6fa2f  4d89c1                  MOV R9,R8
00e6fa32  31c9                    XOR ECX,ECX
00e6fa34  e8875ec6ff              CALL 0x00ad58c0
00e6fa39  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e6fa41  488b06                  MOV RAX,qword ptr [RSI]
00e6fa44  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e6fa4c  488d4608                LEA RAX,[RSI + 0x8]
00e6fa50  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e6fa58  4889c6                  MOV RSI,RAX
00e6fa5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6fa60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6fa65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6fa6a  e86f4c60ff              CALL 0x004746de
00e6fa6f  488b6d00                MOV RBP,qword ptr [RBP]
00e6fa73  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e6fa7c  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e6fa85  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e6fa8e  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e6fa97  488dbc2408010000        LEA RDI,[RSP + 0x108]
00e6fa9f  488d7fd0                LEA RDI,[RDI + -0x30]
00e6faa3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6faa8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6faad  e8de4860ff              CALL 0x00474390
00e6fab2  488b6d00                MOV RBP,qword ptr [RBP]
00e6fab6  488d842400010000        LEA RAX,[RSP + 0x100]
00e6fabe  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e6fac6  e835ab5eff              CALL 0x0045a600
00e6facb  8984242c020000          MOV dword ptr [RSP + 0x22c],EAX
00e6fad2  488d05e7ee1100          LEA RAX,[0xf8e9c0]
00e6fad9  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fae1  31c9                    XOR ECX,ECX
00e6fae3  e8986d5aff              CALL 0x00416880
00e6fae8  c60001                  MOV byte ptr [RAX],0x1
00e6faeb  488d05ceee1100          LEA RAX,[0xf8e9c0]
00e6faf2  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fafa  b9a1000000              MOV ECX,0xa1
00e6faff  90                      NOP
00e6fb00  e87b6d5aff              CALL 0x00416880
00e6fb05  c60001                  MOV byte ptr [RAX],0x1
00e6fb08  488d05b1ee1100          LEA RAX,[0xf8e9c0]
00e6fb0f  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fb17  b938000000              MOV ECX,0x38
00e6fb1c  0f1f4000                NOP dword ptr [RAX]
00e6fb20  e85b6d5aff              CALL 0x00416880
00e6fb25  c60001                  MOV byte ptr [RAX],0x1
00e6fb28  488d0591ee1100          LEA RAX,[0xf8e9c0]
00e6fb2f  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fb37  b964000000              MOV ECX,0x64
00e6fb3c  0f1f4000                NOP dword ptr [RAX]
00e6fb40  e83b6d5aff              CALL 0x00416880
00e6fb45  c60001                  MOV byte ptr [RAX],0x1
00e6fb48  488d0571ee1100          LEA RAX,[0xf8e9c0]
00e6fb4f  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fb57  b9b2000000              MOV ECX,0xb2
00e6fb5c  0f1f4000                NOP dword ptr [RAX]
00e6fb60  e81b6d5aff              CALL 0x00416880
00e6fb65  c60001                  MOV byte ptr [RAX],0x1
00e6fb68  488d0551ee1100          LEA RAX,[0xf8e9c0]
00e6fb6f  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fb77  b9eb000000              MOV ECX,0xeb
00e6fb7c  0f1f4000                NOP dword ptr [RAX]
00e6fb80  e8fb6c5aff              CALL 0x00416880
00e6fb85  c60001                  MOV byte ptr [RAX],0x1
00e6fb88  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e6fb90  4885c0                  TEST RAX,RAX
00e6fb93  741b                    JZ 0x00e6fbb0
00e6fb95  488b08                  MOV RCX,qword ptr [RAX]
00e6fb98  488d0521ee1100          LEA RAX,[0xf8e9c0]
00e6fb9f  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e6fba7  e8346b5aff              CALL 0x004166e0
00e6fbac  84db                    TEST BL,BL
00e6fbae  7408                    JZ 0x00e6fbb8
00e6fbb0  31c0                    XOR EAX,EAX
00e6fbb2  31c9                    XOR ECX,ECX
00e6fbb4  31d2                    XOR EDX,EDX
00e6fbb6  eb11                    JMP 0x00e6fbc9
00e6fbb8  b801000000              MOV EAX,0x1
00e6fbbd  b936000000              MOV ECX,0x36
00e6fbc2  488d1511cd2b00          LEA RDX,[0x112c8da]
00e6fbc9  84c0                    TEST AL,AL
00e6fbcb  0f85dd030000            JNZ 0x00e6ffae
00e6fbd1  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6fbd9  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6fbe1  e85ae2eaff              CALL 0x00d1de40
00e6fbe6  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e6fbee  488d7fd0                LEA RDI,[RDI + -0x30]
00e6fbf2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6fbfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6fc00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6fc05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6fc0a  e86a4760ff              CALL 0x00474379
00e6fc0f  488b6d00                MOV RBP,qword ptr [RBP]
00e6fc13  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e6fc1b  48898c2498040000        MOV qword ptr [RSP + 0x498],RCX
00e6fc23  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6fc2b  48898c24a0040000        MOV qword ptr [RSP + 0x4a0],RCX
00e6fc33  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00e6fc3b  488b11                  MOV RDX,qword ptr [RCX]
00e6fc3e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e6fc42  48899424a8040000        MOV qword ptr [RSP + 0x4a8],RDX
00e6fc4a  48898c24b0040000        MOV qword ptr [RSP + 0x4b0],RCX
00e6fc52  48c78424c804000001000000  MOV qword ptr [RSP + 0x4c8],0x1
00e6fc5e  48c78424d804000000020000  MOV qword ptr [RSP + 0x4d8],0x200
00e6fc6a  48c78424d004000000020000  MOV qword ptr [RSP + 0x4d0],0x200
00e6fc76  4889842400050000        MOV qword ptr [RSP + 0x500],RAX
00e6fc7e  48899c2408050000        MOV qword ptr [RSP + 0x508],RBX
00e6fc86  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e6fc8e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6fc92  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e6fc96  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e6fc9a  4889e7                  MOV RDI,RSP
00e6fc9d  488db42498040000        LEA RSI,[RSP + 0x498]
00e6fca5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6fcaa  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6fcaf  e80e4a60ff              CALL 0x004746c2
00e6fcb4  488b6d00                MOV RBP,qword ptr [RBP]
00e6fcb8  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e6fcc0  4889ca                  MOV RDX,RCX
00e6fcc3  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e6fccb  ffd2                    CALL RDX
00e6fccd  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e6fcd5  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e6fcdd  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e6fce5  4889bc2418020000        MOV qword ptr [RSP + 0x218],RDI
00e6fced  4885f6                  TEST RSI,RSI
00e6fcf0  0f85bf000000            JNZ 0x00e6fdb5
00e6fcf6  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00e6fcfe  6690                    NOP
00e6fd00  4881fa98750000          CMP RDX,0x7598
00e6fd07  747a                    JZ 0x00e6fd83
00e6fd09  4881fa97750000          CMP RDX,0x7597
00e6fd10  743f                    JZ 0x00e6fd51
00e6fd12  4889f8                  MOV RAX,RDI
00e6fd15  e886ff59ff              CALL 0x0040fca0
00e6fd1a  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e6fd22  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6fd29  488d1d7c5f2900          LEA RBX,[0x1105cac]
00e6fd30  488d3d09a90c00          LEA RDI,[0xf3a640]
00e6fd37  4889c6                  MOV RSI,RAX
00e6fd3a  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e6fd42  4889ca                  MOV RDX,RCX
00e6fd45  b916000000              MOV ECX,0x16
00e6fd4a  ffd2                    CALL RDX
00e6fd4c  e948020000              JMP 0x00e6ff99
00e6fd51  488b1d40263f01          MOV RBX,qword ptr [0x02262398]
00e6fd58  488d0561f51100          LEA RAX,[0xf8f2c0]
00e6fd5f  b9ee030000              MOV ECX,0x3ee
00e6fd64  e8d7675aff              CALL 0x00416540
00e6fd69  488b08                  MOV RCX,qword ptr [RAX]
00e6fd6c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6fd70  b891010000              MOV EAX,0x191
00e6fd75  bbee030000              MOV EBX,0x3ee
00e6fd7a  4881c428050000          ADD RSP,0x528
00e6fd81  5d                      POP RBP
00e6fd82  c3                      RET
00e6fd83  488b1d0e263f01          MOV RBX,qword ptr [0x02262398]
00e6fd8a  488d052ff51100          LEA RAX,[0xf8f2c0]
00e6fd91  b9ec030000              MOV ECX,0x3ec
00e6fd96  e8a5675aff              CALL 0x00416540
00e6fd9b  488b08                  MOV RCX,qword ptr [RAX]
00e6fd9e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6fda2  b891010000              MOV EAX,0x191
00e6fda7  bbec030000              MOV EBX,0x3ec
00e6fdac  4881c428050000          ADD RSP,0x528
00e6fdb3  5d                      POP RBP
00e6fdb4  c3                      RET
00e6fdb5  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e6fdbd  4c89842490010000        MOV qword ptr [RSP + 0x190],R8
00e6fdc5  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e6fdcd  488b05dc253f01          MOV RAX,qword ptr [0x022623b0]
00e6fdd4  f20f10050c1bc900        MOVSD XMM0,qword ptr [0x01b018e8]
00e6fddc  488b1d0d1bc900          MOV RBX,qword ptr [0x01b018f0]
00e6fde3  488b0d0e1bc900          MOV RCX,qword ptr [0x01b018f8]
00e6fdea  488b3d0f1bc900          MOV RDI,qword ptr [0x01b01900]
00e6fdf1  488b35101bc900          MOV RSI,qword ptr [0x01b01908]
00e6fdf8  4c8b05111bc900          MOV R8,qword ptr [0x01b01910]
00e6fdff  4c8b0d121bc900          MOV R9,qword ptr [0x01b01918]
00e6fe06  4c8b15131bc900          MOV R10,qword ptr [0x01b01920]
00e6fe0d  e82e9be8ff              CALL 0x00cf9940
00e6fe12  488d0547f91900          LEA RAX,[0x100f760]
00e6fe19  488d9c2400020000        LEA RBX,[RSP + 0x200]
00e6fe21  e89afc59ff              CALL 0x0040fac0
00e6fe26  4889c3                  MOV RBX,RAX
00e6fe29  488d0530f91900          LEA RAX,[0x100f760]
00e6fe30  e82b1e6bff              CALL 0x00521c60
00e6fe35  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6fe3d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e6fe45  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6fe4d  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6fe55  e806bbeaff              CALL 0x00d1b960
00e6fe5a  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6fe62  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e6fe6a  488d7fe0                LEA RDI,[RDI + -0x20]
00e6fe6e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6fe77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6fe80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6fe85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6fe8a  e8fc4460ff              CALL 0x0047438b
00e6fe8f  488b6d00                MOV RBP,qword ptr [RBP]
00e6fe93  488d1526a60c00          LEA RDX,[0xf3a4c0]
00e6fe9a  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00e6fea2  4c8d1d671cc800          LEA R11,[0x1af1b10]
00e6fea9  4c899c2458020000        MOV qword ptr [RSP + 0x258],R11
00e6feb1  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e6feb9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6fec1  31c0                    XOR EAX,EAX
00e6fec3  e838995eff              CALL 0x00459800
00e6fec8  e853fe59ff              CALL 0x0040fd20
00e6fecd  488d15eca50c00          LEA RDX,[0xf3a4c0]
00e6fed4  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e6fedc  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e6fee4  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e6feec  4c8d1d8d1ac800          LEA R11,[0x1af1980]
00e6fef3  4c899c2478020000        MOV qword ptr [RSP + 0x278],R11
00e6fefb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6ff03  4d85db                  TEST R11,R11
00e6ff06  7406                    JZ 0x00e6ff0e
00e6ff08  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6ff0c  eb03                    JMP 0x00e6ff11
00e6ff0e  4c89de                  MOV RSI,R11
00e6ff11  4889b42480020000        MOV qword ptr [RSP + 0x280],RSI
00e6ff19  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e6ff21  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e6ff29  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e6ff31  488d0d581ac800          LEA RCX,[0x1af1990]
00e6ff38  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00e6ff40  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6ff48  e853fd59ff              CALL 0x0040fca0
00e6ff4d  488d0deca60c00          LEA RCX,[0xf3a640]
00e6ff54  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e6ff5c  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00e6ff64  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6ff69  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6ff72  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e6ff7a  bb02000000              MOV EBX,0x2
00e6ff7f  31c9                    XOR ECX,ECX
00e6ff81  31ff                    XOR EDI,EDI
00e6ff83  488db42450020000        LEA RSI,[RSP + 0x250]
00e6ff8b  41b806000000            MOV R8D,0x6
00e6ff91  4d89c1                  MOV R9,R8
00e6ff94  e82759c6ff              CALL 0x00ad58c0
00e6ff99  b8c8000000              MOV EAX,0xc8
00e6ff9e  31db                    XOR EBX,EBX
00e6ffa0  31c9                    XOR ECX,ECX
00e6ffa2  4889df                  MOV RDI,RBX
00e6ffa5  4881c428050000          ADD RSP,0x528
00e6ffac  5d                      POP RBP
00e6ffad  c3                      RET
00e6ffae  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e6ffb6  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e6ffbe  488d057bc80d00          LEA RAX,[0xf4c840]
00e6ffc5  e8b6235aff              CALL 0x00412380
00e6ffca  488d0defa40c00          LEA RCX,[0xf3a4c0]
00e6ffd1  488908                  MOV qword ptr [RAX],RCX
00e6ffd4  488d0dd51ac800          LEA RCX,[0x1af1ab0]
00e6ffdb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6ffdf  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e6ffe7  4889c1                  MOV RCX,RAX
00e6ffea  bf01000000              MOV EDI,0x1
00e6ffef  4889fe                  MOV RSI,RDI
00e6fff2  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6fffa  e8a1beeaff              CALL 0x00d1bea0
00e6ffff  b890010000              MOV EAX,0x190
00e70004  bbe9030000              MOV EBX,0x3e9
00e70009  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e70011  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e70019  4881c428050000          ADD RSP,0x528
00e70020  5d                      POP RBP
00e70021  c3                      RET
00e70022  4883c220                ADD RDX,0x20
00e70026  48ffc0                  INC RAX
00e70029  4c39c0                  CMP RAX,R8
00e7002c  7d66                    JGE 0x00e70094
00e7002e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e70032  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e70036  75ea                    JNZ 0x00e70022
00e70038  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e70040  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00e70048  488b1a                  MOV RBX,qword ptr [RDX]
00e7004b  488b06                  MOV RAX,qword ptr [RSI]
00e7004e  e82d7759ff              CALL 0x00407780
00e70053  84c0                    TEST AL,AL
00e70055  7522                    JNZ 0x00e70079
00e70057  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e7005f  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e70067  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e7006f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e70077  eba9                    JMP 0x00e70022
00e70079  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e70081  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e70089  4839d1                  CMP RCX,RDX
00e7008c  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e70094  0f8c9ff9ffff            JL 0x00e6fa39
00e7009a  488d057fc20d00          LEA RAX,[0xf4c320]
00e700a1  e8da225aff              CALL 0x00412380
00e700a6  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e700ae  488d0d0ba40c00          LEA RCX,[0xf3a4c0]
00e700b5  488908                  MOV qword ptr [RAX],RCX
00e700b8  488d157119c800          LEA RDX,[0x1af1a30]
00e700bf  48895008                MOV qword ptr [RAX + 0x8],RDX
00e700c3  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e700cb  488b1a                  MOV RBX,qword ptr [RDX]
00e700ce  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e700d2  4889d8                  MOV RAX,RBX
00e700d5  4889d3                  MOV RBX,RDX
00e700d8  e843fc59ff              CALL 0x0040fd20
00e700dd  488d0ddca30c00          LEA RCX,[0xf3a4c0]
00e700e4  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e700ec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e700f0  833de994420100          CMP dword ptr [0x022995e0],0x0
00e700f7  7410                    JZ 0x00e70109
00e700f9  e8c23b60ff              CALL 0x00473cc0
00e700fe  498903                  MOV qword ptr [R11],RAX
00e70101  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e70105  4d894308                MOV qword ptr [R11 + 0x8],R8
00e70109  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7010d  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e70115  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00e7011d  4889d1                  MOV RCX,RDX
00e70120  bf02000000              MOV EDI,0x2
00e70125  4889fe                  MOV RSI,RDI
00e70128  e873bdeaff              CALL 0x00d1bea0
00e7012d  b890010000              MOV EAX,0x190
00e70132  bbe9030000              MOV EBX,0x3e9
00e70137  488d0d87382a00          LEA RCX,[0x11139c5]
00e7013e  bf20000000              MOV EDI,0x20
00e70143  4881c428050000          ADD RSP,0x528
00e7014a  5d                      POP RBP
00e7014b  c3                      RET
00e7014c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e70151  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e70156  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7015b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e70160  e87b1c60ff              CALL 0x00471de0
00e70165  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7016a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7016f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e70174  e9c7f0ffff              JMP 0x00e6f240
