// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiTotalCostInt
// function_id: FUNC-0xd1b8a0
// entry: 0xd1b8a0  body_end(excl): 0xd1b944
// instructions: 47

00d1b8a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b8a4  0f867c000000            JBE 0x00d1b926
00d1b8aa  55                      PUSH RBP
00d1b8ab  4889e5                  MOV RBP,RSP
00d1b8ae  4883ec18                SUB RSP,0x18
00d1b8b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b8b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b8bc  0f1f4000                NOP dword ptr [RAX]
00d1b8c0  e8fbbbffff              CALL 0x00d174c0
00d1b8c5  84c0                    TEST AL,AL
00d1b8c7  7542                    JNZ 0x00d1b90b
00d1b8c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b8ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b8d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b8d7  488d1d2c433e00          LEA RBX,[0x10ffc0a]
00d1b8de  b911000000              MOV ECX,0x11
00d1b8e3  ffd2                    CALL RDX
00d1b8e5  84c9                    TEST CL,CL
00d1b8e7  741a                    JZ 0x00d1b903
00d1b8e9  4885c0                  TEST RAX,RAX
00d1b8ec  7415                    JZ 0x00d1b903
00d1b8ee  488d150bee2100          LEA RDX,[0xf3a700]
00d1b8f5  4839d0                  CMP RAX,RDX
00d1b8f8  7519                    JNZ 0x00d1b913
00d1b8fa  488b03                  MOV RAX,qword ptr [RBX]
00d1b8fd  4883c418                ADD RSP,0x18
00d1b901  5d                      POP RBP
00d1b902  c3                      RET
00d1b903  31c0                    XOR EAX,EAX
00d1b905  4883c418                ADD RSP,0x18
00d1b909  5d                      POP RBP
00d1b90a  c3                      RET
00d1b90b  31c0                    XOR EAX,EAX
00d1b90d  4883c418                ADD RSP,0x18
00d1b911  5d                      POP RBP
00d1b912  c3                      RET
00d1b913  4889d3                  MOV RBX,RDX
00d1b916  488d0d03922500          LEA RCX,[0xf74b20]
00d1b91d  0f1f00                  NOP dword ptr [RAX]
00d1b920  e81b406fff              CALL 0x0040f940
00d1b926  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b92b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b930  e8ab6475ff              CALL 0x00471de0
00d1b935  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b93a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b93f  90                      NOP
00d1b940  e95bffffff              JMP 0x00d1b8a0
