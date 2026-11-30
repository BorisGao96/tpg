// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.RequestIdString
// function_id: FUNC-0xd17720
// entry: 0xd17720  body_end(excl): 0xd177c8
// instructions: 48

00d17720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17724  0f8681000000            JBE 0x00d177ab
00d1772a  55                      PUSH RBP
00d1772b  4889e5                  MOV RBP,RSP
00d1772e  4883ec18                SUB RSP,0x18
00d17732  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17737  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1773c  0f1f4000                NOP dword ptr [RAX]
00d17740  e87bfdffff              CALL 0x00d174c0
00d17745  84c0                    TEST AL,AL
00d17747  7548                    JNZ 0x00d17791
00d17749  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1774e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17752  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17757  488d1d88053e00          LEA RBX,[0x10f7ce6]
00d1775e  b90a000000              MOV ECX,0xa
00d17763  ffd2                    CALL RDX
00d17765  84c9                    TEST CL,CL
00d17767  741e                    JZ 0x00d17787
00d17769  4885c0                  TEST RAX,RAX
00d1776c  7419                    JZ 0x00d17787
00d1776e  488d154b2d2200          LEA RDX,[0xf3a4c0]
00d17775  4839d0                  CMP RAX,RDX
00d17778  7521                    JNZ 0x00d1779b
00d1777a  488b03                  MOV RAX,qword ptr [RBX]
00d1777d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17781  4883c418                ADD RSP,0x18
00d17785  5d                      POP RBP
00d17786  c3                      RET
00d17787  31c0                    XOR EAX,EAX
00d17789  31db                    XOR EBX,EBX
00d1778b  4883c418                ADD RSP,0x18
00d1778f  5d                      POP RBP
00d17790  c3                      RET
00d17791  31c0                    XOR EAX,EAX
00d17793  31db                    XOR EBX,EBX
00d17795  4883c418                ADD RSP,0x18
00d17799  5d                      POP RBP
00d1779a  c3                      RET
00d1779b  4889d3                  MOV RBX,RDX
00d1779e  488d0d7bd32500          LEA RCX,[0xf74b20]
00d177a5  e896816fff              CALL 0x0040f940
00d177ab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d177b0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d177b5  e826a675ff              CALL 0x00471de0
00d177ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d177bf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d177c4  e957ffffff              JMP 0x00d17720
