// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.HttpCodeInt
// function_id: FUNC-0xd1a760
// entry: 0xd1a760  body_end(excl): 0xd1a806
// instructions: 45

00d1a760  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a764  0f867f000000            JBE 0x00d1a7e9
00d1a76a  55                      PUSH RBP
00d1a76b  4889e5                  MOV RBP,RSP
00d1a76e  4883ec18                SUB RSP,0x18
00d1a772  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a777  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a77c  0f1f4000                NOP dword ptr [RAX]
00d1a780  e83bcdffff              CALL 0x00d174c0
00d1a785  84c0                    TEST AL,AL
00d1a787  7545                    JNZ 0x00d1a7ce
00d1a789  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a78e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a792  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a797  488d1d4bc23d00          LEA RBX,[0x10f69e9]
00d1a79e  b909000000              MOV ECX,0x9
00d1a7a3  ffd2                    CALL RDX
00d1a7a5  84c9                    TEST CL,CL
00d1a7a7  741a                    JZ 0x00d1a7c3
00d1a7a9  4885c0                  TEST RAX,RAX
00d1a7ac  7415                    JZ 0x00d1a7c3
00d1a7ae  488d158bfe2100          LEA RDX,[0xf3a640]
00d1a7b5  4839d0                  CMP RAX,RDX
00d1a7b8  751f                    JNZ 0x00d1a7d9
00d1a7ba  488b03                  MOV RAX,qword ptr [RBX]
00d1a7bd  4883c418                ADD RSP,0x18
00d1a7c1  5d                      POP RBP
00d1a7c2  c3                      RET
00d1a7c3  b8c8000000              MOV EAX,0xc8
00d1a7c8  4883c418                ADD RSP,0x18
00d1a7cc  5d                      POP RBP
00d1a7cd  c3                      RET
00d1a7ce  b8c8000000              MOV EAX,0xc8
00d1a7d3  4883c418                ADD RSP,0x18
00d1a7d7  5d                      POP RBP
00d1a7d8  c3                      RET
00d1a7d9  4889d3                  MOV RBX,RDX
00d1a7dc  488d0d3da32500          LEA RCX,[0xf74b20]
00d1a7e3  e858516fff              CALL 0x0040f940
00d1a7e9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a7ee  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a7f3  e8e87575ff              CALL 0x00471de0
00d1a7f8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a7fd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a802  e959ffffff              JMP 0x00d1a760
