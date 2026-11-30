// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiMidString
// function_id: FUNC-0xd1b4e0
// entry: 0xd1b4e0  body_end(excl): 0xd1b588
// instructions: 48

00d1b4e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b4e4  0f8681000000            JBE 0x00d1b56b
00d1b4ea  55                      PUSH RBP
00d1b4eb  4889e5                  MOV RBP,RSP
00d1b4ee  4883ec18                SUB RSP,0x18
00d1b4f2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b4f7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b4fc  0f1f4000                NOP dword ptr [RAX]
00d1b500  e8bbbfffff              CALL 0x00d174c0
00d1b505  84c0                    TEST AL,AL
00d1b507  7548                    JNZ 0x00d1b551
00d1b509  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b50e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b512  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b517  488d1d18cd3d00          LEA RBX,[0x10f8236]
00d1b51e  b90a000000              MOV ECX,0xa
00d1b523  ffd2                    CALL RDX
00d1b525  84c9                    TEST CL,CL
00d1b527  741e                    JZ 0x00d1b547
00d1b529  4885c0                  TEST RAX,RAX
00d1b52c  7419                    JZ 0x00d1b547
00d1b52e  488d158bef2100          LEA RDX,[0xf3a4c0]
00d1b535  4839d0                  CMP RAX,RDX
00d1b538  7521                    JNZ 0x00d1b55b
00d1b53a  488b03                  MOV RAX,qword ptr [RBX]
00d1b53d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b541  4883c418                ADD RSP,0x18
00d1b545  5d                      POP RBP
00d1b546  c3                      RET
00d1b547  31c0                    XOR EAX,EAX
00d1b549  31db                    XOR EBX,EBX
00d1b54b  4883c418                ADD RSP,0x18
00d1b54f  5d                      POP RBP
00d1b550  c3                      RET
00d1b551  31c0                    XOR EAX,EAX
00d1b553  31db                    XOR EBX,EBX
00d1b555  4883c418                ADD RSP,0x18
00d1b559  5d                      POP RBP
00d1b55a  c3                      RET
00d1b55b  4889d3                  MOV RBX,RDX
00d1b55e  488d0dbb952500          LEA RCX,[0xf74b20]
00d1b565  e8d6436fff              CALL 0x0040f940
00d1b56b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b570  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b575  e8666875ff              CALL 0x00471de0
00d1b57a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b57f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b584  e957ffffff              JMP 0x00d1b4e0
