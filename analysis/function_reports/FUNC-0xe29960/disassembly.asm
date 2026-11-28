// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func1.1
// function_id: FUNC-0xe29960
// entry: 0xe29960  body_end(excl): 0xe29a64
// instructions: 53

00e29960  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29965  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29969  0f86ea000000            JBE 0x00e29a59
00e2996f  55                      PUSH RBP
00e29970  4889e5                  MOV RBP,RSP
00e29973  4881ec98000000          SUB RSP,0x98
00e2997a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29982  e8793961ff              CALL 0x0043d300
00e29987  4885c0                  TEST RAX,RAX
00e2998a  0f84c0000000            JZ 0x00e29a50
00e29990  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29995  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2999a  e8e17bcaff              CALL 0x00ad1580
00e2999f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e299a4  e857a7c8ff              CALL 0x00ab4100
00e299a9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e299af  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e299b5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e299be  488d0dfb0a1100          LEA RCX,[0xf3a4c0]
00e299c5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e299ca  488d158f82cc00          LEA RDX,[0x1af1c60]
00e299d1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e299d6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e299db  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e299e0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e299e5  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e299ed  4889c2                  MOV RDX,RAX
00e299f0  31c0                    XOR EAX,EAX
00e299f2  4889de                  MOV RSI,RBX
00e299f5  4889d3                  MOV RBX,RDX
00e299f8  4889f1                  MOV RCX,RSI
00e299fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29a00  e8fbfd62ff              CALL 0x00459800
00e29a05  e816635eff              CALL 0x0040fd20
00e29a0a  488d0daf0a1100          LEA RCX,[0xf3a4c0]
00e29a11  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e29a19  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29a21  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29a26  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e29a2f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29a34  bb02000000              MOV EBX,0x2
00e29a39  31c9                    XOR ECX,ECX
00e29a3b  31ff                    XOR EDI,EDI
00e29a3d  488d742468              LEA RSI,[RSP + 0x68]
00e29a42  41b803000000            MOV R8D,0x3
00e29a48  4d89c1                  MOV R9,R8
00e29a4b  e870becaff              CALL 0x00ad58c0
00e29a50  4881c498000000          ADD RSP,0x98
00e29a57  5d                      POP RBP
00e29a58  c3                      RET
00e29a59  e8828364ff              CALL 0x00471de0
00e29a5e  6690                    NOP
00e29a60  e9fbfeffff              JMP 0x00e29960
