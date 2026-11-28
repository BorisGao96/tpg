// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2.1
// function_id: FUNC-0xea0f60
// entry: 0xea0f60  body_end(excl): 0xea1064
// instructions: 53

00ea0f60  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea0f65  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea0f69  0f86ea000000            JBE 0x00ea1059
00ea0f6f  55                      PUSH RBP
00ea0f70  4889e5                  MOV RBP,RSP
00ea0f73  4881ec98000000          SUB RSP,0x98
00ea0f7a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00ea0f82  e879c359ff              CALL 0x0043d300
00ea0f87  4885c0                  TEST RAX,RAX
00ea0f8a  0f84c0000000            JZ 0x00ea1050
00ea0f90  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea0f95  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea0f9a  e8e105c3ff              CALL 0x00ad1580
00ea0f9f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea0fa4  e85731c1ff              CALL 0x00ab4100
00ea0fa9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea0faf  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00ea0fb5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00ea0fbe  488d0dfb940900          LEA RCX,[0xf3a4c0]
00ea0fc5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea0fca  488d158f0cc500          LEA RDX,[0x1af1c60]
00ea0fd1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00ea0fd6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea0fdb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00ea0fe0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea0fe5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea0fed  4889c2                  MOV RDX,RAX
00ea0ff0  31c0                    XOR EAX,EAX
00ea0ff2  4889de                  MOV RSI,RBX
00ea0ff5  4889d3                  MOV RBX,RDX
00ea0ff8  4889f1                  MOV RCX,RSI
00ea0ffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea1000  e8fb875bff              CALL 0x00459800
00ea1005  e816ed56ff              CALL 0x0040fd20
00ea100a  488d0daf940900          LEA RCX,[0xf3a4c0]
00ea1011  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00ea1019  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00ea1021  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00ea1026  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00ea102f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea1034  bb02000000              MOV EBX,0x2
00ea1039  31c9                    XOR ECX,ECX
00ea103b  31ff                    XOR EDI,EDI
00ea103d  488d742468              LEA RSI,[RSP + 0x68]
00ea1042  41b803000000            MOV R8D,0x3
00ea1048  4d89c1                  MOV R9,R8
00ea104b  e87048c3ff              CALL 0x00ad58c0
00ea1050  4881c498000000          ADD RSP,0x98
00ea1057  5d                      POP RBP
00ea1058  c3                      RET
00ea1059  e8820d5dff              CALL 0x00471de0
00ea105e  6690                    NOP
00ea1060  e9fbfeffff              JMP 0x00ea0f60
