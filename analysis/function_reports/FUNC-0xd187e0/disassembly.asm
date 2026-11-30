// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.CreatedInt
// function_id: FUNC-0xd187e0
// entry: 0xd187e0  body_end(excl): 0xd18884
// instructions: 47

00d187e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d187e4  0f867c000000            JBE 0x00d18866
00d187ea  55                      PUSH RBP
00d187eb  4889e5                  MOV RBP,RSP
00d187ee  4883ec18                SUB RSP,0x18
00d187f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d187f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d187fc  0f1f4000                NOP dword ptr [RAX]
00d18800  e8bbecffff              CALL 0x00d174c0
00d18805  84c0                    TEST AL,AL
00d18807  7542                    JNZ 0x00d1884b
00d18809  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1880e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18812  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18817  488d1dccb43d00          LEA RBX,[0x10f3cea]
00d1881e  b907000000              MOV ECX,0x7
00d18823  ffd2                    CALL RDX
00d18825  84c9                    TEST CL,CL
00d18827  741a                    JZ 0x00d18843
00d18829  4885c0                  TEST RAX,RAX
00d1882c  7415                    JZ 0x00d18843
00d1882e  488d150b1e2200          LEA RDX,[0xf3a640]
00d18835  4839d0                  CMP RAX,RDX
00d18838  7519                    JNZ 0x00d18853
00d1883a  488b03                  MOV RAX,qword ptr [RBX]
00d1883d  4883c418                ADD RSP,0x18
00d18841  5d                      POP RBP
00d18842  c3                      RET
00d18843  31c0                    XOR EAX,EAX
00d18845  4883c418                ADD RSP,0x18
00d18849  5d                      POP RBP
00d1884a  c3                      RET
00d1884b  31c0                    XOR EAX,EAX
00d1884d  4883c418                ADD RSP,0x18
00d18851  5d                      POP RBP
00d18852  c3                      RET
00d18853  4889d3                  MOV RBX,RDX
00d18856  488d0dc3c22500          LEA RCX,[0xf74b20]
00d1885d  0f1f00                  NOP dword ptr [RAX]
00d18860  e8db706fff              CALL 0x0040f940
00d18866  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1886b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18870  e86b9575ff              CALL 0x00471de0
00d18875  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1887a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1887f  90                      NOP
00d18880  e95bffffff              JMP 0x00d187e0
