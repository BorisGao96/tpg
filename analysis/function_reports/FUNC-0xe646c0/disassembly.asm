// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.getMultiModalText
// function_id: FUNC-0xe646c0
// entry: 0xe646c0  body_end(excl): 0xe64cd9
// instructions: 331

00e646c0  4c8da424c8feffff        LEA R12,[RSP + -0x138]
00e646c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e646cc  0f86e0050000            JBE 0x00e64cb2
00e646d2  55                      PUSH RBP
00e646d3  4889e5                  MOV RBP,RSP
00e646d6  4881ecb0010000          SUB RSP,0x1b0
00e646dd  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e646e5  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00e646ed  31c9                    XOR ECX,ECX
00e646ef  31d2                    XOR EDX,EDX
00e646f1  488d35c8464301          LEA RSI,[0x2298dc0]
00e646f8  31ff                    XOR EDI,EDI
00e646fa  eb0d                    JMP 0x00e64709
00e646fc  4883c070                ADD RAX,0x70
00e64700  48ffc1                  INC RCX
00e64703  4c89ce                  MOV RSI,R9
00e64706  4c89c7                  MOV RDI,R8
00e64709  4839cb                  CMP RBX,RCX
00e6470c  0f8e67010000            JLE 0x00e64879
00e64712  4989f8                  MOV R8,RDI
00e64715  488dbc2440010000        LEA RDI,[RSP + 0x140]
00e6471d  4989f1                  MOV R9,RSI
00e64720  4889c6                  MOV RSI,RAX
00e64723  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64728  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6472d  e8acff60ff              CALL 0x004746de
00e64732  488b6d00                MOV RBP,qword ptr [RBP]
00e64736  4c8b942450010000        MOV R10,qword ptr [RSP + 0x150]
00e6473e  6690                    NOP
00e64740  4d85d2                  TEST R10,R10
00e64743  0f8424010000            JZ 0x00e6486d
00e64749  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e64751  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e64759  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e6475d  4c8ba42458010000        MOV R12,qword ptr [RSP + 0x158]
00e64765  4181fbb8cd7807          CMP R11D,0x778cdb8
00e6476c  0f85bc000000            JNZ 0x00e6482e
00e64772  488d35475d0d00          LEA RSI,[0xf3a4c0]
00e64779  0f1f8000000000          NOP dword ptr [RAX]
00e64780  4939f2                  CMP R10,RSI
00e64783  0f859c000000            JNZ 0x00e64825
00e64789  49ffc0                  INC R8
00e6478c  4d8b542408              MOV R10,qword ptr [R12 + 0x8]
00e64791  4d8b1c24                MOV R11,qword ptr [R12]
00e64795  4c39c2                  CMP RDX,R8
00e64798  7355                    JNC 0x00e647ef
00e6479a  4c89542460              MOV qword ptr [RSP + 0x60],R10
00e6479f  4c899c24b8000000        MOV qword ptr [RSP + 0xb8],R11
00e647a7  4c89c8                  MOV RAX,R9
00e647aa  4c89c3                  MOV RBX,R8
00e647ad  4889d1                  MOV RCX,RDX
00e647b0  bf01000000              MOV EDI,0x1
00e647b5  e8260f5fff              CALL 0x004556e0
00e647ba  488d35ff5c0d00          LEA RSI,[0xf3a4c0]
00e647c1  4c8b542460              MOV R10,qword ptr [RSP + 0x60]
00e647c6  4c8b9c24b8000000        MOV R11,qword ptr [RSP + 0xb8]
00e647ce  4989c1                  MOV R9,RAX
00e647d1  4989d8                  MOV R8,RBX
00e647d4  4889ca                  MOV RDX,RCX
00e647d7  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e647df  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e647e7  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e647ef  4d8d60ff                LEA R12,[R8 + -0x1]
00e647f3  49c1e404                SHL R12,0x4
00e647f7  4f89542108              MOV qword ptr [R9 + R12*0x1 + 0x8],R10
00e647fc  833ddd4d430100          CMP dword ptr [0x022995e0],0x0
00e64803  7416                    JZ 0x00e6481b
00e64805  4c89df                  MOV RDI,R11
00e64808  e8b3f460ff              CALL 0x00473cc0
00e6480d  49893b                  MOV qword ptr [R11],RDI
00e64810  4f8b1421                MOV R10,qword ptr [R9 + R12*0x1]
00e64814  4d895308                MOV qword ptr [R11 + 0x8],R10
00e64818  4989fb                  MOV R11,RDI
00e6481b  4f891c21                MOV qword ptr [R9 + R12*0x1],R11
00e6481f  90                      NOP
00e64820  e9d7feffff              JMP 0x00e646fc
00e64825  4c8d1db4570c00          LEA R11,[0xf29fe0]
00e6482c  eb33                    JMP 0x00e64861
00e6482e  4181fb76de990d          CMP R11D,0xd99de76
00e64835  7523                    JNZ 0x00e6485a
00e64837  4c8d1da2570c00          LEA R11,[0xf29fe0]
00e6483e  6690                    NOP
00e64840  4d39da                  CMP R10,R11
00e64843  751c                    JNZ 0x00e64861
00e64845  4d8b1424                MOV R10,qword ptr [R12]
00e64849  4d8b642408              MOV R12,qword ptr [R12 + 0x8]
00e6484e  4c89a42488000000        MOV qword ptr [RSP + 0x88],R12
00e64856  31f6                    XOR ESI,ESI
00e64858  eb7b                    JMP 0x00e648d5
00e6485a  4c8d1d7f570c00          LEA R11,[0xf29fe0]
00e64861  488d35585c0d00          LEA RSI,[0xf3a4c0]
00e64868  e98ffeffff              JMP 0x00e646fc
00e6486d  488d354c5c0d00          LEA RSI,[0xf3a4c0]
00e64874  e983feffff              JMP 0x00e646fc
00e64879  4889f0                  MOV RAX,RSI
00e6487c  4889fb                  MOV RBX,RDI
00e6487f  4889d1                  MOV RCX,RDX
00e64882  4881c4b0010000          ADD RSP,0x1b0
00e64889  5d                      POP RBP
00e6488a  c3                      RET
00e6488b  4c8b9424d0000000        MOV R10,qword ptr [RSP + 0xd0]
00e64893  4983c210                ADD R10,0x10
00e64897  4c8bac2480000000        MOV R13,qword ptr [RSP + 0x80]
00e6489f  49ffc5                  INC R13
00e648a2  4c8ba42488000000        MOV R12,qword ptr [RSP + 0x88]
00e648aa  4c8d1d2f570c00          LEA R11,[0xf29fe0]
00e648b1  4c89ee                  MOV RSI,R13
00e648b4  4889ca                  MOV RDX,RCX
00e648b7  4989c1                  MOV R9,RAX
00e648ba  4989d8                  MOV R8,RBX
00e648bd  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e648c5  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e648cd  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e648d5  4c39e6                  CMP RSI,R12
00e648d8  0f8dd3010000            JGE 0x00e64ab1
00e648de  4d8b2a                  MOV R13,qword ptr [R10]
00e648e1  4c8d3d187f1200          LEA R15,[0xf8c800]
00e648e8  4d39fd                  CMP R13,R15
00e648eb  0f85ae030000            JNZ 0x00e64c9f
00e648f1  4889b42480000000        MOV qword ptr [RSP + 0x80],RSI
00e648f9  4c899424d0000000        MOV qword ptr [RSP + 0xd0],R10
00e64901  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e64906  4c89442448              MOV qword ptr [RSP + 0x48],R8
00e6490b  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00e64913  498b5a08                MOV RBX,qword ptr [R10 + 0x8]
00e64917  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e6491f  4c89f8                  MOV RAX,R15
00e64922  488d0d1a5c2800          LEA RCX,[0x10ea543]
00e64929  bf04000000              MOV EDI,0x4
00e6492e  e88d2d5bff              CALL 0x004176c0
00e64933  488b10                  MOV RDX,qword ptr [RAX]
00e64936  488d35835b0d00          LEA RSI,[0xf3a4c0]
00e6493d  0f1f00                  NOP dword ptr [RAX]
00e64940  4839f2                  CMP RDX,RSI
00e64943  7417                    JZ 0x00e6495c
00e64945  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6494a  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6494f  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e64957  e92fffffff              JMP 0x00e6488b
00e6495c  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e64960  4889d0                  MOV RAX,RDX
00e64963  488d0d76d1c800          LEA RCX,[0x1af1ae0]
00e6496a  e8513f5aff              CALL 0x004088c0
00e6496f  84c0                    TEST AL,AL
00e64971  751e                    JNZ 0x00e64991
00e64973  488d35465b0d00          LEA RSI,[0xf3a4c0]
00e6497a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6497f  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e64984  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e6498c  e9fafeffff              JMP 0x00e6488b
00e64991  488d05687e1200          LEA RAX,[0xf8c800]
00e64998  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e649a0  488d0db85b2800          LEA RCX,[0x10ea55f]
00e649a7  bf04000000              MOV EDI,0x4
00e649ac  e80f2d5bff              CALL 0x004176c0
00e649b1  488b10                  MOV RDX,qword ptr [RAX]
00e649b4  4885d2                  TEST RDX,RDX
00e649b7  7464                    JZ 0x00e64a1d
00e649b9  448b4210                MOV R8D,dword ptr [RDX + 0x10]
00e649bd  4c8b4808                MOV R9,qword ptr [RAX + 0x8]
00e649c1  4181f8b8cd7807          CMP R8D,0x778cdb8
00e649c8  751e                    JNZ 0x00e649e8
00e649ca  488d35ef5a0d00          LEA RSI,[0xf3a4c0]
00e649d1  4839f2                  CMP RDX,RSI
00e649d4  7509                    JNZ 0x00e649df
00e649d6  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00e649da  4d8b01                  MOV R8,qword ptr [R9]
00e649dd  eb51                    JMP 0x00e64a30
00e649df  4c8d05fa550c00          LEA R8,[0xf29fe0]
00e649e6  eb3c                    JMP 0x00e64a24
00e649e8  4181f876de990d          CMP R8D,0xd99de76
00e649ef  7523                    JNZ 0x00e64a14
00e649f1  4c8d05e8550c00          LEA R8,[0xf29fe0]
00e649f8  4c39c2                  CMP RDX,R8
00e649fb  7527                    JNZ 0x00e64a24
00e649fd  498b11                  MOV RDX,qword ptr [R9]
00e64a00  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e64a04  4c894c2478              MOV qword ptr [RSP + 0x78],R9
00e64a09  31c0                    XOR EAX,EAX
00e64a0b  31c9                    XOR ECX,ECX
00e64a0d  31db                    XOR EBX,EBX
00e64a0f  e9b0000000              JMP 0x00e64ac4
00e64a14  4c8d05c5550c00          LEA R8,[0xf29fe0]
00e64a1b  eb07                    JMP 0x00e64a24
00e64a1d  4c8d05bc550c00          LEA R8,[0xf29fe0]
00e64a24  488d35955a0d00          LEA RSI,[0xf3a4c0]
00e64a2b  4531c0                  XOR R8D,R8D
00e64a2e  31d2                    XOR EDX,EDX
00e64a30  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e64a35  48ffc3                  INC RBX
00e64a38  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e64a3d  0f1f00                  NOP dword ptr [RAX]
00e64a40  4839d9                  CMP RCX,RBX
00e64a43  720a                    JC 0x00e64a4f
00e64a45  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e64a4d  eb33                    JMP 0x00e64a82
00e64a4f  4889542440              MOV qword ptr [RSP + 0x40],RDX
00e64a54  4c89842498000000        MOV qword ptr [RSP + 0x98],R8
00e64a5c  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e64a64  bf01000000              MOV EDI,0x1
00e64a69  e8720c5fff              CALL 0x004556e0
00e64a6e  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e64a73  488d35465a0d00          LEA RSI,[0xf3a4c0]
00e64a7a  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e64a82  4c8d4bff                LEA R9,[RBX + -0x1]
00e64a86  49c1e104                SHL R9,0x4
00e64a8a  4a89540808              MOV qword ptr [RAX + R9*0x1 + 0x8],RDX
00e64a8f  833d4a4b430100          CMP dword ptr [0x022995e0],0x0
00e64a96  7410                    JZ 0x00e64aa8
00e64a98  e823f260ff              CALL 0x00473cc0
00e64a9d  4d8903                  MOV qword ptr [R11],R8
00e64aa0  4a8b1408                MOV RDX,qword ptr [RAX + R9*0x1]
00e64aa4  49895308                MOV qword ptr [R11 + 0x8],RDX
00e64aa8  4e890408                MOV qword ptr [RAX + R9*0x1],R8
00e64aac  e9dafdffff              JMP 0x00e6488b
00e64ab1  488d35085a0d00          LEA RSI,[0xf3a4c0]
00e64ab8  e93ffcffff              JMP 0x00e646fc
00e64abd  4883c210                ADD RDX,0x10
00e64ac1  48ffc0                  INC RAX
00e64ac4  4c39c8                  CMP RAX,R9
00e64ac7  0f8d04010000            JGE 0x00e64bd1
00e64acd  4c8b12                  MOV R10,qword ptr [RDX]
00e64ad0  4d85d2                  TEST R10,R10
00e64ad3  0f84ec000000            JZ 0x00e64bc5
00e64ad9  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e64ade  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e64ae6  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e64aea  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e64aee  4181fbb8cd7807          CMP R11D,0x778cdb8
00e64af5  7552                    JNZ 0x00e64b49
00e64af7  488d35c2590d00          LEA RSI,[0xf3a4c0]
00e64afe  6690                    NOP
00e64b00  4939f2                  CMP R10,RSI
00e64b03  7538                    JNZ 0x00e64b3d
00e64b05  498b3c24                MOV RDI,qword ptr [R12]
00e64b09  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e64b0e  31c0                    XOR EAX,EAX
00e64b10  e86b495fff              CALL 0x00459480
00e64b15  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e64b1d  4c8d05bc540c00          LEA R8,[0xf29fe0]
00e64b24  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00e64b29  4c8d1dd07c1200          LEA R11,[0xf8c800]
00e64b30  4889d9                  MOV RCX,RBX
00e64b33  4889c3                  MOV RBX,RAX
00e64b36  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e64b3b  eb80                    JMP 0x00e64abd
00e64b3d  4c8d1dbc7c1200          LEA R11,[0xf8c800]
00e64b44  e974ffffff              JMP 0x00e64abd
00e64b49  4181fba495a138          CMP R11D,0x38a195a4
00e64b50  7565                    JNZ 0x00e64bb7
00e64b52  4c8d1da77c1200          LEA R11,[0xf8c800]
00e64b59  0f1f8000000000          NOP dword ptr [RAX]
00e64b60  4d39da                  CMP R10,R11
00e64b63  0f8554ffffff            JNZ 0x00e64abd
00e64b69  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e64b6e  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e64b76  488dbc24e0000000        LEA RDI,[RSP + 0xe0]
00e64b7e  488d7fe0                LEA RDI,[RDI + -0x20]
00e64b82  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64b87  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64b8c  e8faf760ff              CALL 0x0047438b
00e64b91  488b6d00                MOV RBP,qword ptr [RBP]
00e64b95  4c89d8                  MOV RAX,R11
00e64b98  4c89e3                  MOV RBX,R12
00e64b9b  488d8c24e0000000        LEA RCX,[RSP + 0xe0]
00e64ba3  e818f65aff              CALL 0x004141c0
00e64ba8  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e64bad  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e64bb5  eb55                    JMP 0x00e64c0c
00e64bb7  4c8d1d427c1200          LEA R11,[0xf8c800]
00e64bbe  6690                    NOP
00e64bc0  e9f8feffff              JMP 0x00e64abd
00e64bc5  4c8d1d347c1200          LEA R11,[0xf8c800]
00e64bcc  e9ecfeffff              JMP 0x00e64abd
00e64bd1  488d35e8580d00          LEA RSI,[0xf3a4c0]
00e64bd8  4989d8                  MOV R8,RBX
00e64bdb  4889ca                  MOV RDX,RCX
00e64bde  6690                    NOP
00e64be0  e94bfeffff              JMP 0x00e64a30
00e64be5  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e64bea  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e64bf2  488d8424e0000000        LEA RAX,[RSP + 0xe0]
00e64bfa  e861f85aff              CALL 0x00414460
00e64bff  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e64c04  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e64c0c  4883bc24e000000000      CMP qword ptr [RSP + 0xe0],0x0
00e64c15  745d                    JZ 0x00e64c74
00e64c17  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e64c1f  4c8b02                  MOV R8,qword ptr [RDX]
00e64c22  4d85c0                  TEST R8,R8
00e64c25  7442                    JZ 0x00e64c69
00e64c27  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e64c2f  7526                    JNZ 0x00e64c57
00e64c31  4c8d0d88580d00          LEA R9,[0xf3a4c0]
00e64c38  4d39c8                  CMP R8,R9
00e64c3b  7521                    JNZ 0x00e64c5e
00e64c3d  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e64c41  488b3a                  MOV RDI,qword ptr [RDX]
00e64c44  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e64c48  4889cb                  MOV RBX,RCX
00e64c4b  4889c1                  MOV RCX,RAX
00e64c4e  31c0                    XOR EAX,EAX
00e64c50  e82b485fff              CALL 0x00459480
00e64c55  eb8e                    JMP 0x00e64be5
00e64c57  4c8d0d62580d00          LEA R9,[0xf3a4c0]
00e64c5e  4889c3                  MOV RBX,RAX
00e64c61  4889c8                  MOV RAX,RCX
00e64c64  e97cffffff              JMP 0x00e64be5
00e64c69  4889c3                  MOV RBX,RAX
00e64c6c  4889c8                  MOV RAX,RCX
00e64c6f  e971ffffff              JMP 0x00e64be5
00e64c74  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e64c7c  4c8d055d530c00          LEA R8,[0xf29fe0]
00e64c83  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00e64c88  4c8d1d717b1200          LEA R11,[0xf8c800]
00e64c8f  4889cb                  MOV RBX,RCX
00e64c92  4889c1                  MOV RCX,RAX
00e64c95  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e64c9a  e91efeffff              JMP 0x00e64abd
00e64c9f  4c89e8                  MOV RAX,R13
00e64ca2  4c89fb                  MOV RBX,R15
00e64ca5  488d0d74fe1000          LEA RCX,[0xf74b20]
00e64cac  e88fac5aff              CALL 0x0040f940
00e64cb2  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e64cb7  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e64cbc  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e64cc1  e81ad160ff              CALL 0x00471de0
00e64cc6  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e64ccb  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e64cd0  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e64cd5  e9e6f9ffff              JMP 0x00e646c0
