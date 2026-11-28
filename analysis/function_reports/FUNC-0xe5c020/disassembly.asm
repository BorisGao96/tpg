// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelDispatch.func1
// function_id: FUNC-0xe5c020
// entry: 0xe5c020  body_end(excl): 0xe5c3be
// instructions: 166

00e5c020  4c8d642480              LEA R12,[RSP + -0x80]
00e5c025  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5c029  0f8672030000            JBE 0x00e5c3a1
00e5c02f  55                      PUSH RBP
00e5c030  4889e5                  MOV RBP,RSP
00e5c033  4881ecf8000000          SUB RSP,0xf8
00e5c03a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e5c042  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e5c04a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e5c04e  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e5c056  e8a5c267ff              CALL 0x004d8300
00e5c05b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e5c063  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e5c068  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e5c070  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e5c078  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e5c080  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e5c088  e833030000              CALL 0x00e5c3c0
00e5c08d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e5c092  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e5c097  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e5c09c  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e5c0a4  e857c267ff              CALL 0x004d8300
00e5c0a9  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e5c0ae  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e5c0b6  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00e5c0be  6690                    NOP
00e5c0c0  e87bbb67ff              CALL 0x004d7c40
00e5c0c5  4889c1                  MOV RCX,RAX
00e5c0c8  48c1f83f                SAR RAX,0x3f
00e5c0cc  4889c2                  MOV RDX,RAX
00e5c0cf  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e5c0d9  4889d3                  MOV RBX,RDX
00e5c0dc  48f7e9                  IMUL RCX
00e5c0df  48c1fa12                SAR RDX,0x12
00e5c0e3  4829da                  SUB RDX,RBX
00e5c0e6  4889d0                  MOV RAX,RDX
00e5c0e9  e8b23b5bff              CALL 0x0040fca0
00e5c0ee  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5c0f6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5c0fd  488d1deb5d2a00          LEA RBX,[0x1101eef]
00e5c104  488d3df5e50d00          LEA RDI,[0xf3a700]
00e5c10b  4889c6                  MOV RSI,RAX
00e5c10e  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5c116  b913000000              MOV ECX,0x13
00e5c11b  ffd2                    CALL RDX
00e5c11d  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e5c122  483dc8000000            CMP RAX,0xc8
00e5c128  0f8469020000            JZ 0x00e5c397
00e5c12e  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5c136  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5c13d  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5c145  ffd2                    CALL RDX
00e5c147  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5c14b  4889d8                  MOV RAX,RBX
00e5c14e  ffd1                    CALL RCX
00e5c150  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e5c158  90                      NOP
00e5c159  bb0c000000              MOV EBX,0xc
00e5c15e  488d0538da2900          LEA RAX,[0x10f9b9d]
00e5c165  e896518eff              CALL 0x00741300
00e5c16a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e5c172  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e5c177  488d0582160f00          LEA RAX,[0xf4d800]
00e5c17e  6690                    NOP
00e5c180  e8fb615bff              CALL 0x00412380
00e5c185  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e5c18d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e5c195  488d0d72612b00          LEA RCX,[0x111230e]
00e5c19c  488908                  MOV qword ptr [RAX],RCX
00e5c19f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e5c1a7  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5c1af  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e5c1b4  488d05a5c71d00          LEA RAX,[0x1038960]
00e5c1bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5c1c0  e89bbc5bff              CALL 0x00417e60
00e5c1c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5c1cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5c1d5  833d04d4430100          CMP dword ptr [0x022995e0],0x0
00e5c1dc  750a                    JNZ 0x00e5c1e8
00e5c1de  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5c1e6  eb17                    JMP 0x00e5c1ff
00e5c1e8  e8d37a61ff              CALL 0x00473cc0
00e5c1ed  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5c1f5  49890b                  MOV qword ptr [R11],RCX
00e5c1f8  488b10                  MOV RDX,qword ptr [RAX]
00e5c1fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5c1ff  488908                  MOV qword ptr [RAX],RCX
00e5c202  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e5c207  bb0a000000              MOV EBX,0xa
00e5c20c  e84f0f63ff              CALL 0x0048d160
00e5c211  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e5c219  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e5c21e  488b0d73614001          MOV RCX,qword ptr [0x02262398]
00e5c225  488d0594301300          LEA RAX,[0xf8f2c0]
00e5c22c  4889cb                  MOV RBX,RCX
00e5c22f  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5c234  e807a35bff              CALL 0x00416540
00e5c239  488b18                  MOV RBX,qword ptr [RAX]
00e5c23c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5c240  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e5c249  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00e5c252  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5c25a  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e5c262  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e5c267  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00e5c26f  31c0                    XOR EAX,EAX
00e5c271  488d3db819c900          LEA RDI,[0x1aedc30]
00e5c278  be01000000              MOV ESI,0x1
00e5c27d  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e5c285  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00e5c28a  e891d25fff              CALL 0x00459520
00e5c28f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e5c297  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e5c29f  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5c2a7  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e5c2af  e8acf6ebff              CALL 0x00d1b960
00e5c2b4  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e5c2bc  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e5c2c4  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e5c2cc  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00e5c2d4  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00e5c2dc  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e5c2e4  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e5c2e9  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e5c2ee  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5c2f6  e8a5cfffff              CALL 0x00e592a0
00e5c2fb  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e5c304  e8173a5bff              CALL 0x0040fd20
00e5c309  488d0db0e10d00          LEA RCX,[0xf3a4c0]
00e5c310  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e5c318  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5c320  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e5c325  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e5c32e  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e5c336  31db                    XOR EBX,EBX
00e5c338  31c9                    XOR ECX,ECX
00e5c33a  31ff                    XOR EDI,EDI
00e5c33c  488db424c8000000        LEA RSI,[RSP + 0xc8]
00e5c344  41b801000000            MOV R8D,0x1
00e5c34a  4d89c1                  MOV R9,R8
00e5c34d  e86e95c7ff              CALL 0x00ad58c0
00e5c352  488d0547b21600          LEA RAX,[0xfc75a0]
00e5c359  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e5c361  e85a375bff              CALL 0x0040fac0
00e5c366  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5c36e  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5c372  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e5c377  4889c7                  MOV RDI,RAX
00e5c37a  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5c382  4889ca                  MOV RDX,RCX
00e5c385  488d0d14b21600          LEA RCX,[0xfc75a0]
00e5c38c  ffd2                    CALL RDX
00e5c38e  4881c4f8000000          ADD RSP,0xf8
00e5c395  5d                      POP RBP
00e5c396  c3                      RET
00e5c397  4881c4f8000000          ADD RSP,0xf8
00e5c39e  5d                      POP RBP
00e5c39f  90                      NOP
00e5c3a0  c3                      RET
00e5c3a1  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5c3a6  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5c3ab  e8905961ff              CALL 0x00471d40
00e5c3b0  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5c3b5  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5c3ba  e961fcffff              JMP 0x00e5c020
