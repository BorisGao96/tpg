// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForModerations.func1.1
// function_id: FUNC-0xe53760
// entry: 0xe53760  body_end(excl): 0xe53844
// instructions: 43

00e53760  4c8d6424e0              LEA R12,[RSP + -0x20]
00e53765  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e53769  0f86cb000000            JBE 0x00e5383a
00e5376f  55                      PUSH RBP
00e53770  4889e5                  MOV RBP,RSP
00e53773  4881ec98000000          SUB RSP,0x98
00e5377a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e5377e  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e53783  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e53787  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e5378c  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e53790  4889542458              MOV qword ptr [RSP + 0x58],RDX
00e53795  488b1d14ec4001          MOV RBX,qword ptr [0x022623b0]
00e5379c  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e537a1  e85a4b68ff              CALL 0x004d8300
00e537a6  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e537ab  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e537b0  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e537b5  e8864468ff              CALL 0x004d7c40
00e537ba  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e537c0  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e537c6  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e537cc  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e537d5  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e537da  488d0d5d312a00          LEA RCX,[0x10f693e]
00e537e1  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e537e6  48c744247009000000      MOV qword ptr [RSP + 0x70],0x9
00e537ef  488d351a962a00          LEA RSI,[0x10fce10]
00e537f6  4889742478              MOV qword ptr [RSP + 0x78],RSI
00e537fb  48c78424800000000f000000  MOV qword ptr [RSP + 0x80],0xf
00e53807  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e5380c  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e53814  4c8b942490000000        MOV R10,qword ptr [RSP + 0x90]
00e5381c  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e53821  bf09000000              MOV EDI,0x9
00e53826  41b80f000000            MOV R8D,0xf
00e5382c  e82f64eaff              CALL 0x00cf9c60
00e53831  4881c498000000          ADD RSP,0x98
00e53838  5d                      POP RBP
00e53839  c3                      RET
00e5383a  e801e561ff              CALL 0x00471d40
00e5383f  90                      NOP
00e53840  e91bffffff              JMP 0x00e53760
