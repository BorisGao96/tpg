// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1.1
// function_id: FUNC-0xe24820
// entry: 0xe24820  body_end(excl): 0xe2493d
// instructions: 58

00e24820  4c8d6424e0              LEA R12,[RSP + -0x20]
00e24825  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e24829  0f8605010000            JBE 0x00e24934
00e2482f  55                      PUSH RBP
00e24830  4889e5                  MOV RBP,RSP
00e24833  4881ec98000000          SUB RSP,0x98
00e2483a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e2483e  90                      NOP
00e2483f  48c7c3ffffffff          MOV RBX,-0x1
00e24846  e815bd65ff              CALL 0x00480560
00e2484b  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e24853  e8a88a61ff              CALL 0x0043d300
00e24858  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e24860  4885c0                  TEST RAX,RAX
00e24863  0f84c2000000            JZ 0x00e2492b
00e24869  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2486e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e24873  e808cdcaff              CALL 0x00ad1580
00e24878  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2487d  0f1f00                  NOP dword ptr [RAX]
00e24880  e87bf8c8ff              CALL 0x00ab4100
00e24885  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2488b  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e24891  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2489a  488d0d1f5c1100          LEA RCX,[0xf3a4c0]
00e248a1  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e248a6  488d15b3d3cc00          LEA RDX,[0x1af1c60]
00e248ad  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e248b2  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e248b7  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e248bc  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e248c1  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e248c9  4889c2                  MOV RDX,RAX
00e248cc  31c0                    XOR EAX,EAX
00e248ce  4889de                  MOV RSI,RBX
00e248d1  4889d3                  MOV RBX,RDX
00e248d4  4889f1                  MOV RCX,RSI
00e248d7  e8244f63ff              CALL 0x00459800
00e248dc  0f1f4000                NOP dword ptr [RAX]
00e248e0  e83bb45eff              CALL 0x0040fd20
00e248e5  488d0dd45b1100          LEA RCX,[0xf3a4c0]
00e248ec  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e248f4  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e248fc  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e24901  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2490a  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2490f  bb02000000              MOV EBX,0x2
00e24914  31c9                    XOR ECX,ECX
00e24916  31ff                    XOR EDI,EDI
00e24918  488d742468              LEA RSI,[RSP + 0x68]
00e2491d  41b803000000            MOV R8D,0x3
00e24923  4d89c1                  MOV R9,R8
00e24926  e8950fcbff              CALL 0x00ad58c0
00e2492b  4881c498000000          ADD RSP,0x98
00e24932  5d                      POP RBP
00e24933  c3                      RET
00e24934  e807d464ff              CALL 0x00471d40
00e24939  e9e2feffff              JMP 0x00e24820
