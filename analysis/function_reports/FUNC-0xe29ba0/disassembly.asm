// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func3.1
// function_id: FUNC-0xe29ba0
// entry: 0xe29ba0  body_end(excl): 0xe29ca4
// instructions: 53

00e29ba0  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29ba5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29ba9  0f86ea000000            JBE 0x00e29c99
00e29baf  55                      PUSH RBP
00e29bb0  4889e5                  MOV RBP,RSP
00e29bb3  4881ec98000000          SUB RSP,0x98
00e29bba  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29bc2  e8393761ff              CALL 0x0043d300
00e29bc7  4885c0                  TEST RAX,RAX
00e29bca  0f84c0000000            JZ 0x00e29c90
00e29bd0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29bd5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e29bda  e8a179caff              CALL 0x00ad1580
00e29bdf  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e29be4  e817a5c8ff              CALL 0x00ab4100
00e29be9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e29bef  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e29bf5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e29bfe  488d0dbb081100          LEA RCX,[0xf3a4c0]
00e29c05  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e29c0a  488d154f80cc00          LEA RDX,[0x1af1c60]
00e29c11  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e29c16  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e29c1b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e29c20  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e29c25  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e29c2d  4889c2                  MOV RDX,RAX
00e29c30  31c0                    XOR EAX,EAX
00e29c32  4889de                  MOV RSI,RBX
00e29c35  4889d3                  MOV RBX,RDX
00e29c38  4889f1                  MOV RCX,RSI
00e29c3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29c40  e8bbfb62ff              CALL 0x00459800
00e29c45  e8d6605eff              CALL 0x0040fd20
00e29c4a  488d0d6f081100          LEA RCX,[0xf3a4c0]
00e29c51  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e29c59  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29c61  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29c66  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e29c6f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29c74  bb02000000              MOV EBX,0x2
00e29c79  31c9                    XOR ECX,ECX
00e29c7b  31ff                    XOR EDI,EDI
00e29c7d  488d742468              LEA RSI,[RSP + 0x68]
00e29c82  41b803000000            MOV R8D,0x3
00e29c88  4d89c1                  MOV R9,R8
00e29c8b  e830bccaff              CALL 0x00ad58c0
00e29c90  4881c498000000          ADD RSP,0x98
00e29c97  5d                      POP RBP
00e29c98  c3                      RET
00e29c99  e8428164ff              CALL 0x00471de0
00e29c9e  6690                    NOP
00e29ca0  e9fbfeffff              JMP 0x00e29ba0
