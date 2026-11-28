// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1.1
// function_id: FUNC-0xea0e40
// entry: 0xea0e40  body_end(excl): 0xea0f44
// instructions: 53

00ea0e40  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea0e45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea0e49  0f86ea000000            JBE 0x00ea0f39
00ea0e4f  55                      PUSH RBP
00ea0e50  4889e5                  MOV RBP,RSP
00ea0e53  4881ec98000000          SUB RSP,0x98
00ea0e5a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00ea0e62  e899c459ff              CALL 0x0043d300
00ea0e67  4885c0                  TEST RAX,RAX
00ea0e6a  0f84c0000000            JZ 0x00ea0f30
00ea0e70  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea0e75  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea0e7a  e80107c3ff              CALL 0x00ad1580
00ea0e7f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea0e84  e87732c1ff              CALL 0x00ab4100
00ea0e89  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea0e8f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00ea0e95  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00ea0e9e  488d0d1b960900          LEA RCX,[0xf3a4c0]
00ea0ea5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea0eaa  488d15af0dc500          LEA RDX,[0x1af1c60]
00ea0eb1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00ea0eb6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea0ebb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00ea0ec0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea0ec5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea0ecd  4889c2                  MOV RDX,RAX
00ea0ed0  31c0                    XOR EAX,EAX
00ea0ed2  4889de                  MOV RSI,RBX
00ea0ed5  4889d3                  MOV RBX,RDX
00ea0ed8  4889f1                  MOV RCX,RSI
00ea0edb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea0ee0  e81b895bff              CALL 0x00459800
00ea0ee5  e836ee56ff              CALL 0x0040fd20
00ea0eea  488d0dcf950900          LEA RCX,[0xf3a4c0]
00ea0ef1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00ea0ef9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00ea0f01  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00ea0f06  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00ea0f0f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea0f14  bb02000000              MOV EBX,0x2
00ea0f19  31c9                    XOR ECX,ECX
00ea0f1b  31ff                    XOR EDI,EDI
00ea0f1d  488d742468              LEA RSI,[RSP + 0x68]
00ea0f22  41b803000000            MOV R8D,0x3
00ea0f28  4d89c1                  MOV R9,R8
00ea0f2b  e89049c3ff              CALL 0x00ad58c0
00ea0f30  4881c498000000          ADD RSP,0x98
00ea0f37  5d                      POP RBP
00ea0f38  c3                      RET
00ea0f39  e8a20e5dff              CALL 0x00471de0
00ea0f3e  6690                    NOP
00ea0f40  e9fbfeffff              JMP 0x00ea0e40
