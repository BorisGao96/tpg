// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.1
// function_id: FUNC-0xd2b6e0
// entry: 0xd2b6e0  body_end(excl): 0xd2b7e4
// instructions: 53

00d2b6e0  4c8d6424e0              LEA R12,[RSP + -0x20]
00d2b6e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2b6e9  0f86ea000000            JBE 0x00d2b7d9
00d2b6ef  55                      PUSH RBP
00d2b6f0  4889e5                  MOV RBP,RSP
00d2b6f3  4881ec98000000          SUB RSP,0x98
00d2b6fa  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00d2b702  e8f91b71ff              CALL 0x0043d300
00d2b707  4885c0                  TEST RAX,RAX
00d2b70a  0f84c0000000            JZ 0x00d2b7d0
00d2b710  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d2b715  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d2b71a  e8615edaff              CALL 0x00ad1580
00d2b71f  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d2b724  e8d789d8ff              CALL 0x00ab4100
00d2b729  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00d2b72f  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00d2b735  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00d2b73e  488d0d7bed2000          LEA RCX,[0xf3a4c0]
00d2b745  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d2b74a  488d150f65dc00          LEA RDX,[0x1af1c60]
00d2b751  4889542470              MOV qword ptr [RSP + 0x70],RDX
00d2b756  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d2b75b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00d2b760  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d2b765  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d2b76d  4889c2                  MOV RDX,RAX
00d2b770  31c0                    XOR EAX,EAX
00d2b772  4889de                  MOV RSI,RBX
00d2b775  4889d3                  MOV RBX,RDX
00d2b778  4889f1                  MOV RCX,RSI
00d2b77b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2b780  e87be072ff              CALL 0x00459800
00d2b785  e896456eff              CALL 0x0040fd20
00d2b78a  488d0d2fed2000          LEA RCX,[0xf3a4c0]
00d2b791  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d2b799  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d2b7a1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00d2b7a6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00d2b7af  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d2b7b4  bb02000000              MOV EBX,0x2
00d2b7b9  31c9                    XOR ECX,ECX
00d2b7bb  31ff                    XOR EDI,EDI
00d2b7bd  488d742468              LEA RSI,[RSP + 0x68]
00d2b7c2  41b803000000            MOV R8D,0x3
00d2b7c8  4d89c1                  MOV R9,R8
00d2b7cb  e8f0a0daff              CALL 0x00ad58c0
00d2b7d0  4881c498000000          ADD RSP,0x98
00d2b7d7  5d                      POP RBP
00d2b7d8  c3                      RET
00d2b7d9  e8026674ff              CALL 0x00471de0
00d2b7de  6690                    NOP
00d2b7e0  e9fbfeffff              JMP 0x00d2b6e0
