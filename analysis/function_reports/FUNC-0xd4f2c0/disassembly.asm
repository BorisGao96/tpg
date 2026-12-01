// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::type:.eq.app/internal/web/repository/api_repo/sensitive_word_repo.InterventionAnswerResult
// function_id: FUNC-0xd4f2c0
// entry: 0xd4f2c0  body_end(excl): 0xd4f37c
// instructions: 52

00d4f2c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d4f2c4  0f8695000000            JBE 0x00d4f35f
00d4f2ca  55                      PUSH RBP
00d4f2cb  4889e5                  MOV RBP,RSP
00d4f2ce  4883ec18                SUB RSP,0x18
00d4f2d2  488b10                  MOV RDX,qword ptr [RAX]
00d4f2d5  483913                  CMP qword ptr [RBX],RDX
00d4f2d8  757d                    JNZ 0x00d4f357
00d4f2da  488b5310                MOV RDX,qword ptr [RBX + 0x10]
00d4f2de  6690                    NOP
00d4f2e0  48395010                CMP qword ptr [RAX + 0x10],RDX
00d4f2e4  7571                    JNZ 0x00d4f357
00d4f2e6  488b5020                MOV RDX,qword ptr [RAX + 0x20]
00d4f2ea  48395320                CMP qword ptr [RBX + 0x20],RDX
00d4f2ee  7567                    JNZ 0x00d4f357
00d4f2f0  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00d4f2f4  48394b30                CMP qword ptr [RBX + 0x30],RCX
00d4f2f8  755d                    JNZ 0x00d4f357
00d4f2fa  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4f2ff  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d4f304  488b5328                MOV RDX,qword ptr [RBX + 0x28]
00d4f308  488b7028                MOV RSI,qword ptr [RAX + 0x28]
00d4f30c  4889f0                  MOV RAX,RSI
00d4f30f  4889d3                  MOV RBX,RDX
00d4f312  e869846bff              CALL 0x00407780
00d4f317  84c0                    TEST AL,AL
00d4f319  743c                    JZ 0x00d4f357
00d4f31b  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d4f320  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d4f324  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d4f329  488b5e08                MOV RBX,qword ptr [RSI + 0x8]
00d4f32d  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00d4f331  e84a846bff              CALL 0x00407780
00d4f336  84c0                    TEST AL,AL
00d4f338  741d                    JZ 0x00d4f357
00d4f33a  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d4f33f  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00d4f343  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d4f348  488b5e18                MOV RBX,qword ptr [RSI + 0x18]
00d4f34c  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00d4f350  e82b846bff              CALL 0x00407780
00d4f355  eb02                    JMP 0x00d4f359
00d4f357  31c0                    XOR EAX,EAX
00d4f359  4883c418                ADD RSP,0x18
00d4f35d  5d                      POP RBP
00d4f35e  c3                      RET
00d4f35f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4f364  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4f369  e8722a72ff              CALL 0x00471de0
00d4f36e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4f373  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4f378  e943ffffff              JMP 0x00d4f2c0
