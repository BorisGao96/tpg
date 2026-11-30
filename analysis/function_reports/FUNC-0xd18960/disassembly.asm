// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.CompletionsDefaultMaxTokens
// function_id: FUNC-0xd18960
// entry: 0xd18960  body_end(excl): 0xd18a04
// instructions: 47

00d18960  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18964  0f867c000000            JBE 0x00d189e6
00d1896a  55                      PUSH RBP
00d1896b  4889e5                  MOV RBP,RSP
00d1896e  4883ec18                SUB RSP,0x18
00d18972  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18977  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1897c  0f1f4000                NOP dword ptr [RAX]
00d18980  e83bebffff              CALL 0x00d174c0
00d18985  84c0                    TEST AL,AL
00d18987  7542                    JNZ 0x00d189cb
00d18989  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1898e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18992  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18997  488d1da9803e00          LEA RBX,[0x1100a47]
00d1899e  b912000000              MOV ECX,0x12
00d189a3  ffd2                    CALL RDX
00d189a5  84c9                    TEST CL,CL
00d189a7  741a                    JZ 0x00d189c3
00d189a9  4885c0                  TEST RAX,RAX
00d189ac  7415                    JZ 0x00d189c3
00d189ae  488d158b1c2200          LEA RDX,[0xf3a640]
00d189b5  4839d0                  CMP RAX,RDX
00d189b8  7519                    JNZ 0x00d189d3
00d189ba  488b03                  MOV RAX,qword ptr [RBX]
00d189bd  4883c418                ADD RSP,0x18
00d189c1  5d                      POP RBP
00d189c2  c3                      RET
00d189c3  31c0                    XOR EAX,EAX
00d189c5  4883c418                ADD RSP,0x18
00d189c9  5d                      POP RBP
00d189ca  c3                      RET
00d189cb  31c0                    XOR EAX,EAX
00d189cd  4883c418                ADD RSP,0x18
00d189d1  5d                      POP RBP
00d189d2  c3                      RET
00d189d3  4889d3                  MOV RBX,RDX
00d189d6  488d0d43c12500          LEA RCX,[0xf74b20]
00d189dd  0f1f00                  NOP dword ptr [RAX]
00d189e0  e85b6f6fff              CALL 0x0040f940
00d189e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d189eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d189f0  e8eb9375ff              CALL 0x00471de0
00d189f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d189fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d189ff  90                      NOP
00d18a00  e95bffffff              JMP 0x00d18960
