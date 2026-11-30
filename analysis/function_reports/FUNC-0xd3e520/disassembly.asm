// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFile
// function_id: FUNC-0xd3e520
// entry: 0xd3e520  body_end(excl): 0xd3f056
// instructions: 493

00d3e520  4c8da424d8feffff        LEA R12,[RSP + -0x128]
00d3e528  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3e52c  0f86e90a0000            JBE 0x00d3f01b
00d3e532  55                      PUSH RBP
00d3e533  4889e5                  MOV RBP,RSP
00d3e536  4881eca0010000          SUB RSP,0x1a0
00d3e53d  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00d3e545  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00d3e54e  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00d3e556  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d3e55e  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3e563  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3e56f  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d3e578  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3e581  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3e58a  31c0                    XOR EAX,EAX
00d3e58c  488d1d467e3d00          LEA RBX,[0x11163d9]
00d3e593  b921000000              MOV ECX,0x21
00d3e598  e8e3ae71ff              CALL 0x00459480
00d3e59d  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d3e5a2  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d3e5aa  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3e5b2  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3e5ba  e8a1d3fdff              CALL 0x00d1b960
00d3e5bf  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d3e5c7  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d3e5d0  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d3e5d9  488d15e0be1f00          LEA RDX,[0xf3a4c0]
00d3e5e0  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00d3e5e8  4c8d058171db00          LEA R8,[0x1af5770]
00d3e5ef  4c89842478010000        MOV qword ptr [RSP + 0x178],R8
00d3e5f7  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d3e5fc  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d3e604  e817176dff              CALL 0x0040fd20
00d3e609  488d15b0be1f00          LEA RDX,[0xf3a4c0]
00d3e610  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d3e618  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d3e620  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d3e628  488d9c2470010000        LEA RBX,[RSP + 0x170]
00d3e630  b902000000              MOV ECX,0x2
00d3e635  4889cf                  MOV RDI,RCX
00d3e638  e80363d9ff              CALL 0x00ad4940
00d3e63d  488d05dcfa2f00          LEA RAX,[0x103e120]
00d3e644  e8373d6dff              CALL 0x00412380
00d3e649  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d3e651  90                      NOP
00d3e652  488d1d67a75501          LEA RBX,[0x2298dc0]
00d3e659  488d0d04ad3a00          LEA RCX,[0x10e9364]
00d3e660  bf03000000              MOV EDI,0x3
00d3e665  488bb42498000000        MOV RSI,qword ptr [RSP + 0x98]
00d3e66d  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d3e672  4531c9                  XOR R9D,R9D
00d3e675  4531d2                  XOR R10D,R10D
00d3e678  488d053121dc00          LEA RAX,[0x1b007b0]
00d3e67f  90                      NOP
00d3e680  e8fb22a6ff              CALL 0x007a0980
00d3e685  4885db                  TEST RBX,RBX
00d3e688  0f842f010000            JZ 0x00d3e7bd
00d3e68e  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d3e693  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d3e69b  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3e69f  4889c8                  MOV RAX,RCX
00d3e6a2  ffd2                    CALL RDX
00d3e6a4  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3e6ac  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3e6b1  488d0568dc2000          LEA RAX,[0xf4c320]
00d3e6b8  e8c33c6dff              CALL 0x00412380
00d3e6bd  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d3e6c5  488d0df4bd1f00          LEA RCX,[0xf3a4c0]
00d3e6cc  488908                  MOV qword ptr [RAX],RCX
00d3e6cf  488d15aa70db00          LEA RDX,[0x1af5780]
00d3e6d6  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3e6da  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3e6df  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3e6e7  e834166dff              CALL 0x0040fd20
00d3e6ec  488d0dcdbd1f00          LEA RCX,[0xf3a4c0]
00d3e6f3  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d3e6fb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3e6ff  833ddaae550100          CMP dword ptr [0x022995e0],0x0
00d3e706  7410                    JZ 0x00d3e718
00d3e708  e8b35573ff              CALL 0x00473cc0
00d3e70d  498903                  MOV qword ptr [R11],RAX
00d3e710  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3e714  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3e718  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3e71c  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3e724  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3e72c  4889d1                  MOV RCX,RDX
00d3e72f  bf02000000              MOV EDI,0x2
00d3e734  4889fe                  MOV RSI,RDI
00d3e737  e864d7fdff              CALL 0x00d1bea0
00d3e73c  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d3e741  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3e749  488d0d64133f00          LEA RCX,[0x112fab4]
00d3e750  bf3a000000              MOV EDI,0x3a
00d3e755  e8e68ad1ff              CALL 0x00a57240
00d3e75a  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3e763  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3e76f  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3e777  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3e77f  48c7442448392a0000      MOV qword ptr [RSP + 0x48],0x2a39
00d3e788  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3e790  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3e798  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3e7a0  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3e7a8  4889de                  MOV RSI,RBX
00d3e7ab  41b8392a0000            MOV R8D,0x2a39
00d3e7b1  4889d3                  MOV RBX,RDX
00d3e7b4  4881c4a0010000          ADD RSP,0x1a0
00d3e7bb  5d                      POP RBP
00d3e7bc  c3                      RET
00d3e7bd  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d3e7c5  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d3e7c9  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d3e7d1  90                      NOP
00d3e7d2  bb0d000000              MOV EBX,0xd
00d3e7d7  488d0506c43b00          LEA RAX,[0x10fabe4]
00d3e7de  6690                    NOP
00d3e7e0  e81b2ba0ff              CALL 0x00741300
00d3e7e5  4889c1                  MOV RCX,RAX
00d3e7e8  4889df                  MOV RDI,RBX
00d3e7eb  488d056ea12f00          LEA RAX,[0x1038960]
00d3e7f2  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d3e7fa  e861966dff              CALL 0x00417e60
00d3e7ff  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3e803  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d3e807  48ffc3                  INC RBX
00d3e80a  488b10                  MOV RDX,qword ptr [RAX]
00d3e80d  4839d9                  CMP RCX,RBX
00d3e810  734c                    JNC 0x00d3e85e
00d3e812  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3e81a  4889d0                  MOV RAX,RDX
00d3e81d  bf01000000              MOV EDI,0x1
00d3e822  488d3597bc1f00          LEA RSI,[0xf3a4c0]
00d3e829  e8b26e71ff              CALL 0x004556e0
00d3e82e  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d3e836  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3e83a  833d9fad550100          CMP dword ptr [0x022995e0],0x0
00d3e841  740f                    JZ 0x00d3e852
00d3e843  e8785473ff              CALL 0x00473cc0
00d3e848  498903                  MOV qword ptr [R11],RAX
00d3e84b  488b0a                  MOV RCX,qword ptr [RDX]
00d3e84e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d3e852  488902                  MOV qword ptr [RDX],RAX
00d3e855  4889c1                  MOV RCX,RAX
00d3e858  4889d0                  MOV RAX,RDX
00d3e85b  4889ca                  MOV RDX,RCX
00d3e85e  48895808                MOV qword ptr [RAX + 0x8],RBX
00d3e862  488d4bff                LEA RCX,[RBX + -0x1]
00d3e866  48c1e104                SHL RCX,0x4
00d3e86a  48c7440a083a000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x3a
00d3e873  833d66ad550100          CMP dword ptr [0x022995e0],0x0
00d3e87a  740c                    JZ 0x00d3e888
00d3e87c  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d3e880  e81b5473ff              CALL 0x00473ca0
00d3e885  498933                  MOV qword ptr [R11],RSI
00d3e888  488d35b1113f00          LEA RSI,[0x112fa40]
00d3e88f  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d3e893  90                      NOP
00d3e894  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d3e89c  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d3e8a4  e8b730a2ff              CALL 0x00761960
00d3e8a9  4885db                  TEST RBX,RBX
00d3e8ac  0f85fe050000            JNZ 0x00d3eeb0
00d3e8b2  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d3e8ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d3e8c0  0f84ab030000            JZ 0x00d3ec71
00d3e8c6  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d3e8ce  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3e8d2  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d3e8d6  8402                    TEST byte ptr [RDX],AL
00d3e8d8  48c784245801000000000000  MOV qword ptr [RSP + 0x158],0x0
00d3e8e4  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d3e8ed  488d35cc070000          LEA RSI,[0xd3f0c0]
00d3e8f4  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00d3e8fc  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d3e904  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d3e90c  488d8c2458010000        LEA RCX,[RSP + 0x158]
00d3e914  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d3e91c  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d3e921  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d3e925  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3e929  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d3e931  488d0568712600          LEA RAX,[0xfa5aa0]
00d3e938  e843156dff              CALL 0x0040fe80
00d3e93d  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00d3e945  e8d63174ff              CALL 0x00481b20
00d3e94a  4885ff                  TEST RDI,RDI
00d3e94d  0f8449010000            JZ 0x00d3ea9c
00d3e953  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d3e958  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d3e960  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3e964  4889f0                  MOV RAX,RSI
00d3e967  ffd1                    CALL RCX
00d3e969  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3e971  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3e976  488d05a3d92000          LEA RAX,[0xf4c320]
00d3e97d  0f1f00                  NOP dword ptr [RAX]
00d3e980  e8fb396dff              CALL 0x00412380
00d3e985  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d3e98d  488d0d2cbb1f00          LEA RCX,[0xf3a4c0]
00d3e994  488908                  MOV qword ptr [RAX],RCX
00d3e997  488d15026edb00          LEA RDX,[0x1af57a0]
00d3e99e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3e9a2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3e9a7  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3e9af  e86c136dff              CALL 0x0040fd20
00d3e9b4  488d0d05bb1f00          LEA RCX,[0xf3a4c0]
00d3e9bb  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d3e9c3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3e9c7  833d12ac550100          CMP dword ptr [0x022995e0],0x0
00d3e9ce  7410                    JZ 0x00d3e9e0
00d3e9d0  e8eb5273ff              CALL 0x00473cc0
00d3e9d5  498903                  MOV qword ptr [R11],RAX
00d3e9d8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3e9dc  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3e9e0  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3e9e4  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3e9ec  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3e9f4  4889d1                  MOV RCX,RDX
00d3e9f7  bf02000000              MOV EDI,0x2
00d3e9fc  4889fe                  MOV RSI,RDI
00d3e9ff  90                      NOP
00d3ea00  e89bd4fdff              CALL 0x00d1bea0
00d3ea05  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3ea0a  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d3ea12  488d0d99aa3e00          LEA RCX,[0x11294b2]
00d3ea19  bf31000000              MOV EDI,0x31
00d3ea1e  6690                    NOP
00d3ea20  e81b88d1ff              CALL 0x00a57240
00d3ea25  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3ea2e  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3ea3a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3ea42  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3ea4a  48c74424483b2a0000      MOV qword ptr [RSP + 0x48],0x2a3b
00d3ea53  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3ea58  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d3ea60  4c8b02                  MOV R8,qword ptr [RDX]
00d3ea63  41ffd0                  CALL R8
00d3ea66  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3ea6b  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3ea73  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3ea7b  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3ea83  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3ea8b  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3ea93  4881c4a0010000          ADD RSP,0x1a0
00d3ea9a  5d                      POP RBP
00d3ea9b  c3                      RET
00d3ea9c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d3eaa4  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3eaa9  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d3eab1  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d3eab5  e8a67ba7ff              CALL 0x007b6660
00d3eaba  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3eac2  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3eac7  488d05b2092100          LEA RAX,[0xf4f480]
00d3eace  e8ad386dff              CALL 0x00412380
00d3ead3  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d3eadb  488d0ddeb91f00          LEA RCX,[0xf3a4c0]
00d3eae2  488908                  MOV qword ptr [RAX],RCX
00d3eae5  488d15c46cdb00          LEA RDX,[0x1af57b0]
00d3eaec  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3eaf0  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3eaf5  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3eafd  0f1f00                  NOP dword ptr [RAX]
00d3eb00  e81b126dff              CALL 0x0040fd20
00d3eb05  488d0db4b91f00          LEA RCX,[0xf3a4c0]
00d3eb0c  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d3eb14  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3eb18  833dc1aa550100          CMP dword ptr [0x022995e0],0x0
00d3eb1f  90                      NOP
00d3eb20  7410                    JZ 0x00d3eb32
00d3eb22  e8995173ff              CALL 0x00473cc0
00d3eb27  498903                  MOV qword ptr [R11],RAX
00d3eb2a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d3eb2e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d3eb32  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3eb36  31c0                    XOR EAX,EAX
00d3eb38  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00d3eb40  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d3eb45  e8b6ac71ff              CALL 0x00459800
00d3eb4a  e8d1116dff              CALL 0x0040fd20
00d3eb4f  488d156ab91f00          LEA RDX,[0xf3a4c0]
00d3eb56  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d3eb5e  48895120                MOV qword ptr [RCX + 0x20],RDX
00d3eb62  833d77aa550100          CMP dword ptr [0x022995e0],0x0
00d3eb69  7410                    JZ 0x00d3eb7b
00d3eb6b  e8505173ff              CALL 0x00473cc0
00d3eb70  498903                  MOV qword ptr [R11],RAX
00d3eb73  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d3eb77  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3eb7b  48894128                MOV qword ptr [RCX + 0x28],RAX
00d3eb7f  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3eb87  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3eb8f  bf03000000              MOV EDI,0x3
00d3eb94  4889fe                  MOV RSI,RDI
00d3eb97  e804d3fdff              CALL 0x00d1bea0
00d3eb9c  0f1f4000                NOP dword ptr [RAX]
00d3eba0  e87b96d1ff              CALL 0x00a58220
00d3eba5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d3ebad  488d05cc6f2c00          LEA RAX,[0x1005b80]
00d3ebb4  e8c7376dff              CALL 0x00412380
00d3ebb9  48c7400836000000        MOV qword ptr [RAX + 0x8],0x36
00d3ebc1  488d15b8e53e00          LEA RDX,[0x112d180]
00d3ebc8  488910                  MOV qword ptr [RAX],RDX
00d3ebcb  833d0eaa550100          CMP dword ptr [0x022995e0],0x0
00d3ebd2  750c                    JNZ 0x00d3ebe0
00d3ebd4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d3ebdc  eb12                    JMP 0x00d3ebf0
00d3ebe0  e8bb5073ff              CALL 0x00473ca0
00d3ebe5  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d3ebed  49890b                  MOV qword ptr [R11],RCX
00d3ebf0  48894810                MOV qword ptr [RAX + 0x10],RCX
00d3ebf4  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3ebfd  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3ec09  488d0d1079db00          LEA RCX,[0x1af6520]
00d3ec10  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d3ec18  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d3ec20  48c74424483b2a0000      MOV qword ptr [RSP + 0x48],0x2a3b
00d3ec29  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3ec2e  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d3ec36  488b02                  MOV RAX,qword ptr [RDX]
00d3ec39  ffd0                    CALL RAX
00d3ec3b  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3ec40  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3ec48  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3ec50  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3ec58  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3ec60  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3ec68  4881c4a0010000          ADD RSP,0x1a0
00d3ec6f  5d                      POP RBP
00d3ec70  c3                      RET
00d3ec71  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3ec75  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d3ec79  8402                    TEST byte ptr [RDX],AL
00d3ec7b  48c784244001000000000000  MOV qword ptr [RSP + 0x140],0x0
00d3ec87  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d3ec90  488d35c9030000          LEA RSI,[0xd3f060]
00d3ec97  4889b42440010000        MOV qword ptr [RSP + 0x140],RSI
00d3ec9f  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d3eca7  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d3ecaf  488d8c2440010000        LEA RCX,[RSP + 0x140]
00d3ecb7  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00d3ecbf  c644244702              MOV byte ptr [RSP + 0x47],0x2
00d3ecc4  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d3ecc8  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3eccc  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d3ecd4  488d05c56d2600          LEA RAX,[0xfa5aa0]
00d3ecdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3ece0  e89b116dff              CALL 0x0040fe80
00d3ece5  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d3eced  e82e2e74ff              CALL 0x00481b20
00d3ecf2  4885ff                  TEST RDI,RDI
00d3ecf5  0f8443010000            JZ 0x00d3ee3e
00d3ecfb  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d3ed00  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00d3ed08  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3ed0c  4889f0                  MOV RAX,RSI
00d3ed0f  ffd1                    CALL RCX
00d3ed11  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3ed19  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3ed1e  488d05fbd52000          LEA RAX,[0xf4c320]
00d3ed25  e856366dff              CALL 0x00412380
00d3ed2a  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d3ed32  488d0d87b71f00          LEA RCX,[0xf3a4c0]
00d3ed39  488908                  MOV qword ptr [RAX],RCX
00d3ed3c  488d155d6adb00          LEA RDX,[0x1af57a0]
00d3ed43  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3ed47  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3ed4c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3ed54  e8c70f6dff              CALL 0x0040fd20
00d3ed59  488d0d60b71f00          LEA RCX,[0xf3a4c0]
00d3ed60  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d3ed68  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3ed6c  833d6da8550100          CMP dword ptr [0x022995e0],0x0
00d3ed73  7410                    JZ 0x00d3ed85
00d3ed75  e8464f73ff              CALL 0x00473cc0
00d3ed7a  498903                  MOV qword ptr [R11],RAX
00d3ed7d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3ed81  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3ed85  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3ed89  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3ed91  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3ed99  4889d1                  MOV RCX,RDX
00d3ed9c  bf02000000              MOV EDI,0x2
00d3eda1  4889fe                  MOV RSI,RDI
00d3eda4  e8f7d0fdff              CALL 0x00d1bea0
00d3eda9  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3edae  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d3edb6  488d0df5a63e00          LEA RCX,[0x11294b2]
00d3edbd  bf31000000              MOV EDI,0x31
00d3edc2  e87984d1ff              CALL 0x00a57240
00d3edc7  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3edd0  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3eddc  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3ede4  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3edec  48c74424483b2a0000      MOV qword ptr [RSP + 0x48],0x2a3b
00d3edf5  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3edfa  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d3ee02  4c8b02                  MOV R8,qword ptr [RDX]
00d3ee05  41ffd0                  CALL R8
00d3ee08  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3ee0d  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3ee15  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3ee1d  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3ee25  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3ee2d  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3ee35  4881c4a0010000          ADD RSP,0x1a0
00d3ee3c  5d                      POP RBP
00d3ee3d  c3                      RET
00d3ee3e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d3ee46  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d3ee4e  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d3ee56  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3ee5f  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3ee68  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3ee6d  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d3ee75  488b02                  MOV RAX,qword ptr [RDX]
00d3ee78  ffd0                    CALL RAX
00d3ee7a  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3ee7f  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3ee87  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3ee8f  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3ee97  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3ee9f  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3eea7  4881c4a0010000          ADD RSP,0x1a0
00d3eeae  5d                      POP RBP
00d3eeaf  c3                      RET
00d3eeb0  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d3eeb5  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00d3eebd  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3eec1  4889c8                  MOV RAX,RCX
00d3eec4  ffd2                    CALL RDX
00d3eec6  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3eece  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3eed3  488d0546d42000          LEA RAX,[0xf4c320]
00d3eeda  e8a1346dff              CALL 0x00412380
00d3eedf  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d3eee7  488d0dd2b51f00          LEA RCX,[0xf3a4c0]
00d3eeee  488908                  MOV qword ptr [RAX],RCX
00d3eef1  488d159868db00          LEA RDX,[0x1af5790]
00d3eef8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3eefc  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3ef01  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3ef09  e8120e6dff              CALL 0x0040fd20
00d3ef0e  488d0dabb51f00          LEA RCX,[0xf3a4c0]
00d3ef15  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d3ef1d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3ef21  833db8a6550100          CMP dword ptr [0x022995e0],0x0
00d3ef28  7410                    JZ 0x00d3ef3a
00d3ef2a  e8914d73ff              CALL 0x00473cc0
00d3ef2f  498903                  MOV qword ptr [R11],RAX
00d3ef32  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3ef36  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3ef3a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3ef3e  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3ef46  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3ef4e  4889d1                  MOV RCX,RDX
00d3ef51  bf02000000              MOV EDI,0x2
00d3ef56  4889fe                  MOV RSI,RDI
00d3ef59  e842cffdff              CALL 0x00d1bea0
00d3ef5e  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3ef63  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d3ef6b  488d0d8e013f00          LEA RCX,[0x112f100]
00d3ef72  bf39000000              MOV EDI,0x39
00d3ef77  e8c482d1ff              CALL 0x00a57240
00d3ef7c  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3ef85  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3ef91  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3ef99  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3efa1  48c7442448392a0000      MOV qword ptr [RSP + 0x48],0x2a39
00d3efaa  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3efb2  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3efba  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3efc2  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3efca  4889de                  MOV RSI,RBX
00d3efcd  41b8392a0000            MOV R8D,0x2a39
00d3efd3  4889d3                  MOV RBX,RDX
00d3efd6  4881c4a0010000          ADD RSP,0x1a0
00d3efdd  5d                      POP RBP
00d3efde  c3                      RET
00d3f01b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3f020  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3f025  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3f02a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3f02f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3f034  e8a72d73ff              CALL 0x00471de0
00d3f039  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3f03e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3f043  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3f048  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3f04d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3f052  e9c9f4ffff              JMP 0x00d3e520
