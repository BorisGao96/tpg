// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessWebSearchSplitWordCostInt
// function_id: FUNC-0xd190e0
// entry: 0xd190e0  body_end(excl): 0xd19184
// instructions: 47

00d190e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d190e4  0f867c000000            JBE 0x00d19166
00d190ea  55                      PUSH RBP
00d190eb  4889e5                  MOV RBP,RSP
00d190ee  4883ec18                SUB RSP,0x18
00d190f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d190f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d190fc  0f1f4000                NOP dword ptr [RAX]
00d19100  e8bbe3ffff              CALL 0x00d174c0
00d19105  84c0                    TEST AL,AL
00d19107  7542                    JNZ 0x00d1914b
00d19109  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1910e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19112  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19117  488d1d94db3f00          LEA RBX,[0x1116cb2]
00d1911e  b922000000              MOV ECX,0x22
00d19123  ffd2                    CALL RDX
00d19125  84c9                    TEST CL,CL
00d19127  741a                    JZ 0x00d19143
00d19129  4885c0                  TEST RAX,RAX
00d1912c  7415                    JZ 0x00d19143
00d1912e  488d15cb152200          LEA RDX,[0xf3a700]
00d19135  4839d0                  CMP RAX,RDX
00d19138  7519                    JNZ 0x00d19153
00d1913a  488b03                  MOV RAX,qword ptr [RBX]
00d1913d  4883c418                ADD RSP,0x18
00d19141  5d                      POP RBP
00d19142  c3                      RET
00d19143  31c0                    XOR EAX,EAX
00d19145  4883c418                ADD RSP,0x18
00d19149  5d                      POP RBP
00d1914a  c3                      RET
00d1914b  31c0                    XOR EAX,EAX
00d1914d  4883c418                ADD RSP,0x18
00d19151  5d                      POP RBP
00d19152  c3                      RET
00d19153  4889d3                  MOV RBX,RDX
00d19156  488d0dc3b92500          LEA RCX,[0xf74b20]
00d1915d  0f1f00                  NOP dword ptr [RAX]
00d19160  e8db676fff              CALL 0x0040f940
00d19166  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1916b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19170  e86b8c75ff              CALL 0x00471de0
00d19175  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1917a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1917f  90                      NOP
00d19180  e95bffffff              JMP 0x00d190e0
