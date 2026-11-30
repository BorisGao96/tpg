// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.RetrievalWhiteAnswer
// function_id: FUNC-0xd1aca0
// entry: 0xd1aca0  body_end(excl): 0xd1ad48
// instructions: 48

00d1aca0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1aca4  0f8681000000            JBE 0x00d1ad2b
00d1acaa  55                      PUSH RBP
00d1acab  4889e5                  MOV RBP,RSP
00d1acae  4883ec18                SUB RSP,0x18
00d1acb2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1acb7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1acbc  0f1f4000                NOP dword ptr [RAX]
00d1acc0  e8fbc7ffff              CALL 0x00d174c0
00d1acc5  84c0                    TEST AL,AL
00d1acc7  7548                    JNZ 0x00d1ad11
00d1acc9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1acce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1acd2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1acd7  488d1d94b03e00          LEA RBX,[0x1105d72]
00d1acde  b916000000              MOV ECX,0x16
00d1ace3  ffd2                    CALL RDX
00d1ace5  84c9                    TEST CL,CL
00d1ace7  741e                    JZ 0x00d1ad07
00d1ace9  4885c0                  TEST RAX,RAX
00d1acec  7419                    JZ 0x00d1ad07
00d1acee  488d15cbf72100          LEA RDX,[0xf3a4c0]
00d1acf5  4839d0                  CMP RAX,RDX
00d1acf8  7521                    JNZ 0x00d1ad1b
00d1acfa  488b03                  MOV RAX,qword ptr [RBX]
00d1acfd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1ad01  4883c418                ADD RSP,0x18
00d1ad05  5d                      POP RBP
00d1ad06  c3                      RET
00d1ad07  31c0                    XOR EAX,EAX
00d1ad09  31db                    XOR EBX,EBX
00d1ad0b  4883c418                ADD RSP,0x18
00d1ad0f  5d                      POP RBP
00d1ad10  c3                      RET
00d1ad11  31c0                    XOR EAX,EAX
00d1ad13  31db                    XOR EBX,EBX
00d1ad15  4883c418                ADD RSP,0x18
00d1ad19  5d                      POP RBP
00d1ad1a  c3                      RET
00d1ad1b  4889d3                  MOV RBX,RDX
00d1ad1e  488d0dfb9d2500          LEA RCX,[0xf74b20]
00d1ad25  e8164c6fff              CALL 0x0040f940
00d1ad2b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1ad30  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1ad35  e8a67075ff              CALL 0x00471de0
00d1ad3a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1ad3f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1ad44  e957ffffff              JMP 0x00d1aca0
