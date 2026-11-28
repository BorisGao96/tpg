// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func4
// function_id: FUNC-0xe95ac0
// entry: 0xe95ac0  body_end(excl): 0xe95e57
// instructions: 169

00e95ac0  4c8da424b0f6ffff        LEA R12,[RSP + -0x950]
00e95ac8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e95acc  0f867c030000            JBE 0x00e95e4e
00e95ad2  55                      PUSH RBP
00e95ad3  4889e5                  MOV RBP,RSP
00e95ad6  4881ecc8090000          SUB RSP,0x9c8
00e95add  66440fd6bc24c0090000    MOVQ qword ptr [RSP + 0x9c0],XMM15
00e95ae7  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e95aef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e95af3  4889b42438020000        MOV qword ptr [RSP + 0x238],RSI
00e95afb  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e95aff  4c89842418020000        MOV qword ptr [RSP + 0x218],R8
00e95b07  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e95b0b  4c898c2408020000        MOV qword ptr [RSP + 0x208],R9
00e95b13  4c8b5220                MOV R10,qword ptr [RDX + 0x20]
00e95b17  4c89942428020000        MOV qword ptr [RSP + 0x228],R10
00e95b1f  4c8b5a28                MOV R11,qword ptr [RDX + 0x28]
00e95b23  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e95b2b  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00e95b2f  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e95b37  4c8d2572a1b200          LEA R12,[0x19bfcb0]
00e95b3e  4c89a424c0090000        MOV qword ptr [RSP + 0x9c0],R12
00e95b46  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00e95b4e  48837e0806              CMP qword ptr [RSI + 0x8],0x6
00e95b53  7c27                    JL 0x00e95b7c
00e95b55  488b06                  MOV RAX,qword ptr [RSI]
00e95b58  488d1da7c92500          LEA RBX,[0x10f2506]
00e95b5f  b906000000              MOV ECX,0x6
00e95b64  e8171c57ff              CALL 0x00407780
00e95b69  84c0                    TEST AL,AL
00e95b6b  7407                    JZ 0x00e95b74
00e95b6d  ba01000000              MOV EDX,0x1
00e95b72  eb2c                    JMP 0x00e95ba0
00e95b74  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e95b7c  488b06                  MOV RAX,qword ptr [RSI]
00e95b7f  488b5e08                MOV RBX,qword ptr [RSI + 0x8]
00e95b83  488d0d82c92500          LEA RCX,[0x10f250c]
00e95b8a  bf06000000              MOV EDI,0x6
00e95b8f  e86cf667ff              CALL 0x00515200
00e95b94  4885c0                  TEST RAX,RAX
00e95b97  0f9dc2                  SETGE DL
00e95b9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e95ba0  84d2                    TEST DL,DL
00e95ba2  0f84fe000000            JZ 0x00e95ca6
00e95ba8  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e95bb0  488b3a                  MOV RDI,qword ptr [RDX]
00e95bb3  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e95bb7  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e95bbf  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e95bc7  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e95bcf  e88c8dfcff              CALL 0x00e5e960
00e95bd4  488dbc2480040000        LEA RDI,[RSP + 0x480]
00e95bdc  0f1f4000                NOP dword ptr [RAX]
00e95be0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95be5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95bea  e84ee75dff              CALL 0x0047433d
00e95bef  488b6d00                MOV RBP,qword ptr [RBP]
00e95bf3  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e95bfb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e95bff  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e95c03  4d8b4020                MOV R8,qword ptr [R8 + 0x20]
00e95c07  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e95c0f  4889c7                  MOV RDI,RAX
00e95c12  4889de                  MOV RSI,RBX
00e95c15  4889d0                  MOV RAX,RDX
00e95c18  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e95c20  41ffd0                  CALL R8
00e95c23  488dbc2480040000        LEA RDI,[RSP + 0x480]
00e95c2b  4889e6                  MOV RSI,RSP
00e95c2e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e95c37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e95c40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95c45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95c4a  e8d9e95dff              CALL 0x00474628
00e95c4f  488b6d00                MOV RBP,qword ptr [RBP]
00e95c53  488dbc2440030000        LEA RDI,[RSP + 0x340]
00e95c5b  488db42480040000        LEA RSI,[RSP + 0x480]
00e95c63  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95c68  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95c6d  e8b6e95dff              CALL 0x00474628
00e95c72  488b6d00                MOV RBP,qword ptr [RBP]
00e95c76  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e95c7e  6690                    NOP
00e95c80  4885d2                  TEST RDX,RDX
00e95c83  0f8e8c010000            JLE 0x00e95e15
00e95c89  4889d1                  MOV RCX,RDX
00e95c8c  48c1ea3f                SHR RDX,0x3f
00e95c90  4801d1                  ADD RCX,RDX
00e95c93  48d1f9                  SAR RCX,0x1
00e95c96  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e95c9e  48890a                  MOV qword ptr [RDX],RCX
00e95ca1  e96f010000              JMP 0x00e95e15
00e95ca6  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e95caf  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00e95cb8  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00e95cc1  488dbc2470020000        LEA RDI,[RSP + 0x270]
00e95cc9  488d7fd0                LEA RDI,[RDI + -0x30]
00e95ccd  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e95cd6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e95cdf  90                      NOP
00e95ce0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95ce5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95cea  e873e65dff              CALL 0x00474362
00e95cef  488b6d00                MOV RBP,qword ptr [RBP]
00e95cf3  488d842470020000        LEA RAX,[RSP + 0x270]
00e95cfb  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e95d03  e8f8485cff              CALL 0x0045a600
00e95d08  8984244c020000          MOV dword ptr [RSP + 0x24c],EAX
00e95d0f  488dbc24c0070000        LEA RDI,[RSP + 0x7c0]
00e95d17  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e95d20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95d25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95d2a  e8c9e55dff              CALL 0x004742f8
00e95d2f  488b6d00                MOV RBP,qword ptr [RBP]
00e95d33  e82814e8ff              CALL 0x00d17160
00e95d38  488dbc24c0070000        LEA RDI,[RSP + 0x7c0]
00e95d40  4889e6                  MOV RSI,RSP
00e95d43  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95d48  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95d4d  e82ee85dff              CALL 0x00474580
00e95d52  488b6d00                MOV RBP,qword ptr [RBP]
00e95d56  488dbc24c0050000        LEA RDI,[RSP + 0x5c0]
00e95d5e  488db424c0070000        LEA RSI,[RSP + 0x7c0]
00e95d66  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95d6b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e95d70  e80be85dff              CALL 0x00474580
00e95d75  488b6d00                MOV RBP,qword ptr [RBP]
00e95d79  4885c0                  TEST RAX,RAX
00e95d7c  740a                    JZ 0x00e95d88
00e95d7e  488d942440020000        LEA RDX,[RSP + 0x240]
00e95d86  eb23                    JMP 0x00e95dab
00e95d88  488b9c2458060000        MOV RBX,qword ptr [RSP + 0x658]
00e95d90  488d0569670f00          LEA RAX,[0xf8c500]
00e95d97  488d0d38512600          LEA RCX,[0x10faed6]
00e95d9e  bf0d000000              MOV EDI,0xd
00e95da3  e8181958ff              CALL 0x004176c0
00e95da8  488b10                  MOV RDX,qword ptr [RAX]
00e95dab  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e95db3  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e95dbb  488b0e                  MOV RCX,qword ptr [RSI]
00e95dbe  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e95dc2  488d0577660f00          LEA RAX,[0xf8c440]
00e95dc9  4889d3                  MOV RBX,RDX
00e95dcc  e8ef1858ff              CALL 0x004176c0
00e95dd1  48833800                CMP qword ptr [RAX],0x0
00e95dd5  7e3e                    JLE 0x00e95e15
00e95dd7  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e95ddf  488b0a                  MOV RCX,qword ptr [RDX]
00e95de2  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e95de6  488d0553660f00          LEA RAX,[0xf8c440]
00e95ded  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00e95df5  e8c61858ff              CALL 0x004176c0
00e95dfa  488b10                  MOV RDX,qword ptr [RAX]
00e95dfd  4889d6                  MOV RSI,RDX
00e95e00  48c1ea3f                SHR RDX,0x3f
00e95e04  4801f2                  ADD RDX,RSI
00e95e07  48d1fa                  SAR RDX,0x1
00e95e0a  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e95e12  488916                  MOV qword ptr [RSI],RDX
00e95e15  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e95e1d  488d1d947ac500          LEA RBX,[0x1aed8b8]
00e95e24  e8b74657ff              CALL 0x0040a4e0
00e95e29  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e95e31  e8cab60000              CALL 0x00ea1500
00e95e36  4881c4c8090000          ADD RSP,0x9c8
00e95e3d  5d                      POP RBP
00e95e3e  c3                      RET
00e95e4e  e8edbe5dff              CALL 0x00471d40
00e95e53  e968fcffff              JMP 0x00e95ac0
