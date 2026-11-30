// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage
// function_id: FUNC-0xd2a540
// entry: 0xd2a540  body_end(excl): 0xd2ab64
// instructions: 306

00d2a540  4c8da424b0f9ffff        LEA R12,[RSP + -0x650]
00d2a548  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2a54c  0f86d0050000            JBE 0x00d2ab22
00d2a552  55                      PUSH RBP
00d2a553  4889e5                  MOV RBP,RSP
00d2a556  4881ecc8060000          SUB RSP,0x6c8
00d2a55d  48899c24e0060000        MOV qword ptr [RSP + 0x6e0],RBX
00d2a565  48898424d8060000        MOV qword ptr [RSP + 0x6d8],RAX
00d2a56d  48898c24e8060000        MOV qword ptr [RSP + 0x6e8],RCX
00d2a575  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d2a57d  4889b424f8060000        MOV qword ptr [RSP + 0x6f8],RSI
00d2a585  4889bc24f0060000        MOV qword ptr [RSP + 0x6f0],RDI
00d2a58d  4889d8                  MOV RAX,RBX
00d2a590  4889cb                  MOV RBX,RCX
00d2a593  e808fbfeff              CALL 0x00d1a0a0
00d2a598  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d2a5a0  84c0                    TEST AL,AL
00d2a5a2  0f8562050000            JNZ 0x00d2ab0a
00d2a5a8  488b9424f0060000        MOV RDX,qword ptr [RSP + 0x6f0]
00d2a5b0  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00d2a5b8  488bb424f8060000        MOV RSI,qword ptr [RSP + 0x6f8]
00d2a5c0  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00d2a5c8  488d05f1b65301          LEA RAX,[0x2265cc0]
00d2a5cf  488d1deafe2000          LEA RBX,[0xf3a4c0]
00d2a5d6  488d8c2450020000        LEA RCX,[RSP + 0x250]
00d2a5de  6690                    NOP
00d2a5e0  e83b2c75ff              CALL 0x0047d220
00d2a5e5  84c9                    TEST CL,CL
00d2a5e7  743c                    JZ 0x00d2a625
00d2a5e9  4885c0                  TEST RAX,RAX
00d2a5ec  7426                    JZ 0x00d2a614
00d2a5ee  817810942d5993          CMP dword ptr [RAX + 0x10],0x93592d94
00d2a5f5  7514                    JNZ 0x00d2a60b
00d2a5f7  488d1502002100          LEA RDX,[0xf3a600]
00d2a5fe  6690                    NOP
00d2a600  4839d0                  CMP RAX,RDX
00d2a603  7516                    JNZ 0x00d2a61b
00d2a605  f20f1003                MOVSD XMM0,qword ptr [RBX]
00d2a609  eb22                    JMP 0x00d2a62d
00d2a60b  488d15eeff2000          LEA RDX,[0xf3a600]
00d2a612  eb07                    JMP 0x00d2a61b
00d2a614  488d15e5ff2000          LEA RDX,[0xf3a600]
00d2a61b  f20f10052569dc00        MOVSD XMM0,qword ptr [0x01af0f48]
00d2a623  eb08                    JMP 0x00d2a62d
00d2a625  f20f10051b69dc00        MOVSD XMM0,qword ptr [0x01af0f48]
00d2a62d  f20f11842408020000      MOVSD qword ptr [RSP + 0x208],XMM0
00d2a636  488b9424f0060000        MOV RDX,qword ptr [RSP + 0x6f0]
00d2a63e  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00d2a646  488bb424f8060000        MOV RSI,qword ptr [RSP + 0x6f8]
00d2a64e  4889b42448020000        MOV qword ptr [RSP + 0x248],RSI
00d2a656  488d0583b65301          LEA RAX,[0x2265ce0]
00d2a65d  488d1d5cfe2000          LEA RBX,[0xf3a4c0]
00d2a664  488d8c2440020000        LEA RCX,[RSP + 0x240]
00d2a66c  e8af2b75ff              CALL 0x0047d220
00d2a671  84c9                    TEST CL,CL
00d2a673  7423                    JZ 0x00d2a698
00d2a675  4885c0                  TEST RAX,RAX
00d2a678  741a                    JZ 0x00d2a694
00d2a67a  81781043ddd699          CMP dword ptr [RAX + 0x10],0x99d6dd43
00d2a681  7511                    JNZ 0x00d2a694
00d2a683  488d0d76002100          LEA RCX,[0xf3a700]
00d2a68a  4839c8                  CMP RAX,RCX
00d2a68d  7505                    JNZ 0x00d2a694
00d2a68f  488b0b                  MOV RCX,qword ptr [RBX]
00d2a692  eb06                    JMP 0x00d2a69a
00d2a694  31c9                    XOR ECX,ECX
00d2a696  eb02                    JMP 0x00d2a69a
00d2a698  31c9                    XOR ECX,ECX
00d2a69a  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00d2a6a2  488d0577f42d00          LEA RAX,[0x1009b20]
00d2a6a9  e8d27c6eff              CALL 0x00412380
00d2a6ae  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00d2a6b6  bb01000000              MOV EBX,0x1
00d2a6bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2a6c0  e89b5e75ff              CALL 0x00480560
00d2a6c5  488d05d4423200          LEA RAX,[0x104e9a0]
00d2a6cc  e8af7c6eff              CALL 0x00412380
00d2a6d1  488d0da8040000          LEA RCX,[0xd2ab80]
00d2a6d8  488908                  MOV qword ptr [RAX],RCX
00d2a6db  833dfeee560100          CMP dword ptr [0x022995e0],0x0
00d2a6e2  750a                    JNZ 0x00d2a6ee
00d2a6e4  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d2a6ec  eb10                    JMP 0x00d2a6fe
00d2a6ee  e8ad9574ff              CALL 0x00473ca0
00d2a6f3  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d2a6fb  49890b                  MOV qword ptr [R11],RCX
00d2a6fe  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2a702  488b9424f8060000        MOV RDX,qword ptr [RSP + 0x6f8]
00d2a70a  48895018                MOV qword ptr [RAX + 0x18],RDX
00d2a70e  833dcbee560100          CMP dword ptr [0x022995e0],0x0
00d2a715  7512                    JNZ 0x00d2a729
00d2a717  488b9c24f0060000        MOV RBX,qword ptr [RSP + 0x6f0]
00d2a71f  488bb424d8060000        MOV RSI,qword ptr [RSP + 0x6d8]
00d2a727  eb1c                    JMP 0x00d2a745
00d2a729  e8929574ff              CALL 0x00473cc0
00d2a72e  488b9c24f0060000        MOV RBX,qword ptr [RSP + 0x6f0]
00d2a736  49891b                  MOV qword ptr [R11],RBX
00d2a739  488bb424d8060000        MOV RSI,qword ptr [RSP + 0x6d8]
00d2a741  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2a745  48895810                MOV qword ptr [RAX + 0x10],RBX
00d2a749  48897020                MOV qword ptr [RAX + 0x20],RSI
00d2a74d  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00d2a755  48897028                MOV qword ptr [RAX + 0x28],RSI
00d2a759  833d80ee560100          CMP dword ptr [0x022995e0],0x0
00d2a760  750a                    JNZ 0x00d2a76c
00d2a762  488bbc24e8060000        MOV RDI,qword ptr [RSP + 0x6e8]
00d2a76a  eb10                    JMP 0x00d2a77c
00d2a76c  e82f9574ff              CALL 0x00473ca0
00d2a771  488bbc24e8060000        MOV RDI,qword ptr [RSP + 0x6e8]
00d2a779  49893b                  MOV qword ptr [R11],RDI
00d2a77c  48897830                MOV qword ptr [RAX + 0x30],RDI
00d2a780  e8bbdd71ff              CALL 0x00448540
00d2a785  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00d2a78d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2a796  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2a79f  90                      NOP
00d2a7a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2a7a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2a7aa  e8499b74ff              CALL 0x004742f8
00d2a7af  488b6d00                MOV RBP,qword ptr [RBP]
00d2a7b3  e8a8c9feff              CALL 0x00d17160
00d2a7b8  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00d2a7c0  4889e6                  MOV RSI,RSP
00d2a7c3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2a7c8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2a7cd  e8ae9d74ff              CALL 0x00474580
00d2a7d2  488b6d00                MOV RBP,qword ptr [RBP]
00d2a7d6  488dbc24c8020000        LEA RDI,[RSP + 0x2c8]
00d2a7de  488db424c8040000        LEA RSI,[RSP + 0x4c8]
00d2a7e6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2a7eb  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2a7f0  e88b9d74ff              CALL 0x00474580
00d2a7f5  488b6d00                MOV RBP,qword ptr [RBP]
00d2a7f9  4885c0                  TEST RAX,RAX
00d2a7fc  7407                    JZ 0x00d2a805
00d2a7fe  be0a000000              MOV ESI,0xa
00d2a803  eb32                    JMP 0x00d2a837
00d2a805  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00d2a80d  488d052c1c2600          LEA RAX,[0xf8c440]
00d2a814  488d0d6a573e00          LEA RCX,[0x110ff85]
00d2a81b  bf1d000000              MOV EDI,0x1d
00d2a820  e85bd26eff              CALL 0x00417a80
00d2a825  488b10                  MOV RDX,qword ptr [RAX]
00d2a828  0fb6f3                  MOVZX ESI,BL
00d2a82b  4885f6                  TEST RSI,RSI
00d2a82e  be0a000000              MOV ESI,0xa
00d2a833  480f45f2                CMOVNZ RSI,RDX
00d2a837  4889b42410020000        MOV qword ptr [RSP + 0x210],RSI
00d2a83f  90                      NOP
00d2a840  e8bbda7aff              CALL 0x004d8300
00d2a845  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00d2a84d  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00d2a855  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00d2a85d  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00d2a865  90                      NOP
00d2a866  480fbae03f              BT RAX,0x3f
00d2a86b  7317                    JNC 0x00d2a884
00d2a86d  48d1e0                  SHL RAX,0x1
00d2a870  48c1e81f                SHR RAX,0x1f
00d2a874  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00d2a87e  488d1c01                LEA RBX,[RCX + RAX*0x1]
00d2a882  eb0a                    JMP 0x00d2a88e
00d2a884  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00d2a88e  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00d2a896  4829d3                  SUB RBX,RDX
00d2a899  48be00096e88f1ffffff    MOV RSI,-0xe7791f700
00d2a8a3  488d3c33                LEA RDI,[RBX + RSI*0x1]
00d2a8a7  4c8b842410020000        MOV R8,qword ptr [RSP + 0x210]
00d2a8af  4939f8                  CMP R8,RDI
00d2a8b2  0f8d11010000            JGE 0x00d2a9c9
00d2a8b8  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d2a8c0  488b9c24e8060000        MOV RBX,qword ptr [RSP + 0x6e8]
00d2a8c8  e89310ffff              CALL 0x00d1b960
00d2a8cd  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00d2a8d5  e826da7aff              CALL 0x004d8300
00d2a8da  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d2a8e2  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00d2a8ea  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d2a8f2  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00d2a8fa  90                      NOP
00d2a8fb  90                      NOP
00d2a8fc  480fbae13f              BT RCX,0x3f
00d2a901  7315                    JNC 0x00d2a918
00d2a903  48d1e1                  SHL RCX,0x1
00d2a906  48c1e91f                SHR RCX,0x1f
00d2a90a  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d2a914  488d1c11                LEA RBX,[RCX + RDX*0x1]
00d2a918  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d2a920  4829cb                  SUB RBX,RCX
00d2a923  48ba00096e88f1ffffff    MOV RDX,-0xe7791f700
00d2a92d  488d0413                LEA RAX,[RBX + RDX*0x1]
00d2a931  bb0a000000              MOV EBX,0xa
00d2a936  e8252876ff              CALL 0x0048d160
00d2a93b  440f11bc24a8020000      MOVUPS xmmword ptr [RSP + 0x2a8],XMM15
00d2a944  440f11bc24b8020000      MOVUPS xmmword ptr [RSP + 0x2b8],XMM15
00d2a94d  488d0d6cfb2000          LEA RCX,[0xf3a4c0]
00d2a954  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00d2a95c  488d15ed9edc00          LEA RDX,[0x1af4850]
00d2a963  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00d2a96b  e8b0536eff              CALL 0x0040fd20
00d2a970  488d0d49fb2000          LEA RCX,[0xf3a4c0]
00d2a977  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00d2a97f  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00d2a987  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00d2a98f  488d9c24a8020000        LEA RBX,[RSP + 0x2a8]
00d2a997  bf02000000              MOV EDI,0x2
00d2a99c  4889f9                  MOV RCX,RDI
00d2a99f  90                      NOP
00d2a9a0  e89b9fdaff              CALL 0x00ad4940
00d2a9a5  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00d2a9af  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00d2a9b7  48be00096e88f1ffffff    MOV RSI,-0xe7791f700
00d2a9c1  4c8b842410020000        MOV R8,qword ptr [RSP + 0x210]
00d2a9c9  f20f10842408020000      MOVSD XMM0,qword ptr [RSP + 0x208]
00d2a9d2  f20f100d6e65dc00        MOVSD XMM1,qword ptr [0x01af0f48]
00d2a9da  660f2ec1                UCOMISD XMM0,XMM1
00d2a9de  6690                    NOP
00d2a9e0  7502                    JNZ 0x00d2a9e4
00d2a9e2  7b6c                    JNP 0x00d2aa50
00d2a9e4  e817d97aff              CALL 0x004d8300
00d2a9e9  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00d2a9f1  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d2a9f9  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d2aa01  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00d2aa09  90                      NOP
00d2aa0a  90                      NOP
00d2aa0b  480fbae03f              BT RAX,0x3f
00d2aa10  7315                    JNC 0x00d2aa27
00d2aa12  48d1e0                  SHL RAX,0x1
00d2aa15  48c1e81f                SHR RAX,0x1f
00d2aa19  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d2aa23  488d1c02                LEA RBX,[RDX + RAX*0x1]
00d2aa27  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00d2aa2f  4829d3                  SUB RBX,RDX
00d2aa32  48ba00096e88f1ffffff    MOV RDX,-0xe7791f700
00d2aa3c  4801da                  ADD RDX,RBX
00d2aa3f  4c8b842410020000        MOV R8,qword ptr [RSP + 0x210]
00d2aa47  4939d0                  CMP R8,RDX
00d2aa4a  0f8d9c000000            JGE 0x00d2aaec
00d2aa50  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00d2aa58  e8435c75ff              CALL 0x004806a0
00d2aa5d  488b8c24f0060000        MOV RCX,qword ptr [RSP + 0x6f0]
00d2aa65  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00d2aa6d  488b8c24f8060000        MOV RCX,qword ptr [RSP + 0x6f8]
00d2aa75  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00d2aa7d  488d053cb25301          LEA RAX,[0x2265cc0]
00d2aa84  488d1d35fa2000          LEA RBX,[0xf3a4c0]
00d2aa8b  488d8c2430020000        LEA RCX,[RSP + 0x230]
00d2aa93  e8882775ff              CALL 0x0047d220
00d2aa98  84c9                    TEST CL,CL
00d2aa9a  7430                    JZ 0x00d2aacc
00d2aa9c  0f1f4000                NOP dword ptr [RAX]
00d2aaa0  4885c0                  TEST RAX,RAX
00d2aaa3  741d                    JZ 0x00d2aac2
00d2aaa5  817810942d5993          CMP dword ptr [RAX + 0x10],0x93592d94
00d2aaac  7514                    JNZ 0x00d2aac2
00d2aaae  488d154bfb2000          LEA RDX,[0xf3a600]
00d2aab5  4839d0                  CMP RAX,RDX
00d2aab8  7508                    JNZ 0x00d2aac2
00d2aaba  f20f100b                MOVSD XMM1,qword ptr [RBX]
00d2aabe  6690                    NOP
00d2aac0  eb12                    JMP 0x00d2aad4
00d2aac2  f20f100d7e64dc00        MOVSD XMM1,qword ptr [0x01af0f48]
00d2aaca  eb08                    JMP 0x00d2aad4
00d2aacc  f20f100d7464dc00        MOVSD XMM1,qword ptr [0x01af0f48]
00d2aad4  31c0                    XOR EAX,EAX
00d2aad6  31db                    XOR EBX,EBX
00d2aad8  0f10c1                  MOVUPS XMM0,XMM1
00d2aadb  31c9                    XOR ECX,ECX
00d2aadd  4889c7                  MOV RDI,RAX
00d2aae0  4889de                  MOV RSI,RBX
00d2aae3  4881c4c8060000          ADD RSP,0x6c8
00d2aaea  5d                      POP RBP
00d2aaeb  c3                      RET
00d2aaec  31c0                    XOR EAX,EAX
00d2aaee  31db                    XOR EBX,EBX
00d2aaf0  f20f10842408020000      MOVSD XMM0,qword ptr [RSP + 0x208]
00d2aaf9  31c9                    XOR ECX,ECX
00d2aafb  4889c7                  MOV RDI,RAX
00d2aafe  4889de                  MOV RSI,RBX
00d2ab01  4881c4c8060000          ADD RSP,0x6c8
00d2ab08  5d                      POP RBP
00d2ab09  c3                      RET
00d2ab0a  31c0                    XOR EAX,EAX
00d2ab0c  31db                    XOR EBX,EBX
00d2ab0e  0f57c0                  XORPS XMM0,XMM0
00d2ab11  31c9                    XOR ECX,ECX
00d2ab13  4889c7                  MOV RDI,RAX
00d2ab16  4889de                  MOV RSI,RBX
00d2ab19  4881c4c8060000          ADD RSP,0x6c8
00d2ab20  5d                      POP RBP
00d2ab21  c3                      RET
00d2ab22  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2ab27  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2ab2c  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2ab31  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2ab36  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d2ab3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2ab40  e89b7274ff              CALL 0x00471de0
00d2ab45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2ab4a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2ab4f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2ab54  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2ab59  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d2ab5e  6690                    NOP
00d2ab60  e9dbf9ffff              JMP 0x00d2a540
