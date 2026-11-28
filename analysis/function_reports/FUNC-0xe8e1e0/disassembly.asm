// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).replaceToolsQueryValue
// function_id: FUNC-0xe8e1e0
// entry: 0xe8e1e0  body_end(excl): 0xe8e6ae
// instructions: 234

00e8e1e0  4c8d6424d8              LEA R12,[RSP + -0x28]
00e8e1e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8e1e9  0f8670040000            JBE 0x00e8e65f
00e8e1ef  55                      PUSH RBP
00e8e1f0  4889e5                  MOV RBP,RSP
00e8e1f3  4881eca0000000          SUB RSP,0xa0
00e8e1fa  4889bc24e0000000        MOV qword ptr [RSP + 0xe0],RDI
00e8e202  4c898c24f8000000        MOV qword ptr [RSP + 0xf8],R9
00e8e20a  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e8e212  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e8e21a  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e8e21f  4c898424f0000000        MOV qword ptr [RSP + 0xf0],R8
00e8e227  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00e8e22f  4889fa                  MOV RDX,RDI
00e8e232  4531d2                  XOR R10D,R10D
00e8e235  eb09                    JMP 0x00e8e240
00e8e237  4883c730                ADD RDI,0x30
00e8e23b  49ffc2                  INC R10
00e8e23e  6690                    NOP
00e8e240  4c39d6                  CMP RSI,R10
00e8e243  0f8e02040000            JLE 0x00e8e64b
00e8e249  4c89542448              MOV qword ptr [RSP + 0x48],R10
00e8e24e  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00e8e253  0f1007                  MOVUPS XMM0,xmmword ptr [RDI]
00e8e256  0f11442470              MOVUPS xmmword ptr [RSP + 0x70],XMM0
00e8e25b  0f104710                MOVUPS XMM0,xmmword ptr [RDI + 0x10]
00e8e25f  0f11842480000000        MOVUPS xmmword ptr [RSP + 0x80],XMM0
00e8e267  0f104720                MOVUPS XMM0,xmmword ptr [RDI + 0x20]
00e8e26b  0f11842490000000        MOVUPS xmmword ptr [RSP + 0x90],XMM0
00e8e273  4c8b642478              MOV R12,qword ptr [RSP + 0x78]
00e8e278  4c8b6c2470              MOV R13,qword ptr [RSP + 0x70]
00e8e27d  0f1f00                  NOP dword ptr [RAX]
00e8e280  4983fc0a                CMP R12,0xa
00e8e284  0f85dc000000            JNZ 0x00e8e366
00e8e28a  49bf7765625f73656172    MOV R15,0x726165735f626577
00e8e294  4d397d00                CMP qword ptr [R13],R15
00e8e298  0f85d2000000            JNZ 0x00e8e370
00e8e29e  6641817d086368          CMP word ptr [R13 + 0x8],0x6863
00e8e2a5  0f85c5000000            JNZ 0x00e8e370
00e8e2ab  4c8ba42488000000        MOV R12,qword ptr [RSP + 0x88]
00e8e2b3  4d85e4                  TEST R12,R12
00e8e2b6  0f847bffffff            JZ 0x00e8e237
00e8e2bc  498b7c2410              MOV RDI,qword ptr [R12 + 0x10]
00e8e2c1  498b742418              MOV RSI,qword ptr [R12 + 0x18]
00e8e2c6  4d89c8                  MOV R8,R9
00e8e2c9  4c8b8c24b0000000        MOV R9,qword ptr [RSP + 0xb0]
00e8e2d1  4c8b9424b8000000        MOV R10,qword ptr [RSP + 0xb8]
00e8e2d9  4c8b9c24c0000000        MOV R11,qword ptr [RSP + 0xc0]
00e8e2e1  e8da030000              CALL 0x00e8e6c0
00e8e2e6  4885db                  TEST RBX,RBX
00e8e2e9  0f847c010000            JZ 0x00e8e46b
00e8e2ef  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e8e2f7  48895a18                MOV qword ptr [RDX + 0x18],RBX
00e8e2fb  833ddeb2400100          CMP dword ptr [0x022995e0],0x0
00e8e302  7410                    JZ 0x00e8e314
00e8e304  e8b7595eff              CALL 0x00473cc0
00e8e309  498903                  MOV qword ptr [R11],RAX
00e8e30c  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00e8e310  4d896308                MOV qword ptr [R11 + 0x8],R12
00e8e314  48894210                MOV qword ptr [RDX + 0x10],RAX
00e8e318  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e8e31d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e8e325  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e8e32d  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e8e335  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e8e33d  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e8e342  4c8b8424f0000000        MOV R8,qword ptr [RSP + 0xf0]
00e8e34a  4c8b8c24f8000000        MOV R9,qword ptr [RSP + 0xf8]
00e8e352  4c8b542448              MOV R10,qword ptr [RSP + 0x48]
00e8e357  49bf7765625f73656172    MOV R15,0x726165735f626577
00e8e361  e9d1feffff              JMP 0x00e8e237
00e8e366  49bf7765625f73656172    MOV R15,0x726165735f626577
00e8e370  4983fc09                CMP R12,0x9
00e8e374  0f85e2000000            JNZ 0x00e8e45c
00e8e37a  49bc7265747269657661    MOV R12,0x6176656972746572
00e8e384  4d396500                CMP qword ptr [R13],R12
00e8e388  0f85a9feffff            JNZ 0x00e8e237
00e8e38e  41807d086c              CMP byte ptr [R13 + 0x8],0x6c
00e8e393  0f859efeffff            JNZ 0x00e8e237
00e8e399  4c8bac2490000000        MOV R13,qword ptr [RSP + 0x90]
00e8e3a1  4d85ed                  TEST R13,R13
00e8e3a4  0f848dfeffff            JZ 0x00e8e237
00e8e3aa  498b7d20                MOV RDI,qword ptr [R13 + 0x20]
00e8e3ae  498b7528                MOV RSI,qword ptr [R13 + 0x28]
00e8e3b2  4d89c8                  MOV R8,R9
00e8e3b5  4c8b8c24b0000000        MOV R9,qword ptr [RSP + 0xb0]
00e8e3bd  4c8b9424b8000000        MOV R10,qword ptr [RSP + 0xb8]
00e8e3c5  4c8b9c24c0000000        MOV R11,qword ptr [RSP + 0xc0]
00e8e3cd  e8ee020000              CALL 0x00e8e6c0
00e8e3d2  4885db                  TEST RBX,RBX
00e8e3d5  0f847e010000            JZ 0x00e8e559
00e8e3db  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e8e3e3  48895a28                MOV qword ptr [RDX + 0x28],RBX
00e8e3e7  833df2b1400100          CMP dword ptr [0x022995e0],0x0
00e8e3ee  7410                    JZ 0x00e8e400
00e8e3f0  e8cb585eff              CALL 0x00473cc0
00e8e3f5  498903                  MOV qword ptr [R11],RAX
00e8e3f8  4c8b6220                MOV R12,qword ptr [RDX + 0x20]
00e8e3fc  4d896308                MOV qword ptr [R11 + 0x8],R12
00e8e400  48894220                MOV qword ptr [RDX + 0x20],RAX
00e8e404  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e8e409  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e8e411  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e8e419  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e8e421  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e8e429  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e8e42e  4c8b8424f0000000        MOV R8,qword ptr [RSP + 0xf0]
00e8e436  4c8b8c24f8000000        MOV R9,qword ptr [RSP + 0xf8]
00e8e43e  4c8b542448              MOV R10,qword ptr [RSP + 0x48]
00e8e443  49bc7265747269657661    MOV R12,0x6176656972746572
00e8e44d  49bf7765625f73656172    MOV R15,0x726165735f626577
00e8e457  e9dbfdffff              JMP 0x00e8e237
00e8e45c  49bc7265747269657661    MOV R12,0x6176656972746572
00e8e466  e9ccfdffff              JMP 0x00e8e237
00e8e46b  488d050e100c00          LEA RAX,[0xf4f480]
00e8e472  e8093f58ff              CALL 0x00412380
00e8e477  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e8e47c  488d0d3dc00a00          LEA RCX,[0xf3a4c0]
00e8e483  488908                  MOV qword ptr [RAX],RCX
00e8e486  488d15c336c600          LEA RDX,[0x1af1b50]
00e8e48d  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8e491  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e8e499  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e8e49d  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e8e4a1  4889d8                  MOV RAX,RBX
00e8e4a4  4889d3                  MOV RBX,RDX
00e8e4a7  e8741858ff              CALL 0x0040fd20
00e8e4ac  488d0d0dc00a00          LEA RCX,[0xf3a4c0]
00e8e4b3  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e8e4b8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8e4bc  833d1db1400100          CMP dword ptr [0x022995e0],0x0
00e8e4c3  7410                    JZ 0x00e8e4d5
00e8e4c5  e8f6575eff              CALL 0x00473cc0
00e8e4ca  498903                  MOV qword ptr [R11],RAX
00e8e4cd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8e4d1  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8e4d5  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8e4d9  4c8d0580dd0f00          LEA R8,[0xf8c260]
00e8e4e0  4c894220                MOV qword ptr [RDX + 0x20],R8
00e8e4e4  833df5b0400100          CMP dword ptr [0x022995e0],0x0
00e8e4eb  750a                    JNZ 0x00e8e4f7
00e8e4ed  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e8e4f5  eb18                    JMP 0x00e8e50f
00e8e4f7  e8c4575eff              CALL 0x00473cc0
00e8e4fc  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e8e504  4d8903                  MOV qword ptr [R11],R8
00e8e507  4c8b4a28                MOV R9,qword ptr [RDX + 0x28]
00e8e50b  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e8e50f  4c894228                MOV qword ptr [RDX + 0x28],R8
00e8e513  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e8e51b  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e8e523  4889d1                  MOV RCX,RDX
00e8e526  bf03000000              MOV EDI,0x3
00e8e52b  4889fe                  MOV RSI,RDI
00e8e52e  e86dd9e8ff              CALL 0x00d1bea0
00e8e533  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e8e53b  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e8e543  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e8e54b  bf80270000              MOV EDI,0x2780
00e8e550  4881c4a0000000          ADD RSP,0xa0
00e8e557  5d                      POP RBP
00e8e558  c3                      RET
00e8e559  488d05200f0c00          LEA RAX,[0xf4f480]
00e8e560  e81b3e58ff              CALL 0x00412380
00e8e565  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e8e56a  488d0d4fbf0a00          LEA RCX,[0xf3a4c0]
00e8e571  488908                  MOV qword ptr [RAX],RCX
00e8e574  488d15d535c600          LEA RDX,[0x1af1b50]
00e8e57b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8e57f  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e8e587  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00e8e58b  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e8e58f  4889d8                  MOV RAX,RBX
00e8e592  4889d3                  MOV RBX,RDX
00e8e595  e8861758ff              CALL 0x0040fd20
00e8e59a  488d0d1fbf0a00          LEA RCX,[0xf3a4c0]
00e8e5a1  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e8e5a6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8e5aa  833d2fb0400100          CMP dword ptr [0x022995e0],0x0
00e8e5b1  7410                    JZ 0x00e8e5c3
00e8e5b3  e808575eff              CALL 0x00473cc0
00e8e5b8  498903                  MOV qword ptr [R11],RAX
00e8e5bb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8e5bf  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8e5c3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8e5c7  4c8d0592dc0f00          LEA R8,[0xf8c260]
00e8e5ce  4c894220                MOV qword ptr [RDX + 0x20],R8
00e8e5d2  833d07b0400100          CMP dword ptr [0x022995e0],0x0
00e8e5d9  750a                    JNZ 0x00e8e5e5
00e8e5db  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e8e5e3  eb18                    JMP 0x00e8e5fd
00e8e5e5  e8d6565eff              CALL 0x00473cc0
00e8e5ea  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e8e5f2  4d8903                  MOV qword ptr [R11],R8
00e8e5f5  4c8b4a28                MOV R9,qword ptr [RDX + 0x28]
00e8e5f9  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e8e5fd  4c894228                MOV qword ptr [RDX + 0x28],R8
00e8e601  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e8e609  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e8e611  4889d1                  MOV RCX,RDX
00e8e614  bf03000000              MOV EDI,0x3
00e8e619  4889fe                  MOV RSI,RDI
00e8e61c  0f1f4000                NOP dword ptr [RAX]
00e8e620  e87bd8e8ff              CALL 0x00d1bea0
00e8e625  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e8e62d  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e8e635  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e8e63d  bf80270000              MOV EDI,0x2780
00e8e642  4881c4a0000000          ADD RSP,0xa0
00e8e649  5d                      POP RBP
00e8e64a  c3                      RET
00e8e64b  4889d0                  MOV RAX,RDX
00e8e64e  4889f3                  MOV RBX,RSI
00e8e651  4c89c1                  MOV RCX,R8
00e8e654  31ff                    XOR EDI,EDI
00e8e656  4881c4a0000000          ADD RSP,0xa0
00e8e65d  5d                      POP RBP
00e8e65e  c3                      RET
00e8e65f  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e8e664  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e8e669  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00e8e66e  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00e8e673  4889742440              MOV qword ptr [RSP + 0x40],RSI
00e8e678  4c89442448              MOV qword ptr [RSP + 0x48],R8
00e8e67d  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00e8e682  e859375eff              CALL 0x00471de0
00e8e687  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e8e68c  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e8e691  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8e696  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e8e69b  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e8e6a0  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e8e6a5  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e8e6aa  e931fbffff              JMP 0x00e8e1e0
