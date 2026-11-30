// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsStreamBool
// function_id: FUNC-0xd1a3a0
// entry: 0xd1a3a0  body_end(excl): 0xd1a444
// instructions: 47

00d1a3a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a3a4  0f867c000000            JBE 0x00d1a426
00d1a3aa  55                      PUSH RBP
00d1a3ab  4889e5                  MOV RBP,RSP
00d1a3ae  4883ec18                SUB RSP,0x18
00d1a3b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a3b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a3bc  0f1f4000                NOP dword ptr [RAX]
00d1a3c0  e8fbd0ffff              CALL 0x00d174c0
00d1a3c5  84c0                    TEST AL,AL
00d1a3c7  7542                    JNZ 0x00d1a40b
00d1a3c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a3ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a3d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a3d7  488d1dfccb3d00          LEA RBX,[0x10f6fda]
00d1a3de  b909000000              MOV ECX,0x9
00d1a3e3  ffd2                    CALL RDX
00d1a3e5  84c9                    TEST CL,CL
00d1a3e7  741a                    JZ 0x00d1a403
00d1a3e9  4885c0                  TEST RAX,RAX
00d1a3ec  7415                    JZ 0x00d1a403
00d1a3ee  488d150b012200          LEA RDX,[0xf3a500]
00d1a3f5  4839d0                  CMP RAX,RDX
00d1a3f8  7519                    JNZ 0x00d1a413
00d1a3fa  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a3fd  4883c418                ADD RSP,0x18
00d1a401  5d                      POP RBP
00d1a402  c3                      RET
00d1a403  31c0                    XOR EAX,EAX
00d1a405  4883c418                ADD RSP,0x18
00d1a409  5d                      POP RBP
00d1a40a  c3                      RET
00d1a40b  31c0                    XOR EAX,EAX
00d1a40d  4883c418                ADD RSP,0x18
00d1a411  5d                      POP RBP
00d1a412  c3                      RET
00d1a413  4889d3                  MOV RBX,RDX
00d1a416  488d0d03a72500          LEA RCX,[0xf74b20]
00d1a41d  0f1f00                  NOP dword ptr [RAX]
00d1a420  e81b556fff              CALL 0x0040f940
00d1a426  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a42b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a430  e8ab7975ff              CALL 0x00471de0
00d1a435  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a43a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a43f  90                      NOP
00d1a440  e95bffffff              JMP 0x00d1a3a0
