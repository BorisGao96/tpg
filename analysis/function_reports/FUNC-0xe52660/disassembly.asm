// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSamAutoMask.func1
// function_id: FUNC-0xe52660
// entry: 0xe52660  body_end(excl): 0xe52eaa
// instructions: 384

00e52660  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e52668  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5266c  0f861b080000            JBE 0x00e52e8d
00e52672  55                      PUSH RBP
00e52673  4889e5                  MOV RBP,RSP
00e52676  4881ec68010000          SUB RSP,0x168
00e5267d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e52685  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e5268d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e52694  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e52698  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e526a0  4889d8                  MOV RAX,RBX
00e526a3  ffd1                    CALL RCX
00e526a5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e526aa  7508                    JNZ 0x00e526b4
00e526ac  31c9                    XOR ECX,ECX
00e526ae  31db                    XOR EBX,EBX
00e526b0  31c0                    XOR EAX,EAX
00e526b2  eb42                    JMP 0x00e526f6
00e526b4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e526bc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e526c3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e526cb  ffd2                    CALL RDX
00e526cd  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e526d1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e526d5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e526dd  488d05bc331500          LEA RAX,[0xfa5aa0]
00e526e4  e897d75bff              CALL 0x0040fe80
00e526e9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e526f1  e82af462ff              CALL 0x00481b20
00e526f6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e526fb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e52700  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e52708  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e52710  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e52717  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5271f  90                      NOP
00e52720  ffd6                    CALL RSI
00e52722  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e5272a  488d05af801b00          LEA RAX,[0x100a7e0]
00e52731  e84afc5bff              CALL 0x00412380
00e52736  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5273b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5273f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e52744  48895010                MOV qword ptr [RAX + 0x10],RDX
00e52748  833d916e440100          CMP dword ptr [0x022995e0],0x0
00e5274f  750f                    JNZ 0x00e52760
00e52751  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e52759  eb15                    JMP 0x00e52770
00e52760  e83b1562ff              CALL 0x00473ca0
00e52765  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e5276d  498933                  MOV qword ptr [R11],RSI
00e52770  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e52778  488930                  MOV qword ptr [RAX],RSI
00e5277b  488d1d1e43ca00          LEA RBX,[0x1af6aa0]
00e52782  4889c1                  MOV RCX,RAX
00e52785  488d0514381500          LEA RAX,[0xfa5fa0]
00e5278c  e8efd75bff              CALL 0x0040ff80
00e52791  4885c0                  TEST RAX,RAX
00e52794  7445                    JZ 0x00e527db
00e52796  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e5279f  488d0dfa42ca00          LEA RCX,[0x1af6aa0]
00e527a6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e527ae  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e527b6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e527be  488d051b771b00          LEA RAX,[0x1009ee0]
00e527c5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e527cd  e8eed25bff              CALL 0x0040fac0
00e527d2  488d0dbf8bca00          LEA RCX,[0x1afb398]
00e527d9  eb43                    JMP 0x00e5281e
00e527db  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e527e4  488d0db542ca00          LEA RCX,[0x1af6aa0]
00e527eb  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e527f3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e527fb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e52803  488d0576a21a00          LEA RAX,[0xffca80]
00e5280a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e52812  e8a9d25bff              CALL 0x0040fac0
00e52817  488d0da28bca00          LEA RCX,[0x1afb3c0]
00e5281e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e52826  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5282a  833daf6d440100          CMP dword ptr [0x022995e0],0x0
00e52831  7410                    JZ 0x00e52843
00e52833  e8881462ff              CALL 0x00473cc0
00e52838  498903                  MOV qword ptr [R11],RAX
00e5283b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5283f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e52843  48894248                MOV qword ptr [RDX + 0x48],RAX
00e52847  488d05d2542400          LEA RAX,[0x1097d20]
00e5284e  e82dfb5bff              CALL 0x00412380
00e52853  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5285b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e52863  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5286a  488d1def350c00          LEA RBX,[0xf15e60]
00e52871  4889c6                  MOV RSI,RAX
00e52874  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5287c  4889f1                  MOV RCX,RSI
00e5287f  90                      NOP
00e52880  ffd2                    CALL RDX
00e52882  4885c0                  TEST RAX,RAX
00e52885  0f84b9020000            JZ 0x00e52b44
00e5288b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5288f  4889d8                  MOV RAX,RBX
00e52892  ffd1                    CALL RCX
00e52894  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5289c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e528a4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e528ac  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e528b3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e528bb  ffd2                    CALL RDX
00e528bd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e528c5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e528ca  488d054f9a0f00          LEA RAX,[0xf4c320]
00e528d1  e8aafa5bff              CALL 0x00412380
00e528d6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e528de  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e528e6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e528ee  e82dd45bff              CALL 0x0040fd20
00e528f3  488d0dc67b0e00          LEA RCX,[0xf3a4c0]
00e528fa  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e52902  48890a                  MOV qword ptr [RDX],RCX
00e52905  833dd46c440100          CMP dword ptr [0x022995e0],0x0
00e5290c  7410                    JZ 0x00e5291e
00e5290e  e8ad1362ff              CALL 0x00473cc0
00e52913  498903                  MOV qword ptr [R11],RAX
00e52916  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5291a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5291e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e52922  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e5292a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5292f  e8ecd35bff              CALL 0x0040fd20
00e52934  488d0d857b0e00          LEA RCX,[0xf3a4c0]
00e5293b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e52943  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e52947  833d926c440100          CMP dword ptr [0x022995e0],0x0
00e5294e  7410                    JZ 0x00e52960
00e52950  e86b1362ff              CALL 0x00473cc0
00e52955  498903                  MOV qword ptr [R11],RAX
00e52958  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5295c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e52960  48894218                MOV qword ptr [RDX + 0x18],RAX
00e52964  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e5296c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e52974  4889d1                  MOV RCX,RDX
00e52977  bf02000000              MOV EDI,0x2
00e5297c  4889fe                  MOV RSI,RDI
00e5297f  90                      NOP
00e52980  e81b95ecff              CALL 0x00d1bea0
00e52985  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e5298d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e52994  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5299c  41ffd0                  CALL R8
00e5299f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e529a3  4889d8                  MOV RAX,RBX
00e529a6  ffd2                    CALL RDX
00e529a8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e529b0  90                      NOP
00e529b1  bb0c000000              MOV EBX,0xc
00e529b6  488d05e0712a00          LEA RAX,[0x10f9b9d]
00e529bd  0f1f00                  NOP dword ptr [RAX]
00e529c0  e83be98eff              CALL 0x00741300
00e529c5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e529cd  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e529d5  488d0524ae0f00          LEA RAX,[0xf4d800]
00e529dc  0f1f4000                NOP dword ptr [RAX]
00e529e0  e89bf95bff              CALL 0x00412380
00e529e5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e529ed  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e529f5  488d1512f92b00          LEA RDX,[0x111230e]
00e529fc  488910                  MOV qword ptr [RAX],RDX
00e529ff  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e52a07  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e52a0f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e52a17  488d05425f1e00          LEA RAX,[0x1038960]
00e52a1e  6690                    NOP
00e52a20  e83b545cff              CALL 0x00417e60
00e52a25  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e52a2d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e52a35  833da46b440100          CMP dword ptr [0x022995e0],0x0
00e52a3c  750a                    JNZ 0x00e52a48
00e52a3e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e52a46  eb17                    JMP 0x00e52a5f
00e52a48  e8731262ff              CALL 0x00473cc0
00e52a4d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e52a55  49890b                  MOV qword ptr [R11],RCX
00e52a58  488b10                  MOV RDX,qword ptr [RAX]
00e52a5b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e52a5f  488908                  MOV qword ptr [RAX],RCX
00e52a62  b8e9030000              MOV EAX,0x3e9
00e52a67  bb0a000000              MOV EBX,0xa
00e52a6c  e8efa663ff              CALL 0x0048d160
00e52a71  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e52a79  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e52a7e  488b0d13f94001          MOV RCX,qword ptr [0x02262398]
00e52a85  488d0534c81300          LEA RAX,[0xf8f2c0]
00e52a8c  4889cb                  MOV RBX,RCX
00e52a8f  b9e9030000              MOV ECX,0x3e9
00e52a94  e8a73a5cff              CALL 0x00416540
00e52a99  488b18                  MOV RBX,qword ptr [RAX]
00e52a9c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e52aa0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e52aa9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e52ab2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e52aba  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e52ac2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e52ac7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e52acf  31c0                    XOR EAX,EAX
00e52ad1  488d3d58b1c900          LEA RDI,[0x1aedc30]
00e52ad8  be01000000              MOV ESI,0x1
00e52add  4c8d05f86e2c00          LEA R8,[0x11199dc]
00e52ae4  41b924000000            MOV R9D,0x24
00e52aea  e8316a60ff              CALL 0x00459520
00e52aef  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e52af7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e52aff  488d059a4a1700          LEA RAX,[0xfc75a0]
00e52b06  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e52b0e  e8adcf5bff              CALL 0x0040fac0
00e52b13  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e52b1b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e52b1f  bb90010000              MOV EBX,0x190
00e52b24  4889c7                  MOV RDI,RAX
00e52b27  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e52b2f  4889ca                  MOV RDX,RCX
00e52b32  488d0d674a1700          LEA RCX,[0xfc75a0]
00e52b39  ffd2                    CALL RDX
00e52b3b  4881c468010000          ADD RSP,0x168
00e52b42  5d                      POP RBP
00e52b43  c3                      RET
00e52b44  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e52b4c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e52b53  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e52b5b  ffd2                    CALL RDX
00e52b5d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e52b65  488d05747c1b00          LEA RAX,[0x100a7e0]
00e52b6c  e80ff85bff              CALL 0x00412380
00e52b71  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e52b76  48894808                MOV qword ptr [RAX + 0x8],RCX
00e52b7a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e52b7f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e52b83  833d566a440100          CMP dword ptr [0x022995e0],0x0
00e52b8a  750a                    JNZ 0x00e52b96
00e52b8c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e52b94  eb10                    JMP 0x00e52ba6
00e52b96  e8051162ff              CALL 0x00473ca0
00e52b9b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e52ba3  498913                  MOV qword ptr [R11],RDX
00e52ba6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e52bae  488910                  MOV qword ptr [RAX],RDX
00e52bb1  488d1de83eca00          LEA RBX,[0x1af6aa0]
00e52bb8  4889c1                  MOV RCX,RAX
00e52bbb  488d05de331500          LEA RAX,[0xfa5fa0]
00e52bc2  e8b9d35bff              CALL 0x0040ff80
00e52bc7  4885c0                  TEST RAX,RAX
00e52bca  743c                    JZ 0x00e52c08
00e52bcc  488d0dcd3eca00          LEA RCX,[0x1af6aa0]
00e52bd3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e52bdb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e52be3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e52beb  488d05ee721b00          LEA RAX,[0x1009ee0]
00e52bf2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e52bfa  e8c1ce5bff              CALL 0x0040fac0
00e52bff  488d0d9287ca00          LEA RCX,[0x1afb398]
00e52c06  eb3a                    JMP 0x00e52c42
00e52c08  488d0d913eca00          LEA RCX,[0x1af6aa0]
00e52c0f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e52c17  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e52c1f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e52c27  488d05529e1a00          LEA RAX,[0xffca80]
00e52c2e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e52c36  e885ce5bff              CALL 0x0040fac0
00e52c3b  488d0d7e87ca00          LEA RCX,[0x1afb3c0]
00e52c42  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e52c4a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e52c4e  833d8b69440100          CMP dword ptr [0x022995e0],0x0
00e52c55  7410                    JZ 0x00e52c67
00e52c57  e8641062ff              CALL 0x00473cc0
00e52c5c  498903                  MOV qword ptr [R11],RAX
00e52c5f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e52c63  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e52c67  48894248                MOV qword ptr [RDX + 0x48],RAX
00e52c6b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e52c74  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e52c7c  488b3a                  MOV RDI,qword ptr [RDX]
00e52c7f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e52c83  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e52c8b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e52c93  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e52c9b  4c8d442460              LEA R8,[RSP + 0x60]
00e52ca0  e81b6effff              CALL 0x00e49ac0
00e52ca5  483dc8000000            CMP RAX,0xc8
00e52cab  0f84d3010000            JZ 0x00e52e84
00e52cb1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e52cb6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e52cbe  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e52cc3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e52cc8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e52cd0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e52cd7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e52cdf  90                      NOP
00e52ce0  ffd2                    CALL RDX
00e52ce2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e52ce6  4889d8                  MOV RAX,RBX
00e52ce9  ffd1                    CALL RCX
00e52ceb  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e52cf3  90                      NOP
00e52cf4  bb0c000000              MOV EBX,0xc
00e52cf9  488d059d6e2a00          LEA RAX,[0x10f9b9d]
00e52d00  e8fbe58eff              CALL 0x00741300
00e52d05  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e52d0d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e52d15  488d05e4aa0f00          LEA RAX,[0xf4d800]
00e52d1c  0f1f4000                NOP dword ptr [RAX]
00e52d20  e85bf65bff              CALL 0x00412380
00e52d25  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e52d2d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e52d35  488d0dd2f52b00          LEA RCX,[0x111230e]
00e52d3c  488908                  MOV qword ptr [RAX],RCX
00e52d3f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e52d47  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e52d4f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e52d57  488d05025c1e00          LEA RAX,[0x1038960]
00e52d5e  6690                    NOP
00e52d60  e8fb505cff              CALL 0x00417e60
00e52d65  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e52d6d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e52d75  833d6468440100          CMP dword ptr [0x022995e0],0x0
00e52d7c  750a                    JNZ 0x00e52d88
00e52d7e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e52d86  eb17                    JMP 0x00e52d9f
00e52d88  e8330f62ff              CALL 0x00473cc0
00e52d8d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e52d95  49890b                  MOV qword ptr [R11],RCX
00e52d98  488b10                  MOV RDX,qword ptr [RAX]
00e52d9b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e52d9f  488908                  MOV qword ptr [RAX],RCX
00e52da2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e52da7  bb0a000000              MOV EBX,0xa
00e52dac  e8afa363ff              CALL 0x0048d160
00e52db1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e52db9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e52dbe  488b0dd3f54001          MOV RCX,qword ptr [0x02262398]
00e52dc5  488d05f4c41300          LEA RAX,[0xf8f2c0]
00e52dcc  4889cb                  MOV RBX,RCX
00e52dcf  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e52dd4  e867375cff              CALL 0x00416540
00e52dd9  488b18                  MOV RBX,qword ptr [RAX]
00e52ddc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e52de0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e52de9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e52df2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e52dfa  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e52e02  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e52e07  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e52e0f  31c0                    XOR EAX,EAX
00e52e11  488d3d18aec900          LEA RDI,[0x1aedc30]
00e52e18  be01000000              MOV ESI,0x1
00e52e1d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e52e25  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e52e2a  e8f16660ff              CALL 0x00459520
00e52e2f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e52e37  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e52e3f  488d055a471700          LEA RAX,[0xfc75a0]
00e52e46  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e52e4e  e86dcc5bff              CALL 0x0040fac0
00e52e53  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e52e5b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e52e5f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e52e64  4889c7                  MOV RDI,RAX
00e52e67  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e52e6f  4889ca                  MOV RDX,RCX
00e52e72  488d0d27471700          LEA RCX,[0xfc75a0]
00e52e79  ffd2                    CALL RDX
00e52e7b  4881c468010000          ADD RSP,0x168
00e52e82  5d                      POP RBP
00e52e83  c3                      RET
00e52e84  4881c468010000          ADD RSP,0x168
00e52e8b  5d                      POP RBP
00e52e8c  c3                      RET
00e52e8d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e52e92  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e52e97  e8a4ee61ff              CALL 0x00471d40
00e52e9c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e52ea1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e52ea6  e9b5f7ffff              JMP 0x00e52660
