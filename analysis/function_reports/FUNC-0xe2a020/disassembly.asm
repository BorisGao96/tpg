// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func4.1
// function_id: FUNC-0xe2a020
// entry: 0xe2a020  body_end(excl): 0xe2a124
// instructions: 53

00e2a020  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2a025  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2a029  0f86ea000000            JBE 0x00e2a119
00e2a02f  55                      PUSH RBP
00e2a030  4889e5                  MOV RBP,RSP
00e2a033  4881ec98000000          SUB RSP,0x98
00e2a03a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2a042  e8b93261ff              CALL 0x0043d300
00e2a047  4885c0                  TEST RAX,RAX
00e2a04a  0f84c0000000            JZ 0x00e2a110
00e2a050  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2a055  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2a05a  e82175caff              CALL 0x00ad1580
00e2a05f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2a064  e897a0c8ff              CALL 0x00ab4100
00e2a069  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2a06f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2a075  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2a07e  488d0d3b041100          LEA RCX,[0xf3a4c0]
00e2a085  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2a08a  488d15cf7bcc00          LEA RDX,[0x1af1c60]
00e2a091  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2a096  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2a09b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2a0a0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2a0a5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2a0ad  4889c2                  MOV RDX,RAX
00e2a0b0  31c0                    XOR EAX,EAX
00e2a0b2  4889de                  MOV RSI,RBX
00e2a0b5  4889d3                  MOV RBX,RDX
00e2a0b8  4889f1                  MOV RCX,RSI
00e2a0bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2a0c0  e83bf762ff              CALL 0x00459800
00e2a0c5  e8565c5eff              CALL 0x0040fd20
00e2a0ca  488d0def031100          LEA RCX,[0xf3a4c0]
00e2a0d1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2a0d9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2a0e1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2a0e6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2a0ef  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2a0f4  bb02000000              MOV EBX,0x2
00e2a0f9  31c9                    XOR ECX,ECX
00e2a0fb  31ff                    XOR EDI,EDI
00e2a0fd  488d742468              LEA RSI,[RSP + 0x68]
00e2a102  41b803000000            MOV R8D,0x3
00e2a108  4d89c1                  MOV R9,R8
00e2a10b  e8b0b7caff              CALL 0x00ad58c0
00e2a110  4881c498000000          ADD RSP,0x98
00e2a117  5d                      POP RBP
00e2a118  c3                      RET
00e2a119  e8c27c64ff              CALL 0x00471de0
00e2a11e  6690                    NOP
00e2a120  e9fbfeffff              JMP 0x00e2a020
