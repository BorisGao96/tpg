// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1.1
// function_id: FUNC-0xea11a0
// entry: 0xea11a0  body_end(excl): 0xea12a4
// instructions: 53

00ea11a0  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea11a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea11a9  0f86ea000000            JBE 0x00ea1299
00ea11af  55                      PUSH RBP
00ea11b0  4889e5                  MOV RBP,RSP
00ea11b3  4881ec98000000          SUB RSP,0x98
00ea11ba  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00ea11c2  e839c159ff              CALL 0x0043d300
00ea11c7  4885c0                  TEST RAX,RAX
00ea11ca  0f84c0000000            JZ 0x00ea1290
00ea11d0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea11d5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea11da  e8a103c3ff              CALL 0x00ad1580
00ea11df  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea11e4  e8172fc1ff              CALL 0x00ab4100
00ea11e9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea11ef  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00ea11f5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00ea11fe  488d0dbb920900          LEA RCX,[0xf3a4c0]
00ea1205  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea120a  488d154f0ac500          LEA RDX,[0x1af1c60]
00ea1211  4889542470              MOV qword ptr [RSP + 0x70],RDX
00ea1216  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea121b  4889542478              MOV qword ptr [RSP + 0x78],RDX
00ea1220  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea1225  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea122d  4889c2                  MOV RDX,RAX
00ea1230  31c0                    XOR EAX,EAX
00ea1232  4889de                  MOV RSI,RBX
00ea1235  4889d3                  MOV RBX,RDX
00ea1238  4889f1                  MOV RCX,RSI
00ea123b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea1240  e8bb855bff              CALL 0x00459800
00ea1245  e8d6ea56ff              CALL 0x0040fd20
00ea124a  488d0d6f920900          LEA RCX,[0xf3a4c0]
00ea1251  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00ea1259  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00ea1261  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00ea1266  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00ea126f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea1274  bb02000000              MOV EBX,0x2
00ea1279  31c9                    XOR ECX,ECX
00ea127b  31ff                    XOR EDI,EDI
00ea127d  488d742468              LEA RSI,[RSP + 0x68]
00ea1282  41b803000000            MOV R8D,0x3
00ea1288  4d89c1                  MOV R9,R8
00ea128b  e83046c3ff              CALL 0x00ad58c0
00ea1290  4881c498000000          ADD RSP,0x98
00ea1297  5d                      POP RBP
00ea1298  c3                      RET
00ea1299  e8420b5dff              CALL 0x00471de0
00ea129e  6690                    NOP
00ea12a0  e9fbfeffff              JMP 0x00ea11a0
