// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesBoxTextGen
// function_id: FUNC-0xe6c680
// entry: 0xe6c680  body_end(excl): 0xe6d604
// instructions: 722

00e6c680  4c8da424b8fbffff        LEA R12,[RSP + -0x448]
00e6c688  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6c68c  0f86460f0000            JBE 0x00e6d5d8
00e6c692  55                      PUSH RBP
00e6c693  4889e5                  MOV RBP,RSP
00e6c696  4881ecc0040000          SUB RSP,0x4c0
00e6c69d  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e6c6a5  48899c24d8040000        MOV qword ptr [RSP + 0x4d8],RBX
00e6c6ad  48898c24e0040000        MOV qword ptr [RSP + 0x4e0],RCX
00e6c6b5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6c6bc  4889c8                  MOV RAX,RCX
00e6c6bf  90                      NOP
00e6c6c0  ffd2                    CALL RDX
00e6c6c2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e6c6c7  7508                    JNZ 0x00e6c6d1
00e6c6c9  31c9                    XOR ECX,ECX
00e6c6cb  31db                    XOR EBX,EBX
00e6c6cd  31c0                    XOR EAX,EAX
00e6c6cf  eb42                    JMP 0x00e6c713
00e6c6d1  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6c6d9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6c6e0  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6c6e8  ffd2                    CALL RDX
00e6c6ea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6c6ee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e6c6f2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e6c6fa  488d059f931300          LEA RAX,[0xfa5aa0]
00e6c701  e87a375aff              CALL 0x0040fe80
00e6c706  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e6c70e  e80d5461ff              CALL 0x00481b20
00e6c713  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e6c71b  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e6c723  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e6c72b  488b9424d8040000        MOV RDX,qword ptr [RSP + 0x4d8]
00e6c733  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6c73a  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6c742  ffd6                    CALL RSI
00e6c744  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6c74c  488d058de01900          LEA RAX,[0x100a7e0]
00e6c753  e8285c5aff              CALL 0x00412380
00e6c758  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6c760  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6c764  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e6c76c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6c770  833d69ce420100          CMP dword ptr [0x022995e0],0x0
00e6c777  750a                    JNZ 0x00e6c783
00e6c779  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6c781  eb10                    JMP 0x00e6c793
00e6c783  e8187560ff              CALL 0x00473ca0
00e6c788  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6c790  498933                  MOV qword ptr [R11],RSI
00e6c793  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e6c79b  488930                  MOV qword ptr [RAX],RSI
00e6c79e  488d1dfba2c800          LEA RBX,[0x1af6aa0]
00e6c7a5  4889c1                  MOV RCX,RAX
00e6c7a8  488d05f1971300          LEA RAX,[0xfa5fa0]
00e6c7af  e8cc375aff              CALL 0x0040ff80
00e6c7b4  4885c0                  TEST RAX,RAX
00e6c7b7  7445                    JZ 0x00e6c7fe
00e6c7b9  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e6c7c2  488d0dd7a2c800          LEA RCX,[0x1af6aa0]
00e6c7c9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6c7d1  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6c7d9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e6c7e1  488d05f8d61900          LEA RAX,[0x1009ee0]
00e6c7e8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6c7f0  e8cb325aff              CALL 0x0040fac0
00e6c7f5  488d0d9cebc800          LEA RCX,[0x1afb398]
00e6c7fc  eb43                    JMP 0x00e6c841
00e6c7fe  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e6c807  488d0d92a2c800          LEA RCX,[0x1af6aa0]
00e6c80e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6c816  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6c81e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e6c826  488d0553021900          LEA RAX,[0xffca80]
00e6c82d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6c835  e886325aff              CALL 0x0040fac0
00e6c83a  488d0d7febc800          LEA RCX,[0x1afb3c0]
00e6c841  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6c849  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6c84d  833d8ccd420100          CMP dword ptr [0x022995e0],0x0
00e6c854  7410                    JZ 0x00e6c866
00e6c856  e8657460ff              CALL 0x00473cc0
00e6c85b  498903                  MOV qword ptr [R11],RAX
00e6c85e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6c862  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6c866  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6c86a  488d052f222100          LEA RAX,[0x107eaa0]
00e6c871  e80a5b5aff              CALL 0x00412380
00e6c876  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6c87e  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6c886  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6c88d  488d1d8c920a00          LEA RBX,[0xf15b20]
00e6c894  4889c6                  MOV RSI,RAX
00e6c897  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6c89f  4889f1                  MOV RCX,RSI
00e6c8a2  ffd2                    CALL RDX
00e6c8a4  4885c0                  TEST RAX,RAX
00e6c8a7  0f841e010000            JZ 0x00e6c9cb
00e6c8ad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e6c8b1  4889d8                  MOV RAX,RBX
00e6c8b4  ffd1                    CALL RCX
00e6c8b6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6c8be  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e6c8c6  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6c8ce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e6c8d5  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6c8dd  ffd2                    CALL RDX
00e6c8df  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e6c8e7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6c8ef  488d052afa0d00          LEA RAX,[0xf4c320]
00e6c8f6  e8855a5aff              CALL 0x00412380
00e6c8fb  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6c903  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6c90b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e6c913  e808345aff              CALL 0x0040fd20
00e6c918  488d0da1db0c00          LEA RCX,[0xf3a4c0]
00e6c91f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6c927  48890a                  MOV qword ptr [RDX],RCX
00e6c92a  833dafcc420100          CMP dword ptr [0x022995e0],0x0
00e6c931  7410                    JZ 0x00e6c943
00e6c933  e8887360ff              CALL 0x00473cc0
00e6c938  498903                  MOV qword ptr [R11],RAX
00e6c93b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6c93f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e6c943  48894208                MOV qword ptr [RDX + 0x8],RAX
00e6c947  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e6c94f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e6c957  e8c4335aff              CALL 0x0040fd20
00e6c95c  488d0d5ddb0c00          LEA RCX,[0xf3a4c0]
00e6c963  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6c96b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6c96f  833d6acc420100          CMP dword ptr [0x022995e0],0x0
00e6c976  7410                    JZ 0x00e6c988
00e6c978  e8437360ff              CALL 0x00473cc0
00e6c97d  498903                  MOV qword ptr [R11],RAX
00e6c980  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6c984  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6c988  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6c98c  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6c994  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6c99c  4889d1                  MOV RCX,RDX
00e6c99f  bf02000000              MOV EDI,0x2
00e6c9a4  4889fe                  MOV RSI,RDI
00e6c9a7  e8f4f4eaff              CALL 0x00d1bea0
00e6c9ac  b890010000              MOV EAX,0x190
00e6c9b1  bbe9030000              MOV EBX,0x3e9
00e6c9b6  488d0d1fd02a00          LEA RCX,[0x11199dc]
00e6c9bd  bf24000000              MOV EDI,0x24
00e6c9c2  4881c4c0040000          ADD RSP,0x4c0
00e6c9c9  5d                      POP RBP
00e6c9ca  c3                      RET
00e6c9cb  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6c9d3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6c9da  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6c9e2  ffd2                    CALL RDX
00e6c9e4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6c9ec  488d05eddd1900          LEA RAX,[0x100a7e0]
00e6c9f3  e888595aff              CALL 0x00412380
00e6c9f8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6ca00  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6ca04  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6ca0c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6ca10  833dc9cb420100          CMP dword ptr [0x022995e0],0x0
00e6ca17  750a                    JNZ 0x00e6ca23
00e6ca19  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6ca21  eb10                    JMP 0x00e6ca33
00e6ca23  e8787260ff              CALL 0x00473ca0
00e6ca28  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6ca30  498913                  MOV qword ptr [R11],RDX
00e6ca33  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e6ca3b  488910                  MOV qword ptr [RAX],RDX
00e6ca3e  488d1d5ba0c800          LEA RBX,[0x1af6aa0]
00e6ca45  4889c1                  MOV RCX,RAX
00e6ca48  488d0551951300          LEA RAX,[0xfa5fa0]
00e6ca4f  e82c355aff              CALL 0x0040ff80
00e6ca54  4885c0                  TEST RAX,RAX
00e6ca57  743c                    JZ 0x00e6ca95
00e6ca59  488d0d40a0c800          LEA RCX,[0x1af6aa0]
00e6ca60  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6ca68  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6ca70  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e6ca78  488d0561d41900          LEA RAX,[0x1009ee0]
00e6ca7f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6ca87  e834305aff              CALL 0x0040fac0
00e6ca8c  488d0d05e9c800          LEA RCX,[0x1afb398]
00e6ca93  eb3a                    JMP 0x00e6cacf
00e6ca95  488d0d04a0c800          LEA RCX,[0x1af6aa0]
00e6ca9c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6caa4  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6caac  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e6cab4  488d05c5ff1800          LEA RAX,[0xffca80]
00e6cabb  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6cac3  e8f82f5aff              CALL 0x0040fac0
00e6cac8  488d0df1e8c800          LEA RCX,[0x1afb3c0]
00e6cacf  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6cad7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6cadb  833dfeca420100          CMP dword ptr [0x022995e0],0x0
00e6cae2  7410                    JZ 0x00e6caf4
00e6cae4  e8d77160ff              CALL 0x00473cc0
00e6cae9  498903                  MOV qword ptr [R11],RAX
00e6caec  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6caf0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6caf4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6caf8  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6cb00  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6cb08  e813e0eaff              CALL 0x00d1ab20
00e6cb0d  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e6cb15  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e6cb1d  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e6cb26  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e6cb2e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6cb37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6cb40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6cb45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6cb4a  e8337860ff              CALL 0x00474382
00e6cb4f  488b6d00                MOV RBP,qword ptr [RBP]
00e6cb53  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6cb5b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6cb5f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e6cb63  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e6cb67  4889c7                  MOV RDI,RAX
00e6cb6a  4889f0                  MOV RAX,RSI
00e6cb6d  4889de                  MOV RSI,RBX
00e6cb70  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6cb78  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e6cb80  ffd2                    CALL RDX
00e6cb82  488b1424                MOV RDX,qword ptr [RSP]
00e6cb86  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e6cb8e  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e6cb96  488d742408              LEA RSI,[RSP + 0x8]
00e6cb9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6cba0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6cba5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6cbaa  e8217b60ff              CALL 0x004746d0
00e6cbaf  488b6d00                MOV RBP,qword ptr [RBP]
00e6cbb3  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e6cbbb  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e6cbc3  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e6cbcb  488db42418030000        LEA RSI,[RSP + 0x318]
00e6cbd3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6cbdc  0f1f4000                NOP dword ptr [RAX]
00e6cbe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6cbe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6cbea  e8e17a60ff              CALL 0x004746d0
00e6cbef  488b6d00                MOV RBP,qword ptr [RBP]
00e6cbf3  4885c0                  TEST RAX,RAX
00e6cbf6  0f859d000000            JNZ 0x00e6cc99
00e6cbfc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6cc04  48837e6000              CMP qword ptr [RSI + 0x60],0x0
00e6cc09  751f                    JNZ 0x00e6cc2a
00e6cc0b  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e6cc13  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e6cc1b  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e6cc23  31c0                    XOR EAX,EAX
00e6cc25  e986080000              JMP 0x00e6d4b0
00e6cc2a  488d05eff60d00          LEA RAX,[0xf4c320]
00e6cc31  e84a575aff              CALL 0x00412380
00e6cc36  488d0d83d80c00          LEA RCX,[0xf3a4c0]
00e6cc3d  488908                  MOV qword ptr [RAX],RCX
00e6cc40  488d15c94dc800          LEA RDX,[0x1af1a10]
00e6cc47  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6cc4b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6cc4f  488d0daa4ec800          LEA RCX,[0x1af1b00]
00e6cc56  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6cc5a  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6cc62  4889c1                  MOV RCX,RAX
00e6cc65  bf02000000              MOV EDI,0x2
00e6cc6a  4889fe                  MOV RSI,RDI
00e6cc6d  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6cc75  e826f2eaff              CALL 0x00d1bea0
00e6cc7a  b890010000              MOV EAX,0x190
00e6cc7f  bbe9030000              MOV EBX,0x3e9
00e6cc84  488d0d58e52900          LEA RCX,[0x110b1e3]
00e6cc8b  bf1a000000              MOV EDI,0x1a
00e6cc90  4881c4c0040000          ADD RSP,0x4c0
00e6cc97  5d                      POP RBP
00e6cc98  c3                      RET
00e6cc99  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e6cca1  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e6cca9  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e6ccb1  488b05f8563f01          MOV RAX,qword ptr [0x022623b0]
00e6ccb8  f20f1005684bc900        MOVSD XMM0,qword ptr [0x01b01828]
00e6ccc0  488b1d694bc900          MOV RBX,qword ptr [0x01b01830]
00e6ccc7  488b0d6a4bc900          MOV RCX,qword ptr [0x01b01838]
00e6ccce  488b3d6b4bc900          MOV RDI,qword ptr [0x01b01840]
00e6ccd5  488b356c4bc900          MOV RSI,qword ptr [0x01b01848]
00e6ccdc  4c8b056d4bc900          MOV R8,qword ptr [0x01b01850]
00e6cce3  4c8b0d6e4bc900          MOV R9,qword ptr [0x01b01858]
00e6ccea  4c8b156f4bc900          MOV R10,qword ptr [0x01b01860]
00e6ccf1  e84acce8ff              CALL 0x00cf9940
00e6ccf6  488d0523591d00          LEA RAX,[0x1042620]
00e6ccfd  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e6cd05  e8b62d5aff              CALL 0x0040fac0
00e6cd0a  4889c3                  MOV RBX,RAX
00e6cd0d  488d050c591d00          LEA RAX,[0x1042620]
00e6cd14  e8474f6bff              CALL 0x00521c60
00e6cd19  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e6cd21  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6cd29  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6cd31  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6cd39  e822eceaff              CALL 0x00d1b960
00e6cd3e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e6cd46  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e6cd4e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6cd52  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6cd5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6cd60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6cd65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6cd6a  e81c7660ff              CALL 0x0047438b
00e6cd6f  488b6d00                MOV RBP,qword ptr [RBP]
00e6cd73  488d1546d70c00          LEA RDX,[0xf3a4c0]
00e6cd7a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e6cd82  4c8d1dd74bc800          LEA R11,[0x1af1960]
00e6cd89  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e6cd91  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e6cd99  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e6cda1  31c0                    XOR EAX,EAX
00e6cda3  e858ca5eff              CALL 0x00459800
00e6cda8  e8732f5aff              CALL 0x0040fd20
00e6cdad  488d150cd70c00          LEA RDX,[0xf3a4c0]
00e6cdb4  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e6cdbc  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e6cdc4  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e6cdcc  4c8d1dad4bc800          LEA R11,[0x1af1980]
00e6cdd3  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e6cddb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6cde3  4d85db                  TEST R11,R11
00e6cde6  7406                    JZ 0x00e6cdee
00e6cde8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6cdec  eb03                    JMP 0x00e6cdf1
00e6cdee  4c89d8                  MOV RAX,R11
00e6cdf1  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e6cdf9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6ce01  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e6ce09  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e6ce11  488d0d784bc800          LEA RCX,[0x1af1990]
00e6ce18  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e6ce20  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6ce28  e8732e5aff              CALL 0x0040fca0
00e6ce2d  488d0d0cd80c00          LEA RCX,[0xf3a640]
00e6ce34  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e6ce3c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e6ce44  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6ce49  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6ce52  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e6ce5a  bb02000000              MOV EBX,0x2
00e6ce5f  31ff                    XOR EDI,EDI
00e6ce61  488db42428020000        LEA RSI,[RSP + 0x228]
00e6ce69  41b806000000            MOV R8D,0x6
00e6ce6f  4d89c1                  MOV R9,R8
00e6ce72  31c9                    XOR ECX,ECX
00e6ce74  e8478ac6ff              CALL 0x00ad58c0
00e6ce79  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6ce81  488b0e                  MOV RCX,qword ptr [RSI]
00e6ce84  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00e6ce8c  488d4e08                LEA RCX,[RSI + 0x8]
00e6ce90  488dbc2430040000        LEA RDI,[RSP + 0x430]
00e6ce98  4889ce                  MOV RSI,RCX
00e6ce9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6cea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6cea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ceaa  e8137860ff              CALL 0x004746c2
00e6ceaf  488b6d00                MOV RBP,qword ptr [RBP]
00e6ceb3  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e6cebb  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e6cec3  4889c8                  MOV RAX,RCX
00e6cec6  e855c05fff              CALL 0x00468f20
00e6cecb  483df4010000            CMP RAX,0x1f4
00e6ced1  7f1a                    JG 0x00e6ceed
00e6ced3  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e6cedb  4889d6                  MOV RSI,RDX
00e6cede  488bbc2450040000        MOV RDI,qword ptr [RSP + 0x450]
00e6cee6  31c0                    XOR EAX,EAX
00e6cee8  e91c050000              JMP 0x00e6d409
00e6ceed  b801000000              MOV EAX,0x1
00e6cef2  b91e000000              MOV ECX,0x1e
00e6cef7  488d151d3f2a00          LEA RDX,[0x1110e1b]
00e6cefe  6690                    NOP
00e6cf00  84c0                    TEST AL,AL
00e6cf02  0f8586040000            JNZ 0x00e6d38e
00e6cf08  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6cf10  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6cf18  e8230febff              CALL 0x00d1de40
00e6cf1d  488dbc2498030000        LEA RDI,[RSP + 0x398]
00e6cf25  488d7fd0                LEA RDI,[RDI + -0x30]
00e6cf29  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6cf2e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6cf33  e8417460ff              CALL 0x00474379
00e6cf38  488b6d00                MOV RBP,qword ptr [RBP]
00e6cf3c  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6cf44  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e6cf4c  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6cf54  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e6cf5c  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e6cf64  488b11                  MOV RDX,qword ptr [RCX]
00e6cf67  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e6cf6b  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e6cf73  4889b424b0030000        MOV qword ptr [RSP + 0x3b0],RSI
00e6cf7b  48c78424c803000001000000  MOV qword ptr [RSP + 0x3c8],0x1
00e6cf87  48c78424d803000000020000  MOV qword ptr [RSP + 0x3d8],0x200
00e6cf93  48c78424d003000000020000  MOV qword ptr [RSP + 0x3d0],0x200
00e6cf9f  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e6cfa7  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e6cfaf  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e6cfb3  4883fa0b                CMP RDX,0xb
00e6cfb7  0f858c000000            JNZ 0x00e6d049
00e6cfbd  4c8b01                  MOV R8,qword ptr [RCX]
00e6cfc0  49b933363043565f5330    MOV R9,0x30535f5643303633
00e6cfca  4d3908                  CMP qword ptr [R8],R9
00e6cfcd  751c                    JNZ 0x00e6cfeb
00e6cfcf  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6cfd6  750d                    JNZ 0x00e6cfe5
00e6cfd8  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6cfdd  7473                    JZ 0x00e6d052
00e6cfdf  4883fa0b                CMP RDX,0xb
00e6cfe3  eb0a                    JMP 0x00e6cfef
00e6cfe5  4883fa0b                CMP RDX,0xb
00e6cfe9  eb04                    JMP 0x00e6cfef
00e6cfeb  4883fa0b                CMP RDX,0xb
00e6cfef  7558                    JNZ 0x00e6d049
00e6cff1  49b933363043565f4330    MOV R9,0x30435f5643303633
00e6cffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6d000  4d3908                  CMP qword ptr [R8],R9
00e6d003  751d                    JNZ 0x00e6d022
00e6d005  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6d00c  750d                    JNZ 0x00e6d01b
00e6d00e  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6d013  743d                    JZ 0x00e6d052
00e6d015  4883fa0b                CMP RDX,0xb
00e6d019  eb0b                    JMP 0x00e6d026
00e6d01b  4883fa0b                CMP RDX,0xb
00e6d01f  90                      NOP
00e6d020  eb04                    JMP 0x00e6d026
00e6d022  4883fa0b                CMP RDX,0xb
00e6d026  7521                    JNZ 0x00e6d049
00e6d028  48ba33363043565f5730    MOV RDX,0x30575f5643303633
00e6d032  493910                  CMP qword ptr [R8],RDX
00e6d035  7512                    JNZ 0x00e6d049
00e6d037  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6d03e  6690                    NOP
00e6d040  7507                    JNZ 0x00e6d049
00e6d042  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6d047  7409                    JZ 0x00e6d052
00e6d049  440f11bc2400040000      MOVUPS xmmword ptr [RSP + 0x400],XMM15
00e6d052  488b9424d0040000        MOV RDX,qword ptr [RSP + 0x4d0]
00e6d05a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6d05e  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e6d062  498b5038                MOV RDX,qword ptr [R8 + 0x38]
00e6d066  4889e7                  MOV RDI,RSP
00e6d069  488db42498030000        LEA RSI,[RSP + 0x398]
00e6d071  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6d07a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e6d080  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6d085  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6d08a  e8337660ff              CALL 0x004746c2
00e6d08f  488b6d00                MOV RBP,qword ptr [RBP]
00e6d093  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6d09b  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e6d0a3  ffd2                    CALL RDX
00e6d0a5  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e6d0ad  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e6d0b5  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e6d0bd  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e6d0c5  4885f6                  TEST RSI,RSI
00e6d0c8  0f85cb000000            JNZ 0x00e6d199
00e6d0ce  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e6d0d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6d0df  90                      NOP
00e6d0e0  4881fa98750000          CMP RDX,0x7598
00e6d0e7  0f847a000000            JZ 0x00e6d167
00e6d0ed  4881fa97750000          CMP RDX,0x7597
00e6d0f4  743f                    JZ 0x00e6d135
00e6d0f6  4889f8                  MOV RAX,RDI
00e6d0f9  e8a22b5aff              CALL 0x0040fca0
00e6d0fe  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6d106  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6d10d  488d1d988b2900          LEA RBX,[0x1105cac]
00e6d114  488d3d25d50c00          LEA RDI,[0xf3a640]
00e6d11b  4889c6                  MOV RSI,RAX
00e6d11e  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6d126  4889ca                  MOV RDX,RCX
00e6d129  b916000000              MOV ECX,0x16
00e6d12e  ffd2                    CALL RDX
00e6d130  e944020000              JMP 0x00e6d379
00e6d135  488b1d5c523f01          MOV RBX,qword ptr [0x02262398]
00e6d13c  488d057d211200          LEA RAX,[0xf8f2c0]
00e6d143  b9ee030000              MOV ECX,0x3ee
00e6d148  e8f3935aff              CALL 0x00416540
00e6d14d  488b08                  MOV RCX,qword ptr [RAX]
00e6d150  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6d154  b891010000              MOV EAX,0x191
00e6d159  bbee030000              MOV EBX,0x3ee
00e6d15e  4881c4c0040000          ADD RSP,0x4c0
00e6d165  5d                      POP RBP
00e6d166  c3                      RET
00e6d167  488b1d2a523f01          MOV RBX,qword ptr [0x02262398]
00e6d16e  488d054b211200          LEA RAX,[0xf8f2c0]
00e6d175  b9ec030000              MOV ECX,0x3ec
00e6d17a  e8c1935aff              CALL 0x00416540
00e6d17f  488b08                  MOV RCX,qword ptr [RAX]
00e6d182  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6d186  b891010000              MOV EAX,0x191
00e6d18b  bbec030000              MOV EBX,0x3ec
00e6d190  4881c4c0040000          ADD RSP,0x4c0
00e6d197  5d                      POP RBP
00e6d198  c3                      RET
00e6d199  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e6d1a1  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e6d1a9  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e6d1b1  488b05f8513f01          MOV RAX,qword ptr [0x022623b0]
00e6d1b8  f20f10052847c900        MOVSD XMM0,qword ptr [0x01b018e8]
00e6d1c0  488b1d2947c900          MOV RBX,qword ptr [0x01b018f0]
00e6d1c7  488b0d2a47c900          MOV RCX,qword ptr [0x01b018f8]
00e6d1ce  488b3d2b47c900          MOV RDI,qword ptr [0x01b01900]
00e6d1d5  488b352c47c900          MOV RSI,qword ptr [0x01b01908]
00e6d1dc  4c8b052d47c900          MOV R8,qword ptr [0x01b01910]
00e6d1e3  4c8b0d2e47c900          MOV R9,qword ptr [0x01b01918]
00e6d1ea  4c8b152f47c900          MOV R10,qword ptr [0x01b01920]
00e6d1f1  e84ac7e8ff              CALL 0x00cf9940
00e6d1f6  488d0563251a00          LEA RAX,[0x100f760]
00e6d1fd  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e6d205  e8b6285aff              CALL 0x0040fac0
00e6d20a  4889c3                  MOV RBX,RAX
00e6d20d  488d054c251a00          LEA RAX,[0x100f760]
00e6d214  e8474a6bff              CALL 0x00521c60
00e6d219  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e6d221  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e6d229  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6d231  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6d239  e822e7eaff              CALL 0x00d1b960
00e6d23e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e6d246  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e6d24e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6d252  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6d25b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6d260  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6d265  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6d26a  e81c7160ff              CALL 0x0047438b
00e6d26f  488b6d00                MOV RBP,qword ptr [RBP]
00e6d273  488d1546d20c00          LEA RDX,[0xf3a4c0]
00e6d27a  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e6d282  4c8d1d8748c800          LEA R11,[0x1af1b10]
00e6d289  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e6d291  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e6d299  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6d2a1  31c0                    XOR EAX,EAX
00e6d2a3  e858c55eff              CALL 0x00459800
00e6d2a8  e8732a5aff              CALL 0x0040fd20
00e6d2ad  488d150cd20c00          LEA RDX,[0xf3a4c0]
00e6d2b4  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e6d2bc  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e6d2c4  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e6d2cc  4c8d1dad46c800          LEA R11,[0x1af1980]
00e6d2d3  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00e6d2db  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6d2e3  4d85db                  TEST R11,R11
00e6d2e6  7406                    JZ 0x00e6d2ee
00e6d2e8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6d2ec  eb03                    JMP 0x00e6d2f1
00e6d2ee  4c89de                  MOV RSI,R11
00e6d2f1  4889b424f8010000        MOV qword ptr [RSP + 0x1f8],RSI
00e6d2f9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6d301  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e6d309  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e6d311  488d0d7846c800          LEA RCX,[0x1af1990]
00e6d318  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e6d320  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6d328  e873295aff              CALL 0x0040fca0
00e6d32d  488d0d0cd30c00          LEA RCX,[0xf3a640]
00e6d334  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e6d33c  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e6d344  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6d349  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6d352  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e6d35a  bb02000000              MOV EBX,0x2
00e6d35f  31c9                    XOR ECX,ECX
00e6d361  31ff                    XOR EDI,EDI
00e6d363  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e6d36b  41b806000000            MOV R8D,0x6
00e6d371  4d89c1                  MOV R9,R8
00e6d374  e84785c6ff              CALL 0x00ad58c0
00e6d379  b8c8000000              MOV EAX,0xc8
00e6d37e  31db                    XOR EBX,EBX
00e6d380  31c9                    XOR ECX,ECX
00e6d382  4889df                  MOV RDI,RBX
00e6d385  4881c4c0040000          ADD RSP,0x4c0
00e6d38c  5d                      POP RBP
00e6d38d  c3                      RET
00e6d38e  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e6d396  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e6d39e  488d059bf40d00          LEA RAX,[0xf4c840]
00e6d3a5  e8d64f5aff              CALL 0x00412380
00e6d3aa  488d0d0fd10c00          LEA RCX,[0xf3a4c0]
00e6d3b1  488908                  MOV qword ptr [RAX],RCX
00e6d3b4  488d0df546c800          LEA RCX,[0x1af1ab0]
00e6d3bb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6d3bf  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6d3c7  4889c1                  MOV RCX,RAX
00e6d3ca  bf01000000              MOV EDI,0x1
00e6d3cf  4889fe                  MOV RSI,RDI
00e6d3d2  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6d3da  e8c1eaeaff              CALL 0x00d1bea0
00e6d3df  b890010000              MOV EAX,0x190
00e6d3e4  bbe9030000              MOV EBX,0x3e9
00e6d3e9  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e6d3f1  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e6d3f9  4881c4c0040000          ADD RSP,0x4c0
00e6d400  5d                      POP RBP
00e6d401  c3                      RET
00e6d402  498d5018                LEA RDX,[R8 + 0x18]
00e6d406  48ffc0                  INC RAX
00e6d409  4839f8                  CMP RAX,RDI
00e6d40c  7d20                    JGE 0x00e6d42e
00e6d40e  4989d0                  MOV R8,RDX
00e6d411  48837a0804              CMP qword ptr [RDX + 0x8],0x4
00e6d416  74ea                    JZ 0x00e6d402
00e6d418  b801000000              MOV EAX,0x1
00e6d41d  b91e000000              MOV ECX,0x1e
00e6d422  488d15103a2a00          LEA RDX,[0x1110e39]
00e6d429  e9d2faffff              JMP 0x00e6cf00
00e6d42e  4885ff                  TEST RDI,RDI
00e6d431  766c                    JBE 0x00e6d49f
00e6d433  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e6d437  48c1e902                SHR RCX,0x2
00e6d43b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6d440  48398c2468040000        CMP qword ptr [RSP + 0x468],RCX
00e6d448  741b                    JZ 0x00e6d465
00e6d44a  b801000000              MOV EAX,0x1
00e6d44f  b934000000              MOV ECX,0x34
00e6d454  488d15a4dc2b00          LEA RDX,[0x112b0ff]
00e6d45b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6d460  e99bfaffff              JMP 0x00e6cf00
00e6d465  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e6d46d  4885c9                  TEST RCX,RCX
00e6d470  7422                    JZ 0x00e6d494
00e6d472  488b09                  MOV RCX,qword ptr [RCX]
00e6d475  48ffc9                  DEC RCX
00e6d478  4883f903                CMP RCX,0x3
00e6d47c  7616                    JBE 0x00e6d494
00e6d47e  b801000000              MOV EAX,0x1
00e6d483  b919000000              MOV ECX,0x19
00e6d488  488d151dc82900          LEA RDX,[0x1109cac]
00e6d48f  e96cfaffff              JMP 0x00e6cf00
00e6d494  31c0                    XOR EAX,EAX
00e6d496  31c9                    XOR ECX,ECX
00e6d498  31d2                    XOR EDX,EDX
00e6d49a  e961faffff              JMP 0x00e6cf00
00e6d49f  31c0                    XOR EAX,EAX
00e6d4a1  4889c1                  MOV RCX,RAX
00e6d4a4  e8b76b60ff              CALL 0x00474060
00e6d4a9  4883c220                ADD RDX,0x20
00e6d4ad  48ffc0                  INC RAX
00e6d4b0  4c39c0                  CMP RAX,R8
00e6d4b3  7d68                    JGE 0x00e6d51d
00e6d4b5  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e6d4b9  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e6d4bd  75ea                    JNZ 0x00e6d4a9
00e6d4bf  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e6d4c7  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e6d4cf  488b1a                  MOV RBX,qword ptr [RDX]
00e6d4d2  488b06                  MOV RAX,qword ptr [RSI]
00e6d4d5  e8a6a259ff              CALL 0x00407780
00e6d4da  84c0                    TEST AL,AL
00e6d4dc  7524                    JNZ 0x00e6d502
00e6d4de  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e6d4e6  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e6d4ee  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6d4f6  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e6d4fe  6690                    NOP
00e6d500  eba7                    JMP 0x00e6d4a9
00e6d502  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e6d50a  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e6d512  4839d1                  CMP RCX,RDX
00e6d515  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6d51d  0f1f00                  NOP dword ptr [RAX]
00e6d520  0f8c53f9ffff            JL 0x00e6ce79
00e6d526  488d05f3ed0d00          LEA RAX,[0xf4c320]
00e6d52d  e84e4e5aff              CALL 0x00412380
00e6d532  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e6d53a  488d0d7fcf0c00          LEA RCX,[0xf3a4c0]
00e6d541  488908                  MOV qword ptr [RAX],RCX
00e6d544  488d15e544c800          LEA RDX,[0x1af1a30]
00e6d54b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6d54f  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e6d557  488b1a                  MOV RBX,qword ptr [RDX]
00e6d55a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6d55e  4889d8                  MOV RAX,RBX
00e6d561  4889d3                  MOV RBX,RDX
00e6d564  e8b7275aff              CALL 0x0040fd20
00e6d569  488d0d50cf0c00          LEA RCX,[0xf3a4c0]
00e6d570  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e6d578  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6d57c  833d5dc0420100          CMP dword ptr [0x022995e0],0x0
00e6d583  7410                    JZ 0x00e6d595
00e6d585  e8366760ff              CALL 0x00473cc0
00e6d58a  498903                  MOV qword ptr [R11],RAX
00e6d58d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6d591  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6d595  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6d599  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6d5a1  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6d5a9  4889d1                  MOV RCX,RDX
00e6d5ac  bf02000000              MOV EDI,0x2
00e6d5b1  4889fe                  MOV RSI,RDI
00e6d5b4  e8e7e8eaff              CALL 0x00d1bea0
00e6d5b9  b890010000              MOV EAX,0x190
00e6d5be  bbe9030000              MOV EBX,0x3e9
00e6d5c3  488d0dfb632a00          LEA RCX,[0x11139c5]
00e6d5ca  bf20000000              MOV EDI,0x20
00e6d5cf  4881c4c0040000          ADD RSP,0x4c0
00e6d5d6  5d                      POP RBP
00e6d5d7  c3                      RET
00e6d5d8  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6d5dd  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6d5e2  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6d5e7  e8f44760ff              CALL 0x00471de0
00e6d5ec  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6d5f1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6d5f6  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e6d5fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6d600  e97bf0ffff              JMP 0x00e6c680
