// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func2.1
// function_id: FUNC-0xe29de0
// entry: 0xe29de0  body_end(excl): 0xe29ee4
// instructions: 53

00e29de0  4c8d6424e0              LEA R12,[RSP + -0x20]
00e29de5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e29de9  0f86ea000000            JBE 0x00e29ed9
00e29def  55                      PUSH RBP
00e29df0  4889e5                  MOV RBP,RSP
00e29df3  4881ec98000000          SUB RSP,0x98
00e29dfa  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e29e02  e8f93461ff              CALL 0x0043d300
00e29e07  4885c0                  TEST RAX,RAX
00e29e0a  0f84c0000000            JZ 0x00e29ed0
00e29e10  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e29e15  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e29e1a  e86177caff              CALL 0x00ad1580
00e29e1f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e29e24  e8d7a2c8ff              CALL 0x00ab4100
00e29e29  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e29e2f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e29e35  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e29e3e  488d0d7b061100          LEA RCX,[0xf3a4c0]
00e29e45  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e29e4a  488d150f7ecc00          LEA RDX,[0x1af1c60]
00e29e51  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e29e56  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e29e5b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e29e60  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e29e65  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e29e6d  4889c2                  MOV RDX,RAX
00e29e70  31c0                    XOR EAX,EAX
00e29e72  4889de                  MOV RSI,RBX
00e29e75  4889d3                  MOV RBX,RDX
00e29e78  4889f1                  MOV RCX,RSI
00e29e7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29e80  e87bf962ff              CALL 0x00459800
00e29e85  e8965e5eff              CALL 0x0040fd20
00e29e8a  488d0d2f061100          LEA RCX,[0xf3a4c0]
00e29e91  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e29e99  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e29ea1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e29ea6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e29eaf  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e29eb4  bb02000000              MOV EBX,0x2
00e29eb9  31c9                    XOR ECX,ECX
00e29ebb  31ff                    XOR EDI,EDI
00e29ebd  488d742468              LEA RSI,[RSP + 0x68]
00e29ec2  41b803000000            MOV R8D,0x3
00e29ec8  4d89c1                  MOV R9,R8
00e29ecb  e8f0b9caff              CALL 0x00ad58c0
00e29ed0  4881c498000000          ADD RSP,0x98
00e29ed7  5d                      POP RBP
00e29ed8  c3                      RET
00e29ed9  e8027f64ff              CALL 0x00471de0
00e29ede  6690                    NOP
00e29ee0  e9fbfeffff              JMP 0x00e29de0
