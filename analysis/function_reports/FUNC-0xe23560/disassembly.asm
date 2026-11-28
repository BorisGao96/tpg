// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew.func1.1
// function_id: FUNC-0xe23560
// entry: 0xe23560  body_end(excl): 0xe2367d
// instructions: 58

00e23560  4c8d6424e0              LEA R12,[RSP + -0x20]
00e23565  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e23569  0f8605010000            JBE 0x00e23674
00e2356f  55                      PUSH RBP
00e23570  4889e5                  MOV RBP,RSP
00e23573  4881ec98000000          SUB RSP,0x98
00e2357a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e2357e  90                      NOP
00e2357f  48c7c3ffffffff          MOV RBX,-0x1
00e23586  e8d5cf65ff              CALL 0x00480560
00e2358b  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e23593  e8689d61ff              CALL 0x0043d300
00e23598  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e235a0  4885c0                  TEST RAX,RAX
00e235a3  0f84c2000000            JZ 0x00e2366b
00e235a9  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e235ae  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e235b3  e8c8dfcaff              CALL 0x00ad1580
00e235b8  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e235bd  0f1f00                  NOP dword ptr [RAX]
00e235c0  e83b0bc9ff              CALL 0x00ab4100
00e235c5  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e235cb  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e235d1  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e235da  488d0ddf6e1100          LEA RCX,[0xf3a4c0]
00e235e1  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e235e6  488d1573e6cc00          LEA RDX,[0x1af1c60]
00e235ed  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e235f2  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e235f7  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e235fc  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e23601  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e23609  4889c2                  MOV RDX,RAX
00e2360c  31c0                    XOR EAX,EAX
00e2360e  4889de                  MOV RSI,RBX
00e23611  4889d3                  MOV RBX,RDX
00e23614  4889f1                  MOV RCX,RSI
00e23617  e8e46163ff              CALL 0x00459800
00e2361c  0f1f4000                NOP dword ptr [RAX]
00e23620  e8fbc65eff              CALL 0x0040fd20
00e23625  488d0d946e1100          LEA RCX,[0xf3a4c0]
00e2362c  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e23634  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2363c  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e23641  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2364a  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2364f  bb02000000              MOV EBX,0x2
00e23654  31c9                    XOR ECX,ECX
00e23656  31ff                    XOR EDI,EDI
00e23658  488d742468              LEA RSI,[RSP + 0x68]
00e2365d  41b803000000            MOV R8D,0x3
00e23663  4d89c1                  MOV R9,R8
00e23666  e85522cbff              CALL 0x00ad58c0
00e2366b  4881c498000000          ADD RSP,0x98
00e23672  5d                      POP RBP
00e23673  c3                      RET
00e23674  e8c7e664ff              CALL 0x00471d40
00e23679  e9e2feffff              JMP 0x00e23560
