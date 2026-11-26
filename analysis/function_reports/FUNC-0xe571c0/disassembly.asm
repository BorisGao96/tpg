// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSimpleDraw.func1
// function_id: FUNC-0xe571c0
// entry: 0xe571c0  body_end(excl): 0xe57a0a
// instructions: 384

00e571c0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e571c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e571cc  0f861b080000            JBE 0x00e579ed
00e571d2  55                      PUSH RBP
00e571d3  4889e5                  MOV RBP,RSP
00e571d6  4881ec68010000          SUB RSP,0x168
00e571dd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e571e5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e571ed  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e571f4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e571f8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e57200  4889d8                  MOV RAX,RBX
00e57203  ffd1                    CALL RCX
00e57205  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5720a  7508                    JNZ 0x00e57214
00e5720c  31c9                    XOR ECX,ECX
00e5720e  31db                    XOR EBX,EBX
00e57210  31c0                    XOR EAX,EAX
00e57212  eb42                    JMP 0x00e57256
00e57214  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5721c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e57223  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5722b  ffd2                    CALL RDX
00e5722d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e57231  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e57235  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5723d  488d055ce81400          LEA RAX,[0xfa5aa0]
00e57244  e8378c5bff              CALL 0x0040fe80
00e57249  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e57251  e8caa862ff              CALL 0x00481b20
00e57256  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e5725b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e57260  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e57268  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e57270  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e57277  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5727f  90                      NOP
00e57280  ffd6                    CALL RSI
00e57282  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e5728a  488d054f351b00          LEA RAX,[0x100a7e0]
00e57291  e8eab05bff              CALL 0x00412380
00e57296  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5729b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5729f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e572a4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e572a8  833d3123440100          CMP dword ptr [0x022995e0],0x0
00e572af  750f                    JNZ 0x00e572c0
00e572b1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e572b9  eb15                    JMP 0x00e572d0
00e572c0  e8dbc961ff              CALL 0x00473ca0
00e572c5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e572cd  498933                  MOV qword ptr [R11],RSI
00e572d0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e572d8  488930                  MOV qword ptr [RAX],RSI
00e572db  488d1dbef7c900          LEA RBX,[0x1af6aa0]
00e572e2  4889c1                  MOV RCX,RAX
00e572e5  488d05b4ec1400          LEA RAX,[0xfa5fa0]
00e572ec  e88f8c5bff              CALL 0x0040ff80
00e572f1  4885c0                  TEST RAX,RAX
00e572f4  7445                    JZ 0x00e5733b
00e572f6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e572ff  488d0d9af7c900          LEA RCX,[0x1af6aa0]
00e57306  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5730e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e57316  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e5731e  488d05bb2b1b00          LEA RAX,[0x1009ee0]
00e57325  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5732d  e88e875bff              CALL 0x0040fac0
00e57332  488d0d5f40ca00          LEA RCX,[0x1afb398]
00e57339  eb43                    JMP 0x00e5737e
00e5733b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e57344  488d0d55f7c900          LEA RCX,[0x1af6aa0]
00e5734b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e57353  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e5735b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e57363  488d0516571a00          LEA RAX,[0xffca80]
00e5736a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e57372  e849875bff              CALL 0x0040fac0
00e57377  488d0d4240ca00          LEA RCX,[0x1afb3c0]
00e5737e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e57386  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5738a  833d4f22440100          CMP dword ptr [0x022995e0],0x0
00e57391  7410                    JZ 0x00e573a3
00e57393  e828c961ff              CALL 0x00473cc0
00e57398  498903                  MOV qword ptr [R11],RAX
00e5739b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5739f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e573a3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e573a7  488d0592962300          LEA RAX,[0x1090a40]
00e573ae  e8cdaf5bff              CALL 0x00412380
00e573b3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e573bb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e573c3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e573ca  488d1d0feb0b00          LEA RBX,[0xf15ee0]
00e573d1  4889c6                  MOV RSI,RAX
00e573d4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e573dc  4889f1                  MOV RCX,RSI
00e573df  90                      NOP
00e573e0  ffd2                    CALL RDX
00e573e2  4885c0                  TEST RAX,RAX
00e573e5  0f84b9020000            JZ 0x00e576a4
00e573eb  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e573ef  4889d8                  MOV RAX,RBX
00e573f2  ffd1                    CALL RCX
00e573f4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e573fc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e57404  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5740c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e57413  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5741b  ffd2                    CALL RDX
00e5741d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e57425  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e5742a  488d05ef4e0f00          LEA RAX,[0xf4c320]
00e57431  e84aaf5bff              CALL 0x00412380
00e57436  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e5743e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e57446  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e5744e  e8cd885bff              CALL 0x0040fd20
00e57453  488d0d66300e00          LEA RCX,[0xf3a4c0]
00e5745a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e57462  48890a                  MOV qword ptr [RDX],RCX
00e57465  833d7421440100          CMP dword ptr [0x022995e0],0x0
00e5746c  7410                    JZ 0x00e5747e
00e5746e  e84dc861ff              CALL 0x00473cc0
00e57473  498903                  MOV qword ptr [R11],RAX
00e57476  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5747a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5747e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e57482  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e5748a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5748f  e88c885bff              CALL 0x0040fd20
00e57494  488d0d25300e00          LEA RCX,[0xf3a4c0]
00e5749b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e574a3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e574a7  833d3221440100          CMP dword ptr [0x022995e0],0x0
00e574ae  7410                    JZ 0x00e574c0
00e574b0  e80bc861ff              CALL 0x00473cc0
00e574b5  498903                  MOV qword ptr [R11],RAX
00e574b8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e574bc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e574c0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e574c4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e574cc  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e574d4  4889d1                  MOV RCX,RDX
00e574d7  bf02000000              MOV EDI,0x2
00e574dc  4889fe                  MOV RSI,RDI
00e574df  90                      NOP
00e574e0  e8bb49ecff              CALL 0x00d1bea0
00e574e5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e574ed  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e574f4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e574fc  41ffd0                  CALL R8
00e574ff  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e57503  4889d8                  MOV RAX,RBX
00e57506  ffd2                    CALL RDX
00e57508  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e57510  90                      NOP
00e57511  bb0c000000              MOV EBX,0xc
00e57516  488d0580262a00          LEA RAX,[0x10f9b9d]
00e5751d  0f1f00                  NOP dword ptr [RAX]
00e57520  e8db9d8eff              CALL 0x00741300
00e57525  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5752d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e57535  488d05c4620f00          LEA RAX,[0xf4d800]
00e5753c  0f1f4000                NOP dword ptr [RAX]
00e57540  e83bae5bff              CALL 0x00412380
00e57545  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e5754d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e57555  488d15b2ad2b00          LEA RDX,[0x111230e]
00e5755c  488910                  MOV qword ptr [RAX],RDX
00e5755f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e57567  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5756f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e57577  488d05e2131e00          LEA RAX,[0x1038960]
00e5757e  6690                    NOP
00e57580  e8db085cff              CALL 0x00417e60
00e57585  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5758d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e57595  833d4420440100          CMP dword ptr [0x022995e0],0x0
00e5759c  750a                    JNZ 0x00e575a8
00e5759e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e575a6  eb17                    JMP 0x00e575bf
00e575a8  e813c761ff              CALL 0x00473cc0
00e575ad  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e575b5  49890b                  MOV qword ptr [R11],RCX
00e575b8  488b10                  MOV RDX,qword ptr [RAX]
00e575bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e575bf  488908                  MOV qword ptr [RAX],RCX
00e575c2  b8e9030000              MOV EAX,0x3e9
00e575c7  bb0a000000              MOV EBX,0xa
00e575cc  e88f5b63ff              CALL 0x0048d160
00e575d1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e575d9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e575de  488b0db3ad4001          MOV RCX,qword ptr [0x02262398]
00e575e5  488d05d47c1300          LEA RAX,[0xf8f2c0]
00e575ec  4889cb                  MOV RBX,RCX
00e575ef  b9e9030000              MOV ECX,0x3e9
00e575f4  e847ef5bff              CALL 0x00416540
00e575f9  488b18                  MOV RBX,qword ptr [RAX]
00e575fc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e57600  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e57609  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e57612  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e5761a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e57622  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e57627  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e5762f  31c0                    XOR EAX,EAX
00e57631  488d3df865c900          LEA RDI,[0x1aedc30]
00e57638  be01000000              MOV ESI,0x1
00e5763d  4c8d0598232c00          LEA R8,[0x11199dc]
00e57644  41b924000000            MOV R9D,0x24
00e5764a  e8d11e60ff              CALL 0x00459520
00e5764f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e57657  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e5765f  488d053aff1600          LEA RAX,[0xfc75a0]
00e57666  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e5766e  e84d845bff              CALL 0x0040fac0
00e57673  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5767b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5767f  bb90010000              MOV EBX,0x190
00e57684  4889c7                  MOV RDI,RAX
00e57687  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5768f  4889ca                  MOV RDX,RCX
00e57692  488d0d07ff1600          LEA RCX,[0xfc75a0]
00e57699  ffd2                    CALL RDX
00e5769b  4881c468010000          ADD RSP,0x168
00e576a2  5d                      POP RBP
00e576a3  c3                      RET
00e576a4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e576ac  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e576b3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e576bb  ffd2                    CALL RDX
00e576bd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e576c5  488d0514311b00          LEA RAX,[0x100a7e0]
00e576cc  e8afac5bff              CALL 0x00412380
00e576d1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e576d6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e576da  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e576df  48894810                MOV qword ptr [RAX + 0x10],RCX
00e576e3  833df61e440100          CMP dword ptr [0x022995e0],0x0
00e576ea  750a                    JNZ 0x00e576f6
00e576ec  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e576f4  eb10                    JMP 0x00e57706
00e576f6  e8a5c561ff              CALL 0x00473ca0
00e576fb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e57703  498913                  MOV qword ptr [R11],RDX
00e57706  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e5770e  488910                  MOV qword ptr [RAX],RDX
00e57711  488d1d88f3c900          LEA RBX,[0x1af6aa0]
00e57718  4889c1                  MOV RCX,RAX
00e5771b  488d057ee81400          LEA RAX,[0xfa5fa0]
00e57722  e859885bff              CALL 0x0040ff80
00e57727  4885c0                  TEST RAX,RAX
00e5772a  743c                    JZ 0x00e57768
00e5772c  488d0d6df3c900          LEA RCX,[0x1af6aa0]
00e57733  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5773b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e57743  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e5774b  488d058e271b00          LEA RAX,[0x1009ee0]
00e57752  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5775a  e861835bff              CALL 0x0040fac0
00e5775f  488d0d323cca00          LEA RCX,[0x1afb398]
00e57766  eb3a                    JMP 0x00e577a2
00e57768  488d0d31f3c900          LEA RCX,[0x1af6aa0]
00e5776f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e57777  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e5777f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e57787  488d05f2521a00          LEA RAX,[0xffca80]
00e5778e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e57796  e825835bff              CALL 0x0040fac0
00e5779b  488d0d1e3cca00          LEA RCX,[0x1afb3c0]
00e577a2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e577aa  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e577ae  833d2b1e440100          CMP dword ptr [0x022995e0],0x0
00e577b5  7410                    JZ 0x00e577c7
00e577b7  e804c561ff              CALL 0x00473cc0
00e577bc  498903                  MOV qword ptr [R11],RAX
00e577bf  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e577c3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e577c7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e577cb  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e577d4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e577dc  488b3a                  MOV RDI,qword ptr [RDX]
00e577df  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e577e3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e577eb  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e577f3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e577fb  4c8d442460              LEA R8,[RSP + 0x60]
00e57800  e87b0d0000              CALL 0x00e58580
00e57805  483dc8000000            CMP RAX,0xc8
00e5780b  0f84d3010000            JZ 0x00e579e4
00e57811  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e57816  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e5781e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e57823  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e57828  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e57830  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e57837  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5783f  90                      NOP
00e57840  ffd2                    CALL RDX
00e57842  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e57846  4889d8                  MOV RAX,RBX
00e57849  ffd1                    CALL RCX
00e5784b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e57853  90                      NOP
00e57854  bb0c000000              MOV EBX,0xc
00e57859  488d053d232a00          LEA RAX,[0x10f9b9d]
00e57860  e89b9a8eff              CALL 0x00741300
00e57865  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5786d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e57875  488d05845f0f00          LEA RAX,[0xf4d800]
00e5787c  0f1f4000                NOP dword ptr [RAX]
00e57880  e8fbaa5bff              CALL 0x00412380
00e57885  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5788d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e57895  488d0d72aa2b00          LEA RCX,[0x111230e]
00e5789c  488908                  MOV qword ptr [RAX],RCX
00e5789f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e578a7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e578af  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e578b7  488d05a2101e00          LEA RAX,[0x1038960]
00e578be  6690                    NOP
00e578c0  e89b055cff              CALL 0x00417e60
00e578c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e578cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e578d5  833d041d440100          CMP dword ptr [0x022995e0],0x0
00e578dc  750a                    JNZ 0x00e578e8
00e578de  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e578e6  eb17                    JMP 0x00e578ff
00e578e8  e8d3c361ff              CALL 0x00473cc0
00e578ed  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e578f5  49890b                  MOV qword ptr [R11],RCX
00e578f8  488b10                  MOV RDX,qword ptr [RAX]
00e578fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e578ff  488908                  MOV qword ptr [RAX],RCX
00e57902  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e57907  bb0a000000              MOV EBX,0xa
00e5790c  e84f5863ff              CALL 0x0048d160
00e57911  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e57919  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5791e  488b0d73aa4001          MOV RCX,qword ptr [0x02262398]
00e57925  488d0594791300          LEA RAX,[0xf8f2c0]
00e5792c  4889cb                  MOV RBX,RCX
00e5792f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e57934  e807ec5bff              CALL 0x00416540
00e57939  488b18                  MOV RBX,qword ptr [RAX]
00e5793c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e57940  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e57949  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e57952  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5795a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e57962  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e57967  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e5796f  31c0                    XOR EAX,EAX
00e57971  488d3db862c900          LEA RDI,[0x1aedc30]
00e57978  be01000000              MOV ESI,0x1
00e5797d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e57985  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e5798a  e8911b60ff              CALL 0x00459520
00e5798f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e57997  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e5799f  488d05fafb1600          LEA RAX,[0xfc75a0]
00e579a6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e579ae  e80d815bff              CALL 0x0040fac0
00e579b3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e579bb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e579bf  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e579c4  4889c7                  MOV RDI,RAX
00e579c7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e579cf  4889ca                  MOV RDX,RCX
00e579d2  488d0dc7fb1600          LEA RCX,[0xfc75a0]
00e579d9  ffd2                    CALL RDX
00e579db  4881c468010000          ADD RSP,0x168
00e579e2  5d                      POP RBP
00e579e3  c3                      RET
00e579e4  4881c468010000          ADD RSP,0x168
00e579eb  5d                      POP RBP
00e579ec  c3                      RET
00e579ed  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e579f2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e579f7  e844a361ff              CALL 0x00471d40
00e579fc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e57a01  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e57a06  e9b5f7ffff              JMP 0x00e571c0
