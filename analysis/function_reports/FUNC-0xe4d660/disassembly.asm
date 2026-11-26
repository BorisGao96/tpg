// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesBoxTextGen.func1
// function_id: FUNC-0xe4d660
// entry: 0xe4d660  body_end(excl): 0xe4deaa
// instructions: 384

00e4d660  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4d668  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4d66c  0f861b080000            JBE 0x00e4de8d
00e4d672  55                      PUSH RBP
00e4d673  4889e5                  MOV RBP,RSP
00e4d676  4881ec68010000          SUB RSP,0x168
00e4d67d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4d685  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4d68d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4d694  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4d698  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4d6a0  4889d8                  MOV RAX,RBX
00e4d6a3  ffd1                    CALL RCX
00e4d6a5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4d6aa  7508                    JNZ 0x00e4d6b4
00e4d6ac  31c9                    XOR ECX,ECX
00e4d6ae  31db                    XOR EBX,EBX
00e4d6b0  31c0                    XOR EAX,EAX
00e4d6b2  eb42                    JMP 0x00e4d6f6
00e4d6b4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d6bc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4d6c3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d6cb  ffd2                    CALL RDX
00e4d6cd  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4d6d1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4d6d5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4d6dd  488d05bc831500          LEA RAX,[0xfa5aa0]
00e4d6e4  e897275cff              CALL 0x0040fe80
00e4d6e9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4d6f1  e82a4463ff              CALL 0x00481b20
00e4d6f6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4d6fb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4d700  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4d708  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4d710  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4d717  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d71f  90                      NOP
00e4d720  ffd6                    CALL RSI
00e4d722  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4d72a  488d05afd01b00          LEA RAX,[0x100a7e0]
00e4d731  e84a4c5cff              CALL 0x00412380
00e4d736  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4d73b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4d73f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4d744  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4d748  833d91be440100          CMP dword ptr [0x022995e0],0x0
00e4d74f  750f                    JNZ 0x00e4d760
00e4d751  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4d759  eb15                    JMP 0x00e4d770
00e4d760  e83b6562ff              CALL 0x00473ca0
00e4d765  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4d76d  498933                  MOV qword ptr [R11],RSI
00e4d770  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4d778  488930                  MOV qword ptr [RAX],RSI
00e4d77b  488d1d1e93ca00          LEA RBX,[0x1af6aa0]
00e4d782  4889c1                  MOV RCX,RAX
00e4d785  488d0514881500          LEA RAX,[0xfa5fa0]
00e4d78c  e8ef275cff              CALL 0x0040ff80
00e4d791  4885c0                  TEST RAX,RAX
00e4d794  7445                    JZ 0x00e4d7db
00e4d796  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4d79f  488d0dfa92ca00          LEA RCX,[0x1af6aa0]
00e4d7a6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4d7ae  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4d7b6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4d7be  488d051bc71b00          LEA RAX,[0x1009ee0]
00e4d7c5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4d7cd  e8ee225cff              CALL 0x0040fac0
00e4d7d2  488d0dbfdbca00          LEA RCX,[0x1afb398]
00e4d7d9  eb43                    JMP 0x00e4d81e
00e4d7db  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4d7e4  488d0db592ca00          LEA RCX,[0x1af6aa0]
00e4d7eb  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4d7f3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4d7fb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4d803  488d0576f21a00          LEA RAX,[0xffca80]
00e4d80a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4d812  e8a9225cff              CALL 0x0040fac0
00e4d817  488d0da2dbca00          LEA RCX,[0x1afb3c0]
00e4d81e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4d826  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4d82a  833dafbd440100          CMP dword ptr [0x022995e0],0x0
00e4d831  7410                    JZ 0x00e4d843
00e4d833  e8886462ff              CALL 0x00473cc0
00e4d838  498903                  MOV qword ptr [R11],RAX
00e4d83b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4d83f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4d843  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4d847  488d0552122300          LEA RAX,[0x107eaa0]
00e4d84e  e82d4b5cff              CALL 0x00412380
00e4d853  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4d85b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d863  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4d86a  488d1daf820c00          LEA RBX,[0xf15b20]
00e4d871  4889c6                  MOV RSI,RAX
00e4d874  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d87c  4889f1                  MOV RCX,RSI
00e4d87f  90                      NOP
00e4d880  ffd2                    CALL RDX
00e4d882  4885c0                  TEST RAX,RAX
00e4d885  0f84b9020000            JZ 0x00e4db44
00e4d88b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4d88f  4889d8                  MOV RAX,RBX
00e4d892  ffd1                    CALL RCX
00e4d894  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4d89c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4d8a4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d8ac  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4d8b3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d8bb  ffd2                    CALL RDX
00e4d8bd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4d8c5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4d8ca  488d054fea0f00          LEA RAX,[0xf4c320]
00e4d8d1  e8aa4a5cff              CALL 0x00412380
00e4d8d6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4d8de  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4d8e6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4d8ee  e82d245cff              CALL 0x0040fd20
00e4d8f3  488d0dc6cb0e00          LEA RCX,[0xf3a4c0]
00e4d8fa  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4d902  48890a                  MOV qword ptr [RDX],RCX
00e4d905  833dd4bc440100          CMP dword ptr [0x022995e0],0x0
00e4d90c  7410                    JZ 0x00e4d91e
00e4d90e  e8ad6362ff              CALL 0x00473cc0
00e4d913  498903                  MOV qword ptr [R11],RAX
00e4d916  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4d91a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4d91e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4d922  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4d92a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4d92f  e8ec235cff              CALL 0x0040fd20
00e4d934  488d0d85cb0e00          LEA RCX,[0xf3a4c0]
00e4d93b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4d943  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4d947  833d92bc440100          CMP dword ptr [0x022995e0],0x0
00e4d94e  7410                    JZ 0x00e4d960
00e4d950  e86b6362ff              CALL 0x00473cc0
00e4d955  498903                  MOV qword ptr [R11],RAX
00e4d958  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4d95c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4d960  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4d964  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4d96c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4d974  4889d1                  MOV RCX,RDX
00e4d977  bf02000000              MOV EDI,0x2
00e4d97c  4889fe                  MOV RSI,RDI
00e4d97f  90                      NOP
00e4d980  e81be5ecff              CALL 0x00d1bea0
00e4d985  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4d98d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4d994  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d99c  41ffd0                  CALL R8
00e4d99f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4d9a3  4889d8                  MOV RAX,RBX
00e4d9a6  ffd2                    CALL RDX
00e4d9a8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4d9b0  90                      NOP
00e4d9b1  bb0c000000              MOV EBX,0xc
00e4d9b6  488d05e0c12a00          LEA RAX,[0x10f9b9d]
00e4d9bd  0f1f00                  NOP dword ptr [RAX]
00e4d9c0  e83b398fff              CALL 0x00741300
00e4d9c5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4d9cd  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4d9d5  488d0524fe0f00          LEA RAX,[0xf4d800]
00e4d9dc  0f1f4000                NOP dword ptr [RAX]
00e4d9e0  e89b495cff              CALL 0x00412380
00e4d9e5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4d9ed  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4d9f5  488d1512492c00          LEA RDX,[0x111230e]
00e4d9fc  488910                  MOV qword ptr [RAX],RDX
00e4d9ff  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4da07  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4da0f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4da17  488d0542af1e00          LEA RAX,[0x1038960]
00e4da1e  6690                    NOP
00e4da20  e83ba45cff              CALL 0x00417e60
00e4da25  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4da2d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4da35  833da4bb440100          CMP dword ptr [0x022995e0],0x0
00e4da3c  750a                    JNZ 0x00e4da48
00e4da3e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4da46  eb17                    JMP 0x00e4da5f
00e4da48  e8736262ff              CALL 0x00473cc0
00e4da4d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4da55  49890b                  MOV qword ptr [R11],RCX
00e4da58  488b10                  MOV RDX,qword ptr [RAX]
00e4da5b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4da5f  488908                  MOV qword ptr [RAX],RCX
00e4da62  b8e9030000              MOV EAX,0x3e9
00e4da67  bb0a000000              MOV EBX,0xa
00e4da6c  e8eff663ff              CALL 0x0048d160
00e4da71  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4da79  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4da7e  488b0d13494101          MOV RCX,qword ptr [0x02262398]
00e4da85  488d0534181400          LEA RAX,[0xf8f2c0]
00e4da8c  4889cb                  MOV RBX,RCX
00e4da8f  b9e9030000              MOV ECX,0x3e9
00e4da94  e8a78a5cff              CALL 0x00416540
00e4da99  488b18                  MOV RBX,qword ptr [RAX]
00e4da9c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4daa0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4daa9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4dab2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4daba  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4dac2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4dac7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4dacf  31c0                    XOR EAX,EAX
00e4dad1  488d3d5801ca00          LEA RDI,[0x1aedc30]
00e4dad8  be01000000              MOV ESI,0x1
00e4dadd  4c8d05f8be2c00          LEA R8,[0x11199dc]
00e4dae4  41b924000000            MOV R9D,0x24
00e4daea  e831ba60ff              CALL 0x00459520
00e4daef  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4daf7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4daff  488d059a9a1700          LEA RAX,[0xfc75a0]
00e4db06  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4db0e  e8ad1f5cff              CALL 0x0040fac0
00e4db13  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4db1b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4db1f  bb90010000              MOV EBX,0x190
00e4db24  4889c7                  MOV RDI,RAX
00e4db27  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4db2f  4889ca                  MOV RDX,RCX
00e4db32  488d0d679a1700          LEA RCX,[0xfc75a0]
00e4db39  ffd2                    CALL RDX
00e4db3b  4881c468010000          ADD RSP,0x168
00e4db42  5d                      POP RBP
00e4db43  c3                      RET
00e4db44  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4db4c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4db53  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4db5b  ffd2                    CALL RDX
00e4db5d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4db65  488d0574cc1b00          LEA RAX,[0x100a7e0]
00e4db6c  e80f485cff              CALL 0x00412380
00e4db71  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4db76  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4db7a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4db7f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4db83  833d56ba440100          CMP dword ptr [0x022995e0],0x0
00e4db8a  750a                    JNZ 0x00e4db96
00e4db8c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4db94  eb10                    JMP 0x00e4dba6
00e4db96  e8056162ff              CALL 0x00473ca0
00e4db9b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4dba3  498913                  MOV qword ptr [R11],RDX
00e4dba6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4dbae  488910                  MOV qword ptr [RAX],RDX
00e4dbb1  488d1de88eca00          LEA RBX,[0x1af6aa0]
00e4dbb8  4889c1                  MOV RCX,RAX
00e4dbbb  488d05de831500          LEA RAX,[0xfa5fa0]
00e4dbc2  e8b9235cff              CALL 0x0040ff80
00e4dbc7  4885c0                  TEST RAX,RAX
00e4dbca  743c                    JZ 0x00e4dc08
00e4dbcc  488d0dcd8eca00          LEA RCX,[0x1af6aa0]
00e4dbd3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4dbdb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4dbe3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4dbeb  488d05eec21b00          LEA RAX,[0x1009ee0]
00e4dbf2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4dbfa  e8c11e5cff              CALL 0x0040fac0
00e4dbff  488d0d92d7ca00          LEA RCX,[0x1afb398]
00e4dc06  eb3a                    JMP 0x00e4dc42
00e4dc08  488d0d918eca00          LEA RCX,[0x1af6aa0]
00e4dc0f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4dc17  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4dc1f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4dc27  488d0552ee1a00          LEA RAX,[0xffca80]
00e4dc2e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4dc36  e8851e5cff              CALL 0x0040fac0
00e4dc3b  488d0d7ed7ca00          LEA RCX,[0x1afb3c0]
00e4dc42  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4dc4a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4dc4e  833d8bb9440100          CMP dword ptr [0x022995e0],0x0
00e4dc55  7410                    JZ 0x00e4dc67
00e4dc57  e8646062ff              CALL 0x00473cc0
00e4dc5c  498903                  MOV qword ptr [R11],RAX
00e4dc5f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4dc63  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4dc67  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4dc6b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4dc74  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4dc7c  488b3a                  MOV RDI,qword ptr [RDX]
00e4dc7f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4dc83  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4dc8b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4dc93  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4dc9b  4c8d442460              LEA R8,[RSP + 0x60]
00e4dca0  e81bbeffff              CALL 0x00e49ac0
00e4dca5  483dc8000000            CMP RAX,0xc8
00e4dcab  0f84d3010000            JZ 0x00e4de84
00e4dcb1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4dcb6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4dcbe  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4dcc3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4dcc8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4dcd0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4dcd7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4dcdf  90                      NOP
00e4dce0  ffd2                    CALL RDX
00e4dce2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4dce6  4889d8                  MOV RAX,RBX
00e4dce9  ffd1                    CALL RCX
00e4dceb  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4dcf3  90                      NOP
00e4dcf4  bb0c000000              MOV EBX,0xc
00e4dcf9  488d059dbe2a00          LEA RAX,[0x10f9b9d]
00e4dd00  e8fb358fff              CALL 0x00741300
00e4dd05  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4dd0d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4dd15  488d05e4fa0f00          LEA RAX,[0xf4d800]
00e4dd1c  0f1f4000                NOP dword ptr [RAX]
00e4dd20  e85b465cff              CALL 0x00412380
00e4dd25  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4dd2d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4dd35  488d0dd2452c00          LEA RCX,[0x111230e]
00e4dd3c  488908                  MOV qword ptr [RAX],RCX
00e4dd3f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4dd47  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4dd4f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4dd57  488d0502ac1e00          LEA RAX,[0x1038960]
00e4dd5e  6690                    NOP
00e4dd60  e8fba05cff              CALL 0x00417e60
00e4dd65  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4dd6d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4dd75  833d64b8440100          CMP dword ptr [0x022995e0],0x0
00e4dd7c  750a                    JNZ 0x00e4dd88
00e4dd7e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4dd86  eb17                    JMP 0x00e4dd9f
00e4dd88  e8335f62ff              CALL 0x00473cc0
00e4dd8d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4dd95  49890b                  MOV qword ptr [R11],RCX
00e4dd98  488b10                  MOV RDX,qword ptr [RAX]
00e4dd9b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4dd9f  488908                  MOV qword ptr [RAX],RCX
00e4dda2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4dda7  bb0a000000              MOV EBX,0xa
00e4ddac  e8aff363ff              CALL 0x0048d160
00e4ddb1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4ddb9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4ddbe  488b0dd3454101          MOV RCX,qword ptr [0x02262398]
00e4ddc5  488d05f4141400          LEA RAX,[0xf8f2c0]
00e4ddcc  4889cb                  MOV RBX,RCX
00e4ddcf  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4ddd4  e867875cff              CALL 0x00416540
00e4ddd9  488b18                  MOV RBX,qword ptr [RAX]
00e4dddc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4dde0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4dde9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4ddf2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4ddfa  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4de02  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4de07  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4de0f  31c0                    XOR EAX,EAX
00e4de11  488d3d18fec900          LEA RDI,[0x1aedc30]
00e4de18  be01000000              MOV ESI,0x1
00e4de1d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4de25  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4de2a  e8f1b660ff              CALL 0x00459520
00e4de2f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4de37  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4de3f  488d055a971700          LEA RAX,[0xfc75a0]
00e4de46  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4de4e  e86d1c5cff              CALL 0x0040fac0
00e4de53  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4de5b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4de5f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4de64  4889c7                  MOV RDI,RAX
00e4de67  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4de6f  4889ca                  MOV RDX,RCX
00e4de72  488d0d27971700          LEA RCX,[0xfc75a0]
00e4de79  ffd2                    CALL RDX
00e4de7b  4881c468010000          ADD RSP,0x168
00e4de82  5d                      POP RBP
00e4de83  c3                      RET
00e4de84  4881c468010000          ADD RSP,0x168
00e4de8b  5d                      POP RBP
00e4de8c  c3                      RET
00e4de8d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4de92  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4de97  e8a43e62ff              CALL 0x00471d40
00e4de9c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4dea1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4dea6  e9b5f7ffff              JMP 0x00e4d660
