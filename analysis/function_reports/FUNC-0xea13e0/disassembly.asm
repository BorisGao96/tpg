// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func3.1
// function_id: FUNC-0xea13e0
// entry: 0xea13e0  body_end(excl): 0xea14e4
// instructions: 53

00ea13e0  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea13e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea13e9  0f86ea000000            JBE 0x00ea14d9
00ea13ef  55                      PUSH RBP
00ea13f0  4889e5                  MOV RBP,RSP
00ea13f3  4881ec98000000          SUB RSP,0x98
00ea13fa  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00ea1402  e8f9be59ff              CALL 0x0043d300
00ea1407  4885c0                  TEST RAX,RAX
00ea140a  0f84c0000000            JZ 0x00ea14d0
00ea1410  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea1415  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea141a  e86101c3ff              CALL 0x00ad1580
00ea141f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea1424  e8d72cc1ff              CALL 0x00ab4100
00ea1429  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea142f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00ea1435  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00ea143e  488d0d7b900900          LEA RCX,[0xf3a4c0]
00ea1445  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea144a  488d150f08c500          LEA RDX,[0x1af1c60]
00ea1451  4889542470              MOV qword ptr [RSP + 0x70],RDX
00ea1456  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea145b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00ea1460  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea1465  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea146d  4889c2                  MOV RDX,RAX
00ea1470  31c0                    XOR EAX,EAX
00ea1472  4889de                  MOV RSI,RBX
00ea1475  4889d3                  MOV RBX,RDX
00ea1478  4889f1                  MOV RCX,RSI
00ea147b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea1480  e87b835bff              CALL 0x00459800
00ea1485  e896e856ff              CALL 0x0040fd20
00ea148a  488d0d2f900900          LEA RCX,[0xf3a4c0]
00ea1491  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00ea1499  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00ea14a1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00ea14a6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00ea14af  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea14b4  bb02000000              MOV EBX,0x2
00ea14b9  31c9                    XOR ECX,ECX
00ea14bb  31ff                    XOR EDI,EDI
00ea14bd  488d742468              LEA RSI,[RSP + 0x68]
00ea14c2  41b803000000            MOV R8D,0x3
00ea14c8  4d89c1                  MOV R9,R8
00ea14cb  e8f043c3ff              CALL 0x00ad58c0
00ea14d0  4881c498000000          ADD RSP,0x98
00ea14d7  5d                      POP RBP
00ea14d8  c3                      RET
00ea14d9  e802095dff              CALL 0x00471de0
00ea14de  6690                    NOP
00ea14e0  e9fbfeffff              JMP 0x00ea13e0
