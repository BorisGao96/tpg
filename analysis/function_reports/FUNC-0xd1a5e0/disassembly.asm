// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PromptCacheHitTokensInt
// function_id: FUNC-0xd1a5e0
// entry: 0xd1a5e0  body_end(excl): 0xd1a684
// instructions: 47

00d1a5e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a5e4  0f867c000000            JBE 0x00d1a666
00d1a5ea  55                      PUSH RBP
00d1a5eb  4889e5                  MOV RBP,RSP
00d1a5ee  4883ec18                SUB RSP,0x18
00d1a5f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a5f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a5fc  0f1f4000                NOP dword ptr [RAX]
00d1a600  e8bbceffff              CALL 0x00d174c0
00d1a605  84c0                    TEST AL,AL
00d1a607  7542                    JNZ 0x00d1a64b
00d1a609  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a60e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a612  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a617  488d1d85d43e00          LEA RBX,[0x1107aa3]
00d1a61e  b917000000              MOV ECX,0x17
00d1a623  ffd2                    CALL RDX
00d1a625  84c9                    TEST CL,CL
00d1a627  741a                    JZ 0x00d1a643
00d1a629  4885c0                  TEST RAX,RAX
00d1a62c  7415                    JZ 0x00d1a643
00d1a62e  488d150b002200          LEA RDX,[0xf3a640]
00d1a635  4839d0                  CMP RAX,RDX
00d1a638  7519                    JNZ 0x00d1a653
00d1a63a  488b03                  MOV RAX,qword ptr [RBX]
00d1a63d  4883c418                ADD RSP,0x18
00d1a641  5d                      POP RBP
00d1a642  c3                      RET
00d1a643  31c0                    XOR EAX,EAX
00d1a645  4883c418                ADD RSP,0x18
00d1a649  5d                      POP RBP
00d1a64a  c3                      RET
00d1a64b  31c0                    XOR EAX,EAX
00d1a64d  4883c418                ADD RSP,0x18
00d1a651  5d                      POP RBP
00d1a652  c3                      RET
00d1a653  4889d3                  MOV RBX,RDX
00d1a656  488d0dc3a42500          LEA RCX,[0xf74b20]
00d1a65d  0f1f00                  NOP dword ptr [RAX]
00d1a660  e8db526fff              CALL 0x0040f940
00d1a666  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a66b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a670  e86b7775ff              CALL 0x00471de0
00d1a675  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a67a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a67f  90                      NOP
00d1a680  e95bffffff              JMP 0x00d1a5e0
