// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ApiKeyString
// function_id: FUNC-0xd1ab20
// entry: 0xd1ab20  body_end(excl): 0xd1abc8
// instructions: 48

00d1ab20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1ab24  0f8681000000            JBE 0x00d1abab
00d1ab2a  55                      PUSH RBP
00d1ab2b  4889e5                  MOV RBP,RSP
00d1ab2e  4883ec18                SUB RSP,0x18
00d1ab32  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1ab37  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1ab3c  0f1f4000                NOP dword ptr [RAX]
00d1ab40  e87bc9ffff              CALL 0x00d174c0
00d1ab45  84c0                    TEST AL,AL
00d1ab47  7548                    JNZ 0x00d1ab91
00d1ab49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1ab4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1ab52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1ab57  488d1d85913d00          LEA RBX,[0x10f3ce3]
00d1ab5e  b907000000              MOV ECX,0x7
00d1ab63  ffd2                    CALL RDX
00d1ab65  84c9                    TEST CL,CL
00d1ab67  741e                    JZ 0x00d1ab87
00d1ab69  4885c0                  TEST RAX,RAX
00d1ab6c  7419                    JZ 0x00d1ab87
00d1ab6e  488d154bf92100          LEA RDX,[0xf3a4c0]
00d1ab75  4839d0                  CMP RAX,RDX
00d1ab78  7521                    JNZ 0x00d1ab9b
00d1ab7a  488b03                  MOV RAX,qword ptr [RBX]
00d1ab7d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1ab81  4883c418                ADD RSP,0x18
00d1ab85  5d                      POP RBP
00d1ab86  c3                      RET
00d1ab87  31c0                    XOR EAX,EAX
00d1ab89  31db                    XOR EBX,EBX
00d1ab8b  4883c418                ADD RSP,0x18
00d1ab8f  5d                      POP RBP
00d1ab90  c3                      RET
00d1ab91  31c0                    XOR EAX,EAX
00d1ab93  31db                    XOR EBX,EBX
00d1ab95  4883c418                ADD RSP,0x18
00d1ab99  5d                      POP RBP
00d1ab9a  c3                      RET
00d1ab9b  4889d3                  MOV RBX,RDX
00d1ab9e  488d0d7b9f2500          LEA RCX,[0xf74b20]
00d1aba5  e8964d6fff              CALL 0x0040f940
00d1abab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1abb0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1abb5  e8267275ff              CALL 0x00471de0
00d1abba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1abbf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1abc4  e957ffffff              JMP 0x00d1ab20
