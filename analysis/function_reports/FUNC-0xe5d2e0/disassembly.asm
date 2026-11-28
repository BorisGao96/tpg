// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelRedirect.func1
// function_id: FUNC-0xe5d2e0
// entry: 0xe5d2e0  body_end(excl): 0xe5d67e
// instructions: 166

00e5d2e0  4c8d642480              LEA R12,[RSP + -0x80]
00e5d2e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5d2e9  0f8672030000            JBE 0x00e5d661
00e5d2ef  55                      PUSH RBP
00e5d2f0  4889e5                  MOV RBP,RSP
00e5d2f3  4881ecf8000000          SUB RSP,0xf8
00e5d2fa  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e5d302  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e5d30a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e5d30e  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e5d316  e8e5af67ff              CALL 0x004d8300
00e5d31b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e5d323  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e5d328  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e5d330  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e5d338  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e5d340  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e5d348  e833030000              CALL 0x00e5d680
00e5d34d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e5d352  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e5d357  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e5d35c  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e5d364  e897af67ff              CALL 0x004d8300
00e5d369  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e5d36e  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e5d376  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00e5d37e  6690                    NOP
00e5d380  e8bba867ff              CALL 0x004d7c40
00e5d385  4889c1                  MOV RCX,RAX
00e5d388  48c1f83f                SAR RAX,0x3f
00e5d38c  4889c2                  MOV RDX,RAX
00e5d38f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e5d399  4889d3                  MOV RBX,RDX
00e5d39c  48f7e9                  IMUL RCX
00e5d39f  48c1fa12                SAR RDX,0x12
00e5d3a3  4829da                  SUB RDX,RBX
00e5d3a6  4889d0                  MOV RAX,RDX
00e5d3a9  e8f2285bff              CALL 0x0040fca0
00e5d3ae  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5d3b6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5d3bd  488d1d3e4b2a00          LEA RBX,[0x1101f02]
00e5d3c4  488d3d35d30d00          LEA RDI,[0xf3a700]
00e5d3cb  4889c6                  MOV RSI,RAX
00e5d3ce  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5d3d6  b913000000              MOV ECX,0x13
00e5d3db  ffd2                    CALL RDX
00e5d3dd  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e5d3e2  483dc8000000            CMP RAX,0xc8
00e5d3e8  0f8469020000            JZ 0x00e5d657
00e5d3ee  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5d3f6  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5d3fd  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5d405  ffd2                    CALL RDX
00e5d407  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5d40b  4889d8                  MOV RAX,RBX
00e5d40e  ffd1                    CALL RCX
00e5d410  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e5d418  90                      NOP
00e5d419  bb0c000000              MOV EBX,0xc
00e5d41e  488d0578c72900          LEA RAX,[0x10f9b9d]
00e5d425  e8d63e8eff              CALL 0x00741300
00e5d42a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e5d432  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e5d437  488d05c2030f00          LEA RAX,[0xf4d800]
00e5d43e  6690                    NOP
00e5d440  e83b4f5bff              CALL 0x00412380
00e5d445  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e5d44d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e5d455  488d0db24e2b00          LEA RCX,[0x111230e]
00e5d45c  488908                  MOV qword ptr [RAX],RCX
00e5d45f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e5d467  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5d46f  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e5d474  488d05e5b41d00          LEA RAX,[0x1038960]
00e5d47b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5d480  e8dba95bff              CALL 0x00417e60
00e5d485  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5d48d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5d495  833d44c1430100          CMP dword ptr [0x022995e0],0x0
00e5d49c  750a                    JNZ 0x00e5d4a8
00e5d49e  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5d4a6  eb17                    JMP 0x00e5d4bf
00e5d4a8  e8136861ff              CALL 0x00473cc0
00e5d4ad  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5d4b5  49890b                  MOV qword ptr [R11],RCX
00e5d4b8  488b10                  MOV RDX,qword ptr [RAX]
00e5d4bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5d4bf  488908                  MOV qword ptr [RAX],RCX
00e5d4c2  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e5d4c7  bb0a000000              MOV EBX,0xa
00e5d4cc  e88ffc62ff              CALL 0x0048d160
00e5d4d1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e5d4d9  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e5d4de  488b0db34e4001          MOV RCX,qword ptr [0x02262398]
00e5d4e5  488d05d41d1300          LEA RAX,[0xf8f2c0]
00e5d4ec  4889cb                  MOV RBX,RCX
00e5d4ef  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5d4f4  e847905bff              CALL 0x00416540
00e5d4f9  488b18                  MOV RBX,qword ptr [RAX]
00e5d4fc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5d500  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e5d509  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00e5d512  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5d51a  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e5d522  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e5d527  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00e5d52f  31c0                    XOR EAX,EAX
00e5d531  488d3df806c900          LEA RDI,[0x1aedc30]
00e5d538  be01000000              MOV ESI,0x1
00e5d53d  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e5d545  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00e5d54a  e8d1bf5fff              CALL 0x00459520
00e5d54f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e5d557  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e5d55f  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5d567  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e5d56f  e8ece3ebff              CALL 0x00d1b960
00e5d574  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e5d57c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e5d584  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e5d58c  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00e5d594  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00e5d59c  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e5d5a4  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e5d5a9  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e5d5ae  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5d5b6  e8e5bcffff              CALL 0x00e592a0
00e5d5bb  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e5d5c4  e857275bff              CALL 0x0040fd20
00e5d5c9  488d0df0ce0d00          LEA RCX,[0xf3a4c0]
00e5d5d0  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e5d5d8  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5d5e0  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e5d5e5  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e5d5ee  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e5d5f6  31db                    XOR EBX,EBX
00e5d5f8  31c9                    XOR ECX,ECX
00e5d5fa  31ff                    XOR EDI,EDI
00e5d5fc  488db424c8000000        LEA RSI,[RSP + 0xc8]
00e5d604  41b801000000            MOV R8D,0x1
00e5d60a  4d89c1                  MOV R9,R8
00e5d60d  e8ae82c7ff              CALL 0x00ad58c0
00e5d612  488d05879f1600          LEA RAX,[0xfc75a0]
00e5d619  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e5d621  e89a245bff              CALL 0x0040fac0
00e5d626  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5d62e  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5d632  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e5d637  4889c7                  MOV RDI,RAX
00e5d63a  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5d642  4889ca                  MOV RDX,RCX
00e5d645  488d0d549f1600          LEA RCX,[0xfc75a0]
00e5d64c  ffd2                    CALL RDX
00e5d64e  4881c4f8000000          ADD RSP,0xf8
00e5d655  5d                      POP RBP
00e5d656  c3                      RET
00e5d657  4881c4f8000000          ADD RSP,0xf8
00e5d65e  5d                      POP RBP
00e5d65f  90                      NOP
00e5d660  c3                      RET
00e5d661  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5d666  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5d66b  e8d04661ff              CALL 0x00471d40
00e5d670  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5d675  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5d67a  e961fcffff              JMP 0x00e5d2e0
