// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryResult
// function_id: FUNC-0xe97cc0
// entry: 0xe97cc0  body_end(excl): 0xe98f64
// instructions: 955

00e97cc0  4c8da42420feffff        LEA R12,[RSP + -0x1e0]
00e97cc8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e97ccc  0f8654120000            JBE 0x00e98f26
00e97cd2  55                      PUSH RBP
00e97cd3  4889e5                  MOV RBP,RSP
00e97cd6  4881ec58020000          SUB RSP,0x258
00e97cdd  48898424c0030000        MOV qword ptr [RSP + 0x3c0],RAX
00e97ce5  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e97ced  48899c24c8030000        MOV qword ptr [RSP + 0x3c8],RBX
00e97cf5  488d05646b1e00          LEA RAX,[0x107e860]
00e97cfc  0f1f4000                NOP dword ptr [RAX]
00e97d00  e87ba657ff              CALL 0x00412380
00e97d05  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e97d0d  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e97d15  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00e97d1d  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e97d25  31db                    XOR EBX,EBX
00e97d27  31f6                    XOR ESI,ESI
00e97d29  31ff                    XOR EDI,EDI
00e97d2b  4531c0                  XOR R8D,R8D
00e97d2e  4c8d4c2440              LEA R9,[RSP + 0x40]
00e97d33  4531d2                  XOR R10D,R10D
00e97d36  eb0d                    JMP 0x00e97d45
00e97d38  4883c170                ADD RCX,0x70
00e97d3c  48ffc3                  INC RBX
00e97d3f  4c89e6                  MOV RSI,R12
00e97d42  4c89df                  MOV RDI,R11
00e97d45  4889742440              MOV qword ptr [RSP + 0x40],RSI
00e97d4a  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00e97d52  4839d3                  CMP RBX,RDX
00e97d55  0f8d0c020000            JGE 0x00e97f67
00e97d5b  4989fb                  MOV R11,RDI
00e97d5e  488dbc24e8010000        LEA RDI,[RSP + 0x1e8]
00e97d66  4989f4                  MOV R12,RSI
00e97d69  4889ce                  MOV RSI,RCX
00e97d6c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e97d71  488d6c24f0              LEA RBP,[RSP + -0x10]
00e97d76  e863c95dff              CALL 0x004746de
00e97d7b  488b6d00                MOV RBP,qword ptr [RBP]
00e97d7f  4c8bac24f0010000        MOV R13,qword ptr [RSP + 0x1f0]
00e97d87  4c8bbc24e8010000        MOV R15,qword ptr [RSP + 0x1e8]
00e97d8f  4983fd06                CMP R13,0x6
00e97d93  751e                    JNZ 0x00e97db3
00e97d95  41813f73797374          CMP dword ptr [R15],0x74737973
00e97d9c  7515                    JNZ 0x00e97db3
00e97d9e  6641817f04656d          CMP word ptr [R15 + 0x4],0x6d65
00e97da5  750c                    JNZ 0x00e97db3
00e97da7  49bd617373697374616e    MOV R13,0x6e61747369737361
00e97db1  eb85                    JMP 0x00e97d38
00e97db3  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e97dbb  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e97dc3  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e97dc8  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e97dd0  4c89542470              MOV qword ptr [RSP + 0x70],R10
00e97dd5  4983fd04                CMP R13,0x4
00e97dd9  0f85a6000000            JNZ 0x00e97e85
00e97ddf  41813f75736572          CMP dword ptr [R15],0x72657375
00e97de6  0f8599000000            JNZ 0x00e97e85
00e97dec  4c8b9c24f8010000        MOV R11,qword ptr [RSP + 0x1f8]
00e97df4  4d85db                  TEST R11,R11
00e97df7  7477                    JZ 0x00e97e70
00e97df9  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e97dfd  4c8bac2400020000        MOV R13,qword ptr [RSP + 0x200]
00e97e05  4181fcb8cd7807          CMP R12D,0x778cdb8
00e97e0c  7440                    JZ 0x00e97e4e
00e97e0e  4181fc76de990d          CMP R12D,0xd99de76
00e97e15  752e                    JNZ 0x00e97e45
00e97e17  4c8d25c2210900          LEA R12,[0xf29fe0]
00e97e1e  6690                    NOP
00e97e20  4d39e3                  CMP R11,R12
00e97e23  7552                    JNZ 0x00e97e77
00e97e25  4d8b5d00                MOV R11,qword ptr [R13]
00e97e29  4d8b6d08                MOV R13,qword ptr [R13 + 0x8]
00e97e2d  4c89ac2490000000        MOV qword ptr [RSP + 0x90],R13
00e97e35  31f6                    XOR ESI,ESI
00e97e37  31ff                    XOR EDI,EDI
00e97e39  4531ff                  XOR R15D,R15D
00e97e3c  0f1f4000                NOP dword ptr [RAX]
00e97e40  e99b0e0000              JMP 0x00e98ce0
00e97e45  4c8d2594210900          LEA R12,[0xf29fe0]
00e97e4c  eb29                    JMP 0x00e97e77
00e97e4e  4c8d256b260a00          LEA R12,[0xf3a4c0]
00e97e55  4d39e3                  CMP R11,R12
00e97e58  750d                    JNZ 0x00e97e67
00e97e5a  4d8b5d08                MOV R11,qword ptr [R13 + 0x8]
00e97e5e  4d8b6d00                MOV R13,qword ptr [R13]
00e97e62  e9010e0000              JMP 0x00e98c68
00e97e67  4c8d2572210900          LEA R12,[0xf29fe0]
00e97e6e  eb07                    JMP 0x00e97e77
00e97e70  4c8d2569210900          LEA R12,[0xf29fe0]
00e97e77  4531db                  XOR R11D,R11D
00e97e7a  4531ed                  XOR R13D,R13D
00e97e7d  0f1f00                  NOP dword ptr [RAX]
00e97e80  e9e30d0000              JMP 0x00e98c68
00e97e85  4983fd09                CMP R13,0x9
00e97e89  0f85c9000000            JNZ 0x00e97f58
00e97e8f  49bd617373697374616e    MOV R13,0x6e61747369737361
00e97e99  0f1f8000000000          NOP dword ptr [RAX]
00e97ea0  4d392f                  CMP qword ptr [R15],R13
00e97ea3  0f858ffeffff            JNZ 0x00e97d38
00e97ea9  41807f0874              CMP byte ptr [R15 + 0x8],0x74
00e97eae  0f8584feffff            JNZ 0x00e97d38
00e97eb4  4c8bbc24f8010000        MOV R15,qword ptr [RSP + 0x1f8]
00e97ebc  0f1f4000                NOP dword ptr [RAX]
00e97ec0  4d85ff                  TEST R15,R15
00e97ec3  0f847e000000            JZ 0x00e97f47
00e97ec9  418b7710                MOV ESI,dword ptr [R15 + 0x10]
00e97ecd  488bbc2400020000        MOV RDI,qword ptr [RSP + 0x200]
00e97ed5  81feb8cd7807            CMP ESI,0x778cdb8
00e97edb  7449                    JZ 0x00e97f26
00e97edd  0f1f00                  NOP dword ptr [RAX]
00e97ee0  81fe76de990d            CMP ESI,0xd99de76
00e97ee6  7535                    JNZ 0x00e97f1d
00e97ee8  4c8d2df1200900          LEA R13,[0xf29fe0]
00e97eef  4d39ef                  CMP R15,R13
00e97ef2  755a                    JNZ 0x00e97f4e
00e97ef4  4c8b3f                  MOV R15,qword ptr [RDI]
00e97ef7  488b7708                MOV RSI,qword ptr [RDI + 0x8]
00e97efb  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00e97f03  31ff                    XOR EDI,EDI
00e97f05  31ff                    XOR EDI,EDI
00e97f07  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00e97f0c  31ff                    XOR EDI,EDI
00e97f0e  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e97f16  31ff                    XOR EDI,EDI
00e97f18  e9f10a0000              JMP 0x00e98a0e
00e97f1d  4c8d2dbc200900          LEA R13,[0xf29fe0]
00e97f24  eb28                    JMP 0x00e97f4e
00e97f26  4c8d2d93250a00          LEA R13,[0xf3a4c0]
00e97f2d  4d39ef                  CMP R15,R13
00e97f30  750c                    JNZ 0x00e97f3e
00e97f32  4c8b7f08                MOV R15,qword ptr [RDI + 0x8]
00e97f36  488b37                  MOV RSI,qword ptr [RDI]
00e97f39  e9dd090000              JMP 0x00e9891b
00e97f3e  4c8d2d9b200900          LEA R13,[0xf29fe0]
00e97f45  eb07                    JMP 0x00e97f4e
00e97f47  4c8d2d92200900          LEA R13,[0xf29fe0]
00e97f4e  4531ff                  XOR R15D,R15D
00e97f51  31f6                    XOR ESI,ESI
00e97f53  e9c3090000              JMP 0x00e9891b
00e97f58  49bd617373697374616e    MOV R13,0x6e61747369737361
00e97f62  e9d1fdffff              JMP 0x00e97d38
00e97f67  4885f6                  TEST RSI,RSI
00e97f6a  746a                    JZ 0x00e97fd6
00e97f6c  498d5a01                LEA RBX,[R10 + 0x1]
00e97f70  4939d8                  CMP R8,RBX
00e97f73  7332                    JNC 0x00e97fa7
00e97f75  4c89c8                  MOV RAX,R9
00e97f78  4c89c1                  MOV RCX,R8
00e97f7b  bf01000000              MOV EDI,0x1
00e97f80  488d3539250a00          LEA RSI,[0xf3a4c0]
00e97f87  e854d75bff              CALL 0x004556e0
00e97f8c  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e97f91  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00e97f99  4989c1                  MOV R9,RAX
00e97f9c  4989c8                  MOV R8,RCX
00e97f9f  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e97fa7  488d53ff                LEA RDX,[RBX + -0x1]
00e97fab  48c1e204                SHL RDX,0x4
00e97faf  4989741108              MOV qword ptr [R9 + RDX*0x1 + 0x8],RSI
00e97fb4  833d2516400100          CMP dword ptr [0x022995e0],0x0
00e97fbb  7413                    JZ 0x00e97fd0
00e97fbd  0f1f00                  NOP dword ptr [RAX]
00e97fc0  e8fbbc5dff              CALL 0x00473cc0
00e97fc5  49893b                  MOV qword ptr [R11],RDI
00e97fc8  4e8b140a                MOV R10,qword ptr [RDX + R9*0x1]
00e97fcc  4d895308                MOV qword ptr [R11 + 0x8],R10
00e97fd0  49893c11                MOV qword ptr [R9 + RDX*0x1],RDI
00e97fd4  eb03                    JMP 0x00e97fd9
00e97fd6  4c89d3                  MOV RBX,R10
00e97fd9  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e97fde  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e97fe3  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e97feb  4c89c8                  MOV RAX,R9
00e97fee  4c89c1                  MOV RCX,R8
00e97ff1  488d3d0059c500          LEA RDI,[0x1aed8f8]
00e97ff8  be01000000              MOV ESI,0x1
00e97ffd  0f1f00                  NOP dword ptr [RAX]
00e98000  e83b9f67ff              CALL 0x00511f40
00e98005  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e9800d  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e98012  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e98017  eb56                    JMP 0x00e9806f
00e98019  48ffc9                  DEC RCX
00e9801c  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e98021  498d58ff                LEA RBX,[R8 + -0x1]
00e98025  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e9802a  4989c8                  MOV R8,RCX
00e9802d  49f7d8                  NEG R8
00e98030  49c1f83f                SAR R8,0x3f
00e98034  4183e010                AND R8D,0x10
00e98038  4a8d0402                LEA RAX,[RDX + R8*0x1]
00e9803c  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e98044  488d3dad58c500          LEA RDI,[0x1aed8f8]
00e9804b  be01000000              MOV ESI,0x1
00e98050  e8eb9e67ff              CALL 0x00511f40
00e98055  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e9805d  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e98062  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00e98067  4d89c8                  MOV R8,R9
00e9806a  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e9806f  4983f801                CMP R8,0x1
00e98073  7f04                    JG 0x00e98079
00e98075  31c0                    XOR EAX,EAX
00e98077  eb34                    JMP 0x00e980ad
00e98079  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e9807e  4c89442470              MOV qword ptr [RSP + 0x70],R8
00e98083  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e9808b  e8900e5dff              CALL 0x00468f20
00e98090  483d581b0000            CMP RAX,0x1b58
00e98096  0f9fc1                  SETG CL
00e98099  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e980a1  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e980a6  89c8                    MOV EAX,ECX
00e980a8  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e980ad  84c0                    TEST AL,AL
00e980af  7414                    JZ 0x00e980c5
00e980b1  4983f801                CMP R8,0x1
00e980b5  0f835effffff            JNC 0x00e98019
00e980bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e980c0  e94a080000              JMP 0x00e9890f
00e980c5  4889d0                  MOV RAX,RDX
00e980c8  4c89c3                  MOV RBX,R8
00e980cb  488d3d2658c500          LEA RDI,[0x1aed8f8]
00e980d2  be01000000              MOV ESI,0x1
00e980d7  e8649e67ff              CALL 0x00511f40
00e980dc  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00e980e5  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00e980ee  488d15a59e2600          LEA RDX,[0x1101f9a]
00e980f5  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e980fd  48c784243801000013000000  MOV qword ptr [RSP + 0x138],0x13
00e98109  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e98111  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e98119  488d0560ef1400          LEA RAX,[0xfe7080]
00e98120  488d9c2430010000        LEA RBX,[RSP + 0x130]
00e98128  e8937957ff              CALL 0x0040fac0
00e9812d  4889c3                  MOV RBX,RAX
00e98130  488d0549ef1400          LEA RAX,[0xfe7080]
00e98137  e8249b68ff              CALL 0x00521c60
00e9813c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e98144  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e98149  488d0510a00b00          LEA RAX,[0xf52160]
00e98150  e82ba257ff              CALL 0x00412380
00e98155  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e9815d  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e98165  488d15e7232500          LEA RDX,[0x10ea553]
00e9816c  488910                  MOV qword ptr [RAX],RDX
00e9816f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e98177  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9817c  31c0                    XOR EAX,EAX
00e9817e  6690                    NOP
00e98180  e87b165cff              CALL 0x00459800
00e98185  e8967b57ff              CALL 0x0040fd20
00e9818a  488d152f230a00          LEA RDX,[0xf3a4c0]
00e98191  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e98199  49895010                MOV qword ptr [R8 + 0x10],RDX
00e9819d  833d3c14400100          CMP dword ptr [0x022995e0],0x0
00e981a4  7410                    JZ 0x00e981b6
00e981a6  e815bb5dff              CALL 0x00473cc0
00e981ab  498903                  MOV qword ptr [R11],RAX
00e981ae  498b7018                MOV RSI,qword ptr [R8 + 0x18]
00e981b2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e981b6  49894018                MOV qword ptr [R8 + 0x18],RAX
00e981ba  4c89c0                  MOV RAX,R8
00e981bd  bb01000000              MOV EBX,0x1
00e981c2  4889d9                  MOV RCX,RBX
00e981c5  e8f67b57ff              CALL 0x0040fdc0
00e981ca  4889c3                  MOV RBX,RAX
00e981cd  488d05cc040900          LEA RAX,[0xf286a0]
00e981d4  e8879a68ff              CALL 0x00521c60
00e981d9  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e981e2  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e981eb  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e981f4  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e981fd  488d1595302700          LEA RDX,[0x110b299]
00e98204  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e9820c  48c78424580100001a000000  MOV qword ptr [RSP + 0x158],0x1a
00e98218  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e98220  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e98228  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e98230  48c784248001000000020000  MOV qword ptr [RSP + 0x180],0x200
00e9823c  488d05dd641a00          LEA RAX,[0x103e720]
00e98243  488d9c2450010000        LEA RBX,[RSP + 0x150]
00e9824b  e8707857ff              CALL 0x0040fac0
00e98250  4889c3                  MOV RBX,RAX
00e98253  488d05c6641a00          LEA RAX,[0x103e720]
00e9825a  e8019a68ff              CALL 0x00521c60
00e9825f  90                      NOP
00e98260  4885ff                  TEST RDI,RDI
00e98263  0f84ba000000            JZ 0x00e98323
00e98269  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e9826d  4889f0                  MOV RAX,RSI
00e98270  ffd1                    CALL RCX
00e98272  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e9827a  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e98282  488d0597400b00          LEA RAX,[0xf4c320]
00e98289  e8f2a057ff              CALL 0x00412380
00e9828e  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e98296  488d0d23220a00          LEA RCX,[0xf3a4c0]
00e9829d  488908                  MOV qword ptr [RAX],RCX
00e982a0  488d152999c500          LEA RDX,[0x1af1bd0]
00e982a7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e982ab  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e982b3  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e982bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e982c0  e85b7a57ff              CALL 0x0040fd20
00e982c5  488d0df4210a00          LEA RCX,[0xf3a4c0]
00e982cc  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e982d4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e982d8  833d0113400100          CMP dword ptr [0x022995e0],0x0
00e982df  90                      NOP
00e982e0  7410                    JZ 0x00e982f2
00e982e2  e8d9b95dff              CALL 0x00473cc0
00e982e7  498903                  MOV qword ptr [R11],RAX
00e982ea  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e982ee  4d894308                MOV qword ptr [R11 + 0x8],R8
00e982f2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e982f6  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e982fe  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e98306  4889d1                  MOV RCX,RDX
00e98309  bf02000000              MOV EDI,0x2
00e9830e  4889fe                  MOV RSI,RDI
00e98311  e88a3be8ff              CALL 0x00d1bea0
00e98316  31c0                    XOR EAX,EAX
00e98318  31db                    XOR EBX,EBX
00e9831a  4881c458020000          ADD RSP,0x258
00e98321  5d                      POP RBP
00e98322  c3                      RET
00e98323  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00e9832b  4c8b9298000000          MOV R10,qword ptr [RDX + 0x98]
00e98332  488b92a0000000          MOV RDX,qword ptr [RDX + 0xa0]
00e98339  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e9833d  4889c7                  MOV RDI,RAX
00e98340  4889de                  MOV RSI,RBX
00e98343  4989c8                  MOV R8,RCX
00e98346  4531c9                  XOR R9D,R9D
00e98349  4889d0                  MOV RAX,RDX
00e9834c  488b9c24c8030000        MOV RBX,qword ptr [RSP + 0x3c8]
00e98354  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e9835c  41ffd2                  CALL R10
00e9835f  90                      NOP
00e98360  4885ff                  TEST RDI,RDI
00e98363  0f851e020000            JNZ 0x00e98587
00e98369  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e98371  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e98376  488d3da3d20700          LEA RDI,[0xf15620]
00e9837d  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e98385  e8763068ff              CALL 0x0051b400
00e9838a  4885c0                  TEST RAX,RAX
00e9838d  0f8554010000            JNZ 0x00e984e7
00e98393  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e9839b  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e983a0  0f84a0000000            JZ 0x00e98446
00e983a6  488d05b3dd1100          LEA RAX,[0xfb6160]
00e983ad  e8ce9f57ff              CALL 0x00412380
00e983b2  48c70000000000          MOV qword ptr [RAX],0x0
00e983b9  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e983c1  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e983c6  0f8639050000            JBE 0x00e98905
00e983cc  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e983d4  488b11                  MOV RDX,qword ptr [RCX]
00e983d7  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e983db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e983e0  4d85c0                  TEST R8,R8
00e983e3  7458                    JZ 0x00e9843d
00e983e5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e983e9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e983ed  4181f9b8cd7807          CMP R9D,0x778cdb8
00e983f4  742f                    JZ 0x00e98425
00e983f6  4181f976de990d          CMP R9D,0xd99de76
00e983fd  753e                    JNZ 0x00e9843d
00e983ff  4c8d0dda1b0900          LEA R9,[0xf29fe0]
00e98406  4d39c8                  CMP R8,R9
00e98409  7532                    JNZ 0x00e9843d
00e9840b  4c8b02                  MOV R8,qword ptr [RDX]
00e9840e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e98412  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e9841a  31c9                    XOR ECX,ECX
00e9841c  31db                    XOR EBX,EBX
00e9841e  31f6                    XOR ESI,ESI
00e98420  e9db020000              JMP 0x00e98700
00e98425  488d3594200a00          LEA RSI,[0xf3a4c0]
00e9842c  4939f0                  CMP R8,RSI
00e9842f  750c                    JNZ 0x00e9843d
00e98431  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e98435  488b12                  MOV RDX,qword ptr [RDX]
00e98438  e957010000              JMP 0x00e98594
00e9843d  31ff                    XOR EDI,EDI
00e9843f  31d2                    XOR EDX,EDX
00e98441  e94e010000              JMP 0x00e98594
00e98446  488d05d33e0b00          LEA RAX,[0xf4c320]
00e9844d  e82e9f57ff              CALL 0x00412380
00e98452  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e9845a  488d0d5f200a00          LEA RCX,[0xf3a4c0]
00e98461  488908                  MOV qword ptr [RAX],RCX
00e98464  488d155597c500          LEA RDX,[0x1af1bc0]
00e9846b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9846f  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e98477  31c0                    XOR EAX,EAX
00e98479  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e9847e  6690                    NOP
00e98480  e87b135cff              CALL 0x00459800
00e98485  e8967857ff              CALL 0x0040fd20
00e9848a  488d0d2f200a00          LEA RCX,[0xf3a4c0]
00e98491  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e98499  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9849d  833d3c11400100          CMP dword ptr [0x022995e0],0x0
00e984a4  7410                    JZ 0x00e984b6
00e984a6  e815b85dff              CALL 0x00473cc0
00e984ab  498903                  MOV qword ptr [R11],RAX
00e984ae  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e984b2  4d894308                MOV qword ptr [R11 + 0x8],R8
00e984b6  48894218                MOV qword ptr [RDX + 0x18],RAX
00e984ba  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e984c2  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e984ca  4889d1                  MOV RCX,RDX
00e984cd  bf02000000              MOV EDI,0x2
00e984d2  4889fe                  MOV RSI,RDI
00e984d5  e8c639e8ff              CALL 0x00d1bea0
00e984da  31c0                    XOR EAX,EAX
00e984dc  31db                    XOR EBX,EBX
00e984de  4881c458020000          ADD RSP,0x258
00e984e5  5d                      POP RBP
00e984e6  c3                      RET
00e984e7  488d05323e0b00          LEA RAX,[0xf4c320]
00e984ee  e88d9e57ff              CALL 0x00412380
00e984f3  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e984fb  488d0dbe1f0a00          LEA RCX,[0xf3a4c0]
00e98502  488908                  MOV qword ptr [RAX],RCX
00e98505  488d158496c500          LEA RDX,[0x1af1b90]
00e9850c  48895008                MOV qword ptr [RAX + 0x8],RDX
00e98510  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e98518  31c0                    XOR EAX,EAX
00e9851a  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e9851f  90                      NOP
00e98520  e8db125cff              CALL 0x00459800
00e98525  e8f67757ff              CALL 0x0040fd20
00e9852a  488d0d8f1f0a00          LEA RCX,[0xf3a4c0]
00e98531  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e98539  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9853d  833d9c10400100          CMP dword ptr [0x022995e0],0x0
00e98544  7410                    JZ 0x00e98556
00e98546  e875b75dff              CALL 0x00473cc0
00e9854b  498903                  MOV qword ptr [R11],RAX
00e9854e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e98552  4d894308                MOV qword ptr [R11 + 0x8],R8
00e98556  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9855a  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e98562  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e9856a  4889d1                  MOV RCX,RDX
00e9856d  bf02000000              MOV EDI,0x2
00e98572  4889fe                  MOV RSI,RDI
00e98575  e82639e8ff              CALL 0x00d1bea0
00e9857a  31c0                    XOR EAX,EAX
00e9857c  31db                    XOR EBX,EBX
00e9857e  4881c458020000          ADD RSP,0x258
00e98585  5d                      POP RBP
00e98586  c3                      RET
00e98587  31c0                    XOR EAX,EAX
00e98589  31db                    XOR EBX,EBX
00e9858b  4881c458020000          ADD RSP,0x258
00e98592  5d                      POP RBP
00e98593  c3                      RET
00e98594  31c0                    XOR EAX,EAX
00e98596  4889d3                  MOV RBX,RDX
00e98599  4889f9                  MOV RCX,RDI
00e9859c  0f1f4000                NOP dword ptr [RAX]
00e985a0  e81b145cff              CALL 0x004599c0
00e985a5  488d3df4010900          LEA RDI,[0xf287a0]
00e985ac  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00e985b4  e8472e68ff              CALL 0x0051b400
00e985b9  0f1f8000000000          NOP dword ptr [RAX]
00e985c0  4885c0                  TEST RAX,RAX
00e985c3  0f849f000000            JZ 0x00e98668
00e985c9  488d05503d0b00          LEA RAX,[0xf4c320]
00e985d0  e8ab9d57ff              CALL 0x00412380
00e985d5  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e985dd  488d0ddc1e0a00          LEA RCX,[0xf3a4c0]
00e985e4  488908                  MOV qword ptr [RAX],RCX
00e985e7  488d15b295c500          LEA RDX,[0x1af1ba0]
00e985ee  48895008                MOV qword ptr [RAX + 0x8],RDX
00e985f2  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e985fa  31c0                    XOR EAX,EAX
00e985fc  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e98601  e8fa115cff              CALL 0x00459800
00e98606  e8157757ff              CALL 0x0040fd20
00e9860b  488d0dae1e0a00          LEA RCX,[0xf3a4c0]
00e98612  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e9861a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9861e  833dbb0f400100          CMP dword ptr [0x022995e0],0x0
00e98625  7410                    JZ 0x00e98637
00e98627  e894b65dff              CALL 0x00473cc0
00e9862c  498903                  MOV qword ptr [R11],RAX
00e9862f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e98633  4d894308                MOV qword ptr [R11 + 0x8],R8
00e98637  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9863b  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e98643  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e9864b  4889d1                  MOV RCX,RDX
00e9864e  bf02000000              MOV EDI,0x2
00e98653  4889fe                  MOV RSI,RDI
00e98656  e84538e8ff              CALL 0x00d1bea0
00e9865b  31c0                    XOR EAX,EAX
00e9865d  31db                    XOR EBX,EBX
00e9865f  4881c458020000          ADD RSP,0x258
00e98666  5d                      POP RBP
00e98667  c3                      RET
00e98668  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e98670  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e98678  e843eee7ff              CALL 0x00d174c0
00e9867d  0f1f00                  NOP dword ptr [RAX]
00e98680  84c0                    TEST AL,AL
00e98682  740a                    JZ 0x00e9868e
00e98684  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e9868c  eb53                    JMP 0x00e986e1
00e9868e  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e98696  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e9869a  4885db                  TEST RBX,RBX
00e9869d  7442                    JZ 0x00e986e1
00e9869f  488b01                  MOV RAX,qword ptr [RCX]
00e986a2  e8797657ff              CALL 0x0040fd20
00e986a7  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e986af  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e986b6  488d1d709c2700          LEA RBX,[0x111232d]
00e986bd  488d3dfc1d0a00          LEA RDI,[0xf3a4c0]
00e986c4  4889c6                  MOV RSI,RAX
00e986c7  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e986cf  4889ca                  MOV RDX,RCX
00e986d2  b91f000000              MOV ECX,0x1f
00e986d7  ffd2                    CALL RDX
00e986d9  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e986e1  488b01                  MOV RAX,qword ptr [RCX]
00e986e4  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e986e8  4881c458020000          ADD RSP,0x258
00e986ef  5d                      POP RBP
00e986f0  c3                      RET
00e986f1  4983c010                ADD R8,0x10
00e986f5  48ffc1                  INC RCX
00e986f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e98700  4839d1                  CMP RCX,RDX
00e98703  0f8d28010000            JGE 0x00e98831
00e98709  4d8b08                  MOV R9,qword ptr [R8]
00e9870c  4d85c9                  TEST R9,R9
00e9870f  0f8410010000            JZ 0x00e98825
00e98715  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e9871d  4c89842418010000        MOV qword ptr [RSP + 0x118],R8
00e98725  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e98729  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e9872d  4181fab8cd7807          CMP R10D,0x778cdb8
00e98734  756a                    JNZ 0x00e987a0
00e98736  4c8d15831d0a00          LEA R10,[0xf3a4c0]
00e9873d  0f1f00                  NOP dword ptr [RAX]
00e98740  4d39d1                  CMP R9,R10
00e98743  7546                    JNZ 0x00e9878b
00e98745  498b3b                  MOV RDI,qword ptr [R11]
00e98748  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e9874c  31c0                    XOR EAX,EAX
00e9874e  4889d9                  MOV RCX,RBX
00e98751  4889f3                  MOV RBX,RSI
00e98754  4889d6                  MOV RSI,RDX
00e98757  e8240d5cff              CALL 0x00459480
00e9875c  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e98764  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e9876c  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00e98774  4c8d1585400f00          LEA R10,[0xf8c800]
00e9877b  4889c6                  MOV RSI,RAX
00e9877e  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e98786  e966ffffff              JMP 0x00e986f1
00e9878b  4c8d156e400f00          LEA R10,[0xf8c800]
00e98792  e95affffff              JMP 0x00e986f1
00e987a0  4181faa495a138          CMP R10D,0x38a195a4
00e987a7  756c                    JNZ 0x00e98815
00e987a9  4c8d1550400f00          LEA R10,[0xf8c800]
00e987b0  4d39d1                  CMP R9,R10
00e987b3  0f8538ffffff            JNZ 0x00e986f1
00e987b9  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e987be  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00e987c6  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e987ce  488d7fe0                LEA RDI,[RDI + -0x20]
00e987d2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e987db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e987e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e987e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e987ea  e89cbb5dff              CALL 0x0047438b
00e987ef  488b6d00                MOV RBP,qword ptr [RBP]
00e987f3  4c89d0                  MOV RAX,R10
00e987f6  4c89db                  MOV RBX,R11
00e987f9  488d8c2488010000        LEA RCX,[RSP + 0x188]
00e98801  e8bab957ff              CALL 0x004141c0
00e98806  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e9880b  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e98813  eb54                    JMP 0x00e98869
00e98815  4c8d15e43f0f00          LEA R10,[0xf8c800]
00e9881c  0f1f4000                NOP dword ptr [RAX]
00e98820  e9ccfeffff              JMP 0x00e986f1
00e98825  4c8d15d43f0f00          LEA R10,[0xf8c800]
00e9882c  e9c0feffff              JMP 0x00e986f1
00e98831  4889df                  MOV RDI,RBX
00e98834  4889f2                  MOV RDX,RSI
00e98837  e958fdffff              JMP 0x00e98594
00e9883c  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00e98844  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e9884c  488d842488010000        LEA RAX,[RSP + 0x188]
00e98854  e807bc57ff              CALL 0x00414460
00e98859  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e98861  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e98869  4883bc248801000000      CMP qword ptr [RSP + 0x188],0x0
00e98872  745e                    JZ 0x00e988d2
00e98874  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e9887c  4c8b02                  MOV R8,qword ptr [RDX]
00e9887f  90                      NOP
00e98880  4d85c0                  TEST R8,R8
00e98883  7442                    JZ 0x00e988c7
00e98885  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9888d  7526                    JNZ 0x00e988b5
00e9888f  4c8d0d2a1c0a00          LEA R9,[0xf3a4c0]
00e98896  4d39c8                  CMP R8,R9
00e98899  7521                    JNZ 0x00e988bc
00e9889b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9889f  488b3a                  MOV RDI,qword ptr [RDX]
00e988a2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e988a6  4889cb                  MOV RBX,RCX
00e988a9  4889c1                  MOV RCX,RAX
00e988ac  31c0                    XOR EAX,EAX
00e988ae  e8cd0b5cff              CALL 0x00459480
00e988b3  eb87                    JMP 0x00e9883c
00e988b5  4c8d0d041c0a00          LEA R9,[0xf3a4c0]
00e988bc  4889c3                  MOV RBX,RAX
00e988bf  4889c8                  MOV RAX,RCX
00e988c2  e975ffffff              JMP 0x00e9883c
00e988c7  4889c3                  MOV RBX,RAX
00e988ca  4889c8                  MOV RAX,RCX
00e988cd  e96affffff              JMP 0x00e9883c
00e988d2  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e988da  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00e988e2  4c8d15173f0f00          LEA R10,[0xf8c800]
00e988e9  4889c3                  MOV RBX,RAX
00e988ec  4889ce                  MOV RSI,RCX
00e988ef  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e988f7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e988ff  90                      NOP
00e98900  e9ecfdffff              JMP 0x00e986f1
00e98905  31c0                    XOR EAX,EAX
00e98907  4889c1                  MOV RCX,RAX
00e9890a  e851b75dff              CALL 0x00474060
00e9890f  b801000000              MOV EAX,0x1
00e98914  31c9                    XOR ECX,ECX
00e98916  e805b85dff              CALL 0x00474120
00e9891b  31c0                    XOR EAX,EAX
00e9891d  4c89db                  MOV RBX,R11
00e98920  4c89e1                  MOV RCX,R12
00e98923  488d3d8dcd2500          LEA RDI,[0x10f56b7]
00e9892a  4989f0                  MOV R8,RSI
00e9892d  4d89f9                  MOV R9,R15
00e98930  be08000000              MOV ESI,0x8
00e98935  e8e60b5cff              CALL 0x00459520
00e9893a  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e9893f  48ffc2                  INC RDX
00e98942  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e98947  4839d1                  CMP RCX,RDX
00e9894a  720a                    JC 0x00e98956
00e9894c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e98954  eb3c                    JMP 0x00e98992
00e98956  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e9895e  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e98963  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9896b  4889d3                  MOV RBX,RDX
00e9896e  bf01000000              MOV EDI,0x1
00e98973  488d35461b0a00          LEA RSI,[0xf3a4c0]
00e9897a  e861cd5bff              CALL 0x004556e0
00e9897f  4889c6                  MOV RSI,RAX
00e98982  4889da                  MOV RDX,RBX
00e98985  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e9898d  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e98992  4c8d52ff                LEA R10,[RDX + -0x1]
00e98996  49c1e204                SHL R10,0x4
00e9899a  4a895c1608              MOV qword ptr [RSI + R10*0x1 + 0x8],RBX
00e9899f  833d3a0c400100          CMP dword ptr [0x022995e0],0x0
00e989a6  7410                    JZ 0x00e989b8
00e989a8  e813b35dff              CALL 0x00473cc0
00e989ad  498903                  MOV qword ptr [R11],RAX
00e989b0  4e8b2416                MOV R12,qword ptr [RSI + R10*0x1]
00e989b4  4d896308                MOV qword ptr [R11 + 0x8],R12
00e989b8  4a890416                MOV qword ptr [RSI + R10*0x1],RAX
00e989bc  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e989c4  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e989cc  49bd617373697374616e    MOV R13,0x6e61747369737361
00e989d6  4531e4                  XOR R12D,R12D
00e989d9  4531db                  XOR R11D,R11D
00e989dc  4989c8                  MOV R8,RCX
00e989df  4989d2                  MOV R10,RDX
00e989e2  4989f1                  MOV R9,RSI
00e989e5  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e989ed  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e989f5  e93ef3ffff              JMP 0x00e97d38
00e989fa  4983c710                ADD R15,0x10
00e989fe  48ffc7                  INC RDI
00e98a01  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e98a06  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e98a0e  4839f7                  CMP RDI,RSI
00e98a11  0f8d47010000            JGE 0x00e98b5e
00e98a17  498b07                  MOV RAX,qword ptr [R15]
00e98a1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e98a20  4885c0                  TEST RAX,RAX
00e98a23  0f842b010000            JZ 0x00e98b54
00e98a29  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00e98a31  4c89bc24e0000000        MOV qword ptr [RSP + 0xe0],R15
00e98a39  448b6810                MOV R13D,dword ptr [RAX + 0x10]
00e98a3d  498b5708                MOV RDX,qword ptr [R15 + 0x8]
00e98a41  4181fdb8cd7807          CMP R13D,0x778cdb8
00e98a48  0f859a000000            JNZ 0x00e98ae8
00e98a4e  4c8d2d6b1a0a00          LEA R13,[0xf3a4c0]
00e98a55  4c39e8                  CMP RAX,R13
00e98a58  0f8581000000            JNZ 0x00e98adf
00e98a5e  488b3a                  MOV RDI,qword ptr [RDX]
00e98a61  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e98a65  31c0                    XOR EAX,EAX
00e98a67  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e98a6f  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e98a74  e8070a5cff              CALL 0x00459480
00e98a79  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e98a81  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98a89  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e98a91  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00e98a99  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e98a9e  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e98aa6  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e98aab  4c8b9c24a8000000        MOV R11,qword ptr [RSP + 0xa8]
00e98ab3  4c8b642440              MOV R12,qword ptr [RSP + 0x40]
00e98ab8  4c8d2d21150900          LEA R13,[0xf29fe0]
00e98abf  4c8bbc24e0000000        MOV R15,qword ptr [RSP + 0xe0]
00e98ac7  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e98acf  4889d8                  MOV RAX,RBX
00e98ad2  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e98ada  e91bffffff              JMP 0x00e989fa
00e98adf  4c8d2d1a3d0f00          LEA R13,[0xf8c800]
00e98ae6  eb5d                    JMP 0x00e98b45
00e98ae8  4181fda495a138          CMP R13D,0x38a195a4
00e98aef  754d                    JNZ 0x00e98b3e
00e98af1  4c8d2d083d0f00          LEA R13,[0xf8c800]
00e98af8  4c39e8                  CMP RAX,R13
00e98afb  7548                    JNZ 0x00e98b45
00e98afd  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e98b05  488d7fe0                LEA RDI,[RDI + -0x20]
00e98b09  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e98b0e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e98b13  e873b85dff              CALL 0x0047438b
00e98b18  488b6d00                MOV RBP,qword ptr [RBP]
00e98b1c  4c89e8                  MOV RAX,R13
00e98b1f  4889d3                  MOV RBX,RDX
00e98b22  488d8c2488010000        LEA RCX,[RSP + 0x188]
00e98b2a  e891b657ff              CALL 0x004141c0
00e98b2f  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e98b34  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e98b3c  eb59                    JMP 0x00e98b97
00e98b3e  4c8d2dbb3c0f00          LEA R13,[0xf8c800]
00e98b45  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98b4d  4c8d2d8c140900          LEA R13,[0xf29fe0]
00e98b54  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e98b59  e99cfeffff              JMP 0x00e989fa
00e98b5e  4c8b7c2460              MOV R15,qword ptr [RSP + 0x60]
00e98b63  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e98b6b  e9abfdffff              JMP 0x00e9891b
00e98b70  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e98b75  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e98b7d  488d842488010000        LEA RAX,[RSP + 0x188]
00e98b85  e8d6b857ff              CALL 0x00414460
00e98b8a  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e98b8f  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e98b97  4883bc248801000000      CMP qword ptr [RSP + 0x188],0x0
00e98ba0  7463                    JZ 0x00e98c05
00e98ba2  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e98baa  4c8b02                  MOV R8,qword ptr [RDX]
00e98bad  4d85c0                  TEST R8,R8
00e98bb0  7447                    JZ 0x00e98bf9
00e98bb2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e98bba  752b                    JNZ 0x00e98be7
00e98bbc  4c8d0dfd180a00          LEA R9,[0xf3a4c0]
00e98bc3  4d39c8                  CMP R8,R9
00e98bc6  7526                    JNZ 0x00e98bee
00e98bc8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e98bcc  488b3a                  MOV RDI,qword ptr [RDX]
00e98bcf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e98bd3  4889cb                  MOV RBX,RCX
00e98bd6  4889c1                  MOV RCX,RAX
00e98bd9  31c0                    XOR EAX,EAX
00e98bdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e98be0  e89b085cff              CALL 0x00459480
00e98be5  eb89                    JMP 0x00e98b70
00e98be7  4c8d0dd2180a00          LEA R9,[0xf3a4c0]
00e98bee  4889c3                  MOV RBX,RAX
00e98bf1  4889c8                  MOV RAX,RCX
00e98bf4  e977ffffff              JMP 0x00e98b70
00e98bf9  4889c3                  MOV RBX,RAX
00e98bfc  4889c8                  MOV RAX,RCX
00e98bff  90                      NOP
00e98c00  e96bffffff              JMP 0x00e98b70
00e98c05  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98c0d  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e98c15  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e98c1d  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00e98c25  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e98c2a  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e98c32  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e98c37  4c8b9c24a8000000        MOV R11,qword ptr [RSP + 0xa8]
00e98c3f  4c8b642440              MOV R12,qword ptr [RSP + 0x40]
00e98c44  4c8d2d95130900          LEA R13,[0xf29fe0]
00e98c4b  4c8bbc24e0000000        MOV R15,qword ptr [RSP + 0xe0]
00e98c53  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e98c5b  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e98c63  e992fdffff              JMP 0x00e989fa
00e98c68  31c0                    XOR EAX,EAX
00e98c6a  488d1dd7982500          LEA RBX,[0x10f2548]
00e98c71  b906000000              MOV ECX,0x6
00e98c76  4c89ef                  MOV RDI,R13
00e98c79  4c89de                  MOV RSI,R11
00e98c7c  0f1f4000                NOP dword ptr [RAX]
00e98c80  e8fb075cff              CALL 0x00459480
00e98c85  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e98c8d  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98c95  49bd617373697374616e    MOV R13,0x6e61747369737361
00e98c9f  4989dc                  MOV R12,RBX
00e98ca2  4989c3                  MOV R11,RAX
00e98ca5  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e98caa  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e98caf  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e98cb7  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e98cbf  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e98cc7  e96cf0ffff              JMP 0x00e97d38
00e98ccc  4983c310                ADD R11,0x10
00e98cd0  48ffc6                  INC RSI
00e98cd3  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e98cdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e98ce0  4c39ee                  CMP RSI,R13
00e98ce3  0f8d47010000            JGE 0x00e98e30
00e98ce9  498b03                  MOV RAX,qword ptr [R11]
00e98cec  4885c0                  TEST RAX,RAX
00e98cef  74db                    JZ 0x00e98ccc
00e98cf1  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00e98cf9  4c899c24e0000000        MOV qword ptr [RSP + 0xe0],R11
00e98d01  448b6010                MOV R12D,dword ptr [RAX + 0x10]
00e98d05  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e98d09  4181fcb8cd7807          CMP R12D,0x778cdb8
00e98d10  0f858a000000            JNZ 0x00e98da0
00e98d16  4c8d25a3170a00          LEA R12,[0xf3a4c0]
00e98d1d  0f1f00                  NOP dword ptr [RAX]
00e98d20  4c39e0                  CMP RAX,R12
00e98d23  756b                    JNZ 0x00e98d90
00e98d25  4c8b02                  MOV R8,qword ptr [RDX]
00e98d28  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e98d2c  31c0                    XOR EAX,EAX
00e98d2e  4c89fb                  MOV RBX,R15
00e98d31  4889f9                  MOV RCX,RDI
00e98d34  4c89c7                  MOV RDI,R8
00e98d37  e844075cff              CALL 0x00459480
00e98d3c  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e98d44  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98d4c  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e98d54  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e98d59  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e98d61  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e98d66  4c8b9c24e0000000        MOV R11,qword ptr [RSP + 0xe0]
00e98d6e  4c8d256b120900          LEA R12,[0xf29fe0]
00e98d75  4c8bac2490000000        MOV R13,qword ptr [RSP + 0x90]
00e98d7d  4889df                  MOV RDI,RBX
00e98d80  4989c7                  MOV R15,RAX
00e98d83  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e98d8b  e93cffffff              JMP 0x00e98ccc
00e98d90  4c8d25693a0f00          LEA R12,[0xf8c800]
00e98d97  e980000000              JMP 0x00e98e1c
00e98da0  4181fca495a138          CMP R12D,0x38a195a4
00e98da7  756c                    JNZ 0x00e98e15
00e98da9  4c8d25503a0f00          LEA R12,[0xf8c800]
00e98db0  4c39e0                  CMP RAX,R12
00e98db3  7567                    JNZ 0x00e98e1c
00e98db5  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00e98dba  4c89bc24d0000000        MOV qword ptr [RSP + 0xd0],R15
00e98dc2  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e98dca  488d7fe0                LEA RDI,[RDI + -0x20]
00e98dce  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e98dd7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e98de0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e98de5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e98dea  e89cb55dff              CALL 0x0047438b
00e98def  488b6d00                MOV RBP,qword ptr [RBP]
00e98df3  4c89e0                  MOV RAX,R12
00e98df6  4889d3                  MOV RBX,RDX
00e98df9  488d8c2488010000        LEA RCX,[RSP + 0x188]
00e98e01  e8bab357ff              CALL 0x004141c0
00e98e06  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e98e0b  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e98e13  eb53                    JMP 0x00e98e68
00e98e15  4c8d25e4390f00          LEA R12,[0xf8c800]
00e98e1c  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98e24  4c8d25b5110900          LEA R12,[0xf29fe0]
00e98e2b  e99cfeffff              JMP 0x00e98ccc
00e98e30  4989fb                  MOV R11,RDI
00e98e33  4d89fd                  MOV R13,R15
00e98e36  e92dfeffff              JMP 0x00e98c68
00e98e3b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e98e43  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e98e4b  488d842488010000        LEA RAX,[RSP + 0x188]
00e98e53  e808b657ff              CALL 0x00414460
00e98e58  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e98e60  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e98e68  4883bc248801000000      CMP qword ptr [RSP + 0x188],0x0
00e98e71  745f                    JZ 0x00e98ed2
00e98e73  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e98e7b  4c8b02                  MOV R8,qword ptr [RDX]
00e98e7e  6690                    NOP
00e98e80  4d85c0                  TEST R8,R8
00e98e83  7442                    JZ 0x00e98ec7
00e98e85  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e98e8d  7526                    JNZ 0x00e98eb5
00e98e8f  4c8d0d2a160a00          LEA R9,[0xf3a4c0]
00e98e96  4d39c8                  CMP R8,R9
00e98e99  7521                    JNZ 0x00e98ebc
00e98e9b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e98e9f  488b3a                  MOV RDI,qword ptr [RDX]
00e98ea2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e98ea6  4889cb                  MOV RBX,RCX
00e98ea9  4889c1                  MOV RCX,RAX
00e98eac  31c0                    XOR EAX,EAX
00e98eae  e8cd055cff              CALL 0x00459480
00e98eb3  eb86                    JMP 0x00e98e3b
00e98eb5  4c8d0d04160a00          LEA R9,[0xf3a4c0]
00e98ebc  4889c3                  MOV RBX,RAX
00e98ebf  4889c8                  MOV RAX,RCX
00e98ec2  e974ffffff              JMP 0x00e98e3b
00e98ec7  4889c3                  MOV RBX,RAX
00e98eca  4889c8                  MOV RAX,RCX
00e98ecd  e969ffffff              JMP 0x00e98e3b
00e98ed2  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e98eda  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e98ee2  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e98eea  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e98eef  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e98ef7  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e98efc  4c8b9c24e0000000        MOV R11,qword ptr [RSP + 0xe0]
00e98f04  4c8d25d5100900          LEA R12,[0xf29fe0]
00e98f0b  4c8bac2490000000        MOV R13,qword ptr [RSP + 0x90]
00e98f13  4889c7                  MOV RDI,RAX
00e98f16  4989cf                  MOV R15,RCX
00e98f19  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e98f21  e9a6fdffff              JMP 0x00e98ccc
00e98f26  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e98f2e  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e98f36  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e98f3e  6690                    NOP
00e98f40  e89b8e5dff              CALL 0x00471de0
00e98f45  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e98f4d  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e98f55  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e98f5d  0f1f00                  NOP dword ptr [RAX]
00e98f60  e95bedffff              JMP 0x00e97cc0
