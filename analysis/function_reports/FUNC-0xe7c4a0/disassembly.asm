// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1.1
// function_id: FUNC-0xe7c4a0
// entry: 0xe7c4a0  body_end(excl): 0xe7c584
// instructions: 43

00e7c4a0  4c8d6424e0              LEA R12,[RSP + -0x20]
00e7c4a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7c4a9  0f86cb000000            JBE 0x00e7c57a
00e7c4af  55                      PUSH RBP
00e7c4b0  4889e5                  MOV RBP,RSP
00e7c4b3  4881ec98000000          SUB RSP,0x98
00e7c4ba  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e7c4be  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7c4c3  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e7c4c7  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e7c4cc  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e7c4d0  4889542458              MOV qword ptr [RSP + 0x58],RDX
00e7c4d5  488b1dd45e3e01          MOV RBX,qword ptr [0x022623b0]
00e7c4dc  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7c4e1  e81abe65ff              CALL 0x004d8300
00e7c4e6  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e7c4eb  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e7c4f0  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e7c4f5  e846b765ff              CALL 0x004d7c40
00e7c4fa  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e7c500  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e7c506  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e7c50c  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7c515  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7c51a  488d0d2aea2700          LEA RCX,[0x10faf4b]
00e7c521  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7c526  48c74424700d000000      MOV qword ptr [RSP + 0x70],0xd
00e7c52f  488d35da082800          LEA RSI,[0x10fce10]
00e7c536  4889742478              MOV qword ptr [RSP + 0x78],RSI
00e7c53b  48c78424800000000f000000  MOV qword ptr [RSP + 0x80],0xf
00e7c547  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e7c54c  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e7c554  4c8b942490000000        MOV R10,qword ptr [RSP + 0x90]
00e7c55c  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7c561  bf0d000000              MOV EDI,0xd
00e7c566  41b80f000000            MOV R8D,0xf
00e7c56c  e8efd6e7ff              CALL 0x00cf9c60
00e7c571  4881c498000000          ADD RSP,0x98
00e7c578  5d                      POP RBP
00e7c579  c3                      RET
00e7c57a  e8c1575fff              CALL 0x00471d40
00e7c57f  90                      NOP
00e7c580  e91bffffff              JMP 0x00e7c4a0
