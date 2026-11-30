// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.AppString
// function_id: FUNC-0xd17a20
// entry: 0xd17a20  body_end(excl): 0xd17ac8
// instructions: 48

00d17a20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17a24  0f8681000000            JBE 0x00d17aab
00d17a2a  55                      PUSH RBP
00d17a2b  4889e5                  MOV RBP,RSP
00d17a2e  4883ec18                SUB RSP,0x18
00d17a32  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17a37  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17a3c  0f1f4000                NOP dword ptr [RAX]
00d17a40  e87bfaffff              CALL 0x00d174c0
00d17a45  84c0                    TEST AL,AL
00d17a47  7548                    JNZ 0x00d17a91
00d17a49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17a4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17a52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17a57  488d1de21e3d00          LEA RBX,[0x10e9940]
00d17a5e  b903000000              MOV ECX,0x3
00d17a63  ffd2                    CALL RDX
00d17a65  84c9                    TEST CL,CL
00d17a67  741e                    JZ 0x00d17a87
00d17a69  4885c0                  TEST RAX,RAX
00d17a6c  7419                    JZ 0x00d17a87
00d17a6e  488d154b2a2200          LEA RDX,[0xf3a4c0]
00d17a75  4839d0                  CMP RAX,RDX
00d17a78  7521                    JNZ 0x00d17a9b
00d17a7a  488b03                  MOV RAX,qword ptr [RBX]
00d17a7d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17a81  4883c418                ADD RSP,0x18
00d17a85  5d                      POP RBP
00d17a86  c3                      RET
00d17a87  31c0                    XOR EAX,EAX
00d17a89  31db                    XOR EBX,EBX
00d17a8b  4883c418                ADD RSP,0x18
00d17a8f  5d                      POP RBP
00d17a90  c3                      RET
00d17a91  31c0                    XOR EAX,EAX
00d17a93  31db                    XOR EBX,EBX
00d17a95  4883c418                ADD RSP,0x18
00d17a99  5d                      POP RBP
00d17a9a  c3                      RET
00d17a9b  4889d3                  MOV RBX,RDX
00d17a9e  488d0d7bd02500          LEA RCX,[0xf74b20]
00d17aa5  e8967e6fff              CALL 0x0040f940
00d17aab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17ab0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17ab5  e826a375ff              CALL 0x00471de0
00d17aba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17abf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17ac4  e957ffffff              JMP 0x00d17a20
