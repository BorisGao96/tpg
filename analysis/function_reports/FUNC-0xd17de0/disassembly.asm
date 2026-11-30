// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamMessageOuterString
// function_id: FUNC-0xd17de0
// entry: 0xd17de0  body_end(excl): 0xd17eb8
// instructions: 60

00d17de0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17de4  0f86b1000000            JBE 0x00d17e9b
00d17dea  55                      PUSH RBP
00d17deb  4889e5                  MOV RBP,RSP
00d17dee  4883ec18                SUB RSP,0x18
00d17df2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17df7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17dfc  0f1f4000                NOP dword ptr [RAX]
00d17e00  e8bbf6ffff              CALL 0x00d174c0
00d17e05  84c0                    TEST AL,AL
00d17e07  7578                    JNZ 0x00d17e81
00d17e09  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d17e0e  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d17e13  e808240000              CALL 0x00d1a220
00d17e18  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d17e1d  488b4978                MOV RCX,qword ptr [RCX + 0x78]
00d17e21  0fb6d0                  MOVZX EDX,AL
00d17e24  4885d2                  TEST RDX,RDX
00d17e27  ba0e000000              MOV EDX,0xe
00d17e2c  be08000000              MOV ESI,0x8
00d17e31  480f45d6                CMOVNZ RDX,RSI
00d17e35  488d1da33f3e00          LEA RBX,[0x10fbddf]
00d17e3c  488d354cd83d00          LEA RSI,[0x10f568f]
00d17e43  480f45de                CMOVNZ RBX,RSI
00d17e47  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17e4c  4889ce                  MOV RSI,RCX
00d17e4f  4889d1                  MOV RCX,RDX
00d17e52  ffd6                    CALL RSI
00d17e54  84c9                    TEST CL,CL
00d17e56  741e                    JZ 0x00d17e76
00d17e58  4885c0                  TEST RAX,RAX
00d17e5b  7419                    JZ 0x00d17e76
00d17e5d  488d155c262200          LEA RDX,[0xf3a4c0]
00d17e64  4839d0                  CMP RAX,RDX
00d17e67  7522                    JNZ 0x00d17e8b
00d17e69  488b03                  MOV RAX,qword ptr [RBX]
00d17e6c  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17e70  4883c418                ADD RSP,0x18
00d17e74  5d                      POP RBP
00d17e75  c3                      RET
00d17e76  31c0                    XOR EAX,EAX
00d17e78  31db                    XOR EBX,EBX
00d17e7a  4883c418                ADD RSP,0x18
00d17e7e  5d                      POP RBP
00d17e7f  90                      NOP
00d17e80  c3                      RET
00d17e81  31c0                    XOR EAX,EAX
00d17e83  31db                    XOR EBX,EBX
00d17e85  4883c418                ADD RSP,0x18
00d17e89  5d                      POP RBP
00d17e8a  c3                      RET
00d17e8b  4889d3                  MOV RBX,RDX
00d17e8e  488d0d8bcc2500          LEA RCX,[0xf74b20]
00d17e95  e8a67a6fff              CALL 0x0040f940
00d17e9b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17ea0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17ea5  e8369f75ff              CALL 0x00471de0
00d17eaa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17eaf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17eb4  e927ffffff              JMP 0x00d17de0
