// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForProxy.func1.1
// function_id: FUNC-0xe53220
// entry: 0xe53220  body_end(excl): 0xe53304
// instructions: 43

00e53220  4c8d6424e0              LEA R12,[RSP + -0x20]
00e53225  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e53229  0f86cb000000            JBE 0x00e532fa
00e5322f  55                      PUSH RBP
00e53230  4889e5                  MOV RBP,RSP
00e53233  4881ec98000000          SUB RSP,0x98
00e5323a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e5323e  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e53243  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e53247  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e5324c  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e53250  4889542458              MOV qword ptr [RSP + 0x58],RDX
00e53255  488b1d54f14001          MOV RBX,qword ptr [0x022623b0]
00e5325c  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e53261  e89a5068ff              CALL 0x004d8300
00e53266  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e5326b  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e53270  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e53275  e8c64968ff              CALL 0x004d7c40
00e5327a  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e53280  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e53286  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e5328c  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e53295  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e5329a  488d0d9d362a00          LEA RCX,[0x10f693e]
00e532a1  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e532a6  48c744247009000000      MOV qword ptr [RSP + 0x70],0x9
00e532af  488d355a9b2a00          LEA RSI,[0x10fce10]
00e532b6  4889742478              MOV qword ptr [RSP + 0x78],RSI
00e532bb  48c78424800000000f000000  MOV qword ptr [RSP + 0x80],0xf
00e532c7  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e532cc  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e532d4  4c8b942490000000        MOV R10,qword ptr [RSP + 0x90]
00e532dc  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e532e1  bf09000000              MOV EDI,0x9
00e532e6  41b80f000000            MOV R8D,0xf
00e532ec  e86f69eaff              CALL 0x00cf9c60
00e532f1  4881c498000000          ADD RSP,0x98
00e532f8  5d                      POP RBP
00e532f9  c3                      RET
00e532fa  e841ea61ff              CALL 0x00471d40
00e532ff  90                      NOP
00e53300  e91bffffff              JMP 0x00e53220
