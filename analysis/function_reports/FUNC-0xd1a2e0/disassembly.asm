// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsContentFilterBool
// function_id: FUNC-0xd1a2e0
// entry: 0xd1a2e0  body_end(excl): 0xd1a386
// instructions: 45

00d1a2e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a2e4  0f867f000000            JBE 0x00d1a369
00d1a2ea  55                      PUSH RBP
00d1a2eb  4889e5                  MOV RBP,RSP
00d1a2ee  4883ec18                SUB RSP,0x18
00d1a2f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a2f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a2fc  0f1f4000                NOP dword ptr [RAX]
00d1a300  e8bbd1ffff              CALL 0x00d174c0
00d1a305  84c0                    TEST AL,AL
00d1a307  7545                    JNZ 0x00d1a34e
00d1a309  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a30e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a312  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a317  488d1db9583e00          LEA RBX,[0x10ffbd7]
00d1a31e  b911000000              MOV ECX,0x11
00d1a323  ffd2                    CALL RDX
00d1a325  84c9                    TEST CL,CL
00d1a327  741a                    JZ 0x00d1a343
00d1a329  4885c0                  TEST RAX,RAX
00d1a32c  7415                    JZ 0x00d1a343
00d1a32e  488d15cb012200          LEA RDX,[0xf3a500]
00d1a335  4839d0                  CMP RAX,RDX
00d1a338  751f                    JNZ 0x00d1a359
00d1a33a  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a33d  4883c418                ADD RSP,0x18
00d1a341  5d                      POP RBP
00d1a342  c3                      RET
00d1a343  b801000000              MOV EAX,0x1
00d1a348  4883c418                ADD RSP,0x18
00d1a34c  5d                      POP RBP
00d1a34d  c3                      RET
00d1a34e  b801000000              MOV EAX,0x1
00d1a353  4883c418                ADD RSP,0x18
00d1a357  5d                      POP RBP
00d1a358  c3                      RET
00d1a359  4889d3                  MOV RBX,RDX
00d1a35c  488d0dbda72500          LEA RCX,[0xf74b20]
00d1a363  e8d8556fff              CALL 0x0040f940
00d1a369  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a36e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a373  e8687a75ff              CALL 0x00471de0
00d1a378  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a37d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a382  e959ffffff              JMP 0x00d1a2e0
