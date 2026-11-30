// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PotVarString
// function_id: FUNC-0xd18340
// entry: 0xd18340  body_end(excl): 0xd1841d
// instructions: 60

00d18340  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18344  0f869e000000            JBE 0x00d183e8
00d1834a  55                      PUSH RBP
00d1834b  4889e5                  MOV RBP,RSP
00d1834e  4883ec28                SUB RSP,0x28
00d18352  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d18357  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00d1835c  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d18361  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d18366  e855f1ffff              CALL 0x00d174c0
00d1836b  84c0                    TEST AL,AL
00d1836d  755f                    JNZ 0x00d183ce
00d1836f  31c0                    XOR EAX,EAX
00d18371  488d1d73263d00          LEA RBX,[0x10ea9eb]
00d18378  b904000000              MOV ECX,0x4
00d1837d  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00d18382  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d18387  e8f41074ff              CALL 0x00459480
00d1838c  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d18391  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18395  4889d9                  MOV RCX,RBX
00d18398  4889c3                  MOV RBX,RAX
00d1839b  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d183a0  ffd2                    CALL RDX
00d183a2  84c9                    TEST CL,CL
00d183a4  741e                    JZ 0x00d183c4
00d183a6  4885c0                  TEST RAX,RAX
00d183a9  7419                    JZ 0x00d183c4
00d183ab  488d150e212200          LEA RDX,[0xf3a4c0]
00d183b2  4839d0                  CMP RAX,RDX
00d183b5  7521                    JNZ 0x00d183d8
00d183b7  488b03                  MOV RAX,qword ptr [RBX]
00d183ba  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d183be  4883c428                ADD RSP,0x28
00d183c2  5d                      POP RBP
00d183c3  c3                      RET
00d183c4  31c0                    XOR EAX,EAX
00d183c6  31db                    XOR EBX,EBX
00d183c8  4883c428                ADD RSP,0x28
00d183cc  5d                      POP RBP
00d183cd  c3                      RET
00d183ce  31c0                    XOR EAX,EAX
00d183d0  31db                    XOR EBX,EBX
00d183d2  4883c428                ADD RSP,0x28
00d183d6  5d                      POP RBP
00d183d7  c3                      RET
00d183d8  4889d3                  MOV RBX,RDX
00d183db  488d0d3ec72500          LEA RCX,[0xf74b20]
00d183e2  e859756fff              CALL 0x0040f940
00d183e8  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d183ed  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d183f2  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d183f7  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d183fc  0f1f4000                NOP dword ptr [RAX]
00d18400  e8db9975ff              CALL 0x00471de0
00d18405  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1840a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1840f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d18414  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d18419  e922ffffff              JMP 0x00d18340
