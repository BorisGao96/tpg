// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.OutputDelayCostInt
// function_id: FUNC-0xd18d20
// entry: 0xd18d20  body_end(excl): 0xd18dc4
// instructions: 47

00d18d20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18d24  0f867c000000            JBE 0x00d18da6
00d18d2a  55                      PUSH RBP
00d18d2b  4889e5                  MOV RBP,RSP
00d18d2e  4883ec18                SUB RSP,0x18
00d18d32  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18d37  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18d3c  0f1f4000                NOP dword ptr [RAX]
00d18d40  e87be7ffff              CALL 0x00d174c0
00d18d45  84c0                    TEST AL,AL
00d18d47  7542                    JNZ 0x00d18d8b
00d18d49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18d4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18d52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18d57  488d1d686e3e00          LEA RBX,[0x10ffbc6]
00d18d5e  b911000000              MOV ECX,0x11
00d18d63  ffd2                    CALL RDX
00d18d65  84c9                    TEST CL,CL
00d18d67  741a                    JZ 0x00d18d83
00d18d69  4885c0                  TEST RAX,RAX
00d18d6c  7415                    JZ 0x00d18d83
00d18d6e  488d158b192200          LEA RDX,[0xf3a700]
00d18d75  4839d0                  CMP RAX,RDX
00d18d78  7519                    JNZ 0x00d18d93
00d18d7a  488b03                  MOV RAX,qword ptr [RBX]
00d18d7d  4883c418                ADD RSP,0x18
00d18d81  5d                      POP RBP
00d18d82  c3                      RET
00d18d83  31c0                    XOR EAX,EAX
00d18d85  4883c418                ADD RSP,0x18
00d18d89  5d                      POP RBP
00d18d8a  c3                      RET
00d18d8b  31c0                    XOR EAX,EAX
00d18d8d  4883c418                ADD RSP,0x18
00d18d91  5d                      POP RBP
00d18d92  c3                      RET
00d18d93  4889d3                  MOV RBX,RDX
00d18d96  488d0d83bd2500          LEA RCX,[0xf74b20]
00d18d9d  0f1f00                  NOP dword ptr [RAX]
00d18da0  e89b6b6fff              CALL 0x0040f940
00d18da6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18dab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18db0  e82b9075ff              CALL 0x00471de0
00d18db5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18dba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18dbf  90                      NOP
00d18dc0  e95bffffff              JMP 0x00d18d20
