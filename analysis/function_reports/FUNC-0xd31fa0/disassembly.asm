// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::app/internal/web/service/chat_service/entity.BuildSecurityTrace
// function_id: FUNC-0xd31fa0
// entry: 0xd31fa0  body_end(excl): 0xd321a9
// instructions: 143

00d31fa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31fa4  0f86e2010000            JBE 0x00d3218c
00d31faa  55                      PUSH RBP
00d31fab  4889e5                  MOV RBP,RSP
00d31fae  4883ec78                SUB RSP,0x78
00d31fb2  4885c0                  TEST RAX,RAX
00d31fb5  740b                    JZ 0x00d31fc2
00d31fb7  488b5020                MOV RDX,qword ptr [RAX + 0x20]
00d31fbb  488b7028                MOV RSI,qword ptr [RAX + 0x28]
00d31fbf  90                      NOP
00d31fc0  eb04                    JMP 0x00d31fc6
00d31fc2  31f6                    XOR ESI,ESI
00d31fc4  31d2                    XOR EDX,EDX
00d31fc6  4885db                  TEST RBX,RBX
00d31fc9  7424                    JZ 0x00d31fef
00d31fcb  488b3b                  MOV RDI,qword ptr [RBX]
00d31fce  4885ff                  TEST RDI,RDI
00d31fd1  740c                    JZ 0x00d31fdf
00d31fd3  4c8b07                  MOV R8,qword ptr [RDI]
00d31fd6  488b7f08                MOV RDI,qword ptr [RDI + 0x8]
00d31fda  4885db                  TEST RBX,RBX
00d31fdd  eb1b                    JMP 0x00d31ffa
00d31fdf  4885db                  TEST RBX,RBX
00d31fe2  bf00000000              MOV EDI,0x0
00d31fe7  41b800000000            MOV R8D,0x0
00d31fed  eb0b                    JMP 0x00d31ffa
00d31fef  bf00000000              MOV EDI,0x0
00d31ff4  41b800000000            MOV R8D,0x0
00d31ffa  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d32002  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d3200a  741a                    JZ 0x00d32026
00d3200c  4c8b4b08                MOV R9,qword ptr [RBX + 0x8]
00d32010  4d85c9                  TEST R9,R9
00d32013  7409                    JZ 0x00d3201e
00d32015  4d8b11                  MOV R10,qword ptr [R9]
00d32018  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00d3201c  eb0e                    JMP 0x00d3202c
00d3201e  4531c9                  XOR R9D,R9D
00d32021  4531d2                  XOR R10D,R10D
00d32024  eb06                    JMP 0x00d3202c
00d32026  4531c9                  XOR R9D,R9D
00d32029  4531d2                  XOR R10D,R10D
00d3202c  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00d32032  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00d32038  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00d3203e  4889742450              MOV qword ptr [RSP + 0x50],RSI
00d32043  4889542448              MOV qword ptr [RSP + 0x48],RDX
00d32048  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d3204d  4c89442458              MOV qword ptr [RSP + 0x58],R8
00d32052  4c894c2470              MOV qword ptr [RSP + 0x70],R9
00d32057  4c89542468              MOV qword ptr [RSP + 0x68],R10
00d3205c  488d442448              LEA RAX,[RSP + 0x48]
00d32061  bb03000000              MOV EBX,0x3
00d32066  4889d9                  MOV RCX,RBX
00d32069  e852010000              CALL 0x00d321c0
00d3206e  4885db                  TEST RBX,RBX
00d32071  0f848b000000            JZ 0x00d32102
00d32077  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d3207f  90                      NOP
00d32080  4885c9                  TEST RCX,RCX
00d32083  7411                    JZ 0x00d32096
00d32085  488b4930                MOV RCX,qword ptr [RCX + 0x30]
00d32089  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d32091  4885d2                  TEST RDX,RDX
00d32094  eb10                    JMP 0x00d320a6
00d32096  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d3209e  4885d2                  TEST RDX,RDX
00d320a1  b900000000              MOV ECX,0x0
00d320a6  741b                    JZ 0x00d320c3
00d320a8  488b32                  MOV RSI,qword ptr [RDX]
00d320ab  4885f6                  TEST RSI,RSI
00d320ae  7409                    JZ 0x00d320b9
00d320b0  488b7638                MOV RSI,qword ptr [RSI + 0x38]
00d320b4  4885d2                  TEST RDX,RDX
00d320b7  eb0f                    JMP 0x00d320c8
00d320b9  4885d2                  TEST RDX,RDX
00d320bc  be00000000              MOV ESI,0x0
00d320c1  eb05                    JMP 0x00d320c8
00d320c3  be00000000              MOV ESI,0x0
00d320c8  7413                    JZ 0x00d320dd
00d320ca  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d320ce  4885d2                  TEST RDX,RDX
00d320d1  7406                    JZ 0x00d320d9
00d320d3  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d320d7  eb06                    JMP 0x00d320df
00d320d9  31d2                    XOR EDX,EDX
00d320db  eb02                    JMP 0x00d320df
00d320dd  31d2                    XOR EDX,EDX
00d320df  440f117c2428            MOVUPS xmmword ptr [RSP + 0x28],XMM15
00d320e5  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00d320eb  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00d320f0  4889742430              MOV qword ptr [RSP + 0x30],RSI
00d320f5  4889542438              MOV qword ptr [RSP + 0x38],RDX
00d320fa  31c9                    XOR ECX,ECX
00d320fc  31d2                    XOR EDX,EDX
00d320fe  6690                    NOP
00d32100  eb0e                    JMP 0x00d32110
00d32102  31c0                    XOR EAX,EAX
00d32104  4883c478                ADD RSP,0x78
00d32108  5d                      POP RBP
00d32109  c3                      RET
00d3210a  48ffc1                  INC RCX
00d3210d  4889f2                  MOV RDX,RSI
00d32110  4883f903                CMP RCX,0x3
00d32114  7d23                    JGE 0x00d32139
00d32116  488b74cc28              MOV RSI,qword ptr [RSP + RCX*0x8 + 0x28]
00d3211b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d32120  4885f6                  TEST RSI,RSI
00d32123  7505                    JNZ 0x00d3212a
00d32125  4889d6                  MOV RSI,RDX
00d32128  ebe0                    JMP 0x00d3210a
00d3212a  4885d2                  TEST RDX,RDX
00d3212d  74db                    JZ 0x00d3210a
00d3212f  4839f2                  CMP RDX,RSI
00d32132  7fd6                    JG 0x00d3210a
00d32134  4889d6                  MOV RSI,RDX
00d32137  ebd1                    JMP 0x00d3210a
00d32139  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d3213e  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00d32143  4889542418              MOV qword ptr [RSP + 0x18],RDX
00d32148  488d0591c62b00          LEA RAX,[0xfee7e0]
00d3214f  e82c026eff              CALL 0x00412380
00d32154  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d32159  48894808                MOV qword ptr [RAX + 0x8],RCX
00d3215d  833d7c74560100          CMP dword ptr [0x022995e0],0x0
00d32164  7507                    JNZ 0x00d3216d
00d32166  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d3216b  eb0d                    JMP 0x00d3217a
00d3216d  e82e1b74ff              CALL 0x00473ca0
00d32172  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d32177  49890b                  MOV qword ptr [R11],RCX
00d3217a  488908                  MOV qword ptr [RAX],RCX
00d3217d  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d32182  48894810                MOV qword ptr [RAX + 0x10],RCX
00d32186  4883c478                ADD RSP,0x78
00d3218a  5d                      POP RBP
00d3218b  c3                      RET
00d3218c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d32191  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d32196  e845fc73ff              CALL 0x00471de0
00d3219b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d321a0  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d321a5  e9f6fdffff              JMP 0x00d31fa0
