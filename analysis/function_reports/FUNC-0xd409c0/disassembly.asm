// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::type:.eq.app/internal/web/repository/api_repo/openai_model_repo.repo
// function_id: FUNC-0xd409c0
// entry: 0xd409c0  body_end(excl): 0xd40a44
// instructions: 39

00d409c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d409c4  7660                    JBE 0x00d40a26
00d409c6  55                      PUSH RBP
00d409c7  4889e5                  MOV RBP,RSP
00d409ca  4883ec18                SUB RSP,0x18
00d409ce  488b10                  MOV RDX,qword ptr [RAX]
00d409d1  483913                  CMP qword ptr [RBX],RDX
00d409d4  7548                    JNZ 0x00d40a1e
00d409d6  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d409db  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d409e0  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00d409e4  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d409e8  4889d0                  MOV RAX,RDX
00d409eb  4889f3                  MOV RBX,RSI
00d409ee  e88d7f6cff              CALL 0x00408980
00d409f3  84c0                    TEST AL,AL
00d409f5  7427                    JZ 0x00d40a1e
00d409f7  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d409fc  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d40a00  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d40a05  48394610                CMP qword ptr [RSI + 0x10],RAX
00d40a09  7404                    JZ 0x00d40a0f
00d40a0b  31c0                    XOR EAX,EAX
00d40a0d  eb11                    JMP 0x00d40a20
00d40a0f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d40a13  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d40a17  e8647f6cff              CALL 0x00408980
00d40a1c  eb02                    JMP 0x00d40a20
00d40a1e  31c0                    XOR EAX,EAX
00d40a20  4883c418                ADD RSP,0x18
00d40a24  5d                      POP RBP
00d40a25  c3                      RET
00d40a26  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d40a2b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d40a30  e8ab1373ff              CALL 0x00471de0
00d40a35  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d40a3a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d40a3f  90                      NOP
00d40a40  e97bffffff              JMP 0x00d409c0
