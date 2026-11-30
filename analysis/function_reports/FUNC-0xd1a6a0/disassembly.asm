// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PromptPrefixTokensInt
// function_id: FUNC-0xd1a6a0
// entry: 0xd1a6a0  body_end(excl): 0xd1a744
// instructions: 47

00d1a6a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a6a4  0f867c000000            JBE 0x00d1a726
00d1a6aa  55                      PUSH RBP
00d1a6ab  4889e5                  MOV RBP,RSP
00d1a6ae  4883ec18                SUB RSP,0x18
00d1a6b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a6b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a6bc  0f1f4000                NOP dword ptr [RAX]
00d1a6c0  e8fbcdffff              CALL 0x00d174c0
00d1a6c5  84c0                    TEST AL,AL
00d1a6c7  7542                    JNZ 0x00d1a70b
00d1a6c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a6ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a6d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a6d7  488d1d928e3e00          LEA RBX,[0x1103570]
00d1a6de  b914000000              MOV ECX,0x14
00d1a6e3  ffd2                    CALL RDX
00d1a6e5  84c9                    TEST CL,CL
00d1a6e7  741a                    JZ 0x00d1a703
00d1a6e9  4885c0                  TEST RAX,RAX
00d1a6ec  7415                    JZ 0x00d1a703
00d1a6ee  488d154bff2100          LEA RDX,[0xf3a640]
00d1a6f5  4839d0                  CMP RAX,RDX
00d1a6f8  7519                    JNZ 0x00d1a713
00d1a6fa  488b03                  MOV RAX,qword ptr [RBX]
00d1a6fd  4883c418                ADD RSP,0x18
00d1a701  5d                      POP RBP
00d1a702  c3                      RET
00d1a703  31c0                    XOR EAX,EAX
00d1a705  4883c418                ADD RSP,0x18
00d1a709  5d                      POP RBP
00d1a70a  c3                      RET
00d1a70b  31c0                    XOR EAX,EAX
00d1a70d  4883c418                ADD RSP,0x18
00d1a711  5d                      POP RBP
00d1a712  c3                      RET
00d1a713  4889d3                  MOV RBX,RDX
00d1a716  488d0d03a42500          LEA RCX,[0xf74b20]
00d1a71d  0f1f00                  NOP dword ptr [RAX]
00d1a720  e81b526fff              CALL 0x0040f940
00d1a726  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a72b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a730  e8ab7675ff              CALL 0x00471de0
00d1a735  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a73a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a73f  90                      NOP
00d1a740  e95bffffff              JMP 0x00d1a6a0
