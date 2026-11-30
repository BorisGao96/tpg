// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Incr
// function_id: FUNC-0xa5f2a0
// entry: 0xa5f2a0  body_end(excl): 0xa5f48a
// instructions: 88

00a5f2a0  4c8d6424d8              LEA R12,[RSP + -0x28]
00a5f2a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00a5f2a9  0f8696010000            JBE 0x00a5f445
00a5f2af  55                      PUSH RBP
00a5f2b0  4889e5                  MOV RBP,RSP
00a5f2b3  4881eca0000000          SUB RSP,0xa0
00a5f2ba  66440fd6bc2498000000    MOVQ qword ptr [RSP + 0x98],XMM15
00a5f2c4  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00a5f2cc  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00a5f2d4  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00a5f2dc  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00a5f2e4  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00a5f2ec  c644242f00              MOV byte ptr [RSP + 0x2f],0x0
00a5f2f1  48c744243000000000      MOV qword ptr [RSP + 0x30],0x0
00a5f2fa  e80190a7ff              CALL 0x004d8300
00a5f2ff  4889442448              MOV qword ptr [RSP + 0x48],RAX
00a5f304  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00a5f309  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00a5f30e  90                      NOP
00a5f30f  488d054a7a5800          LEA RAX,[0xfe6d60]
00a5f316  e865309bff              CALL 0x00412380
00a5f31b  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5f320  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00a5f326  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00a5f32c  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00a5f332  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00a5f33b  488d0d5e010000          LEA RCX,[0xa5f4a0]
00a5f342  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00a5f347  4889442468              MOV qword ptr [RSP + 0x68],RAX
00a5f34c  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00a5f354  4889742478              MOV qword ptr [RSP + 0x78],RSI
00a5f359  488bbc24b8000000        MOV RDI,qword ptr [RSP + 0xb8]
00a5f361  48897c2470              MOV qword ptr [RSP + 0x70],RDI
00a5f366  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00a5f36b  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00a5f373  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00a5f378  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00a5f380  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00a5f385  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00a5f38d  488d4c2460              LEA RCX,[RSP + 0x60]
00a5f392  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00a5f39a  c644242f01              MOV byte ptr [RSP + 0x2f],0x1
00a5f39f  31c9                    XOR ECX,ECX
00a5f3a1  eb33                    JMP 0x00a5f3d6
00a5f3a3  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00a5f3a8  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00a5f3b0  488b14cb                MOV RDX,qword ptr [RBX + RCX*0x8]
00a5f3b4  488b32                  MOV RSI,qword ptr [RDX]
00a5f3b7  ffd6                    CALL RSI
00a5f3b9  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00a5f3be  48ffc1                  INC RCX
00a5f3c1  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00a5f3c6  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00a5f3ce  488bbc24b8000000        MOV RDI,qword ptr [RSP + 0xb8]
00a5f3d6  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00a5f3de  6690                    NOP
00a5f3e0  4939c8                  CMP R8,RCX
00a5f3e3  7fbe                    JG 0x00a5f3a3
00a5f3e5  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00a5f3ed  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00a5f3f1  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f3f5  488d1dcc140a01          LEA RBX,[0x1b008c8]
00a5f3fc  488d0dbd998301          LEA RCX,[0x2298dc0]
00a5f403  e8d808f2ff              CALL 0x0097fce0
00a5f408  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00a5f40c  4889542430              MOV qword ptr [RSP + 0x30],RDX
00a5f411  c644242f00              MOV byte ptr [RSP + 0x2f],0x0
00a5f416  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00a5f41e  4c8b02                  MOV R8,qword ptr [RDX]
00a5f421  41ffd0                  CALL R8
00a5f424  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00a5f429  4881c4a0000000          ADD RSP,0xa0
00a5f430  5d                      POP RBP
00a5f431  c3                      RET
00a5f445  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5f44a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5f44f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5f454  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5f459  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5f45e  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5f463  e87829a1ff              CALL 0x00471de0
00a5f468  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5f46d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5f472  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5f477  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5f47c  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5f481  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5f486  e915feffff              JMP 0x00a5f2a0
