// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForCreateAssistant
// function_id: FUNC-0xe7efe0
// entry: 0xe7efe0  body_end(excl): 0xe7fb45
// instructions: 474

00e7efe0  4c8da424a8fbffff        LEA R12,[RSP + -0x458]
00e7efe8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7efec  0f862c0b0000            JBE 0x00e7fb1e
00e7eff2  55                      PUSH RBP
00e7eff3  4889e5                  MOV RBP,RSP
00e7eff6  4881ecd0040000          SUB RSP,0x4d0
00e7effd  48899c2440050000        MOV qword ptr [RSP + 0x540],RBX
00e7f005  4889842438050000        MOV qword ptr [RSP + 0x538],RAX
00e7f00d  48898c2448050000        MOV qword ptr [RSP + 0x548],RCX
00e7f015  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00e7f01e  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e7f027  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e7f030  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e7f039  488b9424f0040000        MOV RDX,qword ptr [RSP + 0x4f0]
00e7f041  4885d2                  TEST RDX,RDX
00e7f044  7430                    JZ 0x00e7f076
00e7f046  488b02                  MOV RAX,qword ptr [RDX]
00e7f049  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e7f04d  e8ce9e5eff              CALL 0x00468f20
00e7f052  483d00010000            CMP RAX,0x100
00e7f058  0f8f120a0000            JG 0x00e7fa70
00e7f05e  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e7f066  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e7f06e  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e7f076  488b9424f8040000        MOV RDX,qword ptr [RSP + 0x4f8]
00e7f07e  6690                    NOP
00e7f080  4885d2                  TEST RDX,RDX
00e7f083  7430                    JZ 0x00e7f0b5
00e7f085  488b02                  MOV RAX,qword ptr [RDX]
00e7f088  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e7f08c  e88f9e5eff              CALL 0x00468f20
00e7f091  483d00020000            CMP RAX,0x200
00e7f097  0f8f25090000            JG 0x00e7f9c2
00e7f09d  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e7f0a5  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e7f0ad  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e7f0b5  488b942400050000        MOV RDX,qword ptr [RSP + 0x500]
00e7f0bd  0f1f00                  NOP dword ptr [RAX]
00e7f0c0  4885d2                  TEST RDX,RDX
00e7f0c3  7430                    JZ 0x00e7f0f5
00e7f0c5  488b02                  MOV RAX,qword ptr [RDX]
00e7f0c8  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e7f0cc  e84f9e5eff              CALL 0x00468f20
00e7f0d1  483d00e80300            CMP RAX,0x3e800
00e7f0d7  0f8f37080000            JG 0x00e7f914
00e7f0dd  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e7f0e5  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e7f0ed  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e7f0f5  4883bc24e804000006      CMP qword ptr [RSP + 0x4e8],0x6
00e7f0fe  6690                    NOP
00e7f100  7c24                    JL 0x00e7f126
00e7f102  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e7f10a  488d1df5332700          LEA RBX,[0x10f2506]
00e7f111  b906000000              MOV ECX,0x6
00e7f116  e8658658ff              CALL 0x00407780
00e7f11b  84c0                    TEST AL,AL
00e7f11d  7407                    JZ 0x00e7f126
00e7f11f  ba01000000              MOV EDX,0x1
00e7f124  eb27                    JMP 0x00e7f14d
00e7f126  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e7f12e  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e7f136  488d0dcf332700          LEA RCX,[0x10f250c]
00e7f13d  bf06000000              MOV EDI,0x6
00e7f142  e8b96069ff              CALL 0x00515200
00e7f147  4885c0                  TEST RAX,RAX
00e7f14a  0f9dc2                  SETGE DL
00e7f14d  84d2                    TEST DL,DL
00e7f14f  0f8518020000            JNZ 0x00e7f36d
00e7f155  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e7f15d  0f1f00                  NOP dword ptr [RAX]
00e7f160  4885d2                  TEST RDX,RDX
00e7f163  0f84df000000            JZ 0x00e7f248
00e7f169  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e7f16d  0f57c9                  XORPS XMM1,XMM1
00e7f170  660f2ec1                UCOMISD XMM0,XMM1
00e7f174  7224                    JC 0x00e7f19a
00e7f176  f20f1015a21dc700        MOVSD XMM2,qword ptr [0x01af0f20]
00e7f17e  660f2ed0                UCOMISD XMM2,XMM0
00e7f182  7216                    JC 0x00e7f19a
00e7f184  4885d2                  TEST RDX,RDX
00e7f187  0f84bb000000            JZ 0x00e7f248
00e7f18d  f20f1005e31cc700        MOVSD XMM0,qword ptr [0x01af0e78]
00e7f195  e9ce000000              JMP 0x00e7f268
00e7f19a  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f1a2  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f1aa  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7f1b2  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7f1ba  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7f1c2  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7f1ca  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7f1d2  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7f1da  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7f1e2  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e7f1ea  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7f1f2  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f1fa  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7f202  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7f20a  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7f212  488d1522042900          LEA RDX,[0x110f63b]
00e7f219  4889942418050000        MOV qword ptr [RSP + 0x518],RDX
00e7f221  48c78424200500001d000000  MOV qword ptr [RSP + 0x520],0x1d
00e7f22d  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7f236  41ba01000000            MOV R10D,0x1
00e7f23c  4531db                  XOR R11D,R11D
00e7f23f  4881c4d0040000          ADD RSP,0x4d0
00e7f246  5d                      POP RBP
00e7f247  c3                      RET
00e7f248  488d05b1b30b00          LEA RAX,[0xf3a600]
00e7f24f  e82c3159ff              CALL 0x00412380
00e7f254  f20f10051c1cc700        MOVSD XMM0,qword ptr [0x01af0e78]
00e7f25c  f20f1100                MOVSD qword ptr [RAX],XMM0
00e7f260  4889842408050000        MOV qword ptr [RSP + 0x508],RAX
00e7f268  488b942410050000        MOV RDX,qword ptr [RSP + 0x510]
00e7f270  4885d2                  TEST RDX,RDX
00e7f273  0f84cf000000            JZ 0x00e7f348
00e7f279  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e7f27d  0f57d2                  XORPS XMM2,XMM2
00e7f280  660f2eca                UCOMISD XMM1,XMM2
00e7f284  7614                    JBE 0x00e7f29a
00e7f286  660f2ec1                UCOMISD XMM0,XMM1
00e7f28a  720e                    JC 0x00e7f29a
00e7f28c  4885d2                  TEST RDX,RDX
00e7f28f  0f853d050000            JNZ 0x00e7f7d2
00e7f295  e9ae000000              JMP 0x00e7f348
00e7f29a  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f2a2  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f2aa  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7f2b2  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7f2ba  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7f2c2  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7f2ca  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7f2d2  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7f2da  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7f2e2  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e7f2ea  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7f2f2  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f2fa  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7f302  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7f30a  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7f312  488d15bf692800          LEA RDX,[0x1105cd8]
00e7f319  4889942418050000        MOV qword ptr [RSP + 0x518],RDX
00e7f321  48c784242005000016000000  MOV qword ptr [RSP + 0x520],0x16
00e7f32d  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7f336  41ba01000000            MOV R10D,0x1
00e7f33c  4531db                  XOR R11D,R11D
00e7f33f  4881c4d0040000          ADD RSP,0x4d0
00e7f346  5d                      POP RBP
00e7f347  c3                      RET
00e7f348  488d05b1b20b00          LEA RAX,[0xf3a600]
00e7f34f  e82c3059ff              CALL 0x00412380
00e7f354  f20f10051c1bc700        MOVSD XMM0,qword ptr [0x01af0e78]
00e7f35c  f20f1100                MOVSD qword ptr [RAX],XMM0
00e7f360  4889842410050000        MOV qword ptr [RSP + 0x510],RAX
00e7f368  e965040000              JMP 0x00e7f7d2
00e7f36d  488bbc24e0040000        MOV RDI,qword ptr [RSP + 0x4e0]
00e7f375  488bb424e8040000        MOV RSI,qword ptr [RSP + 0x4e8]
00e7f37d  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e7f385  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e7f38d  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e7f395  e8c6f5fdff              CALL 0x00e5e960
00e7f39a  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e7f3a2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7f3a7  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7f3ac  e88c4f5fff              CALL 0x0047433d
00e7f3b1  488b6d00                MOV RBP,qword ptr [RBP]
00e7f3b5  488b942438050000        MOV RDX,qword ptr [RSP + 0x538]
00e7f3bd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7f3c1  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e7f3c5  4d8b4020                MOV R8,qword ptr [R8 + 0x20]
00e7f3c9  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00e7f3d1  4889c7                  MOV RDI,RAX
00e7f3d4  4889de                  MOV RSI,RBX
00e7f3d7  4889d0                  MOV RAX,RDX
00e7f3da  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e7f3e2  41ffd0                  CALL R8
00e7f3e5  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e7f3ed  4889e6                  MOV RSI,RSP
00e7f3f0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7f3f9  0f1f8000000000          NOP dword ptr [RAX]
00e7f400  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7f405  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7f40a  e819525fff              CALL 0x00474628
00e7f40f  488b6d00                MOV RBP,qword ptr [RBP]
00e7f413  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e7f41b  488db42490030000        LEA RSI,[RSP + 0x390]
00e7f423  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7f428  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7f42d  e8f6515fff              CALL 0x00474628
00e7f432  488b6d00                MOV RBP,qword ptr [RBP]
00e7f436  4885c0                  TEST RAX,RAX
00e7f439  0f852c040000            JNZ 0x00e7f86b
00e7f43f  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e7f447  488db424e0020000        LEA RSI,[RSP + 0x2e0]
00e7f44f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7f458  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e7f460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7f465  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7f46a  e88b525fff              CALL 0x004746fa
00e7f46f  488b6d00                MOV RBP,qword ptr [RBP]
00e7f473  488dbc2470010000        LEA RDI,[RSP + 0x170]
00e7f47b  488db42430030000        LEA RSI,[RSP + 0x330]
00e7f483  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7f488  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7f48d  e868525fff              CALL 0x004746fa
00e7f492  488b6d00                MOV RBP,qword ptr [RBP]
00e7f496  488d0563182100          LEA RAX,[0x1090d00]
00e7f49d  0f1f00                  NOP dword ptr [RAX]
00e7f4a0  e8db2e59ff              CALL 0x00412380
00e7f4a5  4889c7                  MOV RDI,RAX
00e7f4a8  488db42490020000        LEA RSI,[RSP + 0x290]
00e7f4b0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7f4b9  0f1f8000000000          NOP dword ptr [RAX]
00e7f4c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7f4c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7f4ca  e82b525fff              CALL 0x004746fa
00e7f4cf  488b6d00                MOV RBP,qword ptr [RBP]
00e7f4d3  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00e7f4db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7f4e0  4885c9                  TEST RCX,RCX
00e7f4e3  0f845d010000            JZ 0x00e7f646
00e7f4e9  f20f1009                MOVSD XMM1,qword ptr [RCX]
00e7f4ed  f20f108424e8010000      MOVSD XMM0,qword ptr [RSP + 0x1e8]
00e7f4f6  660f2ec8                UCOMISD XMM1,XMM0
00e7f4fa  721d                    JC 0x00e7f519
00e7f4fc  f20f10942498010000      MOVSD XMM2,qword ptr [RSP + 0x198]
00e7f505  660f2ed1                UCOMISD XMM2,XMM1
00e7f509  720e                    JC 0x00e7f519
00e7f50b  4885c9                  TEST RCX,RCX
00e7f50e  0f853e010000            JNZ 0x00e7f652
00e7f514  e92d010000              JMP 0x00e7f646
00e7f519  b866000000              MOV EAX,0x66
00e7f51e  48c7c3ffffffff          MOV RBX,-0x1
00e7f525  b940000000              MOV ECX,0x40
00e7f52a  e811a560ff              CALL 0x00489a40
00e7f52f  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e7f537  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e7f53f  f20f10842498010000      MOVSD XMM0,qword ptr [RSP + 0x198]
00e7f548  b940000000              MOV ECX,0x40
00e7f54d  b866000000              MOV EAX,0x66
00e7f552  48c7c3ffffffff          MOV RBX,-0x1
00e7f559  e8e2a460ff              CALL 0x00489a40
00e7f55e  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f566  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f56e  0f108c24e8040000        MOVUPS XMM1,xmmword ptr [RSP + 0x4e8]
00e7f576  0f118c2420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM1
00e7f57e  0f108c24f8040000        MOVUPS XMM1,xmmword ptr [RSP + 0x4f8]
00e7f586  0f118c2430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM1
00e7f58e  0f108c2408050000        MOVUPS XMM1,xmmword ptr [RSP + 0x508]
00e7f596  0f118c2440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM1
00e7f59e  b916000000              MOV ECX,0x16
00e7f5a3  488bbc2410020000        MOV RDI,qword ptr [RSP + 0x210]
00e7f5ab  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00e7f5b3  4c8d0521f92600          LEA R8,[0x10eeedb]
00e7f5ba  41b905000000            MOV R9D,0x5
00e7f5c0  4989c2                  MOV R10,RAX
00e7f5c3  4989db                  MOV R11,RBX
00e7f5c6  31c0                    XOR EAX,EAX
00e7f5c8  488d1df3662800          LEA RBX,[0x1105cc2]
00e7f5cf  e80ca05dff              CALL 0x004595e0
00e7f5d4  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e7f5dc  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e7f5e4  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7f5ec  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f5f4  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e7f5fc  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e7f604  4c8b942448020000        MOV R10,qword ptr [RSP + 0x248]
00e7f60c  4889842418050000        MOV qword ptr [RSP + 0x518],RAX
00e7f614  48899c2420050000        MOV qword ptr [RSP + 0x520],RBX
00e7f61c  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7f625  4889d0                  MOV RAX,RDX
00e7f628  4889f3                  MOV RBX,RSI
00e7f62b  4c89c6                  MOV RSI,R8
00e7f62e  4d89c8                  MOV R8,R9
00e7f631  4d89d1                  MOV R9,R10
00e7f634  41ba01000000            MOV R10D,0x1
00e7f63a  4531db                  XOR R11D,R11D
00e7f63d  4881c4d0040000          ADD RSP,0x4d0
00e7f644  5d                      POP RBP
00e7f645  c3                      RET
00e7f646  488d5028                LEA RDX,[RAX + 0x28]
00e7f64a  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e7f652  488b942410050000        MOV RDX,qword ptr [RSP + 0x510]
00e7f65a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e7f660  4885d2                  TEST RDX,RDX
00e7f663  0f845d010000            JZ 0x00e7f7c6
00e7f669  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e7f66d  f20f108424f8010000      MOVSD XMM0,qword ptr [RSP + 0x1f8]
00e7f676  660f2ec8                UCOMISD XMM1,XMM0
00e7f67a  721d                    JC 0x00e7f699
00e7f67c  f20f109424a8010000      MOVSD XMM2,qword ptr [RSP + 0x1a8]
00e7f685  660f2ed1                UCOMISD XMM2,XMM1
00e7f689  720e                    JC 0x00e7f699
00e7f68b  4885d2                  TEST RDX,RDX
00e7f68e  0f853e010000            JNZ 0x00e7f7d2
00e7f694  e92d010000              JMP 0x00e7f7c6
00e7f699  b866000000              MOV EAX,0x66
00e7f69e  48c7c3ffffffff          MOV RBX,-0x1
00e7f6a5  b940000000              MOV ECX,0x40
00e7f6aa  e891a360ff              CALL 0x00489a40
00e7f6af  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e7f6b7  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e7f6bf  f20f108424a8010000      MOVSD XMM0,qword ptr [RSP + 0x1a8]
00e7f6c8  b940000000              MOV ECX,0x40
00e7f6cd  b866000000              MOV EAX,0x66
00e7f6d2  48c7c3ffffffff          MOV RBX,-0x1
00e7f6d9  e862a360ff              CALL 0x00489a40
00e7f6de  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f6e6  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f6ee  0f108c24e8040000        MOVUPS XMM1,xmmword ptr [RSP + 0x4e8]
00e7f6f6  0f118c2420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM1
00e7f6fe  0f108c24f8040000        MOVUPS XMM1,xmmword ptr [RSP + 0x4f8]
00e7f706  0f118c2430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM1
00e7f70e  0f108c2408050000        MOVUPS XMM1,xmmword ptr [RSP + 0x508]
00e7f716  0f118c2440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM1
00e7f71e  b910000000              MOV ECX,0x10
00e7f723  488bbc2410020000        MOV RDI,qword ptr [RSP + 0x210]
00e7f72b  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00e7f733  4c8d05a1f72600          LEA R8,[0x10eeedb]
00e7f73a  41b905000000            MOV R9D,0x5
00e7f740  4989c2                  MOV R10,RAX
00e7f743  4989db                  MOV R11,RBX
00e7f746  31c0                    XOR EAX,EAX
00e7f748  488d1d59ea2700          LEA RBX,[0x10fe1a8]
00e7f74f  e88c9e5dff              CALL 0x004595e0
00e7f754  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e7f75c  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e7f764  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7f76c  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f774  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e7f77c  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e7f784  4c8b942448020000        MOV R10,qword ptr [RSP + 0x248]
00e7f78c  4889842418050000        MOV qword ptr [RSP + 0x518],RAX
00e7f794  48899c2420050000        MOV qword ptr [RSP + 0x520],RBX
00e7f79c  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7f7a5  4889d0                  MOV RAX,RDX
00e7f7a8  4889f3                  MOV RBX,RSI
00e7f7ab  4c89c6                  MOV RSI,R8
00e7f7ae  4d89c8                  MOV R8,R9
00e7f7b1  4d89d1                  MOV R9,R10
00e7f7b4  41ba01000000            MOV R10D,0x1
00e7f7ba  4531db                  XOR R11D,R11D
00e7f7bd  4881c4d0040000          ADD RSP,0x4d0
00e7f7c4  5d                      POP RBP
00e7f7c5  c3                      RET
00e7f7c6  488d5038                LEA RDX,[RAX + 0x38]
00e7f7ca  4889942410050000        MOV qword ptr [RSP + 0x510],RDX
00e7f7d2  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f7da  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f7e2  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7f7ea  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7f7f2  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7f7fa  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7f802  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7f80a  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7f812  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7f81a  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e7f822  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7f82a  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f832  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7f83a  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7f842  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7f84a  440f11bc2418050000      MOVUPS xmmword ptr [RSP + 0x518],XMM15
00e7f853  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7f85c  4531d2                  XOR R10D,R10D
00e7f85f  4531db                  XOR R11D,R11D
00e7f862  4881c4d0040000          ADD RSP,0x4d0
00e7f869  5d                      POP RBP
00e7f86a  c3                      RET
00e7f86b  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f873  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f87b  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7f883  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7f88b  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7f893  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7f89b  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7f8a3  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7f8ab  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e7f8b3  4c8ba42420020000        MOV R12,qword ptr [RSP + 0x220]
00e7f8bb  4c8bac2428020000        MOV R13,qword ptr [RSP + 0x228]
00e7f8c3  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f8cb  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7f8d3  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7f8db  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7f8e3  440f11bc2418050000      MOVUPS xmmword ptr [RSP + 0x518],XMM15
00e7f8ec  4889842428050000        MOV qword ptr [RSP + 0x528],RAX
00e7f8f4  48899c2430050000        MOV qword ptr [RSP + 0x530],RBX
00e7f8fc  4889d0                  MOV RAX,RDX
00e7f8ff  4c89e3                  MOV RBX,R12
00e7f902  4531d2                  XOR R10D,R10D
00e7f905  4989cb                  MOV R11,RCX
00e7f908  4c89e9                  MOV RCX,R13
00e7f90b  4881c4d0040000          ADD RSP,0x4d0
00e7f912  5d                      POP RBP
00e7f913  c3                      RET
00e7f914  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f91c  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f924  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7f92c  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7f934  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7f93c  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7f944  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7f94c  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7f954  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7f95c  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e7f964  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7f96c  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7f974  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7f97c  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7f984  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7f98c  488d1521e92900          LEA RDX,[0x111e2b4]
00e7f993  4889942418050000        MOV qword ptr [RSP + 0x518],RDX
00e7f99b  48c784242005000027000000  MOV qword ptr [RSP + 0x520],0x27
00e7f9a7  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7f9b0  41ba01000000            MOV R10D,0x1
00e7f9b6  4531db                  XOR R11D,R11D
00e7f9b9  4881c4d0040000          ADD RSP,0x4d0
00e7f9c0  5d                      POP RBP
00e7f9c1  c3                      RET
00e7f9c2  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7f9ca  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7f9d2  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7f9da  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7f9e2  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7f9ea  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7f9f2  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7f9fa  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7fa02  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7fa0a  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e7fa12  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7fa1a  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7fa22  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7fa2a  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7fa32  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7fa3a  488d159f872900          LEA RDX,[0x11181e0]
00e7fa41  4889942418050000        MOV qword ptr [RSP + 0x518],RDX
00e7fa49  48c784242005000023000000  MOV qword ptr [RSP + 0x520],0x23
00e7fa55  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7fa5e  41ba01000000            MOV R10D,0x1
00e7fa64  4531db                  XOR R11D,R11D
00e7fa67  4881c4d0040000          ADD RSP,0x4d0
00e7fa6e  5d                      POP RBP
00e7fa6f  c3                      RET
00e7fa70  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00e7fa78  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7fa80  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e7fa88  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e7fa90  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e7fa98  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e7faa0  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e7faa8  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e7fab0  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7fab8  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e7fac0  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e7fac8  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e7fad0  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e7fad8  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e7fae0  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e7fae8  488d156ce52800          LEA RDX,[0x110e05b]
00e7faef  4889942418050000        MOV qword ptr [RSP + 0x518],RDX
00e7faf7  48c78424200500001c000000  MOV qword ptr [RSP + 0x520],0x1c
00e7fb03  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e7fb0c  41ba01000000            MOV R10D,0x1
00e7fb12  4531db                  XOR R11D,R11D
00e7fb15  4881c4d0040000          ADD RSP,0x4d0
00e7fb1c  5d                      POP RBP
00e7fb1d  c3                      RET
00e7fb1e  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7fb23  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e7fb28  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e7fb2d  e8ae225fff              CALL 0x00471de0
00e7fb32  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e7fb37  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e7fb3c  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e7fb41  e99af4ffff              JMP 0x00e7efe0
