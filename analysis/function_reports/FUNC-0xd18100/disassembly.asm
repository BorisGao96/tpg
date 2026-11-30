// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamUserPromptIdVersionString
// function_id: FUNC-0xd18100
// entry: 0xd18100  body_end(excl): 0xd181a8
// instructions: 48

00d18100  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18104  0f8681000000            JBE 0x00d1818b
00d1810a  55                      PUSH RBP
00d1810b  4889e5                  MOV RBP,RSP
00d1810e  4883ec18                SUB RSP,0x18
00d18112  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18117  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1811c  0f1f4000                NOP dword ptr [RAX]
00d18120  e89bf3ffff              CALL 0x00d174c0
00d18125  84c0                    TEST AL,AL
00d18127  7548                    JNZ 0x00d18171
00d18129  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1812e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18132  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18137  488d1d08dc3e00          LEA RBX,[0x1105d46]
00d1813e  b916000000              MOV ECX,0x16
00d18143  ffd2                    CALL RDX
00d18145  84c9                    TEST CL,CL
00d18147  741e                    JZ 0x00d18167
00d18149  4885c0                  TEST RAX,RAX
00d1814c  7419                    JZ 0x00d18167
00d1814e  488d156b232200          LEA RDX,[0xf3a4c0]
00d18155  4839d0                  CMP RAX,RDX
00d18158  7521                    JNZ 0x00d1817b
00d1815a  488b03                  MOV RAX,qword ptr [RBX]
00d1815d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d18161  4883c418                ADD RSP,0x18
00d18165  5d                      POP RBP
00d18166  c3                      RET
00d18167  31c0                    XOR EAX,EAX
00d18169  31db                    XOR EBX,EBX
00d1816b  4883c418                ADD RSP,0x18
00d1816f  5d                      POP RBP
00d18170  c3                      RET
00d18171  31c0                    XOR EAX,EAX
00d18173  31db                    XOR EBX,EBX
00d18175  4883c418                ADD RSP,0x18
00d18179  5d                      POP RBP
00d1817a  c3                      RET
00d1817b  4889d3                  MOV RBX,RDX
00d1817e  488d0d9bc92500          LEA RCX,[0xf74b20]
00d18185  e8b6776fff              CALL 0x0040f940
00d1818b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18190  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18195  e8469c75ff              CALL 0x00471de0
00d1819a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1819f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d181a4  e957ffffff              JMP 0x00d18100
