// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1.1
// function_id: FUNC-0xe2ab60
// entry: 0xe2ab60  body_end(excl): 0xe2ac64
// instructions: 53

00e2ab60  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2ab65  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2ab69  0f86ea000000            JBE 0x00e2ac59
00e2ab6f  55                      PUSH RBP
00e2ab70  4889e5                  MOV RBP,RSP
00e2ab73  4881ec98000000          SUB RSP,0x98
00e2ab7a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2ab82  e8792761ff              CALL 0x0043d300
00e2ab87  4885c0                  TEST RAX,RAX
00e2ab8a  0f84c0000000            JZ 0x00e2ac50
00e2ab90  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2ab95  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2ab9a  e8e169caff              CALL 0x00ad1580
00e2ab9f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2aba4  e85795c8ff              CALL 0x00ab4100
00e2aba9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2abaf  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2abb5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2abbe  488d0dfbf81000          LEA RCX,[0xf3a4c0]
00e2abc5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2abca  488d158f70cc00          LEA RDX,[0x1af1c60]
00e2abd1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2abd6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2abdb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2abe0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2abe5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2abed  4889c2                  MOV RDX,RAX
00e2abf0  31c0                    XOR EAX,EAX
00e2abf2  4889de                  MOV RSI,RBX
00e2abf5  4889d3                  MOV RBX,RDX
00e2abf8  4889f1                  MOV RCX,RSI
00e2abfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2ac00  e8fbeb62ff              CALL 0x00459800
00e2ac05  e816515eff              CALL 0x0040fd20
00e2ac0a  488d0daff81000          LEA RCX,[0xf3a4c0]
00e2ac11  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2ac19  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2ac21  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2ac26  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2ac2f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2ac34  bb02000000              MOV EBX,0x2
00e2ac39  31c9                    XOR ECX,ECX
00e2ac3b  31ff                    XOR EDI,EDI
00e2ac3d  488d742468              LEA RSI,[RSP + 0x68]
00e2ac42  41b803000000            MOV R8D,0x3
00e2ac48  4d89c1                  MOV R9,R8
00e2ac4b  e870accaff              CALL 0x00ad58c0
00e2ac50  4881c498000000          ADD RSP,0x98
00e2ac57  5d                      POP RBP
00e2ac58  c3                      RET
00e2ac59  e8827164ff              CALL 0x00471de0
00e2ac5e  6690                    NOP
00e2ac60  e9fbfeffff              JMP 0x00e2ab60
