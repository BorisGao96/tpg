// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEval.func1.1
// function_id: FUNC-0xe2a6e0
// entry: 0xe2a6e0  body_end(excl): 0xe2a7e4
// instructions: 53

00e2a6e0  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2a6e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2a6e9  0f86ea000000            JBE 0x00e2a7d9
00e2a6ef  55                      PUSH RBP
00e2a6f0  4889e5                  MOV RBP,RSP
00e2a6f3  4881ec98000000          SUB RSP,0x98
00e2a6fa  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2a702  e8f92b61ff              CALL 0x0043d300
00e2a707  4885c0                  TEST RAX,RAX
00e2a70a  0f84c0000000            JZ 0x00e2a7d0
00e2a710  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2a715  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2a71a  e8616ecaff              CALL 0x00ad1580
00e2a71f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2a724  e8d799c8ff              CALL 0x00ab4100
00e2a729  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2a72f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2a735  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2a73e  488d0d7bfd1000          LEA RCX,[0xf3a4c0]
00e2a745  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2a74a  488d150f75cc00          LEA RDX,[0x1af1c60]
00e2a751  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2a756  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2a75b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2a760  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2a765  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2a76d  4889c2                  MOV RDX,RAX
00e2a770  31c0                    XOR EAX,EAX
00e2a772  4889de                  MOV RSI,RBX
00e2a775  4889d3                  MOV RBX,RDX
00e2a778  4889f1                  MOV RCX,RSI
00e2a77b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2a780  e87bf062ff              CALL 0x00459800
00e2a785  e896555eff              CALL 0x0040fd20
00e2a78a  488d0d2ffd1000          LEA RCX,[0xf3a4c0]
00e2a791  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2a799  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2a7a1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2a7a6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2a7af  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2a7b4  bb02000000              MOV EBX,0x2
00e2a7b9  31c9                    XOR ECX,ECX
00e2a7bb  31ff                    XOR EDI,EDI
00e2a7bd  488d742468              LEA RSI,[RSP + 0x68]
00e2a7c2  41b803000000            MOV R8D,0x3
00e2a7c8  4d89c1                  MOV R9,R8
00e2a7cb  e8f0b0caff              CALL 0x00ad58c0
00e2a7d0  4881c498000000          ADD RSP,0x98
00e2a7d7  5d                      POP RBP
00e2a7d8  c3                      RET
00e2a7d9  e8027664ff              CALL 0x00471de0
00e2a7de  6690                    NOP
00e2a7e0  e9fbfeffff              JMP 0x00e2a6e0
