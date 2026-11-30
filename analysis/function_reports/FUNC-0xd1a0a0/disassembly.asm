// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsPrivateBool
// function_id: FUNC-0xd1a0a0
// entry: 0xd1a0a0  body_end(excl): 0xd1a146
// instructions: 45

00d1a0a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a0a4  0f867f000000            JBE 0x00d1a129
00d1a0aa  55                      PUSH RBP
00d1a0ab  4889e5                  MOV RBP,RSP
00d1a0ae  4883ec18                SUB RSP,0x18
00d1a0b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a0b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a0bc  0f1f4000                NOP dword ptr [RAX]
00d1a0c0  e8fbd3ffff              CALL 0x00d174c0
00d1a0c5  84c0                    TEST AL,AL
00d1a0c7  7545                    JNZ 0x00d1a10e
00d1a0c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a0ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a0d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a0d7  488d1d12dc3d00          LEA RBX,[0x10f7cf0]
00d1a0de  b90a000000              MOV ECX,0xa
00d1a0e3  ffd2                    CALL RDX
00d1a0e5  84c9                    TEST CL,CL
00d1a0e7  741a                    JZ 0x00d1a103
00d1a0e9  4885c0                  TEST RAX,RAX
00d1a0ec  7415                    JZ 0x00d1a103
00d1a0ee  488d150b042200          LEA RDX,[0xf3a500]
00d1a0f5  4839d0                  CMP RAX,RDX
00d1a0f8  751f                    JNZ 0x00d1a119
00d1a0fa  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a0fd  4883c418                ADD RSP,0x18
00d1a101  5d                      POP RBP
00d1a102  c3                      RET
00d1a103  b801000000              MOV EAX,0x1
00d1a108  4883c418                ADD RSP,0x18
00d1a10c  5d                      POP RBP
00d1a10d  c3                      RET
00d1a10e  b801000000              MOV EAX,0x1
00d1a113  4883c418                ADD RSP,0x18
00d1a117  5d                      POP RBP
00d1a118  c3                      RET
00d1a119  4889d3                  MOV RBX,RDX
00d1a11c  488d0dfda92500          LEA RCX,[0xf74b20]
00d1a123  e818586fff              CALL 0x0040f940
00d1a129  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a12e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a133  e8a87c75ff              CALL 0x00471de0
00d1a138  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a13d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a142  e959ffffff              JMP 0x00d1a0a0
