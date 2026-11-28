// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelParamForEvaluate
// function_id: FUNC-0xe15000
// entry: 0xe15000  body_end(excl): 0xe156a7
// instructions: 330

00e15000  4c8da42470fdffff        LEA R12,[RSP + -0x290]
00e15008  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1500c  0f865c060000            JBE 0x00e1566e
00e15012  55                      PUSH RBP
00e15013  4889e5                  MOV RBP,RSP
00e15016  4881ec08030000          SUB RSP,0x308
00e1501d  48899c24f0030000        MOV qword ptr [RSP + 0x3f0],RBX
00e15025  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e1502d  4883bc242003000006      CMP qword ptr [RSP + 0x320],0x6
00e15036  7c24                    JL 0x00e1505c
00e15038  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e15040  488d1dbfd42d00          LEA RBX,[0x10f2506]
00e15047  b906000000              MOV ECX,0x6
00e1504c  e82f275fff              CALL 0x00407780
00e15051  84c0                    TEST AL,AL
00e15053  7407                    JZ 0x00e1505c
00e15055  ba01000000              MOV EDX,0x1
00e1505a  eb27                    JMP 0x00e15083
00e1505c  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e15064  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00e1506c  488d0d99d42d00          LEA RCX,[0x10f250c]
00e15073  bf06000000              MOV EDI,0x6
00e15078  e8830170ff              CALL 0x00515200
00e1507d  4885c0                  TEST RAX,RAX
00e15080  0f9dc2                  SETGE DL
00e15083  84d2                    TEST DL,DL
00e15085  0f8419010000            JZ 0x00e151a4
00e1508b  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00e15094  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00e1509d  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e150a6  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00e150ae  488d7fd0                LEA RDI,[RDI + -0x30]
00e150b2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e150bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e150c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e150c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e150ca  e87cf265ff              CALL 0x0047434b
00e150cf  488b6d00                MOV RBP,qword ptr [RBP]
00e150d3  488d8424f8010000        LEA RAX,[RSP + 0x1f8]
00e150db  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e150e3  e8185564ff              CALL 0x0045a600
00e150e8  898424cc000000          MOV dword ptr [RSP + 0xcc],EAX
00e150ef  488d056a711700          LEA RAX,[0xf8c260]
00e150f6  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00e150fe  488d0d4a542d00          LEA RCX,[0x10ea54f]
00e15105  bf04000000              MOV EDI,0x4
00e1510a  e8512d60ff              CALL 0x00417e60
00e1510f  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e15117  833dc244480100          CMP dword ptr [0x022995e0],0x0
00e1511e  6690                    NOP
00e15120  740b                    JZ 0x00e1512d
00e15122  488b10                  MOV RDX,qword ptr [RAX]
00e15125  e876eb65ff              CALL 0x00473ca0
00e1512a  498913                  MOV qword ptr [R11],RDX
00e1512d  488d151f542d00          LEA RDX,[0x10ea553]
00e15134  488910                  MOV qword ptr [RAX],RDX
00e15137  488d0522711700          LEA RAX,[0xf8c260]
00e1513e  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00e15146  488d0dff472d00          LEA RCX,[0x10e994c]
00e1514d  bf03000000              MOV EDI,0x3
00e15152  e8092d60ff              CALL 0x00417e60
00e15157  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e1515f  833d7a44480100          CMP dword ptr [0x022995e0],0x0
00e15166  740b                    JZ 0x00e15173
00e15168  488b10                  MOV RDX,qword ptr [RAX]
00e1516b  e830eb65ff              CALL 0x00473ca0
00e15170  498913                  MOV qword ptr [R11],RDX
00e15173  488d1598d32d00          LEA RDX,[0x10f2512]
00e1517a  488910                  MOV qword ptr [RAX],RDX
00e1517d  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e15185  4c8b842430030000        MOV R8,qword ptr [RSP + 0x330]
00e1518d  4c89842480000000        MOV qword ptr [RSP + 0x80],R8
00e15195  31c0                    XOR EAX,EAX
00e15197  31c9                    XOR ECX,ECX
00e15199  488d1d203c4801          LEA RBX,[0x2298dc0]
00e151a0  31f6                    XOR ESI,ESI
00e151a2  eb5f                    JMP 0x00e15203
00e151a4  31c0                    XOR EAX,EAX
00e151a6  31c9                    XOR ECX,ECX
00e151a8  31d2                    XOR EDX,EDX
00e151aa  4889cb                  MOV RBX,RCX
00e151ad  4889c1                  MOV RCX,RAX
00e151b0  31ff                    XOR EDI,EDI
00e151b2  31f6                    XOR ESI,ESI
00e151b4  4531c0                  XOR R8D,R8D
00e151b7  4889d0                  MOV RAX,RDX
00e151ba  4881c408030000          ADD RSP,0x308
00e151c1  5d                      POP RBP
00e151c2  c3                      RET
00e151c3  488db424f0000000        LEA RSI,[RSP + 0xf0]
00e151cb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e151d0  488d6c24f0              LEA RBP,[RSP + -0x10]
00e151d5  e804f565ff              CALL 0x004746de
00e151da  488b6d00                MOV RBP,qword ptr [RBP]
00e151de  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e151e6  4883c220                ADD RDX,0x20
00e151ea  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00e151ef  49ffc1                  INC R9
00e151f2  4c8b842480000000        MOV R8,qword ptr [RSP + 0x80]
00e151fa  4889de                  MOV RSI,RBX
00e151fd  4889c3                  MOV RBX,RAX
00e15200  4c89c8                  MOV RAX,R9
00e15203  4c39c0                  CMP RAX,R8
00e15206  0f8d6b010000            JGE 0x00e15377
00e1520c  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e15211  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e15216  4889742440              MOV qword ptr [RSP + 0x40],RSI
00e1521b  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e15223  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e1522b  488b0a                  MOV RCX,qword ptr [RDX]
00e1522e  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e15232  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e15236  4c898424b0000000        MOV qword ptr [RSP + 0xb0],R8
00e1523e  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e15242  4c894c2470              MOV qword ptr [RSP + 0x70],R9
00e15247  488dbc24f0000000        LEA RDI,[RSP + 0xf0]
00e1524f  488d7ff0                LEA RDI,[RDI + -0x10]
00e15253  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1525c  0f1f4000                NOP dword ptr [RAX]
00e15260  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15265  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1526a  e817f165ff              CALL 0x00474386
00e1526f  488b6d00                MOV RBP,qword ptr [RBP]
00e15273  488d05e66f1700          LEA RAX,[0xf8c260]
00e1527a  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00e15282  4889f7                  MOV RDI,RSI
00e15285  e8362460ff              CALL 0x004176c0
00e1528a  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e1528f  48ffc2                  INC RDX
00e15292  4889542468              MOV qword ptr [RSP + 0x68],RDX
00e15297  488b30                  MOV RSI,qword ptr [RAX]
00e1529a  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00e1529e  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00e152a6  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e152ae  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e152b6  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e152bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e152c0  e85baa5fff              CALL 0x0040fd20
00e152c5  488d15f4511200          LEA RDX,[0xf3a4c0]
00e152cc  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e152d4  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e152dc  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e152e1  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e152e6  4839d9                  CMP RCX,RBX
00e152e9  720a                    JC 0x00e152f5
00e152eb  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e152f3  eb19                    JMP 0x00e1530e
00e152f5  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e152fd  bf01000000              MOV EDI,0x1
00e15302  488d35172e2500          LEA RSI,[0x1068120]
00e15309  e8d20364ff              CALL 0x004556e0
00e1530e  486bd370                IMUL RDX,RBX,0x70
00e15312  488d3c02                LEA RDI,[RDX + RAX*0x1]
00e15316  488d7f90                LEA RDI,[RDI + -0x70]
00e1531a  833dbf42480100          CMP dword ptr [0x022995e0],0x0
00e15321  0f849cfeffff            JZ 0x00e151c3
00e15327  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e1532f  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e15334  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e15339  4889bc24a0000000        MOV qword ptr [RSP + 0xa0],RDI
00e15341  488d05d82d2500          LEA RAX,[0x1068120]
00e15348  4889fb                  MOV RBX,RDI
00e1534b  488d8c24f0000000        LEA RCX,[RSP + 0xf0]
00e15353  e8c83760ff              CALL 0x00418b20
00e15358  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e15360  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e15365  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e1536a  488bbc24a0000000        MOV RDI,qword ptr [RSP + 0xa0]
00e15372  e94cfeffff              JMP 0x00e151c3
00e15377  48c784246001000000000000  MOV qword ptr [RSP + 0x160],0x0
00e15383  488dbc2468010000        LEA RDI,[RSP + 0x168]
00e1538b  4889f0                  MOV RAX,RSI
00e1538e  488d35bb4fcf00          LEA RSI,[0x1b0a350]
00e15395  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1539e  6690                    NOP
00e153a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e153a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e153aa  e813f365ff              CALL 0x004746c2
00e153af  488b6d00                MOV RBP,qword ptr [RBP]
00e153b3  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e153bb  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e153c3  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e153cb  4883bc24200300000e      CMP qword ptr [RSP + 0x320],0xe
00e153d4  754c                    JNZ 0x00e15422
00e153d6  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e153de  48ba3336304750545f53    MOV RDX,0x535f545047303633
00e153e8  483911                  CMP qword ptr [RCX],RDX
00e153eb  7535                    JNZ 0x00e15422
00e153ed  817908325f5639          CMP dword ptr [RCX + 0x8],0x39565f32
00e153f4  752c                    JNZ 0x00e15422
00e153f6  6681790c2e33            CMP word ptr [RCX + 0xc],0x332e
00e153fc  7524                    JNZ 0x00e15422
00e153fe  f20f1005dabbcd00        MOVSD XMM0,qword ptr [0x01af0fe0]
00e15406  f20f11842488010000      MOVSD qword ptr [RSP + 0x188],XMM0
00e1540f  f20f100561bacd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e15417  f20f11842498010000      MOVSD qword ptr [RSP + 0x198],XMM0
00e15420  eb08                    JMP 0x00e1542a
00e15422  f20f10054ebacd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e1542a  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e15432  4885c9                  TEST RCX,RCX
00e15435  741a                    JZ 0x00e15451
00e15437  488b09                  MOV RCX,qword ptr [RCX]
00e1543a  488d51ff                LEA RDX,[RCX + -0x1]
00e1543e  6690                    NOP
00e15440  4881faff070000          CMP RDX,0x7ff
00e15447  7708                    JA 0x00e15451
00e15449  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e15451  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e15459  4885c9                  TEST RCX,RCX
00e1545c  741e                    JZ 0x00e1547c
00e1545e  f20f1009                MOVSD XMM1,qword ptr [RCX]
00e15462  0f57d2                  XORPS XMM2,XMM2
00e15465  660f2eca                UCOMISD XMM1,XMM2
00e15469  7214                    JC 0x00e1547f
00e1546b  660f2ec1                UCOMISD XMM0,XMM1
00e1546f  720e                    JC 0x00e1547f
00e15471  f20f118c2480010000      MOVSD qword ptr [RSP + 0x180],XMM1
00e1547a  eb03                    JMP 0x00e1547f
00e1547c  0f57d2                  XORPS XMM2,XMM2
00e1547f  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e15487  4885c9                  TEST RCX,RCX
00e1548a  7419                    JZ 0x00e154a5
00e1548c  f20f1009                MOVSD XMM1,qword ptr [RCX]
00e15490  660f2eca                UCOMISD XMM1,XMM2
00e15494  720f                    JC 0x00e154a5
00e15496  660f2ec1                UCOMISD XMM0,XMM1
00e1549a  7209                    JC 0x00e154a5
00e1549c  f20f118c2488010000      MOVSD qword ptr [RSP + 0x188],XMM1
00e154a5  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e154ad  4885c9                  TEST RCX,RCX
00e154b0  7414                    JZ 0x00e154c6
00e154b2  488b09                  MOV RCX,qword ptr [RCX]
00e154b5  4881f900040000          CMP RCX,0x400
00e154bc  7708                    JA 0x00e154c6
00e154be  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e154c6  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00e154ce  4885c9                  TEST RCX,RCX
00e154d1  7421                    JZ 0x00e154f4
00e154d3  f20f1009                MOVSD XMM1,qword ptr [RCX]
00e154d7  660f2ec8                UCOMISD XMM1,XMM0
00e154db  7217                    JC 0x00e154f4
00e154dd  f20f10053bbacd00        MOVSD XMM0,qword ptr [0x01af0f20]
00e154e5  660f2ec1                UCOMISD XMM0,XMM1
00e154e9  7209                    JC 0x00e154f4
00e154eb  f20f118c2498010000      MOVSD qword ptr [RSP + 0x198],XMM1
00e154f4  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e154fc  0f1f4000                NOP dword ptr [RAX]
00e15500  4885c9                  TEST RCX,RCX
00e15503  7415                    JZ 0x00e1551a
00e15505  488b09                  MOV RCX,qword ptr [RCX]
00e15508  488d51ff                LEA RDX,[RCX + -0x1]
00e1550c  4883fa04                CMP RDX,0x4
00e15510  7708                    JA 0x00e1551a
00e15512  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e1551a  488d05ff3f2800          LEA RAX,[0x1099520]
00e15521  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e15529  e892a55fff              CALL 0x0040fac0
00e1552e  4889c3                  MOV RBX,RAX
00e15531  488d05e83f2800          LEA RAX,[0x1099520]
00e15538  e823c770ff              CALL 0x00521c60
00e1553d  0f1f00                  NOP dword ptr [RAX]
00e15540  4885ff                  TEST RDI,RDI
00e15543  750e                    JNZ 0x00e15553
00e15545  4889c2                  MOV RDX,RAX
00e15548  4889c8                  MOV RAX,RCX
00e1554b  4889d9                  MOV RCX,RBX
00e1554e  e957fcffff              JMP 0x00e151aa
00e15553  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00e1555b  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00e15560  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e15564  4889f0                  MOV RAX,RSI
00e15567  ffd1                    CALL RCX
00e15569  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e15571  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e15579  488d05009f1300          LEA RAX,[0xf4f480]
00e15580  e8fbcd5fff              CALL 0x00412380
00e15585  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e1558d  488d0d2c4f1200          LEA RCX,[0xf3a4c0]
00e15594  488908                  MOV qword ptr [RAX],RCX
00e15597  488d1552eacd00          LEA RDX,[0x1af3ff0]
00e1559e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e155a2  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e155aa  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e155b2  e869a75fff              CALL 0x0040fd20
00e155b7  488d0d024f1200          LEA RCX,[0xf3a4c0]
00e155be  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e155c6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e155ca  833d0f40480100          CMP dword ptr [0x022995e0],0x0
00e155d1  7410                    JZ 0x00e155e3
00e155d3  e8e8e665ff              CALL 0x00473cc0
00e155d8  498903                  MOV qword ptr [R11],RAX
00e155db  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e155df  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e155e3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e155e7  488d05323f2800          LEA RAX,[0x1099520]
00e155ee  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e155f6  e8c5a45fff              CALL 0x0040fac0
00e155fb  488d0d1e3f2800          LEA RCX,[0x1099520]
00e15602  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e1560a  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e1560e  833dcb3f480100          CMP dword ptr [0x022995e0],0x0
00e15615  7410                    JZ 0x00e15627
00e15617  e8a4e665ff              CALL 0x00473cc0
00e1561c  498903                  MOV qword ptr [R11],RAX
00e1561f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e15623  4d894308                MOV qword ptr [R11 + 0x8],R8
00e15627  48894228                MOV qword ptr [RDX + 0x28],RAX
00e1562b  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e15633  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e1563b  4889d1                  MOV RCX,RDX
00e1563e  bf03000000              MOV EDI,0x3
00e15643  4889fe                  MOV RSI,RDI
00e15646  e85568f0ff              CALL 0x00d1bea0
00e1564b  31c0                    XOR EAX,EAX
00e1564d  31db                    XOR EBX,EBX
00e1564f  4889d9                  MOV RCX,RBX
00e15652  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00e15657  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e1565f  41b888270000            MOV R8D,0x2788
00e15665  4881c408030000          ADD RSP,0x308
00e1566c  5d                      POP RBP
00e1566d  c3                      RET
00e1566e  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e15676  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e1567e  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e15686  e855c765ff              CALL 0x00471de0
00e1568b  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e15693  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e1569b  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e156a3  e958f9ffff              JMP 0x00e15000
