// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessPromptCostInt
// function_id: FUNC-0xd18ea0
// entry: 0xd18ea0  body_end(excl): 0xd18f44
// instructions: 47

00d18ea0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18ea4  0f867c000000            JBE 0x00d18f26
00d18eaa  55                      PUSH RBP
00d18eab  4889e5                  MOV RBP,RSP
00d18eae  4883ec18                SUB RSP,0x18
00d18eb2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18eb7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18ebc  0f1f4000                NOP dword ptr [RAX]
00d18ec0  e8fbe5ffff              CALL 0x00d174c0
00d18ec5  84c0                    TEST AL,AL
00d18ec7  7542                    JNZ 0x00d18f0b
00d18ec9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18ece  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18ed2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18ed7  488d1d83903e00          LEA RBX,[0x1101f61]
00d18ede  b913000000              MOV ECX,0x13
00d18ee3  ffd2                    CALL RDX
00d18ee5  84c9                    TEST CL,CL
00d18ee7  741a                    JZ 0x00d18f03
00d18ee9  4885c0                  TEST RAX,RAX
00d18eec  7415                    JZ 0x00d18f03
00d18eee  488d150b182200          LEA RDX,[0xf3a700]
00d18ef5  4839d0                  CMP RAX,RDX
00d18ef8  7519                    JNZ 0x00d18f13
00d18efa  488b03                  MOV RAX,qword ptr [RBX]
00d18efd  4883c418                ADD RSP,0x18
00d18f01  5d                      POP RBP
00d18f02  c3                      RET
00d18f03  31c0                    XOR EAX,EAX
00d18f05  4883c418                ADD RSP,0x18
00d18f09  5d                      POP RBP
00d18f0a  c3                      RET
00d18f0b  31c0                    XOR EAX,EAX
00d18f0d  4883c418                ADD RSP,0x18
00d18f11  5d                      POP RBP
00d18f12  c3                      RET
00d18f13  4889d3                  MOV RBX,RDX
00d18f16  488d0d03bc2500          LEA RCX,[0xf74b20]
00d18f1d  0f1f00                  NOP dword ptr [RAX]
00d18f20  e81b6a6fff              CALL 0x0040f940
00d18f26  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18f2b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18f30  e8ab8e75ff              CALL 0x00471de0
00d18f35  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18f3a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18f3f  90                      NOP
00d18f40  e95bffffff              JMP 0x00d18ea0
