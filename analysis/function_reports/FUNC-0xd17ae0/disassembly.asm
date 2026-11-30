// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ExternalAppString
// function_id: FUNC-0xd17ae0
// entry: 0xd17ae0  body_end(excl): 0xd17b88
// instructions: 48

00d17ae0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17ae4  0f8681000000            JBE 0x00d17b6b
00d17aea  55                      PUSH RBP
00d17aeb  4889e5                  MOV RBP,RSP
00d17aee  4883ec18                SUB RSP,0x18
00d17af2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17af7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17afc  0f1f4000                NOP dword ptr [RAX]
00d17b00  e8bbf9ffff              CALL 0x00d174c0
00d17b05  84c0                    TEST AL,AL
00d17b07  7548                    JNZ 0x00d17b51
00d17b09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17b0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17b12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17b17  488d1d3b223e00          LEA RBX,[0x10f9d59]
00d17b1e  b90c000000              MOV ECX,0xc
00d17b23  ffd2                    CALL RDX
00d17b25  84c9                    TEST CL,CL
00d17b27  741e                    JZ 0x00d17b47
00d17b29  4885c0                  TEST RAX,RAX
00d17b2c  7419                    JZ 0x00d17b47
00d17b2e  488d158b292200          LEA RDX,[0xf3a4c0]
00d17b35  4839d0                  CMP RAX,RDX
00d17b38  7521                    JNZ 0x00d17b5b
00d17b3a  488b03                  MOV RAX,qword ptr [RBX]
00d17b3d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17b41  4883c418                ADD RSP,0x18
00d17b45  5d                      POP RBP
00d17b46  c3                      RET
00d17b47  31c0                    XOR EAX,EAX
00d17b49  31db                    XOR EBX,EBX
00d17b4b  4883c418                ADD RSP,0x18
00d17b4f  5d                      POP RBP
00d17b50  c3                      RET
00d17b51  31c0                    XOR EAX,EAX
00d17b53  31db                    XOR EBX,EBX
00d17b55  4883c418                ADD RSP,0x18
00d17b59  5d                      POP RBP
00d17b5a  c3                      RET
00d17b5b  4889d3                  MOV RBX,RDX
00d17b5e  488d0dbbcf2500          LEA RCX,[0xf74b20]
00d17b65  e8d67d6fff              CALL 0x0040f940
00d17b6b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17b70  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17b75  e866a275ff              CALL 0x00471de0
00d17b7a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17b7f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17b84  e957ffffff              JMP 0x00d17ae0
