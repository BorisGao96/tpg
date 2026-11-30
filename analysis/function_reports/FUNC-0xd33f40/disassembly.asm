// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).getDomain
// function_id: FUNC-0xd33f40
// entry: 0xd33f40  body_end(excl): 0xd340b5
// instructions: 92

00d33f40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d33f44  0f861c010000            JBE 0x00d34066
00d33f4a  55                      PUSH RBP
00d33f4b  4889e5                  MOV RBP,RSP
00d33f4e  4883ec28                SUB RSP,0x28
00d33f52  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d33f57  4c894c2468              MOV qword ptr [RSP + 0x68],R9
00d33f5c  4c89442460              MOV qword ptr [RSP + 0x60],R8
00d33f61  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d33f66  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d33f6b  4889d8                  MOV RAX,RBX
00d33f6e  4889cb                  MOV RBX,RCX
00d33f71  e82a61feff              CALL 0x00d1a0a0
00d33f76  84c0                    TEST AL,AL
00d33f78  743f                    JZ 0x00d33fb9
00d33f7a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d33f7f  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00d33f83  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00d33f87  488b5628                MOV RDX,qword ptr [RSI + 0x28]
00d33f8b  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00d33f90  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d33f95  ffd2                    CALL RDX
00d33f97  4885db                  TEST RBX,RBX
00d33f9a  751d                    JNZ 0x00d33fb9
00d33f9c  4889c3                  MOV RBX,RAX
00d33f9f  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d33fa4  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d33fa9  488d0510862500          LEA RAX,[0xf8c5c0]
00d33fb0  e8cb3a6eff              CALL 0x00417a80
00d33fb5  84db                    TEST BL,BL
00d33fb7  750a                    JNZ 0x00d33fc3
00d33fb9  31c0                    XOR EAX,EAX
00d33fbb  31db                    XOR EBX,EBX
00d33fbd  4883c428                ADD RSP,0x28
00d33fc1  5d                      POP RBP
00d33fc2  c3                      RET
00d33fc3  488b08                  MOV RCX,qword ptr [RAX]
00d33fc6  48894c2420              MOV qword ptr [RSP + 0x20],RCX
00d33fcb  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d33fd0  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d33fd5  e8466bfeff              CALL 0x00d1ab20
00d33fda  4889c1                  MOV RCX,RAX
00d33fdd  4889df                  MOV RDI,RBX
00d33fe0  488d0579822500          LEA RAX,[0xf8c260]
00d33fe7  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d33fec  e8cf366eff              CALL 0x004176c0
00d33ff1  4883780800              CMP qword ptr [RAX + 0x8],0x0
00d33ff6  7436                    JZ 0x00d3402e
00d33ff8  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d33ffd  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d34002  e8196bfeff              CALL 0x00d1ab20
00d34007  4889c1                  MOV RCX,RAX
00d3400a  4889df                  MOV RDI,RBX
00d3400d  488d054c822500          LEA RAX,[0xf8c260]
00d34014  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d34019  e8a2366eff              CALL 0x004176c0
00d3401e  488b08                  MOV RCX,qword ptr [RAX]
00d34021  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d34025  4889c8                  MOV RAX,RCX
00d34028  4883c428                ADD RSP,0x28
00d3402c  5d                      POP RBP
00d3402d  c3                      RET
00d3402e  488b0d2bf15201          MOV RCX,qword ptr [0x02263160]
00d34035  488b052cf15201          MOV RAX,qword ptr [0x02263168]
00d3403c  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00d34040  ffd1                    CALL RCX
00d34042  4889c1                  MOV RCX,RAX
00d34045  4889df                  MOV RDI,RBX
00d34048  488d0511822500          LEA RAX,[0xf8c260]
00d3404f  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d34054  e867366eff              CALL 0x004176c0
00d34059  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d3405d  488b00                  MOV RAX,qword ptr [RAX]
00d34060  4883c428                ADD RSP,0x28
00d34064  5d                      POP RBP
00d34065  c3                      RET
00d34066  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3406b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d34070  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d34075  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3407a  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3407f  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d34084  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d34089  e852dd73ff              CALL 0x00471de0
00d3408e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d34093  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d34098  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3409d  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d340a2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d340a7  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d340ac  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d340b1  e98afeffff              JMP 0x00d33f40
