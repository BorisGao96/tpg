// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getToolsQueryValue
// function_id: FUNC-0xe8e6c0
// entry: 0xe8e6c0  body_end(excl): 0xe8eb84
// instructions: 245

00e8e6c0  4c8da42458ffffff        LEA R12,[RSP + -0xa8]
00e8e6c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8e6cc  0f864b040000            JBE 0x00e8eb1d
00e8e6d2  55                      PUSH RBP
00e8e6d3  4889e5                  MOV RBP,RSP
00e8e6d6  4881ec20010000          SUB RSP,0x120
00e8e6dd  4889bc2448010000        MOV qword ptr [RSP + 0x148],RDI
00e8e6e5  4c898c2460010000        MOV qword ptr [RSP + 0x160],R9
00e8e6ed  4883fe10                CMP RSI,0x10
00e8e6f1  0f85e9000000            JNZ 0x00e8e7e0
00e8e6f7  48ba75736572efbc8870    MOV RDX,0x7088bcef72657375
00e8e701  483917                  CMP qword ptr [RDI],RDX
00e8e704  0f85d6000000            JNZ 0x00e8e7e0
00e8e70a  48ba726f6d7074efbc89    MOV RDX,-0x7643108b8f92908e
00e8e714  48395708                CMP qword ptr [RDI + 0x8],RDX
00e8e718  0f85c2000000            JNZ 0x00e8e7e0
00e8e71e  6690                    NOP
00e8e720  4d85d2                  TEST R10,R10
00e8e723  0f84a5000000            JZ 0x00e8e7ce
00e8e729  498d52ff                LEA RDX,[R10 + -0x1]
00e8e72d  48c1e205                SHL RDX,0x5
00e8e731  498b741108              MOV RSI,qword ptr [R9 + RDX*0x1 + 0x8]
00e8e736  4d8b1411                MOV R10,qword ptr [R9 + RDX*0x1]
00e8e73a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8e740  4883fe04                CMP RSI,0x4
00e8e744  757f                    JNZ 0x00e8e7c5
00e8e746  41813a75736572          CMP dword ptr [R10],0x72657375
00e8e74d  756d                    JNZ 0x00e8e7bc
00e8e74f  498b741118              MOV RSI,qword ptr [R9 + RDX*0x1 + 0x18]
00e8e754  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e8e759  498b541110              MOV RDX,qword ptr [R9 + RDX*0x1 + 0x10]
00e8e75e  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e8e766  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00e8e76e  488d7fe0                LEA RDI,[RDI + -0x20]
00e8e772  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8e77b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8e780  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8e785  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8e78a  e8fc5b5eff              CALL 0x0047438b
00e8e78f  488b6d00                MOV RBP,qword ptr [RBP]
00e8e793  488d05c6da0f00          LEA RAX,[0xf8c260]
00e8e79a  4c89c3                  MOV RBX,R8
00e8e79d  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00e8e7a5  e8165a58ff              CALL 0x004141c0
00e8e7aa  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e8e7af  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e8e7b7  e922030000              JMP 0x00e8eade
00e8e7bc  31c0                    XOR EAX,EAX
00e8e7be  31c9                    XOR ECX,ECX
00e8e7c0  e96b020000              JMP 0x00e8ea30
00e8e7c5  31c0                    XOR EAX,EAX
00e8e7c7  31c9                    XOR ECX,ECX
00e8e7c9  e962020000              JMP 0x00e8ea30
00e8e7ce  31c0                    XOR EAX,EAX
00e8e7d0  31c9                    XOR ECX,ECX
00e8e7d2  e959020000              JMP 0x00e8ea30
00e8e7e0  4883fe12                CMP RSI,0x12
00e8e7e4  0f850d010000            JNZ 0x00e8e8f7
00e8e7ea  4889bc2448010000        MOV qword ptr [RSP + 0x148],RDI
00e8e7f2  4c898424b8000000        MOV qword ptr [RSP + 0xb8],R8
00e8e7fa  4889b42450010000        MOV qword ptr [RSP + 0x150],RSI
00e8e802  4c898c2460010000        MOV qword ptr [RSP + 0x160],R9
00e8e80a  4c89942468010000        MOV qword ptr [RSP + 0x168],R10
00e8e812  4889f8                  MOV RAX,RDI
00e8e815  488d1d61222700          LEA RBX,[0x1100a7d]
00e8e81c  b912000000              MOV ECX,0x12
00e8e821  e85a8f57ff              CALL 0x00407780
00e8e826  84c0                    TEST AL,AL
00e8e828  0f84b1000000            JZ 0x00e8e8df
00e8e82e  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e8e836  4885d2                  TEST RDX,RDX
00e8e839  0f849a000000            JZ 0x00e8e8d9
00e8e83f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e8e847  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e8e84c  0f8581000000            JNZ 0x00e8e8d3
00e8e852  488b32                  MOV RSI,qword ptr [RDX]
00e8e855  813e73797374            CMP dword ptr [RSI],0x74737973
00e8e85b  7570                    JNZ 0x00e8e8cd
00e8e85d  66817e04656d            CMP word ptr [RSI + 0x4],0x6d65
00e8e863  7562                    JNZ 0x00e8e8c7
00e8e865  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e8e869  4889742448              MOV qword ptr [RSP + 0x48],RSI
00e8e86e  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e8e872  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e8e87a  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00e8e882  488d7fe0                LEA RDI,[RDI + -0x20]
00e8e886  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8e88b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8e890  e8f65a5eff              CALL 0x0047438b
00e8e895  488b6d00                MOV RBP,qword ptr [RBP]
00e8e899  488d05c0d90f00          LEA RAX,[0xf8c260]
00e8e8a0  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e8e8a8  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00e8e8b0  e80b5958ff              CALL 0x004141c0
00e8e8b5  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e8e8ba  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e8e8c2  e925010000              JMP 0x00e8e9ec
00e8e8c7  31c0                    XOR EAX,EAX
00e8e8c9  31c9                    XOR ECX,ECX
00e8e8cb  eb6f                    JMP 0x00e8e93c
00e8e8cd  31c0                    XOR EAX,EAX
00e8e8cf  31c9                    XOR ECX,ECX
00e8e8d1  eb69                    JMP 0x00e8e93c
00e8e8d3  31c0                    XOR EAX,EAX
00e8e8d5  31c9                    XOR ECX,ECX
00e8e8d7  eb63                    JMP 0x00e8e93c
00e8e8d9  31c0                    XOR EAX,EAX
00e8e8db  31c9                    XOR ECX,ECX
00e8e8dd  eb5d                    JMP 0x00e8e93c
00e8e8df  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e8e8e7  488bbc2448010000        MOV RDI,qword ptr [RSP + 0x148]
00e8e8ef  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e8e8f7  488d0562d90f00          LEA RAX,[0xf8c260]
00e8e8fe  4c89c3                  MOV RBX,R8
00e8e901  4889f9                  MOV RCX,RDI
00e8e904  4889f7                  MOV RDI,RSI
00e8e907  e8749158ff              CALL 0x00417a80
00e8e90c  488b10                  MOV RDX,qword ptr [RAX]
00e8e90f  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e8e913  440fb6c3                MOVZX R8D,BL
00e8e917  4d85c0                  TEST R8,R8
00e8e91a  41b800000000            MOV R8D,0x0
00e8e920  4c0f45c6                CMOVNZ R8,RSI
00e8e924  be00000000              MOV ESI,0x0
00e8e929  480f45f2                CMOVNZ RSI,RDX
00e8e92d  4889f0                  MOV RAX,RSI
00e8e930  4c89c3                  MOV RBX,R8
00e8e933  4881c420010000          ADD RSP,0x120
00e8e93a  5d                      POP RBP
00e8e93b  c3                      RET
00e8e93c  4989c0                  MOV R8,RAX
00e8e93f  4889ce                  MOV RSI,RCX
00e8e942  ebe9                    JMP 0x00e8e92d
00e8e944  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e8e949  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e8e951  488b3a                  MOV RDI,qword ptr [RDX]
00e8e954  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8e958  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e8e960  4c8b12                  MOV R10,qword ptr [RDX]
00e8e963  4c89942498000000        MOV qword ptr [RSP + 0x98],R10
00e8e96b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8e96f  4889542438              MOV qword ptr [RSP + 0x38],RDX
00e8e974  488d442458              LEA RAX,[RSP + 0x58]
00e8e979  488d1d7ba42500          LEA RBX,[0x10e8dfb]
00e8e980  b902000000              MOV ECX,0x2
00e8e985  4c8d0571a42500          LEA R8,[0x10e8dfd]
00e8e98c  4989c9                  MOV R9,RCX
00e8e98f  e88cab5cff              CALL 0x00459520
00e8e994  4889c1                  MOV RCX,RAX
00e8e997  4889df                  MOV RDI,RBX
00e8e99a  488bb42498000000        MOV RSI,qword ptr [RSP + 0x98]
00e8e9a2  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00e8e9a7  49c7c1ffffffff          MOV R9,-0x1
00e8e9ae  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e8e9b6  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e8e9bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8e9c0  e8bb5f68ff              CALL 0x00514980
00e8e9c5  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e8e9cd  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e8e9d2  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00e8e9da  e8815a58ff              CALL 0x00414460
00e8e9df  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e8e9e4  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e8e9ec  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e8e9f4  4885d2                  TEST RDX,RDX
00e8e9f7  0f8547ffffff            JNZ 0x00e8e944
00e8e9fd  4889c3                  MOV RBX,RAX
00e8ea00  bf0d000000              MOV EDI,0xd
00e8ea05  31f6                    XOR ESI,ESI
00e8ea07  4531c0                  XOR R8D,R8D
00e8ea0a  49c7c1ffffffff          MOV R9,-0x1
00e8ea11  4889c8                  MOV RAX,RCX
00e8ea14  488d0d3dc52600          LEA RCX,[0x10faf58]
00e8ea1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8ea20  e85b5f68ff              CALL 0x00514980
00e8ea25  4889c1                  MOV RCX,RAX
00e8ea28  4889d8                  MOV RAX,RBX
00e8ea2b  e90cffffff              JMP 0x00e8e93c
00e8ea30  4989c0                  MOV R8,RAX
00e8ea33  4889ce                  MOV RSI,RCX
00e8ea36  e9f2feffff              JMP 0x00e8e92d
00e8ea3b  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e8ea40  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e8ea48  488b3a                  MOV RDI,qword ptr [RDX]
00e8ea4b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8ea4f  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e8ea57  4c8b12                  MOV R10,qword ptr [RDX]
00e8ea5a  4c899424a0000000        MOV qword ptr [RSP + 0xa0],R10
00e8ea62  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8ea66  4889542440              MOV qword ptr [RSP + 0x40],RDX
00e8ea6b  488d442478              LEA RAX,[RSP + 0x78]
00e8ea70  488d1d84a32500          LEA RBX,[0x10e8dfb]
00e8ea77  b902000000              MOV ECX,0x2
00e8ea7c  4c8d057aa32500          LEA R8,[0x10e8dfd]
00e8ea83  4989c9                  MOV R9,RCX
00e8ea86  e895aa5cff              CALL 0x00459520
00e8ea8b  4889c1                  MOV RCX,RAX
00e8ea8e  4889df                  MOV RDI,RBX
00e8ea91  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e8ea99  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00e8ea9e  49c7c1ffffffff          MOV R9,-0x1
00e8eaa5  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e8eaad  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e8eab2  e8c95e68ff              CALL 0x00514980
00e8eab7  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e8eabf  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e8eac4  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00e8eacc  e88f5958ff              CALL 0x00414460
00e8ead1  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e8ead6  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e8eade  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e8eae6  4885d2                  TEST RDX,RDX
00e8eae9  0f854cffffff            JNZ 0x00e8ea3b
00e8eaef  4889c3                  MOV RBX,RAX
00e8eaf2  bf0d000000              MOV EDI,0xd
00e8eaf7  31f6                    XOR ESI,ESI
00e8eaf9  4531c0                  XOR R8D,R8D
00e8eafc  49c7c1ffffffff          MOV R9,-0x1
00e8eb03  4889c8                  MOV RAX,RCX
00e8eb06  488d0d4bc42600          LEA RCX,[0x10faf58]
00e8eb0d  e86e5e68ff              CALL 0x00514980
00e8eb12  4889c1                  MOV RCX,RAX
00e8eb15  4889d8                  MOV RAX,RBX
00e8eb18  e913ffffff              JMP 0x00e8ea30
00e8eb1d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e8eb22  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8eb27  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8eb2c  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e8eb31  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e8eb36  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e8eb3b  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e8eb40  4c89542440              MOV qword ptr [RSP + 0x40],R10
00e8eb45  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00e8eb4a  e891325eff              CALL 0x00471de0
00e8eb4f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8eb54  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8eb59  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e8eb5e  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e8eb63  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e8eb68  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e8eb6d  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e8eb72  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00e8eb77  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00e8eb7c  0f1f4000                NOP dword ptr [RAX]
00e8eb80  e93bfbffff              JMP 0x00e8e6c0
