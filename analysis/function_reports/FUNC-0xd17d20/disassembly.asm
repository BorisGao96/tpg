// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamMessageString
// function_id: FUNC-0xd17d20
// entry: 0xd17d20  body_end(excl): 0xd17dc8
// instructions: 48

00d17d20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17d24  0f8681000000            JBE 0x00d17dab
00d17d2a  55                      PUSH RBP
00d17d2b  4889e5                  MOV RBP,RSP
00d17d2e  4883ec18                SUB RSP,0x18
00d17d32  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17d37  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17d3c  0f1f4000                NOP dword ptr [RAX]
00d17d40  e87bf7ffff              CALL 0x00d174c0
00d17d45  84c0                    TEST AL,AL
00d17d47  7548                    JNZ 0x00d17d91
00d17d49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17d4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17d52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17d57  488d1d31d93d00          LEA RBX,[0x10f568f]
00d17d5e  b908000000              MOV ECX,0x8
00d17d63  ffd2                    CALL RDX
00d17d65  84c9                    TEST CL,CL
00d17d67  741e                    JZ 0x00d17d87
00d17d69  4885c0                  TEST RAX,RAX
00d17d6c  7419                    JZ 0x00d17d87
00d17d6e  488d154b272200          LEA RDX,[0xf3a4c0]
00d17d75  4839d0                  CMP RAX,RDX
00d17d78  7521                    JNZ 0x00d17d9b
00d17d7a  488b03                  MOV RAX,qword ptr [RBX]
00d17d7d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17d81  4883c418                ADD RSP,0x18
00d17d85  5d                      POP RBP
00d17d86  c3                      RET
00d17d87  31c0                    XOR EAX,EAX
00d17d89  31db                    XOR EBX,EBX
00d17d8b  4883c418                ADD RSP,0x18
00d17d8f  5d                      POP RBP
00d17d90  c3                      RET
00d17d91  31c0                    XOR EAX,EAX
00d17d93  31db                    XOR EBX,EBX
00d17d95  4883c418                ADD RSP,0x18
00d17d99  5d                      POP RBP
00d17d9a  c3                      RET
00d17d9b  4889d3                  MOV RBX,RDX
00d17d9e  488d0d7bcd2500          LEA RCX,[0xf74b20]
00d17da5  e8967b6fff              CALL 0x0040f940
00d17dab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17db0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17db5  e826a075ff              CALL 0x00471de0
00d17dba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17dbf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17dc4  e957ffffff              JMP 0x00d17d20
