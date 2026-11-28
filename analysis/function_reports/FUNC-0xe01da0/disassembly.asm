// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processVector
// function_id: FUNC-0xe01da0
// entry: 0xe01da0  body_end(excl): 0xe02ac9
// instructions: 672

00e01da0  4c8da42450f8ffff        LEA R12,[RSP + -0x7b0]
00e01da8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e01dac  0f86cd0c0000            JBE 0x00e02a7f
00e01db2  55                      PUSH RBP
00e01db3  4889e5                  MOV RBP,RSP
00e01db6  4881ec28080000          SUB RSP,0x828
00e01dbd  48898424e80a0000        MOV qword ptr [RSP + 0xae8],RAX
00e01dc5  48899c24f00a0000        MOV qword ptr [RSP + 0xaf0],RBX
00e01dcd  48898c24f80a0000        MOV qword ptr [RSP + 0xaf8],RCX
00e01dd5  4889bc2470020000        MOV qword ptr [RSP + 0x270],RDI
00e01ddd  440f11bc2490090000      MOVUPS xmmword ptr [RSP + 0x990],XMM15
00e01de6  488dbc2498090000        LEA RDI,[RSP + 0x998]
00e01dee  488d7fd0                LEA RDI,[RDI + -0x30]
00e01df2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e01dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e01e00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01e05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e01e0a  e8252567ff              CALL 0x00474334
00e01e0f  488b6d00                MOV RBP,qword ptr [RBP]
00e01e13  4889d8                  MOV RAX,RBX
00e01e16  4889cb                  MOV RBX,RCX
00e01e19  e8828ef1ff              CALL 0x00d1aca0
00e01e1e  6690                    NOP
00e01e20  4885db                  TEST RBX,RBX
00e01e23  0f859c000000            JNZ 0x00e01ec5
00e01e29  488dbc2428060000        LEA RDI,[RSP + 0x628]
00e01e31  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e01e3a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e01e40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01e45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e01e4a  e8a92467ff              CALL 0x004742f8
00e01e4f  488b6d00                MOV RBP,qword ptr [RBP]
00e01e53  e80853f1ff              CALL 0x00d17160
00e01e58  488dbc2428060000        LEA RDI,[RSP + 0x628]
00e01e60  4889e6                  MOV RSI,RSP
00e01e63  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01e68  488d6c24f0              LEA RBP,[RSP + -0x10]
00e01e6d  e80e2767ff              CALL 0x00474580
00e01e72  488b6d00                MOV RBP,qword ptr [RBP]
00e01e76  488dbc2428040000        LEA RDI,[RSP + 0x428]
00e01e7e  488db42428060000        LEA RSI,[RSP + 0x628]
00e01e86  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01e8b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e01e90  e8eb2667ff              CALL 0x00474580
00e01e95  488b6d00                MOV RBP,qword ptr [RBP]
00e01e99  4885c0                  TEST RAX,RAX
00e01e9c  7407                    JZ 0x00e01ea5
00e01e9e  31d2                    XOR EDX,EDX
00e01ea0  e93e010000              JMP 0x00e01fe3
00e01ea5  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e01ead  4c8b842450040000        MOV R8,qword ptr [RSP + 0x450]
00e01eb5  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00e01ebd  31c0                    XOR EAX,EAX
00e01ebf  90                      NOP
00e01ec0  e9a1000000              JMP 0x00e01f66
00e01ec5  90                      NOP
00e01ec6  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e01ece  488d1deb851300          LEA RBX,[0xf3a4c0]
00e01ed5  488d0dc41fcf00          LEA RCX,[0x1af3ea0]
00e01edc  488d3d1d861300          LEA RDI,[0xf3a500]
00e01ee3  488d35de0b4101          LEA RSI,[0x2212ac8]
00e01eea  e8f1be67ff              CALL 0x0047dde0
00e01eef  488b8424f00a0000        MOV RAX,qword ptr [RSP + 0xaf0]
00e01ef7  488b9c24f80a0000        MOV RBX,qword ptr [RSP + 0xaf8]
00e01eff  90                      NOP
00e01f00  e89b8df1ff              CALL 0x00d1aca0
00e01f05  488b942438080000        MOV RDX,qword ptr [RSP + 0x838]
00e01f0d  4889942490090000        MOV qword ptr [RSP + 0x990],RDX
00e01f15  488dbc2498090000        LEA RDI,[RSP + 0x998]
00e01f1d  488db42440080000        LEA RSI,[RSP + 0x840]
00e01f25  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01f2a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e01f2f  e8e62667ff              CALL 0x0047461a
00e01f34  488b6d00                MOV RBP,qword ptr [RBP]
00e01f38  31c9                    XOR ECX,ECX
00e01f3a  31ff                    XOR EDI,EDI
00e01f3c  31f6                    XOR ESI,ESI
00e01f3e  4881c428080000          ADD RSP,0x828
00e01f45  5d                      POP RBP
00e01f46  c3                      RET
00e01f47  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e01f4f  4883c210                ADD RDX,0x10
00e01f53  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e01f5b  48ffc0                  INC RAX
00e01f5e  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00e01f66  4c39c0                  CMP RAX,R8
00e01f69  7d75                    JGE 0x00e01fe0
00e01f6b  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e01f73  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e01f7b  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e01f7f  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e01f87  488b32                  MOV RSI,qword ptr [RDX]
00e01f8a  4889b42448020000        MOV qword ptr [RSP + 0x248],RSI
00e01f92  488b8424f00a0000        MOV RAX,qword ptr [RSP + 0xaf0]
00e01f9a  488b9c24f80a0000        MOV RBX,qword ptr [RSP + 0xaf8]
00e01fa2  e8798bf1ff              CALL 0x00d1ab20
00e01fa7  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e01faf  4839cb                  CMP RBX,RCX
00e01fb2  7d04                    JGE 0x00e01fb8
00e01fb4  31c0                    XOR EAX,EAX
00e01fb6  eb0d                    JMP 0x00e01fc5
00e01fb8  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e01fc0  e8bb5760ff              CALL 0x00407780
00e01fc5  84c0                    TEST AL,AL
00e01fc7  0f847affffff            JZ 0x00e01f47
00e01fcd  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e01fd5  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00e01fdd  4c39c2                  CMP RDX,R8
00e01fe0  0f9cc2                  SETL DL
00e01fe3  4c8b842450080000        MOV R8,qword ptr [RSP + 0x850]
00e01feb  4d85c0                  TEST R8,R8
00e01fee  741c                    JZ 0x00e0200c
00e01ff0  84d2                    TEST DL,DL
00e01ff2  7418                    JZ 0x00e0200c
00e01ff4  4c89842438020000        MOV qword ptr [RSP + 0x238],R8
00e01ffc  488b942448080000        MOV RDX,qword ptr [RSP + 0x848]
00e02004  90                      NOP
00e02005  31c0                    XOR EAX,EAX
00e02007  e983000000              JMP 0x00e0208f
00e0200c  90                      NOP
00e0200d  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e02015  488d1da4841300          LEA RBX,[0xf3a4c0]
00e0201c  488d0d8d1ecf00          LEA RCX,[0x1af3eb0]
00e02023  488d3dd6841300          LEA RDI,[0xf3a500]
00e0202a  488d35970a4101          LEA RSI,[0x2212ac8]
00e02031  e8aabd67ff              CALL 0x0047dde0
00e02036  488b942438080000        MOV RDX,qword ptr [RSP + 0x838]
00e0203e  4889942490090000        MOV qword ptr [RSP + 0x990],RDX
00e02046  488dbc2498090000        LEA RDI,[RSP + 0x998]
00e0204e  488db42440080000        LEA RSI,[RSP + 0x840]
00e02056  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0205f  90                      NOP
00e02060  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02065  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0206a  e8ab2567ff              CALL 0x0047461a
00e0206f  488b6d00                MOV RBP,qword ptr [RBP]
00e02073  31c0                    XOR EAX,EAX
00e02075  31db                    XOR EBX,EBX
00e02077  31c9                    XOR ECX,ECX
00e02079  4889c7                  MOV RDI,RAX
00e0207c  4889de                  MOV RSI,RBX
00e0207f  4881c428080000          ADD RSP,0x828
00e02086  5d                      POP RBP
00e02087  c3                      RET
00e02088  4883c270                ADD RDX,0x70
00e0208c  48ffc0                  INC RAX
00e0208f  4c39c0                  CMP RAX,R8
00e02092  7d74                    JGE 0x00e02108
00e02094  488dbc24b8030000        LEA RDI,[RSP + 0x3b8]
00e0209c  4889d6                  MOV RSI,RDX
00e0209f  90                      NOP
00e020a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e020a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e020aa  e82f2667ff              CALL 0x004746de
00e020af  488b6d00                MOV RBP,qword ptr [RBP]
00e020b3  4c8d0d267f1200          LEA R9,[0xf29fe0]
00e020ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e020c0  4c398c24c8030000        CMP qword ptr [RSP + 0x3c8],R9
00e020c8  7511                    JNZ 0x00e020db
00e020ca  4c8b9424d0030000        MOV R10,qword ptr [RSP + 0x3d0]
00e020d2  4d8b1a                  MOV R11,qword ptr [R10]
00e020d5  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e020d9  eb0c                    JMP 0x00e020e7
00e020db  41ba00000000            MOV R10D,0x0
00e020e1  41bb00000000            MOV R11D,0x0
00e020e7  759f                    JNZ 0x00e02088
00e020e9  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e020f1  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e020f9  4c89942420020000        MOV qword ptr [RSP + 0x220],R10
00e02101  31c9                    XOR ECX,ECX
00e02103  e978080000              JMP 0x00e02980
00e02108  488b842450080000        MOV RAX,qword ptr [RSP + 0x850]
00e02110  488d50ff                LEA RDX,[RAX + -0x1]
00e02114  4839d0                  CMP RAX,RDX
00e02117  0f8612080000            JBE 0x00e0292f
00e0211d  486bd070                IMUL RDX,RAX,0x70
00e02121  4c8b842448080000        MOV R8,qword ptr [RSP + 0x848]
00e02129  4e8b4c02a0              MOV R9,qword ptr [RDX + R8*0x1 + -0x60]
00e0212e  4a8b5402a8              MOV RDX,qword ptr [RDX + R8*0x1 + -0x58]
00e02133  4d85c9                  TEST R9,R9
00e02136  7456                    JZ 0x00e0218e
00e02138  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e0213c  0f1f4000                NOP dword ptr [RAX]
00e02140  4181f8b8cd7807          CMP R8D,0x778cdb8
00e02147  742f                    JZ 0x00e02178
00e02149  4181f876de990d          CMP R8D,0xd99de76
00e02150  753c                    JNZ 0x00e0218e
00e02152  4c8d05877e1200          LEA R8,[0xf29fe0]
00e02159  4d39c1                  CMP R9,R8
00e0215c  7530                    JNZ 0x00e0218e
00e0215e  4c8b02                  MOV R8,qword ptr [RDX]
00e02161  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e02165  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e0216d  31c0                    XOR EAX,EAX
00e0216f  31c9                    XOR ECX,ECX
00e02171  31db                    XOR EBX,EBX
00e02173  e9c8050000              JMP 0x00e02740
00e02178  4c8d0541831300          LEA R8,[0xf3a4c0]
00e0217f  90                      NOP
00e02180  4d39c1                  CMP R9,R8
00e02183  7509                    JNZ 0x00e0218e
00e02185  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e02189  488b12                  MOV RDX,qword ptr [RDX]
00e0218c  eb0c                    JMP 0x00e0219a
00e0218e  4c8d052b831300          LEA R8,[0xf3a4c0]
00e02195  4531c9                  XOR R9D,R9D
00e02198  31d2                    XOR EDX,EDX
00e0219a  488b842450080000        MOV RAX,qword ptr [RSP + 0x850]
00e021a2  4c8d50ff                LEA R10,[RAX + -0x1]
00e021a6  4c39d0                  CMP RAX,R10
00e021a9  0f8676050000            JBE 0x00e02725
00e021af  4c898c2418020000        MOV qword ptr [RSP + 0x218],R9
00e021b7  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00e021bf  4c6bd070                IMUL R10,RAX,0x70
00e021c3  4c8b9c2448080000        MOV R11,qword ptr [RSP + 0x848]
00e021cb  4f8b641a98              MOV R12,qword ptr [R10 + R11*0x1 + -0x68]
00e021d0  4f8b541a90              MOV R10,qword ptr [R10 + R11*0x1 + -0x70]
00e021d5  4983fc06                CMP R12,0x6
00e021d9  754e                    JNZ 0x00e02229
00e021db  41813a73797374          CMP dword ptr [R10],0x74737973
00e021e2  7541                    JNZ 0x00e02225
00e021e4  6641817a04656d          CMP word ptr [R10 + 0x4],0x6d65
00e021eb  7404                    JZ 0x00e021f1
00e021ed  31c9                    XOR ECX,ECX
00e021ef  eb3a                    JMP 0x00e0222b
00e021f1  488b8424f00a0000        MOV RAX,qword ptr [RSP + 0xaf0]
00e021f9  488b9c24f80a0000        MOV RBX,qword ptr [RSP + 0xaf8]
00e02201  e8ba5ff1ff              CALL 0x00d181c0
00e02206  4885db                  TEST RBX,RBX
00e02209  0f95c1                  SETNZ CL
00e0220c  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e02214  4c8d05a5821300          LEA R8,[0xf3a4c0]
00e0221b  4c8b8c2418020000        MOV R9,qword ptr [RSP + 0x218]
00e02223  eb06                    JMP 0x00e0222b
00e02225  31c9                    XOR ECX,ECX
00e02227  eb02                    JMP 0x00e0222b
00e02229  31c9                    XOR ECX,ECX
00e0222b  84c9                    TEST CL,CL
00e0222d  0f8572010000            JNZ 0x00e023a5
00e02233  488b842450080000        MOV RAX,qword ptr [RSP + 0x850]
00e0223b  4c8d50ff                LEA R10,[RAX + -0x1]
00e0223f  90                      NOP
00e02240  4c39d0                  CMP RAX,R10
00e02243  0f86cf040000            JBE 0x00e02718
00e02249  4c6bd070                IMUL R10,RAX,0x70
00e0224d  4c8b9c2448080000        MOV R11,qword ptr [RSP + 0x848]
00e02255  4f8b641a98              MOV R12,qword ptr [R10 + R11*0x1 + -0x68]
00e0225a  4f8b541a90              MOV R10,qword ptr [R10 + R11*0x1 + -0x70]
00e0225f  90                      NOP
00e02260  4983fc04                CMP R12,0x4
00e02264  7541                    JNZ 0x00e022a7
00e02266  41813a75736572          CMP dword ptr [R10],0x72657375
00e0226d  7404                    JZ 0x00e02273
00e0226f  31c9                    XOR ECX,ECX
00e02271  eb36                    JMP 0x00e022a9
00e02273  488b8424f00a0000        MOV RAX,qword ptr [RSP + 0xaf0]
00e0227b  488b9c24f80a0000        MOV RBX,qword ptr [RSP + 0xaf8]
00e02283  e8f85ff1ff              CALL 0x00d18280
00e02288  4885db                  TEST RBX,RBX
00e0228b  0f95c1                  SETNZ CL
00e0228e  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e02296  4c8d0523821300          LEA R8,[0xf3a4c0]
00e0229d  4c8b8c2418020000        MOV R9,qword ptr [RSP + 0x218]
00e022a5  eb02                    JMP 0x00e022a9
00e022a7  31c9                    XOR ECX,ECX
00e022a9  84c9                    TEST CL,CL
00e022ab  0f84f6030000            JZ 0x00e026a7
00e022b1  488d05a89f1800          LEA RAX,[0xf8c260]
00e022b8  e8c30061ff              CALL 0x00412380
00e022bd  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e022c5  e8160b61ff              CALL 0x00412de0
00e022ca  833d0f73490100          CMP dword ptr [0x022995e0],0x0
00e022d1  750d                    JNZ 0x00e022e0
00e022d3  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e022db  eb1a                    JMP 0x00e022f7
00e022e0  e8db1967ff              CALL 0x00473cc0
00e022e5  498903                  MOV qword ptr [R11],RAX
00e022e8  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e022f0  488b11                  MOV RDX,qword ptr [RCX]
00e022f3  49895308                MOV qword ptr [R11 + 0x8],RDX
00e022f7  488901                  MOV qword ptr [RCX],RAX
00e022fa  488b8424f00a0000        MOV RAX,qword ptr [RSP + 0xaf0]
00e02302  488b9c24f80a0000        MOV RBX,qword ptr [RSP + 0xaf8]
00e0230a  e8715ff1ff              CALL 0x00d18280
00e0230f  4889d9                  MOV RCX,RBX
00e02312  4889c3                  MOV RBX,RAX
00e02315  31c0                    XOR EAX,EAX
00e02317  e8a47665ff              CALL 0x004599c0
00e0231c  488d3dfd401200          LEA RDI,[0xf26420]
00e02323  488bb42478020000        MOV RSI,qword ptr [RSP + 0x278]
00e0232b  e8d09071ff              CALL 0x0051b400
00e02330  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e02338  488b19                  MOV RBX,qword ptr [RCX]
00e0233b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e02340  4885db                  TEST RBX,RBX
00e02343  7405                    JZ 0x00e0234a
00e02345  488b13                  MOV RDX,qword ptr [RBX]
00e02348  eb02                    JMP 0x00e0234c
00e0234a  31d2                    XOR EDX,EDX
00e0234c  4885d2                  TEST RDX,RDX
00e0234f  7e3f                    JLE 0x00e02390
00e02351  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00e02359  488d7fe0                LEA RDI,[RDI + -0x20]
00e0235d  0f1f00                  NOP dword ptr [RAX]
00e02360  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02365  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0236a  e81c2067ff              CALL 0x0047438b
00e0236f  488b6d00                MOV RBP,qword ptr [RBP]
00e02373  488d05e69e1800          LEA RAX,[0xf8c260]
00e0237a  488d8c24f8020000        LEA RCX,[RSP + 0x2f8]
00e02382  e8391e61ff              CALL 0x004141c0
00e02387  31c0                    XOR EAX,EAX
00e02389  31c9                    XOR ECX,ECX
00e0238b  e97b030000              JMP 0x00e0270b
00e02390  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e02398  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00e023a0  e90d030000              JMP 0x00e026b2
00e023a5  488d05b49e1800          LEA RAX,[0xf8c260]
00e023ac  e8cfff60ff              CALL 0x00412380
00e023b1  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e023b9  e8220a61ff              CALL 0x00412de0
00e023be  833d1b72490100          CMP dword ptr [0x022995e0],0x0
00e023c5  750a                    JNZ 0x00e023d1
00e023c7  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e023cf  eb17                    JMP 0x00e023e8
00e023d1  e8ea1867ff              CALL 0x00473cc0
00e023d6  498903                  MOV qword ptr [R11],RAX
00e023d9  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e023e1  488b11                  MOV RDX,qword ptr [RCX]
00e023e4  49895308                MOV qword ptr [R11 + 0x8],RDX
00e023e8  488901                  MOV qword ptr [RCX],RAX
00e023eb  488b8424f00a0000        MOV RAX,qword ptr [RSP + 0xaf0]
00e023f3  488b9c24f80a0000        MOV RBX,qword ptr [RSP + 0xaf8]
00e023fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e02400  e8bb5df1ff              CALL 0x00d181c0
00e02405  4889d9                  MOV RCX,RBX
00e02408  4889c3                  MOV RBX,RAX
00e0240b  31c0                    XOR EAX,EAX
00e0240d  e8ae7565ff              CALL 0x004599c0
00e02412  488d3d07401200          LEA RDI,[0xf26420]
00e02419  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00e02421  e8da8f71ff              CALL 0x0051b400
00e02426  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e0242e  488b19                  MOV RBX,qword ptr [RCX]
00e02431  4885db                  TEST RBX,RBX
00e02434  7405                    JZ 0x00e0243b
00e02436  488b13                  MOV RDX,qword ptr [RBX]
00e02439  eb05                    JMP 0x00e02440
00e0243b  31d2                    XOR EDX,EDX
00e0243d  0f1f00                  NOP dword ptr [RAX]
00e02440  4885d2                  TEST RDX,RDX
00e02443  7e4b                    JLE 0x00e02490
00e02445  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00e0244d  488d7fe0                LEA RDI,[RDI + -0x20]
00e02451  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0245a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e02460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02465  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0246a  e81c1f67ff              CALL 0x0047438b
00e0246f  488b6d00                MOV RBP,qword ptr [RBP]
00e02473  488d05e69d1800          LEA RAX,[0xf8c260]
00e0247a  488d8c24f8020000        LEA RCX,[RSP + 0x2f8]
00e02482  e8391d61ff              CALL 0x004141c0
00e02487  31c0                    XOR EAX,EAX
00e02489  31c9                    XOR ECX,ECX
00e0248b  e905020000              JMP 0x00e02695
00e02490  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e02498  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00e024a0  488b9424e80a0000        MOV RDX,qword ptr [RSP + 0xae8]
00e024a8  4c8b4238                MOV R8,qword ptr [RDX + 0x38]
00e024ac  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00e024b0  4d8b4028                MOV R8,qword ptr [R8 + 0x28]
00e024b4  488b9c24f00a0000        MOV RBX,qword ptr [RSP + 0xaf0]
00e024bc  4889cf                  MOV RDI,RCX
00e024bf  4889c6                  MOV RSI,RAX
00e024c2  4889d0                  MOV RAX,RDX
00e024c5  488b8c24f80a0000        MOV RCX,qword ptr [RSP + 0xaf8]
00e024cd  41ffd0                  CALL R8
00e024d0  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e024d8  48899c24c8020000        MOV qword ptr [RSP + 0x2c8],RBX
00e024e0  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e024e8  4889bc24d8020000        MOV qword ptr [RSP + 0x2d8],RDI
00e024f0  4889b424e0020000        MOV qword ptr [RSP + 0x2e0],RSI
00e024f8  4c898424e8020000        MOV qword ptr [RSP + 0x2e8],R8
00e02500  4c898c24f0020000        MOV qword ptr [RSP + 0x2f0],R9
00e02508  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00e02510  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e02518  0f108424c8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2c8]
00e02520  0f11842490020000        MOVUPS xmmword ptr [RSP + 0x290],XMM0
00e02528  0f108424d8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2d8]
00e02530  0f118424a0020000        MOVUPS xmmword ptr [RSP + 0x2a0],XMM0
00e02538  0f108424e8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2e8]
00e02540  0f118424b0020000        MOVUPS xmmword ptr [RSP + 0x2b0],XMM0
00e02548  4883bc24b802000000      CMP qword ptr [RSP + 0x2b8],0x0
00e02551  747f                    JZ 0x00e025d2
00e02553  90                      NOP
00e02554  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e0255c  488d1d5d7f1300          LEA RBX,[0xf3a4c0]
00e02563  488d0d3619cf00          LEA RCX,[0x1af3ea0]
00e0256a  488d3d8f7f1300          LEA RDI,[0xf3a500]
00e02571  488d3550054101          LEA RSI,[0x2212ac8]
00e02578  e863b867ff              CALL 0x0047dde0
00e0257d  488b942438080000        MOV RDX,qword ptr [RSP + 0x838]
00e02585  4889942490090000        MOV qword ptr [RSP + 0x990],RDX
00e0258d  488dbc2498090000        LEA RDI,[RSP + 0x998]
00e02595  488db42440080000        LEA RSI,[RSP + 0x840]
00e0259d  0f1f00                  NOP dword ptr [RAX]
00e025a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e025a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e025aa  e86b2067ff              CALL 0x0047461a
00e025af  488b6d00                MOV RBP,qword ptr [RBP]
00e025b3  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e025bb  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e025c3  31c9                    XOR ECX,ECX
00e025c5  31ff                    XOR EDI,EDI
00e025c7  31f6                    XOR ESI,ESI
00e025c9  4881c428080000          ADD RSP,0x828
00e025d0  5d                      POP RBP
00e025d1  c3                      RET
00e025d2  90                      NOP
00e025d3  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e025db  488d1dde7e1300          LEA RBX,[0xf3a4c0]
00e025e2  488d0dc718cf00          LEA RCX,[0x1af3eb0]
00e025e9  488d3d107f1300          LEA RDI,[0xf3a500]
00e025f0  488d35d1044101          LEA RSI,[0x2212ac8]
00e025f7  e8e4b767ff              CALL 0x0047dde0
00e025fc  488b942438080000        MOV RDX,qword ptr [RSP + 0x838]
00e02604  4889942490090000        MOV qword ptr [RSP + 0x990],RDX
00e0260c  488dbc2498090000        LEA RDI,[RSP + 0x998]
00e02614  488db42440080000        LEA RSI,[RSP + 0x840]
00e0261c  0f1f4000                NOP dword ptr [RAX]
00e02620  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02625  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0262a  e8eb1f67ff              CALL 0x0047461a
00e0262f  488b6d00                MOV RBP,qword ptr [RBP]
00e02633  31c0                    XOR EAX,EAX
00e02635  31db                    XOR EBX,EBX
00e02637  31c9                    XOR ECX,ECX
00e02639  4889c7                  MOV RDI,RAX
00e0263c  4889de                  MOV RSI,RBX
00e0263f  4881c428080000          ADD RSP,0x828
00e02646  5d                      POP RBP
00e02647  c3                      RET
00e02648  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e02650  488b3a                  MOV RDI,qword ptr [RDX]
00e02653  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e02657  4889cb                  MOV RBX,RCX
00e0265a  4889c1                  MOV RCX,RAX
00e0265d  31c0                    XOR EAX,EAX
00e0265f  90                      NOP
00e02660  e81b6e65ff              CALL 0x00459480
00e02665  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e0266d  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e02675  488d8424f8020000        LEA RAX,[RSP + 0x2f8]
00e0267d  0f1f00                  NOP dword ptr [RAX]
00e02680  e8db1d61ff              CALL 0x00414460
00e02685  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e0268d  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e02695  4883bc24f802000000      CMP qword ptr [RSP + 0x2f8],0x0
00e0269e  6690                    NOP
00e026a0  75a6                    JNZ 0x00e02648
00e026a2  e9f9fdffff              JMP 0x00e024a0
00e026a7  4c89c8                  MOV RAX,R9
00e026aa  4889d1                  MOV RCX,RDX
00e026ad  e9eefdffff              JMP 0x00e024a0
00e026b2  4c8d05077e1300          LEA R8,[0xf3a4c0]
00e026b9  4989c1                  MOV R9,RAX
00e026bc  4889ca                  MOV RDX,RCX
00e026bf  90                      NOP
00e026c0  ebe5                    JMP 0x00e026a7
00e026c2  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e026ca  488b3a                  MOV RDI,qword ptr [RDX]
00e026cd  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e026d1  4889cb                  MOV RBX,RCX
00e026d4  4889c1                  MOV RCX,RAX
00e026d7  31c0                    XOR EAX,EAX
00e026d9  e8a26d65ff              CALL 0x00459480
00e026de  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e026e6  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e026ee  488d8424f8020000        LEA RAX,[RSP + 0x2f8]
00e026f6  e8651d61ff              CALL 0x00414460
00e026fb  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e02703  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e0270b  4883bc24f802000000      CMP qword ptr [RSP + 0x2f8],0x0
00e02714  75ac                    JNZ 0x00e026c2
00e02716  eb9a                    JMP 0x00e026b2
00e02718  4889c1                  MOV RCX,RAX
00e0271b  4c89d0                  MOV RAX,R10
00e0271e  6690                    NOP
00e02720  e83b1967ff              CALL 0x00474060
00e02725  4889c1                  MOV RCX,RAX
00e02728  4c89d0                  MOV RAX,R10
00e0272b  e8301967ff              CALL 0x00474060
00e02730  4983c010                ADD R8,0x10
00e02734  48ffc0                  INC RAX
00e02737  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e02740  4839d0                  CMP RAX,RDX
00e02743  0f8d0c010000            JGE 0x00e02855
00e02749  4d8b08                  MOV R9,qword ptr [R8]
00e0274c  4d85c9                  TEST R9,R9
00e0274f  0f84f4000000            JZ 0x00e02849
00e02755  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e0275d  4c89842468020000        MOV qword ptr [RSP + 0x268],R8
00e02765  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e02769  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e0276d  4181fab8cd7807          CMP R10D,0x778cdb8
00e02774  7553                    JNZ 0x00e027c9
00e02776  4c8d15437d1300          LEA R10,[0xf3a4c0]
00e0277d  0f1f00                  NOP dword ptr [RAX]
00e02780  4d39d1                  CMP R9,R10
00e02783  7538                    JNZ 0x00e027bd
00e02785  498b3b                  MOV RDI,qword ptr [R11]
00e02788  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e0278c  31c0                    XOR EAX,EAX
00e0278e  e8ed6c65ff              CALL 0x00459480
00e02793  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e0279b  4c8b842468020000        MOV R8,qword ptr [RSP + 0x268]
00e027a3  4c8d1556a01800          LEA R10,[0xf8c800]
00e027aa  4889d9                  MOV RCX,RBX
00e027ad  4889c3                  MOV RBX,RAX
00e027b0  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e027b8  e973ffffff              JMP 0x00e02730
00e027bd  4c8d153ca01800          LEA R10,[0xf8c800]
00e027c4  e967ffffff              JMP 0x00e02730
00e027c9  4181faa495a138          CMP R10D,0x38a195a4
00e027d0  756b                    JNZ 0x00e0283d
00e027d2  4c8d1527a01800          LEA R10,[0xf8c800]
00e027d9  0f1f8000000000          NOP dword ptr [RAX]
00e027e0  4d39d1                  CMP R9,R10
00e027e3  0f8547ffffff            JNZ 0x00e02730
00e027e9  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e027f1  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e027f9  488dbc2458030000        LEA RDI,[RSP + 0x358]
00e02801  488d7fe0                LEA RDI,[RDI + -0x20]
00e02805  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0280a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0280f  e8771b67ff              CALL 0x0047438b
00e02814  488b6d00                MOV RBP,qword ptr [RBP]
00e02818  4c89d0                  MOV RAX,R10
00e0281b  4c89db                  MOV RBX,R11
00e0281e  488d8c2458030000        LEA RCX,[RSP + 0x358]
00e02826  e8951961ff              CALL 0x004141c0
00e0282b  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e02833  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00e0283b  eb58                    JMP 0x00e02895
00e0283d  4c8d15bc9f1800          LEA R10,[0xf8c800]
00e02844  e9e7feffff              JMP 0x00e02730
00e02849  4c8d15b09f1800          LEA R10,[0xf8c800]
00e02850  e9dbfeffff              JMP 0x00e02730
00e02855  4c8d05647c1300          LEA R8,[0xf3a4c0]
00e0285c  4989c9                  MOV R9,RCX
00e0285f  4889da                  MOV RDX,RBX
00e02862  e933f9ffff              JMP 0x00e0219a
00e02867  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e0286f  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e02877  488d842458030000        LEA RAX,[RSP + 0x358]
00e0287f  90                      NOP
00e02880  e8db1b61ff              CALL 0x00414460
00e02885  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e0288d  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e02895  4883bc245803000000      CMP qword ptr [RSP + 0x358],0x0
00e0289e  6690                    NOP
00e028a0  7463                    JZ 0x00e02905
00e028a2  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e028aa  4c8b02                  MOV R8,qword ptr [RDX]
00e028ad  4d85c0                  TEST R8,R8
00e028b0  7447                    JZ 0x00e028f9
00e028b2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e028ba  752b                    JNZ 0x00e028e7
00e028bc  4c8d0dfd7b1300          LEA R9,[0xf3a4c0]
00e028c3  4d39c8                  CMP R8,R9
00e028c6  7526                    JNZ 0x00e028ee
00e028c8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e028cc  488b3a                  MOV RDI,qword ptr [RDX]
00e028cf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e028d3  4889cb                  MOV RBX,RCX
00e028d6  4889c1                  MOV RCX,RAX
00e028d9  31c0                    XOR EAX,EAX
00e028db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e028e0  e89b6b65ff              CALL 0x00459480
00e028e5  eb80                    JMP 0x00e02867
00e028e7  4c8d0dd27b1300          LEA R9,[0xf3a4c0]
00e028ee  4889c3                  MOV RBX,RAX
00e028f1  4889c8                  MOV RAX,RCX
00e028f4  e96effffff              JMP 0x00e02867
00e028f9  4889c3                  MOV RBX,RAX
00e028fc  4889c8                  MOV RAX,RCX
00e028ff  90                      NOP
00e02900  e962ffffff              JMP 0x00e02867
00e02905  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e0290d  4c8b842468020000        MOV R8,qword ptr [RSP + 0x268]
00e02915  4c8d15e49e1800          LEA R10,[0xf8c800]
00e0291c  4889cb                  MOV RBX,RCX
00e0291f  4889c1                  MOV RCX,RAX
00e02922  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e0292a  e901feffff              JMP 0x00e02730
00e0292f  4889c1                  MOV RCX,RAX
00e02932  4889d0                  MOV RAX,RDX
00e02935  e8261767ff              CALL 0x00474060
00e0293a  4c8b9c2458020000        MOV R11,qword ptr [RSP + 0x258]
00e02942  4983c310                ADD R11,0x10
00e02946  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e0294e  48ffc1                  INC RCX
00e02951  4c8b942420020000        MOV R10,qword ptr [RSP + 0x220]
00e02959  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e02961  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e02969  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e02971  4c8d0d68761200          LEA R9,[0xf29fe0]
00e02978  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e02980  4c39d1                  CMP RCX,R10
00e02983  0f8dfff6ffff            JGE 0x00e02088
00e02989  498b33                  MOV RSI,qword ptr [R11]
00e0298c  488d1d6d9e1800          LEA RBX,[0xf8c800]
00e02993  4839de                  CMP RSI,RBX
00e02996  0f85d3000000            JNZ 0x00e02a6f
00e0299c  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e029a4  4c899c2458020000        MOV qword ptr [RSP + 0x258],R11
00e029ac  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e029b0  4889d8                  MOV RAX,RBX
00e029b3  4889d3                  MOV RBX,RDX
00e029b6  488d0d867b2e00          LEA RCX,[0x10ea543]
00e029bd  bf04000000              MOV EDI,0x4
00e029c2  e8f94c61ff              CALL 0x004176c0
00e029c7  488b10                  MOV RDX,qword ptr [RAX]
00e029ca  488d35ef7a1300          LEA RSI,[0xf3a4c0]
00e029d1  4839f2                  CMP RDX,RSI
00e029d4  0f8560ffffff            JNZ 0x00e0293a
00e029da  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e029de  4889d0                  MOV RAX,RDX
00e029e1  488d0d38efce00          LEA RCX,[0x1af1920]
00e029e8  e8d35e60ff              CALL 0x004088c0
00e029ed  84c0                    TEST AL,AL
00e029ef  750c                    JNZ 0x00e029fd
00e029f1  488d35c87a1300          LEA RSI,[0xf3a4c0]
00e029f8  e93dffffff              JMP 0x00e0293a
00e029fd  90                      NOP
00e029fe  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e02a06  488d1db37a1300          LEA RBX,[0xf3a4c0]
00e02a0d  488d0d9c14cf00          LEA RCX,[0x1af3eb0]
00e02a14  488d3de57a1300          LEA RDI,[0xf3a500]
00e02a1b  488d35a6004101          LEA RSI,[0x2212ac8]
00e02a22  e8b9b367ff              CALL 0x0047dde0
00e02a27  488b942438080000        MOV RDX,qword ptr [RSP + 0x838]
00e02a2f  4889942490090000        MOV qword ptr [RSP + 0x990],RDX
00e02a37  488dbc2498090000        LEA RDI,[RSP + 0x998]
00e02a3f  488db42440080000        LEA RSI,[RSP + 0x840]
00e02a47  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02a4c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02a51  e8c41b67ff              CALL 0x0047461a
00e02a56  488b6d00                MOV RBP,qword ptr [RBP]
00e02a5a  31c0                    XOR EAX,EAX
00e02a5c  31db                    XOR EBX,EBX
00e02a5e  31c9                    XOR ECX,ECX
00e02a60  4889c7                  MOV RDI,RAX
00e02a63  4889de                  MOV RSI,RBX
00e02a66  4881c428080000          ADD RSP,0x828
00e02a6d  5d                      POP RBP
00e02a6e  c3                      RET
00e02a6f  4889f0                  MOV RAX,RSI
00e02a72  488d0da7201700          LEA RCX,[0xf74b20]
00e02a79  e8c2ce60ff              CALL 0x0040f940
00e02a7f  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e02a87  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e02a8f  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e02a97  4889bc24d0020000        MOV qword ptr [RSP + 0x2d0],RDI
00e02a9f  90                      NOP
00e02aa0  e83bf366ff              CALL 0x00471de0
00e02aa5  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e02aad  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e02ab5  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e02abd  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e02ac5  e9d6f2ffff              JMP 0x00e01da0
