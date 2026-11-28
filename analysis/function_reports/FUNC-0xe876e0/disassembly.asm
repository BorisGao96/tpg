// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessBrowser
// function_id: FUNC-0xe876e0
// entry: 0xe876e0  body_end(excl): 0xe87ef8
// instructions: 372

00e876e0  4c8da42460faffff        LEA R12,[RSP + -0x5a0]
00e876e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e876ec  0f86dc070000            JBE 0x00e87ece
00e876f2  55                      PUSH RBP
00e876f3  4889e5                  MOV RBP,RSP
00e876f6  4881ec18060000          SUB RSP,0x618
00e876fd  48899c2430060000        MOV qword ptr [RSP + 0x630],RBX
00e87705  48898c2438060000        MOV qword ptr [RSP + 0x638],RCX
00e8770d  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e87715  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e8771c  4889c8                  MOV RAX,RCX
00e8771f  90                      NOP
00e87720  ffd2                    CALL RDX
00e87722  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e87727  7508                    JNZ 0x00e87731
00e87729  31c9                    XOR ECX,ECX
00e8772b  31db                    XOR EBX,EBX
00e8772d  31c0                    XOR EAX,EAX
00e8772f  eb42                    JMP 0x00e87773
00e87731  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e87739  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e87740  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e87748  ffd2                    CALL RDX
00e8774a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e8774e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e87752  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e8775a  488d053fe31100          LEA RAX,[0xfa5aa0]
00e87761  e81a8758ff              CALL 0x0040fe80
00e87766  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e8776e  e8ada35fff              CALL 0x00481b20
00e87773  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e8777b  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e87783  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e8778b  488b942430060000        MOV RDX,qword ptr [RSP + 0x630]
00e87793  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e8779a  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e877a2  ffd6                    CALL RSI
00e877a4  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e877ac  488d052d301800          LEA RAX,[0x100a7e0]
00e877b3  e8c8ab58ff              CALL 0x00412380
00e877b8  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e877c0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e877c4  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00e877cc  48895010                MOV qword ptr [RAX + 0x10],RDX
00e877d0  833d091e410100          CMP dword ptr [0x022995e0],0x0
00e877d7  750a                    JNZ 0x00e877e3
00e877d9  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e877e1  eb10                    JMP 0x00e877f3
00e877e3  e8b8c45eff              CALL 0x00473ca0
00e877e8  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e877f0  498933                  MOV qword ptr [R11],RSI
00e877f3  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e877fb  488930                  MOV qword ptr [RAX],RSI
00e877fe  488d1d9bf2c600          LEA RBX,[0x1af6aa0]
00e87805  4889c1                  MOV RCX,RAX
00e87808  488d0591e71100          LEA RAX,[0xfa5fa0]
00e8780f  e86c8758ff              CALL 0x0040ff80
00e87814  4885c0                  TEST RAX,RAX
00e87817  7445                    JZ 0x00e8785e
00e87819  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00e87822  488d0d77f2c600          LEA RCX,[0x1af6aa0]
00e87829  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e87831  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e87839  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e87841  488d0598261800          LEA RAX,[0x1009ee0]
00e87848  488d9c2458030000        LEA RBX,[RSP + 0x358]
00e87850  e86b8258ff              CALL 0x0040fac0
00e87855  488d0d3c3bc700          LEA RCX,[0x1afb398]
00e8785c  eb43                    JMP 0x00e878a1
00e8785e  440f11bc2448030000      MOVUPS xmmword ptr [RSP + 0x348],XMM15
00e87867  488d0d32f2c600          LEA RCX,[0x1af6aa0]
00e8786e  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e87876  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e8787e  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e87886  488d05f3511700          LEA RAX,[0xffca80]
00e8788d  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e87895  e8268258ff              CALL 0x0040fac0
00e8789a  488d0d1f3bc700          LEA RCX,[0x1afb3c0]
00e878a1  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e878a9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e878ad  833d2c1d410100          CMP dword ptr [0x022995e0],0x0
00e878b4  7410                    JZ 0x00e878c6
00e878b6  e805c45eff              CALL 0x00473cc0
00e878bb  498903                  MOV qword ptr [R11],RAX
00e878be  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e878c2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e878c6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e878ca  488d050fe12300          LEA RAX,[0x10c59e0]
00e878d1  e8aaaa58ff              CALL 0x00412380
00e878d6  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e878de  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e878e6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e878ed  488d1d6cde0800          LEA RBX,[0xf15760]
00e878f4  4889c6                  MOV RSI,RAX
00e878f7  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e878ff  4889f1                  MOV RCX,RSI
00e87902  ffd2                    CALL RDX
00e87904  4885c0                  TEST RAX,RAX
00e87907  0f841e010000            JZ 0x00e87a2b
00e8790d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e87911  4889d8                  MOV RAX,RBX
00e87914  ffd1                    CALL RCX
00e87916  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e8791e  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e87926  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e8792e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e87935  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e8793d  ffd2                    CALL RDX
00e8793f  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e87947  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e8794f  488d05ca490c00          LEA RAX,[0xf4c320]
00e87956  e825aa58ff              CALL 0x00412380
00e8795b  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e87963  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e8796b  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e87973  e8a88358ff              CALL 0x0040fd20
00e87978  488d0d412b0b00          LEA RCX,[0xf3a4c0]
00e8797f  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e87987  48890a                  MOV qword ptr [RDX],RCX
00e8798a  833d4f1c410100          CMP dword ptr [0x022995e0],0x0
00e87991  7410                    JZ 0x00e879a3
00e87993  e828c35eff              CALL 0x00473cc0
00e87998  498903                  MOV qword ptr [R11],RAX
00e8799b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8799f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e879a3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e879a7  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e879af  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00e879b7  e8648358ff              CALL 0x0040fd20
00e879bc  488d0dfd2a0b00          LEA RCX,[0xf3a4c0]
00e879c3  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e879cb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e879cf  833d0a1c410100          CMP dword ptr [0x022995e0],0x0
00e879d6  7410                    JZ 0x00e879e8
00e879d8  e8e3c25eff              CALL 0x00473cc0
00e879dd  498903                  MOV qword ptr [R11],RAX
00e879e0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e879e4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e879e8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e879ec  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e879f4  488b9c2438060000        MOV RBX,qword ptr [RSP + 0x638]
00e879fc  4889d1                  MOV RCX,RDX
00e879ff  bf02000000              MOV EDI,0x2
00e87a04  4889fe                  MOV RSI,RDI
00e87a07  e89444e9ff              CALL 0x00d1bea0
00e87a0c  b890010000              MOV EAX,0x190
00e87a11  bbe9030000              MOV EBX,0x3e9
00e87a16  488d0dbf1f2900          LEA RCX,[0x11199dc]
00e87a1d  bf24000000              MOV EDI,0x24
00e87a22  4881c418060000          ADD RSP,0x618
00e87a29  5d                      POP RBP
00e87a2a  c3                      RET
00e87a2b  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e87a33  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e87a3a  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e87a42  ffd2                    CALL RDX
00e87a44  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e87a4c  488d058d2d1800          LEA RAX,[0x100a7e0]
00e87a53  e828a958ff              CALL 0x00412380
00e87a58  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e87a60  48894808                MOV qword ptr [RAX + 0x8],RCX
00e87a64  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e87a6c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e87a70  833d691b410100          CMP dword ptr [0x022995e0],0x0
00e87a77  750a                    JNZ 0x00e87a83
00e87a79  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e87a81  eb10                    JMP 0x00e87a93
00e87a83  e818c25eff              CALL 0x00473ca0
00e87a88  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e87a90  498913                  MOV qword ptr [R11],RDX
00e87a93  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e87a9b  488910                  MOV qword ptr [RAX],RDX
00e87a9e  488d1dfbefc600          LEA RBX,[0x1af6aa0]
00e87aa5  4889c1                  MOV RCX,RAX
00e87aa8  488d05f1e41100          LEA RAX,[0xfa5fa0]
00e87aaf  e8cc8458ff              CALL 0x0040ff80
00e87ab4  4885c0                  TEST RAX,RAX
00e87ab7  743c                    JZ 0x00e87af5
00e87ab9  488d0de0efc600          LEA RCX,[0x1af6aa0]
00e87ac0  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e87ac8  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e87ad0  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e87ad8  488d0501241800          LEA RAX,[0x1009ee0]
00e87adf  488d9c2458030000        LEA RBX,[RSP + 0x358]
00e87ae7  e8d47f58ff              CALL 0x0040fac0
00e87aec  488d0da538c700          LEA RCX,[0x1afb398]
00e87af3  eb3a                    JMP 0x00e87b2f
00e87af5  488d0da4efc600          LEA RCX,[0x1af6aa0]
00e87afc  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e87b04  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e87b0c  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e87b14  488d05654f1700          LEA RAX,[0xffca80]
00e87b1b  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e87b23  e8987f58ff              CALL 0x0040fac0
00e87b28  488d0d9138c700          LEA RCX,[0x1afb3c0]
00e87b2f  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e87b37  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e87b3b  833d9e1a410100          CMP dword ptr [0x022995e0],0x0
00e87b42  7410                    JZ 0x00e87b54
00e87b44  e877c15eff              CALL 0x00473cc0
00e87b49  498903                  MOV qword ptr [R11],RAX
00e87b4c  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00e87b50  4d894308                MOV qword ptr [R11 + 0x8],R8
00e87b54  48894248                MOV qword ptr [RDX + 0x48],RAX
00e87b58  440f11bc24c0040000      MOVUPS xmmword ptr [RSP + 0x4c0],XMM15
00e87b61  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e87b69  488d7fd0                LEA RDI,[RDI + -0x30]
00e87b6d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e87b76  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e87b7f  90                      NOP
00e87b80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87b85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87b8a  e8a5c75eff              CALL 0x00474334
00e87b8f  488b6d00                MOV RBP,qword ptr [RBP]
00e87b93  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00e87b9b  488b16                  MOV RDX,qword ptr [RSI]
00e87b9e  48891424                MOV qword ptr [RSP],RDX
00e87ba2  488d5608                LEA RDX,[RSI + 0x8]
00e87ba6  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e87bae  488d7c2408              LEA RDI,[RSP + 0x8]
00e87bb3  4889d6                  MOV RSI,RDX
00e87bb6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e87bbf  90                      NOP
00e87bc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87bc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87bca  e84bca5eff              CALL 0x0047461a
00e87bcf  488b6d00                MOV RBP,qword ptr [RBP]
00e87bd3  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e87bdb  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e87be3  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e87beb  e810030000              CALL 0x00e87f00
00e87bf0  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e87bf8  48899424c0040000        MOV qword ptr [RSP + 0x4c0],RDX
00e87c00  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e87c08  488db42460010000        LEA RSI,[RSP + 0x160]
00e87c10  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e87c19  0f1f8000000000          NOP dword ptr [RAX]
00e87c20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87c25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87c2a  e8ebc95eff              CALL 0x0047461a
00e87c2f  488b6d00                MOV RBP,qword ptr [RBP]
00e87c33  488b9424c0040000        MOV RDX,qword ptr [RSP + 0x4c0]
00e87c3b  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e87c43  488dbc2470030000        LEA RDI,[RSP + 0x370]
00e87c4b  488db424c8040000        LEA RSI,[RSP + 0x4c8]
00e87c53  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e87c5c  0f1f4000                NOP dword ptr [RAX]
00e87c60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87c65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87c6a  e8abc95eff              CALL 0x0047461a
00e87c6f  488b6d00                MOV RBP,qword ptr [RBP]
00e87c73  4885c0                  TEST RAX,RAX
00e87c76  747f                    JZ 0x00e87cf7
00e87c78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e87c80  4881f97c270000          CMP RCX,0x277c
00e87c87  7536                    JNZ 0x00e87cbf
00e87c89  488b1d08a73d01          MOV RBX,qword ptr [0x02262398]
00e87c90  488d0529761000          LEA RAX,[0xf8f2c0]
00e87c97  b97c270000              MOV ECX,0x277c
00e87c9c  0f1f4000                NOP dword ptr [RAX]
00e87ca0  e89be858ff              CALL 0x00416540
00e87ca5  488b08                  MOV RCX,qword ptr [RAX]
00e87ca8  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e87cac  b890010000              MOV EAX,0x190
00e87cb1  bbe9030000              MOV EBX,0x3e9
00e87cb6  4881c418060000          ADD RSP,0x618
00e87cbd  5d                      POP RBP
00e87cbe  c3                      RET
00e87cbf  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e87cc7  488b1dcaa63d01          MOV RBX,qword ptr [0x02262398]
00e87cce  488d05eb751000          LEA RAX,[0xf8f2c0]
00e87cd5  e866e858ff              CALL 0x00416540
00e87cda  488b08                  MOV RCX,qword ptr [RAX]
00e87cdd  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e87ce1  b8f4010000              MOV EAX,0x1f4
00e87ce6  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e87cee  4881c418060000          ADD RSP,0x618
00e87cf5  5d                      POP RBP
00e87cf6  c3                      RET
00e87cf7  833de218410100          CMP dword ptr [0x022995e0],0x0
00e87cfe  6690                    NOP
00e87d00  741c                    JZ 0x00e87d1e
00e87d02  488d05d7dc2300          LEA RAX,[0x10c59e0]
00e87d09  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e87d11  488d8c2468030000        LEA RCX,[RSP + 0x368]
00e87d19  e8020e59ff              CALL 0x00418b20
00e87d1e  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e87d26  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e87d2e  48890b                  MOV qword ptr [RBX],RCX
00e87d31  488bbc2410030000        MOV RDI,qword ptr [RSP + 0x310]
00e87d39  488db42470030000        LEA RSI,[RSP + 0x370]
00e87d41  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87d46  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87d4b  e8cac85eff              CALL 0x0047461a
00e87d50  488b6d00                MOV RBP,qword ptr [RBP]
00e87d54  488d0585dc2300          LEA RAX,[0x10c59e0]
00e87d5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e87d60  e85b7d58ff              CALL 0x0040fac0
00e87d65  4889c3                  MOV RBX,RAX
00e87d68  488d0571dc2300          LEA RAX,[0x10c59e0]
00e87d6f  e8ec9e69ff              CALL 0x00521c60
00e87d74  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e87d7c  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e87d84  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e87d8c  488b942430060000        MOV RDX,qword ptr [RSP + 0x630]
00e87d94  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e87d9b  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e87da3  ffd2                    CALL RDX
00e87da5  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e87dad  488d052c2a1800          LEA RAX,[0x100a7e0]
00e87db4  e8c7a558ff              CALL 0x00412380
00e87db9  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e87dc1  48894808                MOV qword ptr [RAX + 0x8],RCX
00e87dc5  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e87dcd  48894810                MOV qword ptr [RAX + 0x10],RCX
00e87dd1  833d0818410100          CMP dword ptr [0x022995e0],0x0
00e87dd8  750a                    JNZ 0x00e87de4
00e87dda  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e87de2  eb10                    JMP 0x00e87df4
00e87de4  e8b7be5eff              CALL 0x00473ca0
00e87de9  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e87df1  498913                  MOV qword ptr [R11],RDX
00e87df4  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e87dfc  488910                  MOV qword ptr [RAX],RDX
00e87dff  488d1d9aecc600          LEA RBX,[0x1af6aa0]
00e87e06  4889c1                  MOV RCX,RAX
00e87e09  488d0590e11100          LEA RAX,[0xfa5fa0]
00e87e10  e86b8158ff              CALL 0x0040ff80
00e87e15  4885c0                  TEST RAX,RAX
00e87e18  743c                    JZ 0x00e87e56
00e87e1a  488d0d7fecc600          LEA RCX,[0x1af6aa0]
00e87e21  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e87e29  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e87e31  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e87e39  488d05a0201800          LEA RAX,[0x1009ee0]
00e87e40  488d9c2458030000        LEA RBX,[RSP + 0x358]
00e87e48  e8737c58ff              CALL 0x0040fac0
00e87e4d  488d0d4435c700          LEA RCX,[0x1afb398]
00e87e54  eb3a                    JMP 0x00e87e90
00e87e56  488d0d43ecc600          LEA RCX,[0x1af6aa0]
00e87e5d  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e87e65  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e87e6d  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e87e75  488d05044c1700          LEA RAX,[0xffca80]
00e87e7c  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e87e84  e8377c58ff              CALL 0x0040fac0
00e87e89  488d0d3035c700          LEA RCX,[0x1afb3c0]
00e87e90  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e87e98  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e87e9c  833d3d17410100          CMP dword ptr [0x022995e0],0x0
00e87ea3  7410                    JZ 0x00e87eb5
00e87ea5  e816be5eff              CALL 0x00473cc0
00e87eaa  498903                  MOV qword ptr [R11],RAX
00e87ead  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e87eb1  49897308                MOV qword ptr [R11 + 0x8],RSI
00e87eb5  48894248                MOV qword ptr [RDX + 0x48],RAX
00e87eb9  b8c8000000              MOV EAX,0xc8
00e87ebe  31db                    XOR EBX,EBX
00e87ec0  31c9                    XOR ECX,ECX
00e87ec2  4889df                  MOV RDI,RBX
00e87ec5  4881c418060000          ADD RSP,0x618
00e87ecc  5d                      POP RBP
00e87ecd  c3                      RET
00e87ece  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e87ed3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e87ed8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e87edd  0f1f00                  NOP dword ptr [RAX]
00e87ee0  e8fb9e5eff              CALL 0x00471de0
00e87ee5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e87eea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e87eef  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e87ef4  e9e7f7ffff              JMP 0x00e876e0
