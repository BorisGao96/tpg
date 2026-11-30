// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProxyModelString
// function_id: FUNC-0xd1b2a0
// entry: 0xd1b2a0  body_end(excl): 0xd1b348
// instructions: 48

00d1b2a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b2a4  0f8681000000            JBE 0x00d1b32b
00d1b2aa  55                      PUSH RBP
00d1b2ab  4889e5                  MOV RBP,RSP
00d1b2ae  4883ec18                SUB RSP,0x18
00d1b2b2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b2b7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b2bc  0f1f4000                NOP dword ptr [RAX]
00d1b2c0  e8fbc1ffff              CALL 0x00d174c0
00d1b2c5  84c0                    TEST AL,AL
00d1b2c7  7548                    JNZ 0x00d1b311
00d1b2c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b2ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b2d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b2d7  488d1d10e03d00          LEA RBX,[0x10f92ee]
00d1b2de  b90b000000              MOV ECX,0xb
00d1b2e3  ffd2                    CALL RDX
00d1b2e5  84c9                    TEST CL,CL
00d1b2e7  741e                    JZ 0x00d1b307
00d1b2e9  4885c0                  TEST RAX,RAX
00d1b2ec  7419                    JZ 0x00d1b307
00d1b2ee  488d15cbf12100          LEA RDX,[0xf3a4c0]
00d1b2f5  4839d0                  CMP RAX,RDX
00d1b2f8  7521                    JNZ 0x00d1b31b
00d1b2fa  488b03                  MOV RAX,qword ptr [RBX]
00d1b2fd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b301  4883c418                ADD RSP,0x18
00d1b305  5d                      POP RBP
00d1b306  c3                      RET
00d1b307  31c0                    XOR EAX,EAX
00d1b309  31db                    XOR EBX,EBX
00d1b30b  4883c418                ADD RSP,0x18
00d1b30f  5d                      POP RBP
00d1b310  c3                      RET
00d1b311  31c0                    XOR EAX,EAX
00d1b313  31db                    XOR EBX,EBX
00d1b315  4883c418                ADD RSP,0x18
00d1b319  5d                      POP RBP
00d1b31a  c3                      RET
00d1b31b  4889d3                  MOV RBX,RDX
00d1b31e  488d0dfb972500          LEA RCX,[0xf74b20]
00d1b325  e816466fff              CALL 0x0040f940
00d1b32b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b330  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b335  e8a66a75ff              CALL 0x00471de0
00d1b33a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b33f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b344  e957ffffff              JMP 0x00d1b2a0
