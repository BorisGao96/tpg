// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).Check
// function_id: FUNC-0xd47ac0
// entry: 0xd47ac0  body_end(excl): 0xd48944
// instructions: 697

00d47ac0  4c8da42460fdffff        LEA R12,[RSP + -0x2a0]
00d47ac8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d47acc  0f86200e0000            JBE 0x00d488f2
00d47ad2  55                      PUSH RBP
00d47ad3  4889e5                  MOV RBP,RSP
00d47ad6  4881ec18030000          SUB RSP,0x318
00d47add  4889bc2440030000        MOV qword ptr [RSP + 0x340],RDI
00d47ae5  66440fd6bc2410030000    MOVQ qword ptr [RSP + 0x310],XMM15
00d47aef  4c898c2458030000        MOV qword ptr [RSP + 0x358],R9
00d47af7  48898c2438030000        MOV qword ptr [RSP + 0x338],RCX
00d47aff  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00d47b07  4c89842450030000        MOV qword ptr [RSP + 0x350],R8
00d47b0f  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d47b14  c644244600              MOV byte ptr [RSP + 0x46],0x0
00d47b19  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d47b22  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d47b2b  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d47b34  4983f906                CMP R9,0x6
00d47b38  7523                    JNZ 0x00d47b5d
00d47b3a  418138616e7377          CMP dword ptr [R8],0x77736e61
00d47b41  751a                    JNZ 0x00d47b5d
00d47b43  66418178046572          CMP word ptr [R8 + 0x4],0x7265
00d47b4a  7511                    JNZ 0x00d47b5d
00d47b4c  4889f8                  MOV RAX,RDI
00d47b4f  4889f3                  MOV RBX,RSI
00d47b52  e849520000              CALL 0x00d4cda0
00d47b57  4889c7                  MOV RDI,RAX
00d47b5a  4889de                  MOV RSI,RBX
00d47b5d  4889742458              MOV qword ptr [RSP + 0x58],RSI
00d47b62  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00d47b6a  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00d47b73  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00d47b7c  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00d47b85  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00d47b8d  488d7fd0                LEA RDI,[RDI + -0x30]
00d47b91  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d47b9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d47ba0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d47ba5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d47baa  e885c772ff              CALL 0x00474334
00d47baf  488b6d00                MOV RBP,qword ptr [RBP]
00d47bb3  488d8c24c0010000        LEA RCX,[RSP + 0x1c0]
00d47bbb  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00d47bc3  e8382a71ff              CALL 0x0045a600
00d47bc8  8984249c010000          MOV dword ptr [RSP + 0x19c],EAX
00d47bcf  90                      NOP
00d47bd0  488d05e92d3000          LEA RAX,[0x104a9c0]
00d47bd7  488d9c2490010000        LEA RBX,[RSP + 0x190]
00d47bdf  488d0d741e3a00          LEA RCX,[0x10e9a5a]
00d47be6  bf03000000              MOV EDI,0x3
00d47beb  e870026dff              CALL 0x00417e60
00d47bf0  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d47bf4  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47bf8  48ffc3                  INC RBX
00d47bfb  488b10                  MOV RDX,qword ptr [RAX]
00d47bfe  6690                    NOP
00d47c00  4839d9                  CMP RCX,RBX
00d47c03  7350                    JNC 0x00d47c55
00d47c05  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d47c0d  4889d0                  MOV RAX,RDX
00d47c10  bf01000000              MOV EDI,0x1
00d47c15  488d35a4281f00          LEA RSI,[0xf3a4c0]
00d47c1c  0f1f4000                NOP dword ptr [RAX]
00d47c20  e8bbda70ff              CALL 0x004556e0
00d47c25  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d47c2d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d47c31  833da819550100          CMP dword ptr [0x022995e0],0x0
00d47c38  740f                    JZ 0x00d47c49
00d47c3a  e881c072ff              CALL 0x00473cc0
00d47c3f  498903                  MOV qword ptr [R11],RAX
00d47c42  488b32                  MOV RSI,qword ptr [RDX]
00d47c45  49897308                MOV qword ptr [R11 + 0x8],RSI
00d47c49  488902                  MOV qword ptr [RDX],RAX
00d47c4c  4889c1                  MOV RCX,RAX
00d47c4f  4889d0                  MOV RAX,RDX
00d47c52  4889ca                  MOV RDX,RCX
00d47c55  48895808                MOV qword ptr [RAX + 0x8],RBX
00d47c59  488d73ff                LEA RSI,[RBX + -0x1]
00d47c5d  48c1e604                SHL RSI,0x4
00d47c61  48c744320807000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x7
00d47c6a  833d6f19550100          CMP dword ptr [0x022995e0],0x0
00d47c71  740c                    JZ 0x00d47c7f
00d47c73  4c8b0416                MOV R8,qword ptr [RSI + RDX*0x1]
00d47c77  e824c072ff              CALL 0x00473ca0
00d47c7c  4d8903                  MOV qword ptr [R11],R8
00d47c7f  4c8d0519ca3a00          LEA R8,[0x10f469f]
00d47c86  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d47c8a  90                      NOP
00d47c8b  488d052e2d3000          LEA RAX,[0x104a9c0]
00d47c92  488d9c2490010000        LEA RBX,[RSP + 0x190]
00d47c9a  488d0d451f3a00          LEA RCX,[0x10e9be6]
00d47ca1  bf03000000              MOV EDI,0x3
00d47ca6  e8b5016dff              CALL 0x00417e60
00d47cab  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d47caf  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47cb3  48ffc3                  INC RBX
00d47cb6  488b10                  MOV RDX,qword ptr [RAX]
00d47cb9  4839d9                  CMP RCX,RBX
00d47cbc  734c                    JNC 0x00d47d0a
00d47cbe  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d47cc6  4889d0                  MOV RAX,RDX
00d47cc9  bf01000000              MOV EDI,0x1
00d47cce  488d35eb271f00          LEA RSI,[0xf3a4c0]
00d47cd5  e806da70ff              CALL 0x004556e0
00d47cda  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d47ce2  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d47ce6  833df318550100          CMP dword ptr [0x022995e0],0x0
00d47ced  740f                    JZ 0x00d47cfe
00d47cef  e8ccbf72ff              CALL 0x00473cc0
00d47cf4  498903                  MOV qword ptr [R11],RAX
00d47cf7  488b32                  MOV RSI,qword ptr [RDX]
00d47cfa  49897308                MOV qword ptr [R11 + 0x8],RSI
00d47cfe  488902                  MOV qword ptr [RDX],RAX
00d47d01  4889c1                  MOV RCX,RAX
00d47d04  4889d0                  MOV RAX,RDX
00d47d07  4889ca                  MOV RDX,RCX
00d47d0a  48895808                MOV qword ptr [RAX + 0x8],RBX
00d47d0e  488d73ff                LEA RSI,[RBX + -0x1]
00d47d12  48c1e604                SHL RSI,0x4
00d47d16  48c74432080b000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0xb
00d47d1f  833dba18550100          CMP dword ptr [0x022995e0],0x0
00d47d26  740c                    JZ 0x00d47d34
00d47d28  4c8b0416                MOV R8,qword ptr [RSI + RDX*0x1]
00d47d2c  e86fbf72ff              CALL 0x00473ca0
00d47d31  4d8903                  MOV qword ptr [R11],R8
00d47d34  4c8d05de193b00          LEA R8,[0x10f9719]
00d47d3b  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d47d3f  488d057a2c3000          LEA RAX,[0x104a9c0]
00d47d46  488d9c2490010000        LEA RBX,[RSP + 0x190]
00d47d4e  488d0d8bc53a00          LEA RCX,[0x10f42e0]
00d47d55  bf07000000              MOV EDI,0x7
00d47d5a  e801016dff              CALL 0x00417e60
00d47d5f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d47d63  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47d67  48ffc3                  INC RBX
00d47d6a  488b10                  MOV RDX,qword ptr [RAX]
00d47d6d  4839d9                  CMP RCX,RBX
00d47d70  734c                    JNC 0x00d47dbe
00d47d72  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d47d7a  4889d0                  MOV RAX,RDX
00d47d7d  bf01000000              MOV EDI,0x1
00d47d82  488d3537271f00          LEA RSI,[0xf3a4c0]
00d47d89  e852d970ff              CALL 0x004556e0
00d47d8e  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d47d96  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d47d9a  833d3f18550100          CMP dword ptr [0x022995e0],0x0
00d47da1  740f                    JZ 0x00d47db2
00d47da3  e818bf72ff              CALL 0x00473cc0
00d47da8  498903                  MOV qword ptr [R11],RAX
00d47dab  488b0a                  MOV RCX,qword ptr [RDX]
00d47dae  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d47db2  488902                  MOV qword ptr [RDX],RAX
00d47db5  4889c1                  MOV RCX,RAX
00d47db8  4889d0                  MOV RAX,RDX
00d47dbb  4889ca                  MOV RDX,RCX
00d47dbe  48895808                MOV qword ptr [RAX + 0x8],RBX
00d47dc2  488d4bff                LEA RCX,[RBX + -0x1]
00d47dc6  48c1e104                SHL RCX,0x4
00d47dca  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d47dcf  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d47dd4  833d0518550100          CMP dword ptr [0x022995e0],0x0
00d47ddb  750a                    JNZ 0x00d47de7
00d47ddd  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00d47de5  eb18                    JMP 0x00d47dff
00d47de7  e8d4be72ff              CALL 0x00473cc0
00d47dec  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00d47df4  49893b                  MOV qword ptr [R11],RDI
00d47df7  4c8b0411                MOV R8,qword ptr [RCX + RDX*0x1]
00d47dfb  4d894308                MOV qword ptr [R11 + 0x8],R8
00d47dff  48893c0a                MOV qword ptr [RDX + RCX*0x1],RDI
00d47e03  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d47e0b  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d47e13  e808f9fcff              CALL 0x00d17720
00d47e18  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d47e20  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d47e25  488d0d5bd83a00          LEA RCX,[0x10f5687]
00d47e2c  bf08000000              MOV EDI,0x8
00d47e31  488d05882b3000          LEA RAX,[0x104a9c0]
00d47e38  488d9c2490010000        LEA RBX,[RSP + 0x190]
00d47e40  e81b006dff              CALL 0x00417e60
00d47e45  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d47e49  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47e4d  48ffc3                  INC RBX
00d47e50  488b10                  MOV RDX,qword ptr [RAX]
00d47e53  4839d9                  CMP RCX,RBX
00d47e56  734c                    JNC 0x00d47ea4
00d47e58  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d47e60  4889d0                  MOV RAX,RDX
00d47e63  bf01000000              MOV EDI,0x1
00d47e68  488d3551261f00          LEA RSI,[0xf3a4c0]
00d47e6f  e86cd870ff              CALL 0x004556e0
00d47e74  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d47e7c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d47e80  833d5917550100          CMP dword ptr [0x022995e0],0x0
00d47e87  740f                    JZ 0x00d47e98
00d47e89  e832be72ff              CALL 0x00473cc0
00d47e8e  498903                  MOV qword ptr [R11],RAX
00d47e91  488b32                  MOV RSI,qword ptr [RDX]
00d47e94  49897308                MOV qword ptr [R11 + 0x8],RSI
00d47e98  488902                  MOV qword ptr [RDX],RAX
00d47e9b  4889c1                  MOV RCX,RAX
00d47e9e  4889d0                  MOV RAX,RDX
00d47ea1  4889ca                  MOV RDX,RCX
00d47ea4  48895808                MOV qword ptr [RAX + 0x8],RBX
00d47ea8  488d73ff                LEA RSI,[RBX + -0x1]
00d47eac  48c1e604                SHL RSI,0x4
00d47eb0  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d47eb5  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d47eba  833d1f17550100          CMP dword ptr [0x022995e0],0x0
00d47ec1  750a                    JNZ 0x00d47ecd
00d47ec3  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00d47ecb  eb18                    JMP 0x00d47ee5
00d47ecd  e8eebd72ff              CALL 0x00473cc0
00d47ed2  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00d47eda  4d8903                  MOV qword ptr [R11],R8
00d47edd  4c8b0c16                MOV R9,qword ptr [RSI + RDX*0x1]
00d47ee1  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d47ee5  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d47ee9  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00d47ef1  4883fa08                CMP RDX,0x8
00d47ef5  0f85d4000000            JNZ 0x00d47fcf
00d47efb  48ba7175657374696f6e    MOV RDX,0x6e6f697473657571
00d47f05  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00d47f0d  483916                  CMP qword ptr [RSI],RDX
00d47f10  0f85b9000000            JNZ 0x00d47fcf
00d47f16  488d05a32a3000          LEA RAX,[0x104a9c0]
00d47f1d  488d9c2490010000        LEA RBX,[RSP + 0x190]
00d47f25  488d0d4e763a00          LEA RCX,[0x10ef57a]
00d47f2c  bf05000000              MOV EDI,0x5
00d47f31  e82aff6cff              CALL 0x00417e60
00d47f36  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d47f3a  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47f3e  48ffc3                  INC RBX
00d47f41  488b10                  MOV RDX,qword ptr [RAX]
00d47f44  4839d9                  CMP RCX,RBX
00d47f47  734c                    JNC 0x00d47f95
00d47f49  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d47f51  4889d0                  MOV RAX,RDX
00d47f54  bf01000000              MOV EDI,0x1
00d47f59  488d3560251f00          LEA RSI,[0xf3a4c0]
00d47f60  e87bd770ff              CALL 0x004556e0
00d47f65  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d47f6d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d47f71  833d6816550100          CMP dword ptr [0x022995e0],0x0
00d47f78  740f                    JZ 0x00d47f89
00d47f7a  e841bd72ff              CALL 0x00473cc0
00d47f7f  498903                  MOV qword ptr [R11],RAX
00d47f82  488b32                  MOV RSI,qword ptr [RDX]
00d47f85  49897308                MOV qword ptr [R11 + 0x8],RSI
00d47f89  488902                  MOV qword ptr [RDX],RAX
00d47f8c  4889c1                  MOV RCX,RAX
00d47f8f  4889d0                  MOV RAX,RDX
00d47f92  4889ca                  MOV RDX,RCX
00d47f95  48895808                MOV qword ptr [RAX + 0x8],RBX
00d47f99  488d73ff                LEA RSI,[RBX + -0x1]
00d47f9d  48c1e604                SHL RSI,0x4
00d47fa1  48c744320809000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x9
00d47faa  833d2f16550100          CMP dword ptr [0x022995e0],0x0
00d47fb1  740c                    JZ 0x00d47fbf
00d47fb3  4c8b0416                MOV R8,qword ptr [RSI + RDX*0x1]
00d47fb7  e8e4bc72ff              CALL 0x00473ca0
00d47fbc  4d8903                  MOV qword ptr [R11],R8
00d47fbf  4c8d0565f03a00          LEA R8,[0x10f702b]
00d47fc6  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d47fca  e9bb000000              JMP 0x00d4808a
00d47fcf  90                      NOP
00d47fd0  488d05e9293000          LEA RAX,[0x104a9c0]
00d47fd7  488d9c2490010000        LEA RBX,[RSP + 0x190]
00d47fdf  488d0d94753a00          LEA RCX,[0x10ef57a]
00d47fe6  bf05000000              MOV EDI,0x5
00d47feb  e870fe6cff              CALL 0x00417e60
00d47ff0  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d47ff4  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47ff8  48ffc3                  INC RBX
00d47ffb  488b10                  MOV RDX,qword ptr [RAX]
00d47ffe  6690                    NOP
00d48000  4839d9                  CMP RCX,RBX
00d48003  7350                    JNC 0x00d48055
00d48005  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d4800d  4889d0                  MOV RAX,RDX
00d48010  bf01000000              MOV EDI,0x1
00d48015  488d35a4241f00          LEA RSI,[0xf3a4c0]
00d4801c  0f1f4000                NOP dword ptr [RAX]
00d48020  e8bbd670ff              CALL 0x004556e0
00d48025  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4802d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48031  833da815550100          CMP dword ptr [0x022995e0],0x0
00d48038  740f                    JZ 0x00d48049
00d4803a  e881bc72ff              CALL 0x00473cc0
00d4803f  498903                  MOV qword ptr [R11],RAX
00d48042  488b32                  MOV RSI,qword ptr [RDX]
00d48045  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48049  488902                  MOV qword ptr [RDX],RAX
00d4804c  4889c1                  MOV RCX,RAX
00d4804f  4889d0                  MOV RAX,RDX
00d48052  4889ca                  MOV RDX,RCX
00d48055  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48059  488d73ff                LEA RSI,[RBX + -0x1]
00d4805d  48c1e604                SHL RSI,0x4
00d48061  48c744320809000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x9
00d4806a  833d6f15550100          CMP dword ptr [0x022995e0],0x0
00d48071  740c                    JZ 0x00d4807f
00d48073  4c8b0416                MOV R8,qword ptr [RSI + RDX*0x1]
00d48077  e824bc72ff              CALL 0x00473ca0
00d4807c  4d8903                  MOV qword ptr [R11],R8
00d4807f  4c8d05b7ef3a00          LEA R8,[0x10f703d]
00d48086  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d4808a  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d48092  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d4809a  488d0d976c3b00          LEA RCX,[0x10fed38]
00d480a1  bf10000000              MOV EDI,0x10
00d480a6  e8b5f6ffff              CALL 0x00d47760
00d480ab  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d480b4  4889d9                  MOV RCX,RBX
00d480b7  488d3d9ac23b00          LEA RDI,[0x1104358]
00d480be  be14000000              MOV ESI,0x14
00d480c3  4889c3                  MOV RBX,RAX
00d480c6  31c0                    XOR EAX,EAX
00d480c8  e8b31371ff              CALL 0x00459480
00d480cd  e84e7c6cff              CALL 0x0040fd20
00d480d2  488d15e7231f00          LEA RDX,[0xf3a4c0]
00d480d9  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d480e1  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d480e9  488d05680f3a00          LEA RAX,[0x10e9058]
00d480f0  bb02000000              MOV EBX,0x2
00d480f5  488d8c2480010000        LEA RCX,[RSP + 0x180]
00d480fd  bf01000000              MOV EDI,0x1
00d48102  4889fe                  MOV RSI,RDI
00d48105  e8b6807bff              CALL 0x005001c0
00d4810a  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d48112  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d4811a  488d05176c3b00          LEA RAX,[0x10fed38]
00d48121  bb10000000              MOV EBX,0x10
00d48126  e8f5f3ffff              CALL 0x00d47520
00d4812b  488d1d8e0c5501          LEA RBX,[0x2298dc0]
00d48132  4889c1                  MOV RCX,RAX
00d48135  488d057486db00          LEA RAX,[0x1b007b0]
00d4813c  0f1f4000                NOP dword ptr [RAX]
00d48140  e81b697fff              CALL 0x0053ea60
00d48145  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00d4814d  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d48152  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d4815a  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d48162  488d358e1d3a00          LEA RSI,[0x10e9ef7]
00d48169  41b804000000            MOV R8D,0x4
00d4816f  e8cc00fcff              CALL 0x00d08240
00d48174  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d4817c  488d842490010000        LEA RAX,[RSP + 0x190]
00d48184  e8776084ff              CALL 0x0058e200
00d48189  e8927b6cff              CALL 0x0040fd20
00d4818e  488d1d2b231f00          LEA RBX,[0xf3a4c0]
00d48195  4889c1                  MOV RCX,RAX
00d48198  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d481a0  e8db03fcff              CALL 0x00d08580
00d481a5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d481ad  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d481b1  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d481b5  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00d481bd  90                      NOP
00d481be  90                      NOP
00d481bf  bb07000000              MOV EBX,0x7
00d481c4  488d05dbc43a00          LEA RAX,[0x10f46a6]
00d481cb  e830919fff              CALL 0x00741300
00d481d0  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d481d8  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d481e0  488d0519562000          LEA RAX,[0xf4d800]
00d481e7  e894a16cff              CALL 0x00412380
00d481ec  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d481f4  48c7400835000000        MOV qword ptr [RAX + 0x8],0x35
00d481fc  488d1500413e00          LEA RDX,[0x112c303]
00d48203  488910                  MOV qword ptr [RAX],RDX
00d48206  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d4820e  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d48216  488bbc2490000000        MOV RDI,qword ptr [RSP + 0x90]
00d4821e  488d053b072f00          LEA RAX,[0x1038960]
00d48225  e836fc6cff              CALL 0x00417e60
00d4822a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d48232  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4823a  833d9f13550100          CMP dword ptr [0x022995e0],0x0
00d48241  750a                    JNZ 0x00d4824d
00d48243  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d4824b  eb17                    JMP 0x00d48264
00d4824d  e86eba72ff              CALL 0x00473cc0
00d48252  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d4825a  49890b                  MOV qword ptr [R11],RCX
00d4825d  488b10                  MOV RDX,qword ptr [RAX]
00d48260  49895308                MOV qword ptr [R11 + 0x8],RDX
00d48264  488908                  MOV qword ptr [RAX],RCX
00d48267  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00d4826f  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d48273  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d48277  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00d4827f  90                      NOP
00d48280  90                      NOP
00d48281  488d0515193b00          LEA RAX,[0x10f9b9d]
00d48288  bb0c000000              MOV EBX,0xc
00d4828d  e86e909fff              CALL 0x00741300
00d48292  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d4829a  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d482a2  488d0557552000          LEA RAX,[0xf4d800]
00d482a9  e8d2a06cff              CALL 0x00412380
00d482ae  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d482b6  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d482be  488d0d00ce3c00          LEA RCX,[0x11150c5]
00d482c5  488908                  MOV qword ptr [RAX],RCX
00d482c8  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d482d0  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d482d8  488bbc2490000000        MOV RDI,qword ptr [RSP + 0x90]
00d482e0  488d0579062f00          LEA RAX,[0x1038960]
00d482e7  e874fb6cff              CALL 0x00417e60
00d482ec  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d482f4  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d482fc  833ddd12550100          CMP dword ptr [0x022995e0],0x0
00d48303  750a                    JNZ 0x00d4830f
00d48305  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d4830d  eb17                    JMP 0x00d48326
00d4830f  e8acb972ff              CALL 0x00473cc0
00d48314  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d4831c  49890b                  MOV qword ptr [R11],RCX
00d4831f  488b10                  MOV RDX,qword ptr [RAX]
00d48322  49895308                MOV qword ptr [R11 + 0x8],RDX
00d48326  488908                  MOV qword ptr [RAX],RCX
00d48329  488b0da0a34f01          MOV RCX,qword ptr [0x022426d0]
00d48330  488b15a1a34f01          MOV RDX,qword ptr [0x022426d8]
00d48337  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4833f  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d48343  833d9612550100          CMP dword ptr [0x022995e0],0x0
00d4834a  7410                    JZ 0x00d4835c
00d4834c  e86fb972ff              CALL 0x00473cc0
00d48351  498913                  MOV qword ptr [R11],RDX
00d48354  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d48358  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4835c  48895360                MOV qword ptr [RBX + 0x60],RDX
00d48360  48c78424e000000000000000  MOV qword ptr [RSP + 0xe0],0x0
00d4836c  488d056d1c2900          LEA RAX,[0xfd9fe0]
00d48373  e808a06cff              CALL 0x00412380
00d48378  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d48380  488d0d39d4fdff          LEA RCX,[0xd257c0]
00d48387  488908                  MOV qword ptr [RAX],RCX
00d4838a  488d056fad2a00          LEA RAX,[0xff3100]
00d48391  e8ea9f6cff              CALL 0x00412380
00d48396  48c7400814000000        MOV qword ptr [RAX + 0x8],0x14
00d4839e  488d0db3bf3b00          LEA RCX,[0x1104358]
00d483a5  488908                  MOV qword ptr [RAX],RCX
00d483a8  48c7401810000000        MOV qword ptr [RAX + 0x18],0x10
00d483b0  488d0d81693b00          LEA RCX,[0x10fed38]
00d483b7  48894810                MOV qword ptr [RAX + 0x10],RCX
00d483bb  833d1e12550100          CMP dword ptr [0x022995e0],0x0
00d483c2  750a                    JNZ 0x00d483ce
00d483c4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d483cc  eb18                    JMP 0x00d483e6
00d483ce  e8edb872ff              CALL 0x00473cc0
00d483d3  498903                  MOV qword ptr [R11],RAX
00d483d6  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d483de  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d483e2  4d894308                MOV qword ptr [R11 + 0x8],R8
00d483e6  48894208                MOV qword ptr [RDX + 0x8],RAX
00d483ea  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00d483f2  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d483fa  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d48401  4c8d4301                LEA R8,[RBX + 0x1]
00d48405  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d4840c  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d48413  4c39c1                  CMP RCX,R8
00d48416  7327                    JNC 0x00d4843f
00d48418  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d48420  4c89c3                  MOV RBX,R8
00d48423  bf01000000              MOV EDI,0x1
00d48428  488d35f1c32300          LEA RSI,[0xf84820]
00d4842f  e8acd270ff              CALL 0x004556e0
00d48434  4989d8                  MOV R8,RBX
00d48437  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4843f  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d48447  4c89842488000000        MOV qword ptr [RSP + 0x88],R8
00d4844f  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d48457  4889da                  MOV RDX,RBX
00d4845a  4829cb                  SUB RBX,RCX
00d4845d  4929d0                  SUB R8,RDX
00d48460  48c1e203                SHL RDX,0x3
00d48464  48c1fb3f                SAR RBX,0x3f
00d48468  4821da                  AND RDX,RBX
00d4846b  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d4846f  488dbc24e0000000        LEA RDI,[RSP + 0xe0]
00d48477  be01000000              MOV ESI,0x1
00d4847c  488d059dc32300          LEA RAX,[0xf84820]
00d48483  4c89c1                  MOV RCX,R8
00d48486  e8d5076dff              CALL 0x00418c60
00d4848b  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d48493  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d4849b  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d484a2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d484aa  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d484b1  833d2811550100          CMP dword ptr [0x022995e0],0x0
00d484b8  750a                    JNZ 0x00d484c4
00d484ba  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d484c2  eb1b                    JMP 0x00d484df
00d484c4  e8f7b772ff              CALL 0x00473cc0
00d484c9  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d484d1  49890b                  MOV qword ptr [R11],RCX
00d484d4  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d484db  49895308                MOV qword ptr [R11 + 0x8],RDX
00d484df  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d484e6  e87520fcff              CALL 0x00d0a560
00d484eb  4885ff                  TEST RDI,RDI
00d484ee  0f8470010000            JZ 0x00d48664
00d484f4  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00d484fc  48897c2478              MOV qword ptr [RSP + 0x78],RDI
00d48501  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d48505  4889f0                  MOV RAX,RSI
00d48508  ffd1                    CALL RCX
00d4850a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d48512  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d4851a  488d055f6f2000          LEA RAX,[0xf4f480]
00d48521  e85a9e6cff              CALL 0x00412380
00d48526  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4852e  488d0d8b1f1f00          LEA RCX,[0xf3a4c0]
00d48535  488908                  MOV qword ptr [RAX],RCX
00d48538  488d15c1d3da00          LEA RDX,[0x1af5900]
00d4853f  48895008                MOV qword ptr [RAX + 0x8],RDX
00d48543  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4854b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d48553  e8c8776cff              CALL 0x0040fd20
00d48558  488d0d611f1f00          LEA RCX,[0xf3a4c0]
00d4855f  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d48567  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4856b  833d6e10550100          CMP dword ptr [0x022995e0],0x0
00d48572  7410                    JZ 0x00d48584
00d48574  e847b772ff              CALL 0x00473cc0
00d48579  498903                  MOV qword ptr [R11],RAX
00d4857c  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d48580  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48584  48894218                MOV qword ptr [RDX + 0x18],RAX
00d48588  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d48590  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d48595  e886776cff              CALL 0x0040fd20
00d4859a  488d0d1f1f1f00          LEA RCX,[0xf3a4c0]
00d485a1  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d485a9  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d485ad  833d2c10550100          CMP dword ptr [0x022995e0],0x0
00d485b4  7410                    JZ 0x00d485c6
00d485b6  e805b772ff              CALL 0x00473cc0
00d485bb  498903                  MOV qword ptr [R11],RAX
00d485be  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d485c2  4d894308                MOV qword ptr [R11 + 0x8],R8
00d485c6  48894228                MOV qword ptr [RDX + 0x28],RAX
00d485ca  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d485d2  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d485da  4889d1                  MOV RCX,RDX
00d485dd  bf03000000              MOV EDI,0x3
00d485e2  4889fe                  MOV RSI,RDI
00d485e5  e8b638fdff              CALL 0x00d1bea0
00d485ea  c644244600              MOV byte ptr [RSP + 0x46],0x0
00d485ef  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d485f8  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d485fd  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d48605  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4860d  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00d48615  48c7442448b0270000      MOV qword ptr [RSP + 0x48],0x27b0
00d4861e  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d48623  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d4862b  4c8b02                  MOV R8,qword ptr [RDX]
00d4862e  41ffd0                  CALL R8
00d48631  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d48636  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d4863e  0fb6442446              MOVZX EAX,byte ptr [RSP + 0x46]
00d48643  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00d4864b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00d48653  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d4865b  4881c418030000          ADD RSP,0x318
00d48662  5d                      POP RBP
00d48663  c3                      RET
00d48664  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d4866c  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d48671  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d48676  488d05a3193200          LEA RAX,[0x106a020]
00d4867d  0f1f00                  NOP dword ptr [RAX]
00d48680  e8fb9c6cff              CALL 0x00412380
00d48685  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d4868d  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d48692  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d48697  488d3d824c1d00          LEA RDI,[0xf1d320]
00d4869e  4889c6                  MOV RSI,RAX
00d486a1  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d486a9  e8522d7dff              CALL 0x0051b400
00d486ae  4885c0                  TEST RAX,RAX
00d486b1  0f8470010000            JZ 0x00d48827
00d486b7  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d486bc  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00d486c4  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d486c8  4889d8                  MOV RAX,RBX
00d486cb  ffd1                    CALL RCX
00d486cd  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d486d5  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d486dd  488d059c6d2000          LEA RAX,[0xf4f480]
00d486e4  e8979c6cff              CALL 0x00412380
00d486e9  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d486f1  488d0dc81d1f00          LEA RCX,[0xf3a4c0]
00d486f8  488908                  MOV qword ptr [RAX],RCX
00d486fb  488d150ed2da00          LEA RDX,[0x1af5910]
00d48702  48895008                MOV qword ptr [RAX + 0x8],RDX
00d48706  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4870e  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d48716  e805766cff              CALL 0x0040fd20
00d4871b  488d0d9e1d1f00          LEA RCX,[0xf3a4c0]
00d48722  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d4872a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4872e  833dab0e550100          CMP dword ptr [0x022995e0],0x0
00d48735  7410                    JZ 0x00d48747
00d48737  e884b572ff              CALL 0x00473cc0
00d4873c  498903                  MOV qword ptr [R11],RAX
00d4873f  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d48743  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48747  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4874b  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d48753  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d48758  e8c3756cff              CALL 0x0040fd20
00d4875d  488d0d5c1d1f00          LEA RCX,[0xf3a4c0]
00d48764  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d4876c  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d48770  833d690e550100          CMP dword ptr [0x022995e0],0x0
00d48777  7410                    JZ 0x00d48789
00d48779  e842b572ff              CALL 0x00473cc0
00d4877e  498903                  MOV qword ptr [R11],RAX
00d48781  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d48785  4d894308                MOV qword ptr [R11 + 0x8],R8
00d48789  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4878d  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d48795  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d4879d  4889d1                  MOV RCX,RDX
00d487a0  bf03000000              MOV EDI,0x3
00d487a5  4889fe                  MOV RSI,RDI
00d487a8  e8f336fdff              CALL 0x00d1bea0
00d487ad  c644244600              MOV byte ptr [RSP + 0x46],0x0
00d487b2  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d487bb  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d487c0  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d487c8  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d487d0  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00d487d8  48c7442448b1270000      MOV qword ptr [RSP + 0x48],0x27b1
00d487e1  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d487e6  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d487ee  4c8b02                  MOV R8,qword ptr [RDX]
00d487f1  41ffd0                  CALL R8
00d487f4  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d487f9  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d48801  0fb6442446              MOVZX EAX,byte ptr [RSP + 0x46]
00d48806  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00d4880e  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00d48816  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d4881e  4881c418030000          ADD RSP,0x318
00d48825  5d                      POP RBP
00d48826  c3                      RET
00d48827  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d4882f  488b4168                MOV RAX,qword ptr [RCX + 0x68]
00d48833  488b5970                MOV RBX,qword ptr [RCX + 0x70]
00d48837  e844a47cff              CALL 0x00512c80
00d4883c  0f1f4000                NOP dword ptr [RAX]
00d48840  4883fb04                CMP RBX,0x4
00d48844  7407                    JZ 0x00d4884d
00d48846  b801000000              MOV EAX,0x1
00d4884b  eb09                    JMP 0x00d48856
00d4884d  813850415353            CMP dword ptr [RAX],0x53534150
00d48853  0f95c0                  SETNZ AL
00d48856  88442446                MOV byte ptr [RSP + 0x46],AL
00d4885a  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d48863  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d4886c  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d48875  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4887a  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d48882  488b02                  MOV RAX,qword ptr [RDX]
00d48885  ffd0                    CALL RAX
00d48887  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d4888c  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d48894  0fb6442446              MOVZX EAX,byte ptr [RSP + 0x46]
00d48899  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00d488a1  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00d488a9  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d488b1  4881c418030000          ADD RSP,0x318
00d488b8  5d                      POP RBP
00d488b9  c3                      RET
00d488f2  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d488f7  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d488fc  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d48901  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d48906  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4890b  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d48910  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d48915  e8c69472ff              CALL 0x00471de0
00d4891a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4891f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d48924  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d48929  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4892e  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d48933  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d48938  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4893d  0f1f00                  NOP dword ptr [RAX]
00d48940  e97bf1ffff              JMP 0x00d47ac0
