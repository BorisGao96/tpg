// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func9.1
// function_id: FUNC-0xe2a5c0
// entry: 0xe2a5c0  body_end(excl): 0xe2a6c4
// instructions: 53

00e2a5c0  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2a5c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2a5c9  0f86ea000000            JBE 0x00e2a6b9
00e2a5cf  55                      PUSH RBP
00e2a5d0  4889e5                  MOV RBP,RSP
00e2a5d3  4881ec98000000          SUB RSP,0x98
00e2a5da  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2a5e2  e8192d61ff              CALL 0x0043d300
00e2a5e7  4885c0                  TEST RAX,RAX
00e2a5ea  0f84c0000000            JZ 0x00e2a6b0
00e2a5f0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2a5f5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2a5fa  e8816fcaff              CALL 0x00ad1580
00e2a5ff  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2a604  e8f79ac8ff              CALL 0x00ab4100
00e2a609  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2a60f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2a615  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2a61e  488d0d9bfe1000          LEA RCX,[0xf3a4c0]
00e2a625  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2a62a  488d152f76cc00          LEA RDX,[0x1af1c60]
00e2a631  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2a636  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2a63b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2a640  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2a645  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2a64d  4889c2                  MOV RDX,RAX
00e2a650  31c0                    XOR EAX,EAX
00e2a652  4889de                  MOV RSI,RBX
00e2a655  4889d3                  MOV RBX,RDX
00e2a658  4889f1                  MOV RCX,RSI
00e2a65b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2a660  e89bf162ff              CALL 0x00459800
00e2a665  e8b6565eff              CALL 0x0040fd20
00e2a66a  488d0d4ffe1000          LEA RCX,[0xf3a4c0]
00e2a671  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2a679  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2a681  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2a686  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2a68f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2a694  bb02000000              MOV EBX,0x2
00e2a699  31c9                    XOR ECX,ECX
00e2a69b  31ff                    XOR EDI,EDI
00e2a69d  488d742468              LEA RSI,[RSP + 0x68]
00e2a6a2  41b803000000            MOV R8D,0x3
00e2a6a8  4d89c1                  MOV R9,R8
00e2a6ab  e810b2caff              CALL 0x00ad58c0
00e2a6b0  4881c498000000          ADD RSP,0x98
00e2a6b7  5d                      POP RBP
00e2a6b8  c3                      RET
00e2a6b9  e8227764ff              CALL 0x00471de0
00e2a6be  6690                    NOP
00e2a6c0  e9fbfeffff              JMP 0x00e2a5c0
