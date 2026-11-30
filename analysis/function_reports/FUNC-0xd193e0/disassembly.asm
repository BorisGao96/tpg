// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.FreqLimitCostInt
// function_id: FUNC-0xd193e0
// entry: 0xd193e0  body_end(excl): 0xd19484
// instructions: 47

00d193e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d193e4  0f867c000000            JBE 0x00d19466
00d193ea  55                      PUSH RBP
00d193eb  4889e5                  MOV RBP,RSP
00d193ee  4883ec18                SUB RSP,0x18
00d193f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d193f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d193fc  0f1f4000                NOP dword ptr [RAX]
00d19400  e8bbe0ffff              CALL 0x00d174c0
00d19405  84c0                    TEST AL,AL
00d19407  7542                    JNZ 0x00d1944b
00d19409  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1940e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19412  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19417  488d1db6393e00          LEA RBX,[0x10fcdd4]
00d1941e  b90f000000              MOV ECX,0xf
00d19423  ffd2                    CALL RDX
00d19425  84c9                    TEST CL,CL
00d19427  741a                    JZ 0x00d19443
00d19429  4885c0                  TEST RAX,RAX
00d1942c  7415                    JZ 0x00d19443
00d1942e  488d15cb122200          LEA RDX,[0xf3a700]
00d19435  4839d0                  CMP RAX,RDX
00d19438  7519                    JNZ 0x00d19453
00d1943a  488b03                  MOV RAX,qword ptr [RBX]
00d1943d  4883c418                ADD RSP,0x18
00d19441  5d                      POP RBP
00d19442  c3                      RET
00d19443  31c0                    XOR EAX,EAX
00d19445  4883c418                ADD RSP,0x18
00d19449  5d                      POP RBP
00d1944a  c3                      RET
00d1944b  31c0                    XOR EAX,EAX
00d1944d  4883c418                ADD RSP,0x18
00d19451  5d                      POP RBP
00d19452  c3                      RET
00d19453  4889d3                  MOV RBX,RDX
00d19456  488d0dc3b62500          LEA RCX,[0xf74b20]
00d1945d  0f1f00                  NOP dword ptr [RAX]
00d19460  e8db646fff              CALL 0x0040f940
00d19466  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1946b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19470  e86b8975ff              CALL 0x00471de0
00d19475  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1947a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1947f  90                      NOP
00d19480  e95bffffff              JMP 0x00d193e0
