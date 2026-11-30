// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelFirstWordCostInt
// function_id: FUNC-0xd199e0
// entry: 0xd199e0  body_end(excl): 0xd19a84
// instructions: 47

00d199e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d199e4  0f867c000000            JBE 0x00d19a66
00d199ea  55                      PUSH RBP
00d199eb  4889e5                  MOV RBP,RSP
00d199ee  4883ec18                SUB RSP,0x18
00d199f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d199f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d199fc  0f1f4000                NOP dword ptr [RAX]
00d19a00  e8bbdaffff              CALL 0x00d174c0
00d19a05  84c0                    TEST AL,AL
00d19a07  7542                    JNZ 0x00d19a4b
00d19a09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19a0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19a12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19a17  488d1df6b53e00          LEA RBX,[0x1105014]
00d19a1e  b915000000              MOV ECX,0x15
00d19a23  ffd2                    CALL RDX
00d19a25  84c9                    TEST CL,CL
00d19a27  741a                    JZ 0x00d19a43
00d19a29  4885c0                  TEST RAX,RAX
00d19a2c  7415                    JZ 0x00d19a43
00d19a2e  488d15cb0c2200          LEA RDX,[0xf3a700]
00d19a35  4839d0                  CMP RAX,RDX
00d19a38  7519                    JNZ 0x00d19a53
00d19a3a  488b03                  MOV RAX,qword ptr [RBX]
00d19a3d  4883c418                ADD RSP,0x18
00d19a41  5d                      POP RBP
00d19a42  c3                      RET
00d19a43  31c0                    XOR EAX,EAX
00d19a45  4883c418                ADD RSP,0x18
00d19a49  5d                      POP RBP
00d19a4a  c3                      RET
00d19a4b  31c0                    XOR EAX,EAX
00d19a4d  4883c418                ADD RSP,0x18
00d19a51  5d                      POP RBP
00d19a52  c3                      RET
00d19a53  4889d3                  MOV RBX,RDX
00d19a56  488d0dc3b02500          LEA RCX,[0xf74b20]
00d19a5d  0f1f00                  NOP dword ptr [RAX]
00d19a60  e8db5e6fff              CALL 0x0040f940
00d19a66  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19a6b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19a70  e86b8375ff              CALL 0x00471de0
00d19a75  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19a7a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19a7f  90                      NOP
00d19a80  e95bffffff              JMP 0x00d199e0
