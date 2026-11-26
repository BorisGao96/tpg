// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesAdsPicture.func1
// function_id: FUNC-0xe4f100
// entry: 0xe4f100  body_end(excl): 0xe4f964
// instructions: 389

00e4f100  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4f108  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4f10c  0f8633080000            JBE 0x00e4f945
00e4f112  55                      PUSH RBP
00e4f113  4889e5                  MOV RBP,RSP
00e4f116  4881ec68010000          SUB RSP,0x168
00e4f11d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4f125  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4f12d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4f134  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4f138  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4f140  4889d8                  MOV RAX,RBX
00e4f143  ffd1                    CALL RCX
00e4f145  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4f14a  7508                    JNZ 0x00e4f154
00e4f14c  31c9                    XOR ECX,ECX
00e4f14e  31db                    XOR EBX,EBX
00e4f150  31c0                    XOR EAX,EAX
00e4f152  eb42                    JMP 0x00e4f196
00e4f154  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f15c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4f163  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f16b  ffd2                    CALL RDX
00e4f16d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4f171  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4f175  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4f17d  488d051c691500          LEA RAX,[0xfa5aa0]
00e4f184  e8f70c5cff              CALL 0x0040fe80
00e4f189  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4f191  e88a2963ff              CALL 0x00481b20
00e4f196  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4f19b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4f1a0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4f1a8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4f1b0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4f1b7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f1bf  90                      NOP
00e4f1c0  ffd6                    CALL RSI
00e4f1c2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4f1ca  488d050fb61b00          LEA RAX,[0x100a7e0]
00e4f1d1  e8aa315cff              CALL 0x00412380
00e4f1d6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4f1db  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4f1df  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4f1e4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4f1e8  833df1a3440100          CMP dword ptr [0x022995e0],0x0
00e4f1ef  750f                    JNZ 0x00e4f200
00e4f1f1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4f1f9  eb15                    JMP 0x00e4f210
00e4f200  e89b4a62ff              CALL 0x00473ca0
00e4f205  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4f20d  498933                  MOV qword ptr [R11],RSI
00e4f210  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4f218  488930                  MOV qword ptr [RAX],RSI
00e4f21b  488d1d7e78ca00          LEA RBX,[0x1af6aa0]
00e4f222  4889c1                  MOV RCX,RAX
00e4f225  488d05746d1500          LEA RAX,[0xfa5fa0]
00e4f22c  e84f0d5cff              CALL 0x0040ff80
00e4f231  4885c0                  TEST RAX,RAX
00e4f234  7445                    JZ 0x00e4f27b
00e4f236  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4f23f  488d0d5a78ca00          LEA RCX,[0x1af6aa0]
00e4f246  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4f24e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4f256  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4f25e  488d057bac1b00          LEA RAX,[0x1009ee0]
00e4f265  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4f26d  e84e085cff              CALL 0x0040fac0
00e4f272  488d0d1fc1ca00          LEA RCX,[0x1afb398]
00e4f279  eb43                    JMP 0x00e4f2be
00e4f27b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4f284  488d0d1578ca00          LEA RCX,[0x1af6aa0]
00e4f28b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4f293  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4f29b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4f2a3  488d05d6d71a00          LEA RAX,[0xffca80]
00e4f2aa  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4f2b2  e809085cff              CALL 0x0040fac0
00e4f2b7  488d0d02c1ca00          LEA RCX,[0x1afb3c0]
00e4f2be  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4f2c6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4f2ca  833d0fa3440100          CMP dword ptr [0x022995e0],0x0
00e4f2d1  7410                    JZ 0x00e4f2e3
00e4f2d3  e8e84962ff              CALL 0x00473cc0
00e4f2d8  498903                  MOV qword ptr [R11],RAX
00e4f2db  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4f2df  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4f2e3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4f2e7  488d05b24c2200          LEA RAX,[0x1073fa0]
00e4f2ee  e88d305cff              CALL 0x00412380
00e4f2f3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4f2fb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f303  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4f30a  488d1d8f670c00          LEA RBX,[0xf15aa0]
00e4f311  4889c6                  MOV RSI,RAX
00e4f314  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f31c  4889f1                  MOV RCX,RSI
00e4f31f  90                      NOP
00e4f320  ffd2                    CALL RDX
00e4f322  4885c0                  TEST RAX,RAX
00e4f325  0f84b9020000            JZ 0x00e4f5e4
00e4f32b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4f32f  4889d8                  MOV RAX,RBX
00e4f332  ffd1                    CALL RCX
00e4f334  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4f33c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4f344  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f34c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4f353  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f35b  ffd2                    CALL RDX
00e4f35d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4f365  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4f36a  488d05afcf0f00          LEA RAX,[0xf4c320]
00e4f371  e80a305cff              CALL 0x00412380
00e4f376  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4f37e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4f386  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4f38e  e88d095cff              CALL 0x0040fd20
00e4f393  488d0d26b10e00          LEA RCX,[0xf3a4c0]
00e4f39a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4f3a2  48890a                  MOV qword ptr [RDX],RCX
00e4f3a5  833d34a2440100          CMP dword ptr [0x022995e0],0x0
00e4f3ac  7410                    JZ 0x00e4f3be
00e4f3ae  e80d4962ff              CALL 0x00473cc0
00e4f3b3  498903                  MOV qword ptr [R11],RAX
00e4f3b6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4f3ba  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4f3be  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4f3c2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4f3ca  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4f3cf  e84c095cff              CALL 0x0040fd20
00e4f3d4  488d0de5b00e00          LEA RCX,[0xf3a4c0]
00e4f3db  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4f3e3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4f3e7  833df2a1440100          CMP dword ptr [0x022995e0],0x0
00e4f3ee  7410                    JZ 0x00e4f400
00e4f3f0  e8cb4862ff              CALL 0x00473cc0
00e4f3f5  498903                  MOV qword ptr [R11],RAX
00e4f3f8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4f3fc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4f400  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4f404  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4f40c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4f414  4889d1                  MOV RCX,RDX
00e4f417  bf02000000              MOV EDI,0x2
00e4f41c  4889fe                  MOV RSI,RDI
00e4f41f  90                      NOP
00e4f420  e87bcaecff              CALL 0x00d1bea0
00e4f425  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4f42d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4f434  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f43c  41ffd0                  CALL R8
00e4f43f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4f443  4889d8                  MOV RAX,RBX
00e4f446  ffd2                    CALL RDX
00e4f448  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4f450  90                      NOP
00e4f451  bb0c000000              MOV EBX,0xc
00e4f456  488d0540a72a00          LEA RAX,[0x10f9b9d]
00e4f45d  0f1f00                  NOP dword ptr [RAX]
00e4f460  e89b1e8fff              CALL 0x00741300
00e4f465  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4f46d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4f475  488d0584e30f00          LEA RAX,[0xf4d800]
00e4f47c  0f1f4000                NOP dword ptr [RAX]
00e4f480  e8fb2e5cff              CALL 0x00412380
00e4f485  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4f48d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4f495  488d15722e2c00          LEA RDX,[0x111230e]
00e4f49c  488910                  MOV qword ptr [RAX],RDX
00e4f49f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4f4a7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4f4af  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4f4b7  488d05a2941e00          LEA RAX,[0x1038960]
00e4f4be  6690                    NOP
00e4f4c0  e89b895cff              CALL 0x00417e60
00e4f4c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4f4cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4f4d5  833d04a1440100          CMP dword ptr [0x022995e0],0x0
00e4f4dc  750a                    JNZ 0x00e4f4e8
00e4f4de  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4f4e6  eb17                    JMP 0x00e4f4ff
00e4f4e8  e8d34762ff              CALL 0x00473cc0
00e4f4ed  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4f4f5  49890b                  MOV qword ptr [R11],RCX
00e4f4f8  488b10                  MOV RDX,qword ptr [RAX]
00e4f4fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4f4ff  488908                  MOV qword ptr [RAX],RCX
00e4f502  b8e9030000              MOV EAX,0x3e9
00e4f507  bb0a000000              MOV EBX,0xa
00e4f50c  e84fdc63ff              CALL 0x0048d160
00e4f511  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4f519  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4f51e  488b0d732e4101          MOV RCX,qword ptr [0x02262398]
00e4f525  488d0594fd1300          LEA RAX,[0xf8f2c0]
00e4f52c  4889cb                  MOV RBX,RCX
00e4f52f  b9e9030000              MOV ECX,0x3e9
00e4f534  e807705cff              CALL 0x00416540
00e4f539  488b18                  MOV RBX,qword ptr [RAX]
00e4f53c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4f540  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4f549  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4f552  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4f55a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4f562  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4f567  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4f56f  31c0                    XOR EAX,EAX
00e4f571  488d3db8e6c900          LEA RDI,[0x1aedc30]
00e4f578  be01000000              MOV ESI,0x1
00e4f57d  4c8d0558a42c00          LEA R8,[0x11199dc]
00e4f584  41b924000000            MOV R9D,0x24
00e4f58a  e8919f60ff              CALL 0x00459520
00e4f58f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4f597  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4f59f  488d05fa7f1700          LEA RAX,[0xfc75a0]
00e4f5a6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4f5ae  e80d055cff              CALL 0x0040fac0
00e4f5b3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f5bb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4f5bf  bb90010000              MOV EBX,0x190
00e4f5c4  4889c7                  MOV RDI,RAX
00e4f5c7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f5cf  4889ca                  MOV RDX,RCX
00e4f5d2  488d0dc77f1700          LEA RCX,[0xfc75a0]
00e4f5d9  ffd2                    CALL RDX
00e4f5db  4881c468010000          ADD RSP,0x168
00e4f5e2  5d                      POP RBP
00e4f5e3  c3                      RET
00e4f5e4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f5ec  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4f5f3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f5fb  ffd2                    CALL RDX
00e4f5fd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4f605  488d05d4b11b00          LEA RAX,[0x100a7e0]
00e4f60c  e86f2d5cff              CALL 0x00412380
00e4f611  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4f616  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4f61a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4f61f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4f623  833db69f440100          CMP dword ptr [0x022995e0],0x0
00e4f62a  750a                    JNZ 0x00e4f636
00e4f62c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4f634  eb10                    JMP 0x00e4f646
00e4f636  e8654662ff              CALL 0x00473ca0
00e4f63b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4f643  498913                  MOV qword ptr [R11],RDX
00e4f646  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4f64e  488910                  MOV qword ptr [RAX],RDX
00e4f651  488d1d4874ca00          LEA RBX,[0x1af6aa0]
00e4f658  4889c1                  MOV RCX,RAX
00e4f65b  488d053e691500          LEA RAX,[0xfa5fa0]
00e4f662  e819095cff              CALL 0x0040ff80
00e4f667  4885c0                  TEST RAX,RAX
00e4f66a  743c                    JZ 0x00e4f6a8
00e4f66c  488d0d2d74ca00          LEA RCX,[0x1af6aa0]
00e4f673  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4f67b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4f683  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4f68b  488d054ea81b00          LEA RAX,[0x1009ee0]
00e4f692  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4f69a  e821045cff              CALL 0x0040fac0
00e4f69f  488d0df2bcca00          LEA RCX,[0x1afb398]
00e4f6a6  eb3a                    JMP 0x00e4f6e2
00e4f6a8  488d0df173ca00          LEA RCX,[0x1af6aa0]
00e4f6af  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4f6b7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4f6bf  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4f6c7  488d05b2d31a00          LEA RAX,[0xffca80]
00e4f6ce  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4f6d6  e8e5035cff              CALL 0x0040fac0
00e4f6db  488d0ddebcca00          LEA RCX,[0x1afb3c0]
00e4f6e2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4f6ea  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4f6ee  833deb9e440100          CMP dword ptr [0x022995e0],0x0
00e4f6f5  7410                    JZ 0x00e4f707
00e4f6f7  e8c44562ff              CALL 0x00473cc0
00e4f6fc  498903                  MOV qword ptr [R11],RAX
00e4f6ff  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4f703  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4f707  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4f70b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4f714  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4f71c  4c8b4a28                MOV R9,qword ptr [RDX + 0x28]
00e4f720  4d85c9                  TEST R9,R9
00e4f723  7408                    JZ 0x00e4f72d
00e4f725  4d8b09                  MOV R9,qword ptr [R9]
00e4f728  4c894c2460              MOV qword ptr [RSP + 0x60],R9
00e4f72d  488b3a                  MOV RDI,qword ptr [RDX]
00e4f730  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4f734  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4f73c  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4f744  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4f74c  4c8d442460              LEA R8,[RSP + 0x60]
00e4f751  e86aa3ffff              CALL 0x00e49ac0
00e4f756  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4f75f  90                      NOP
00e4f760  483dc8000000            CMP RAX,0xc8
00e4f766  0f84d0010000            JZ 0x00e4f93c
00e4f76c  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4f774  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4f779  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4f77e  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4f783  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f78b  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4f792  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f79a  ffd2                    CALL RDX
00e4f79c  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4f7a0  4889d8                  MOV RAX,RBX
00e4f7a3  ffd1                    CALL RCX
00e4f7a5  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4f7ad  90                      NOP
00e4f7ae  bb0c000000              MOV EBX,0xc
00e4f7b3  488d05e3a32a00          LEA RAX,[0x10f9b9d]
00e4f7ba  e8411b8fff              CALL 0x00741300
00e4f7bf  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4f7c7  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4f7cf  488d052ae00f00          LEA RAX,[0xf4d800]
00e4f7d6  e8a52b5cff              CALL 0x00412380
00e4f7db  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4f7e3  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4f7eb  488d0d1c2b2c00          LEA RCX,[0x111230e]
00e4f7f2  488908                  MOV qword ptr [RAX],RCX
00e4f7f5  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4f7fd  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4f805  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4f80d  488d054c911e00          LEA RAX,[0x1038960]
00e4f814  e847865cff              CALL 0x00417e60
00e4f819  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4f821  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4f829  833db09d440100          CMP dword ptr [0x022995e0],0x0
00e4f830  750e                    JNZ 0x00e4f840
00e4f832  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4f83a  eb1b                    JMP 0x00e4f857
00e4f840  e87b4462ff              CALL 0x00473cc0
00e4f845  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4f84d  49890b                  MOV qword ptr [R11],RCX
00e4f850  488b10                  MOV RDX,qword ptr [RAX]
00e4f853  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4f857  488908                  MOV qword ptr [RAX],RCX
00e4f85a  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4f85f  bb0a000000              MOV EBX,0xa
00e4f864  e8f7d863ff              CALL 0x0048d160
00e4f869  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4f871  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4f876  488b0d1b2b4101          MOV RCX,qword ptr [0x02262398]
00e4f87d  488d053cfa1300          LEA RAX,[0xf8f2c0]
00e4f884  4889cb                  MOV RBX,RCX
00e4f887  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4f88c  e8af6c5cff              CALL 0x00416540
00e4f891  488b18                  MOV RBX,qword ptr [RAX]
00e4f894  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4f898  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4f8a1  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4f8aa  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4f8b2  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4f8ba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4f8bf  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4f8c7  31c0                    XOR EAX,EAX
00e4f8c9  488d3d60e3c900          LEA RDI,[0x1aedc30]
00e4f8d0  be01000000              MOV ESI,0x1
00e4f8d5  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4f8dd  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4f8e2  e8399c60ff              CALL 0x00459520
00e4f8e7  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4f8ef  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4f8f7  488d05a27c1700          LEA RAX,[0xfc75a0]
00e4f8fe  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4f906  e8b5015cff              CALL 0x0040fac0
00e4f90b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f913  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4f917  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4f91c  4889c7                  MOV RDI,RAX
00e4f91f  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f927  4889ca                  MOV RDX,RCX
00e4f92a  488d0d6f7c1700          LEA RCX,[0xfc75a0]
00e4f931  ffd2                    CALL RDX
00e4f933  4881c468010000          ADD RSP,0x168
00e4f93a  5d                      POP RBP
00e4f93b  c3                      RET
00e4f93c  4881c468010000          ADD RSP,0x168
00e4f943  5d                      POP RBP
00e4f944  c3                      RET
00e4f945  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4f94a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4f94f  e8ec2362ff              CALL 0x00471d40
00e4f954  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4f959  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4f95e  6690                    NOP
00e4f960  e99bf7ffff              JMP 0x00e4f100
