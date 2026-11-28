// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func7.1
// function_id: FUNC-0xe2a380
// entry: 0xe2a380  body_end(excl): 0xe2a484
// instructions: 53

00e2a380  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2a385  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2a389  0f86ea000000            JBE 0x00e2a479
00e2a38f  55                      PUSH RBP
00e2a390  4889e5                  MOV RBP,RSP
00e2a393  4881ec98000000          SUB RSP,0x98
00e2a39a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2a3a2  e8592f61ff              CALL 0x0043d300
00e2a3a7  4885c0                  TEST RAX,RAX
00e2a3aa  0f84c0000000            JZ 0x00e2a470
00e2a3b0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2a3b5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2a3ba  e8c171caff              CALL 0x00ad1580
00e2a3bf  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2a3c4  e8379dc8ff              CALL 0x00ab4100
00e2a3c9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2a3cf  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2a3d5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2a3de  488d0ddb001100          LEA RCX,[0xf3a4c0]
00e2a3e5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2a3ea  488d156f78cc00          LEA RDX,[0x1af1c60]
00e2a3f1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2a3f6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2a3fb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2a400  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2a405  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2a40d  4889c2                  MOV RDX,RAX
00e2a410  31c0                    XOR EAX,EAX
00e2a412  4889de                  MOV RSI,RBX
00e2a415  4889d3                  MOV RBX,RDX
00e2a418  4889f1                  MOV RCX,RSI
00e2a41b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2a420  e8dbf362ff              CALL 0x00459800
00e2a425  e8f6585eff              CALL 0x0040fd20
00e2a42a  488d0d8f001100          LEA RCX,[0xf3a4c0]
00e2a431  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2a439  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2a441  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2a446  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2a44f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2a454  bb02000000              MOV EBX,0x2
00e2a459  31c9                    XOR ECX,ECX
00e2a45b  31ff                    XOR EDI,EDI
00e2a45d  488d742468              LEA RSI,[RSP + 0x68]
00e2a462  41b803000000            MOV R8D,0x3
00e2a468  4d89c1                  MOV R9,R8
00e2a46b  e850b4caff              CALL 0x00ad58c0
00e2a470  4881c498000000          ADD RSP,0x98
00e2a477  5d                      POP RBP
00e2a478  c3                      RET
00e2a479  e8627964ff              CALL 0x00471de0
00e2a47e  6690                    NOP
00e2a480  e9fbfeffff              JMP 0x00e2a380
