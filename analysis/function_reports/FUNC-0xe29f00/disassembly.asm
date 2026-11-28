// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func3.1
// function_id: FUNC-0xe29f00
// entry: 0xe29f00  body_end(excl): 0xe2a004
// instructions: 53

00e29f00  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29f05  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29f09  0f86ea000000            JBE 0x00e29ff9
00e29f0f  55                      PUSH RBP
00e29f10  4889e5                  MOV RBP,RSP
00e29f13  4881ec98000000          SUB RSP,0x98
00e29f1a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29f22  e8d93361ff              CALL 0x0043d300
00e29f27  4885c0                  TEST RAX,RAX
00e29f2a  0f84c0000000            JZ 0x00e29ff0
00e29f30  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29f35  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e29f3a  e84176caff              CALL 0x00ad1580
00e29f3f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e29f44  e8b7a1c8ff              CALL 0x00ab4100
00e29f49  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e29f4f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e29f55  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e29f5e  488d0d5b051100          LEA RCX,[0xf3a4c0]
00e29f65  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e29f6a  488d15ef7ccc00          LEA RDX,[0x1af1c60]
00e29f71  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e29f76  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e29f7b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e29f80  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e29f85  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e29f8d  4889c2                  MOV RDX,RAX
00e29f90  31c0                    XOR EAX,EAX
00e29f92  4889de                  MOV RSI,RBX
00e29f95  4889d3                  MOV RBX,RDX
00e29f98  4889f1                  MOV RCX,RSI
00e29f9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29fa0  e85bf862ff              CALL 0x00459800
00e29fa5  e8765d5eff              CALL 0x0040fd20
00e29faa  488d0d0f051100          LEA RCX,[0xf3a4c0]
00e29fb1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e29fb9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29fc1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29fc6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e29fcf  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29fd4  bb02000000              MOV EBX,0x2
00e29fd9  31c9                    XOR ECX,ECX
00e29fdb  31ff                    XOR EDI,EDI
00e29fdd  488d742468              LEA RSI,[RSP + 0x68]
00e29fe2  41b803000000            MOV R8D,0x3
00e29fe8  4d89c1                  MOV R9,R8
00e29feb  e8d0b8caff              CALL 0x00ad58c0
00e29ff0  4881c498000000          ADD RSP,0x98
00e29ff7  5d                      POP RBP
00e29ff8  c3                      RET
00e29ff9  e8e27d64ff              CALL 0x00471de0
00e29ffe  6690                    NOP
00e2a000  e9fbfeffff              JMP 0x00e29f00
