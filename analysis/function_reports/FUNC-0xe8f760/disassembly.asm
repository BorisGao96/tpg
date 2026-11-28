// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByRetrieval
// function_id: FUNC-0xe8f760
// entry: 0xe8f760  body_end(excl): 0xe91fa5
// instructions: 1962

00e8f760  4c8da424b8f2ffff        LEA R12,[RSP + -0xd48]
00e8f768  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8f76c  0f86fa270000            JBE 0x00e91f6c
00e8f772  55                      PUSH RBP
00e8f773  4889e5                  MOV RBP,RSP
00e8f776  4881ecc00d0000          SUB RSP,0xdc0
00e8f77d  48899c2488100000        MOV qword ptr [RSP + 0x1088],RBX
00e8f785  48898c2490100000        MOV qword ptr [RSP + 0x1090],RCX
00e8f78d  66440fd6bc24b80d0000    MOVQ qword ptr [RSP + 0xdb8],XMM15
00e8f797  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e8f79f  440f11bc24280f0000      MOVUPS xmmword ptr [RSP + 0xf28],XMM15
00e8f7a8  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e8f7b0  488d7fd0                LEA RDI,[RDI + -0x30]
00e8f7b4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f7bd  0f1f00                  NOP dword ptr [RAX]
00e8f7c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f7c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f7ca  e8654b5eff              CALL 0x00474334
00e8f7cf  488b6d00                MOV RBP,qword ptr [RBP]
00e8f7d3  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e8f7dc  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e8f7e8  440f11bc2488030000      MOVUPS xmmword ptr [RSP + 0x388],XMM15
00e8f7f1  4c8d05c8270000          LEA R8,[0xe91fc0]
00e8f7f8  4c89842488030000        MOV qword ptr [RSP + 0x388],R8
00e8f800  4c8d8424d00d0000        LEA R8,[RSP + 0xdd0]
00e8f808  4c89842490030000        MOV qword ptr [RSP + 0x390],R8
00e8f810  4c8d842488030000        LEA R8,[RSP + 0x388]
00e8f818  4c898424b80d0000        MOV qword ptr [RSP + 0xdb8],R8
00e8f820  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00e8f828  4c8b8424280e0000        MOV R8,qword ptr [RSP + 0xe28]
00e8f830  4d85c0                  TEST R8,R8
00e8f833  7418                    JZ 0x00e8f84d
00e8f835  4c8b8c24200e0000        MOV R9,qword ptr [RSP + 0xe20]
00e8f83d  31d2                    XOR EDX,EDX
00e8f83f  31f6                    XOR ESI,ESI
00e8f841  48c7c7ffffffff          MOV RDI,-0x1
00e8f848  e99f000000              JMP 0x00e8f8ec
00e8f84d  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e8f855  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e8f85d  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e8f865  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e8f86d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f876  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f87f  90                      NOP
00e8f880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f885  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f88a  e88b4d5eff              CALL 0x0047461a
00e8f88f  488b6d00                MOV RBP,qword ptr [RBP]
00e8f893  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e8f89c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e8f8a8  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e8f8b0  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e8f8b8  488b02                  MOV RAX,qword ptr [RDX]
00e8f8bb  ffd0                    CALL RAX
00e8f8bd  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e8f8c5  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e8f8cd  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e8f8d5  4881c4c00d0000          ADD RSP,0xdc0
00e8f8dc  5d                      POP RBP
00e8f8dd  c3                      RET
00e8f8de  4983c130                ADD R9,0x30
00e8f8e2  4c8d5701                LEA R10,[RDI + 0x1]
00e8f8e6  4889d7                  MOV RDI,RDX
00e8f8e9  4c89d2                  MOV RDX,R10
00e8f8ec  4c39c2                  CMP RDX,R8
00e8f8ef  0f8d8b000000            JGE 0x00e8f980
00e8f8f5  410f1001                MOVUPS XMM0,xmmword ptr [R9]
00e8f8f9  0f118424a8030000        MOVUPS xmmword ptr [RSP + 0x3a8],XMM0
00e8f901  410f104110              MOVUPS XMM0,xmmword ptr [R9 + 0x10]
00e8f906  0f118424b8030000        MOVUPS xmmword ptr [RSP + 0x3b8],XMM0
00e8f90e  410f104120              MOVUPS XMM0,xmmword ptr [R9 + 0x20]
00e8f913  0f118424c8030000        MOVUPS xmmword ptr [RSP + 0x3c8],XMM0
00e8f91b  4883bc24b003000009      CMP qword ptr [RSP + 0x3b0],0x9
00e8f924  753f                    JNZ 0x00e8f965
00e8f926  4c8b9424a8030000        MOV R10,qword ptr [RSP + 0x3a8]
00e8f92e  49bb7265747269657661    MOV R11,0x6176656972746572
00e8f938  4d391a                  CMP qword ptr [R10],R11
00e8f93b  751a                    JNZ 0x00e8f957
00e8f93d  41807a086c              CMP byte ptr [R10 + 0x8],0x6c
00e8f942  7508                    JNZ 0x00e8f94c
00e8f944  48ffc6                  INC RSI
00e8f947  4889d7                  MOV RDI,RDX
00e8f94a  eb92                    JMP 0x00e8f8de
00e8f94c  4989fa                  MOV R10,RDI
00e8f94f  4889d7                  MOV RDI,RDX
00e8f952  4c89d2                  MOV RDX,R10
00e8f955  eb87                    JMP 0x00e8f8de
00e8f957  4989fa                  MOV R10,RDI
00e8f95a  4889d7                  MOV RDI,RDX
00e8f95d  4c89d2                  MOV RDX,R10
00e8f960  e979ffffff              JMP 0x00e8f8de
00e8f965  49bb7265747269657661    MOV R11,0x6176656972746572
00e8f96f  4989fa                  MOV R10,RDI
00e8f972  4889d7                  MOV RDI,RDX
00e8f975  4c89d2                  MOV RDX,R10
00e8f978  e961ffffff              JMP 0x00e8f8de
00e8f980  4885f6                  TEST RSI,RSI
00e8f983  0f84c7090000            JZ 0x00e90350
00e8f989  4883fe01                CMP RSI,0x1
00e8f98d  0f8fc4080000            JG 0x00e90257
00e8f993  4c8b8424280e0000        MOV R8,qword ptr [RSP + 0xe28]
00e8f99b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8f9a0  4c39c7                  CMP RDI,R8
00e8f9a3  0f838f250000            JNC 0x00e91f38
00e8f9a9  4c8b8424200e0000        MOV R8,qword ptr [RSP + 0xe20]
00e8f9b1  4c8d0c7f                LEA R9,[RDI + RDI*0x2]
00e8f9b5  49c1e104                SHL R9,0x4
00e8f9b9  4f8b440820              MOV R8,qword ptr [R8 + R9*0x1 + 0x20]
00e8f9be  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e8f9c2  4d8b10                  MOV R10,qword ptr [R8]
00e8f9c5  4983f906                CMP R9,0x6
00e8f9c9  7515                    JNZ 0x00e8f9e0
00e8f9cb  41813a616c7761          CMP dword ptr [R10],0x61776c61
00e8f9d2  750c                    JNZ 0x00e8f9e0
00e8f9d4  6641817a047973          CMP word ptr [R10 + 0x4],0x7379
00e8f9db  740c                    JZ 0x00e8f9e9
00e8f9dd  0f1f00                  NOP dword ptr [RAX]
00e8f9e0  4d85c9                  TEST R9,R9
00e8f9e3  0f85e3060000            JNZ 0x00e900cc
00e8f9e9  4983786000              CMP qword ptr [R8 + 0x60],0x0
00e8f9ee  0f84d8050000            JZ 0x00e8ffcc
00e8f9f4  4983783000              CMP qword ptr [R8 + 0x30],0x0
00e8f9f9  7508                    JNZ 0x00e8fa03
00e8f9fb  49c7403003000000        MOV qword ptr [R8 + 0x30],0x3
00e8fa03  4983783014              CMP qword ptr [R8 + 0x30],0x14
00e8fa08  0f87be040000            JA 0x00e8fecc
00e8fa0e  f2410f104038            MOVSD XMM0,qword ptr [R8 + 0x38]
00e8fa14  0f57c9                  XORPS XMM1,XMM1
00e8fa17  660f2ec8                UCOMISD XMM1,XMM0
00e8fa1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8fa20  0f87a6030000            JA 0x00e8fdcc
00e8fa26  f20f10154a14c600        MOVSD XMM2,qword ptr [0x01af0e78]
00e8fa2e  660f2ec2                UCOMISD XMM0,XMM2
00e8fa32  0f8794030000            JA 0x00e8fdcc
00e8fa38  f2410f104040            MOVSD XMM0,qword ptr [R8 + 0x40]
00e8fa3e  660f2ec8                UCOMISD XMM1,XMM0
00e8fa42  0f8786020000            JA 0x00e8fcce
00e8fa48  660f2ec2                UCOMISD XMM0,XMM2
00e8fa4c  0f877c020000            JA 0x00e8fcce
00e8fa52  4d8b4850                MOV R9,qword ptr [R8 + 0x50]
00e8fa56  4d85c9                  TEST R9,R9
00e8fa59  0f844d010000            JZ 0x00e8fbac
00e8fa5f  4d8b5048                MOV R10,qword ptr [R8 + 0x48]
00e8fa63  4983f906                CMP R9,0x6
00e8fa67  7517                    JNZ 0x00e8fa80
00e8fa69  41813a6e6f726d          CMP dword ptr [R10],0x6d726f6e
00e8fa70  750e                    JNZ 0x00e8fa80
00e8fa72  6641817a04616c          CMP word ptr [R10 + 0x4],0x6c61
00e8fa79  0f842d010000            JZ 0x00e8fbac
00e8fa7f  90                      NOP
00e8fa80  4983f909                CMP R9,0x9
00e8fa84  7520                    JNZ 0x00e8faa6
00e8fa86  49b9696e74657276656e    MOV R9,0x6e65767265746e69
00e8fa90  4d390a                  CMP qword ptr [R10],R9
00e8fa93  7511                    JNZ 0x00e8faa6
00e8fa95  41807a0865              CMP byte ptr [R10 + 0x8],0x65
00e8fa9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8faa0  0f8406010000            JZ 0x00e8fbac
00e8faa6  488b1deb283d01          MOV RBX,qword ptr [0x02262398]
00e8faad  488d050cf80f00          LEA RAX,[0xf8f2c0]
00e8fab4  b9aa270000              MOV ECX,0x27aa
00e8fab9  e8826a58ff              CALL 0x00416540
00e8fabe  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8fac2  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e8faca  488b30                  MOV RSI,qword ptr [RAX]
00e8facd  4889b424c0020000        MOV qword ptr [RSP + 0x2c0],RSI
00e8fad5  488d05441f1300          LEA RAX,[0xfc1a20]
00e8fadc  0f1f4000                NOP dword ptr [RAX]
00e8fae0  e89b2858ff              CALL 0x00412380
00e8fae5  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e8faed  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8faf1  833de89a400100          CMP dword ptr [0x022995e0],0x0
00e8faf8  750a                    JNZ 0x00e8fb04
00e8fafa  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e8fb02  eb10                    JMP 0x00e8fb14
00e8fb04  e897415eff              CALL 0x00473ca0
00e8fb09  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e8fb11  49890b                  MOV qword ptr [R11],RCX
00e8fb14  488908                  MOV qword ptr [RAX],RCX
00e8fb17  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e8fb1f  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e8fb27  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e8fb2f  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e8fb37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8fb40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8fb45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8fb4a  e8cb4a5eff              CALL 0x0047461a
00e8fb4f  488b6d00                MOV RBP,qword ptr [RBP]
00e8fb53  488d0de669c600          LEA RCX,[0x1af6540]
00e8fb5a  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e8fb62  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e8fb6a  48c7842408020000aa270000  MOV qword ptr [RSP + 0x208],0x27aa
00e8fb76  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e8fb7e  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e8fb86  488b02                  MOV RAX,qword ptr [RDX]
00e8fb89  ffd0                    CALL RAX
00e8fb8b  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e8fb93  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e8fb9b  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e8fba3  4881c4c00d0000          ADD RSP,0xdc0
00e8fbaa  5d                      POP RBP
00e8fbab  c3                      RET
00e8fbac  4c89842410030000        MOV qword ptr [RSP + 0x310],R8
00e8fbb4  48898c2490100000        MOV qword ptr [RSP + 0x1090],RCX
00e8fbbc  48899c2488100000        MOV qword ptr [RSP + 0x1088],RBX
00e8fbc4  4889842480100000        MOV qword ptr [RSP + 0x1080],RAX
00e8fbcc  4d8b4828                MOV R9,qword ptr [R8 + 0x28]
00e8fbd0  4d85c9                  TEST R9,R9
00e8fbd3  0f85ec000000            JNZ 0x00e8fcc5
00e8fbd9  4c8b8c24e80d0000        MOV R9,qword ptr [RSP + 0xde8]
00e8fbe1  4d85c9                  TEST R9,R9
00e8fbe4  0f84d0000000            JZ 0x00e8fcba
00e8fbea  4c8b9424e00d0000        MOV R10,qword ptr [RSP + 0xde0]
00e8fbf2  4d6bc970                IMUL R9,R9,0x70
00e8fbf6  4f8b5c1198              MOV R11,qword ptr [R9 + R10*0x1 + -0x68]
00e8fbfb  4f8b641190              MOV R12,qword ptr [R9 + R10*0x1 + -0x70]
00e8fc00  4983fb04                CMP R11,0x4
00e8fc04  0f85a7000000            JNZ 0x00e8fcb1
00e8fc0a  41813c2475736572        CMP dword ptr [R12],0x72657375
00e8fc12  0f8590000000            JNZ 0x00e8fca8
00e8fc18  4f8b5c11a0              MOV R11,qword ptr [R9 + R10*0x1 + -0x60]
00e8fc1d  4f8b4c11a8              MOV R9,qword ptr [R9 + R10*0x1 + -0x58]
00e8fc22  4d85db                  TEST R11,R11
00e8fc25  7468                    JZ 0x00e8fc8f
00e8fc27  458b5310                MOV R10D,dword ptr [R11 + 0x10]
00e8fc2b  4181fab8cd7807          CMP R10D,0x778cdb8
00e8fc32  743a                    JZ 0x00e8fc6e
00e8fc34  4181fa76de990d          CMP R10D,0xd99de76
00e8fc3b  7528                    JNZ 0x00e8fc65
00e8fc3d  4c8d159ca30900          LEA R10,[0xf29fe0]
00e8fc44  4d39d3                  CMP R11,R10
00e8fc47  754d                    JNZ 0x00e8fc96
00e8fc49  4d8b19                  MOV R11,qword ptr [R9]
00e8fc4c  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e8fc50  4c898c24b8020000        MOV qword ptr [RSP + 0x2b8],R9
00e8fc58  31d2                    XOR EDX,EDX
00e8fc5a  31f6                    XOR ESI,ESI
00e8fc5c  31ff                    XOR EDI,EDI
00e8fc5e  6690                    NOP
00e8fc60  e97b200000              JMP 0x00e91ce0
00e8fc65  4c8d1574a30900          LEA R10,[0xf29fe0]
00e8fc6c  eb28                    JMP 0x00e8fc96
00e8fc6e  4c8d154ba80a00          LEA R10,[0xf3a4c0]
00e8fc75  4d39d3                  CMP R11,R10
00e8fc78  750c                    JNZ 0x00e8fc86
00e8fc7a  4d8b5908                MOV R11,qword ptr [R9 + 0x8]
00e8fc7e  4d8b09                  MOV R9,qword ptr [R9]
00e8fc81  e94a200000              JMP 0x00e91cd0
00e8fc86  4c8d1553a30900          LEA R10,[0xf29fe0]
00e8fc8d  eb07                    JMP 0x00e8fc96
00e8fc8f  4c8d154aa30900          LEA R10,[0xf29fe0]
00e8fc96  4c8d1523a80a00          LEA R10,[0xf3a4c0]
00e8fc9d  4531db                  XOR R11D,R11D
00e8fca0  4531c9                  XOR R9D,R9D
00e8fca3  e928200000              JMP 0x00e91cd0
00e8fca8  31d2                    XOR EDX,EDX
00e8fcaa  31f6                    XOR ESI,ESI
00e8fcac  e914200000              JMP 0x00e91cc5
00e8fcb1  31d2                    XOR EDX,EDX
00e8fcb3  31f6                    XOR ESI,ESI
00e8fcb5  e90b200000              JMP 0x00e91cc5
00e8fcba  31d2                    XOR EDX,EDX
00e8fcbc  31f6                    XOR ESI,ESI
00e8fcbe  6690                    NOP
00e8fcc0  e900200000              JMP 0x00e91cc5
00e8fcc5  4d8b5020                MOV R10,qword ptr [R8 + 0x20]
00e8fcc9  e912070000              JMP 0x00e903e0
00e8fcce  488b1dc3263d01          MOV RBX,qword ptr [0x02262398]
00e8fcd5  488d05e4f50f00          LEA RAX,[0xf8f2c0]
00e8fcdc  b9a9270000              MOV ECX,0x27a9
00e8fce1  e85a6858ff              CALL 0x00416540
00e8fce6  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8fcea  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e8fcf2  488b30                  MOV RSI,qword ptr [RAX]
00e8fcf5  4889b424c8020000        MOV qword ptr [RSP + 0x2c8],RSI
00e8fcfd  488d051c1d1300          LEA RAX,[0xfc1a20]
00e8fd04  e8772658ff              CALL 0x00412380
00e8fd09  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e8fd11  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8fd15  833dc498400100          CMP dword ptr [0x022995e0],0x0
00e8fd1c  750a                    JNZ 0x00e8fd28
00e8fd1e  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e8fd26  eb10                    JMP 0x00e8fd38
00e8fd28  e8733f5eff              CALL 0x00473ca0
00e8fd2d  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e8fd35  49890b                  MOV qword ptr [R11],RCX
00e8fd38  488908                  MOV qword ptr [RAX],RCX
00e8fd3b  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e8fd43  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e8fd4b  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e8fd53  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e8fd5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8fd60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8fd65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8fd6a  e8ab485eff              CALL 0x0047461a
00e8fd6f  488b6d00                MOV RBP,qword ptr [RBP]
00e8fd73  488d0dc667c600          LEA RCX,[0x1af6540]
00e8fd7a  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e8fd82  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e8fd8a  48c7842408020000a9270000  MOV qword ptr [RSP + 0x208],0x27a9
00e8fd96  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e8fd9e  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e8fda6  488b02                  MOV RAX,qword ptr [RDX]
00e8fda9  ffd0                    CALL RAX
00e8fdab  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e8fdb3  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e8fdbb  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e8fdc3  4881c4c00d0000          ADD RSP,0xdc0
00e8fdca  5d                      POP RBP
00e8fdcb  c3                      RET
00e8fdcc  488b1dc5253d01          MOV RBX,qword ptr [0x02262398]
00e8fdd3  488d05e6f40f00          LEA RAX,[0xf8f2c0]
00e8fdda  b978270000              MOV ECX,0x2778
00e8fddf  90                      NOP
00e8fde0  e85b6758ff              CALL 0x00416540
00e8fde5  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8fde9  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e8fdf1  488b30                  MOV RSI,qword ptr [RAX]
00e8fdf4  4889b424d0020000        MOV qword ptr [RSP + 0x2d0],RSI
00e8fdfc  488d051d1c1300          LEA RAX,[0xfc1a20]
00e8fe03  e8782558ff              CALL 0x00412380
00e8fe08  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e8fe10  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8fe14  833dc597400100          CMP dword ptr [0x022995e0],0x0
00e8fe1b  750a                    JNZ 0x00e8fe27
00e8fe1d  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e8fe25  eb10                    JMP 0x00e8fe37
00e8fe27  e8743e5eff              CALL 0x00473ca0
00e8fe2c  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e8fe34  49890b                  MOV qword ptr [R11],RCX
00e8fe37  488908                  MOV qword ptr [RAX],RCX
00e8fe3a  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e8fe42  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e8fe4a  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e8fe52  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e8fe5a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8fe60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8fe65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8fe6a  e8ab475eff              CALL 0x0047461a
00e8fe6f  488b6d00                MOV RBP,qword ptr [RBP]
00e8fe73  488d0dc666c600          LEA RCX,[0x1af6540]
00e8fe7a  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e8fe82  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e8fe8a  48c784240802000078270000  MOV qword ptr [RSP + 0x208],0x2778
00e8fe96  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e8fe9e  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e8fea6  488b02                  MOV RAX,qword ptr [RDX]
00e8fea9  ffd0                    CALL RAX
00e8feab  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e8feb3  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e8febb  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e8fec3  4881c4c00d0000          ADD RSP,0xdc0
00e8feca  5d                      POP RBP
00e8fecb  c3                      RET
00e8fecc  488b1dc5243d01          MOV RBX,qword ptr [0x02262398]
00e8fed3  488d05e6f30f00          LEA RAX,[0xf8f2c0]
00e8feda  b987270000              MOV ECX,0x2787
00e8fedf  90                      NOP
00e8fee0  e85b6658ff              CALL 0x00416540
00e8fee5  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8fee9  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e8fef1  488b30                  MOV RSI,qword ptr [RAX]
00e8fef4  4889b424d8020000        MOV qword ptr [RSP + 0x2d8],RSI
00e8fefc  488d051d1b1300          LEA RAX,[0xfc1a20]
00e8ff03  e8782458ff              CALL 0x00412380
00e8ff08  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00e8ff10  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8ff14  833dc596400100          CMP dword ptr [0x022995e0],0x0
00e8ff1b  750a                    JNZ 0x00e8ff27
00e8ff1d  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e8ff25  eb10                    JMP 0x00e8ff37
00e8ff27  e8743d5eff              CALL 0x00473ca0
00e8ff2c  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e8ff34  49890b                  MOV qword ptr [R11],RCX
00e8ff37  488908                  MOV qword ptr [RAX],RCX
00e8ff3a  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e8ff42  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e8ff4a  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e8ff52  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e8ff5a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8ff60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8ff65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8ff6a  e8ab465eff              CALL 0x0047461a
00e8ff6f  488b6d00                MOV RBP,qword ptr [RBP]
00e8ff73  488d0dc665c600          LEA RCX,[0x1af6540]
00e8ff7a  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e8ff82  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e8ff8a  48c784240802000087270000  MOV qword ptr [RSP + 0x208],0x2787
00e8ff96  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e8ff9e  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e8ffa6  488b02                  MOV RAX,qword ptr [RDX]
00e8ffa9  ffd0                    CALL RAX
00e8ffab  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e8ffb3  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e8ffbb  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e8ffc3  4881c4c00d0000          ADD RSP,0xdc0
00e8ffca  5d                      POP RBP
00e8ffcb  c3                      RET
00e8ffcc  488b1dc5233d01          MOV RBX,qword ptr [0x02262398]
00e8ffd3  488d05e6f20f00          LEA RAX,[0xf8f2c0]
00e8ffda  b979270000              MOV ECX,0x2779
00e8ffdf  90                      NOP
00e8ffe0  e85b6558ff              CALL 0x00416540
00e8ffe5  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8ffe9  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00e8fff1  488b30                  MOV RSI,qword ptr [RAX]
00e8fff4  4889b424e0020000        MOV qword ptr [RSP + 0x2e0],RSI
00e8fffc  488d051d1a1300          LEA RAX,[0xfc1a20]
00e90003  e8782358ff              CALL 0x00412380
00e90008  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e90010  48895008                MOV qword ptr [RAX + 0x8],RDX
00e90014  833dc595400100          CMP dword ptr [0x022995e0],0x0
00e9001b  750a                    JNZ 0x00e90027
00e9001d  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e90025  eb10                    JMP 0x00e90037
00e90027  e8743c5eff              CALL 0x00473ca0
00e9002c  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e90034  49890b                  MOV qword ptr [R11],RCX
00e90037  488908                  MOV qword ptr [RAX],RCX
00e9003a  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e90042  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e9004a  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e90052  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e9005a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e90060  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90065  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9006a  e8ab455eff              CALL 0x0047461a
00e9006f  488b6d00                MOV RBP,qword ptr [RBP]
00e90073  488d0dc664c600          LEA RCX,[0x1af6540]
00e9007a  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e90082  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e9008a  48c784240802000079270000  MOV qword ptr [RSP + 0x208],0x2779
00e90096  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e9009e  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e900a6  488b02                  MOV RAX,qword ptr [RDX]
00e900a9  ffd0                    CALL RAX
00e900ab  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e900b3  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e900bb  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e900c3  4881c4c00d0000          ADD RSP,0xdc0
00e900ca  5d                      POP RBP
00e900cb  c3                      RET
00e900cc  4983f904                CMP R9,0x4
00e900d0  0f8588000000            JNZ 0x00e9015e
00e900d6  41813a6e6f6e65          CMP dword ptr [R10],0x656e6f6e
00e900dd  757f                    JNZ 0x00e9015e
00e900df  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e900e7  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e900ef  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e900f7  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e900ff  90                      NOP
00e90100  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90105  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9010a  e80b455eff              CALL 0x0047461a
00e9010f  488b6d00                MOV RBP,qword ptr [RBP]
00e90113  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e9011c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e90128  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e90130  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e90138  488b02                  MOV RAX,qword ptr [RDX]
00e9013b  ffd0                    CALL RAX
00e9013d  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e90145  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e9014d  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e90155  4881c4c00d0000          ADD RSP,0xdc0
00e9015c  5d                      POP RBP
00e9015d  c3                      RET
00e9015e  488b1d33223d01          MOV RBX,qword ptr [0x02262398]
00e90165  488d0554f10f00          LEA RAX,[0xf8f2c0]
00e9016c  b985270000              MOV ECX,0x2785
00e90171  e8ca6358ff              CALL 0x00416540
00e90176  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9017a  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e90182  488b30                  MOV RSI,qword ptr [RAX]
00e90185  4889b424e8020000        MOV qword ptr [RSP + 0x2e8],RSI
00e9018d  488d058c181300          LEA RAX,[0xfc1a20]
00e90194  e8e72158ff              CALL 0x00412380
00e90199  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e901a1  48895008                MOV qword ptr [RAX + 0x8],RDX
00e901a5  833d3494400100          CMP dword ptr [0x022995e0],0x0
00e901ac  750a                    JNZ 0x00e901b8
00e901ae  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e901b6  eb10                    JMP 0x00e901c8
00e901b8  e8e33a5eff              CALL 0x00473ca0
00e901bd  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e901c5  49890b                  MOV qword ptr [R11],RCX
00e901c8  488908                  MOV qword ptr [RAX],RCX
00e901cb  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e901d3  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e901db  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e901e3  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e901eb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e901f0  488d6c24f0              LEA RBP,[RSP + -0x10]
00e901f5  e820445eff              CALL 0x0047461a
00e901fa  488b6d00                MOV RBP,qword ptr [RBP]
00e901fe  488d0d3b63c600          LEA RCX,[0x1af6540]
00e90205  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e9020d  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e90215  48c784240802000085270000  MOV qword ptr [RSP + 0x208],0x2785
00e90221  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e90229  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e90231  488b02                  MOV RAX,qword ptr [RDX]
00e90234  ffd0                    CALL RAX
00e90236  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e9023e  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e90246  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e9024e  4881c4c00d0000          ADD RSP,0xdc0
00e90255  5d                      POP RBP
00e90256  c3                      RET
00e90257  488b1d3a213d01          MOV RBX,qword ptr [0x02262398]
00e9025e  488d055bf00f00          LEA RAX,[0xf8f2c0]
00e90265  b986270000              MOV ECX,0x2786
00e9026a  e8d16258ff              CALL 0x00416540
00e9026f  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e90273  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e9027b  488b30                  MOV RSI,qword ptr [RAX]
00e9027e  4889b424f0020000        MOV qword ptr [RSP + 0x2f0],RSI
00e90286  488d0593171300          LEA RAX,[0xfc1a20]
00e9028d  e8ee2058ff              CALL 0x00412380
00e90292  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e9029a  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9029e  833d3b93400100          CMP dword ptr [0x022995e0],0x0
00e902a5  750a                    JNZ 0x00e902b1
00e902a7  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e902af  eb10                    JMP 0x00e902c1
00e902b1  e8ea395eff              CALL 0x00473ca0
00e902b6  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e902be  49890b                  MOV qword ptr [R11],RCX
00e902c1  488908                  MOV qword ptr [RAX],RCX
00e902c4  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e902cc  48898c24280f0000        MOV qword ptr [RSP + 0xf28],RCX
00e902d4  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e902dc  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e902e4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e902e9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e902ee  e827435eff              CALL 0x0047461a
00e902f3  488b6d00                MOV RBP,qword ptr [RBP]
00e902f7  488d0d4262c600          LEA RCX,[0x1af6540]
00e902fe  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e90306  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e9030e  48c784240802000086270000  MOV qword ptr [RSP + 0x208],0x2786
00e9031a  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e90322  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e9032a  488b02                  MOV RAX,qword ptr [RDX]
00e9032d  ffd0                    CALL RAX
00e9032f  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e90337  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e9033f  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e90347  4881c4c00d0000          ADD RSP,0xdc0
00e9034e  5d                      POP RBP
00e9034f  c3                      RET
00e90350  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e90358  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e90360  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e90368  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e90370  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e90379  0f1f8000000000          NOP dword ptr [RAX]
00e90380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9038a  e88b425eff              CALL 0x0047461a
00e9038f  488b6d00                MOV RBP,qword ptr [RBP]
00e90393  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e9039c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e903a8  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e903b0  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e903b8  488b02                  MOV RAX,qword ptr [RDX]
00e903bb  ffd0                    CALL RAX
00e903bd  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e903c5  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e903cd  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e903d5  4881c4c00d0000          ADD RSP,0xdc0
00e903dc  5d                      POP RBP
00e903dd  c3                      RET
00e903e0  4d85c9                  TEST R9,R9
00e903e3  0f847a050000            JZ 0x00e90963
00e903e9  4c898c2460020000        MOV qword ptr [RSP + 0x260],R9
00e903f1  4c89942418030000        MOV qword ptr [RSP + 0x318],R10
00e903f9  4883bc24d80d000006      CMP qword ptr [RSP + 0xdd8],0x6
00e90402  7c27                    JL 0x00e9042b
00e90404  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e9040c  488d1df3202600          LEA RBX,[0x10f2506]
00e90413  b906000000              MOV ECX,0x6
00e90418  e8637357ff              CALL 0x00407780
00e9041d  0f1f00                  NOP dword ptr [RAX]
00e90420  84c0                    TEST AL,AL
00e90422  7407                    JZ 0x00e9042b
00e90424  ba01000000              MOV EDX,0x1
00e90429  eb27                    JMP 0x00e90452
00e9042b  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e90433  488b9c24d80d0000        MOV RBX,qword ptr [RSP + 0xdd8]
00e9043b  488d0dca202600          LEA RCX,[0x10f250c]
00e90442  bf06000000              MOV EDI,0x6
00e90447  e8b44d68ff              CALL 0x00515200
00e9044c  4885c0                  TEST RAX,RAX
00e9044f  0f9dc2                  SETGE DL
00e90452  84d2                    TEST DL,DL
00e90454  0f840b010000            JZ 0x00e90565
00e9045a  488bbc24d00d0000        MOV RDI,qword ptr [RSP + 0xdd0]
00e90462  488bb424d80d0000        MOV RSI,qword ptr [RSP + 0xdd8]
00e9046a  488b842480100000        MOV RAX,qword ptr [RSP + 0x1080]
00e90472  488b9c2488100000        MOV RBX,qword ptr [RSP + 0x1088]
00e9047a  488b8c2490100000        MOV RCX,qword ptr [RSP + 0x1090]
00e90482  e8d9e4fcff              CALL 0x00e5e960
00e90487  488dbc2478060000        LEA RDI,[RSP + 0x678]
00e9048f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e90498  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e904a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e904a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e904aa  e88e3e5eff              CALL 0x0047433d
00e904af  488b6d00                MOV RBP,qword ptr [RBP]
00e904b3  488b942480100000        MOV RDX,qword ptr [RSP + 0x1080]
00e904bb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e904bf  4c8b4a20                MOV R9,qword ptr [RDX + 0x20]
00e904c3  4d8b4020                MOV R8,qword ptr [R8 + 0x20]
00e904c7  488b8c2490100000        MOV RCX,qword ptr [RSP + 0x1090]
00e904cf  4889c7                  MOV RDI,RAX
00e904d2  4889de                  MOV RSI,RBX
00e904d5  4c89c8                  MOV RAX,R9
00e904d8  488b9c2488100000        MOV RBX,qword ptr [RSP + 0x1088]
00e904e0  41ffd0                  CALL R8
00e904e3  488dbc2478060000        LEA RDI,[RSP + 0x678]
00e904eb  4889e6                  MOV RSI,RSP
00e904ee  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e904f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e90500  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90505  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9050a  e819415eff              CALL 0x00474628
00e9050f  488b6d00                MOV RBP,qword ptr [RBP]
00e90513  488dbc2438050000        LEA RDI,[RSP + 0x538]
00e9051b  488db42478060000        LEA RSI,[RSP + 0x678]
00e90523  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90528  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9052d  e8f6405eff              CALL 0x00474628
00e90532  488b6d00                MOV RBP,qword ptr [RBP]
00e90536  488b942418060000        MOV RDX,qword ptr [RSP + 0x618]
00e9053e  6690                    NOP
00e90540  4885d2                  TEST RDX,RDX
00e90543  7e12                    JLE 0x00e90557
00e90545  4989d2                  MOV R10,RDX
00e90548  48c1ea3f                SHR RDX,0x3f
00e9054c  4c01d2                  ADD RDX,R10
00e9054f  48d1fa                  SAR RDX,0x1
00e90552  e963010000              JMP 0x00e906ba
00e90557  baf4010000              MOV EDX,0x1f4
00e9055c  0f1f4000                NOP dword ptr [RAX]
00e90560  e955010000              JMP 0x00e906ba
00e90565  440f11bc24d8030000      MOVUPS xmmword ptr [RSP + 0x3d8],XMM15
00e9056e  440f11bc24e8030000      MOVUPS xmmword ptr [RSP + 0x3e8],XMM15
00e90577  440f11bc24f8030000      MOVUPS xmmword ptr [RSP + 0x3f8],XMM15
00e90580  488dbc2468040000        LEA RDI,[RSP + 0x468]
00e90588  488d7fd0                LEA RDI,[RDI + -0x30]
00e9058c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90591  488d6c24f0              LEA RBP,[RSP + -0x10]
00e90596  e8c73d5eff              CALL 0x00474362
00e9059b  488b6d00                MOV RBP,qword ptr [RBP]
00e9059f  488d842468040000        LEA RAX,[RSP + 0x468]
00e905a7  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e905af  e84ca05cff              CALL 0x0045a600
00e905b4  898424e4030000          MOV dword ptr [RSP + 0x3e4],EAX
00e905bb  488dbc24b80b0000        LEA RDI,[RSP + 0xbb8]
00e905c3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e905c8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e905cd  e8263d5eff              CALL 0x004742f8
00e905d2  488b6d00                MOV RBP,qword ptr [RBP]
00e905d6  e8856be8ff              CALL 0x00d17160
00e905db  488dbc24b80b0000        LEA RDI,[RSP + 0xbb8]
00e905e3  4889e6                  MOV RSI,RSP
00e905e6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e905eb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e905f0  e88b3f5eff              CALL 0x00474580
00e905f5  488b6d00                MOV RBP,qword ptr [RBP]
00e905f9  488dbc24b8090000        LEA RDI,[RSP + 0x9b8]
00e90601  488db424b80b0000        LEA RSI,[RSP + 0xbb8]
00e90609  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9060e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e90613  e8683f5eff              CALL 0x00474580
00e90618  488b6d00                MOV RBP,qword ptr [RBP]
00e9061c  0f1f4000                NOP dword ptr [RAX]
00e90620  4885c0                  TEST RAX,RAX
00e90623  740a                    JZ 0x00e9062f
00e90625  488d9424d8030000        LEA RDX,[RSP + 0x3d8]
00e9062d  eb23                    JMP 0x00e90652
00e9062f  488b9c24500a0000        MOV RBX,qword ptr [RSP + 0xa50]
00e90637  488d05c2be0f00          LEA RAX,[0xf8c500]
00e9063e  488d0d91a82600          LEA RCX,[0x10faed6]
00e90645  bf0d000000              MOV EDI,0xd
00e9064a  e8717058ff              CALL 0x004176c0
00e9064f  488b10                  MOV RDX,qword ptr [RAX]
00e90652  4889942420030000        MOV qword ptr [RSP + 0x320],RDX
00e9065a  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e90662  488bbc24d80d0000        MOV RDI,qword ptr [RSP + 0xdd8]
00e9066a  488d05cfbd0f00          LEA RAX,[0xf8c440]
00e90671  4889d3                  MOV RBX,RDX
00e90674  e8477058ff              CALL 0x004176c0
00e90679  48833800                CMP qword ptr [RAX],0x0
00e9067d  7f07                    JG 0x00e90686
00e9067f  baf4010000              MOV EDX,0x1f4
00e90684  eb34                    JMP 0x00e906ba
00e90686  488b8c24d00d0000        MOV RCX,qword ptr [RSP + 0xdd0]
00e9068e  488bbc24d80d0000        MOV RDI,qword ptr [RSP + 0xdd8]
00e90696  488d05a3bd0f00          LEA RAX,[0xf8c440]
00e9069d  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00e906a5  e8167058ff              CALL 0x004176c0
00e906aa  488b10                  MOV RDX,qword ptr [RAX]
00e906ad  4889d6                  MOV RSI,RDX
00e906b0  48c1ea3f                SHR RDX,0x3f
00e906b4  4801f2                  ADD RDX,RSI
00e906b7  48d1fa                  SAR RDX,0x1
00e906ba  488b842480100000        MOV RAX,qword ptr [RSP + 0x1080]
00e906c2  488b9c2488100000        MOV RBX,qword ptr [RSP + 0x1088]
00e906ca  488b8c2490100000        MOV RCX,qword ptr [RSP + 0x1090]
00e906d2  488bbc2418030000        MOV RDI,qword ptr [RSP + 0x318]
00e906da  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e906e2  4c8b842410030000        MOV R8,qword ptr [RSP + 0x310]
00e906ea  4989d1                  MOV R9,RDX
00e906ed  e80e1b0000              CALL 0x00e92200
00e906f2  4885db                  TEST RBX,RBX
00e906f5  0f84e8010000            JZ 0x00e908e3
00e906fb  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e90703  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e9070b  488b842488100000        MOV RAX,qword ptr [RSP + 0x1088]
00e90713  488b9c2490100000        MOV RBX,qword ptr [RSP + 0x1090]
00e9071b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e90720  e89b6de8ff              CALL 0x00d174c0
00e90725  84c0                    TEST AL,AL
00e90727  7534                    JNZ 0x00e9075d
00e90729  488b942488100000        MOV RDX,qword ptr [RSP + 0x1088]
00e90731  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e90738  488b842490100000        MOV RAX,qword ptr [RSP + 0x1090]
00e90740  488d1d48032700          LEA RBX,[0x1100a8f]
00e90747  b912000000              MOV ECX,0x12
00e9074c  488d3dad9d0a00          LEA RDI,[0xf3a500]
00e90753  488d3566233801          LEA RSI,[0x2212ac0]
00e9075a  41ffd0                  CALL R8
00e9075d  488b842488100000        MOV RAX,qword ptr [RSP + 0x1088]
00e90765  488b9c2490100000        MOV RBX,qword ptr [RSP + 0x1090]
00e9076d  e82ea5e8ff              CALL 0x00d1aca0
00e90772  4885db                  TEST RBX,RBX
00e90775  0f85ea000000            JNZ 0x00e90865
00e9077b  4883bc24e80d000000      CMP qword ptr [RSP + 0xde8],0x0
00e90784  0f84d0000000            JZ 0x00e9085a
00e9078a  488b9424e00d0000        MOV RDX,qword ptr [RSP + 0xde0]
00e90792  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e90797  0f85b6000000            JNZ 0x00e90853
00e9079d  4c8b02                  MOV R8,qword ptr [RDX]
00e907a0  41813873797374          CMP dword ptr [R8],0x74737973
00e907a7  0f859f000000            JNZ 0x00e9084c
00e907ad  6641817804656d          CMP word ptr [R8 + 0x4],0x6d65
00e907b4  0f858b000000            JNZ 0x00e90845
00e907ba  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e907be  6690                    NOP
00e907c0  4d85c0                  TEST R8,R8
00e907c3  746a                    JZ 0x00e9082f
00e907c5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e907c9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e907cd  4181f9b8cd7807          CMP R9D,0x778cdb8
00e907d4  7438                    JZ 0x00e9080e
00e907d6  4181f976de990d          CMP R9D,0xd99de76
00e907dd  7526                    JNZ 0x00e90805
00e907df  4c8d0dfa970900          LEA R9,[0xf29fe0]
00e907e6  4d39c8                  CMP R8,R9
00e907e9  754b                    JNZ 0x00e90836
00e907eb  4c8b02                  MOV R8,qword ptr [RDX]
00e907ee  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e907f2  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e907fa  31c0                    XOR EAX,EAX
00e907fc  31c9                    XOR ECX,ECX
00e907fe  31db                    XOR EBX,EBX
00e90800  e9d1120000              JMP 0x00e91ad6
00e90805  4c8d0dd4970900          LEA R9,[0xf29fe0]
00e9080c  eb28                    JMP 0x00e90836
00e9080e  488d35ab9c0a00          LEA RSI,[0xf3a4c0]
00e90815  4939f0                  CMP R8,RSI
00e90818  750c                    JNZ 0x00e90826
00e9081a  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e9081e  488b12                  MOV RDX,qword ptr [RDX]
00e90821  e9250f0000              JMP 0x00e9174b
00e90826  4c8d0db3970900          LEA R9,[0xf29fe0]
00e9082d  eb07                    JMP 0x00e90836
00e9082f  4c8d0daa970900          LEA R9,[0xf29fe0]
00e90836  4531c0                  XOR R8D,R8D
00e90839  31d2                    XOR EDX,EDX
00e9083b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e90840  e9060f0000              JMP 0x00e9174b
00e90845  31c0                    XOR EAX,EAX
00e90847  e997010000              JMP 0x00e909e3
00e9084c  31c0                    XOR EAX,EAX
00e9084e  e990010000              JMP 0x00e909e3
00e90853  31c0                    XOR EAX,EAX
00e90855  e989010000              JMP 0x00e909e3
00e9085a  31c0                    XOR EAX,EAX
00e9085c  0f1f4000                NOP dword ptr [RAX]
00e90860  e97e010000              JMP 0x00e909e3
00e90865  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e9086d  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e90875  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e9087d  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e90885  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9088a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9088f  e8863d5eff              CALL 0x0047461a
00e90894  488b6d00                MOV RBP,qword ptr [RBP]
00e90898  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e908a1  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e908ad  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e908b5  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e908bd  488b02                  MOV RAX,qword ptr [RDX]
00e908c0  ffd0                    CALL RAX
00e908c2  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e908ca  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e908d2  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e908da  4881c4c00d0000          ADD RSP,0xdc0
00e908e1  5d                      POP RBP
00e908e2  c3                      RET
00e908e3  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e908eb  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e908f3  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e908fb  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e90903  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90908  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9090d  e8083d5eff              CALL 0x0047461a
00e90912  488b6d00                MOV RBP,qword ptr [RBP]
00e90916  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e9091f  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e9092b  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e90933  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e9093b  488b02                  MOV RAX,qword ptr [RDX]
00e9093e  6690                    NOP
00e90940  ffd0                    CALL RAX
00e90942  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e9094a  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e90952  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e9095a  4881c4c00d0000          ADD RSP,0xdc0
00e90961  5d                      POP RBP
00e90962  c3                      RET
00e90963  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e9096b  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e90973  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e9097b  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e90983  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90988  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9098d  e8883c5eff              CALL 0x0047461a
00e90992  488b6d00                MOV RBP,qword ptr [RBP]
00e90996  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e9099f  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e909ab  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e909b3  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e909bb  488b02                  MOV RAX,qword ptr [RDX]
00e909be  6690                    NOP
00e909c0  ffd0                    CALL RAX
00e909c2  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e909ca  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e909d2  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e909da  4881c4c00d0000          ADD RSP,0xdc0
00e909e1  5d                      POP RBP
00e909e2  c3                      RET
00e909e3  488b9424e80d0000        MOV RDX,qword ptr [RSP + 0xde8]
00e909eb  4885d2                  TEST RDX,RDX
00e909ee  0f84c0000000            JZ 0x00e90ab4
00e909f4  4c8b8424e00d0000        MOV R8,qword ptr [RSP + 0xde0]
00e909fc  486bd270                IMUL RDX,RDX,0x70
00e90a00  4e8b4c0298              MOV R9,qword ptr [RDX + R8*0x1 + -0x68]
00e90a05  4e8b540290              MOV R10,qword ptr [RDX + R8*0x1 + -0x70]
00e90a0a  4983f904                CMP R9,0x4
00e90a0e  0f85a0000000            JNZ 0x00e90ab4
00e90a14  41813a75736572          CMP dword ptr [R10],0x72657375
00e90a1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e90a20  0f858e000000            JNZ 0x00e90ab4
00e90a26  88842406020000          MOV byte ptr [RSP + 0x206],AL
00e90a2d  4e8b4c02a0              MOV R9,qword ptr [RDX + R8*0x1 + -0x60]
00e90a32  4a8b5402a8              MOV RDX,qword ptr [RDX + R8*0x1 + -0x58]
00e90a37  4d85c9                  TEST R9,R9
00e90a3a  7467                    JZ 0x00e90aa3
00e90a3c  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e90a40  4181f8b8cd7807          CMP R8D,0x778cdb8
00e90a47  7439                    JZ 0x00e90a82
00e90a49  4181f876de990d          CMP R8D,0xd99de76
00e90a50  7526                    JNZ 0x00e90a78
00e90a52  4c8d0587950900          LEA R8,[0xf29fe0]
00e90a59  4d39c1                  CMP R9,R8
00e90a5c  754c                    JNZ 0x00e90aaa
00e90a5e  4c8b0a                  MOV R9,qword ptr [RDX]
00e90a61  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e90a65  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e90a6d  31c9                    XOR ECX,ECX
00e90a6f  31db                    XOR EBX,EBX
00e90a71  31f6                    XOR ESI,ESI
00e90a73  e9c80a0000              JMP 0x00e91540
00e90a78  4c8d0561950900          LEA R8,[0xf29fe0]
00e90a7f  90                      NOP
00e90a80  eb28                    JMP 0x00e90aaa
00e90a82  488d35379a0a00          LEA RSI,[0xf3a4c0]
00e90a89  4939f1                  CMP R9,RSI
00e90a8c  750c                    JNZ 0x00e90a9a
00e90a8e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e90a92  488b12                  MOV RDX,qword ptr [RDX]
00e90a95  e9eb060000              JMP 0x00e91185
00e90a9a  4c8d053f950900          LEA R8,[0xf29fe0]
00e90aa1  eb07                    JMP 0x00e90aaa
00e90aa3  4c8d0536950900          LEA R8,[0xf29fe0]
00e90aaa  4531c0                  XOR R8D,R8D
00e90aad  31d2                    XOR EDX,EDX
00e90aaf  e9d1060000              JMP 0x00e91185
00e90ab4  88842406020000          MOV byte ptr [RSP + 0x206],AL
00e90abb  488dbc24b80b0000        LEA RDI,[RSP + 0xbb8]
00e90ac3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90ac8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e90acd  e826385eff              CALL 0x004742f8
00e90ad2  488b6d00                MOV RBP,qword ptr [RBP]
00e90ad6  e88566e8ff              CALL 0x00d17160
00e90adb  488dbc24b80b0000        LEA RDI,[RSP + 0xbb8]
00e90ae3  4889e6                  MOV RSI,RSP
00e90ae6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90aeb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e90af0  e88b3a5eff              CALL 0x00474580
00e90af5  488b6d00                MOV RBP,qword ptr [RBP]
00e90af9  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e90b01  488db424b80b0000        LEA RSI,[RSP + 0xbb8]
00e90b09  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90b0e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e90b13  e8683a5eff              CALL 0x00474580
00e90b18  488b6d00                MOV RBP,qword ptr [RBP]
00e90b1c  0f1f4000                NOP dword ptr [RAX]
00e90b20  4885c0                  TEST RAX,RAX
00e90b23  740f                    JZ 0x00e90b34
00e90b25  41baa3030000            MOV R10D,0x3a3
00e90b2b  4c8d0574042b00          LEA R8,[0x1140fa6]
00e90b32  eb28                    JMP 0x00e90b5c
00e90b34  4c8b842410090000        MOV R8,qword ptr [RSP + 0x910]
00e90b3c  4c8b8c2408090000        MOV R9,qword ptr [RSP + 0x908]
00e90b44  4d85c0                  TEST R8,R8
00e90b47  41baa3030000            MOV R10D,0x3a3
00e90b4d  4d0f45d0                CMOVNZ R10,R8
00e90b51  4c8d054e042b00          LEA R8,[0x1140fa6]
00e90b58  4d0f45c1                CMOVNZ R8,R9
00e90b5c  440fb68c2406020000      MOVZX R9D,byte ptr [RSP + 0x206]
00e90b65  4584c9                  TEST R9B,R9B
00e90b68  0f8587020000            JNZ 0x00e90df5
00e90b6e  4c89942458020000        MOV qword ptr [RSP + 0x258],R10
00e90b76  4c89842408030000        MOV qword ptr [RSP + 0x308],R8
00e90b7e  4883bc24e80d000000      CMP qword ptr [RSP + 0xde8],0x0
00e90b87  0f8499000000            JZ 0x00e90c26
00e90b8d  488b9424e00d0000        MOV RDX,qword ptr [RSP + 0xde0]
00e90b95  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e90b9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e90ba0  0f8580000000            JNZ 0x00e90c26
00e90ba6  4c8b0a                  MOV R9,qword ptr [RDX]
00e90ba9  41813973797374          CMP dword ptr [R9],0x74737973
00e90bb0  7574                    JNZ 0x00e90c26
00e90bb2  6641817904656d          CMP word ptr [R9 + 0x4],0x6d65
00e90bb9  756b                    JNZ 0x00e90c26
00e90bbb  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e90bbf  90                      NOP
00e90bc0  4d85c9                  TEST R9,R9
00e90bc3  7458                    JZ 0x00e90c1d
00e90bc5  458b5910                MOV R11D,dword ptr [R9 + 0x10]
00e90bc9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e90bcd  4181fbb8cd7807          CMP R11D,0x778cdb8
00e90bd4  742f                    JZ 0x00e90c05
00e90bd6  4181fb76de990d          CMP R11D,0xd99de76
00e90bdd  753e                    JNZ 0x00e90c1d
00e90bdf  4c8d1dfa930900          LEA R11,[0xf29fe0]
00e90be6  4d39d9                  CMP R9,R11
00e90be9  7532                    JNZ 0x00e90c1d
00e90beb  4c8b0a                  MOV R9,qword ptr [RDX]
00e90bee  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e90bf2  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e90bfa  31c0                    XOR EAX,EAX
00e90bfc  31c9                    XOR ECX,ECX
00e90bfe  31db                    XOR EBX,EBX
00e90c00  e967030000              JMP 0x00e90f6c
00e90c05  488d0db4980a00          LEA RCX,[0xf3a4c0]
00e90c0c  4939c9                  CMP R9,RCX
00e90c0f  750c                    JNZ 0x00e90c1d
00e90c11  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e90c15  488b12                  MOV RDX,qword ptr [RDX]
00e90c18  e961020000              JMP 0x00e90e7e
00e90c1d  31f6                    XOR ESI,ESI
00e90c1f  31d2                    XOR EDX,EDX
00e90c21  e958020000              JMP 0x00e90e7e
00e90c26  440f11bc2498030000      MOVUPS xmmword ptr [RSP + 0x398],XMM15
00e90c2f  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e90c37  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e90c3f  90                      NOP
00e90c40  e8dbf057ff              CALL 0x0040fd20
00e90c45  488d0d74980a00          LEA RCX,[0xf3a4c0]
00e90c4c  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e90c54  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e90c5c  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e90c64  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e90c6c  bf01000000              MOV EDI,0x1
00e90c71  4889fe                  MOV RSI,RDI
00e90c74  488d8c2498030000        LEA RCX,[RSP + 0x398]
00e90c7c  0f1f4000                NOP dword ptr [RAX]
00e90c80  e83bf566ff              CALL 0x005001c0
00e90c85  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e90c8d  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e90c95  b901000000              MOV ECX,0x1
00e90c9a  488d057f741d00          LEA RAX,[0x1068120]
00e90ca1  4889cb                  MOV RBX,RCX
00e90ca4  e857495cff              CALL 0x00455600
00e90ca9  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e90cb1  833d2889400100          CMP dword ptr [0x022995e0],0x0
00e90cb8  740e                    JZ 0x00e90cc8
00e90cba  488b08                  MOV RCX,qword ptr [RAX]
00e90cbd  0f1f00                  NOP dword ptr [RAX]
00e90cc0  e8db2f5eff              CALL 0x00473ca0
00e90cc5  49890b                  MOV qword ptr [R11],RCX
00e90cc8  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e90cd0  488d0d3b182600          LEA RCX,[0x10f2512]
00e90cd7  488908                  MOV qword ptr [RAX],RCX
00e90cda  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e90ce2  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e90cea  e831f057ff              CALL 0x0040fd20
00e90cef  488d0dca970a00          LEA RCX,[0xf3a4c0]
00e90cf6  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e90cfe  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e90d02  833dd788400100          CMP dword ptr [0x022995e0],0x0
00e90d09  7410                    JZ 0x00e90d1b
00e90d0b  e8b02f5eff              CALL 0x00473cc0
00e90d10  498903                  MOV qword ptr [R11],RAX
00e90d13  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e90d17  4d894308                MOV qword ptr [R11 + 0x8],R8
00e90d1b  48894218                MOV qword ptr [RDX + 0x18],RAX
00e90d1f  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00e90d27  4c8d4301                LEA R8,[RBX + 0x1]
00e90d2b  488bbc24e00d0000        MOV RDI,qword ptr [RSP + 0xde0]
00e90d33  4983f801                CMP R8,0x1
00e90d37  7709                    JA 0x00e90d42
00e90d39  b901000000              MOV ECX,0x1
00e90d3e  6690                    NOP
00e90d40  eb40                    JMP 0x00e90d82
00e90d42  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00e90d4a  4889bc2468030000        MOV qword ptr [RSP + 0x368],RDI
00e90d52  4889d0                  MOV RAX,RDX
00e90d55  b901000000              MOV ECX,0x1
00e90d5a  4889df                  MOV RDI,RBX
00e90d5d  488d35bc731d00          LEA RSI,[0x1068120]
00e90d64  4c89c3                  MOV RBX,R8
00e90d67  e874495cff              CALL 0x004556e0
00e90d6c  488bbc2468030000        MOV RDI,qword ptr [RSP + 0x368]
00e90d74  4989d8                  MOV R8,RBX
00e90d77  4889c2                  MOV RDX,RAX
00e90d7a  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e90d82  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e90d8a  4c898424b0020000        MOV qword ptr [RSP + 0x2b0],R8
00e90d92  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e90d9a  4d8d48ff                LEA R9,[R8 + -0x1]
00e90d9e  4c8d51ff                LEA R10,[RCX + -0x1]
00e90da2  49f7da                  NEG R10
00e90da5  49c1fa3f                SAR R10,0x3f
00e90da9  4183e270                AND R10D,0x70
00e90dad  4901d2                  ADD R10,RDX
00e90db0  488d0569731d00          LEA RAX,[0x1068120]
00e90db7  4889de                  MOV RSI,RBX
00e90dba  4c89d3                  MOV RBX,R10
00e90dbd  4c89c9                  MOV RCX,R9
00e90dc0  e89b7e58ff              CALL 0x00418c60
00e90dc5  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e90dcd  48899424e00d0000        MOV qword ptr [RSP + 0xde0],RDX
00e90dd5  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e90ddd  48899424e80d0000        MOV qword ptr [RSP + 0xde8],RDX
00e90de5  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e90ded  48899424f00d0000        MOV qword ptr [RSP + 0xdf0],RDX
00e90df5  488b8424d00d0000        MOV RAX,qword ptr [RSP + 0xdd0]
00e90dfd  48898424280f0000        MOV qword ptr [RSP + 0xf28],RAX
00e90e05  488dbc24300f0000        LEA RDI,[RSP + 0xf30]
00e90e0d  488db424d80d0000        LEA RSI,[RSP + 0xdd8]
00e90e15  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e90e1e  6690                    NOP
00e90e20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e90e25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e90e2a  e8eb375eff              CALL 0x0047461a
00e90e2f  488b6d00                MOV RBP,qword ptr [RBP]
00e90e33  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00e90e3c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00e90e48  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e90e50  488b9424b80d0000        MOV RDX,qword ptr [RSP + 0xdb8]
00e90e58  488b02                  MOV RAX,qword ptr [RDX]
00e90e5b  ffd0                    CALL RAX
00e90e5d  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e90e65  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e90e6d  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e90e75  4881c4c00d0000          ADD RSP,0xdc0
00e90e7c  5d                      POP RBP
00e90e7d  c3                      RET
00e90e7e  4889b42468020000        MOV qword ptr [RSP + 0x268],RSI
00e90e86  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00e90e8e  440f11bc2498030000      MOVUPS xmmword ptr [RSP + 0x398],XMM15
00e90e97  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e90e9f  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e90ea7  e874ee57ff              CALL 0x0040fd20
00e90eac  488d0d0d960a00          LEA RCX,[0xf3a4c0]
00e90eb3  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e90ebb  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e90ec3  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e90ecb  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e90ed3  bf01000000              MOV EDI,0x1
00e90ed8  4889fe                  MOV RSI,RDI
00e90edb  488d8c2498030000        LEA RCX,[RSP + 0x398]
00e90ee3  e8d8f266ff              CALL 0x005001c0
00e90ee8  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e90ef0  488d3d01cac500          LEA RDI,[0x1aed8f8]
00e90ef7  be01000000              MOV ESI,0x1
00e90efc  4989c0                  MOV R8,RAX
00e90eff  4989d9                  MOV R9,RBX
00e90f02  31c0                    XOR EAX,EAX
00e90f04  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00e90f0c  e80f865cff              CALL 0x00459520
00e90f11  e80aee57ff              CALL 0x0040fd20
00e90f16  4883bc24e80d000000      CMP qword ptr [RSP + 0xde8],0x0
00e90f1f  90                      NOP
00e90f20  7637                    JBE 0x00e90f59
00e90f22  488b8c24e00d0000        MOV RCX,qword ptr [RSP + 0xde0]
00e90f2a  488d1d8f950a00          LEA RBX,[0xf3a4c0]
00e90f31  48895910                MOV qword ptr [RCX + 0x10],RBX
00e90f35  833da486400100          CMP dword ptr [0x022995e0],0x0
00e90f3c  7412                    JZ 0x00e90f50
00e90f3e  6690                    NOP
00e90f40  e87b2d5eff              CALL 0x00473cc0
00e90f45  498903                  MOV qword ptr [R11],RAX
00e90f48  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00e90f4c  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e90f50  48894118                MOV qword ptr [RCX + 0x18],RAX
00e90f54  e99cfeffff              JMP 0x00e90df5
00e90f59  31c0                    XOR EAX,EAX
00e90f5b  4889c1                  MOV RCX,RAX
00e90f5e  6690                    NOP
00e90f60  e8fb305eff              CALL 0x00474060
00e90f65  4983c110                ADD R9,0x10
00e90f69  48ffc0                  INC RAX
00e90f6c  4839d0                  CMP RAX,RDX
00e90f6f  0f8d20010000            JGE 0x00e91095
00e90f75  4d8b19                  MOV R11,qword ptr [R9]
00e90f78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e90f80  4d85db                  TEST R11,R11
00e90f83  0f8400010000            JZ 0x00e91089
00e90f89  4c898c2470030000        MOV qword ptr [RSP + 0x370],R9
00e90f91  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e90f99  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e90f9d  4d8b6908                MOV R13,qword ptr [R9 + 0x8]
00e90fa1  4181fcb8cd7807          CMP R12D,0x778cdb8
00e90fa8  7561                    JNZ 0x00e9100b
00e90faa  4c8d250f950a00          LEA R12,[0xf3a4c0]
00e90fb1  4d39e3                  CMP R11,R12
00e90fb4  7549                    JNZ 0x00e90fff
00e90fb6  498b7d00                MOV RDI,qword ptr [R13]
00e90fba  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e90fbe  31c0                    XOR EAX,EAX
00e90fc0  e8bb845cff              CALL 0x00459480
00e90fc5  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e90fcd  4c8b842408030000        MOV R8,qword ptr [RSP + 0x308]
00e90fd5  4c8b8c2470030000        MOV R9,qword ptr [RSP + 0x370]
00e90fdd  4c8b942458020000        MOV R10,qword ptr [RSP + 0x258]
00e90fe5  4c8d2514b80f00          LEA R12,[0xf8c800]
00e90fec  4889d9                  MOV RCX,RBX
00e90fef  4889c3                  MOV RBX,RAX
00e90ff2  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e90ffa  e966ffffff              JMP 0x00e90f65
00e90fff  4c8d25fab70f00          LEA R12,[0xf8c800]
00e91006  e95affffff              JMP 0x00e90f65
00e9100b  4181fca495a138          CMP R12D,0x38a195a4
00e91012  7569                    JNZ 0x00e9107d
00e91014  4c8d25e5b70f00          LEA R12,[0xf8c800]
00e9101b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e91020  4d39e3                  CMP R11,R12
00e91023  0f853cffffff            JNZ 0x00e90f65
00e91029  48899c2428030000        MOV qword ptr [RSP + 0x328],RBX
00e91031  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e91039  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e91041  488d7fe0                LEA RDI,[RDI + -0x20]
00e91045  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9104a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9104f  e837335eff              CALL 0x0047438b
00e91054  488b6d00                MOV RBP,qword ptr [RBP]
00e91058  4c89e0                  MOV RAX,R12
00e9105b  4c89eb                  MOV RBX,R13
00e9105e  488d8c2408040000        LEA RCX,[RSP + 0x408]
00e91066  e8553158ff              CALL 0x004141c0
00e9106b  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e91073  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e9107b  eb58                    JMP 0x00e910d5
00e9107d  4c8d257cb70f00          LEA R12,[0xf8c800]
00e91084  e9dcfeffff              JMP 0x00e90f65
00e91089  4c8d2570b70f00          LEA R12,[0xf8c800]
00e91090  e9d0feffff              JMP 0x00e90f65
00e91095  4889ce                  MOV RSI,RCX
00e91098  4889da                  MOV RDX,RBX
00e9109b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e910a0  e9d9fdffff              JMP 0x00e90e7e
00e910a5  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e910ad  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e910b5  488d842408040000        LEA RAX,[RSP + 0x408]
00e910bd  0f1f00                  NOP dword ptr [RAX]
00e910c0  e89b3358ff              CALL 0x00414460
00e910c5  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e910cd  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e910d5  4883bc240804000000      CMP qword ptr [RSP + 0x408],0x0
00e910de  6690                    NOP
00e910e0  7465                    JZ 0x00e91147
00e910e2  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e910ea  4c8b02                  MOV R8,qword ptr [RDX]
00e910ed  4d85c0                  TEST R8,R8
00e910f0  744a                    JZ 0x00e9113c
00e910f2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e910fa  752e                    JNZ 0x00e9112a
00e910fc  4c8d0dbd930a00          LEA R9,[0xf3a4c0]
00e91103  4d39c8                  CMP R8,R9
00e91106  7529                    JNZ 0x00e91131
00e91108  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9110c  488b3a                  MOV RDI,qword ptr [RDX]
00e9110f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e91113  4889cb                  MOV RBX,RCX
00e91116  4889c1                  MOV RCX,RAX
00e91119  31c0                    XOR EAX,EAX
00e9111b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e91120  e85b835cff              CALL 0x00459480
00e91125  e97bffffff              JMP 0x00e910a5
00e9112a  4c8d0d8f930a00          LEA R9,[0xf3a4c0]
00e91131  4889c3                  MOV RBX,RAX
00e91134  4889c8                  MOV RAX,RCX
00e91137  e969ffffff              JMP 0x00e910a5
00e9113c  4889c3                  MOV RBX,RAX
00e9113f  4889c8                  MOV RAX,RCX
00e91142  e95effffff              JMP 0x00e910a5
00e91147  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e9114f  4c8b842408030000        MOV R8,qword ptr [RSP + 0x308]
00e91157  4c8b8c2470030000        MOV R9,qword ptr [RSP + 0x370]
00e9115f  4c8b942458020000        MOV R10,qword ptr [RSP + 0x258]
00e91167  4c8d2592b60f00          LEA R12,[0xf8c800]
00e9116e  4889cb                  MOV RBX,RCX
00e91171  4889c1                  MOV RCX,RAX
00e91174  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e9117c  0f1f4000                NOP dword ptr [RAX]
00e91180  e9e0fdffff              JMP 0x00e90f65
00e91185  4889d0                  MOV RAX,RDX
00e91188  4c89c3                  MOV RBX,R8
00e9118b  488d0dc69d2600          LEA RCX,[0x10faf58]
00e91192  bf0d000000              MOV EDI,0xd
00e91197  e8644068ff              CALL 0x00515200
00e9119c  0f1f4000                NOP dword ptr [RAX]
00e911a0  4885c0                  TEST RAX,RAX
00e911a3  0f8cbd000000            JL 0x00e91266
00e911a9  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00e911b1  488d50ff                LEA RDX,[RAX + -0x1]
00e911b5  4839d0                  CMP RAX,RDX
00e911b8  0f866e030000            JBE 0x00e9152c
00e911be  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e911c6  4c8b9424e00d0000        MOV R10,qword ptr [RSP + 0xde0]
00e911ce  4c6bd870                IMUL R11,RAX,0x70
00e911d2  4c899c24b0020000        MOV qword ptr [RSP + 0x2b0],R11
00e911da  4f8b6413a0              MOV R12,qword ptr [R11 + R10*0x1 + -0x60]
00e911df  4f8b5413a8              MOV R10,qword ptr [R11 + R10*0x1 + -0x58]
00e911e4  4d85e4                  TEST R12,R12
00e911e7  746e                    JZ 0x00e91257
00e911e9  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e911ee  4181fdb8cd7807          CMP R13D,0x778cdb8
00e911f5  7441                    JZ 0x00e91238
00e911f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e91200  4181fd76de990d          CMP R13D,0xd99de76
00e91207  7526                    JNZ 0x00e9122f
00e91209  4c8d2dd08d0900          LEA R13,[0xf29fe0]
00e91210  4d39ec                  CMP R12,R13
00e91213  7549                    JNZ 0x00e9125e
00e91215  4d8b22                  MOV R12,qword ptr [R10]
00e91218  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e9121c  4c899424a8020000        MOV qword ptr [RSP + 0x2a8],R10
00e91224  31c0                    XOR EAX,EAX
00e91226  31c9                    XOR ECX,ECX
00e91228  31db                    XOR EBX,EBX
00e9122a  e9f1000000              JMP 0x00e91320
00e9122f  4c8d2daa8d0900          LEA R13,[0xf29fe0]
00e91236  eb26                    JMP 0x00e9125e
00e91238  4c8d2d81920a00          LEA R13,[0xf3a4c0]
00e9123f  90                      NOP
00e91240  4d39ec                  CMP R12,R13
00e91243  7509                    JNZ 0x00e9124e
00e91245  4d8b6208                MOV R12,qword ptr [R10 + 0x8]
00e91249  4d8b12                  MOV R10,qword ptr [R10]
00e9124c  eb25                    JMP 0x00e91273
00e9124e  4c8d2d8b8d0900          LEA R13,[0xf29fe0]
00e91255  eb07                    JMP 0x00e9125e
00e91257  4c8d2d828d0900          LEA R13,[0xf29fe0]
00e9125e  4531e4                  XOR R12D,R12D
00e91261  4531d2                  XOR R10D,R10D
00e91264  eb0d                    JMP 0x00e91273
00e91266  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00e9126e  e941f8ffff              JMP 0x00e90ab4
00e91273  4c89d0                  MOV RAX,R10
00e91276  4c89e3                  MOV RBX,R12
00e91279  488d0dd89c2600          LEA RCX,[0x10faf58]
00e91280  bf0d000000              MOV EDI,0xd
00e91285  488bb42400030000        MOV RSI,qword ptr [RSP + 0x300]
00e9128d  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e91295  49c7c1ffffffff          MOV R9,-0x1
00e9129c  0f1f4000                NOP dword ptr [RAX]
00e912a0  e8db3668ff              CALL 0x00514980
00e912a5  e876ea57ff              CALL 0x0040fd20
00e912aa  488b8c24e80d0000        MOV RCX,qword ptr [RSP + 0xde8]
00e912b2  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e912ba  4839d1                  CMP RCX,RDX
00e912bd  7646                    JBE 0x00e91305
00e912bf  488b8c24e00d0000        MOV RCX,qword ptr [RSP + 0xde0]
00e912c7  488d15f2910a00          LEA RDX,[0xf3a4c0]
00e912ce  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00e912d6  4889540ba0              MOV qword ptr [RBX + RCX*0x1 + -0x60],RDX
00e912db  833dfe82400100          CMP dword ptr [0x022995e0],0x0
00e912e2  7411                    JZ 0x00e912f5
00e912e4  e8d7295eff              CALL 0x00473cc0
00e912e9  498903                  MOV qword ptr [R11],RAX
00e912ec  488b740ba8              MOV RSI,qword ptr [RBX + RCX*0x1 + -0x58]
00e912f1  49897308                MOV qword ptr [R11 + 0x8],RSI
00e912f5  4889440ba8              MOV qword ptr [RBX + RCX*0x1 + -0x58],RAX
00e912fa  b801000000              MOV EAX,0x1
00e912ff  90                      NOP
00e91300  e9aff7ffff              JMP 0x00e90ab4
00e91305  4889d0                  MOV RAX,RDX
00e91308  e8532d5eff              CALL 0x00474060
00e9130d  4983c410                ADD R12,0x10
00e91311  48ffc0                  INC RAX
00e91314  4c8d2dc58c0900          LEA R13,[0xf29fe0]
00e9131b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e91320  4c39d0                  CMP RAX,R10
00e91323  0f8d28010000            JGE 0x00e91451
00e91329  4d8b3c24                MOV R15,qword ptr [R12]
00e9132d  4d85ff                  TEST R15,R15
00e91330  0f840f010000            JZ 0x00e91445
00e91336  4c89a42470030000        MOV qword ptr [RSP + 0x370],R12
00e9133e  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00e91346  418b7710                MOV ESI,dword ptr [R15 + 0x10]
00e9134a  498b7c2408              MOV RDI,qword ptr [R12 + 0x8]
00e9134f  81feb8cd7807            CMP ESI,0x778cdb8
00e91355  7569                    JNZ 0x00e913c0
00e91357  4c8d2d62910a00          LEA R13,[0xf3a4c0]
00e9135e  6690                    NOP
00e91360  4d39ef                  CMP R15,R13
00e91363  754b                    JNZ 0x00e913b0
00e91365  488b17                  MOV RDX,qword ptr [RDI]
00e91368  488b7708                MOV RSI,qword ptr [RDI + 0x8]
00e9136c  31c0                    XOR EAX,EAX
00e9136e  4889d7                  MOV RDI,RDX
00e91371  e80a815cff              CALL 0x00459480
00e91376  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e9137e  4c8b9424a8020000        MOV R10,qword ptr [RSP + 0x2a8]
00e91386  4c8b9c24b0020000        MOV R11,qword ptr [RSP + 0x2b0]
00e9138e  4c8ba42470030000        MOV R12,qword ptr [RSP + 0x370]
00e91396  4c8d2d63b40f00          LEA R13,[0xf8c800]
00e9139d  4889d9                  MOV RCX,RBX
00e913a0  4889c3                  MOV RBX,RAX
00e913a3  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00e913ab  e95dffffff              JMP 0x00e9130d
00e913b0  4c8d2d49b40f00          LEA R13,[0xf8c800]
00e913b7  e951ffffff              JMP 0x00e9130d
00e913c0  81fea495a138            CMP ESI,0x38a195a4
00e913c6  7570                    JNZ 0x00e91438
00e913c8  4c8d2d31b40f00          LEA R13,[0xf8c800]
00e913cf  4d39ef                  CMP R15,R13
00e913d2  0f8535ffffff            JNZ 0x00e9130d
00e913d8  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e913e0  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00e913e8  4889f8                  MOV RAX,RDI
00e913eb  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e913f3  488d7fe0                LEA RDI,[RDI + -0x20]
00e913f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e91400  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e91405  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9140a  e87c2f5eff              CALL 0x0047438b
00e9140f  488b6d00                MOV RBP,qword ptr [RBP]
00e91413  4889c3                  MOV RBX,RAX
00e91416  488d8c2408040000        LEA RCX,[RSP + 0x408]
00e9141e  4c89e8                  MOV RAX,R13
00e91421  e89a2d58ff              CALL 0x004141c0
00e91426  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e9142e  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e91436  eb51                    JMP 0x00e91489
00e91438  4c8d2dc1b30f00          LEA R13,[0xf8c800]
00e9143f  90                      NOP
00e91440  e9c8feffff              JMP 0x00e9130d
00e91445  4c8d2db4b30f00          LEA R13,[0xf8c800]
00e9144c  e9bcfeffff              JMP 0x00e9130d
00e91451  4989cc                  MOV R12,RCX
00e91454  4989da                  MOV R10,RBX
00e91457  e917feffff              JMP 0x00e91273
00e9145c  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e91464  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e9146c  488d842408040000        LEA RAX,[RSP + 0x408]
00e91474  e8e72f58ff              CALL 0x00414460
00e91479  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00e91481  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e91489  4883bc240804000000      CMP qword ptr [RSP + 0x408],0x0
00e91492  745e                    JZ 0x00e914f2
00e91494  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e9149c  4c8b02                  MOV R8,qword ptr [RDX]
00e9149f  90                      NOP
00e914a0  4d85c0                  TEST R8,R8
00e914a3  7442                    JZ 0x00e914e7
00e914a5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e914ad  7526                    JNZ 0x00e914d5
00e914af  4c8d0d0a900a00          LEA R9,[0xf3a4c0]
00e914b6  4d39c8                  CMP R8,R9
00e914b9  7521                    JNZ 0x00e914dc
00e914bb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e914bf  488b3a                  MOV RDI,qword ptr [RDX]
00e914c2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e914c6  4889cb                  MOV RBX,RCX
00e914c9  4889c1                  MOV RCX,RAX
00e914cc  31c0                    XOR EAX,EAX
00e914ce  e8ad7f5cff              CALL 0x00459480
00e914d3  eb87                    JMP 0x00e9145c
00e914d5  4c8d0de48f0a00          LEA R9,[0xf3a4c0]
00e914dc  4889c3                  MOV RBX,RAX
00e914df  4889c8                  MOV RAX,RCX
00e914e2  e975ffffff              JMP 0x00e9145c
00e914e7  4889c3                  MOV RBX,RAX
00e914ea  4889c8                  MOV RAX,RCX
00e914ed  e96affffff              JMP 0x00e9145c
00e914f2  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e914fa  4c8b9424a8020000        MOV R10,qword ptr [RSP + 0x2a8]
00e91502  4c8b9c24b0020000        MOV R11,qword ptr [RSP + 0x2b0]
00e9150a  4c8ba42470030000        MOV R12,qword ptr [RSP + 0x370]
00e91512  4c8d2de7b20f00          LEA R13,[0xf8c800]
00e91519  4889cb                  MOV RBX,RCX
00e9151c  4889c1                  MOV RCX,RAX
00e9151f  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00e91527  e9e1fdffff              JMP 0x00e9130d
00e9152c  4889c1                  MOV RCX,RAX
00e9152f  4889d0                  MOV RAX,RDX
00e91532  e8292b5eff              CALL 0x00474060
00e91537  4983c110                ADD R9,0x10
00e9153b  48ffc1                  INC RCX
00e9153e  6690                    NOP
00e91540  4839d1                  CMP RCX,RDX
00e91543  0f8d28010000            JGE 0x00e91671
00e91549  4d8b11                  MOV R10,qword ptr [R9]
00e9154c  4d85d2                  TEST R10,R10
00e9154f  0f8410010000            JZ 0x00e91665
00e91555  4c898c2470030000        MOV qword ptr [RSP + 0x370],R9
00e9155d  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e91565  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e91569  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e9156d  4181fbb8cd7807          CMP R11D,0x778cdb8
00e91574  756f                    JNZ 0x00e915e5
00e91576  4c8d1d438f0a00          LEA R11,[0xf3a4c0]
00e9157d  0f1f00                  NOP dword ptr [RAX]
00e91580  4d39da                  CMP R10,R11
00e91583  754f                    JNZ 0x00e915d4
00e91585  498b3c24                MOV RDI,qword ptr [R12]
00e91589  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e9158e  31c0                    XOR EAX,EAX
00e91590  4889d9                  MOV RCX,RBX
00e91593  4889f3                  MOV RBX,RSI
00e91596  4889d6                  MOV RSI,RDX
00e91599  e8e27e5cff              CALL 0x00459480
00e9159e  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00e915a6  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e915ae  4c8d052b8a0900          LEA R8,[0xf29fe0]
00e915b5  4c8b8c2470030000        MOV R9,qword ptr [RSP + 0x370]
00e915bd  4c8d1d3cb20f00          LEA R11,[0xf8c800]
00e915c4  4889c6                  MOV RSI,RAX
00e915c7  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00e915cf  e963ffffff              JMP 0x00e91537
00e915d4  4c8d1d25b20f00          LEA R11,[0xf8c800]
00e915db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e915e0  e952ffffff              JMP 0x00e91537
00e915e5  4181fba495a138          CMP R11D,0x38a195a4
00e915ec  756a                    JNZ 0x00e91658
00e915ee  4c8d1d0bb20f00          LEA R11,[0xf8c800]
00e915f5  4d39da                  CMP R10,R11
00e915f8  0f8539ffffff            JNZ 0x00e91537
00e915fe  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00e91606  4889b42438030000        MOV qword ptr [RSP + 0x338],RSI
00e9160e  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e91616  488d7fe0                LEA RDI,[RDI + -0x20]
00e9161a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e91620  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e91625  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9162a  e85c2d5eff              CALL 0x0047438b
00e9162f  488b6d00                MOV RBP,qword ptr [RBP]
00e91633  4c89d8                  MOV RAX,R11
00e91636  4c89e3                  MOV RBX,R12
00e91639  488d8c2408040000        LEA RCX,[RSP + 0x408]
00e91641  e87a2b58ff              CALL 0x004141c0
00e91646  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00e9164e  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e91656  eb51                    JMP 0x00e916a9
00e91658  4c8d1da1b10f00          LEA R11,[0xf8c800]
00e9165f  90                      NOP
00e91660  e9d2feffff              JMP 0x00e91537
00e91665  4c8d1d94b10f00          LEA R11,[0xf8c800]
00e9166c  e9c6feffff              JMP 0x00e91537
00e91671  4989d8                  MOV R8,RBX
00e91674  4889f2                  MOV RDX,RSI
00e91677  e909fbffff              JMP 0x00e91185
00e9167c  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e91684  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e9168c  488d842408040000        LEA RAX,[RSP + 0x408]
00e91694  e8c72d58ff              CALL 0x00414460
00e91699  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e916a1  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e916a9  4883bc240804000000      CMP qword ptr [RSP + 0x408],0x0
00e916b2  745e                    JZ 0x00e91712
00e916b4  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e916bc  4c8b02                  MOV R8,qword ptr [RDX]
00e916bf  90                      NOP
00e916c0  4d85c0                  TEST R8,R8
00e916c3  7442                    JZ 0x00e91707
00e916c5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e916cd  7526                    JNZ 0x00e916f5
00e916cf  4c8d0dea8d0a00          LEA R9,[0xf3a4c0]
00e916d6  4d39c8                  CMP R8,R9
00e916d9  7521                    JNZ 0x00e916fc
00e916db  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e916df  488b3a                  MOV RDI,qword ptr [RDX]
00e916e2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e916e6  4889cb                  MOV RBX,RCX
00e916e9  4889c1                  MOV RCX,RAX
00e916ec  31c0                    XOR EAX,EAX
00e916ee  e88d7d5cff              CALL 0x00459480
00e916f3  eb87                    JMP 0x00e9167c
00e916f5  4c8d0dc48d0a00          LEA R9,[0xf3a4c0]
00e916fc  4889c3                  MOV RBX,RAX
00e916ff  4889c8                  MOV RAX,RCX
00e91702  e975ffffff              JMP 0x00e9167c
00e91707  4889c3                  MOV RBX,RAX
00e9170a  4889c8                  MOV RAX,RCX
00e9170d  e96affffff              JMP 0x00e9167c
00e91712  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e9171a  4c8d05bf880900          LEA R8,[0xf29fe0]
00e91721  4c8b8c2470030000        MOV R9,qword ptr [RSP + 0x370]
00e91729  4c8d1dd0b00f00          LEA R11,[0xf8c800]
00e91730  4889c3                  MOV RBX,RAX
00e91733  4889ce                  MOV RSI,RCX
00e91736  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00e9173e  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00e91746  e9ecfdffff              JMP 0x00e91537
00e9174b  4889d0                  MOV RAX,RDX
00e9174e  4c89c3                  MOV RBX,R8
00e91751  488d0d00982600          LEA RCX,[0x10faf58]
00e91758  bf0d000000              MOV EDI,0xd
00e9175d  0f1f00                  NOP dword ptr [RAX]
00e91760  e89b3a68ff              CALL 0x00515200
00e91765  4885c0                  TEST RAX,RAX
00e91768  0f8ca2000000            JL 0x00e91810
00e9176e  4883bc24e80d000000      CMP qword ptr [RSP + 0xde8],0x0
00e91777  0f8648030000            JBE 0x00e91ac5
00e9177d  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e91785  488b9424e00d0000        MOV RDX,qword ptr [RSP + 0xde0]
00e9178d  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e91791  4d85d2                  TEST R10,R10
00e91794  746c                    JZ 0x00e91802
00e91796  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e9179a  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e9179e  6690                    NOP
00e917a0  4181fbb8cd7807          CMP R11D,0x778cdb8
00e917a7  7439                    JZ 0x00e917e2
00e917a9  4181fb76de990d          CMP R11D,0xd99de76
00e917b0  7526                    JNZ 0x00e917d8
00e917b2  4c8d1d27880900          LEA R11,[0xf29fe0]
00e917b9  4d39da                  CMP R10,R11
00e917bc  754b                    JNZ 0x00e91809
00e917be  4c8b12                  MOV R10,qword ptr [RDX]
00e917c1  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e917c5  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00e917cd  31c9                    XOR ECX,ECX
00e917cf  31db                    XOR EBX,EBX
00e917d1  31f6                    XOR ESI,ESI
00e917d3  e9de000000              JMP 0x00e918b6
00e917d8  4c8d1d01880900          LEA R11,[0xf29fe0]
00e917df  90                      NOP
00e917e0  eb27                    JMP 0x00e91809
00e917e2  4c8d1dd78c0a00          LEA R11,[0xf3a4c0]
00e917e9  4d39da                  CMP R10,R11
00e917ec  7509                    JNZ 0x00e917f7
00e917ee  4c8b5208                MOV R10,qword ptr [RDX + 0x8]
00e917f2  488b12                  MOV RDX,qword ptr [RDX]
00e917f5  eb21                    JMP 0x00e91818
00e917f7  4c8d1de2870900          LEA R11,[0xf29fe0]
00e917fe  6690                    NOP
00e91800  eb07                    JMP 0x00e91809
00e91802  4c8d1dd7870900          LEA R11,[0xf29fe0]
00e91809  4531d2                  XOR R10D,R10D
00e9180c  31d2                    XOR EDX,EDX
00e9180e  eb08                    JMP 0x00e91818
00e91810  0f9dc0                  SETGE AL
00e91813  e9cbf1ffff              JMP 0x00e909e3
00e91818  4889d0                  MOV RAX,RDX
00e9181b  4c89d3                  MOV RBX,R10
00e9181e  488d0d33972600          LEA RCX,[0x10faf58]
00e91825  bf0d000000              MOV EDI,0xd
00e9182a  488bb42400030000        MOV RSI,qword ptr [RSP + 0x300]
00e91832  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e9183a  49c7c1ffffffff          MOV R9,-0x1
00e91841  e83a3168ff              CALL 0x00514980
00e91846  e8d5e457ff              CALL 0x0040fd20
00e9184b  4883bc24e80d000000      CMP qword ptr [RSP + 0xde8],0x0
00e91854  764f                    JBE 0x00e918a5
00e91856  488b9424e00d0000        MOV RDX,qword ptr [RSP + 0xde0]
00e9185e  4c8d055b8c0a00          LEA R8,[0xf3a4c0]
00e91865  4c894210                MOV qword ptr [RDX + 0x10],R8
00e91869  833d707d400100          CMP dword ptr [0x022995e0],0x0
00e91870  750e                    JNZ 0x00e91880
00e91872  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00e9187a  4d85c9                  TEST R9,R9
00e9187d  eb1c                    JMP 0x00e9189b
00e91880  e83b245eff              CALL 0x00473cc0
00e91885  498903                  MOV qword ptr [R11],RAX
00e91888  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e9188c  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e91890  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00e91898  4d85c9                  TEST R9,R9
00e9189b  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9189f  90                      NOP
00e918a0  e96bffffff              JMP 0x00e91810
00e918a5  31c0                    XOR EAX,EAX
00e918a7  4889c1                  MOV RCX,RAX
00e918aa  e8b1275eff              CALL 0x00474060
00e918af  4983c210                ADD R10,0x10
00e918b3  48ffc1                  INC RCX
00e918b6  4839d1                  CMP RCX,RDX
00e918b9  0f8d18010000            JGE 0x00e919d7
00e918bf  4d8b22                  MOV R12,qword ptr [R10]
00e918c2  4d85e4                  TEST R12,R12
00e918c5  0f8400010000            JZ 0x00e919cb
00e918cb  4c89942470030000        MOV qword ptr [RSP + 0x370],R10
00e918d3  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e918db  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e918e0  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e918e4  4181fdb8cd7807          CMP R13D,0x778cdb8
00e918eb  7565                    JNZ 0x00e91952
00e918ed  4c8d2dcc8b0a00          LEA R13,[0xf3a4c0]
00e918f4  4d39ec                  CMP R12,R13
00e918f7  754d                    JNZ 0x00e91946
00e918f9  498b3f                  MOV RDI,qword ptr [R15]
00e918fc  498b5708                MOV RDX,qword ptr [R15 + 0x8]
00e91900  31c0                    XOR EAX,EAX
00e91902  4889d9                  MOV RCX,RBX
00e91905  4889f3                  MOV RBX,RSI
00e91908  4889d6                  MOV RSI,RDX
00e9190b  e8707b5cff              CALL 0x00459480
00e91910  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e91918  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e91920  4c8b942470030000        MOV R10,qword ptr [RSP + 0x370]
00e91928  4c8d1db1860900          LEA R11,[0xf29fe0]
00e9192f  4c8d2dcaae0f00          LEA R13,[0xf8c800]
00e91936  4889c6                  MOV RSI,RAX
00e91939  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e91941  e969ffffff              JMP 0x00e918af
00e91946  4c8d2db3ae0f00          LEA R13,[0xf8c800]
00e9194d  e95dffffff              JMP 0x00e918af
00e91952  4181fda495a138          CMP R13D,0x38a195a4
00e91959  7564                    JNZ 0x00e919bf
00e9195b  4c8d2d9eae0f00          LEA R13,[0xf8c800]
00e91962  4d39ec                  CMP R12,R13
00e91965  0f8544ffffff            JNZ 0x00e918af
00e9196b  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00e91973  4889b42440030000        MOV qword ptr [RSP + 0x340],RSI
00e9197b  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e91983  488d7fe0                LEA RDI,[RDI + -0x20]
00e91987  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9198c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e91991  e8f5295eff              CALL 0x0047438b
00e91996  488b6d00                MOV RBP,qword ptr [RBP]
00e9199a  4c89e8                  MOV RAX,R13
00e9199d  4c89fb                  MOV RBX,R15
00e919a0  488d8c2408040000        LEA RCX,[RSP + 0x408]
00e919a8  e8132858ff              CALL 0x004141c0
00e919ad  488b842480020000        MOV RAX,qword ptr [RSP + 0x280]
00e919b5  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e919bd  eb56                    JMP 0x00e91a15
00e919bf  4c8d2d3aae0f00          LEA R13,[0xf8c800]
00e919c6  e9e4feffff              JMP 0x00e918af
00e919cb  4c8d2d2eae0f00          LEA R13,[0xf8c800]
00e919d2  e9d8feffff              JMP 0x00e918af
00e919d7  4989da                  MOV R10,RBX
00e919da  4889f2                  MOV RDX,RSI
00e919dd  0f1f00                  NOP dword ptr [RAX]
00e919e0  e933feffff              JMP 0x00e91818
00e919e5  48899c24a0020000        MOV qword ptr [RSP + 0x2a0],RBX
00e919ed  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e919f5  488d842408040000        LEA RAX,[RSP + 0x408]
00e919fd  0f1f00                  NOP dword ptr [RAX]
00e91a00  e85b2a58ff              CALL 0x00414460
00e91a05  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00e91a0d  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e91a15  4883bc240804000000      CMP qword ptr [RSP + 0x408],0x0
00e91a1e  6690                    NOP
00e91a20  7465                    JZ 0x00e91a87
00e91a22  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e91a2a  4c8b02                  MOV R8,qword ptr [RDX]
00e91a2d  4d85c0                  TEST R8,R8
00e91a30  744a                    JZ 0x00e91a7c
00e91a32  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e91a3a  752e                    JNZ 0x00e91a6a
00e91a3c  4c8d0d7d8a0a00          LEA R9,[0xf3a4c0]
00e91a43  4d39c8                  CMP R8,R9
00e91a46  7529                    JNZ 0x00e91a71
00e91a48  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e91a4c  488b3a                  MOV RDI,qword ptr [RDX]
00e91a4f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e91a53  4889cb                  MOV RBX,RCX
00e91a56  4889c1                  MOV RCX,RAX
00e91a59  31c0                    XOR EAX,EAX
00e91a5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e91a60  e81b7a5cff              CALL 0x00459480
00e91a65  e97bffffff              JMP 0x00e919e5
00e91a6a  4c8d0d4f8a0a00          LEA R9,[0xf3a4c0]
00e91a71  4889c3                  MOV RBX,RAX
00e91a74  4889c8                  MOV RAX,RCX
00e91a77  e969ffffff              JMP 0x00e919e5
00e91a7c  4889c3                  MOV RBX,RAX
00e91a7f  4889c8                  MOV RAX,RCX
00e91a82  e95effffff              JMP 0x00e919e5
00e91a87  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e91a8f  4c8b942470030000        MOV R10,qword ptr [RSP + 0x370]
00e91a97  4c8d1d42850900          LEA R11,[0xf29fe0]
00e91a9e  4c8d2d5bad0f00          LEA R13,[0xf8c800]
00e91aa5  4889c3                  MOV RBX,RAX
00e91aa8  4889ce                  MOV RSI,RCX
00e91aab  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e91ab3  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e91abb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e91ac0  e9eafdffff              JMP 0x00e918af
00e91ac5  31c0                    XOR EAX,EAX
00e91ac7  4889c1                  MOV RCX,RAX
00e91aca  e891255eff              CALL 0x00474060
00e91acf  4983c010                ADD R8,0x10
00e91ad3  48ffc0                  INC RAX
00e91ad6  4839d0                  CMP RAX,RDX
00e91ad9  0f8d12010000            JGE 0x00e91bf1
00e91adf  4d8b10                  MOV R10,qword ptr [R8]
00e91ae2  4d85d2                  TEST R10,R10
00e91ae5  0f84fa000000            JZ 0x00e91be5
00e91aeb  4c89842470030000        MOV qword ptr [RSP + 0x370],R8
00e91af3  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e91afb  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e91aff  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e91b03  4181fbb8cd7807          CMP R11D,0x778cdb8
00e91b0a  7559                    JNZ 0x00e91b65
00e91b0c  4c8d1dad890a00          LEA R11,[0xf3a4c0]
00e91b13  4d39da                  CMP R10,R11
00e91b16  7541                    JNZ 0x00e91b59
00e91b18  498b3c24                MOV RDI,qword ptr [R12]
00e91b1c  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e91b21  31c0                    XOR EAX,EAX
00e91b23  e858795cff              CALL 0x00459480
00e91b28  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e91b30  4c8b842470030000        MOV R8,qword ptr [RSP + 0x370]
00e91b38  4c8d0da1840900          LEA R9,[0xf29fe0]
00e91b3f  4c8d1dbaac0f00          LEA R11,[0xf8c800]
00e91b46  4889d9                  MOV RCX,RBX
00e91b49  4889c3                  MOV RBX,RAX
00e91b4c  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e91b54  e976ffffff              JMP 0x00e91acf
00e91b59  4c8d1da0ac0f00          LEA R11,[0xf8c800]
00e91b60  e96affffff              JMP 0x00e91acf
00e91b65  4181fba495a138          CMP R11D,0x38a195a4
00e91b6c  756a                    JNZ 0x00e91bd8
00e91b6e  4c8d1d8bac0f00          LEA R11,[0xf8c800]
00e91b75  4d39da                  CMP R10,R11
00e91b78  0f8551ffffff            JNZ 0x00e91acf
00e91b7e  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e91b86  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e91b8e  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e91b96  488d7fe0                LEA RDI,[RDI + -0x20]
00e91b9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e91ba0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e91ba5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e91baa  e8dc275eff              CALL 0x0047438b
00e91baf  488b6d00                MOV RBP,qword ptr [RBP]
00e91bb3  4c89d8                  MOV RAX,R11
00e91bb6  4c89e3                  MOV RBX,R12
00e91bb9  488d8c2408040000        LEA RCX,[RSP + 0x408]
00e91bc1  e8fa2558ff              CALL 0x004141c0
00e91bc6  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00e91bce  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e91bd6  eb51                    JMP 0x00e91c29
00e91bd8  4c8d1d21ac0f00          LEA R11,[0xf8c800]
00e91bdf  90                      NOP
00e91be0  e9eafeffff              JMP 0x00e91acf
00e91be5  4c8d1d14ac0f00          LEA R11,[0xf8c800]
00e91bec  e9defeffff              JMP 0x00e91acf
00e91bf1  4989c8                  MOV R8,RCX
00e91bf4  4889da                  MOV RDX,RBX
00e91bf7  e94ffbffff              JMP 0x00e9174b
00e91bfc  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e91c04  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e91c0c  488d842408040000        LEA RAX,[RSP + 0x408]
00e91c14  e8472858ff              CALL 0x00414460
00e91c19  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e91c21  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e91c29  4883bc240804000000      CMP qword ptr [RSP + 0x408],0x0
00e91c32  745e                    JZ 0x00e91c92
00e91c34  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e91c3c  4c8b02                  MOV R8,qword ptr [RDX]
00e91c3f  90                      NOP
00e91c40  4d85c0                  TEST R8,R8
00e91c43  7442                    JZ 0x00e91c87
00e91c45  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e91c4d  7526                    JNZ 0x00e91c75
00e91c4f  4c8d0d6a880a00          LEA R9,[0xf3a4c0]
00e91c56  4d39c8                  CMP R8,R9
00e91c59  7521                    JNZ 0x00e91c7c
00e91c5b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e91c5f  488b3a                  MOV RDI,qword ptr [RDX]
00e91c62  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e91c66  4889cb                  MOV RBX,RCX
00e91c69  4889c1                  MOV RCX,RAX
00e91c6c  31c0                    XOR EAX,EAX
00e91c6e  e80d785cff              CALL 0x00459480
00e91c73  eb87                    JMP 0x00e91bfc
00e91c75  4c8d0d44880a00          LEA R9,[0xf3a4c0]
00e91c7c  4889c3                  MOV RBX,RAX
00e91c7f  4889c8                  MOV RAX,RCX
00e91c82  e975ffffff              JMP 0x00e91bfc
00e91c87  4889c3                  MOV RBX,RAX
00e91c8a  4889c8                  MOV RAX,RCX
00e91c8d  e96affffff              JMP 0x00e91bfc
00e91c92  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e91c9a  4c8b842470030000        MOV R8,qword ptr [RSP + 0x370]
00e91ca2  4c8d0d37830900          LEA R9,[0xf29fe0]
00e91ca9  4c8d1d50ab0f00          LEA R11,[0xf8c800]
00e91cb0  4889cb                  MOV RBX,RCX
00e91cb3  4889c1                  MOV RCX,RAX
00e91cb6  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e91cbe  6690                    NOP
00e91cc0  e90afeffff              JMP 0x00e91acf
00e91cc5  4989d1                  MOV R9,RDX
00e91cc8  4989f2                  MOV R10,RSI
00e91ccb  e910e7ffff              JMP 0x00e903e0
00e91cd0  4c89da                  MOV RDX,R11
00e91cd3  4c89ce                  MOV RSI,R9
00e91cd6  ebed                    JMP 0x00e91cc5
00e91cd8  4983c310                ADD R11,0x10
00e91cdc  48ffc2                  INC RDX
00e91cdf  90                      NOP
00e91ce0  4c39ca                  CMP RDX,R9
00e91ce3  0f8d48010000            JGE 0x00e91e31
00e91ce9  4d8b23                  MOV R12,qword ptr [R11]
00e91cec  4d85e4                  TEST R12,R12
00e91cef  0f8430010000            JZ 0x00e91e25
00e91cf5  4c899c2470030000        MOV qword ptr [RSP + 0x370],R11
00e91cfd  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00e91d05  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e91d0a  4d8b7b08                MOV R15,qword ptr [R11 + 0x8]
00e91d0e  4181fdb8cd7807          CMP R13D,0x778cdb8
00e91d15  0f858a000000            JNZ 0x00e91da5
00e91d1b  4c8d2d9e870a00          LEA R13,[0xf3a4c0]
00e91d22  4d39ec                  CMP R12,R13
00e91d25  756f                    JNZ 0x00e91d96
00e91d27  498b17                  MOV RDX,qword ptr [R15]
00e91d2a  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e91d2e  31c0                    XOR EAX,EAX
00e91d30  4889fb                  MOV RBX,RDI
00e91d33  4889f1                  MOV RCX,RSI
00e91d36  4889d7                  MOV RDI,RDX
00e91d39  4c89c6                  MOV RSI,R8
00e91d3c  0f1f4000                NOP dword ptr [RAX]
00e91d40  e83b775cff              CALL 0x00459480
00e91d45  488b8c2490100000        MOV RCX,qword ptr [RSP + 0x1090]
00e91d4d  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e91d55  4c8b842410030000        MOV R8,qword ptr [RSP + 0x310]
00e91d5d  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00e91d65  4c8d1574820900          LEA R10,[0xf29fe0]
00e91d6c  4c8b9c2470030000        MOV R11,qword ptr [RSP + 0x370]
00e91d74  4c8d2d85aa0f00          LEA R13,[0xf8c800]
00e91d7b  4889de                  MOV RSI,RBX
00e91d7e  4889c7                  MOV RDI,RAX
00e91d81  488b842480100000        MOV RAX,qword ptr [RSP + 0x1080]
00e91d89  488b9c2488100000        MOV RBX,qword ptr [RSP + 0x1088]
00e91d91  e942ffffff              JMP 0x00e91cd8
00e91d96  4c8d2d63aa0f00          LEA R13,[0xf8c800]
00e91d9d  0f1f00                  NOP dword ptr [RAX]
00e91da0  e933ffffff              JMP 0x00e91cd8
00e91da5  4181fda495a138          CMP R13D,0x38a195a4
00e91dac  756a                    JNZ 0x00e91e18
00e91dae  4c8d2d4baa0f00          LEA R13,[0xf8c800]
00e91db5  4d39ec                  CMP R12,R13
00e91db8  0f851affffff            JNZ 0x00e91cd8
00e91dbe  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00e91dc6  4889bc2450030000        MOV qword ptr [RSP + 0x350],RDI
00e91dce  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e91dd6  488d7fe0                LEA RDI,[RDI + -0x20]
00e91dda  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e91de0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e91de5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e91dea  e89c255eff              CALL 0x0047438b
00e91def  488b6d00                MOV RBP,qword ptr [RBP]
00e91df3  4c89e8                  MOV RAX,R13
00e91df6  4c89fb                  MOV RBX,R15
00e91df9  488d8c2408040000        LEA RCX,[RSP + 0x408]
00e91e01  e8ba2358ff              CALL 0x004141c0
00e91e06  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00e91e0e  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e91e16  eb5d                    JMP 0x00e91e75
00e91e18  4c8d2de1a90f00          LEA R13,[0xf8c800]
00e91e1f  90                      NOP
00e91e20  e9b3feffff              JMP 0x00e91cd8
00e91e25  4c8d2dd4a90f00          LEA R13,[0xf8c800]
00e91e2c  e9a7feffff              JMP 0x00e91cd8
00e91e31  4c8d1588860a00          LEA R10,[0xf3a4c0]
00e91e38  4989f3                  MOV R11,RSI
00e91e3b  4989f9                  MOV R9,RDI
00e91e3e  6690                    NOP
00e91e40  e98bfeffff              JMP 0x00e91cd0
00e91e45  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e91e4d  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e91e55  488d842408040000        LEA RAX,[RSP + 0x408]
00e91e5d  0f1f00                  NOP dword ptr [RAX]
00e91e60  e8fb2558ff              CALL 0x00414460
00e91e65  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e91e6d  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e91e75  4883bc240804000000      CMP qword ptr [RSP + 0x408],0x0
00e91e7e  6690                    NOP
00e91e80  7465                    JZ 0x00e91ee7
00e91e82  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e91e8a  4c8b02                  MOV R8,qword ptr [RDX]
00e91e8d  4d85c0                  TEST R8,R8
00e91e90  744a                    JZ 0x00e91edc
00e91e92  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e91e9a  752e                    JNZ 0x00e91eca
00e91e9c  4c8d0d1d860a00          LEA R9,[0xf3a4c0]
00e91ea3  4d39c8                  CMP R8,R9
00e91ea6  7529                    JNZ 0x00e91ed1
00e91ea8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e91eac  488b3a                  MOV RDI,qword ptr [RDX]
00e91eaf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e91eb3  4889cb                  MOV RBX,RCX
00e91eb6  4889c1                  MOV RCX,RAX
00e91eb9  31c0                    XOR EAX,EAX
00e91ebb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e91ec0  e8bb755cff              CALL 0x00459480
00e91ec5  e97bffffff              JMP 0x00e91e45
00e91eca  4c8d0def850a00          LEA R9,[0xf3a4c0]
00e91ed1  4889c3                  MOV RBX,RAX
00e91ed4  4889c8                  MOV RAX,RCX
00e91ed7  e969ffffff              JMP 0x00e91e45
00e91edc  4889c3                  MOV RBX,RAX
00e91edf  4889c8                  MOV RAX,RCX
00e91ee2  e95effffff              JMP 0x00e91e45
00e91ee7  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e91eef  488b9c2488100000        MOV RBX,qword ptr [RSP + 0x1088]
00e91ef7  4c8b842410030000        MOV R8,qword ptr [RSP + 0x310]
00e91eff  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00e91f07  4c8d15d2800900          LEA R10,[0xf29fe0]
00e91f0e  4c8b9c2470030000        MOV R11,qword ptr [RSP + 0x370]
00e91f16  4c8d2de3a80f00          LEA R13,[0xf8c800]
00e91f1d  4889c6                  MOV RSI,RAX
00e91f20  4889cf                  MOV RDI,RCX
00e91f23  488b842480100000        MOV RAX,qword ptr [RSP + 0x1080]
00e91f2b  488b8c2490100000        MOV RCX,qword ptr [RSP + 0x1090]
00e91f33  e9a0fdffff              JMP 0x00e91cd8
00e91f38  4889f8                  MOV RAX,RDI
00e91f3b  4c89c1                  MOV RCX,R8
00e91f3e  6690                    NOP
00e91f40  e81b215eff              CALL 0x00474060
00e91f6c  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e91f74  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e91f7c  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e91f84  e857fe5dff              CALL 0x00471de0
00e91f89  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e91f91  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e91f99  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e91fa1  e9bad7ffff              JMP 0x00e8f760
