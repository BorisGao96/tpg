// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsFlagInnerBool
// function_id: FUNC-0xd1a220
// entry: 0xd1a220  body_end(excl): 0xd1a2c4
// instructions: 47

00d1a220  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a224  0f867c000000            JBE 0x00d1a2a6
00d1a22a  55                      PUSH RBP
00d1a22b  4889e5                  MOV RBP,RSP
00d1a22e  4883ec18                SUB RSP,0x18
00d1a232  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a237  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a23c  0f1f4000                NOP dword ptr [RAX]
00d1a240  e87bd2ffff              CALL 0x00d174c0
00d1a245  84c0                    TEST AL,AL
00d1a247  7542                    JNZ 0x00d1a28b
00d1a249  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a24e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a252  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a257  488d1d58113e00          LEA RBX,[0x10fb3b6]
00d1a25e  b90d000000              MOV ECX,0xd
00d1a263  ffd2                    CALL RDX
00d1a265  84c9                    TEST CL,CL
00d1a267  741a                    JZ 0x00d1a283
00d1a269  4885c0                  TEST RAX,RAX
00d1a26c  7415                    JZ 0x00d1a283
00d1a26e  488d158b022200          LEA RDX,[0xf3a500]
00d1a275  4839d0                  CMP RAX,RDX
00d1a278  7519                    JNZ 0x00d1a293
00d1a27a  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a27d  4883c418                ADD RSP,0x18
00d1a281  5d                      POP RBP
00d1a282  c3                      RET
00d1a283  31c0                    XOR EAX,EAX
00d1a285  4883c418                ADD RSP,0x18
00d1a289  5d                      POP RBP
00d1a28a  c3                      RET
00d1a28b  31c0                    XOR EAX,EAX
00d1a28d  4883c418                ADD RSP,0x18
00d1a291  5d                      POP RBP
00d1a292  c3                      RET
00d1a293  4889d3                  MOV RBX,RDX
00d1a296  488d0d83a82500          LEA RCX,[0xf74b20]
00d1a29d  0f1f00                  NOP dword ptr [RAX]
00d1a2a0  e89b566fff              CALL 0x0040f940
00d1a2a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a2ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a2b0  e82b7b75ff              CALL 0x00471de0
00d1a2b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a2ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a2bf  90                      NOP
00d1a2c0  e95bffffff              JMP 0x00d1a220
