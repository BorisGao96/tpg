// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiImgSensiCostInt
// function_id: FUNC-0xd1b660
// entry: 0xd1b660  body_end(excl): 0xd1b704
// instructions: 47

00d1b660  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b664  0f867c000000            JBE 0x00d1b6e6
00d1b66a  55                      PUSH RBP
00d1b66b  4889e5                  MOV RBP,RSP
00d1b66e  4883ec18                SUB RSP,0x18
00d1b672  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b677  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b67c  0f1f4000                NOP dword ptr [RAX]
00d1b680  e83bbeffff              CALL 0x00d174c0
00d1b685  84c0                    TEST AL,AL
00d1b687  7542                    JNZ 0x00d1b6cb
00d1b689  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b68e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b692  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b697  488d1d8b993e00          LEA RBX,[0x1105029]
00d1b69e  b915000000              MOV ECX,0x15
00d1b6a3  ffd2                    CALL RDX
00d1b6a5  84c9                    TEST CL,CL
00d1b6a7  741a                    JZ 0x00d1b6c3
00d1b6a9  4885c0                  TEST RAX,RAX
00d1b6ac  7415                    JZ 0x00d1b6c3
00d1b6ae  488d154bf02100          LEA RDX,[0xf3a700]
00d1b6b5  4839d0                  CMP RAX,RDX
00d1b6b8  7519                    JNZ 0x00d1b6d3
00d1b6ba  488b03                  MOV RAX,qword ptr [RBX]
00d1b6bd  4883c418                ADD RSP,0x18
00d1b6c1  5d                      POP RBP
00d1b6c2  c3                      RET
00d1b6c3  31c0                    XOR EAX,EAX
00d1b6c5  4883c418                ADD RSP,0x18
00d1b6c9  5d                      POP RBP
00d1b6ca  c3                      RET
00d1b6cb  31c0                    XOR EAX,EAX
00d1b6cd  4883c418                ADD RSP,0x18
00d1b6d1  5d                      POP RBP
00d1b6d2  c3                      RET
00d1b6d3  4889d3                  MOV RBX,RDX
00d1b6d6  488d0d43942500          LEA RCX,[0xf74b20]
00d1b6dd  0f1f00                  NOP dword ptr [RAX]
00d1b6e0  e85b426fff              CALL 0x0040f940
00d1b6e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b6eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b6f0  e8eb6675ff              CALL 0x00471de0
00d1b6f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b6fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b6ff  90                      NOP
00d1b700  e95bffffff              JMP 0x00d1b660
