// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesPanoramaGen
// function_id: FUNC-0xe6b7a0
// entry: 0xe6b7a0  body_end(excl): 0xe6c678
// instructions: 681

00e6b7a0  4c8da424f0fbffff        LEA R12,[RSP + -0x410]
00e6b7a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6b7ac  0f869a0e0000            JBE 0x00e6c64c
00e6b7b2  55                      PUSH RBP
00e6b7b3  4889e5                  MOV RBP,RSP
00e6b7b6  4881ec88040000          SUB RSP,0x488
00e6b7bd  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e6b7c5  48899c24a0040000        MOV qword ptr [RSP + 0x4a0],RBX
00e6b7cd  48898c24a8040000        MOV qword ptr [RSP + 0x4a8],RCX
00e6b7d5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6b7dc  4889c8                  MOV RAX,RCX
00e6b7df  90                      NOP
00e6b7e0  ffd2                    CALL RDX
00e6b7e2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e6b7e7  7508                    JNZ 0x00e6b7f1
00e6b7e9  31c9                    XOR ECX,ECX
00e6b7eb  31db                    XOR EBX,EBX
00e6b7ed  31c0                    XOR EAX,EAX
00e6b7ef  eb42                    JMP 0x00e6b833
00e6b7f1  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e6b7f9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6b800  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e6b808  ffd2                    CALL RDX
00e6b80a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6b80e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e6b812  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e6b81a  488d057fa21300          LEA RAX,[0xfa5aa0]
00e6b821  e85a465aff              CALL 0x0040fe80
00e6b826  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e6b82e  e8ed6261ff              CALL 0x00481b20
00e6b833  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e6b83b  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e6b843  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e6b84b  488b9424a0040000        MOV RDX,qword ptr [RSP + 0x4a0]
00e6b853  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6b85a  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e6b862  ffd6                    CALL RSI
00e6b864  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6b86c  488d056def1900          LEA RAX,[0x100a7e0]
00e6b873  e8086b5aff              CALL 0x00412380
00e6b878  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6b880  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6b884  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e6b88c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6b890  833d49dd420100          CMP dword ptr [0x022995e0],0x0
00e6b897  750a                    JNZ 0x00e6b8a3
00e6b899  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6b8a1  eb10                    JMP 0x00e6b8b3
00e6b8a3  e8f88360ff              CALL 0x00473ca0
00e6b8a8  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6b8b0  498933                  MOV qword ptr [R11],RSI
00e6b8b3  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e6b8bb  488930                  MOV qword ptr [RAX],RSI
00e6b8be  488d1ddbb1c800          LEA RBX,[0x1af6aa0]
00e6b8c5  4889c1                  MOV RCX,RAX
00e6b8c8  488d05d1a61300          LEA RAX,[0xfa5fa0]
00e6b8cf  e8ac465aff              CALL 0x0040ff80
00e6b8d4  4885c0                  TEST RAX,RAX
00e6b8d7  7445                    JZ 0x00e6b91e
00e6b8d9  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e6b8e2  488d0db7b1c800          LEA RCX,[0x1af6aa0]
00e6b8e9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6b8f1  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6b8f9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e6b901  488d05d8e51900          LEA RAX,[0x1009ee0]
00e6b908  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6b910  e8ab415aff              CALL 0x0040fac0
00e6b915  488d0d7cfac800          LEA RCX,[0x1afb398]
00e6b91c  eb43                    JMP 0x00e6b961
00e6b91e  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e6b927  488d0d72b1c800          LEA RCX,[0x1af6aa0]
00e6b92e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6b936  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6b93e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e6b946  488d0533111900          LEA RAX,[0xffca80]
00e6b94d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6b955  e866415aff              CALL 0x0040fac0
00e6b95a  488d0d5ffac800          LEA RCX,[0x1afb3c0]
00e6b961  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6b969  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6b96d  833d6cdc420100          CMP dword ptr [0x022995e0],0x0
00e6b974  7410                    JZ 0x00e6b986
00e6b976  e8458360ff              CALL 0x00473cc0
00e6b97b  498903                  MOV qword ptr [R11],RAX
00e6b97e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6b982  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6b986  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6b98a  488d05efac1e00          LEA RAX,[0x1056680]
00e6b991  e8ea695aff              CALL 0x00412380
00e6b996  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6b99e  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e6b9a6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6b9ad  488d1d2ca40a00          LEA RBX,[0xf15de0]
00e6b9b4  4889c6                  MOV RSI,RAX
00e6b9b7  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e6b9bf  4889f1                  MOV RCX,RSI
00e6b9c2  ffd2                    CALL RDX
00e6b9c4  4885c0                  TEST RAX,RAX
00e6b9c7  0f841e010000            JZ 0x00e6baeb
00e6b9cd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e6b9d1  4889d8                  MOV RAX,RBX
00e6b9d4  ffd1                    CALL RCX
00e6b9d6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6b9de  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e6b9e6  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e6b9ee  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e6b9f5  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e6b9fd  ffd2                    CALL RDX
00e6b9ff  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e6ba07  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6ba0f  488d050a090e00          LEA RAX,[0xf4c320]
00e6ba16  e865695aff              CALL 0x00412380
00e6ba1b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6ba23  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6ba2b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e6ba33  e8e8425aff              CALL 0x0040fd20
00e6ba38  488d0d81ea0c00          LEA RCX,[0xf3a4c0]
00e6ba3f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6ba47  48890a                  MOV qword ptr [RDX],RCX
00e6ba4a  833d8fdb420100          CMP dword ptr [0x022995e0],0x0
00e6ba51  7410                    JZ 0x00e6ba63
00e6ba53  e8688260ff              CALL 0x00473cc0
00e6ba58  498903                  MOV qword ptr [R11],RAX
00e6ba5b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6ba5f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e6ba63  48894208                MOV qword ptr [RDX + 0x8],RAX
00e6ba67  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e6ba6f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e6ba77  e8a4425aff              CALL 0x0040fd20
00e6ba7c  488d0d3dea0c00          LEA RCX,[0xf3a4c0]
00e6ba83  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6ba8b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6ba8f  833d4adb420100          CMP dword ptr [0x022995e0],0x0
00e6ba96  7410                    JZ 0x00e6baa8
00e6ba98  e8238260ff              CALL 0x00473cc0
00e6ba9d  498903                  MOV qword ptr [R11],RAX
00e6baa0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6baa4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6baa8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6baac  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6bab4  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6babc  4889d1                  MOV RCX,RDX
00e6babf  bf02000000              MOV EDI,0x2
00e6bac4  4889fe                  MOV RSI,RDI
00e6bac7  e8d403ebff              CALL 0x00d1bea0
00e6bacc  b890010000              MOV EAX,0x190
00e6bad1  bbe9030000              MOV EBX,0x3e9
00e6bad6  488d0dffde2a00          LEA RCX,[0x11199dc]
00e6badd  bf24000000              MOV EDI,0x24
00e6bae2  4881c488040000          ADD RSP,0x488
00e6bae9  5d                      POP RBP
00e6baea  c3                      RET
00e6baeb  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e6baf3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6bafa  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e6bb02  ffd2                    CALL RDX
00e6bb04  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6bb0c  488d05cdec1900          LEA RAX,[0x100a7e0]
00e6bb13  e868685aff              CALL 0x00412380
00e6bb18  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6bb20  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6bb24  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6bb2c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6bb30  833da9da420100          CMP dword ptr [0x022995e0],0x0
00e6bb37  750a                    JNZ 0x00e6bb43
00e6bb39  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6bb41  eb10                    JMP 0x00e6bb53
00e6bb43  e8588160ff              CALL 0x00473ca0
00e6bb48  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6bb50  498913                  MOV qword ptr [R11],RDX
00e6bb53  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e6bb5b  488910                  MOV qword ptr [RAX],RDX
00e6bb5e  488d1d3bafc800          LEA RBX,[0x1af6aa0]
00e6bb65  4889c1                  MOV RCX,RAX
00e6bb68  488d0531a41300          LEA RAX,[0xfa5fa0]
00e6bb6f  e80c445aff              CALL 0x0040ff80
00e6bb74  4885c0                  TEST RAX,RAX
00e6bb77  743c                    JZ 0x00e6bbb5
00e6bb79  488d0d20afc800          LEA RCX,[0x1af6aa0]
00e6bb80  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6bb88  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6bb90  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e6bb98  488d0541e31900          LEA RAX,[0x1009ee0]
00e6bb9f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6bba7  e8143f5aff              CALL 0x0040fac0
00e6bbac  488d0de5f7c800          LEA RCX,[0x1afb398]
00e6bbb3  eb3a                    JMP 0x00e6bbef
00e6bbb5  488d0de4aec800          LEA RCX,[0x1af6aa0]
00e6bbbc  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6bbc4  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6bbcc  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e6bbd4  488d05a50e1900          LEA RAX,[0xffca80]
00e6bbdb  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6bbe3  e8d83e5aff              CALL 0x0040fac0
00e6bbe8  488d0dd1f7c800          LEA RCX,[0x1afb3c0]
00e6bbef  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6bbf7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6bbfb  833dded9420100          CMP dword ptr [0x022995e0],0x0
00e6bc02  7410                    JZ 0x00e6bc14
00e6bc04  e8b78060ff              CALL 0x00473cc0
00e6bc09  498903                  MOV qword ptr [R11],RAX
00e6bc0c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6bc10  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6bc14  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6bc18  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6bc20  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6bc28  e8f3eeeaff              CALL 0x00d1ab20
00e6bc2d  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e6bc35  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e6bc3d  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00e6bc46  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e6bc4e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6bc57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6bc60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6bc65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6bc6a  e8138760ff              CALL 0x00474382
00e6bc6f  488b6d00                MOV RBP,qword ptr [RBP]
00e6bc73  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e6bc7b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6bc7f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e6bc83  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e6bc87  4889c7                  MOV RDI,RAX
00e6bc8a  4889f0                  MOV RAX,RSI
00e6bc8d  4889de                  MOV RSI,RBX
00e6bc90  488b9c24a0040000        MOV RBX,qword ptr [RSP + 0x4a0]
00e6bc98  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e6bca0  ffd2                    CALL RDX
00e6bca2  488b1424                MOV RDX,qword ptr [RSP]
00e6bca6  4889942470030000        MOV qword ptr [RSP + 0x370],RDX
00e6bcae  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e6bcb6  488d742408              LEA RSI,[RSP + 0x8]
00e6bcbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6bcc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6bcc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6bcca  e8018a60ff              CALL 0x004746d0
00e6bccf  488b6d00                MOV RBP,qword ptr [RBP]
00e6bcd3  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e6bcdb  48899424e8020000        MOV qword ptr [RSP + 0x2e8],RDX
00e6bce3  488dbc24f0020000        LEA RDI,[RSP + 0x2f0]
00e6bceb  488db42478030000        LEA RSI,[RSP + 0x378]
00e6bcf3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6bcfc  0f1f4000                NOP dword ptr [RAX]
00e6bd00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6bd05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6bd0a  e8c18960ff              CALL 0x004746d0
00e6bd0f  488b6d00                MOV RBP,qword ptr [RBP]
00e6bd13  4885c0                  TEST RAX,RAX
00e6bd16  0f859d000000            JNZ 0x00e6bdb9
00e6bd1c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6bd24  48837e2800              CMP qword ptr [RSI + 0x28],0x0
00e6bd29  751f                    JNZ 0x00e6bd4a
00e6bd2b  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e6bd33  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e6bd3b  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e6bd43  31c0                    XOR EAX,EAX
00e6bd45  e9df070000              JMP 0x00e6c529
00e6bd4a  488d05cf050e00          LEA RAX,[0xf4c320]
00e6bd51  e82a665aff              CALL 0x00412380
00e6bd56  488d0d63e70c00          LEA RCX,[0xf3a4c0]
00e6bd5d  488908                  MOV qword ptr [RAX],RCX
00e6bd60  488d15a95cc800          LEA RDX,[0x1af1a10]
00e6bd67  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6bd6b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6bd6f  488d0d8a5dc800          LEA RCX,[0x1af1b00]
00e6bd76  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6bd7a  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6bd82  4889c1                  MOV RCX,RAX
00e6bd85  bf02000000              MOV EDI,0x2
00e6bd8a  4889fe                  MOV RSI,RDI
00e6bd8d  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6bd95  e80601ebff              CALL 0x00d1bea0
00e6bd9a  b890010000              MOV EAX,0x190
00e6bd9f  bbe9030000              MOV EBX,0x3e9
00e6bda4  488d0d38f42900          LEA RCX,[0x110b1e3]
00e6bdab  bf1a000000              MOV EDI,0x1a
00e6bdb0  4881c488040000          ADD RSP,0x488
00e6bdb7  5d                      POP RBP
00e6bdb8  c3                      RET
00e6bdb9  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e6bdc1  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e6bdc9  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e6bdd1  488b05d8653f01          MOV RAX,qword ptr [0x022623b0]
00e6bdd8  f20f1005485ac900        MOVSD XMM0,qword ptr [0x01b01828]
00e6bde0  488b1d495ac900          MOV RBX,qword ptr [0x01b01830]
00e6bde7  488b0d4a5ac900          MOV RCX,qword ptr [0x01b01838]
00e6bdee  488b3d4b5ac900          MOV RDI,qword ptr [0x01b01840]
00e6bdf5  488b354c5ac900          MOV RSI,qword ptr [0x01b01848]
00e6bdfc  4c8b054d5ac900          MOV R8,qword ptr [0x01b01850]
00e6be03  4c8b0d4e5ac900          MOV R9,qword ptr [0x01b01858]
00e6be0a  4c8b154f5ac900          MOV R10,qword ptr [0x01b01860]
00e6be11  e82adbe8ff              CALL 0x00cf9940
00e6be16  488d0503681d00          LEA RAX,[0x1042620]
00e6be1d  488d9c24e8020000        LEA RBX,[RSP + 0x2e8]
00e6be25  e8963c5aff              CALL 0x0040fac0
00e6be2a  4889c3                  MOV RBX,RAX
00e6be2d  488d05ec671d00          LEA RAX,[0x1042620]
00e6be34  e8275e6bff              CALL 0x00521c60
00e6be39  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e6be41  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6be49  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6be51  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6be59  e802fbeaff              CALL 0x00d1b960
00e6be5e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e6be66  488dbc2488020000        LEA RDI,[RSP + 0x288]
00e6be6e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6be72  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6be7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6be80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6be85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6be8a  e8fc8460ff              CALL 0x0047438b
00e6be8f  488b6d00                MOV RBP,qword ptr [RBP]
00e6be93  488d1526e60c00          LEA RDX,[0xf3a4c0]
00e6be9a  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e6bea2  4c8d1db75ac800          LEA R11,[0x1af1960]
00e6bea9  4c899c2490020000        MOV qword ptr [RSP + 0x290],R11
00e6beb1  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e6beb9  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e6bec1  31c0                    XOR EAX,EAX
00e6bec3  e838d95eff              CALL 0x00459800
00e6bec8  e8533e5aff              CALL 0x0040fd20
00e6becd  488d15ece50c00          LEA RDX,[0xf3a4c0]
00e6bed4  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e6bedc  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00e6bee4  48899424a8020000        MOV qword ptr [RSP + 0x2a8],RDX
00e6beec  4c8d1d8d5ac800          LEA R11,[0x1af1980]
00e6bef3  4c899c24b0020000        MOV qword ptr [RSP + 0x2b0],R11
00e6befb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6bf03  4d85db                  TEST R11,R11
00e6bf06  7406                    JZ 0x00e6bf0e
00e6bf08  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6bf0c  eb03                    JMP 0x00e6bf11
00e6bf0e  4c89d8                  MOV RAX,R11
00e6bf11  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e6bf19  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6bf21  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e6bf29  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00e6bf31  488d0d585ac800          LEA RCX,[0x1af1990]
00e6bf38  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e6bf40  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6bf48  e8533d5aff              CALL 0x0040fca0
00e6bf4d  488d0dece60c00          LEA RCX,[0xf3a640]
00e6bf54  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e6bf5c  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e6bf64  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6bf69  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6bf72  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e6bf7a  bb02000000              MOV EBX,0x2
00e6bf7f  31ff                    XOR EDI,EDI
00e6bf81  488db42488020000        LEA RSI,[RSP + 0x288]
00e6bf89  41b806000000            MOV R8D,0x6
00e6bf8f  4d89c1                  MOV R9,R8
00e6bf92  31c9                    XOR ECX,ECX
00e6bf94  e82799c6ff              CALL 0x00ad58c0
00e6bf99  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e6bfa1  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6bfa9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6bfae  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6bfb3  e8348760ff              CALL 0x004746ec
00e6bfb8  488b6d00                MOV RBP,qword ptr [RBP]
00e6bfbc  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00e6bfc4  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00e6bfcc  e84fcf5fff              CALL 0x00468f20
00e6bfd1  483df4010000            CMP RAX,0x1f4
00e6bfd7  7e13                    JLE 0x00e6bfec
00e6bfd9  b801000000              MOV EAX,0x1
00e6bfde  b91e000000              MOV ECX,0x1e
00e6bfe3  488d15314e2a00          LEA RDX,[0x1110e1b]
00e6bfea  eb36                    JMP 0x00e6c022
00e6bfec  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e6bff4  4881c100feffff          ADD RCX,-0x200
00e6bffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6c000  4881f9000e0000          CMP RCX,0xe00
00e6c007  7708                    JA 0x00e6c011
00e6c009  31c0                    XOR EAX,EAX
00e6c00b  31c9                    XOR ECX,ECX
00e6c00d  31d2                    XOR EDX,EDX
00e6c00f  eb11                    JMP 0x00e6c022
00e6c011  b801000000              MOV EAX,0x1
00e6c016  b91c000000              MOV ECX,0x1c
00e6c01b  488d1501202a00          LEA RDX,[0x110e023]
00e6c022  84c0                    TEST AL,AL
00e6c024  0f8584040000            JNZ 0x00e6c4ae
00e6c02a  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6c032  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6c03a  e8011eebff              CALL 0x00d1de40
00e6c03f  488dbc24f8030000        LEA RDI,[RSP + 0x3f8]
00e6c047  488d7fd0                LEA RDI,[RDI + -0x30]
00e6c04b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6c050  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6c055  e81f8360ff              CALL 0x00474379
00e6c05a  488b6d00                MOV RBP,qword ptr [RBP]
00e6c05e  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6c066  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e6c06e  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6c076  48898c2400040000        MOV qword ptr [RSP + 0x400],RCX
00e6c07e  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e6c086  488b11                  MOV RDX,qword ptr [RCX]
00e6c089  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e6c08d  4889942408040000        MOV qword ptr [RSP + 0x408],RDX
00e6c095  4889b42410040000        MOV qword ptr [RSP + 0x410],RSI
00e6c09d  48c784242804000001000000  MOV qword ptr [RSP + 0x428],0x1
00e6c0a9  48c784243804000000020000  MOV qword ptr [RSP + 0x438],0x200
00e6c0b5  48c784243004000000020000  MOV qword ptr [RSP + 0x430],0x200
00e6c0c1  4889842460040000        MOV qword ptr [RSP + 0x460],RAX
00e6c0c9  48899c2468040000        MOV qword ptr [RSP + 0x468],RBX
00e6c0d1  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e6c0d5  4883fa0b                CMP RDX,0xb
00e6c0d9  0f858a000000            JNZ 0x00e6c169
00e6c0df  4c8b01                  MOV R8,qword ptr [RCX]
00e6c0e2  49b933363043565f5330    MOV R9,0x30535f5643303633
00e6c0ec  4d3908                  CMP qword ptr [R8],R9
00e6c0ef  751d                    JNZ 0x00e6c10e
00e6c0f1  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6c0f8  750e                    JNZ 0x00e6c108
00e6c0fa  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6c0ff  90                      NOP
00e6c100  7470                    JZ 0x00e6c172
00e6c102  4883fa0b                CMP RDX,0xb
00e6c106  eb0a                    JMP 0x00e6c112
00e6c108  4883fa0b                CMP RDX,0xb
00e6c10c  eb04                    JMP 0x00e6c112
00e6c10e  4883fa0b                CMP RDX,0xb
00e6c112  7555                    JNZ 0x00e6c169
00e6c114  49b933363043565f4330    MOV R9,0x30435f5643303633
00e6c11e  6690                    NOP
00e6c120  4d3908                  CMP qword ptr [R8],R9
00e6c123  751d                    JNZ 0x00e6c142
00e6c125  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6c12c  750d                    JNZ 0x00e6c13b
00e6c12e  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6c133  743d                    JZ 0x00e6c172
00e6c135  4883fa0b                CMP RDX,0xb
00e6c139  eb0b                    JMP 0x00e6c146
00e6c13b  4883fa0b                CMP RDX,0xb
00e6c13f  90                      NOP
00e6c140  eb04                    JMP 0x00e6c146
00e6c142  4883fa0b                CMP RDX,0xb
00e6c146  7521                    JNZ 0x00e6c169
00e6c148  48ba33363043565f5730    MOV RDX,0x30575f5643303633
00e6c152  493910                  CMP qword ptr [R8],RDX
00e6c155  7512                    JNZ 0x00e6c169
00e6c157  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6c15e  6690                    NOP
00e6c160  7507                    JNZ 0x00e6c169
00e6c162  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6c167  7409                    JZ 0x00e6c172
00e6c169  440f11bc2460040000      MOVUPS xmmword ptr [RSP + 0x460],XMM15
00e6c172  488b942498040000        MOV RDX,qword ptr [RSP + 0x498]
00e6c17a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6c17e  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e6c182  498b5038                MOV RDX,qword ptr [R8 + 0x38]
00e6c186  4889e7                  MOV RDI,RSP
00e6c189  488db424f8030000        LEA RSI,[RSP + 0x3f8]
00e6c191  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6c19a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e6c1a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6c1a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6c1aa  e8138560ff              CALL 0x004746c2
00e6c1af  488b6d00                MOV RBP,qword ptr [RBP]
00e6c1b3  488b9c24a0040000        MOV RBX,qword ptr [RSP + 0x4a0]
00e6c1bb  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e6c1c3  ffd2                    CALL RDX
00e6c1c5  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e6c1cd  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e6c1d5  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e6c1dd  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e6c1e5  4885f6                  TEST RSI,RSI
00e6c1e8  0f85cb000000            JNZ 0x00e6c2b9
00e6c1ee  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e6c1f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6c1ff  90                      NOP
00e6c200  4881fa98750000          CMP RDX,0x7598
00e6c207  0f847a000000            JZ 0x00e6c287
00e6c20d  4881fa97750000          CMP RDX,0x7597
00e6c214  743f                    JZ 0x00e6c255
00e6c216  4889f8                  MOV RAX,RDI
00e6c219  e8823a5aff              CALL 0x0040fca0
00e6c21e  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e6c226  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6c22d  488d1d789a2900          LEA RBX,[0x1105cac]
00e6c234  488d3d05e40c00          LEA RDI,[0xf3a640]
00e6c23b  4889c6                  MOV RSI,RAX
00e6c23e  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e6c246  4889ca                  MOV RDX,RCX
00e6c249  b916000000              MOV ECX,0x16
00e6c24e  ffd2                    CALL RDX
00e6c250  e944020000              JMP 0x00e6c499
00e6c255  488b1d3c613f01          MOV RBX,qword ptr [0x02262398]
00e6c25c  488d055d301200          LEA RAX,[0xf8f2c0]
00e6c263  b9ee030000              MOV ECX,0x3ee
00e6c268  e8d3a25aff              CALL 0x00416540
00e6c26d  488b08                  MOV RCX,qword ptr [RAX]
00e6c270  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6c274  b891010000              MOV EAX,0x191
00e6c279  bbee030000              MOV EBX,0x3ee
00e6c27e  4881c488040000          ADD RSP,0x488
00e6c285  5d                      POP RBP
00e6c286  c3                      RET
00e6c287  488b1d0a613f01          MOV RBX,qword ptr [0x02262398]
00e6c28e  488d052b301200          LEA RAX,[0xf8f2c0]
00e6c295  b9ec030000              MOV ECX,0x3ec
00e6c29a  e8a1a25aff              CALL 0x00416540
00e6c29f  488b08                  MOV RCX,qword ptr [RAX]
00e6c2a2  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6c2a6  b891010000              MOV EAX,0x191
00e6c2ab  bbec030000              MOV EBX,0x3ec
00e6c2b0  4881c488040000          ADD RSP,0x488
00e6c2b7  5d                      POP RBP
00e6c2b8  c3                      RET
00e6c2b9  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e6c2c1  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e6c2c9  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e6c2d1  488b05d8603f01          MOV RAX,qword ptr [0x022623b0]
00e6c2d8  f20f10050856c900        MOVSD XMM0,qword ptr [0x01b018e8]
00e6c2e0  488b1d0956c900          MOV RBX,qword ptr [0x01b018f0]
00e6c2e7  488b0d0a56c900          MOV RCX,qword ptr [0x01b018f8]
00e6c2ee  488b3d0b56c900          MOV RDI,qword ptr [0x01b01900]
00e6c2f5  488b350c56c900          MOV RSI,qword ptr [0x01b01908]
00e6c2fc  4c8b050d56c900          MOV R8,qword ptr [0x01b01910]
00e6c303  4c8b0d0e56c900          MOV R9,qword ptr [0x01b01918]
00e6c30a  4c8b150f56c900          MOV R10,qword ptr [0x01b01920]
00e6c311  e82ad6e8ff              CALL 0x00cf9940
00e6c316  488d0543341a00          LEA RAX,[0x100f760]
00e6c31d  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e6c325  e896375aff              CALL 0x0040fac0
00e6c32a  4889c3                  MOV RBX,RAX
00e6c32d  488d052c341a00          LEA RAX,[0x100f760]
00e6c334  e827596bff              CALL 0x00521c60
00e6c339  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e6c341  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e6c349  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6c351  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6c359  e802f6eaff              CALL 0x00d1b960
00e6c35e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e6c366  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e6c36e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6c372  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6c37b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6c380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6c385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6c38a  e8fc7f60ff              CALL 0x0047438b
00e6c38f  488b6d00                MOV RBP,qword ptr [RBP]
00e6c393  488d1526e10c00          LEA RDX,[0xf3a4c0]
00e6c39a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e6c3a2  4c8d1d6757c800          LEA R11,[0x1af1b10]
00e6c3a9  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e6c3b1  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e6c3b9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6c3c1  31c0                    XOR EAX,EAX
00e6c3c3  e838d45eff              CALL 0x00459800
00e6c3c8  e853395aff              CALL 0x0040fd20
00e6c3cd  488d15ece00c00          LEA RDX,[0xf3a4c0]
00e6c3d4  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e6c3dc  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e6c3e4  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e6c3ec  4c8d1d8d55c800          LEA R11,[0x1af1980]
00e6c3f3  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e6c3fb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6c403  4d85db                  TEST R11,R11
00e6c406  7406                    JZ 0x00e6c40e
00e6c408  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6c40c  eb03                    JMP 0x00e6c411
00e6c40e  4c89de                  MOV RSI,R11
00e6c411  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e6c419  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6c421  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e6c429  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e6c431  488d0d5855c800          LEA RCX,[0x1af1990]
00e6c438  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e6c440  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6c448  e853385aff              CALL 0x0040fca0
00e6c44d  488d0dece10c00          LEA RCX,[0xf3a640]
00e6c454  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e6c45c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e6c464  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6c469  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6c472  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e6c47a  bb02000000              MOV EBX,0x2
00e6c47f  31c9                    XOR ECX,ECX
00e6c481  31ff                    XOR EDI,EDI
00e6c483  488db42428020000        LEA RSI,[RSP + 0x228]
00e6c48b  41b806000000            MOV R8D,0x6
00e6c491  4d89c1                  MOV R9,R8
00e6c494  e82794c6ff              CALL 0x00ad58c0
00e6c499  b8c8000000              MOV EAX,0xc8
00e6c49e  31db                    XOR EBX,EBX
00e6c4a0  31c9                    XOR ECX,ECX
00e6c4a2  4889df                  MOV RDI,RBX
00e6c4a5  4881c488040000          ADD RSP,0x488
00e6c4ac  5d                      POP RBP
00e6c4ad  c3                      RET
00e6c4ae  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e6c4b6  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e6c4be  488d057b030e00          LEA RAX,[0xf4c840]
00e6c4c5  e8b65e5aff              CALL 0x00412380
00e6c4ca  488d0defdf0c00          LEA RCX,[0xf3a4c0]
00e6c4d1  488908                  MOV qword ptr [RAX],RCX
00e6c4d4  488d0dd555c800          LEA RCX,[0x1af1ab0]
00e6c4db  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6c4df  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6c4e7  4889c1                  MOV RCX,RAX
00e6c4ea  bf01000000              MOV EDI,0x1
00e6c4ef  4889fe                  MOV RSI,RDI
00e6c4f2  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6c4fa  e8a1f9eaff              CALL 0x00d1bea0
00e6c4ff  b890010000              MOV EAX,0x190
00e6c504  bbe9030000              MOV EBX,0x3e9
00e6c509  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e6c511  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e6c519  4881c488040000          ADD RSP,0x488
00e6c520  5d                      POP RBP
00e6c521  c3                      RET
00e6c522  4883c220                ADD RDX,0x20
00e6c526  48ffc0                  INC RAX
00e6c529  4c39c0                  CMP RAX,R8
00e6c52c  7d66                    JGE 0x00e6c594
00e6c52e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e6c532  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e6c536  75ea                    JNZ 0x00e6c522
00e6c538  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e6c540  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e6c548  488b1a                  MOV RBX,qword ptr [RDX]
00e6c54b  488b06                  MOV RAX,qword ptr [RSI]
00e6c54e  e82db259ff              CALL 0x00407780
00e6c553  84c0                    TEST AL,AL
00e6c555  7522                    JNZ 0x00e6c579
00e6c557  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e6c55f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e6c567  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6c56f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e6c577  eba9                    JMP 0x00e6c522
00e6c579  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e6c581  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e6c589  4839d1                  CMP RCX,RDX
00e6c58c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6c594  0f8cfff9ffff            JL 0x00e6bf99
00e6c59a  488d057ffd0d00          LEA RAX,[0xf4c320]
00e6c5a1  e8da5d5aff              CALL 0x00412380
00e6c5a6  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e6c5ae  488d0d0bdf0c00          LEA RCX,[0xf3a4c0]
00e6c5b5  488908                  MOV qword ptr [RAX],RCX
00e6c5b8  488d157154c800          LEA RDX,[0x1af1a30]
00e6c5bf  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6c5c3  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e6c5cb  488b1a                  MOV RBX,qword ptr [RDX]
00e6c5ce  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6c5d2  4889d8                  MOV RAX,RBX
00e6c5d5  4889d3                  MOV RBX,RDX
00e6c5d8  e843375aff              CALL 0x0040fd20
00e6c5dd  488d0ddcde0c00          LEA RCX,[0xf3a4c0]
00e6c5e4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e6c5ec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6c5f0  833de9cf420100          CMP dword ptr [0x022995e0],0x0
00e6c5f7  7410                    JZ 0x00e6c609
00e6c5f9  e8c27660ff              CALL 0x00473cc0
00e6c5fe  498903                  MOV qword ptr [R11],RAX
00e6c601  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6c605  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6c609  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6c60d  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e6c615  488b9c24a8040000        MOV RBX,qword ptr [RSP + 0x4a8]
00e6c61d  4889d1                  MOV RCX,RDX
00e6c620  bf02000000              MOV EDI,0x2
00e6c625  4889fe                  MOV RSI,RDI
00e6c628  e873f8eaff              CALL 0x00d1bea0
00e6c62d  b890010000              MOV EAX,0x190
00e6c632  bbe9030000              MOV EBX,0x3e9
00e6c637  488d0d87732a00          LEA RCX,[0x11139c5]
00e6c63e  bf20000000              MOV EDI,0x20
00e6c643  4881c488040000          ADD RSP,0x488
00e6c64a  5d                      POP RBP
00e6c64b  c3                      RET
00e6c64c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6c651  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6c656  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6c65b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6c660  e87b5760ff              CALL 0x00471de0
00e6c665  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6c66a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6c66f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e6c674  e927f1ffff              JMP 0x00e6b7a0
