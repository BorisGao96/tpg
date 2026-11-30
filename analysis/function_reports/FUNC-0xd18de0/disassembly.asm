// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.WhitelistCostInt
// function_id: FUNC-0xd18de0
// entry: 0xd18de0  body_end(excl): 0xd18e84
// instructions: 47

00d18de0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18de4  0f867c000000            JBE 0x00d18e66
00d18dea  55                      PUSH RBP
00d18deb  4889e5                  MOV RBP,RSP
00d18dee  4883ec18                SUB RSP,0x18
00d18df2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18df7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18dfc  0f1f4000                NOP dword ptr [RAX]
00d18e00  e8bbe6ffff              CALL 0x00d174c0
00d18e05  84c0                    TEST AL,AL
00d18e07  7542                    JNZ 0x00d18e4b
00d18e09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18e0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18e12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18e17  488d1ddd2f3e00          LEA RBX,[0x10fbdfb]
00d18e1e  b90e000000              MOV ECX,0xe
00d18e23  ffd2                    CALL RDX
00d18e25  84c9                    TEST CL,CL
00d18e27  741a                    JZ 0x00d18e43
00d18e29  4885c0                  TEST RAX,RAX
00d18e2c  7415                    JZ 0x00d18e43
00d18e2e  488d15cb182200          LEA RDX,[0xf3a700]
00d18e35  4839d0                  CMP RAX,RDX
00d18e38  7519                    JNZ 0x00d18e53
00d18e3a  488b03                  MOV RAX,qword ptr [RBX]
00d18e3d  4883c418                ADD RSP,0x18
00d18e41  5d                      POP RBP
00d18e42  c3                      RET
00d18e43  31c0                    XOR EAX,EAX
00d18e45  4883c418                ADD RSP,0x18
00d18e49  5d                      POP RBP
00d18e4a  c3                      RET
00d18e4b  31c0                    XOR EAX,EAX
00d18e4d  4883c418                ADD RSP,0x18
00d18e51  5d                      POP RBP
00d18e52  c3                      RET
00d18e53  4889d3                  MOV RBX,RDX
00d18e56  488d0dc3bc2500          LEA RCX,[0xf74b20]
00d18e5d  0f1f00                  NOP dword ptr [RAX]
00d18e60  e8db6a6fff              CALL 0x0040f940
00d18e66  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18e6b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18e70  e86b8f75ff              CALL 0x00471de0
00d18e75  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18e7a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18e7f  90                      NOP
00d18e80  e95bffffff              JMP 0x00d18de0
