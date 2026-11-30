// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.InterfaceFirstWordCostInt
// function_id: FUNC-0xd18ae0
// entry: 0xd18ae0  body_end(excl): 0xd18b84
// instructions: 47

00d18ae0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18ae4  0f867c000000            JBE 0x00d18b66
00d18aea  55                      PUSH RBP
00d18aeb  4889e5                  MOV RBP,RSP
00d18aee  4883ec18                SUB RSP,0x18
00d18af2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18af7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18afc  0f1f4000                NOP dword ptr [RAX]
00d18b00  e8bbe9ffff              CALL 0x00d174c0
00d18b05  84c0                    TEST AL,AL
00d18b07  7542                    JNZ 0x00d18b4b
00d18b09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18b0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18b12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18b17  488d1d96183f00          LEA RBX,[0x110a3b4]
00d18b1e  b919000000              MOV ECX,0x19
00d18b23  ffd2                    CALL RDX
00d18b25  84c9                    TEST CL,CL
00d18b27  741a                    JZ 0x00d18b43
00d18b29  4885c0                  TEST RAX,RAX
00d18b2c  7415                    JZ 0x00d18b43
00d18b2e  488d15cb1b2200          LEA RDX,[0xf3a700]
00d18b35  4839d0                  CMP RAX,RDX
00d18b38  7519                    JNZ 0x00d18b53
00d18b3a  488b03                  MOV RAX,qword ptr [RBX]
00d18b3d  4883c418                ADD RSP,0x18
00d18b41  5d                      POP RBP
00d18b42  c3                      RET
00d18b43  31c0                    XOR EAX,EAX
00d18b45  4883c418                ADD RSP,0x18
00d18b49  5d                      POP RBP
00d18b4a  c3                      RET
00d18b4b  31c0                    XOR EAX,EAX
00d18b4d  4883c418                ADD RSP,0x18
00d18b51  5d                      POP RBP
00d18b52  c3                      RET
00d18b53  4889d3                  MOV RBX,RDX
00d18b56  488d0dc3bf2500          LEA RCX,[0xf74b20]
00d18b5d  0f1f00                  NOP dword ptr [RAX]
00d18b60  e8db6d6fff              CALL 0x0040f940
00d18b66  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18b6b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18b70  e86b9275ff              CALL 0x00471de0
00d18b75  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18b7a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18b7f  90                      NOP
00d18b80  e95bffffff              JMP 0x00d18ae0
