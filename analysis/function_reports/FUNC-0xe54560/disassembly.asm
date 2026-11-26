// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesChangeBg.func1
// function_id: FUNC-0xe54560
// entry: 0xe54560  body_end(excl): 0xe54daa
// instructions: 384

00e54560  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e54568  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5456c  0f861b080000            JBE 0x00e54d8d
00e54572  55                      PUSH RBP
00e54573  4889e5                  MOV RBP,RSP
00e54576  4881ec68010000          SUB RSP,0x168
00e5457d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e54585  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e5458d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e54594  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e54598  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e545a0  4889d8                  MOV RAX,RBX
00e545a3  ffd1                    CALL RCX
00e545a5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e545aa  7508                    JNZ 0x00e545b4
00e545ac  31c9                    XOR ECX,ECX
00e545ae  31db                    XOR EBX,EBX
00e545b0  31c0                    XOR EAX,EAX
00e545b2  eb42                    JMP 0x00e545f6
00e545b4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e545bc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e545c3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e545cb  ffd2                    CALL RDX
00e545cd  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e545d1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e545d5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e545dd  488d05bc141500          LEA RAX,[0xfa5aa0]
00e545e4  e897b85bff              CALL 0x0040fe80
00e545e9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e545f1  e82ad562ff              CALL 0x00481b20
00e545f6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e545fb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e54600  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e54608  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e54610  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e54617  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5461f  90                      NOP
00e54620  ffd6                    CALL RSI
00e54622  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e5462a  488d05af611b00          LEA RAX,[0x100a7e0]
00e54631  e84add5bff              CALL 0x00412380
00e54636  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5463b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5463f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e54644  48895010                MOV qword ptr [RAX + 0x10],RDX
00e54648  833d914f440100          CMP dword ptr [0x022995e0],0x0
00e5464f  750f                    JNZ 0x00e54660
00e54651  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e54659  eb15                    JMP 0x00e54670
00e54660  e83bf661ff              CALL 0x00473ca0
00e54665  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e5466d  498933                  MOV qword ptr [R11],RSI
00e54670  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e54678  488930                  MOV qword ptr [RAX],RSI
00e5467b  488d1d1e24ca00          LEA RBX,[0x1af6aa0]
00e54682  4889c1                  MOV RCX,RAX
00e54685  488d0514191500          LEA RAX,[0xfa5fa0]
00e5468c  e8efb85bff              CALL 0x0040ff80
00e54691  4885c0                  TEST RAX,RAX
00e54694  7445                    JZ 0x00e546db
00e54696  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e5469f  488d0dfa23ca00          LEA RCX,[0x1af6aa0]
00e546a6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e546ae  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e546b6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e546be  488d051b581b00          LEA RAX,[0x1009ee0]
00e546c5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e546cd  e8eeb35bff              CALL 0x0040fac0
00e546d2  488d0dbf6cca00          LEA RCX,[0x1afb398]
00e546d9  eb43                    JMP 0x00e5471e
00e546db  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e546e4  488d0db523ca00          LEA RCX,[0x1af6aa0]
00e546eb  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e546f3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e546fb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e54703  488d0576831a00          LEA RAX,[0xffca80]
00e5470a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e54712  e8a9b35bff              CALL 0x0040fac0
00e54717  488d0da26cca00          LEA RCX,[0x1afb3c0]
00e5471e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e54726  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5472a  833daf4e440100          CMP dword ptr [0x022995e0],0x0
00e54731  7410                    JZ 0x00e54743
00e54733  e888f561ff              CALL 0x00473cc0
00e54738  498903                  MOV qword ptr [R11],RAX
00e5473b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5473f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e54743  48894248                MOV qword ptr [RDX + 0x48],RAX
00e54747  488d05d2322400          LEA RAX,[0x1097a20]
00e5474e  e82ddc5bff              CALL 0x00412380
00e54753  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5475b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e54763  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5476a  488d1def130c00          LEA RBX,[0xf15b60]
00e54771  4889c6                  MOV RSI,RAX
00e54774  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5477c  4889f1                  MOV RCX,RSI
00e5477f  90                      NOP
00e54780  ffd2                    CALL RDX
00e54782  4885c0                  TEST RAX,RAX
00e54785  0f84b9020000            JZ 0x00e54a44
00e5478b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5478f  4889d8                  MOV RAX,RBX
00e54792  ffd1                    CALL RCX
00e54794  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5479c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e547a4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e547ac  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e547b3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e547bb  ffd2                    CALL RDX
00e547bd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e547c5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e547ca  488d054f7b0f00          LEA RAX,[0xf4c320]
00e547d1  e8aadb5bff              CALL 0x00412380
00e547d6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e547de  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e547e6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e547ee  e82db55bff              CALL 0x0040fd20
00e547f3  488d0dc65c0e00          LEA RCX,[0xf3a4c0]
00e547fa  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e54802  48890a                  MOV qword ptr [RDX],RCX
00e54805  833dd44d440100          CMP dword ptr [0x022995e0],0x0
00e5480c  7410                    JZ 0x00e5481e
00e5480e  e8adf461ff              CALL 0x00473cc0
00e54813  498903                  MOV qword ptr [R11],RAX
00e54816  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5481a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5481e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e54822  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e5482a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5482f  e8ecb45bff              CALL 0x0040fd20
00e54834  488d0d855c0e00          LEA RCX,[0xf3a4c0]
00e5483b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e54843  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e54847  833d924d440100          CMP dword ptr [0x022995e0],0x0
00e5484e  7410                    JZ 0x00e54860
00e54850  e86bf461ff              CALL 0x00473cc0
00e54855  498903                  MOV qword ptr [R11],RAX
00e54858  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5485c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e54860  48894218                MOV qword ptr [RDX + 0x18],RAX
00e54864  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e5486c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e54874  4889d1                  MOV RCX,RDX
00e54877  bf02000000              MOV EDI,0x2
00e5487c  4889fe                  MOV RSI,RDI
00e5487f  90                      NOP
00e54880  e81b76ecff              CALL 0x00d1bea0
00e54885  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e5488d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e54894  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5489c  41ffd0                  CALL R8
00e5489f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e548a3  4889d8                  MOV RAX,RBX
00e548a6  ffd2                    CALL RDX
00e548a8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e548b0  90                      NOP
00e548b1  bb0c000000              MOV EBX,0xc
00e548b6  488d05e0522a00          LEA RAX,[0x10f9b9d]
00e548bd  0f1f00                  NOP dword ptr [RAX]
00e548c0  e83bca8eff              CALL 0x00741300
00e548c5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e548cd  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e548d5  488d05248f0f00          LEA RAX,[0xf4d800]
00e548dc  0f1f4000                NOP dword ptr [RAX]
00e548e0  e89bda5bff              CALL 0x00412380
00e548e5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e548ed  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e548f5  488d1512da2b00          LEA RDX,[0x111230e]
00e548fc  488910                  MOV qword ptr [RAX],RDX
00e548ff  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e54907  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5490f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e54917  488d0542401e00          LEA RAX,[0x1038960]
00e5491e  6690                    NOP
00e54920  e83b355cff              CALL 0x00417e60
00e54925  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5492d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e54935  833da44c440100          CMP dword ptr [0x022995e0],0x0
00e5493c  750a                    JNZ 0x00e54948
00e5493e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e54946  eb17                    JMP 0x00e5495f
00e54948  e873f361ff              CALL 0x00473cc0
00e5494d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e54955  49890b                  MOV qword ptr [R11],RCX
00e54958  488b10                  MOV RDX,qword ptr [RAX]
00e5495b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5495f  488908                  MOV qword ptr [RAX],RCX
00e54962  b8e9030000              MOV EAX,0x3e9
00e54967  bb0a000000              MOV EBX,0xa
00e5496c  e8ef8763ff              CALL 0x0048d160
00e54971  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e54979  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5497e  488b0d13da4001          MOV RCX,qword ptr [0x02262398]
00e54985  488d0534a91300          LEA RAX,[0xf8f2c0]
00e5498c  4889cb                  MOV RBX,RCX
00e5498f  b9e9030000              MOV ECX,0x3e9
00e54994  e8a71b5cff              CALL 0x00416540
00e54999  488b18                  MOV RBX,qword ptr [RAX]
00e5499c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e549a0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e549a9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e549b2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e549ba  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e549c2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e549c7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e549cf  31c0                    XOR EAX,EAX
00e549d1  488d3d5892c900          LEA RDI,[0x1aedc30]
00e549d8  be01000000              MOV ESI,0x1
00e549dd  4c8d05f84f2c00          LEA R8,[0x11199dc]
00e549e4  41b924000000            MOV R9D,0x24
00e549ea  e8314b60ff              CALL 0x00459520
00e549ef  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e549f7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e549ff  488d059a2b1700          LEA RAX,[0xfc75a0]
00e54a06  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e54a0e  e8adb05bff              CALL 0x0040fac0
00e54a13  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e54a1b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e54a1f  bb90010000              MOV EBX,0x190
00e54a24  4889c7                  MOV RDI,RAX
00e54a27  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e54a2f  4889ca                  MOV RDX,RCX
00e54a32  488d0d672b1700          LEA RCX,[0xfc75a0]
00e54a39  ffd2                    CALL RDX
00e54a3b  4881c468010000          ADD RSP,0x168
00e54a42  5d                      POP RBP
00e54a43  c3                      RET
00e54a44  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e54a4c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e54a53  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e54a5b  ffd2                    CALL RDX
00e54a5d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e54a65  488d05745d1b00          LEA RAX,[0x100a7e0]
00e54a6c  e80fd95bff              CALL 0x00412380
00e54a71  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e54a76  48894808                MOV qword ptr [RAX + 0x8],RCX
00e54a7a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e54a7f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e54a83  833d564b440100          CMP dword ptr [0x022995e0],0x0
00e54a8a  750a                    JNZ 0x00e54a96
00e54a8c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e54a94  eb10                    JMP 0x00e54aa6
00e54a96  e805f261ff              CALL 0x00473ca0
00e54a9b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e54aa3  498913                  MOV qword ptr [R11],RDX
00e54aa6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e54aae  488910                  MOV qword ptr [RAX],RDX
00e54ab1  488d1de81fca00          LEA RBX,[0x1af6aa0]
00e54ab8  4889c1                  MOV RCX,RAX
00e54abb  488d05de141500          LEA RAX,[0xfa5fa0]
00e54ac2  e8b9b45bff              CALL 0x0040ff80
00e54ac7  4885c0                  TEST RAX,RAX
00e54aca  743c                    JZ 0x00e54b08
00e54acc  488d0dcd1fca00          LEA RCX,[0x1af6aa0]
00e54ad3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e54adb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e54ae3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e54aeb  488d05ee531b00          LEA RAX,[0x1009ee0]
00e54af2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e54afa  e8c1af5bff              CALL 0x0040fac0
00e54aff  488d0d9268ca00          LEA RCX,[0x1afb398]
00e54b06  eb3a                    JMP 0x00e54b42
00e54b08  488d0d911fca00          LEA RCX,[0x1af6aa0]
00e54b0f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e54b17  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e54b1f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e54b27  488d05527f1a00          LEA RAX,[0xffca80]
00e54b2e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e54b36  e885af5bff              CALL 0x0040fac0
00e54b3b  488d0d7e68ca00          LEA RCX,[0x1afb3c0]
00e54b42  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e54b4a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e54b4e  833d8b4a440100          CMP dword ptr [0x022995e0],0x0
00e54b55  7410                    JZ 0x00e54b67
00e54b57  e864f161ff              CALL 0x00473cc0
00e54b5c  498903                  MOV qword ptr [R11],RAX
00e54b5f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e54b63  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e54b67  48894248                MOV qword ptr [RDX + 0x48],RAX
00e54b6b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e54b74  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e54b7c  488b3a                  MOV RDI,qword ptr [RDX]
00e54b7f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e54b83  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e54b8b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e54b93  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e54b9b  4c8d442460              LEA R8,[RSP + 0x60]
00e54ba0  e8db390000              CALL 0x00e58580
00e54ba5  483dc8000000            CMP RAX,0xc8
00e54bab  0f84d3010000            JZ 0x00e54d84
00e54bb1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e54bb6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e54bbe  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e54bc3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e54bc8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e54bd0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e54bd7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e54bdf  90                      NOP
00e54be0  ffd2                    CALL RDX
00e54be2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e54be6  4889d8                  MOV RAX,RBX
00e54be9  ffd1                    CALL RCX
00e54beb  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e54bf3  90                      NOP
00e54bf4  bb0c000000              MOV EBX,0xc
00e54bf9  488d059d4f2a00          LEA RAX,[0x10f9b9d]
00e54c00  e8fbc68eff              CALL 0x00741300
00e54c05  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e54c0d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e54c15  488d05e48b0f00          LEA RAX,[0xf4d800]
00e54c1c  0f1f4000                NOP dword ptr [RAX]
00e54c20  e85bd75bff              CALL 0x00412380
00e54c25  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e54c2d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e54c35  488d0dd2d62b00          LEA RCX,[0x111230e]
00e54c3c  488908                  MOV qword ptr [RAX],RCX
00e54c3f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e54c47  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e54c4f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e54c57  488d05023d1e00          LEA RAX,[0x1038960]
00e54c5e  6690                    NOP
00e54c60  e8fb315cff              CALL 0x00417e60
00e54c65  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e54c6d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e54c75  833d6449440100          CMP dword ptr [0x022995e0],0x0
00e54c7c  750a                    JNZ 0x00e54c88
00e54c7e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e54c86  eb17                    JMP 0x00e54c9f
00e54c88  e833f061ff              CALL 0x00473cc0
00e54c8d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e54c95  49890b                  MOV qword ptr [R11],RCX
00e54c98  488b10                  MOV RDX,qword ptr [RAX]
00e54c9b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e54c9f  488908                  MOV qword ptr [RAX],RCX
00e54ca2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e54ca7  bb0a000000              MOV EBX,0xa
00e54cac  e8af8463ff              CALL 0x0048d160
00e54cb1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e54cb9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e54cbe  488b0dd3d64001          MOV RCX,qword ptr [0x02262398]
00e54cc5  488d05f4a51300          LEA RAX,[0xf8f2c0]
00e54ccc  4889cb                  MOV RBX,RCX
00e54ccf  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e54cd4  e867185cff              CALL 0x00416540
00e54cd9  488b18                  MOV RBX,qword ptr [RAX]
00e54cdc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e54ce0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e54ce9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e54cf2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e54cfa  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e54d02  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e54d07  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e54d0f  31c0                    XOR EAX,EAX
00e54d11  488d3d188fc900          LEA RDI,[0x1aedc30]
00e54d18  be01000000              MOV ESI,0x1
00e54d1d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e54d25  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e54d2a  e8f14760ff              CALL 0x00459520
00e54d2f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e54d37  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e54d3f  488d055a281700          LEA RAX,[0xfc75a0]
00e54d46  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e54d4e  e86dad5bff              CALL 0x0040fac0
00e54d53  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e54d5b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e54d5f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e54d64  4889c7                  MOV RDI,RAX
00e54d67  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e54d6f  4889ca                  MOV RDX,RCX
00e54d72  488d0d27281700          LEA RCX,[0xfc75a0]
00e54d79  ffd2                    CALL RDX
00e54d7b  4881c468010000          ADD RSP,0x168
00e54d82  5d                      POP RBP
00e54d83  c3                      RET
00e54d84  4881c468010000          ADD RSP,0x168
00e54d8b  5d                      POP RBP
00e54d8c  c3                      RET
00e54d8d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e54d92  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e54d97  e8a4cf61ff              CALL 0x00471d40
00e54d9c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e54da1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e54da6  e9b5f7ffff              JMP 0x00e54560
