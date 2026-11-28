// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func4.1
// function_id: FUNC-0xea1500
// entry: 0xea1500  body_end(excl): 0xea1604
// instructions: 53

00ea1500  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea1505  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea1509  0f86ea000000            JBE 0x00ea15f9
00ea150f  55                      PUSH RBP
00ea1510  4889e5                  MOV RBP,RSP
00ea1513  4881ec98000000          SUB RSP,0x98
00ea151a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00ea1522  e8d9bd59ff              CALL 0x0043d300
00ea1527  4885c0                  TEST RAX,RAX
00ea152a  0f84c0000000            JZ 0x00ea15f0
00ea1530  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea1535  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea153a  e84100c3ff              CALL 0x00ad1580
00ea153f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea1544  e8b72bc1ff              CALL 0x00ab4100
00ea1549  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea154f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00ea1555  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00ea155e  488d0d5b8f0900          LEA RCX,[0xf3a4c0]
00ea1565  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea156a  488d15ef06c500          LEA RDX,[0x1af1c60]
00ea1571  4889542470              MOV qword ptr [RSP + 0x70],RDX
00ea1576  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea157b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00ea1580  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea1585  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea158d  4889c2                  MOV RDX,RAX
00ea1590  31c0                    XOR EAX,EAX
00ea1592  4889de                  MOV RSI,RBX
00ea1595  4889d3                  MOV RBX,RDX
00ea1598  4889f1                  MOV RCX,RSI
00ea159b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea15a0  e85b825bff              CALL 0x00459800
00ea15a5  e876e756ff              CALL 0x0040fd20
00ea15aa  488d0d0f8f0900          LEA RCX,[0xf3a4c0]
00ea15b1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00ea15b9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00ea15c1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00ea15c6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00ea15cf  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea15d4  bb02000000              MOV EBX,0x2
00ea15d9  31c9                    XOR ECX,ECX
00ea15db  31ff                    XOR EDI,EDI
00ea15dd  488d742468              LEA RSI,[RSP + 0x68]
00ea15e2  41b803000000            MOV R8D,0x3
00ea15e8  4d89c1                  MOV R9,R8
00ea15eb  e8d042c3ff              CALL 0x00ad58c0
00ea15f0  4881c498000000          ADD RSP,0x98
00ea15f7  5d                      POP RBP
00ea15f8  c3                      RET
00ea15f9  e8e2075dff              CALL 0x00471de0
00ea15fe  6690                    NOP
00ea1600  e9fbfeffff              JMP 0x00ea1500
