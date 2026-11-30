// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.OrgId
// function_id: FUNC-0xd1ae20
// entry: 0xd1ae20  body_end(excl): 0xd1aec8
// instructions: 48

00d1ae20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1ae24  0f8681000000            JBE 0x00d1aeab
00d1ae2a  55                      PUSH RBP
00d1ae2b  4889e5                  MOV RBP,RSP
00d1ae2e  4883ec18                SUB RSP,0x18
00d1ae32  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1ae37  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1ae3c  0f1f4000                NOP dword ptr [RAX]
00d1ae40  e87bc6ffff              CALL 0x00d174c0
00d1ae45  84c0                    TEST AL,AL
00d1ae47  7548                    JNZ 0x00d1ae91
00d1ae49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1ae4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1ae52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1ae57  488d1df6763d00          LEA RBX,[0x10f2554]
00d1ae5e  b906000000              MOV ECX,0x6
00d1ae63  ffd2                    CALL RDX
00d1ae65  84c9                    TEST CL,CL
00d1ae67  741e                    JZ 0x00d1ae87
00d1ae69  4885c0                  TEST RAX,RAX
00d1ae6c  7419                    JZ 0x00d1ae87
00d1ae6e  488d154bf62100          LEA RDX,[0xf3a4c0]
00d1ae75  4839d0                  CMP RAX,RDX
00d1ae78  7521                    JNZ 0x00d1ae9b
00d1ae7a  488b03                  MOV RAX,qword ptr [RBX]
00d1ae7d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1ae81  4883c418                ADD RSP,0x18
00d1ae85  5d                      POP RBP
00d1ae86  c3                      RET
00d1ae87  31c0                    XOR EAX,EAX
00d1ae89  31db                    XOR EBX,EBX
00d1ae8b  4883c418                ADD RSP,0x18
00d1ae8f  5d                      POP RBP
00d1ae90  c3                      RET
00d1ae91  31c0                    XOR EAX,EAX
00d1ae93  31db                    XOR EBX,EBX
00d1ae95  4883c418                ADD RSP,0x18
00d1ae99  5d                      POP RBP
00d1ae9a  c3                      RET
00d1ae9b  4889d3                  MOV RBX,RDX
00d1ae9e  488d0d7b9c2500          LEA RCX,[0xf74b20]
00d1aea5  e8964a6fff              CALL 0x0040f940
00d1aeab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1aeb0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1aeb5  e8266f75ff              CALL 0x00471de0
00d1aeba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1aebf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1aec4  e957ffffff              JMP 0x00d1ae20
