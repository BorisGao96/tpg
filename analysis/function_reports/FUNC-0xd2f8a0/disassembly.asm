// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventLog).Replay
// function_id: FUNC-0xd2f8a0
// entry: 0xd2f8a0  body_end(excl): 0xd2f964
// instructions: 52

00d2f8a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2f8a4  0f869c000000            JBE 0x00d2f946
00d2f8aa  55                      PUSH RBP
00d2f8ab  4889e5                  MOV RBP,RSP
00d2f8ae  4883ec40                SUB RSP,0x40
00d2f8b2  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d2f8b7  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d2f8bc  31c9                    XOR ECX,ECX
00d2f8be  6690                    NOP
00d2f8c0  eb10                    JMP 0x00d2f8d2
00d2f8c2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2f8c7  48ffc1                  INC RCX
00d2f8ca  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d2f8cf  4889d3                  MOV RBX,RDX
00d2f8d2  48394808                CMP qword ptr [RAX + 0x8],RCX
00d2f8d6  7e5e                    JLE 0x00d2f936
00d2f8d8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2f8dd  488b10                  MOV RDX,qword ptr [RAX]
00d2f8e0  488b14ca                MOV RDX,qword ptr [RDX + RCX*0x8]
00d2f8e4  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d2f8e8  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00d2f8ec  488d442420              LEA RAX,[RSP + 0x20]
00d2f8f1  4889d1                  MOV RCX,RDX
00d2f8f4  e8079f72ff              CALL 0x00459800
00d2f8f9  e8829075ff              CALL 0x00488980
00d2f8fe  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2f903  48394218                CMP qword ptr [RDX + 0x18],RAX
00d2f907  7fb9                    JG 0x00d2f8c2
00d2f909  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d2f90e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d2f912  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d2f917  4839c8                  CMP RAX,RCX
00d2f91a  7320                    JNC 0x00d2f93c
00d2f91c  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d2f920  488b3e                  MOV RDI,qword ptr [RSI]
00d2f923  488d1cc7                LEA RBX,[RDI + RAX*0x8]
00d2f927  4889c8                  MOV RAX,RCX
00d2f92a  e8b1ab6dff              CALL 0x0040a4e0
00d2f92f  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2f934  eb8c                    JMP 0x00d2f8c2
00d2f936  4883c440                ADD RSP,0x40
00d2f93a  5d                      POP RBP
00d2f93b  c3                      RET
00d2f93c  0f1f4000                NOP dword ptr [RAX]
00d2f940  e81b4774ff              CALL 0x00474060
00d2f946  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f94b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2f950  e88b2474ff              CALL 0x00471de0
00d2f955  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f95a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2f95f  90                      NOP
00d2f960  e93bffffff              JMP 0x00d2f8a0
