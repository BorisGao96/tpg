// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessRetrieval
// function_id: FUNC-0xe8eea0
// entry: 0xe8eea0  body_end(excl): 0xe8f752
// instructions: 406

00e8eea0  4c8da42448f6ffff        LEA R12,[RSP + -0x9b8]
00e8eea8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8eeac  0f8679080000            JBE 0x00e8f72b
00e8eeb2  55                      PUSH RBP
00e8eeb3  4889e5                  MOV RBP,RSP
00e8eeb6  4881ec300a0000          SUB RSP,0xa30
00e8eebd  48899c24480a0000        MOV qword ptr [RSP + 0xa48],RBX
00e8eec5  48898c24500a0000        MOV qword ptr [RSP + 0xa50],RCX
00e8eecd  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e8eed5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e8eedc  4889c8                  MOV RAX,RCX
00e8eedf  90                      NOP
00e8eee0  ffd2                    CALL RDX
00e8eee2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e8eee7  7508                    JNZ 0x00e8eef1
00e8eee9  31c9                    XOR ECX,ECX
00e8eeeb  31db                    XOR EBX,EBX
00e8eeed  31c0                    XOR EAX,EAX
00e8eeef  eb42                    JMP 0x00e8ef33
00e8eef1  488b8c24480a0000        MOV RCX,qword ptr [RSP + 0xa48]
00e8eef9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e8ef00  488b8424500a0000        MOV RAX,qword ptr [RSP + 0xa50]
00e8ef08  ffd2                    CALL RDX
00e8ef0a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e8ef0e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e8ef12  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e8ef1a  488d057f6b1100          LEA RAX,[0xfa5aa0]
00e8ef21  e85a0f58ff              CALL 0x0040fe80
00e8ef26  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e8ef2e  e8ed2b5fff              CALL 0x00481b20
00e8ef33  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e8ef3b  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e8ef43  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e8ef4b  488b9424480a0000        MOV RDX,qword ptr [RSP + 0xa48]
00e8ef53  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e8ef5a  488b8424500a0000        MOV RAX,qword ptr [RSP + 0xa50]
00e8ef62  ffd6                    CALL RSI
00e8ef64  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e8ef6c  488d056db81700          LEA RAX,[0x100a7e0]
00e8ef73  e8083458ff              CALL 0x00412380
00e8ef78  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e8ef80  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8ef84  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e8ef8c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8ef90  833d49a6400100          CMP dword ptr [0x022995e0],0x0
00e8ef97  750a                    JNZ 0x00e8efa3
00e8ef99  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e8efa1  eb10                    JMP 0x00e8efb3
00e8efa3  e8f84c5eff              CALL 0x00473ca0
00e8efa8  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e8efb0  498913                  MOV qword ptr [R11],RDX
00e8efb3  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e8efbb  488910                  MOV qword ptr [RAX],RDX
00e8efbe  488d1ddb7ac600          LEA RBX,[0x1af6aa0]
00e8efc5  4889c1                  MOV RCX,RAX
00e8efc8  488d05d16f1100          LEA RAX,[0xfa5fa0]
00e8efcf  e8ac0f58ff              CALL 0x0040ff80
00e8efd4  4885c0                  TEST RAX,RAX
00e8efd7  7445                    JZ 0x00e8f01e
00e8efd9  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00e8efe2  488d0db77ac600          LEA RCX,[0x1af6aa0]
00e8efe9  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e8eff1  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e8eff9  4889942478030000        MOV qword ptr [RSP + 0x378],RDX
00e8f001  488d05d8ae1700          LEA RAX,[0x1009ee0]
00e8f008  488d9c2470030000        LEA RBX,[RSP + 0x370]
00e8f010  e8ab0a58ff              CALL 0x0040fac0
00e8f015  488d0d7cc3c600          LEA RCX,[0x1afb398]
00e8f01c  eb43                    JMP 0x00e8f061
00e8f01e  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e8f027  488d0d727ac600          LEA RCX,[0x1af6aa0]
00e8f02e  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e8f036  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e8f03e  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e8f046  488d0533da1600          LEA RAX,[0xffca80]
00e8f04d  488d9c2460030000        LEA RBX,[RSP + 0x360]
00e8f055  e8660a58ff              CALL 0x0040fac0
00e8f05a  488d0d5fc3c600          LEA RCX,[0x1afb3c0]
00e8f061  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e8f069  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e8f06d  833d6ca5400100          CMP dword ptr [0x022995e0],0x0
00e8f074  7410                    JZ 0x00e8f086
00e8f076  e8454c5eff              CALL 0x00473cc0
00e8f07b  498903                  MOV qword ptr [R11],RAX
00e8f07e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e8f082  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e8f086  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8f08a  488d054f692300          LEA RAX,[0x10c59e0]
00e8f091  e8ea3258ff              CALL 0x00412380
00e8f096  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e8f09e  488b8c24480a0000        MOV RCX,qword ptr [RSP + 0xa48]
00e8f0a6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e8f0ad  488d1dac660800          LEA RBX,[0xf15760]
00e8f0b4  4889c6                  MOV RSI,RAX
00e8f0b7  488b8424500a0000        MOV RAX,qword ptr [RSP + 0xa50]
00e8f0bf  4889f1                  MOV RCX,RSI
00e8f0c2  ffd2                    CALL RDX
00e8f0c4  4885c0                  TEST RAX,RAX
00e8f0c7  0f841e010000            JZ 0x00e8f1eb
00e8f0cd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e8f0d1  4889d8                  MOV RAX,RBX
00e8f0d4  ffd1                    CALL RCX
00e8f0d6  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e8f0de  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00e8f0e6  488b8c24480a0000        MOV RCX,qword ptr [RSP + 0xa48]
00e8f0ee  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e8f0f5  488b8424500a0000        MOV RAX,qword ptr [RSP + 0xa50]
00e8f0fd  ffd2                    CALL RDX
00e8f0ff  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e8f107  48899c24f0020000        MOV qword ptr [RSP + 0x2f0],RBX
00e8f10f  488d050ad20b00          LEA RAX,[0xf4c320]
00e8f116  e8653258ff              CALL 0x00412380
00e8f11b  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e8f123  488b9c24f8020000        MOV RBX,qword ptr [RSP + 0x2f8]
00e8f12b  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e8f133  e8e80b58ff              CALL 0x0040fd20
00e8f138  488d0d81b30a00          LEA RCX,[0xf3a4c0]
00e8f13f  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e8f147  48890a                  MOV qword ptr [RDX],RCX
00e8f14a  833d8fa4400100          CMP dword ptr [0x022995e0],0x0
00e8f151  7410                    JZ 0x00e8f163
00e8f153  e8684b5eff              CALL 0x00473cc0
00e8f158  498903                  MOV qword ptr [R11],RAX
00e8f15b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8f15f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8f163  48894208                MOV qword ptr [RDX + 0x8],RAX
00e8f167  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e8f16f  488b9c24f0020000        MOV RBX,qword ptr [RSP + 0x2f0]
00e8f177  e8a40b58ff              CALL 0x0040fd20
00e8f17c  488d0d3db30a00          LEA RCX,[0xf3a4c0]
00e8f183  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e8f18b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8f18f  833d4aa4400100          CMP dword ptr [0x022995e0],0x0
00e8f196  7410                    JZ 0x00e8f1a8
00e8f198  e8234b5eff              CALL 0x00473cc0
00e8f19d  498903                  MOV qword ptr [R11],RAX
00e8f1a0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8f1a4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8f1a8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8f1ac  488b8424480a0000        MOV RAX,qword ptr [RSP + 0xa48]
00e8f1b4  488b9c24500a0000        MOV RBX,qword ptr [RSP + 0xa50]
00e8f1bc  4889d1                  MOV RCX,RDX
00e8f1bf  bf02000000              MOV EDI,0x2
00e8f1c4  4889fe                  MOV RSI,RDI
00e8f1c7  e8d4cce8ff              CALL 0x00d1bea0
00e8f1cc  b890010000              MOV EAX,0x190
00e8f1d1  bbe9030000              MOV EBX,0x3e9
00e8f1d6  488d0dffa72800          LEA RCX,[0x11199dc]
00e8f1dd  bf24000000              MOV EDI,0x24
00e8f1e2  4881c4300a0000          ADD RSP,0xa30
00e8f1e9  5d                      POP RBP
00e8f1ea  c3                      RET
00e8f1eb  488dbc2430080000        LEA RDI,[RSP + 0x830]
00e8f1f3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f1fc  0f1f4000                NOP dword ptr [RAX]
00e8f200  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f205  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f20a  e8e9505eff              CALL 0x004742f8
00e8f20f  488b6d00                MOV RBP,qword ptr [RBP]
00e8f213  e8487fe8ff              CALL 0x00d17160
00e8f218  488dbc2430080000        LEA RDI,[RSP + 0x830]
00e8f220  4889e6                  MOV RSI,RSP
00e8f223  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f228  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f22d  e84e535eff              CALL 0x00474580
00e8f232  488b6d00                MOV RBP,qword ptr [RBP]
00e8f236  488dbc2430060000        LEA RDI,[RSP + 0x630]
00e8f23e  488db42430080000        LEA RSI,[RSP + 0x830]
00e8f246  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f24b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f250  e82b535eff              CALL 0x00474580
00e8f255  488b6d00                MOV RBP,qword ptr [RBP]
00e8f259  0f1f8000000000          NOP dword ptr [RAX]
00e8f260  4885c0                  TEST RAX,RAX
00e8f263  0f85dc000000            JNZ 0x00e8f345
00e8f269  488b942468070000        MOV RDX,qword ptr [RSP + 0x768]
00e8f271  4885d2                  TEST RDX,RDX
00e8f274  750f                    JNZ 0x00e8f285
00e8f276  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00e8f27e  6690                    NOP
00e8f280  e909010000              JMP 0x00e8f38e
00e8f285  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e8f28d  488b8c2470070000        MOV RCX,qword ptr [RSP + 0x770]
00e8f295  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e8f29d  488b942478070000        MOV RDX,qword ptr [RSP + 0x778]
00e8f2a5  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e8f2ad  488d05ac940900          LEA RAX,[0xf28760]
00e8f2b4  e8c73058ff              CALL 0x00412380
00e8f2b9  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e8f2c1  488d0df89a4001          LEA RCX,[0x2298dc0]
00e8f2c8  488908                  MOV qword ptr [RAX],RCX
00e8f2cb  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e8f2d3  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e8f2db  488d3d3e940900          LEA RDI,[0xf28720]
00e8f2e2  4889c6                  MOV RSI,RAX
00e8f2e5  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e8f2ed  e80ec168ff              CALL 0x0051b400
00e8f2f2  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e8f2fa  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e8f2fe  6690                    NOP
00e8f300  4885d2                  TEST RDX,RDX
00e8f303  7436                    JZ 0x00e8f33b
00e8f305  4c8b4110                MOV R8,qword ptr [RCX + 0x10]
00e8f309  4c8b09                  MOV R9,qword ptr [RCX]
00e8f30c  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00e8f314  48895658                MOV qword ptr [RSI + 0x58],RDX
00e8f318  4c894660                MOV qword ptr [RSI + 0x60],R8
00e8f31c  833dbda2400100          CMP dword ptr [0x022995e0],0x0
00e8f323  7410                    JZ 0x00e8f335
00e8f325  e896495eff              CALL 0x00473cc0
00e8f32a  4d890b                  MOV qword ptr [R11],R9
00e8f32d  488b5650                MOV RDX,qword ptr [RSI + 0x50]
00e8f331  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8f335  4c894e50                MOV qword ptr [RSI + 0x50],R9
00e8f339  eb53                    JMP 0x00e8f38e
00e8f33b  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00e8f343  eb49                    JMP 0x00e8f38e
00e8f345  488d05f4d40b00          LEA RAX,[0xf4c840]
00e8f34c  e82f3058ff              CALL 0x00412380
00e8f351  488d0d68b10a00          LEA RCX,[0xf3a4c0]
00e8f358  488908                  MOV qword ptr [RAX],RCX
00e8f35b  488d0dfe27c600          LEA RCX,[0x1af1b60]
00e8f362  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8f366  488b9c24500a0000        MOV RBX,qword ptr [RSP + 0xa50]
00e8f36e  4889c1                  MOV RCX,RAX
00e8f371  bf01000000              MOV EDI,0x1
00e8f376  4889fe                  MOV RSI,RDI
00e8f379  488b8424480a0000        MOV RAX,qword ptr [RSP + 0xa48]
00e8f381  e81acbe8ff              CALL 0x00d1bea0
00e8f386  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00e8f38e  440f11bc24d8040000      MOVUPS xmmword ptr [RSP + 0x4d8],XMM15
00e8f397  488dbc24e0040000        LEA RDI,[RSP + 0x4e0]
00e8f39f  488d7fd0                LEA RDI,[RDI + -0x30]
00e8f3a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f3a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f3ad  e8824f5eff              CALL 0x00474334
00e8f3b2  488b6d00                MOV RBP,qword ptr [RBP]
00e8f3b6  488b16                  MOV RDX,qword ptr [RSI]
00e8f3b9  48891424                MOV qword ptr [RSP],RDX
00e8f3bd  488d5608                LEA RDX,[RSI + 0x8]
00e8f3c1  4889942420030000        MOV qword ptr [RSP + 0x320],RDX
00e8f3c9  488d7c2408              LEA RDI,[RSP + 0x8]
00e8f3ce  4889d6                  MOV RSI,RDX
00e8f3d1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f3da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8f3e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f3e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f3ea  e82b525eff              CALL 0x0047461a
00e8f3ef  488b6d00                MOV RBP,qword ptr [RBP]
00e8f3f3  488b9c24480a0000        MOV RBX,qword ptr [RSP + 0xa48]
00e8f3fb  488b8c24500a0000        MOV RCX,qword ptr [RSP + 0xa50]
00e8f403  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e8f40b  e850030000              CALL 0x00e8f760
00e8f410  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e8f418  48899424d8040000        MOV qword ptr [RSP + 0x4d8],RDX
00e8f420  488dbc24e0040000        LEA RDI,[RSP + 0x4e0]
00e8f428  488db42460010000        LEA RSI,[RSP + 0x160]
00e8f430  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f439  0f1f8000000000          NOP dword ptr [RAX]
00e8f440  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f445  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f44a  e8cb515eff              CALL 0x0047461a
00e8f44f  488b6d00                MOV RBP,qword ptr [RBP]
00e8f453  488b9424d8040000        MOV RDX,qword ptr [RSP + 0x4d8]
00e8f45b  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00e8f463  488dbc2488030000        LEA RDI,[RSP + 0x388]
00e8f46b  488db424e0040000        LEA RSI,[RSP + 0x4e0]
00e8f473  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f47c  0f1f4000                NOP dword ptr [RAX]
00e8f480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f48a  e88b515eff              CALL 0x0047461a
00e8f48f  488b6d00                MOV RBP,qword ptr [RBP]
00e8f493  4885c0                  TEST RAX,RAX
00e8f496  0f84b2000000            JZ 0x00e8f54e
00e8f49c  0f1f4000                NOP dword ptr [RAX]
00e8f4a0  4881f986270000          CMP RCX,0x2786
00e8f4a7  7440                    JZ 0x00e8f4e9
00e8f4a9  4881f985270000          CMP RCX,0x2785
00e8f4b0  7437                    JZ 0x00e8f4e9
00e8f4b2  4881f987270000          CMP RCX,0x2787
00e8f4b9  742e                    JZ 0x00e8f4e9
00e8f4bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8f4c0  4881f978270000          CMP RCX,0x2778
00e8f4c7  7420                    JZ 0x00e8f4e9
00e8f4c9  4881f9a9270000          CMP RCX,0x27a9
00e8f4d0  7417                    JZ 0x00e8f4e9
00e8f4d2  4881f9aa270000          CMP RCX,0x27aa
00e8f4d9  740e                    JZ 0x00e8f4e9
00e8f4db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8f4e0  4881f979270000          CMP RCX,0x2779
00e8f4e7  752d                    JNZ 0x00e8f516
00e8f4e9  488b1da82e3d01          MOV RBX,qword ptr [0x02262398]
00e8f4f0  488d05c9fd0f00          LEA RAX,[0xf8f2c0]
00e8f4f7  e8447058ff              CALL 0x00416540
00e8f4fc  488b08                  MOV RCX,qword ptr [RAX]
00e8f4ff  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e8f503  b890010000              MOV EAX,0x190
00e8f508  bbe9030000              MOV EBX,0x3e9
00e8f50d  4881c4300a0000          ADD RSP,0xa30
00e8f514  5d                      POP RBP
00e8f515  c3                      RET
00e8f516  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e8f51e  488b1d732e3d01          MOV RBX,qword ptr [0x02262398]
00e8f525  488d0594fd0f00          LEA RAX,[0xf8f2c0]
00e8f52c  e80f7058ff              CALL 0x00416540
00e8f531  488b08                  MOV RCX,qword ptr [RAX]
00e8f534  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e8f538  b8f4010000              MOV EAX,0x1f4
00e8f53d  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e8f545  4881c4300a0000          ADD RSP,0xa30
00e8f54c  5d                      POP RBP
00e8f54d  c3                      RET
00e8f54e  833d8ba0400100          CMP dword ptr [0x022995e0],0x0
00e8f555  741c                    JZ 0x00e8f573
00e8f557  488d0582642300          LEA RAX,[0x10c59e0]
00e8f55e  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e8f566  488d8c2480030000        LEA RCX,[RSP + 0x380]
00e8f56e  e8ad9558ff              CALL 0x00418b20
00e8f573  488b8c2480030000        MOV RCX,qword ptr [RSP + 0x380]
00e8f57b  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e8f583  48890b                  MOV qword ptr [RBX],RCX
00e8f586  488bbc2420030000        MOV RDI,qword ptr [RSP + 0x320]
00e8f58e  488db42488030000        LEA RSI,[RSP + 0x388]
00e8f596  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8f59f  90                      NOP
00e8f5a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8f5a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8f5aa  e86b505eff              CALL 0x0047461a
00e8f5af  488b6d00                MOV RBP,qword ptr [RBP]
00e8f5b3  488d0526642300          LEA RAX,[0x10c59e0]
00e8f5ba  e8010558ff              CALL 0x0040fac0
00e8f5bf  4889c3                  MOV RBX,RAX
00e8f5c2  488d0517642300          LEA RAX,[0x10c59e0]
00e8f5c9  e8922669ff              CALL 0x00521c60
00e8f5ce  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e8f5d6  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e8f5de  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e8f5e6  488b9424480a0000        MOV RDX,qword ptr [RSP + 0xa48]
00e8f5ee  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e8f5f5  488b8424500a0000        MOV RAX,qword ptr [RSP + 0xa50]
00e8f5fd  ffd2                    CALL RDX
00e8f5ff  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e8f607  488d05d2b11700          LEA RAX,[0x100a7e0]
00e8f60e  e86d2d58ff              CALL 0x00412380
00e8f613  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e8f61b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8f61f  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e8f627  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8f62b  833dae9f400100          CMP dword ptr [0x022995e0],0x0
00e8f632  750c                    JNZ 0x00e8f640
00e8f634  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e8f63c  eb12                    JMP 0x00e8f650
00e8f640  e85b465eff              CALL 0x00473ca0
00e8f645  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e8f64d  498913                  MOV qword ptr [R11],RDX
00e8f650  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e8f658  488910                  MOV qword ptr [RAX],RDX
00e8f65b  488d1d3e74c600          LEA RBX,[0x1af6aa0]
00e8f662  4889c1                  MOV RCX,RAX
00e8f665  488d0534691100          LEA RAX,[0xfa5fa0]
00e8f66c  e80f0958ff              CALL 0x0040ff80
00e8f671  4885c0                  TEST RAX,RAX
00e8f674  743c                    JZ 0x00e8f6b2
00e8f676  488d0d2374c600          LEA RCX,[0x1af6aa0]
00e8f67d  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e8f685  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e8f68d  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e8f695  488d0544a81700          LEA RAX,[0x1009ee0]
00e8f69c  488d9c2470030000        LEA RBX,[RSP + 0x370]
00e8f6a4  e8170458ff              CALL 0x0040fac0
00e8f6a9  488d0de8bcc600          LEA RCX,[0x1afb398]
00e8f6b0  eb3a                    JMP 0x00e8f6ec
00e8f6b2  488d0de773c600          LEA RCX,[0x1af6aa0]
00e8f6b9  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e8f6c1  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e8f6c9  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00e8f6d1  488d05a8d31600          LEA RAX,[0xffca80]
00e8f6d8  488d9c2460030000        LEA RBX,[RSP + 0x360]
00e8f6e0  e8db0358ff              CALL 0x0040fac0
00e8f6e5  488d0dd4bcc600          LEA RCX,[0x1afb3c0]
00e8f6ec  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e8f6f4  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e8f6f8  833de19e400100          CMP dword ptr [0x022995e0],0x0
00e8f6ff  90                      NOP
00e8f700  7410                    JZ 0x00e8f712
00e8f702  e8b9455eff              CALL 0x00473cc0
00e8f707  498903                  MOV qword ptr [R11],RAX
00e8f70a  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e8f70e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8f712  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8f716  b8c8000000              MOV EAX,0xc8
00e8f71b  31db                    XOR EBX,EBX
00e8f71d  31c9                    XOR ECX,ECX
00e8f71f  4889df                  MOV RDI,RBX
00e8f722  4881c4300a0000          ADD RSP,0xa30
00e8f729  5d                      POP RBP
00e8f72a  c3                      RET
00e8f72b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e8f730  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8f735  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8f73a  e8a1265eff              CALL 0x00471de0
00e8f73f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8f744  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8f749  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e8f74e  e94df7ffff              JMP 0x00e8eea0
