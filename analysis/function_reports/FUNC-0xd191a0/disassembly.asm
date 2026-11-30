// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessWebSearchSearchCostInt
// function_id: FUNC-0xd191a0
// entry: 0xd191a0  body_end(excl): 0xd19244
// instructions: 47

00d191a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d191a4  0f867c000000            JBE 0x00d19226
00d191aa  55                      PUSH RBP
00d191ab  4889e5                  MOV RBP,RSP
00d191ae  4883ec18                SUB RSP,0x18
00d191b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d191b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d191bc  0f1f4000                NOP dword ptr [RAX]
00d191c0  e8fbe2ffff              CALL 0x00d174c0
00d191c5  84c0                    TEST AL,AL
00d191c7  7542                    JNZ 0x00d1920b
00d191c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d191ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d191d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d191d7  488d1d977c3f00          LEA RBX,[0x1110e75]
00d191de  b91e000000              MOV ECX,0x1e
00d191e3  ffd2                    CALL RDX
00d191e5  84c9                    TEST CL,CL
00d191e7  741a                    JZ 0x00d19203
00d191e9  4885c0                  TEST RAX,RAX
00d191ec  7415                    JZ 0x00d19203
00d191ee  488d150b152200          LEA RDX,[0xf3a700]
00d191f5  4839d0                  CMP RAX,RDX
00d191f8  7519                    JNZ 0x00d19213
00d191fa  488b03                  MOV RAX,qword ptr [RBX]
00d191fd  4883c418                ADD RSP,0x18
00d19201  5d                      POP RBP
00d19202  c3                      RET
00d19203  31c0                    XOR EAX,EAX
00d19205  4883c418                ADD RSP,0x18
00d19209  5d                      POP RBP
00d1920a  c3                      RET
00d1920b  31c0                    XOR EAX,EAX
00d1920d  4883c418                ADD RSP,0x18
00d19211  5d                      POP RBP
00d19212  c3                      RET
00d19213  4889d3                  MOV RBX,RDX
00d19216  488d0d03b92500          LEA RCX,[0xf74b20]
00d1921d  0f1f00                  NOP dword ptr [RAX]
00d19220  e81b676fff              CALL 0x0040f940
00d19226  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1922b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19230  e8ab8b75ff              CALL 0x00471de0
00d19235  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1923a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1923f  90                      NOP
00d19240  e95bffffff              JMP 0x00d191a0
