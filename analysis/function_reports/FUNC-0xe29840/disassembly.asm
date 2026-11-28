// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1.1
// function_id: FUNC-0xe29840
// entry: 0xe29840  body_end(excl): 0xe29944
// instructions: 53

00e29840  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29845  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29849  0f86ea000000            JBE 0x00e29939
00e2984f  55                      PUSH RBP
00e29850  4889e5                  MOV RBP,RSP
00e29853  4881ec98000000          SUB RSP,0x98
00e2985a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29862  e8993a61ff              CALL 0x0043d300
00e29867  4885c0                  TEST RAX,RAX
00e2986a  0f84c0000000            JZ 0x00e29930
00e29870  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29875  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2987a  e8017dcaff              CALL 0x00ad1580
00e2987f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e29884  e877a8c8ff              CALL 0x00ab4100
00e29889  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2988f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e29895  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2989e  488d0d1b0c1100          LEA RCX,[0xf3a4c0]
00e298a5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e298aa  488d15af83cc00          LEA RDX,[0x1af1c60]
00e298b1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e298b6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e298bb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e298c0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e298c5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e298cd  4889c2                  MOV RDX,RAX
00e298d0  31c0                    XOR EAX,EAX
00e298d2  4889de                  MOV RSI,RBX
00e298d5  4889d3                  MOV RBX,RDX
00e298d8  4889f1                  MOV RCX,RSI
00e298db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e298e0  e81bff62ff              CALL 0x00459800
00e298e5  e836645eff              CALL 0x0040fd20
00e298ea  488d0dcf0b1100          LEA RCX,[0xf3a4c0]
00e298f1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e298f9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29901  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29906  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2990f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29914  bb02000000              MOV EBX,0x2
00e29919  31c9                    XOR ECX,ECX
00e2991b  31ff                    XOR EDI,EDI
00e2991d  488d742468              LEA RSI,[RSP + 0x68]
00e29922  41b803000000            MOV R8D,0x3
00e29928  4d89c1                  MOV R9,R8
00e2992b  e890bfcaff              CALL 0x00ad58c0
00e29930  4881c498000000          ADD RSP,0x98
00e29937  5d                      POP RBP
00e29938  c3                      RET
00e29939  e8a28464ff              CALL 0x00471de0
00e2993e  6690                    NOP
00e29940  e9fbfeffff              JMP 0x00e29840
