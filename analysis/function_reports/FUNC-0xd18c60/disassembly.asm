// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.GetModelParamCostInt
// function_id: FUNC-0xd18c60
// entry: 0xd18c60  body_end(excl): 0xd18d04
// instructions: 47

00d18c60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18c64  0f867c000000            JBE 0x00d18ce6
00d18c6a  55                      PUSH RBP
00d18c6b  4889e5                  MOV RBP,RSP
00d18c6e  4883ec18                SUB RSP,0x18
00d18c72  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18c77  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18c7c  0f1f4000                NOP dword ptr [RAX]
00d18c80  e83be8ffff              CALL 0x00d174c0
00d18c85  84c0                    TEST AL,AL
00d18c87  7542                    JNZ 0x00d18ccb
00d18c89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18c8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18c92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18c97  488d1deeaf3e00          LEA RBX,[0x1103c8c]
00d18c9e  b914000000              MOV ECX,0x14
00d18ca3  ffd2                    CALL RDX
00d18ca5  84c9                    TEST CL,CL
00d18ca7  741a                    JZ 0x00d18cc3
00d18ca9  4885c0                  TEST RAX,RAX
00d18cac  7415                    JZ 0x00d18cc3
00d18cae  488d154b1a2200          LEA RDX,[0xf3a700]
00d18cb5  4839d0                  CMP RAX,RDX
00d18cb8  7519                    JNZ 0x00d18cd3
00d18cba  488b03                  MOV RAX,qword ptr [RBX]
00d18cbd  4883c418                ADD RSP,0x18
00d18cc1  5d                      POP RBP
00d18cc2  c3                      RET
00d18cc3  31c0                    XOR EAX,EAX
00d18cc5  4883c418                ADD RSP,0x18
00d18cc9  5d                      POP RBP
00d18cca  c3                      RET
00d18ccb  31c0                    XOR EAX,EAX
00d18ccd  4883c418                ADD RSP,0x18
00d18cd1  5d                      POP RBP
00d18cd2  c3                      RET
00d18cd3  4889d3                  MOV RBX,RDX
00d18cd6  488d0d43be2500          LEA RCX,[0xf74b20]
00d18cdd  0f1f00                  NOP dword ptr [RAX]
00d18ce0  e85b6c6fff              CALL 0x0040f940
00d18ce6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18ceb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18cf0  e8eb9075ff              CALL 0x00471de0
00d18cf5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18cfa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18cff  90                      NOP
00d18d00  e95bffffff              JMP 0x00d18c60
