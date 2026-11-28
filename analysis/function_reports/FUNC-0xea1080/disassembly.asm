// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultNew.func1.1
// function_id: FUNC-0xea1080
// entry: 0xea1080  body_end(excl): 0xea1184
// instructions: 53

00ea1080  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea1085  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea1089  0f86ea000000            JBE 0x00ea1179
00ea108f  55                      PUSH RBP
00ea1090  4889e5                  MOV RBP,RSP
00ea1093  4881ec98000000          SUB RSP,0x98
00ea109a  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00ea10a2  e859c259ff              CALL 0x0043d300
00ea10a7  4885c0                  TEST RAX,RAX
00ea10aa  0f84c0000000            JZ 0x00ea1170
00ea10b0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea10b5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea10ba  e8c104c3ff              CALL 0x00ad1580
00ea10bf  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea10c4  e83730c1ff              CALL 0x00ab4100
00ea10c9  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea10cf  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00ea10d5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00ea10de  488d0ddb930900          LEA RCX,[0xf3a4c0]
00ea10e5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea10ea  488d156f0bc500          LEA RDX,[0x1af1c60]
00ea10f1  4889542470              MOV qword ptr [RSP + 0x70],RDX
00ea10f6  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea10fb  4889542478              MOV qword ptr [RSP + 0x78],RDX
00ea1100  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea1105  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea110d  4889c2                  MOV RDX,RAX
00ea1110  31c0                    XOR EAX,EAX
00ea1112  4889de                  MOV RSI,RBX
00ea1115  4889d3                  MOV RBX,RDX
00ea1118  4889f1                  MOV RCX,RSI
00ea111b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea1120  e8db865bff              CALL 0x00459800
00ea1125  e8f6eb56ff              CALL 0x0040fd20
00ea112a  488d0d8f930900          LEA RCX,[0xf3a4c0]
00ea1131  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00ea1139  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00ea1141  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00ea1146  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00ea114f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea1154  bb02000000              MOV EBX,0x2
00ea1159  31c9                    XOR ECX,ECX
00ea115b  31ff                    XOR EDI,EDI
00ea115d  488d742468              LEA RSI,[RSP + 0x68]
00ea1162  41b803000000            MOV R8D,0x3
00ea1168  4d89c1                  MOV R9,R8
00ea116b  e85047c3ff              CALL 0x00ad58c0
00ea1170  4881c498000000          ADD RSP,0x98
00ea1177  5d                      POP RBP
00ea1178  c3                      RET
00ea1179  e8620c5dff              CALL 0x00471de0
00ea117e  6690                    NOP
00ea1180  e9fbfeffff              JMP 0x00ea1080
