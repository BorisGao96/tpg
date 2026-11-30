// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::type:.eq.app/internal/web/repository/api_repo/so_model_repo.repo
// function_id: FUNC-0xd54860
// entry: 0xd54860  body_end(excl): 0xd548e4
// instructions: 39

00d54860  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d54864  7660                    JBE 0x00d548c6
00d54866  55                      PUSH RBP
00d54867  4889e5                  MOV RBP,RSP
00d5486a  4883ec18                SUB RSP,0x18
00d5486e  488b10                  MOV RDX,qword ptr [RAX]
00d54871  483913                  CMP qword ptr [RBX],RDX
00d54874  7548                    JNZ 0x00d548be
00d54876  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d5487b  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d54880  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00d54884  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d54888  4889d0                  MOV RAX,RDX
00d5488b  4889f3                  MOV RBX,RSI
00d5488e  e8ed406bff              CALL 0x00408980
00d54893  84c0                    TEST AL,AL
00d54895  7427                    JZ 0x00d548be
00d54897  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d5489c  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d548a0  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d548a5  48394610                CMP qword ptr [RSI + 0x10],RAX
00d548a9  7404                    JZ 0x00d548af
00d548ab  31c0                    XOR EAX,EAX
00d548ad  eb11                    JMP 0x00d548c0
00d548af  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d548b3  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d548b7  e8c4406bff              CALL 0x00408980
00d548bc  eb02                    JMP 0x00d548c0
00d548be  31c0                    XOR EAX,EAX
00d548c0  4883c418                ADD RSP,0x18
00d548c4  5d                      POP RBP
00d548c5  c3                      RET
00d548c6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d548cb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d548d0  e80bd571ff              CALL 0x00471de0
00d548d5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d548da  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d548df  90                      NOP
00d548e0  e97bffffff              JMP 0x00d54860
