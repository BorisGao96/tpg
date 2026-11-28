// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultNew
// function_id: FUNC-0xe9a2c0
// entry: 0xe9a2c0  body_end(excl): 0xe9b825
// instructions: 1060

00e9a2c0  4c8da424f8fdffff        LEA R12,[RSP + -0x208]
00e9a2c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9a2cc  0f861a150000            JBE 0x00e9b7ec
00e9a2d2  55                      PUSH RBP
00e9a2d3  4889e5                  MOV RBP,RSP
00e9a2d6  4881ec80020000          SUB RSP,0x280
00e9a2dd  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e9a2e5  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e9a2ed  48899c24f0030000        MOV qword ptr [RSP + 0x3f0],RBX
00e9a2f5  488d0564451e00          LEA RAX,[0x107e860]
00e9a2fc  0f1f4000                NOP dword ptr [RAX]
00e9a300  e87b8057ff              CALL 0x00412380
00e9a305  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e9a30d  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e9a315  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00e9a31d  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e9a325  31db                    XOR EBX,EBX
00e9a327  31f6                    XOR ESI,ESI
00e9a329  31ff                    XOR EDI,EDI
00e9a32b  4531c0                  XOR R8D,R8D
00e9a32e  4c8d0d8bea3f01          LEA R9,[0x2298dc0]
00e9a335  4531d2                  XOR R10D,R10D
00e9a338  eb0d                    JMP 0x00e9a347
00e9a33a  4883c170                ADD RCX,0x70
00e9a33e  48ffc3                  INC RBX
00e9a341  4c89e6                  MOV RSI,R12
00e9a344  4c89df                  MOV RDI,R11
00e9a347  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e9a34c  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e9a354  4839d3                  CMP RBX,RDX
00e9a357  0f8d2a020000            JGE 0x00e9a587
00e9a35d  4989fb                  MOV R11,RDI
00e9a360  488dbc2410020000        LEA RDI,[RSP + 0x210]
00e9a368  4989f4                  MOV R12,RSI
00e9a36b  4889ce                  MOV RSI,RCX
00e9a36e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9a377  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9a380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9a385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9a38a  e84fa35dff              CALL 0x004746de
00e9a38f  488b6d00                MOV RBP,qword ptr [RBP]
00e9a393  4c8bac2418020000        MOV R13,qword ptr [RSP + 0x218]
00e9a39b  4c8bbc2410020000        MOV R15,qword ptr [RSP + 0x210]
00e9a3a3  4983fd06                CMP R13,0x6
00e9a3a7  7521                    JNZ 0x00e9a3ca
00e9a3a9  41813f73797374          CMP dword ptr [R15],0x74737973
00e9a3b0  7518                    JNZ 0x00e9a3ca
00e9a3b2  6641817f04656d          CMP word ptr [R15 + 0x4],0x6d65
00e9a3b9  750f                    JNZ 0x00e9a3ca
00e9a3bb  49bd617373697374616e    MOV R13,0x6e61747369737361
00e9a3c5  e970ffffff              JMP 0x00e9a33a
00e9a3ca  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e9a3d2  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e9a3da  4c89842490000000        MOV qword ptr [RSP + 0x90],R8
00e9a3e2  4c89942488000000        MOV qword ptr [RSP + 0x88],R10
00e9a3ea  4c898c2400010000        MOV qword ptr [RSP + 0x100],R9
00e9a3f2  4983fd04                CMP R13,0x4
00e9a3f6  0f85a9000000            JNZ 0x00e9a4a5
00e9a3fc  41813f75736572          CMP dword ptr [R15],0x72657375
00e9a403  0f859c000000            JNZ 0x00e9a4a5
00e9a409  4c8b9c2420020000        MOV R11,qword ptr [RSP + 0x220]
00e9a411  4d85db                  TEST R11,R11
00e9a414  747a                    JZ 0x00e9a490
00e9a416  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e9a41a  4c8bac2428020000        MOV R13,qword ptr [RSP + 0x228]
00e9a422  4181fcb8cd7807          CMP R12D,0x778cdb8
00e9a429  7443                    JZ 0x00e9a46e
00e9a42b  4181fc76de990d          CMP R12D,0xd99de76
00e9a432  7531                    JNZ 0x00e9a465
00e9a434  4c8d25a5fb0800          LEA R12,[0xf29fe0]
00e9a43b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9a440  4d39e3                  CMP R11,R12
00e9a443  7552                    JNZ 0x00e9a497
00e9a445  4d8b5d00                MOV R11,qword ptr [R13]
00e9a449  4d8b6d08                MOV R13,qword ptr [R13 + 0x8]
00e9a44d  4c89ac24a8000000        MOV qword ptr [RSP + 0xa8],R13
00e9a455  31f6                    XOR ESI,ESI
00e9a457  31ff                    XOR EDI,EDI
00e9a459  4531ff                  XOR R15D,R15D
00e9a45c  0f1f4000                NOP dword ptr [RAX]
00e9a460  e93b110000              JMP 0x00e9b5a0
00e9a465  4c8d2574fb0800          LEA R12,[0xf29fe0]
00e9a46c  eb29                    JMP 0x00e9a497
00e9a46e  4c8d254b000a00          LEA R12,[0xf3a4c0]
00e9a475  4d39e3                  CMP R11,R12
00e9a478  750d                    JNZ 0x00e9a487
00e9a47a  4d8b5d08                MOV R11,qword ptr [R13 + 0x8]
00e9a47e  4d8b6d00                MOV R13,qword ptr [R13]
00e9a482  e99e100000              JMP 0x00e9b525
00e9a487  4c8d2552fb0800          LEA R12,[0xf29fe0]
00e9a48e  eb07                    JMP 0x00e9a497
00e9a490  4c8d2549fb0800          LEA R12,[0xf29fe0]
00e9a497  4531db                  XOR R11D,R11D
00e9a49a  4531ed                  XOR R13D,R13D
00e9a49d  0f1f00                  NOP dword ptr [RAX]
00e9a4a0  e980100000              JMP 0x00e9b525
00e9a4a5  4983fd09                CMP R13,0x9
00e9a4a9  0f85c9000000            JNZ 0x00e9a578
00e9a4af  49bd617373697374616e    MOV R13,0x6e61747369737361
00e9a4b9  0f1f8000000000          NOP dword ptr [RAX]
00e9a4c0  4d392f                  CMP qword ptr [R15],R13
00e9a4c3  0f8571feffff            JNZ 0x00e9a33a
00e9a4c9  41807f0874              CMP byte ptr [R15 + 0x8],0x74
00e9a4ce  0f8566feffff            JNZ 0x00e9a33a
00e9a4d4  4c8bbc2420020000        MOV R15,qword ptr [RSP + 0x220]
00e9a4dc  0f1f4000                NOP dword ptr [RAX]
00e9a4e0  4d85ff                  TEST R15,R15
00e9a4e3  0f847e000000            JZ 0x00e9a567
00e9a4e9  418b7710                MOV ESI,dword ptr [R15 + 0x10]
00e9a4ed  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e9a4f5  81feb8cd7807            CMP ESI,0x778cdb8
00e9a4fb  7449                    JZ 0x00e9a546
00e9a4fd  0f1f00                  NOP dword ptr [RAX]
00e9a500  81fe76de990d            CMP ESI,0xd99de76
00e9a506  7535                    JNZ 0x00e9a53d
00e9a508  4c8d2dd1fa0800          LEA R13,[0xf29fe0]
00e9a50f  4d39ef                  CMP R15,R13
00e9a512  755a                    JNZ 0x00e9a56e
00e9a514  4c8b3f                  MOV R15,qword ptr [RDI]
00e9a517  488b7708                MOV RSI,qword ptr [RDI + 0x8]
00e9a51b  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00e9a523  31ff                    XOR EDI,EDI
00e9a525  31ff                    XOR EDI,EDI
00e9a527  48897c2470              MOV qword ptr [RSP + 0x70],RDI
00e9a52c  31ff                    XOR EDI,EDI
00e9a52e  4889bc24e8000000        MOV qword ptr [RSP + 0xe8],RDI
00e9a536  31ff                    XOR EDI,EDI
00e9a538  e9830d0000              JMP 0x00e9b2c0
00e9a53d  4c8d2d9cfa0800          LEA R13,[0xf29fe0]
00e9a544  eb28                    JMP 0x00e9a56e
00e9a546  4c8d2d73ff0900          LEA R13,[0xf3a4c0]
00e9a54d  4d39ef                  CMP R15,R13
00e9a550  750c                    JNZ 0x00e9a55e
00e9a552  4c8b7f08                MOV R15,qword ptr [RDI + 0x8]
00e9a556  488b37                  MOV RSI,qword ptr [RDI]
00e9a559  e95d0c0000              JMP 0x00e9b1bb
00e9a55e  4c8d2d7bfa0800          LEA R13,[0xf29fe0]
00e9a565  eb07                    JMP 0x00e9a56e
00e9a567  4c8d2d72fa0800          LEA R13,[0xf29fe0]
00e9a56e  4531ff                  XOR R15D,R15D
00e9a571  31f6                    XOR ESI,ESI
00e9a573  e9430c0000              JMP 0x00e9b1bb
00e9a578  49bd617373697374616e    MOV R13,0x6e61747369737361
00e9a582  e9b3fdffff              JMP 0x00e9a33a
00e9a587  4885f6                  TEST RSI,RSI
00e9a58a  746a                    JZ 0x00e9a5f6
00e9a58c  498d5a01                LEA RBX,[R10 + 0x1]
00e9a590  4939d8                  CMP R8,RBX
00e9a593  7332                    JNC 0x00e9a5c7
00e9a595  4c89c8                  MOV RAX,R9
00e9a598  4c89c1                  MOV RCX,R8
00e9a59b  bf01000000              MOV EDI,0x1
00e9a5a0  488d3519ff0900          LEA RSI,[0xf3a4c0]
00e9a5a7  e834b15bff              CALL 0x004556e0
00e9a5ac  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e9a5b1  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e9a5b9  4989c1                  MOV R9,RAX
00e9a5bc  4989c8                  MOV R8,RCX
00e9a5bf  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9a5c7  488d53ff                LEA RDX,[RBX + -0x1]
00e9a5cb  48c1e204                SHL RDX,0x4
00e9a5cf  4989741108              MOV qword ptr [R9 + RDX*0x1 + 0x8],RSI
00e9a5d4  833d05f03f0100          CMP dword ptr [0x022995e0],0x0
00e9a5db  7413                    JZ 0x00e9a5f0
00e9a5dd  0f1f00                  NOP dword ptr [RAX]
00e9a5e0  e8db965dff              CALL 0x00473cc0
00e9a5e5  49893b                  MOV qword ptr [R11],RDI
00e9a5e8  4d8b1411                MOV R10,qword ptr [R9 + RDX*0x1]
00e9a5ec  4d895308                MOV qword ptr [R11 + 0x8],R10
00e9a5f0  49893c11                MOV qword ptr [R9 + RDX*0x1],RDI
00e9a5f4  eb03                    JMP 0x00e9a5f9
00e9a5f6  4c89d3                  MOV RBX,R10
00e9a5f9  4c89842490000000        MOV qword ptr [RSP + 0x90],R8
00e9a601  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e9a609  4c898c2400010000        MOV qword ptr [RSP + 0x100],R9
00e9a611  4c89c8                  MOV RAX,R9
00e9a614  4c89c1                  MOV RCX,R8
00e9a617  488d3dda32c500          LEA RDI,[0x1aed8f8]
00e9a61e  be01000000              MOV ESI,0x1
00e9a623  e8187967ff              CALL 0x00511f40
00e9a628  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9a630  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e9a638  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00e9a640  eb6e                    JMP 0x00e9a6b0
00e9a642  48ffc9                  DEC RCX
00e9a645  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e9a64d  498d58ff                LEA RBX,[R8 + -0x1]
00e9a651  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e9a659  4989c8                  MOV R8,RCX
00e9a65c  49f7d8                  NEG R8
00e9a65f  49c1f83f                SAR R8,0x3f
00e9a663  4183e010                AND R8D,0x10
00e9a667  4a8d0402                LEA RAX,[RDX + R8*0x1]
00e9a66b  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e9a673  488d3d7e32c500          LEA RDI,[0x1aed8f8]
00e9a67a  be01000000              MOV ESI,0x1
00e9a67f  90                      NOP
00e9a680  e8bb7867ff              CALL 0x00511f40
00e9a685  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e9a68d  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00e9a695  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e9a69d  4d89c8                  MOV R8,R9
00e9a6a0  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e9a6a8  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9a6b0  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e9a6b8  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e9a6c0  4c89842488000000        MOV qword ptr [RSP + 0x88],R8
00e9a6c8  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e9a6d0  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e9a6d8  4983f801                CMP R8,0x1
00e9a6dc  7f04                    JG 0x00e9a6e2
00e9a6de  31f6                    XOR ESI,ESI
00e9a6e0  eb38                    JMP 0x00e9a71a
00e9a6e2  e839e85cff              CALL 0x00468f20
00e9a6e7  483d581b0000            CMP RAX,0x1b58
00e9a6ed  0f9fc1                  SETG CL
00e9a6f0  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e9a6f8  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e9a700  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e9a708  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00e9a710  89ce                    MOV ESI,ECX
00e9a712  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9a71a  4084f6                  TEST SIL,SIL
00e9a71d  7410                    JZ 0x00e9a72f
00e9a71f  90                      NOP
00e9a720  4983f801                CMP R8,0x1
00e9a724  0f8318ffffff            JNC 0x00e9a642
00e9a72a  e9800a0000              JMP 0x00e9b1af
00e9a72f  4889d0                  MOV RAX,RDX
00e9a732  4c89c3                  MOV RBX,R8
00e9a735  488d3dbc31c500          LEA RDI,[0x1aed8f8]
00e9a73c  be01000000              MOV ESI,0x1
00e9a741  e8fa7767ff              CALL 0x00511f40
00e9a746  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e9a74f  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e9a758  488d154e782600          LEA RDX,[0x1101fad]
00e9a75f  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e9a767  48c784246001000013000000  MOV qword ptr [RSP + 0x160],0x13
00e9a773  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e9a77b  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00e9a783  488d0596c91400          LEA RAX,[0xfe7120]
00e9a78a  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e9a792  e8295357ff              CALL 0x0040fac0
00e9a797  4889c3                  MOV RBX,RAX
00e9a79a  488d057fc91400          LEA RAX,[0xfe7120]
00e9a7a1  e8ba7468ff              CALL 0x00521c60
00e9a7a6  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e9a7ae  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e9a7b3  488d05a6790b00          LEA RAX,[0xf52160]
00e9a7ba  e8c17b57ff              CALL 0x00412380
00e9a7bf  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9a7c7  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e9a7cf  488d157dfd2400          LEA RDX,[0x10ea553]
00e9a7d6  488910                  MOV qword ptr [RAX],RDX
00e9a7d9  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e9a7e1  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e9a7e6  31c0                    XOR EAX,EAX
00e9a7e8  e813f05bff              CALL 0x00459800
00e9a7ed  e82e5557ff              CALL 0x0040fd20
00e9a7f2  488d15c7fc0900          LEA RDX,[0xf3a4c0]
00e9a7f9  4c8b842438010000        MOV R8,qword ptr [RSP + 0x138]
00e9a801  49895010                MOV qword ptr [R8 + 0x10],RDX
00e9a805  833dd4ed3f0100          CMP dword ptr [0x022995e0],0x0
00e9a80c  7410                    JZ 0x00e9a81e
00e9a80e  e8ad945dff              CALL 0x00473cc0
00e9a813  498903                  MOV qword ptr [R11],RAX
00e9a816  498b7018                MOV RSI,qword ptr [R8 + 0x18]
00e9a81a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9a81e  49894018                MOV qword ptr [R8 + 0x18],RAX
00e9a822  4c89c0                  MOV RAX,R8
00e9a825  bb01000000              MOV EBX,0x1
00e9a82a  4889d9                  MOV RCX,RBX
00e9a82d  e88e5557ff              CALL 0x0040fdc0
00e9a832  4889c3                  MOV RBX,RAX
00e9a835  488d0564de0800          LEA RAX,[0xf286a0]
00e9a83c  0f1f4000                NOP dword ptr [RAX]
00e9a840  e81b7468ff              CALL 0x00521c60
00e9a845  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e9a84e  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00e9a857  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e9a860  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e9a869  488d15290a2700          LEA RDX,[0x110b299]
00e9a870  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e9a878  48c78424800100001a000000  MOV qword ptr [RSP + 0x180],0x1a
00e9a884  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e9a88c  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00e9a894  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e9a89c  48c78424a801000000020000  MOV qword ptr [RSP + 0x1a8],0x200
00e9a8a8  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e9a8b0  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e9a8b8  e803cce7ff              CALL 0x00d174c0
00e9a8bd  0f1f00                  NOP dword ptr [RAX]
00e9a8c0  84c0                    TEST AL,AL
00e9a8c2  7534                    JNZ 0x00e9a8f8
00e9a8c4  488b9424f0030000        MOV RDX,qword ptr [RSP + 0x3f0]
00e9a8cc  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e9a8d3  488b8424f8030000        MOV RAX,qword ptr [RSP + 0x3f8]
00e9a8db  488d1d9eb32600          LEA RBX,[0x1105c80]
00e9a8e2  b916000000              MOV ECX,0x16
00e9a8e7  488d3dd2fb0900          LEA RDI,[0xf3a4c0]
00e9a8ee  488d357b72c500          LEA RSI,[0x1af1b70]
00e9a8f5  41ffd0                  CALL R8
00e9a8f8  488d05a13c1a00          LEA RAX,[0x103e5a0]
00e9a8ff  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e9a907  e8b45157ff              CALL 0x0040fac0
00e9a90c  4889c3                  MOV RBX,RAX
00e9a90f  488d058a3c1a00          LEA RAX,[0x103e5a0]
00e9a916  e8457368ff              CALL 0x00521c60
00e9a91b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9a920  4885ff                  TEST RDI,RDI
00e9a923  0f84c2000000            JZ 0x00e9a9eb
00e9a929  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e9a92d  4889f0                  MOV RAX,RSI
00e9a930  ffd1                    CALL RCX
00e9a932  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e9a93a  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e9a942  488d05d7190b00          LEA RAX,[0xf4c320]
00e9a949  e8327a57ff              CALL 0x00412380
00e9a94e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e9a956  488d0d63fb0900          LEA RCX,[0xf3a4c0]
00e9a95d  488908                  MOV qword ptr [RAX],RCX
00e9a960  488d151972c500          LEA RDX,[0x1af1b80]
00e9a967  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9a96b  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e9a973  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e9a97b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9a980  e89b5357ff              CALL 0x0040fd20
00e9a985  488d0d34fb0900          LEA RCX,[0xf3a4c0]
00e9a98c  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e9a994  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9a998  833d41ec3f0100          CMP dword ptr [0x022995e0],0x0
00e9a99f  90                      NOP
00e9a9a0  7410                    JZ 0x00e9a9b2
00e9a9a2  e819935dff              CALL 0x00473cc0
00e9a9a7  498903                  MOV qword ptr [R11],RAX
00e9a9aa  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9a9ae  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9a9b2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9a9b6  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e9a9be  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e9a9c6  4889d1                  MOV RCX,RDX
00e9a9c9  bf02000000              MOV EDI,0x2
00e9a9ce  4889fe                  MOV RSI,RDI
00e9a9d1  e8ca14e8ff              CALL 0x00d1bea0
00e9a9d6  488d0587ef2400          LEA RAX,[0x10e9964]
00e9a9dd  bb03000000              MOV EBX,0x3
00e9a9e2  4881c480020000          ADD RSP,0x280
00e9a9e9  5d                      POP RBP
00e9a9ea  c3                      RET
00e9a9eb  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00e9a9f3  4c8b9298000000          MOV R10,qword ptr [RDX + 0x98]
00e9a9fa  4c8b9aa0000000          MOV R11,qword ptr [RDX + 0xa0]
00e9aa01  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e9aa05  4889c7                  MOV RDI,RAX
00e9aa08  4889de                  MOV RSI,RBX
00e9aa0b  4989c8                  MOV R8,RCX
00e9aa0e  4531c9                  XOR R9D,R9D
00e9aa11  4c89d8                  MOV RAX,R11
00e9aa14  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00e9aa1c  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00e9aa24  41ffd2                  CALL R10
00e9aa27  4885ff                  TEST RDI,RDI
00e9aa2a  0f8531020000            JNZ 0x00e9ac61
00e9aa30  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e9aa38  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e9aa3d  488d3ddcab0700          LEA RDI,[0xf15620]
00e9aa44  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e9aa4c  e8af0968ff              CALL 0x0051b400
00e9aa51  4885c0                  TEST RAX,RAX
00e9aa54  0f8560010000            JNZ 0x00e9abba
00e9aa5a  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e9aa62  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e9aa67  0f84a3000000            JZ 0x00e9ab10
00e9aa6d  488d056cb71100          LEA RAX,[0xfb61e0]
00e9aa74  e8077957ff              CALL 0x00412380
00e9aa79  48c70000000000          MOV qword ptr [RAX],0x0
00e9aa80  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e9aa88  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e9aa8d  0f8612070000            JBE 0x00e9b1a5
00e9aa93  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e9aa9b  488b11                  MOV RDX,qword ptr [RCX]
00e9aa9e  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e9aaa2  4d85c0                  TEST R8,R8
00e9aaa5  7460                    JZ 0x00e9ab07
00e9aaa7  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e9aaab  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e9aaaf  4181f9b8cd7807          CMP R9D,0x778cdb8
00e9aab6  7437                    JZ 0x00e9aaef
00e9aab8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e9aac0  4181f976de990d          CMP R9D,0xd99de76
00e9aac7  753e                    JNZ 0x00e9ab07
00e9aac9  4c8d0d10f50800          LEA R9,[0xf29fe0]
00e9aad0  4d39c8                  CMP R8,R9
00e9aad3  7532                    JNZ 0x00e9ab07
00e9aad5  4c8b02                  MOV R8,qword ptr [RDX]
00e9aad8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9aadc  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e9aae4  31c9                    XOR ECX,ECX
00e9aae6  31db                    XOR EBX,EBX
00e9aae8  31f6                    XOR ESI,ESI
00e9aaea  e9b2040000              JMP 0x00e9afa1
00e9aaef  488d35caf90900          LEA RSI,[0xf3a4c0]
00e9aaf6  4939f0                  CMP R8,RSI
00e9aaf9  750c                    JNZ 0x00e9ab07
00e9aafb  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e9aaff  488b12                  MOV RDX,qword ptr [RDX]
00e9ab02  e96f010000              JMP 0x00e9ac76
00e9ab07  31ff                    XOR EDI,EDI
00e9ab09  31d2                    XOR EDX,EDX
00e9ab0b  e966010000              JMP 0x00e9ac76
00e9ab10  488d0509180b00          LEA RAX,[0xf4c320]
00e9ab17  e8647857ff              CALL 0x00412380
00e9ab1c  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e9ab24  488d0d95f90900          LEA RCX,[0xf3a4c0]
00e9ab2b  488908                  MOV qword ptr [RAX],RCX
00e9ab2e  488d158b70c500          LEA RDX,[0x1af1bc0]
00e9ab35  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9ab39  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9ab41  31c0                    XOR EAX,EAX
00e9ab43  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e9ab48  e8b3ec5bff              CALL 0x00459800
00e9ab4d  e8ce5157ff              CALL 0x0040fd20
00e9ab52  488d0d67f90900          LEA RCX,[0xf3a4c0]
00e9ab59  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9ab61  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9ab65  833d74ea3f0100          CMP dword ptr [0x022995e0],0x0
00e9ab6c  7410                    JZ 0x00e9ab7e
00e9ab6e  e84d915dff              CALL 0x00473cc0
00e9ab73  498903                  MOV qword ptr [R11],RAX
00e9ab76  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9ab7a  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9ab7e  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9ab82  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e9ab8a  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e9ab92  4889d1                  MOV RCX,RDX
00e9ab95  bf02000000              MOV EDI,0x2
00e9ab9a  4889fe                  MOV RSI,RDI
00e9ab9d  0f1f00                  NOP dword ptr [RAX]
00e9aba0  e8fb12e8ff              CALL 0x00d1bea0
00e9aba5  488d05b8ed2400          LEA RAX,[0x10e9964]
00e9abac  bb03000000              MOV EBX,0x3
00e9abb1  4881c480020000          ADD RSP,0x280
00e9abb8  5d                      POP RBP
00e9abb9  c3                      RET
00e9abba  488d055f170b00          LEA RAX,[0xf4c320]
00e9abc1  e8ba7757ff              CALL 0x00412380
00e9abc6  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e9abce  488d0debf80900          LEA RCX,[0xf3a4c0]
00e9abd5  488908                  MOV qword ptr [RAX],RCX
00e9abd8  488d15b16fc500          LEA RDX,[0x1af1b90]
00e9abdf  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9abe3  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9abeb  31c0                    XOR EAX,EAX
00e9abed  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e9abf2  e809ec5bff              CALL 0x00459800
00e9abf7  e8245157ff              CALL 0x0040fd20
00e9abfc  488d0dbdf80900          LEA RCX,[0xf3a4c0]
00e9ac03  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e9ac0b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9ac0f  833dcae93f0100          CMP dword ptr [0x022995e0],0x0
00e9ac16  7410                    JZ 0x00e9ac28
00e9ac18  e8a3905dff              CALL 0x00473cc0
00e9ac1d  498903                  MOV qword ptr [R11],RAX
00e9ac20  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9ac24  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9ac28  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9ac2c  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e9ac34  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e9ac3c  4889d1                  MOV RCX,RDX
00e9ac3f  bf02000000              MOV EDI,0x2
00e9ac44  4889fe                  MOV RSI,RDI
00e9ac47  e85412e8ff              CALL 0x00d1bea0
00e9ac4c  488d0511ed2400          LEA RAX,[0x10e9964]
00e9ac53  bb03000000              MOV EBX,0x3
00e9ac58  4881c480020000          ADD RSP,0x280
00e9ac5f  5d                      POP RBP
00e9ac60  c3                      RET
00e9ac61  488d05fcec2400          LEA RAX,[0x10e9964]
00e9ac68  bb03000000              MOV EBX,0x3
00e9ac6d  4881c480020000          ADD RSP,0x280
00e9ac74  5d                      POP RBP
00e9ac75  c3                      RET
00e9ac76  31c0                    XOR EAX,EAX
00e9ac78  4889d3                  MOV RBX,RDX
00e9ac7b  4889f9                  MOV RCX,RDI
00e9ac7e  6690                    NOP
00e9ac80  e83bed5bff              CALL 0x004599c0
00e9ac85  488d3d54db0800          LEA RDI,[0xf287e0]
00e9ac8c  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e9ac94  e8670768ff              CALL 0x0051b400
00e9ac99  0f1f8000000000          NOP dword ptr [RAX]
00e9aca0  4885c0                  TEST RAX,RAX
00e9aca3  0f8548020000            JNZ 0x00e9aef1
00e9aca9  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9acb1  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9acb5  4885f6                  TEST RSI,RSI
00e9acb8  0f84bb010000            JZ 0x00e9ae79
00e9acbe  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00e9acc6  488b12                  MOV RDX,qword ptr [RDX]
00e9acc9  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e9acd1  488d0416                LEA RAX,[RSI + RDX*0x1]
00e9acd5  488d40ff                LEA RAX,[RAX + -0x1]
00e9acd9  488d1db030c500          LEA RBX,[0x1aedd90]
00e9ace0  b901000000              MOV ECX,0x1
00e9ace5  e896ca56ff              CALL 0x00407780
00e9acea  84c0                    TEST AL,AL
00e9acec  740d                    JZ 0x00e9acfb
00e9acee  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00e9acf6  48ffce                  DEC RSI
00e9acf9  eb08                    JMP 0x00e9ad03
00e9acfb  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00e9ad03  4889742448              MOV qword ptr [RSP + 0x48],RSI
00e9ad08  90                      NOP
00e9ad09  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e9ad11  4889f3                  MOV RBX,RSI
00e9ad14  488d0d64f82400          LEA RCX,[0x10ea57f]
00e9ad1b  bf04000000              MOV EDI,0x4
00e9ad20  31f6                    XOR ESI,ESI
00e9ad22  49c7c0ffffffff          MOV R8,-0x1
00e9ad29  e8126a67ff              CALL 0x00511740
00e9ad2e  4883fb02                CMP RBX,0x2
00e9ad32  0f8541010000            JNZ 0x00e9ae79
00e9ad38  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00e9ad3c  488b5818                MOV RBX,qword ptr [RAX + 0x18]
00e9ad40  4889d0                  MOV RAX,RDX
00e9ad43  b940000000              MOV ECX,0x40
00e9ad48  e8b3c85eff              CALL 0x00487600
00e9ad4d  4885c0                  TEST RAX,RAX
00e9ad50  0f8523010000            JNZ 0x00e9ae79
00e9ad56  f20f11442440            MOVSD qword ptr [RSP + 0x40],XMM0
00e9ad5c  488d057d5e1c00          LEA RAX,[0x1060be0]
00e9ad63  e8187657ff              CALL 0x00412380
00e9ad68  488d0dd10a0000          LEA RCX,[0xe9b840]
00e9ad6f  488908                  MOV qword ptr [RAX],RCX
00e9ad72  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e9ad7a  48894810                MOV qword ptr [RAX + 0x10],RCX
00e9ad7e  833d5be83f0100          CMP dword ptr [0x022995e0],0x0
00e9ad85  750a                    JNZ 0x00e9ad91
00e9ad87  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e9ad8f  eb10                    JMP 0x00e9ada1
00e9ad91  e80a8f5dff              CALL 0x00473ca0
00e9ad96  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e9ad9e  49890b                  MOV qword ptr [R11],RCX
00e9ada1  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9ada5  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e9adaa  48894820                MOV qword ptr [RAX + 0x20],RCX
00e9adae  833d2be83f0100          CMP dword ptr [0x022995e0],0x0
00e9adb5  750b                    JNZ 0x00e9adc2
00e9adb7  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e9adbf  90                      NOP
00e9adc0  eb10                    JMP 0x00e9add2
00e9adc2  e8d98e5dff              CALL 0x00473ca0
00e9adc7  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e9adcf  49890b                  MOV qword ptr [R11],RCX
00e9add2  48894818                MOV qword ptr [RAX + 0x18],RCX
00e9add6  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e9adde  48894830                MOV qword ptr [RAX + 0x30],RCX
00e9ade2  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9adea  48894838                MOV qword ptr [RAX + 0x38],RCX
00e9adee  833debe73f0100          CMP dword ptr [0x022995e0],0x0
00e9adf5  7512                    JNZ 0x00e9ae09
00e9adf7  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e9adff  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00e9ae07  eb1c                    JMP 0x00e9ae25
00e9ae09  e8b28e5dff              CALL 0x00473cc0
00e9ae0e  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e9ae16  49890b                  MOV qword ptr [R11],RCX
00e9ae19  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00e9ae21  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9ae25  48894828                MOV qword ptr [RAX + 0x28],RCX
00e9ae29  48895040                MOV qword ptr [RAX + 0x40],RDX
00e9ae2d  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00e9ae35  48894848                MOV qword ptr [RAX + 0x48],RCX
00e9ae39  833da0e73f0100          CMP dword ptr [0x022995e0],0x0
00e9ae40  750a                    JNZ 0x00e9ae4c
00e9ae42  488b9424f8030000        MOV RDX,qword ptr [RSP + 0x3f8]
00e9ae4a  eb10                    JMP 0x00e9ae5c
00e9ae4c  e84f8e5dff              CALL 0x00473ca0
00e9ae51  488b9424f8030000        MOV RDX,qword ptr [RSP + 0x3f8]
00e9ae59  498913                  MOV qword ptr [R11],RDX
00e9ae5c  48895050                MOV qword ptr [RAX + 0x50],RDX
00e9ae60  e8dbd65aff              CALL 0x00448540
00e9ae65  f20f10442440            MOVSD XMM0,qword ptr [RSP + 0x40]
00e9ae6b  f20f100d9560c500        MOVSD XMM1,qword ptr [0x01af0f08]
00e9ae73  660f2ec1                UCOMISD XMM0,XMM1
00e9ae77  7315                    JNC 0x00e9ae8e
00e9ae79  488d05e4ea2400          LEA RAX,[0x10e9964]
00e9ae80  bb03000000              MOV EBX,0x3
00e9ae85  4881c480020000          ADD RSP,0x280
00e9ae8c  5d                      POP RBP
00e9ae8d  c3                      RET
00e9ae8e  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e9ae96  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e9ae9e  6690                    NOP
00e9aea0  e81bc6e7ff              CALL 0x00d174c0
00e9aea5  84c0                    TEST AL,AL
00e9aea7  7533                    JNZ 0x00e9aedc
00e9aea9  488b9424f0030000        MOV RDX,qword ptr [RSP + 0x3f0]
00e9aeb1  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00e9aeb8  488b8424f8030000        MOV RAX,qword ptr [RSP + 0x3f8]
00e9aec0  488d1db9ad2600          LEA RBX,[0x1105c80]
00e9aec7  b916000000              MOV ECX,0x16
00e9aecc  488d3dedf50900          LEA RDI,[0xf3a4c0]
00e9aed3  488d35d66cc500          LEA RSI,[0x1af1bb0]
00e9aeda  ffd2                    CALL RDX
00e9aedc  488d0559762500          LEA RAX,[0x10f253c]
00e9aee3  bb06000000              MOV EBX,0x6
00e9aee8  4881c480020000          ADD RSP,0x280
00e9aeef  5d                      POP RBP
00e9aef0  c3                      RET
00e9aef1  488d0528140b00          LEA RAX,[0xf4c320]
00e9aef8  e8837457ff              CALL 0x00412380
00e9aefd  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e9af05  488d0db4f50900          LEA RCX,[0xf3a4c0]
00e9af0c  488908                  MOV qword ptr [RAX],RCX
00e9af0f  488d158a6cc500          LEA RDX,[0x1af1ba0]
00e9af16  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9af1a  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9af22  31c0                    XOR EAX,EAX
00e9af24  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e9af29  e8d2e85bff              CALL 0x00459800
00e9af2e  e8ed4d57ff              CALL 0x0040fd20
00e9af33  488d0d86f50900          LEA RCX,[0xf3a4c0]
00e9af3a  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e9af42  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9af46  833d93e63f0100          CMP dword ptr [0x022995e0],0x0
00e9af4d  7410                    JZ 0x00e9af5f
00e9af4f  e86c8d5dff              CALL 0x00473cc0
00e9af54  498903                  MOV qword ptr [R11],RAX
00e9af57  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9af5b  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9af5f  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9af63  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e9af6b  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e9af73  4889d1                  MOV RCX,RDX
00e9af76  bf02000000              MOV EDI,0x2
00e9af7b  4889fe                  MOV RSI,RDI
00e9af7e  6690                    NOP
00e9af80  e81b0fe8ff              CALL 0x00d1bea0
00e9af85  488d05d8e92400          LEA RAX,[0x10e9964]
00e9af8c  bb03000000              MOV EBX,0x3
00e9af91  4881c480020000          ADD RSP,0x280
00e9af98  5d                      POP RBP
00e9af99  c3                      RET
00e9af9a  4983c010                ADD R8,0x10
00e9af9e  48ffc1                  INC RCX
00e9afa1  4839d1                  CMP RCX,RDX
00e9afa4  0f8d27010000            JGE 0x00e9b0d1
00e9afaa  4d8b08                  MOV R9,qword ptr [R8]
00e9afad  4d85c9                  TEST R9,R9
00e9afb0  0f840f010000            JZ 0x00e9b0c5
00e9afb6  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e9afbe  4c89842440010000        MOV qword ptr [RSP + 0x140],R8
00e9afc6  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e9afca  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e9afce  4181fab8cd7807          CMP R10D,0x778cdb8
00e9afd5  7569                    JNZ 0x00e9b040
00e9afd7  4c8d15e2f40900          LEA R10,[0xf3a4c0]
00e9afde  6690                    NOP
00e9afe0  4d39d1                  CMP R9,R10
00e9afe3  7546                    JNZ 0x00e9b02b
00e9afe5  498b3b                  MOV RDI,qword ptr [R11]
00e9afe8  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e9afec  31c0                    XOR EAX,EAX
00e9afee  4889d9                  MOV RCX,RBX
00e9aff1  4889f3                  MOV RBX,RSI
00e9aff4  4889d6                  MOV RSI,RDX
00e9aff7  e884e45bff              CALL 0x00459480
00e9affc  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9b004  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b00c  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00e9b014  4c8d15e5170f00          LEA R10,[0xf8c800]
00e9b01b  4889c6                  MOV RSI,RAX
00e9b01e  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9b026  e96fffffff              JMP 0x00e9af9a
00e9b02b  4c8d15ce170f00          LEA R10,[0xf8c800]
00e9b032  e963ffffff              JMP 0x00e9af9a
00e9b040  4181faa495a138          CMP R10D,0x38a195a4
00e9b047  756c                    JNZ 0x00e9b0b5
00e9b049  4c8d15b0170f00          LEA R10,[0xf8c800]
00e9b050  4d39d1                  CMP R9,R10
00e9b053  0f8541ffffff            JNZ 0x00e9af9a
00e9b059  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e9b05e  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00e9b066  488dbc24b0010000        LEA RDI,[RSP + 0x1b0]
00e9b06e  488d7fe0                LEA RDI,[RDI + -0x20]
00e9b072  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9b07b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9b080  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9b085  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9b08a  e8fc925dff              CALL 0x0047438b
00e9b08f  488b6d00                MOV RBP,qword ptr [RBP]
00e9b093  4c89d0                  MOV RAX,R10
00e9b096  4c89db                  MOV RBX,R11
00e9b099  488d8c24b0010000        LEA RCX,[RSP + 0x1b0]
00e9b0a1  e81a9157ff              CALL 0x004141c0
00e9b0a6  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e9b0ab  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e9b0b3  eb54                    JMP 0x00e9b109
00e9b0b5  4c8d1544170f00          LEA R10,[0xf8c800]
00e9b0bc  0f1f4000                NOP dword ptr [RAX]
00e9b0c0  e9d5feffff              JMP 0x00e9af9a
00e9b0c5  4c8d1534170f00          LEA R10,[0xf8c800]
00e9b0cc  e9c9feffff              JMP 0x00e9af9a
00e9b0d1  4889df                  MOV RDI,RBX
00e9b0d4  4889f2                  MOV RDX,RSI
00e9b0d7  e99afbffff              JMP 0x00e9ac76
00e9b0dc  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e9b0e4  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e9b0ec  488d8424b0010000        LEA RAX,[RSP + 0x1b0]
00e9b0f4  e8679357ff              CALL 0x00414460
00e9b0f9  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e9b101  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e9b109  4883bc24b001000000      CMP qword ptr [RSP + 0x1b0],0x0
00e9b112  745e                    JZ 0x00e9b172
00e9b114  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e9b11c  4c8b02                  MOV R8,qword ptr [RDX]
00e9b11f  90                      NOP
00e9b120  4d85c0                  TEST R8,R8
00e9b123  7442                    JZ 0x00e9b167
00e9b125  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9b12d  7526                    JNZ 0x00e9b155
00e9b12f  4c8d0d8af30900          LEA R9,[0xf3a4c0]
00e9b136  4d39c8                  CMP R8,R9
00e9b139  7521                    JNZ 0x00e9b15c
00e9b13b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9b13f  488b3a                  MOV RDI,qword ptr [RDX]
00e9b142  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9b146  4889cb                  MOV RBX,RCX
00e9b149  4889c1                  MOV RCX,RAX
00e9b14c  31c0                    XOR EAX,EAX
00e9b14e  e82de35bff              CALL 0x00459480
00e9b153  eb87                    JMP 0x00e9b0dc
00e9b155  4c8d0d64f30900          LEA R9,[0xf3a4c0]
00e9b15c  4889c3                  MOV RBX,RAX
00e9b15f  4889c8                  MOV RAX,RCX
00e9b162  e975ffffff              JMP 0x00e9b0dc
00e9b167  4889c3                  MOV RBX,RAX
00e9b16a  4889c8                  MOV RAX,RCX
00e9b16d  e96affffff              JMP 0x00e9b0dc
00e9b172  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b17a  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00e9b182  4c8d1577160f00          LEA R10,[0xf8c800]
00e9b189  4889c3                  MOV RBX,RAX
00e9b18c  4889ce                  MOV RSI,RCX
00e9b18f  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9b197  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9b19f  90                      NOP
00e9b1a0  e9f5fdffff              JMP 0x00e9af9a
00e9b1a5  31c0                    XOR EAX,EAX
00e9b1a7  4889c1                  MOV RCX,RAX
00e9b1aa  e8b18e5dff              CALL 0x00474060
00e9b1af  b801000000              MOV EAX,0x1
00e9b1b4  31c9                    XOR ECX,ECX
00e9b1b6  e8658f5dff              CALL 0x00474120
00e9b1bb  31c0                    XOR EAX,EAX
00e9b1bd  4c89db                  MOV RBX,R11
00e9b1c0  4c89e1                  MOV RCX,R12
00e9b1c3  488d3deda42500          LEA RDI,[0x10f56b7]
00e9b1ca  4989f0                  MOV R8,RSI
00e9b1cd  4d89f9                  MOV R9,R15
00e9b1d0  be08000000              MOV ESI,0x8
00e9b1d5  e846e35bff              CALL 0x00459520
00e9b1da  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e9b1e2  48ffc2                  INC RDX
00e9b1e5  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9b1ed  4839d1                  CMP RCX,RDX
00e9b1f0  720a                    JC 0x00e9b1fc
00e9b1f2  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e9b1fa  eb3c                    JMP 0x00e9b238
00e9b1fc  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e9b204  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e9b209  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e9b211  4889d3                  MOV RBX,RDX
00e9b214  bf01000000              MOV EDI,0x1
00e9b219  488d35a0f20900          LEA RSI,[0xf3a4c0]
00e9b220  e8bba45bff              CALL 0x004556e0
00e9b225  4889c6                  MOV RSI,RAX
00e9b228  4889da                  MOV RDX,RBX
00e9b22b  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e9b233  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e9b238  4c8d52ff                LEA R10,[RDX + -0x1]
00e9b23c  49c1e204                SHL R10,0x4
00e9b240  4a895c1608              MOV qword ptr [RSI + R10*0x1 + 0x8],RBX
00e9b245  833d94e33f0100          CMP dword ptr [0x022995e0],0x0
00e9b24c  7410                    JZ 0x00e9b25e
00e9b24e  e86d8a5dff              CALL 0x00473cc0
00e9b253  498903                  MOV qword ptr [R11],RAX
00e9b256  4e8b2416                MOV R12,qword ptr [RSI + R10*0x1]
00e9b25a  4d896308                MOV qword ptr [R11 + 0x8],R12
00e9b25e  4a890416                MOV qword ptr [RSI + R10*0x1],RAX
00e9b262  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9b26a  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9b272  49bd617373697374616e    MOV R13,0x6e61747369737361
00e9b27c  4531e4                  XOR R12D,R12D
00e9b27f  4531db                  XOR R11D,R11D
00e9b282  4989c8                  MOV R8,RCX
00e9b285  4989d2                  MOV R10,RDX
00e9b288  4989f1                  MOV R9,RSI
00e9b28b  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9b293  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b29b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9b2a0  e995f0ffff              JMP 0x00e9a33a
00e9b2a5  4983c710                ADD R15,0x10
00e9b2a9  48ffc7                  INC RDI
00e9b2ac  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e9b2b1  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9b2b9  0f1f8000000000          NOP dword ptr [RAX]
00e9b2c0  4839f7                  CMP RDI,RSI
00e9b2c3  0f8d4d010000            JGE 0x00e9b416
00e9b2c9  498b07                  MOV RAX,qword ptr [R15]
00e9b2cc  4885c0                  TEST RAX,RAX
00e9b2cf  0f8437010000            JZ 0x00e9b40c
00e9b2d5  4889bc24a0000000        MOV qword ptr [RSP + 0xa0],RDI
00e9b2dd  4c89bc2408010000        MOV qword ptr [RSP + 0x108],R15
00e9b2e5  448b6810                MOV R13D,dword ptr [RAX + 0x10]
00e9b2e9  498b5708                MOV RDX,qword ptr [R15 + 0x8]
00e9b2ed  4181fdb8cd7807          CMP R13D,0x778cdb8
00e9b2f4  0f85a6000000            JNZ 0x00e9b3a0
00e9b2fa  4c8d2dbff10900          LEA R13,[0xf3a4c0]
00e9b301  4c39e8                  CMP RAX,R13
00e9b304  0f8587000000            JNZ 0x00e9b391
00e9b30a  488b3a                  MOV RDI,qword ptr [RDX]
00e9b30d  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9b311  31c0                    XOR EAX,EAX
00e9b313  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e9b31b  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e9b320  e85be15bff              CALL 0x00459480
00e9b325  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9b32d  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b335  488bb424a8000000        MOV RSI,qword ptr [RSP + 0xa8]
00e9b33d  488bbc24a0000000        MOV RDI,qword ptr [RSP + 0xa0]
00e9b345  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e9b34d  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e9b355  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9b35d  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e9b365  4c8b642450              MOV R12,qword ptr [RSP + 0x50]
00e9b36a  4c8d2d6fec0800          LEA R13,[0xf29fe0]
00e9b371  4c8bbc2408010000        MOV R15,qword ptr [RSP + 0x108]
00e9b379  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9b381  4889d8                  MOV RAX,RBX
00e9b384  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9b38c  e914ffffff              JMP 0x00e9b2a5
00e9b391  4c8d2d68140f00          LEA R13,[0xf8c800]
00e9b398  eb63                    JMP 0x00e9b3fd
00e9b3a0  4181fda495a138          CMP R13D,0x38a195a4
00e9b3a7  754d                    JNZ 0x00e9b3f6
00e9b3a9  4c8d2d50140f00          LEA R13,[0xf8c800]
00e9b3b0  4c39e8                  CMP RAX,R13
00e9b3b3  7548                    JNZ 0x00e9b3fd
00e9b3b5  488dbc24b0010000        LEA RDI,[RSP + 0x1b0]
00e9b3bd  488d7fe0                LEA RDI,[RDI + -0x20]
00e9b3c1  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9b3c6  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9b3cb  e8bb8f5dff              CALL 0x0047438b
00e9b3d0  488b6d00                MOV RBP,qword ptr [RBP]
00e9b3d4  4c89e8                  MOV RAX,R13
00e9b3d7  4889d3                  MOV RBX,RDX
00e9b3da  488d8c24b0010000        LEA RCX,[RSP + 0x1b0]
00e9b3e2  e8d98d57ff              CALL 0x004141c0
00e9b3e7  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e9b3ec  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e9b3f4  eb5c                    JMP 0x00e9b452
00e9b3f6  4c8d2d03140f00          LEA R13,[0xf8c800]
00e9b3fd  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b405  4c8d2dd4eb0800          LEA R13,[0xf29fe0]
00e9b40c  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e9b411  e98ffeffff              JMP 0x00e9b2a5
00e9b416  4c8b7c2470              MOV R15,qword ptr [RSP + 0x70]
00e9b41b  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e9b423  e993fdffff              JMP 0x00e9b1bb
00e9b428  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e9b42d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9b435  488d8424b0010000        LEA RAX,[RSP + 0x1b0]
00e9b43d  0f1f00                  NOP dword ptr [RAX]
00e9b440  e81b9057ff              CALL 0x00414460
00e9b445  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e9b44a  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e9b452  4883bc24b001000000      CMP qword ptr [RSP + 0x1b0],0x0
00e9b45b  745f                    JZ 0x00e9b4bc
00e9b45d  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e9b465  4c8b02                  MOV R8,qword ptr [RDX]
00e9b468  4d85c0                  TEST R8,R8
00e9b46b  7444                    JZ 0x00e9b4b1
00e9b46d  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9b475  7528                    JNZ 0x00e9b49f
00e9b477  4c8d0d42f00900          LEA R9,[0xf3a4c0]
00e9b47e  6690                    NOP
00e9b480  4d39c8                  CMP R8,R9
00e9b483  7521                    JNZ 0x00e9b4a6
00e9b485  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9b489  488b3a                  MOV RDI,qword ptr [RDX]
00e9b48c  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9b490  4889cb                  MOV RBX,RCX
00e9b493  4889c1                  MOV RCX,RAX
00e9b496  31c0                    XOR EAX,EAX
00e9b498  e8e3df5bff              CALL 0x00459480
00e9b49d  eb89                    JMP 0x00e9b428
00e9b49f  4c8d0d1af00900          LEA R9,[0xf3a4c0]
00e9b4a6  4889c3                  MOV RBX,RAX
00e9b4a9  4889c8                  MOV RAX,RCX
00e9b4ac  e977ffffff              JMP 0x00e9b428
00e9b4b1  4889c3                  MOV RBX,RAX
00e9b4b4  4889c8                  MOV RAX,RCX
00e9b4b7  e96cffffff              JMP 0x00e9b428
00e9b4bc  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b4c4  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9b4cc  488bb424a8000000        MOV RSI,qword ptr [RSP + 0xa8]
00e9b4d4  488bbc24a0000000        MOV RDI,qword ptr [RSP + 0xa0]
00e9b4dc  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e9b4e4  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e9b4ec  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9b4f4  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e9b4fc  4c8b642450              MOV R12,qword ptr [RSP + 0x50]
00e9b501  4c8d2dd8ea0800          LEA R13,[0xf29fe0]
00e9b508  4c8bbc2408010000        MOV R15,qword ptr [RSP + 0x108]
00e9b510  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e9b518  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9b520  e980fdffff              JMP 0x00e9b2a5
00e9b525  31c0                    XOR EAX,EAX
00e9b527  488d1d1a702500          LEA RBX,[0x10f2548]
00e9b52e  b906000000              MOV ECX,0x6
00e9b533  4c89ef                  MOV RDI,R13
00e9b536  4c89de                  MOV RSI,R11
00e9b539  e842df5bff              CALL 0x00459480
00e9b53e  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9b546  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b54e  49bd617373697374616e    MOV R13,0x6e61747369737361
00e9b558  4989dc                  MOV R12,RBX
00e9b55b  4989c3                  MOV R11,RAX
00e9b55e  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e9b566  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9b56e  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e9b576  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9b57e  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9b586  e9afedffff              JMP 0x00e9a33a
00e9b58b  4983c310                ADD R11,0x10
00e9b58f  48ffc6                  INC RSI
00e9b592  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9b59a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e9b5a0  4c39ee                  CMP RSI,R13
00e9b5a3  0f8d47010000            JGE 0x00e9b6f0
00e9b5a9  498b03                  MOV RAX,qword ptr [R11]
00e9b5ac  4885c0                  TEST RAX,RAX
00e9b5af  74da                    JZ 0x00e9b58b
00e9b5b1  4889b424a0000000        MOV qword ptr [RSP + 0xa0],RSI
00e9b5b9  4c899c2408010000        MOV qword ptr [RSP + 0x108],R11
00e9b5c1  448b6010                MOV R12D,dword ptr [RAX + 0x10]
00e9b5c5  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e9b5c9  4181fcb8cd7807          CMP R12D,0x778cdb8
00e9b5d0  0f858a000000            JNZ 0x00e9b660
00e9b5d6  4c8d25e3ee0900          LEA R12,[0xf3a4c0]
00e9b5dd  0f1f00                  NOP dword ptr [RAX]
00e9b5e0  4c39e0                  CMP RAX,R12
00e9b5e3  7571                    JNZ 0x00e9b656
00e9b5e5  4c8b02                  MOV R8,qword ptr [RDX]
00e9b5e8  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9b5ec  31c0                    XOR EAX,EAX
00e9b5ee  4c89fb                  MOV RBX,R15
00e9b5f1  4889f9                  MOV RCX,RDI
00e9b5f4  4c89c7                  MOV RDI,R8
00e9b5f7  e884de5bff              CALL 0x00459480
00e9b5fc  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9b604  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b60c  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e9b614  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e9b61c  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e9b624  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9b62c  4c8b9c2408010000        MOV R11,qword ptr [RSP + 0x108]
00e9b634  4c8d25a5e90800          LEA R12,[0xf29fe0]
00e9b63b  4c8bac24a8000000        MOV R13,qword ptr [RSP + 0xa8]
00e9b643  4889df                  MOV RDI,RBX
00e9b646  4989c7                  MOV R15,RAX
00e9b649  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9b651  e935ffffff              JMP 0x00e9b58b
00e9b656  4c8d25a3110f00          LEA R12,[0xf8c800]
00e9b65d  eb7d                    JMP 0x00e9b6dc
00e9b660  4181fca495a138          CMP R12D,0x38a195a4
00e9b667  756c                    JNZ 0x00e9b6d5
00e9b669  4c8d2590110f00          LEA R12,[0xf8c800]
00e9b670  4c39e0                  CMP RAX,R12
00e9b673  7567                    JNZ 0x00e9b6dc
00e9b675  48897c2478              MOV qword ptr [RSP + 0x78],RDI
00e9b67a  4c89bc24f0000000        MOV qword ptr [RSP + 0xf0],R15
00e9b682  488dbc24b0010000        LEA RDI,[RSP + 0x1b0]
00e9b68a  488d7fe0                LEA RDI,[RDI + -0x20]
00e9b68e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9b697  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9b6a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9b6a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9b6aa  e8dc8c5dff              CALL 0x0047438b
00e9b6af  488b6d00                MOV RBP,qword ptr [RBP]
00e9b6b3  4c89e0                  MOV RAX,R12
00e9b6b6  4889d3                  MOV RBX,RDX
00e9b6b9  488d8c24b0010000        LEA RCX,[RSP + 0x1b0]
00e9b6c1  e8fa8a57ff              CALL 0x004141c0
00e9b6c6  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e9b6cb  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e9b6d3  eb53                    JMP 0x00e9b728
00e9b6d5  4c8d2524110f00          LEA R12,[0xf8c800]
00e9b6dc  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b6e4  4c8d25f5e80800          LEA R12,[0xf29fe0]
00e9b6eb  e99bfeffff              JMP 0x00e9b58b
00e9b6f0  4989fb                  MOV R11,RDI
00e9b6f3  4d89fd                  MOV R13,R15
00e9b6f6  e92afeffff              JMP 0x00e9b525
00e9b6fb  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e9b703  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e9b70b  488d8424b0010000        LEA RAX,[RSP + 0x1b0]
00e9b713  e8488d57ff              CALL 0x00414460
00e9b718  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e9b720  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e9b728  4883bc24b001000000      CMP qword ptr [RSP + 0x1b0],0x0
00e9b731  745f                    JZ 0x00e9b792
00e9b733  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e9b73b  4c8b02                  MOV R8,qword ptr [RDX]
00e9b73e  6690                    NOP
00e9b740  4d85c0                  TEST R8,R8
00e9b743  7442                    JZ 0x00e9b787
00e9b745  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9b74d  7526                    JNZ 0x00e9b775
00e9b74f  4c8d0d6aed0900          LEA R9,[0xf3a4c0]
00e9b756  4d39c8                  CMP R8,R9
00e9b759  7521                    JNZ 0x00e9b77c
00e9b75b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9b75f  488b3a                  MOV RDI,qword ptr [RDX]
00e9b762  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9b766  4889cb                  MOV RBX,RCX
00e9b769  4889c1                  MOV RCX,RAX
00e9b76c  31c0                    XOR EAX,EAX
00e9b76e  e80ddd5bff              CALL 0x00459480
00e9b773  eb86                    JMP 0x00e9b6fb
00e9b775  4c8d0d44ed0900          LEA R9,[0xf3a4c0]
00e9b77c  4889c3                  MOV RBX,RAX
00e9b77f  4889c8                  MOV RAX,RCX
00e9b782  e974ffffff              JMP 0x00e9b6fb
00e9b787  4889c3                  MOV RBX,RAX
00e9b78a  4889c8                  MOV RAX,RCX
00e9b78d  e969ffffff              JMP 0x00e9b6fb
00e9b792  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9b79a  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9b7a2  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e9b7aa  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e9b7b2  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e9b7ba  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9b7c2  4c8b9c2408010000        MOV R11,qword ptr [RSP + 0x108]
00e9b7ca  4c8d250fe80800          LEA R12,[0xf29fe0]
00e9b7d1  4c8bac24a8000000        MOV R13,qword ptr [RSP + 0xa8]
00e9b7d9  4889c7                  MOV RDI,RAX
00e9b7dc  4989cf                  MOV R15,RCX
00e9b7df  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9b7e7  e99ffdffff              JMP 0x00e9b58b
00e9b7ec  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e9b7f4  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e9b7fc  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e9b804  e8d7655dff              CALL 0x00471de0
00e9b809  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e9b811  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e9b819  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e9b821  e99aeaffff              JMP 0x00e9a2c0
