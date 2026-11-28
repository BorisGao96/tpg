// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEvaluate.func1.1
// function_id: FUNC-0xe2aa40
// entry: 0xe2aa40  body_end(excl): 0xe2ab44
// instructions: 53

00e2aa40  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2aa45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2aa49  0f86ea000000            JBE 0x00e2ab39
00e2aa4f  55                      PUSH RBP
00e2aa50  4889e5                  MOV RBP,RSP
00e2aa53  4881ec98000000          SUB RSP,0x98
00e2aa5a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2aa62  e8992861ff              CALL 0x0043d300
00e2aa67  4885c0                  TEST RAX,RAX
00e2aa6a  0f84c0000000            JZ 0x00e2ab30
00e2aa70  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2aa75  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2aa7a  e8016bcaff              CALL 0x00ad1580
00e2aa7f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2aa84  e87796c8ff              CALL 0x00ab4100
00e2aa89  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2aa8f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2aa95  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2aa9e  488d0d1bfa1000          LEA RCX,[0xf3a4c0]
00e2aaa5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2aaaa  488d15af71cc00          LEA RDX,[0x1af1c60]
00e2aab1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2aab6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2aabb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2aac0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2aac5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2aacd  4889c2                  MOV RDX,RAX
00e2aad0  31c0                    XOR EAX,EAX
00e2aad2  4889de                  MOV RSI,RBX
00e2aad5  4889d3                  MOV RBX,RDX
00e2aad8  4889f1                  MOV RCX,RSI
00e2aadb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2aae0  e81bed62ff              CALL 0x00459800
00e2aae5  e836525eff              CALL 0x0040fd20
00e2aaea  488d0dcff91000          LEA RCX,[0xf3a4c0]
00e2aaf1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2aaf9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2ab01  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2ab06  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2ab0f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2ab14  bb02000000              MOV EBX,0x2
00e2ab19  31c9                    XOR ECX,ECX
00e2ab1b  31ff                    XOR EDI,EDI
00e2ab1d  488d742468              LEA RSI,[RSP + 0x68]
00e2ab22  41b803000000            MOV R8D,0x3
00e2ab28  4d89c1                  MOV R9,R8
00e2ab2b  e890adcaff              CALL 0x00ad58c0
00e2ab30  4881c498000000          ADD RSP,0x98
00e2ab37  5d                      POP RBP
00e2ab38  c3                      RET
00e2ab39  e8a27264ff              CALL 0x00471de0
00e2ab3e  6690                    NOP
00e2ab40  e9fbfeffff              JMP 0x00e2aa40
