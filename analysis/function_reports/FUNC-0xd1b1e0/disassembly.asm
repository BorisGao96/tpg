// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.RealModelString
// function_id: FUNC-0xd1b1e0
// entry: 0xd1b1e0  body_end(excl): 0xd1b288
// instructions: 48

00d1b1e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b1e4  0f8681000000            JBE 0x00d1b26b
00d1b1ea  55                      PUSH RBP
00d1b1eb  4889e5                  MOV RBP,RSP
00d1b1ee  4883ec18                SUB RSP,0x18
00d1b1f2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b1f7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b1fc  0f1f4000                NOP dword ptr [RAX]
00d1b200  e8bbc2ffff              CALL 0x00d174c0
00d1b205  84c0                    TEST AL,AL
00d1b207  7548                    JNZ 0x00d1b251
00d1b209  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b20e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b212  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b217  488d1d04d03d00          LEA RBX,[0x10f8222]
00d1b21e  b90a000000              MOV ECX,0xa
00d1b223  ffd2                    CALL RDX
00d1b225  84c9                    TEST CL,CL
00d1b227  741e                    JZ 0x00d1b247
00d1b229  4885c0                  TEST RAX,RAX
00d1b22c  7419                    JZ 0x00d1b247
00d1b22e  488d158bf22100          LEA RDX,[0xf3a4c0]
00d1b235  4839d0                  CMP RAX,RDX
00d1b238  7521                    JNZ 0x00d1b25b
00d1b23a  488b03                  MOV RAX,qword ptr [RBX]
00d1b23d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b241  4883c418                ADD RSP,0x18
00d1b245  5d                      POP RBP
00d1b246  c3                      RET
00d1b247  31c0                    XOR EAX,EAX
00d1b249  31db                    XOR EBX,EBX
00d1b24b  4883c418                ADD RSP,0x18
00d1b24f  5d                      POP RBP
00d1b250  c3                      RET
00d1b251  31c0                    XOR EAX,EAX
00d1b253  31db                    XOR EBX,EBX
00d1b255  4883c418                ADD RSP,0x18
00d1b259  5d                      POP RBP
00d1b25a  c3                      RET
00d1b25b  4889d3                  MOV RBX,RDX
00d1b25e  488d0dbb982500          LEA RCX,[0xf74b20]
00d1b265  e8d6466fff              CALL 0x0040f940
00d1b26b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b270  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b275  e8666b75ff              CALL 0x00471de0
00d1b27a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b27f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b284  e957ffffff              JMP 0x00d1b1e0
