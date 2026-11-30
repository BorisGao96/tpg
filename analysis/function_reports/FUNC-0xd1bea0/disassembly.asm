// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/log::app/internal/pkg/log.Error
// function_id: FUNC-0xd1bea0
// entry: 0xd1bea0  body_end(excl): 0xd1c0a9
// instructions: 91

00d1bea0  4c8d6424b8              LEA R12,[RSP + -0x48]
00d1bea5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1bea9  0f86bf010000            JBE 0x00d1c06e
00d1beaf  55                      PUSH RBP
00d1beb0  4889e5                  MOV RBP,RSP
00d1beb3  4881ecc0000000          SUB RSP,0xc0
00d1beba  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d1bec2  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d1beca  4889bc24e8000000        MOV qword ptr [RSP + 0xe8],RDI
00d1bed2  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00d1beda  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00d1bee2  4885ff                  TEST RDI,RDI
00d1bee5  0f840b010000            JZ 0x00d1bff6
00d1beeb  488d15cee52100          LEA RDX,[0xf3a4c0]
00d1bef2  483911                  CMP qword ptr [RCX],RDX
00d1bef5  0f85fb000000            JNZ 0x00d1bff6
00d1befb  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d1bf03  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d1bf0b  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d1bf0f  488b32                  MOV RSI,qword ptr [RDX]
00d1bf12  4889742468              MOV qword ptr [RSP + 0x68],RSI
00d1bf17  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d1bf1b  4889542450              MOV qword ptr [RSP + 0x50],RDX
00d1bf20  488b3d89645401          MOV RDI,qword ptr [0x022623b0]
00d1bf27  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d1bf2c  e8eff1ffff              CALL 0x00d1b120
00d1bf31  0f1005485fde00          MOVUPS XMM0,xmmword ptr [0x01b01e80]
00d1bf38  0f11842480000000        MOVUPS xmmword ptr [RSP + 0x80],XMM0
00d1bf40  0f1005495fde00          MOVUPS XMM0,xmmword ptr [0x01b01e90]
00d1bf47  0f11842490000000        MOVUPS xmmword ptr [RSP + 0x90],XMM0
00d1bf4f  0f10054a5fde00          MOVUPS XMM0,xmmword ptr [0x01b01ea0]
00d1bf56  0f118424a0000000        MOVUPS xmmword ptr [RSP + 0xa0],XMM0
00d1bf5e  0f10054b5fde00          MOVUPS XMM0,xmmword ptr [0x01b01eb0]
00d1bf65  0f118424b0000000        MOVUPS xmmword ptr [RSP + 0xb0],XMM0
00d1bf6d  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d1bf72  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d1bf7a  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d1bf7f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00d1bf87  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d1bf8f  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d1bf97  f20f10842480000000      MOVSD XMM0,qword ptr [RSP + 0x80]
00d1bfa0  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d1bfa8  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00d1bfb0  4c8b9424b8000000        MOV R10,qword ptr [RSP + 0xb8]
00d1bfb8  4989c0                  MOV R8,RAX
00d1bfbb  4989d9                  MOV R9,RBX
00d1bfbe  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d1bfc3  4889cb                  MOV RBX,RCX
00d1bfc6  4889d1                  MOV RCX,RDX
00d1bfc9  e872d9fdff              CALL 0x00cf9940
00d1bfce  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d1bfd6  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d1bfde  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d1bfe6  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00d1bfee  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00d1bff6  e865f9ffff              CALL 0x00d1b960
00d1bffb  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d1c000  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00d1c006  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d1c00e  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d1c016  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d1c01e  6690                    NOP
00d1c020  e89b3d6fff              CALL 0x0040fdc0
00d1c025  488d0db4df2000          LEA RCX,[0xf29fe0]
00d1c02c  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d1c031  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d1c036  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00d1c03b  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00d1c044  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d1c049  bb02000000              MOV EBX,0x2
00d1c04e  31c9                    XOR ECX,ECX
00d1c050  31ff                    XOR EDI,EDI
00d1c052  488d742470              LEA RSI,[RSP + 0x70]
00d1c057  41b801000000            MOV R8D,0x1
00d1c05d  4d89c1                  MOV R9,R8
00d1c060  e85b98dbff              CALL 0x00ad58c0
00d1c065  4881c4c0000000          ADD RSP,0xc0
00d1c06c  5d                      POP RBP
00d1c06d  c3                      RET
00d1c06e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1c073  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1c078  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d1c07d  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d1c082  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d1c087  e8545d75ff              CALL 0x00471de0
00d1c08c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1c091  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1c096  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d1c09b  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d1c0a0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1c0a5  e9f6fdffff              JMP 0x00d1bea0
