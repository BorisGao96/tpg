// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func2.1
// function_id: FUNC-0xe29a80
// entry: 0xe29a80  body_end(excl): 0xe29b84
// instructions: 53

00e29a80  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29a85  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29a89  0f86ea000000            JBE 0x00e29b79
00e29a8f  55                      PUSH RBP
00e29a90  4889e5                  MOV RBP,RSP
00e29a93  4881ec98000000          SUB RSP,0x98
00e29a9a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29aa2  e8593861ff              CALL 0x0043d300
00e29aa7  4885c0                  TEST RAX,RAX
00e29aaa  0f84c0000000            JZ 0x00e29b70
00e29ab0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29ab5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e29aba  e8c17acaff              CALL 0x00ad1580
00e29abf  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e29ac4  e837a6c8ff              CALL 0x00ab4100
00e29ac9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e29acf  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e29ad5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e29ade  488d0ddb091100          LEA RCX,[0xf3a4c0]
00e29ae5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e29aea  488d156f81cc00          LEA RDX,[0x1af1c60]
00e29af1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e29af6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e29afb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e29b00  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e29b05  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e29b0d  4889c2                  MOV RDX,RAX
00e29b10  31c0                    XOR EAX,EAX
00e29b12  4889de                  MOV RSI,RBX
00e29b15  4889d3                  MOV RBX,RDX
00e29b18  4889f1                  MOV RCX,RSI
00e29b1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29b20  e8dbfc62ff              CALL 0x00459800
00e29b25  e8f6615eff              CALL 0x0040fd20
00e29b2a  488d0d8f091100          LEA RCX,[0xf3a4c0]
00e29b31  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e29b39  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29b41  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29b46  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e29b4f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29b54  bb02000000              MOV EBX,0x2
00e29b59  31c9                    XOR ECX,ECX
00e29b5b  31ff                    XOR EDI,EDI
00e29b5d  488d742468              LEA RSI,[RSP + 0x68]
00e29b62  41b803000000            MOV R8D,0x3
00e29b68  4d89c1                  MOV R9,R8
00e29b6b  e850bdcaff              CALL 0x00ad58c0
00e29b70  4881c498000000          ADD RSP,0x98
00e29b77  5d                      POP RBP
00e29b78  c3                      RET
00e29b79  e8628264ff              CALL 0x00471de0
00e29b7e  6690                    NOP
00e29b80  e9fbfeffff              JMP 0x00e29a80
