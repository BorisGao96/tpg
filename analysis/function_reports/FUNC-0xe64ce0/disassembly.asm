// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRange
// function_id: FUNC-0xe64ce0
// entry: 0xe64ce0  body_end(excl): 0xe65817
// instructions: 552

00e64ce0  4c8da42480fbffff        LEA R12,[RSP + -0x480]
00e64ce8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e64cec  0f86ec0a0000            JBE 0x00e657de
00e64cf2  55                      PUSH RBP
00e64cf3  4889e5                  MOV RBP,RSP
00e64cf6  4881ecf8040000          SUB RSP,0x4f8
00e64cfd  48898424b8070000        MOV qword ptr [RSP + 0x7b8],RAX
00e64d05  48898c24c8070000        MOV qword ptr [RSP + 0x7c8],RCX
00e64d0d  48899c24c0070000        MOV qword ptr [RSP + 0x7c0],RBX
00e64d15  440f11bc2460060000      MOVUPS xmmword ptr [RSP + 0x660],XMM15
00e64d1e  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e64d26  488d7fd0                LEA RDI,[RDI + -0x30]
00e64d2a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64d2f  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64d34  e8fbf560ff              CALL 0x00474334
00e64d39  488b6d00                MOV RBP,qword ptr [RBP]
00e64d3d  4883bc241005000006      CMP qword ptr [RSP + 0x510],0x6
00e64d46  7c28                    JL 0x00e64d70
00e64d48  488b842408050000        MOV RAX,qword ptr [RSP + 0x508]
00e64d50  488d1dafd72800          LEA RBX,[0x10f2506]
00e64d57  b906000000              MOV ECX,0x6
00e64d5c  0f1f4000                NOP dword ptr [RAX]
00e64d60  e81b2a5aff              CALL 0x00407780
00e64d65  84c0                    TEST AL,AL
00e64d67  7407                    JZ 0x00e64d70
00e64d69  ba01000000              MOV EDX,0x1
00e64d6e  eb27                    JMP 0x00e64d97
00e64d70  488b842408050000        MOV RAX,qword ptr [RSP + 0x508]
00e64d78  488b9c2410050000        MOV RBX,qword ptr [RSP + 0x510]
00e64d80  488d0d85d72800          LEA RCX,[0x10f250c]
00e64d87  bf06000000              MOV EDI,0x6
00e64d8c  e86f046bff              CALL 0x00515200
00e64d91  4885c0                  TEST RAX,RAX
00e64d94  0f9dc2                  SETGE DL
00e64d97  84d2                    TEST DL,DL
00e64d99  0f849d090000            JZ 0x00e6573c
00e64d9f  488dbc24b8030000        LEA RDI,[RSP + 0x3b8]
00e64da7  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64dac  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64db1  e887f560ff              CALL 0x0047433d
00e64db6  488b6d00                MOV RBP,qword ptr [RBP]
00e64dba  488b9424b8070000        MOV RDX,qword ptr [RSP + 0x7b8]
00e64dc2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e64dc6  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e64dca  498b5020                MOV RDX,qword ptr [R8 + 0x20]
00e64dce  488bbc2408050000        MOV RDI,qword ptr [RSP + 0x508]
00e64dd6  488bb42410050000        MOV RSI,qword ptr [RSP + 0x510]
00e64dde  488b9c24c0070000        MOV RBX,qword ptr [RSP + 0x7c0]
00e64de6  488b8c24c8070000        MOV RCX,qword ptr [RSP + 0x7c8]
00e64dee  ffd2                    CALL RDX
00e64df0  488dbc24b8030000        LEA RDI,[RSP + 0x3b8]
00e64df8  4889e6                  MOV RSI,RSP
00e64dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e64e00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64e05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64e0a  e819f860ff              CALL 0x00474628
00e64e0f  488b6d00                MOV RBP,qword ptr [RBP]
00e64e13  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e64e1b  488db424b8030000        LEA RSI,[RSP + 0x3b8]
00e64e23  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64e28  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64e2d  e8f6f760ff              CALL 0x00474628
00e64e32  488b6d00                MOV RBP,qword ptr [RBP]
00e64e36  4885c0                  TEST RAX,RAX
00e64e39  0f85bc070000            JNZ 0x00e655fb
00e64e3f  488dbc24d8010000        LEA RDI,[RSP + 0x1d8]
00e64e47  488db42408030000        LEA RSI,[RSP + 0x308]
00e64e4f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e64e58  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e64e60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64e65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64e6a  e88bf860ff              CALL 0x004746fa
00e64e6f  488b6d00                MOV RBP,qword ptr [RBP]
00e64e73  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e64e7b  488db42458030000        LEA RSI,[RSP + 0x358]
00e64e83  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64e88  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64e8d  e868f860ff              CALL 0x004746fa
00e64e92  488b6d00                MOV RBP,qword ptr [RBP]
00e64e96  488d0563be2200          LEA RAX,[0x1090d00]
00e64e9d  0f1f00                  NOP dword ptr [RAX]
00e64ea0  e8dbd45aff              CALL 0x00412380
00e64ea5  4889c7                  MOV RDI,RAX
00e64ea8  488db424b8020000        LEA RSI,[RSP + 0x2b8]
00e64eb0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e64eb9  0f1f8000000000          NOP dword ptr [RAX]
00e64ec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64ec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64eca  e82bf860ff              CALL 0x004746fa
00e64ecf  488b6d00                MOV RBP,qword ptr [RBP]
00e64ed3  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e64edc  0f1f4000                NOP dword ptr [RAX]
00e64ee0  0f84c1060000            JZ 0x00e655a7
00e64ee6  488b9424a8050000        MOV RDX,qword ptr [RSP + 0x5a8]
00e64eee  4885d2                  TEST RDX,RDX
00e64ef1  0f84ed000000            JZ 0x00e64fe4
00e64ef7  4c8b02                  MOV R8,qword ptr [RDX]
00e64efa  4c8b8c24e8010000        MOV R9,qword ptr [RSP + 0x1e8]
00e64f02  4d39c1                  CMP R9,R8
00e64f05  7d18                    JGE 0x00e64f1f
00e64f07  4c39842498010000        CMP qword ptr [RSP + 0x198],R8
00e64f0f  7c0e                    JL 0x00e64f1f
00e64f11  4885d2                  TEST RDX,RDX
00e64f14  0f85d6000000            JNZ 0x00e64ff0
00e64f1a  e9c5000000              JMP 0x00e64fe4
00e64f1f  4c89c8                  MOV RAX,R9
00e64f22  bb0a000000              MOV EBX,0xa
00e64f27  e8348262ff              CALL 0x0048d160
00e64f2c  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e64f34  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e64f3c  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e64f44  4889c8                  MOV RAX,RCX
00e64f47  bb0a000000              MOV EBX,0xa
00e64f4c  e80f8262ff              CALL 0x0048d160
00e64f51  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00e64f59  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e64f61  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e64f69  488db42410050000        LEA RSI,[RSP + 0x510]
00e64f71  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e64f7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e64f80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64f85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e64f8a  e88bf660ff              CALL 0x0047461a
00e64f8f  488b6d00                MOV RBP,qword ptr [RBP]
00e64f93  b914000000              MOV ECX,0x14
00e64f98  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00e64fa0  488bb42478010000        MOV RSI,qword ptr [RSP + 0x178]
00e64fa8  4c8d052c9f2800          LEA R8,[0x10eeedb]
00e64faf  41b905000000            MOV R9D,0x5
00e64fb5  4989c2                  MOV R10,RAX
00e64fb8  4989db                  MOV R11,RBX
00e64fbb  31c0                    XOR EAX,EAX
00e64fbd  488d1d5ce52900          LEA RBX,[0x1103520]
00e64fc4  e817465fff              CALL 0x004595e0
00e64fc9  4889d9                  MOV RCX,RBX
00e64fcc  31ff                    XOR EDI,EDI
00e64fce  31f6                    XOR ESI,ESI
00e64fd0  4531c0                  XOR R8D,R8D
00e64fd3  4889c3                  MOV RBX,RAX
00e64fd6  b801000000              MOV EAX,0x1
00e64fdb  4881c4f8040000          ADD RSP,0x4f8
00e64fe2  5d                      POP RBP
00e64fe3  c3                      RET
00e64fe4  488d5010                LEA RDX,[RAX + 0x10]
00e64fe8  48899424a8050000        MOV qword ptr [RSP + 0x5a8],RDX
00e64ff0  488b942480050000        MOV RDX,qword ptr [RSP + 0x580]
00e64ff8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e65000  4885d2                  TEST RDX,RDX
00e65003  0f84fb000000            JZ 0x00e65104
00e65009  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e6500d  f20f10842400020000      MOVSD XMM0,qword ptr [RSP + 0x200]
00e65016  660f2ec8                UCOMISD XMM1,XMM0
00e6501a  721d                    JC 0x00e65039
00e6501c  f20f109424b0010000      MOVSD XMM2,qword ptr [RSP + 0x1b0]
00e65025  660f2ed1                UCOMISD XMM2,XMM1
00e65029  720e                    JC 0x00e65039
00e6502b  4885d2                  TEST RDX,RDX
00e6502e  0f85dc000000            JNZ 0x00e65110
00e65034  e9cb000000              JMP 0x00e65104
00e65039  b866000000              MOV EAX,0x66
00e6503e  48c7c3ffffffff          MOV RBX,-0x1
00e65045  b940000000              MOV ECX,0x40
00e6504a  e8f14962ff              CALL 0x00489a40
00e6504f  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e65057  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e6505f  f20f108424b0010000      MOVSD XMM0,qword ptr [RSP + 0x1b0]
00e65068  b940000000              MOV ECX,0x40
00e6506d  b866000000              MOV EAX,0x66
00e65072  48c7c3ffffffff          MOV RBX,-0x1
00e65079  e8c24962ff              CALL 0x00489a40
00e6507e  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e65086  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e6508e  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e65096  488db42410050000        LEA RSI,[RSP + 0x510]
00e6509e  6690                    NOP
00e650a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e650a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e650aa  e86bf560ff              CALL 0x0047461a
00e650af  488b6d00                MOV RBP,qword ptr [RBP]
00e650b3  b916000000              MOV ECX,0x16
00e650b8  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00e650c0  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e650c8  4c8d050c9e2800          LEA R8,[0x10eeedb]
00e650cf  41b905000000            MOV R9D,0x5
00e650d5  4989c2                  MOV R10,RAX
00e650d8  4989db                  MOV R11,RBX
00e650db  31c0                    XOR EAX,EAX
00e650dd  488d1dde0b2a00          LEA RBX,[0x1105cc2]
00e650e4  e8f7445fff              CALL 0x004595e0
00e650e9  4889d9                  MOV RCX,RBX
00e650ec  31ff                    XOR EDI,EDI
00e650ee  31f6                    XOR ESI,ESI
00e650f0  4531c0                  XOR R8D,R8D
00e650f3  4889c3                  MOV RBX,RAX
00e650f6  b801000000              MOV EAX,0x1
00e650fb  4881c4f8040000          ADD RSP,0x4f8
00e65102  5d                      POP RBP
00e65103  c3                      RET
00e65104  488d5028                LEA RDX,[RAX + 0x28]
00e65108  4889942480050000        MOV qword ptr [RSP + 0x580],RDX
00e65110  488b942488050000        MOV RDX,qword ptr [RSP + 0x588]
00e65118  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e65120  4885d2                  TEST RDX,RDX
00e65123  0f84fb000000            JZ 0x00e65224
00e65129  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e6512d  f20f10842410020000      MOVSD XMM0,qword ptr [RSP + 0x210]
00e65136  660f2ec8                UCOMISD XMM1,XMM0
00e6513a  721d                    JC 0x00e65159
00e6513c  f20f109424c0010000      MOVSD XMM2,qword ptr [RSP + 0x1c0]
00e65145  660f2ed1                UCOMISD XMM2,XMM1
00e65149  720e                    JC 0x00e65159
00e6514b  4885d2                  TEST RDX,RDX
00e6514e  0f85dc000000            JNZ 0x00e65230
00e65154  e9cb000000              JMP 0x00e65224
00e65159  b866000000              MOV EAX,0x66
00e6515e  48c7c3ffffffff          MOV RBX,-0x1
00e65165  b940000000              MOV ECX,0x40
00e6516a  e8d14862ff              CALL 0x00489a40
00e6516f  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e65177  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e6517f  f20f108424c0010000      MOVSD XMM0,qword ptr [RSP + 0x1c0]
00e65188  b940000000              MOV ECX,0x40
00e6518d  b866000000              MOV EAX,0x66
00e65192  48c7c3ffffffff          MOV RBX,-0x1
00e65199  e8a24862ff              CALL 0x00489a40
00e6519e  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e651a6  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e651ae  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e651b6  488db42410050000        LEA RSI,[RSP + 0x510]
00e651be  6690                    NOP
00e651c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e651c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e651ca  e84bf460ff              CALL 0x0047461a
00e651cf  488b6d00                MOV RBP,qword ptr [RBP]
00e651d3  b910000000              MOV ECX,0x10
00e651d8  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00e651e0  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e651e8  4c8d05ec9c2800          LEA R8,[0x10eeedb]
00e651ef  41b905000000            MOV R9D,0x5
00e651f5  4989c2                  MOV R10,RAX
00e651f8  4989db                  MOV R11,RBX
00e651fb  31c0                    XOR EAX,EAX
00e651fd  488d1da48f2900          LEA RBX,[0x10fe1a8]
00e65204  e8d7435fff              CALL 0x004595e0
00e65209  4889d9                  MOV RCX,RBX
00e6520c  31ff                    XOR EDI,EDI
00e6520e  31f6                    XOR ESI,ESI
00e65210  4531c0                  XOR R8D,R8D
00e65213  4889c3                  MOV RBX,RAX
00e65216  b801000000              MOV EAX,0x1
00e6521b  4881c4f8040000          ADD RSP,0x4f8
00e65222  5d                      POP RBP
00e65223  c3                      RET
00e65224  488d5038                LEA RDX,[RAX + 0x38]
00e65228  4889942488050000        MOV qword ptr [RSP + 0x588],RDX
00e65230  488b942408060000        MOV RDX,qword ptr [RSP + 0x608]
00e65238  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e65240  4885d2                  TEST RDX,RDX
00e65243  0f84e5000000            JZ 0x00e6532e
00e65249  4c8b02                  MOV R8,qword ptr [RDX]
00e6524c  4c8b8c2408020000        MOV R9,qword ptr [RSP + 0x208]
00e65254  4d39c1                  CMP R9,R8
00e65257  7f1f                    JG 0x00e65278
00e65259  0f1f8000000000          NOP dword ptr [RAX]
00e65260  4c398424b8010000        CMP qword ptr [RSP + 0x1b8],R8
00e65268  7c0e                    JL 0x00e65278
00e6526a  4885d2                  TEST RDX,RDX
00e6526d  0f85c7000000            JNZ 0x00e6533a
00e65273  e9b6000000              JMP 0x00e6532e
00e65278  4c89c8                  MOV RAX,R9
00e6527b  bb0a000000              MOV EBX,0xa
00e65280  e8db7e62ff              CALL 0x0048d160
00e65285  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e6528d  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00e65295  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e6529d  4889c8                  MOV RAX,RCX
00e652a0  bb0a000000              MOV EBX,0xa
00e652a5  e8b67e62ff              CALL 0x0048d160
00e652aa  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00e652b2  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e652ba  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e652c2  488db42410050000        LEA RSI,[RSP + 0x510]
00e652ca  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e652cf  488d6c24f0              LEA RBP,[RSP + -0x10]
00e652d4  e841f360ff              CALL 0x0047461a
00e652d9  488b6d00                MOV RBP,qword ptr [RBP]
00e652dd  b910000000              MOV ECX,0x10
00e652e2  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e652ea  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00e652f2  4c8d05e29b2800          LEA R8,[0x10eeedb]
00e652f9  41b905000000            MOV R9D,0x5
00e652ff  4989c2                  MOV R10,RAX
00e65302  4989db                  MOV R11,RBX
00e65305  31c0                    XOR EAX,EAX
00e65307  488d1daa8e2900          LEA RBX,[0x10fe1b8]
00e6530e  e8cd425fff              CALL 0x004595e0
00e65313  4889d9                  MOV RCX,RBX
00e65316  31ff                    XOR EDI,EDI
00e65318  31f6                    XOR ESI,ESI
00e6531a  4531c0                  XOR R8D,R8D
00e6531d  4889c3                  MOV RBX,RAX
00e65320  b801000000              MOV EAX,0x1
00e65325  4881c4f8040000          ADD RSP,0x4f8
00e6532c  5d                      POP RBP
00e6532d  c3                      RET
00e6532e  488d5030                LEA RDX,[RAX + 0x30]
00e65332  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e6533a  488b942400060000        MOV RDX,qword ptr [RSP + 0x600]
00e65342  4885d2                  TEST RDX,RDX
00e65345  0f84fe000000            JZ 0x00e65449
00e6534b  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e6534f  f20f108424f8010000      MOVSD XMM0,qword ptr [RSP + 0x1f8]
00e65358  660f2ec8                UCOMISD XMM1,XMM0
00e6535c  721d                    JC 0x00e6537b
00e6535e  f20f109424a8010000      MOVSD XMM2,qword ptr [RSP + 0x1a8]
00e65367  660f2ed1                UCOMISD XMM2,XMM1
00e6536b  720e                    JC 0x00e6537b
00e6536d  4885d2                  TEST RDX,RDX
00e65370  0f85df000000            JNZ 0x00e65455
00e65376  e9ce000000              JMP 0x00e65449
00e6537b  b866000000              MOV EAX,0x66
00e65380  48c7c3ffffffff          MOV RBX,-0x1
00e65387  b940000000              MOV ECX,0x40
00e6538c  e8af4662ff              CALL 0x00489a40
00e65391  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e65399  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e653a1  f20f108424a8010000      MOVSD XMM0,qword ptr [RSP + 0x1a8]
00e653aa  b940000000              MOV ECX,0x40
00e653af  b866000000              MOV EAX,0x66
00e653b4  48c7c3ffffffff          MOV RBX,-0x1
00e653bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e653c0  e87b4662ff              CALL 0x00489a40
00e653c5  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e653cd  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e653d5  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e653dd  488db42410050000        LEA RSI,[RSP + 0x510]
00e653e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e653ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00e653ef  e826f260ff              CALL 0x0047461a
00e653f4  488b6d00                MOV RBP,qword ptr [RBP]
00e653f8  b91d000000              MOV ECX,0x1d
00e653fd  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00e65405  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6540d  4c8d05c79a2800          LEA R8,[0x10eeedb]
00e65414  41b905000000            MOV R9D,0x5
00e6541a  4989c2                  MOV R10,RAX
00e6541d  4989db                  MOV R11,RBX
00e65420  31c0                    XOR EAX,EAX
00e65422  488d1df5a12a00          LEA RBX,[0x110f61e]
00e65429  e8b2415fff              CALL 0x004595e0
00e6542e  4889d9                  MOV RCX,RBX
00e65431  31ff                    XOR EDI,EDI
00e65433  31f6                    XOR ESI,ESI
00e65435  4531c0                  XOR R8D,R8D
00e65438  4889c3                  MOV RBX,RAX
00e6543b  b801000000              MOV EAX,0x1
00e65440  4881c4f8040000          ADD RSP,0x4f8
00e65447  5d                      POP RBP
00e65448  c3                      RET
00e65449  488d4820                LEA RCX,[RAX + 0x20]
00e6544d  48898c2400060000        MOV qword ptr [RSP + 0x600],RCX
00e65455  4883bc24b005000000      CMP qword ptr [RSP + 0x5b0],0x0
00e6545e  6690                    NOP
00e65460  750c                    JNZ 0x00e6546e
00e65462  488d4840                LEA RCX,[RAX + 0x40]
00e65466  48898c24b0050000        MOV qword ptr [RSP + 0x5b0],RCX
00e6546e  4883bc24b805000000      CMP qword ptr [RSP + 0x5b8],0x0
00e65477  750c                    JNZ 0x00e65485
00e65479  488d4848                LEA RCX,[RAX + 0x48]
00e6547d  48898c24b8050000        MOV qword ptr [RSP + 0x5b8],RCX
00e65485  488b8c2418060000        MOV RCX,qword ptr [RSP + 0x618]
00e6548d  4885c9                  TEST RCX,RCX
00e65490  0f84ee000000            JZ 0x00e65584
00e65496  488b11                  MOV RDX,qword ptr [RCX]
00e65499  4c8b8424f0010000        MOV R8,qword ptr [RSP + 0x1f0]
00e654a1  4939d0                  CMP R8,RDX
00e654a4  7f18                    JG 0x00e654be
00e654a6  48399424a0010000        CMP qword ptr [RSP + 0x1a0],RDX
00e654ae  7c0e                    JL 0x00e654be
00e654b0  4885c9                  TEST RCX,RCX
00e654b3  0f85d7000000            JNZ 0x00e65590
00e654b9  e9c6000000              JMP 0x00e65584
00e654be  4c89c0                  MOV RAX,R8
00e654c1  bb0a000000              MOV EBX,0xa
00e654c6  e8957c62ff              CALL 0x0048d160
00e654cb  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e654d3  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e654db  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e654e3  4889c8                  MOV RAX,RCX
00e654e6  bb0a000000              MOV EBX,0xa
00e654eb  e8707c62ff              CALL 0x0048d160
00e654f0  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00e654f8  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e65500  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e65508  488db42410050000        LEA RSI,[RSP + 0x510]
00e65510  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e65519  0f1f8000000000          NOP dword ptr [RAX]
00e65520  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e65525  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6552a  e8ebf060ff              CALL 0x0047461a
00e6552f  488b6d00                MOV RBP,qword ptr [RBP]
00e65533  b914000000              MOV ECX,0x14
00e65538  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e65540  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00e65548  4c8d058c992800          LEA R8,[0x10eeedb]
00e6554f  41b905000000            MOV R9D,0x5
00e65555  4989c2                  MOV R10,RAX
00e65558  4989db                  MOV R11,RBX
00e6555b  31c0                    XOR EAX,EAX
00e6555d  488d1dd0df2900          LEA RBX,[0x1103534]
00e65564  e877405fff              CALL 0x004595e0
00e65569  4889d9                  MOV RCX,RBX
00e6556c  31ff                    XOR EDI,EDI
00e6556e  31f6                    XOR ESI,ESI
00e65570  4531c0                  XOR R8D,R8D
00e65573  4889c3                  MOV RBX,RAX
00e65576  b801000000              MOV EAX,0x1
00e6557b  4881c4f8040000          ADD RSP,0x4f8
00e65582  5d                      POP RBP
00e65583  c3                      RET
00e65584  4883c018                ADD RAX,0x18
00e65588  4889842418060000        MOV qword ptr [RSP + 0x618],RAX
00e65590  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e65598  488b8c2460050000        MOV RCX,qword ptr [RSP + 0x560]
00e655a0  31d2                    XOR EDX,EDX
00e655a2  e9ab000000              JMP 0x00e65652
00e655a7  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e655af  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e655b7  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e655bf  488db42410050000        LEA RSI,[RSP + 0x510]
00e655c7  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e655cc  488d6c24f0              LEA RBP,[RSP + -0x10]
00e655d1  e844f060ff              CALL 0x0047461a
00e655d6  488b6d00                MOV RBP,qword ptr [RBP]
00e655da  b801000000              MOV EAX,0x1
00e655df  488d1d1fe42a00          LEA RBX,[0x1113a05]
00e655e6  b920000000              MOV ECX,0x20
00e655eb  31ff                    XOR EDI,EDI
00e655ed  31f6                    XOR ESI,ESI
00e655ef  4531c0                  XOR R8D,R8D
00e655f2  4881c4f8040000          ADD RSP,0x4f8
00e655f9  5d                      POP RBP
00e655fa  c3                      RET
00e655fb  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e65603  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e6560b  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e65613  488db42410050000        LEA RSI,[RSP + 0x510]
00e6561b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e65620  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e65625  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6562a  e8ebef60ff              CALL 0x0047461a
00e6562f  488b6d00                MOV RBP,qword ptr [RBP]
00e65633  4889c7                  MOV RDI,RAX
00e65636  4889de                  MOV RSI,RBX
00e65639  4989c8                  MOV R8,RCX
00e6563c  31c0                    XOR EAX,EAX
00e6563e  31db                    XOR EBX,EBX
00e65640  31c9                    XOR ECX,ECX
00e65642  4881c4f8040000          ADD RSP,0x4f8
00e65649  5d                      POP RBP
00e6564a  c3                      RET
00e6564b  4883c030                ADD RAX,0x30
00e6564f  48ffc2                  INC RDX
00e65652  4839ca                  CMP RDX,RCX
00e65655  7d7c                    JGE 0x00e656d3
00e65657  0f1000                  MOVUPS XMM0,xmmword ptr [RAX]
00e6565a  0f11842448020000        MOVUPS xmmword ptr [RSP + 0x248],XMM0
00e65662  0f104010                MOVUPS XMM0,xmmword ptr [RAX + 0x10]
00e65666  0f11842458020000        MOVUPS xmmword ptr [RSP + 0x258],XMM0
00e6566e  0f104020                MOVUPS XMM0,xmmword ptr [RAX + 0x20]
00e65672  0f11842468020000        MOVUPS xmmword ptr [RSP + 0x268],XMM0
00e6567a  4883bc245002000008      CMP qword ptr [RSP + 0x250],0x8
00e65683  7519                    JNZ 0x00e6569e
00e65685  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e6568d  49b866756e6374696f6e    MOV R8,0x6e6f6974636e7566
00e65697  4c3903                  CMP qword ptr [RBX],R8
00e6569a  75af                    JNZ 0x00e6564b
00e6569c  eb0c                    JMP 0x00e656aa
00e6569e  49b866756e6374696f6e    MOV R8,0x6e6f6974636e7566
00e656a8  eba1                    JMP 0x00e6564b
00e656aa  4883bc247005000000      CMP qword ptr [RSP + 0x570],0x0
00e656b3  751e                    JNZ 0x00e656d3
00e656b5  488d05044e0d00          LEA RAX,[0xf3a4c0]
00e656bc  4889842470050000        MOV qword ptr [RSP + 0x570],RAX
00e656c4  488d0d25c4c800          LEA RCX,[0x1af1af0]
00e656cb  48898c2478050000        MOV qword ptr [RSP + 0x578],RCX
00e656d3  488b842470050000        MOV RAX,qword ptr [RSP + 0x570]
00e656db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e656e0  4885c0                  TEST RAX,RAX
00e656e3  7417                    JZ 0x00e656fc
00e656e5  7415                    JZ 0x00e656fc
00e656e7  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00e656ee  750c                    JNZ 0x00e656fc
00e656f0  488d0dc94d0d00          LEA RCX,[0xf3a4c0]
00e656f7  4839c8                  CMP RAX,RCX
00e656fa  7500                    JNZ 0x00e656fc
00e656fc  488b842408050000        MOV RAX,qword ptr [RSP + 0x508]
00e65704  48890424                MOV qword ptr [RSP],RAX
00e65708  488d7c2408              LEA RDI,[RSP + 0x8]
00e6570d  488db42410050000        LEA RSI,[RSP + 0x510]
00e65715  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6571e  6690                    NOP
00e65720  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e65725  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6572a  e8ebee60ff              CALL 0x0047461a
00e6572f  488b6d00                MOV RBP,qword ptr [RBP]
00e65733  e8e8000000              CALL 0x00e65820
00e65738  84c0                    TEST AL,AL
00e6573a  744e                    JZ 0x00e6578a
00e6573c  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e65744  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e6574c  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e65754  488db42410050000        LEA RSI,[RSP + 0x510]
00e6575c  0f1f4000                NOP dword ptr [RAX]
00e65760  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e65765  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6576a  e8abee60ff              CALL 0x0047461a
00e6576f  488b6d00                MOV RBP,qword ptr [RBP]
00e65773  31c0                    XOR EAX,EAX
00e65775  31db                    XOR EBX,EBX
00e65777  31c9                    XOR ECX,ECX
00e65779  31ff                    XOR EDI,EDI
00e6577b  4889de                  MOV RSI,RBX
00e6577e  4989c8                  MOV R8,RCX
00e65781  4881c4f8040000          ADD RSP,0x4f8
00e65788  5d                      POP RBP
00e65789  c3                      RET
00e6578a  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e65792  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e6579a  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e657a2  488db42410050000        LEA RSI,[RSP + 0x510]
00e657aa  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e657af  488d6c24f0              LEA RBP,[RSP + -0x10]
00e657b4  e861ee60ff              CALL 0x0047461a
00e657b9  488b6d00                MOV RBP,qword ptr [RBP]
00e657bd  b801000000              MOV EAX,0x1
00e657c2  488d1ddb702c00          LEA RBX,[0x112c8a4]
00e657c9  b936000000              MOV ECX,0x36
00e657ce  31ff                    XOR EDI,EDI
00e657d0  31f6                    XOR ESI,ESI
00e657d2  4531c0                  XOR R8D,R8D
00e657d5  4881c4f8040000          ADD RSP,0x4f8
00e657dc  5d                      POP RBP
00e657dd  c3                      RET
00e657de  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e657e6  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e657ee  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e657f6  e8e5c560ff              CALL 0x00471de0
00e657fb  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e65803  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e6580b  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e65813  e9c8f4ffff              JMP 0x00e64ce0
