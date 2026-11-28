// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1.1
// function_id: FUNC-0xe2a800
// entry: 0xe2a800  body_end(excl): 0xe2a904
// instructions: 53

00e2a800  4c8d6424e0              LEA R12,[RSP + -0x20]
00e2a805  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2a809  0f86ea000000            JBE 0x00e2a8f9
00e2a80f  55                      PUSH RBP
00e2a810  4889e5                  MOV RBP,RSP
00e2a813  4881ec98000000          SUB RSP,0x98
00e2a81a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e2a822  e8d92a61ff              CALL 0x0043d300
00e2a827  4885c0                  TEST RAX,RAX
00e2a82a  0f84c0000000            JZ 0x00e2a8f0
00e2a830  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e2a835  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2a83a  e8416dcaff              CALL 0x00ad1580
00e2a83f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e2a844  e8b798c8ff              CALL 0x00ab4100
00e2a849  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e2a84f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e2a855  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e2a85e  488d0d5bfc1000          LEA RCX,[0xf3a4c0]
00e2a865  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2a86a  488d15ef73cc00          LEA RDX,[0x1af1c60]
00e2a871  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e2a876  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e2a87b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e2a880  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e2a885  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e2a88d  4889c2                  MOV RDX,RAX
00e2a890  31c0                    XOR EAX,EAX
00e2a892  4889de                  MOV RSI,RBX
00e2a895  4889d3                  MOV RBX,RDX
00e2a898  4889f1                  MOV RCX,RSI
00e2a89b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2a8a0  e85bef62ff              CALL 0x00459800
00e2a8a5  e876545eff              CALL 0x0040fd20
00e2a8aa  488d0d0ffc1000          LEA RCX,[0xf3a4c0]
00e2a8b1  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e2a8b9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e2a8c1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e2a8c6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e2a8cf  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e2a8d4  bb02000000              MOV EBX,0x2
00e2a8d9  31c9                    XOR ECX,ECX
00e2a8db  31ff                    XOR EDI,EDI
00e2a8dd  488d742468              LEA RSI,[RSP + 0x68]
00e2a8e2  41b803000000            MOV R8D,0x3
00e2a8e8  4d89c1                  MOV R9,R8
00e2a8eb  e8d0afcaff              CALL 0x00ad58c0
00e2a8f0  4881c498000000          ADD RSP,0x98
00e2a8f7  5d                      POP RBP
00e2a8f8  c3                      RET
00e2a8f9  e8e27464ff              CALL 0x00471de0
00e2a8fe  6690                    NOP
00e2a900  e9fbfeffff              JMP 0x00e2a800
