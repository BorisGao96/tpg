// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func5.1
// function_id: FUNC-0xe2a140
// entry: 0xe2a140  body_end(excl): 0xe2a244
// instructions: 53

00e2a140  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2a145  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2a149  0f86ea000000            JBE 0x00e2a239
00e2a14f  55                      PUSH RBP
00e2a150  4889e5                  MOV RBP,RSP
00e2a153  4881ec98000000          SUB RSP,0x98
00e2a15a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2a162  e8993161ff              CALL 0x0043d300
00e2a167  4885c0                  TEST RAX,RAX
00e2a16a  0f84c0000000            JZ 0x00e2a230
00e2a170  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2a175  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2a17a  e80174caff              CALL 0x00ad1580
00e2a17f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2a184  e8779fc8ff              CALL 0x00ab4100
00e2a189  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2a18f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2a195  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2a19e  488d0d1b031100          LEA RCX,[0xf3a4c0]
00e2a1a5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2a1aa  488d15af7acc00          LEA RDX,[0x1af1c60]
00e2a1b1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2a1b6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2a1bb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2a1c0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2a1c5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2a1cd  4889c2                  MOV RDX,RAX
00e2a1d0  31c0                    XOR EAX,EAX
00e2a1d2  4889de                  MOV RSI,RBX
00e2a1d5  4889d3                  MOV RBX,RDX
00e2a1d8  4889f1                  MOV RCX,RSI
00e2a1db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2a1e0  e81bf662ff              CALL 0x00459800
00e2a1e5  e8365b5eff              CALL 0x0040fd20
00e2a1ea  488d0dcf021100          LEA RCX,[0xf3a4c0]
00e2a1f1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2a1f9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2a201  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2a206  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2a20f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2a214  bb02000000              MOV EBX,0x2
00e2a219  31c9                    XOR ECX,ECX
00e2a21b  31ff                    XOR EDI,EDI
00e2a21d  488d742468              LEA RSI,[RSP + 0x68]
00e2a222  41b803000000            MOV R8D,0x3
00e2a228  4d89c1                  MOV R9,R8
00e2a22b  e890b6caff              CALL 0x00ad58c0
00e2a230  4881c498000000          ADD RSP,0x98
00e2a237  5d                      POP RBP
00e2a238  c3                      RET
00e2a239  e8a27b64ff              CALL 0x00471de0
00e2a23e  6690                    NOP
00e2a240  e9fbfeffff              JMP 0x00e2a140
