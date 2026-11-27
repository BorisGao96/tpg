// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSimpleDraw
// function_id: FUNC-0xe79700
// entry: 0xe79700  body_end(excl): 0xe7a4f8
// instructions: 626

00e79700  4c8da42450fcffff        LEA R12,[RSP + -0x3b0]
00e79708  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7970c  0f86ba0d0000            JBE 0x00e7a4cc
00e79712  55                      PUSH RBP
00e79713  4889e5                  MOV RBP,RSP
00e79716  4881ec28040000          SUB RSP,0x428
00e7971d  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e79725  48899c2440040000        MOV qword ptr [RSP + 0x440],RBX
00e7972d  48898c2448040000        MOV qword ptr [RSP + 0x448],RCX
00e79735  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e7973c  4889c8                  MOV RAX,RCX
00e7973f  90                      NOP
00e79740  ffd2                    CALL RDX
00e79742  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e79747  7508                    JNZ 0x00e79751
00e79749  31c9                    XOR ECX,ECX
00e7974b  31db                    XOR EBX,EBX
00e7974d  31c0                    XOR EAX,EAX
00e7974f  eb42                    JMP 0x00e79793
00e79751  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e79759  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e79760  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e79768  ffd2                    CALL RDX
00e7976a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7976e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e79772  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e7977a  488d051fc31200          LEA RAX,[0xfa5aa0]
00e79781  e8fa6659ff              CALL 0x0040fe80
00e79786  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e7978e  e88d8360ff              CALL 0x00481b20
00e79793  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e7979b  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e797a3  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e797ab  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00e797b3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e797ba  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e797c2  ffd6                    CALL RSI
00e797c4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e797cc  488d050d101900          LEA RAX,[0x100a7e0]
00e797d3  e8a88b59ff              CALL 0x00412380
00e797d8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e797e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e797e4  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e797ec  48895010                MOV qword ptr [RAX + 0x10],RDX
00e797f0  833de9fd410100          CMP dword ptr [0x022995e0],0x0
00e797f7  750a                    JNZ 0x00e79803
00e797f9  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e79801  eb10                    JMP 0x00e79813
00e79803  e898a45fff              CALL 0x00473ca0
00e79808  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e79810  498933                  MOV qword ptr [R11],RSI
00e79813  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7981b  488930                  MOV qword ptr [RAX],RSI
00e7981e  488d1d7bd2c700          LEA RBX,[0x1af6aa0]
00e79825  4889c1                  MOV RCX,RAX
00e79828  488d0571c71200          LEA RAX,[0xfa5fa0]
00e7982f  e84c6759ff              CALL 0x0040ff80
00e79834  4885c0                  TEST RAX,RAX
00e79837  7445                    JZ 0x00e7987e
00e79839  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e79842  488d0d57d2c700          LEA RCX,[0x1af6aa0]
00e79849  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e79851  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e79859  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e79861  488d0578061900          LEA RAX,[0x1009ee0]
00e79868  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e79870  e84b6259ff              CALL 0x0040fac0
00e79875  488d0d1c1bc800          LEA RCX,[0x1afb398]
00e7987c  eb43                    JMP 0x00e798c1
00e7987e  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e79887  488d0d12d2c700          LEA RCX,[0x1af6aa0]
00e7988e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e79896  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e7989e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e798a6  488d05d3311800          LEA RAX,[0xffca80]
00e798ad  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e798b5  e8066259ff              CALL 0x0040fac0
00e798ba  488d0dff1ac800          LEA RCX,[0x1afb3c0]
00e798c1  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e798c9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e798cd  833d0cfd410100          CMP dword ptr [0x022995e0],0x0
00e798d4  7410                    JZ 0x00e798e6
00e798d6  e8e5a35fff              CALL 0x00473cc0
00e798db  498903                  MOV qword ptr [R11],RAX
00e798de  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e798e2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e798e6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e798ea  488d054f712100          LEA RAX,[0x1090a40]
00e798f1  e88a8a59ff              CALL 0x00412380
00e798f6  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e798fe  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e79906  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7990d  488d1dccc50900          LEA RBX,[0xf15ee0]
00e79914  4889c6                  MOV RSI,RAX
00e79917  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7991f  4889f1                  MOV RCX,RSI
00e79922  ffd2                    CALL RDX
00e79924  4885c0                  TEST RAX,RAX
00e79927  0f841e010000            JZ 0x00e79a4b
00e7992d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e79931  4889d8                  MOV RAX,RBX
00e79934  ffd1                    CALL RCX
00e79936  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e7993e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e79946  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e7994e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e79955  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7995d  ffd2                    CALL RDX
00e7995f  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e79967  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e7996f  488d05aa290d00          LEA RAX,[0xf4c320]
00e79976  e8058a59ff              CALL 0x00412380
00e7997b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e79983  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e7998b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e79993  e8886359ff              CALL 0x0040fd20
00e79998  488d0d210b0c00          LEA RCX,[0xf3a4c0]
00e7999f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e799a7  48890a                  MOV qword ptr [RDX],RCX
00e799aa  833d2ffc410100          CMP dword ptr [0x022995e0],0x0
00e799b1  7410                    JZ 0x00e799c3
00e799b3  e808a35fff              CALL 0x00473cc0
00e799b8  498903                  MOV qword ptr [R11],RAX
00e799bb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e799bf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e799c3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e799c7  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e799cf  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e799d7  e8446359ff              CALL 0x0040fd20
00e799dc  488d0ddd0a0c00          LEA RCX,[0xf3a4c0]
00e799e3  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e799eb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e799ef  833deafb410100          CMP dword ptr [0x022995e0],0x0
00e799f6  7410                    JZ 0x00e79a08
00e799f8  e8c3a25fff              CALL 0x00473cc0
00e799fd  498903                  MOV qword ptr [R11],RAX
00e79a00  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e79a04  4d894308                MOV qword ptr [R11 + 0x8],R8
00e79a08  48894218                MOV qword ptr [RDX + 0x18],RAX
00e79a0c  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e79a14  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e79a1c  4889d1                  MOV RCX,RDX
00e79a1f  bf02000000              MOV EDI,0x2
00e79a24  4889fe                  MOV RSI,RDI
00e79a27  e87424eaff              CALL 0x00d1bea0
00e79a2c  b890010000              MOV EAX,0x190
00e79a31  bbe9030000              MOV EBX,0x3e9
00e79a36  488d0d9fff2900          LEA RCX,[0x11199dc]
00e79a3d  bf24000000              MOV EDI,0x24
00e79a42  4881c428040000          ADD RSP,0x428
00e79a49  5d                      POP RBP
00e79a4a  c3                      RET
00e79a4b  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e79a53  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e79a5a  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e79a62  ffd2                    CALL RDX
00e79a64  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e79a6c  488d056d0d1900          LEA RAX,[0x100a7e0]
00e79a73  e8088959ff              CALL 0x00412380
00e79a78  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e79a80  48894808                MOV qword ptr [RAX + 0x8],RCX
00e79a84  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e79a8c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e79a90  833d49fb410100          CMP dword ptr [0x022995e0],0x0
00e79a97  750a                    JNZ 0x00e79aa3
00e79a99  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e79aa1  eb10                    JMP 0x00e79ab3
00e79aa3  e8f8a15fff              CALL 0x00473ca0
00e79aa8  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e79ab0  498913                  MOV qword ptr [R11],RDX
00e79ab3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e79abb  488910                  MOV qword ptr [RAX],RDX
00e79abe  488d1ddbcfc700          LEA RBX,[0x1af6aa0]
00e79ac5  4889c1                  MOV RCX,RAX
00e79ac8  488d05d1c41200          LEA RAX,[0xfa5fa0]
00e79acf  e8ac6459ff              CALL 0x0040ff80
00e79ad4  4885c0                  TEST RAX,RAX
00e79ad7  743c                    JZ 0x00e79b15
00e79ad9  488d0dc0cfc700          LEA RCX,[0x1af6aa0]
00e79ae0  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e79ae8  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e79af0  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e79af8  488d05e1031900          LEA RAX,[0x1009ee0]
00e79aff  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e79b07  e8b45f59ff              CALL 0x0040fac0
00e79b0c  488d0d8518c800          LEA RCX,[0x1afb398]
00e79b13  eb3a                    JMP 0x00e79b4f
00e79b15  488d0d84cfc700          LEA RCX,[0x1af6aa0]
00e79b1c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e79b24  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e79b2c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e79b34  488d05452f1800          LEA RAX,[0xffca80]
00e79b3b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e79b43  e8785f59ff              CALL 0x0040fac0
00e79b48  488d0d7118c800          LEA RCX,[0x1afb3c0]
00e79b4f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e79b57  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e79b5b  833d7efa410100          CMP dword ptr [0x022995e0],0x0
00e79b62  7410                    JZ 0x00e79b74
00e79b64  e857a15fff              CALL 0x00473cc0
00e79b69  498903                  MOV qword ptr [R11],RAX
00e79b6c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e79b70  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e79b74  48894248                MOV qword ptr [RDX + 0x48],RAX
00e79b78  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e79b80  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e79b88  e8930feaff              CALL 0x00d1ab20
00e79b8d  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e79b95  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e79b9d  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e79ba6  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e79bae  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e79bb7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e79bc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79bc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79bca  e8b3a75fff              CALL 0x00474382
00e79bcf  488b6d00                MOV RBP,qword ptr [RBP]
00e79bd3  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e79bdb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e79bdf  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e79be3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e79be7  4889c7                  MOV RDI,RAX
00e79bea  4889f0                  MOV RAX,RSI
00e79bed  4889de                  MOV RSI,RBX
00e79bf0  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e79bf8  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e79c00  ffd2                    CALL RDX
00e79c02  488b1424                MOV RDX,qword ptr [RSP]
00e79c06  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e79c0e  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e79c16  488d742408              LEA RSI,[RSP + 0x8]
00e79c1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e79c20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79c25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79c2a  e8a1aa5fff              CALL 0x004746d0
00e79c2f  488b6d00                MOV RBP,qword ptr [RBP]
00e79c33  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e79c3b  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e79c43  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e79c4b  488db42418030000        LEA RSI,[RSP + 0x318]
00e79c53  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e79c5c  0f1f4000                NOP dword ptr [RAX]
00e79c60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79c65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79c6a  e861aa5fff              CALL 0x004746d0
00e79c6f  488b6d00                MOV RBP,qword ptr [RBP]
00e79c73  4885c0                  TEST RAX,RAX
00e79c76  0f859d000000            JNZ 0x00e79d19
00e79c7c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e79c84  48837e3800              CMP qword ptr [RSI + 0x38],0x0
00e79c89  751f                    JNZ 0x00e79caa
00e79c8b  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e79c93  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e79c9b  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e79ca3  31c0                    XOR EAX,EAX
00e79ca5  e9ff060000              JMP 0x00e7a3a9
00e79caa  488d056f260d00          LEA RAX,[0xf4c320]
00e79cb1  e8ca8659ff              CALL 0x00412380
00e79cb6  488d0d03080c00          LEA RCX,[0xf3a4c0]
00e79cbd  488908                  MOV qword ptr [RAX],RCX
00e79cc0  488d15497dc700          LEA RDX,[0x1af1a10]
00e79cc7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e79ccb  48894810                MOV qword ptr [RAX + 0x10],RCX
00e79ccf  488d0d2a7ec700          LEA RCX,[0x1af1b00]
00e79cd6  48894818                MOV qword ptr [RAX + 0x18],RCX
00e79cda  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e79ce2  4889c1                  MOV RCX,RAX
00e79ce5  bf02000000              MOV EDI,0x2
00e79cea  4889fe                  MOV RSI,RDI
00e79ced  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e79cf5  e8a621eaff              CALL 0x00d1bea0
00e79cfa  b890010000              MOV EAX,0x190
00e79cff  bbe9030000              MOV EBX,0x3e9
00e79d04  488d0dd8142900          LEA RCX,[0x110b1e3]
00e79d0b  bf1a000000              MOV EDI,0x1a
00e79d10  4881c428040000          ADD RSP,0x428
00e79d17  5d                      POP RBP
00e79d18  c3                      RET
00e79d19  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e79d21  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e79d29  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e79d31  488b0578863e01          MOV RAX,qword ptr [0x022623b0]
00e79d38  f20f1005e87ac800        MOVSD XMM0,qword ptr [0x01b01828]
00e79d40  488b1de97ac800          MOV RBX,qword ptr [0x01b01830]
00e79d47  488b0dea7ac800          MOV RCX,qword ptr [0x01b01838]
00e79d4e  488b3deb7ac800          MOV RDI,qword ptr [0x01b01840]
00e79d55  488b35ec7ac800          MOV RSI,qword ptr [0x01b01848]
00e79d5c  4c8b05ed7ac800          MOV R8,qword ptr [0x01b01850]
00e79d63  4c8b0dee7ac800          MOV R9,qword ptr [0x01b01858]
00e79d6a  4c8b15ef7ac800          MOV R10,qword ptr [0x01b01860]
00e79d71  e8cafbe7ff              CALL 0x00cf9940
00e79d76  488d05a3881c00          LEA RAX,[0x1042620]
00e79d7d  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e79d85  e8365d59ff              CALL 0x0040fac0
00e79d8a  4889c3                  MOV RBX,RAX
00e79d8d  488d058c881c00          LEA RAX,[0x1042620]
00e79d94  e8c77e6aff              CALL 0x00521c60
00e79d99  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e79da1  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e79da9  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e79db1  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e79db9  e8a21beaff              CALL 0x00d1b960
00e79dbe  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e79dc6  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e79dce  488d7fe0                LEA RDI,[RDI + -0x20]
00e79dd2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e79ddb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e79de0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79de5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79dea  e89ca55fff              CALL 0x0047438b
00e79def  488b6d00                MOV RBP,qword ptr [RBP]
00e79df3  488d15c6060c00          LEA RDX,[0xf3a4c0]
00e79dfa  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e79e02  4c8d1d577bc700          LEA R11,[0x1af1960]
00e79e09  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e79e11  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e79e19  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e79e21  31c0                    XOR EAX,EAX
00e79e23  e8d8f95dff              CALL 0x00459800
00e79e28  e8f35e59ff              CALL 0x0040fd20
00e79e2d  488d158c060c00          LEA RDX,[0xf3a4c0]
00e79e34  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e79e3c  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e79e44  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e79e4c  4c8d1d2d7bc700          LEA R11,[0x1af1980]
00e79e53  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00e79e5b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e79e63  4d85db                  TEST R11,R11
00e79e66  7406                    JZ 0x00e79e6e
00e79e68  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e79e6c  eb03                    JMP 0x00e79e71
00e79e6e  4c89d8                  MOV RAX,R11
00e79e71  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e79e79  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e79e81  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e79e89  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e79e91  488d0df87ac700          LEA RCX,[0x1af1990]
00e79e98  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e79ea0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e79ea8  e8f35d59ff              CALL 0x0040fca0
00e79ead  488d0d8c070c00          LEA RCX,[0xf3a640]
00e79eb4  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e79ebc  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e79ec4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e79ec9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e79ed2  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e79eda  bb02000000              MOV EBX,0x2
00e79edf  31ff                    XOR EDI,EDI
00e79ee1  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e79ee9  41b806000000            MOV R8D,0x6
00e79eef  4d89c1                  MOV R9,R8
00e79ef2  31c9                    XOR ECX,ECX
00e79ef4  e8c7b9c5ff              CALL 0x00ad58c0
00e79ef9  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e79f01  488b06                  MOV RAX,qword ptr [RSI]
00e79f04  48890424                MOV qword ptr [RSP],RAX
00e79f08  488d4608                LEA RAX,[RSI + 0x8]
00e79f0c  488d7c2408              LEA RDI,[RSP + 0x8]
00e79f11  4889c6                  MOV RSI,RAX
00e79f14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e79f1d  0f1f00                  NOP dword ptr [RAX]
00e79f20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79f25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79f2a  e8a1a75fff              CALL 0x004746d0
00e79f2f  488b6d00                MOV RBP,qword ptr [RBP]
00e79f33  e8a81b0000              CALL 0x00e7bae0
00e79f38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e79f40  84c0                    TEST AL,AL
00e79f42  0f85e6030000            JNZ 0x00e7a32e
00e79f48  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e79f50  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e79f58  e8e33eeaff              CALL 0x00d1de40
00e79f5d  488dbc2498030000        LEA RDI,[RSP + 0x398]
00e79f65  488d7fd0                LEA RDI,[RDI + -0x30]
00e79f69  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79f6e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79f73  e801a45fff              CALL 0x00474379
00e79f78  488b6d00                MOV RBP,qword ptr [RBP]
00e79f7c  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e79f84  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e79f8c  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e79f94  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e79f9c  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e79fa4  488b11                  MOV RDX,qword ptr [RCX]
00e79fa7  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e79fab  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e79fb3  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00e79fbb  48c78424c803000001000000  MOV qword ptr [RSP + 0x3c8],0x1
00e79fc7  48c78424d803000000020000  MOV qword ptr [RSP + 0x3d8],0x200
00e79fd3  48c78424d003000000020000  MOV qword ptr [RSP + 0x3d0],0x200
00e79fdf  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e79fe7  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e79fef  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e79ff7  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e79ffb  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e79fff  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7a003  4889e7                  MOV RDI,RSP
00e7a006  488db42498030000        LEA RSI,[RSP + 0x398]
00e7a00e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7a017  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7a020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7a025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7a02a  e893a65fff              CALL 0x004746c2
00e7a02f  488b6d00                MOV RBP,qword ptr [RBP]
00e7a033  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e7a03b  4889ca                  MOV RDX,RCX
00e7a03e  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e7a046  ffd2                    CALL RDX
00e7a048  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e7a050  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e7a058  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e7a060  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e7a068  4885f6                  TEST RSI,RSI
00e7a06b  0f85c4000000            JNZ 0x00e7a135
00e7a071  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e7a079  0f1f8000000000          NOP dword ptr [RAX]
00e7a080  4881fa98750000          CMP RDX,0x7598
00e7a087  747a                    JZ 0x00e7a103
00e7a089  4881fa97750000          CMP RDX,0x7597
00e7a090  743f                    JZ 0x00e7a0d1
00e7a092  4889f8                  MOV RAX,RDI
00e7a095  e8065c59ff              CALL 0x0040fca0
00e7a09a  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e7a0a2  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e7a0a9  488d1dfcbb2800          LEA RBX,[0x1105cac]
00e7a0b0  488d3d89050c00          LEA RDI,[0xf3a640]
00e7a0b7  4889c6                  MOV RSI,RAX
00e7a0ba  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7a0c2  4889ca                  MOV RDX,RCX
00e7a0c5  b916000000              MOV ECX,0x16
00e7a0ca  ffd2                    CALL RDX
00e7a0cc  e948020000              JMP 0x00e7a319
00e7a0d1  488b1dc0823e01          MOV RBX,qword ptr [0x02262398]
00e7a0d8  488d05e1511100          LEA RAX,[0xf8f2c0]
00e7a0df  b9ee030000              MOV ECX,0x3ee
00e7a0e4  e857c459ff              CALL 0x00416540
00e7a0e9  488b08                  MOV RCX,qword ptr [RAX]
00e7a0ec  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7a0f0  b891010000              MOV EAX,0x191
00e7a0f5  bbee030000              MOV EBX,0x3ee
00e7a0fa  4881c428040000          ADD RSP,0x428
00e7a101  5d                      POP RBP
00e7a102  c3                      RET
00e7a103  488b1d8e823e01          MOV RBX,qword ptr [0x02262398]
00e7a10a  488d05af511100          LEA RAX,[0xf8f2c0]
00e7a111  b9ec030000              MOV ECX,0x3ec
00e7a116  e825c459ff              CALL 0x00416540
00e7a11b  488b08                  MOV RCX,qword ptr [RAX]
00e7a11e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7a122  b891010000              MOV EAX,0x191
00e7a127  bbec030000              MOV EBX,0x3ec
00e7a12c  4881c428040000          ADD RSP,0x428
00e7a133  5d                      POP RBP
00e7a134  c3                      RET
00e7a135  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e7a13d  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e7a145  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e7a14d  488b055c823e01          MOV RAX,qword ptr [0x022623b0]
00e7a154  f20f10058c77c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e7a15c  488b1d8d77c800          MOV RBX,qword ptr [0x01b018f0]
00e7a163  488b0d8e77c800          MOV RCX,qword ptr [0x01b018f8]
00e7a16a  488b3d8f77c800          MOV RDI,qword ptr [0x01b01900]
00e7a171  488b359077c800          MOV RSI,qword ptr [0x01b01908]
00e7a178  4c8b059177c800          MOV R8,qword ptr [0x01b01910]
00e7a17f  4c8b0d9277c800          MOV R9,qword ptr [0x01b01918]
00e7a186  4c8b159377c800          MOV R10,qword ptr [0x01b01920]
00e7a18d  e8aef7e7ff              CALL 0x00cf9940
00e7a192  488d05c7551900          LEA RAX,[0x100f760]
00e7a199  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e7a1a1  e81a5959ff              CALL 0x0040fac0
00e7a1a6  4889c3                  MOV RBX,RAX
00e7a1a9  488d05b0551900          LEA RAX,[0x100f760]
00e7a1b0  e8ab7a6aff              CALL 0x00521c60
00e7a1b5  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e7a1bd  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e7a1c5  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e7a1cd  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7a1d5  e88617eaff              CALL 0x00d1b960
00e7a1da  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7a1e2  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e7a1ea  488d7fe0                LEA RDI,[RDI + -0x20]
00e7a1ee  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7a1f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7a200  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7a205  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7a20a  e87ca15fff              CALL 0x0047438b
00e7a20f  488b6d00                MOV RBP,qword ptr [RBP]
00e7a213  488d15a6020c00          LEA RDX,[0xf3a4c0]
00e7a21a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e7a222  4c8d1de778c700          LEA R11,[0x1af1b10]
00e7a229  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e7a231  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e7a239  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7a241  31c0                    XOR EAX,EAX
00e7a243  e8b8f55dff              CALL 0x00459800
00e7a248  e8d35a59ff              CALL 0x0040fd20
00e7a24d  488d156c020c00          LEA RDX,[0xf3a4c0]
00e7a254  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e7a25c  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e7a264  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e7a26c  4c8d1d0d77c700          LEA R11,[0x1af1980]
00e7a273  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e7a27b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e7a283  4d85db                  TEST R11,R11
00e7a286  7406                    JZ 0x00e7a28e
00e7a288  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e7a28c  eb03                    JMP 0x00e7a291
00e7a28e  4c89de                  MOV RSI,R11
00e7a291  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e7a299  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e7a2a1  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e7a2a9  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e7a2b1  488d0dd876c700          LEA RCX,[0x1af1990]
00e7a2b8  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e7a2c0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e7a2c8  e8d35959ff              CALL 0x0040fca0
00e7a2cd  488d0d6c030c00          LEA RCX,[0xf3a640]
00e7a2d4  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e7a2dc  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e7a2e4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e7a2e9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e7a2f2  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e7a2fa  bb02000000              MOV EBX,0x2
00e7a2ff  31c9                    XOR ECX,ECX
00e7a301  31ff                    XOR EDI,EDI
00e7a303  488db42428020000        LEA RSI,[RSP + 0x228]
00e7a30b  41b806000000            MOV R8D,0x6
00e7a311  4d89c1                  MOV R9,R8
00e7a314  e8a7b5c5ff              CALL 0x00ad58c0
00e7a319  b8c8000000              MOV EAX,0xc8
00e7a31e  31db                    XOR EBX,EBX
00e7a320  31c9                    XOR ECX,ECX
00e7a322  4889df                  MOV RDI,RBX
00e7a325  4881c428040000          ADD RSP,0x428
00e7a32c  5d                      POP RBP
00e7a32d  c3                      RET
00e7a32e  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e7a336  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e7a33e  488d05fb240d00          LEA RAX,[0xf4c840]
00e7a345  e8368059ff              CALL 0x00412380
00e7a34a  488d0d6f010c00          LEA RCX,[0xf3a4c0]
00e7a351  488908                  MOV qword ptr [RAX],RCX
00e7a354  488d0d5577c700          LEA RCX,[0x1af1ab0]
00e7a35b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7a35f  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7a367  4889c1                  MOV RCX,RAX
00e7a36a  bf01000000              MOV EDI,0x1
00e7a36f  4889fe                  MOV RSI,RDI
00e7a372  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e7a37a  e8211beaff              CALL 0x00d1bea0
00e7a37f  b890010000              MOV EAX,0x190
00e7a384  bbe9030000              MOV EBX,0x3e9
00e7a389  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e7a391  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e7a399  4881c428040000          ADD RSP,0x428
00e7a3a0  5d                      POP RBP
00e7a3a1  c3                      RET
00e7a3a2  4883c220                ADD RDX,0x20
00e7a3a6  48ffc0                  INC RAX
00e7a3a9  4c39c0                  CMP RAX,R8
00e7a3ac  7d66                    JGE 0x00e7a414
00e7a3ae  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e7a3b2  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e7a3b6  75ea                    JNZ 0x00e7a3a2
00e7a3b8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e7a3c0  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e7a3c8  488b1a                  MOV RBX,qword ptr [RDX]
00e7a3cb  488b06                  MOV RAX,qword ptr [RSI]
00e7a3ce  e8add358ff              CALL 0x00407780
00e7a3d3  84c0                    TEST AL,AL
00e7a3d5  7522                    JNZ 0x00e7a3f9
00e7a3d7  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e7a3df  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e7a3e7  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e7a3ef  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e7a3f7  eba9                    JMP 0x00e7a3a2
00e7a3f9  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7a401  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e7a409  4839d1                  CMP RCX,RDX
00e7a40c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e7a414  0f8cdffaffff            JL 0x00e79ef9
00e7a41a  488d05ff1e0d00          LEA RAX,[0xf4c320]
00e7a421  e85a7f59ff              CALL 0x00412380
00e7a426  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e7a42e  488d0d8b000c00          LEA RCX,[0xf3a4c0]
00e7a435  488908                  MOV qword ptr [RAX],RCX
00e7a438  488d15f175c700          LEA RDX,[0x1af1a30]
00e7a43f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7a443  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e7a44b  488b1a                  MOV RBX,qword ptr [RDX]
00e7a44e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7a452  4889d8                  MOV RAX,RBX
00e7a455  4889d3                  MOV RBX,RDX
00e7a458  e8c35859ff              CALL 0x0040fd20
00e7a45d  488d0d5c000c00          LEA RCX,[0xf3a4c0]
00e7a464  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e7a46c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7a470  833d69f1410100          CMP dword ptr [0x022995e0],0x0
00e7a477  7410                    JZ 0x00e7a489
00e7a479  e842985fff              CALL 0x00473cc0
00e7a47e  498903                  MOV qword ptr [R11],RAX
00e7a481  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7a485  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7a489  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7a48d  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e7a495  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7a49d  4889d1                  MOV RCX,RDX
00e7a4a0  bf02000000              MOV EDI,0x2
00e7a4a5  4889fe                  MOV RSI,RDI
00e7a4a8  e8f319eaff              CALL 0x00d1bea0
00e7a4ad  b890010000              MOV EAX,0x190
00e7a4b2  bbe9030000              MOV EBX,0x3e9
00e7a4b7  488d0d07952900          LEA RCX,[0x11139c5]
00e7a4be  bf20000000              MOV EDI,0x20
00e7a4c3  4881c428040000          ADD RSP,0x428
00e7a4ca  5d                      POP RBP
00e7a4cb  c3                      RET
00e7a4cc  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7a4d1  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7a4d6  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7a4db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7a4e0  e8fb785fff              CALL 0x00471de0
00e7a4e5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7a4ea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7a4ef  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e7a4f4  e907f2ffff              JMP 0x00e79700
