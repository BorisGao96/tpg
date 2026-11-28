// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func1.1
// function_id: FUNC-0xe29cc0
// entry: 0xe29cc0  body_end(excl): 0xe29dc4
// instructions: 53

00e29cc0  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29cc5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29cc9  0f86ea000000            JBE 0x00e29db9
00e29ccf  55                      PUSH RBP
00e29cd0  4889e5                  MOV RBP,RSP
00e29cd3  4881ec98000000          SUB RSP,0x98
00e29cda  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29ce2  e8193661ff              CALL 0x0043d300
00e29ce7  4885c0                  TEST RAX,RAX
00e29cea  0f84c0000000            JZ 0x00e29db0
00e29cf0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29cf5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e29cfa  e88178caff              CALL 0x00ad1580
00e29cff  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e29d04  e8f7a3c8ff              CALL 0x00ab4100
00e29d09  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e29d0f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e29d15  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e29d1e  488d0d9b071100          LEA RCX,[0xf3a4c0]
00e29d25  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e29d2a  488d152f7fcc00          LEA RDX,[0x1af1c60]
00e29d31  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e29d36  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e29d3b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e29d40  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e29d45  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e29d4d  4889c2                  MOV RDX,RAX
00e29d50  31c0                    XOR EAX,EAX
00e29d52  4889de                  MOV RSI,RBX
00e29d55  4889d3                  MOV RBX,RDX
00e29d58  4889f1                  MOV RCX,RSI
00e29d5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29d60  e89bfa62ff              CALL 0x00459800
00e29d65  e8b65f5eff              CALL 0x0040fd20
00e29d6a  488d0d4f071100          LEA RCX,[0xf3a4c0]
00e29d71  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e29d79  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29d81  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29d86  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e29d8f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29d94  bb02000000              MOV EBX,0x2
00e29d99  31c9                    XOR ECX,ECX
00e29d9b  31ff                    XOR EDI,EDI
00e29d9d  488d742468              LEA RSI,[RSP + 0x68]
00e29da2  41b803000000            MOV R8D,0x3
00e29da8  4d89c1                  MOV R9,R8
00e29dab  e810bbcaff              CALL 0x00ad58c0
00e29db0  4881c498000000          ADD RSP,0x98
00e29db7  5d                      POP RBP
00e29db8  c3                      RET
00e29db9  e8228064ff              CALL 0x00471de0
00e29dbe  6690                    NOP
00e29dc0  e9fbfeffff              JMP 0x00e29cc0
