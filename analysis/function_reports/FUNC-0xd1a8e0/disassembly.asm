// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.CompletionTokensInt
// function_id: FUNC-0xd1a8e0
// entry: 0xd1a8e0  body_end(excl): 0xd1a984
// instructions: 47

00d1a8e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a8e4  0f867c000000            JBE 0x00d1a966
00d1a8ea  55                      PUSH RBP
00d1a8eb  4889e5                  MOV RBP,RSP
00d1a8ee  4883ec18                SUB RSP,0x18
00d1a8f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a8f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a8fc  0f1f4000                NOP dword ptr [RAX]
00d1a900  e8bbcbffff              CALL 0x00d174c0
00d1a905  84c0                    TEST AL,AL
00d1a907  7542                    JNZ 0x00d1a94b
00d1a909  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a90e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a912  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a917  488d1d7b4c3e00          LEA RBX,[0x10ff599]
00d1a91e  b911000000              MOV ECX,0x11
00d1a923  ffd2                    CALL RDX
00d1a925  84c9                    TEST CL,CL
00d1a927  741a                    JZ 0x00d1a943
00d1a929  4885c0                  TEST RAX,RAX
00d1a92c  7415                    JZ 0x00d1a943
00d1a92e  488d150bfd2100          LEA RDX,[0xf3a640]
00d1a935  4839d0                  CMP RAX,RDX
00d1a938  7519                    JNZ 0x00d1a953
00d1a93a  488b03                  MOV RAX,qword ptr [RBX]
00d1a93d  4883c418                ADD RSP,0x18
00d1a941  5d                      POP RBP
00d1a942  c3                      RET
00d1a943  31c0                    XOR EAX,EAX
00d1a945  4883c418                ADD RSP,0x18
00d1a949  5d                      POP RBP
00d1a94a  c3                      RET
00d1a94b  31c0                    XOR EAX,EAX
00d1a94d  4883c418                ADD RSP,0x18
00d1a951  5d                      POP RBP
00d1a952  c3                      RET
00d1a953  4889d3                  MOV RBX,RDX
00d1a956  488d0dc3a12500          LEA RCX,[0xf74b20]
00d1a95d  0f1f00                  NOP dword ptr [RAX]
00d1a960  e8db4f6fff              CALL 0x0040f940
00d1a966  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a96b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a970  e86b7475ff              CALL 0x00471de0
00d1a975  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a97a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a97f  90                      NOP
00d1a980  e95bffffff              JMP 0x00d1a8e0
