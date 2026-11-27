// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesExtractImageFeature
// function_id: FUNC-0xe72c40
// entry: 0xe72c40  body_end(excl): 0xe73585
// instructions: 427

00e72c40  4c8da42498fdffff        LEA R12,[RSP + -0x268]
00e72c48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e72c4c  0f860c090000            JBE 0x00e7355e
00e72c52  55                      PUSH RBP
00e72c53  4889e5                  MOV RBP,RSP
00e72c56  4881ece0020000          SUB RSP,0x2e0
00e72c5d  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e72c65  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00e72c6d  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e72c75  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e72c7c  4889c8                  MOV RAX,RCX
00e72c7f  90                      NOP
00e72c80  ffd2                    CALL RDX
00e72c82  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e72c87  7508                    JNZ 0x00e72c91
00e72c89  31c9                    XOR ECX,ECX
00e72c8b  31db                    XOR EBX,EBX
00e72c8d  31c0                    XOR EAX,EAX
00e72c8f  eb42                    JMP 0x00e72cd3
00e72c91  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e72c99  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e72ca0  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e72ca8  ffd2                    CALL RDX
00e72caa  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e72cae  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e72cb2  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e72cba  488d05df2d1300          LEA RAX,[0xfa5aa0]
00e72cc1  e8bad159ff              CALL 0x0040fe80
00e72cc6  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e72cce  e84dee60ff              CALL 0x00481b20
00e72cd3  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e72cdb  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e72ce3  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e72ceb  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e72cf3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e72cfa  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e72d02  ffd6                    CALL RSI
00e72d04  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e72d0c  488d05cd7a1900          LEA RAX,[0x100a7e0]
00e72d13  e868f659ff              CALL 0x00412380
00e72d18  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e72d20  48894808                MOV qword ptr [RAX + 0x8],RCX
00e72d24  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e72d2c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e72d30  833da968420100          CMP dword ptr [0x022995e0],0x0
00e72d37  750a                    JNZ 0x00e72d43
00e72d39  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e72d41  eb10                    JMP 0x00e72d53
00e72d43  e8580f60ff              CALL 0x00473ca0
00e72d48  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e72d50  498933                  MOV qword ptr [R11],RSI
00e72d53  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e72d5b  488930                  MOV qword ptr [RAX],RSI
00e72d5e  488d1d3b3dc800          LEA RBX,[0x1af6aa0]
00e72d65  4889c1                  MOV RCX,RAX
00e72d68  488d0531321300          LEA RAX,[0xfa5fa0]
00e72d6f  e80cd259ff              CALL 0x0040ff80
00e72d74  4885c0                  TEST RAX,RAX
00e72d77  7445                    JZ 0x00e72dbe
00e72d79  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00e72d82  488d0d173dc800          LEA RCX,[0x1af6aa0]
00e72d89  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e72d91  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e72d99  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00e72da1  488d0538711900          LEA RAX,[0x1009ee0]
00e72da8  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e72db0  e80bcd59ff              CALL 0x0040fac0
00e72db5  488d0ddc85c800          LEA RCX,[0x1afb398]
00e72dbc  eb43                    JMP 0x00e72e01
00e72dbe  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e72dc7  488d0dd23cc800          LEA RCX,[0x1af6aa0]
00e72dce  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e72dd6  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e72dde  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e72de6  488d05939c1800          LEA RAX,[0xffca80]
00e72ded  488d9c2450010000        LEA RBX,[RSP + 0x150]
00e72df5  e8c6cc59ff              CALL 0x0040fac0
00e72dfa  488d0dbf85c800          LEA RCX,[0x1afb3c0]
00e72e01  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e72e09  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e72e0d  833dcc67420100          CMP dword ptr [0x022995e0],0x0
00e72e14  7410                    JZ 0x00e72e26
00e72e16  e8a50e60ff              CALL 0x00473cc0
00e72e1b  498903                  MOV qword ptr [R11],RAX
00e72e1e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e72e22  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e72e26  48894248                MOV qword ptr [RDX + 0x48],RAX
00e72e2a  488d058f122000          LEA RAX,[0x10740c0]
00e72e31  e84af559ff              CALL 0x00412380
00e72e36  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e72e3e  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e72e46  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e72e4d  488d1d0c2e0a00          LEA RBX,[0xf15c60]
00e72e54  4889c6                  MOV RSI,RAX
00e72e57  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e72e5f  4889f1                  MOV RCX,RSI
00e72e62  ffd2                    CALL RDX
00e72e64  4885c0                  TEST RAX,RAX
00e72e67  0f841e010000            JZ 0x00e72f8b
00e72e6d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e72e71  4889d8                  MOV RAX,RBX
00e72e74  ffd1                    CALL RCX
00e72e76  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e72e7e  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e72e86  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e72e8e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e72e95  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e72e9d  ffd2                    CALL RDX
00e72e9f  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e72ea7  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e72eaf  488d056a940d00          LEA RAX,[0xf4c320]
00e72eb6  e8c5f459ff              CALL 0x00412380
00e72ebb  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e72ec3  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e72ecb  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e72ed3  e848ce59ff              CALL 0x0040fd20
00e72ed8  488d0de1750c00          LEA RCX,[0xf3a4c0]
00e72edf  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e72ee7  48890a                  MOV qword ptr [RDX],RCX
00e72eea  833def66420100          CMP dword ptr [0x022995e0],0x0
00e72ef1  7410                    JZ 0x00e72f03
00e72ef3  e8c80d60ff              CALL 0x00473cc0
00e72ef8  498903                  MOV qword ptr [R11],RAX
00e72efb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e72eff  49897308                MOV qword ptr [R11 + 0x8],RSI
00e72f03  48894208                MOV qword ptr [RDX + 0x8],RAX
00e72f07  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e72f0f  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e72f17  e804ce59ff              CALL 0x0040fd20
00e72f1c  488d0d9d750c00          LEA RCX,[0xf3a4c0]
00e72f23  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e72f2b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e72f2f  833daa66420100          CMP dword ptr [0x022995e0],0x0
00e72f36  7410                    JZ 0x00e72f48
00e72f38  e8830d60ff              CALL 0x00473cc0
00e72f3d  498903                  MOV qword ptr [R11],RAX
00e72f40  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e72f44  4d894308                MOV qword ptr [R11 + 0x8],R8
00e72f48  48894218                MOV qword ptr [RDX + 0x18],RAX
00e72f4c  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e72f54  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e72f5c  4889d1                  MOV RCX,RDX
00e72f5f  bf02000000              MOV EDI,0x2
00e72f64  4889fe                  MOV RSI,RDI
00e72f67  e8348feaff              CALL 0x00d1bea0
00e72f6c  b890010000              MOV EAX,0x190
00e72f71  bbe9030000              MOV EBX,0x3e9
00e72f76  488d0d5f6a2a00          LEA RCX,[0x11199dc]
00e72f7d  bf24000000              MOV EDI,0x24
00e72f82  4881c4e0020000          ADD RSP,0x2e0
00e72f89  5d                      POP RBP
00e72f8a  c3                      RET
00e72f8b  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e72f93  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e72f9a  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e72fa2  ffd2                    CALL RDX
00e72fa4  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e72fac  488d052d781900          LEA RAX,[0x100a7e0]
00e72fb3  e8c8f359ff              CALL 0x00412380
00e72fb8  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e72fc0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e72fc4  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e72fcc  48894810                MOV qword ptr [RAX + 0x10],RCX
00e72fd0  833d0966420100          CMP dword ptr [0x022995e0],0x0
00e72fd7  750a                    JNZ 0x00e72fe3
00e72fd9  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e72fe1  eb10                    JMP 0x00e72ff3
00e72fe3  e8b80c60ff              CALL 0x00473ca0
00e72fe8  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e72ff0  498913                  MOV qword ptr [R11],RDX
00e72ff3  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e72ffb  488910                  MOV qword ptr [RAX],RDX
00e72ffe  488d1d9b3ac800          LEA RBX,[0x1af6aa0]
00e73005  4889c1                  MOV RCX,RAX
00e73008  488d05912f1300          LEA RAX,[0xfa5fa0]
00e7300f  e86ccf59ff              CALL 0x0040ff80
00e73014  4885c0                  TEST RAX,RAX
00e73017  743c                    JZ 0x00e73055
00e73019  488d0d803ac800          LEA RCX,[0x1af6aa0]
00e73020  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e73028  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e73030  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e73038  488d05a16e1900          LEA RAX,[0x1009ee0]
00e7303f  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e73047  e874ca59ff              CALL 0x0040fac0
00e7304c  488d0d4583c800          LEA RCX,[0x1afb398]
00e73053  eb3a                    JMP 0x00e7308f
00e73055  488d0d443ac800          LEA RCX,[0x1af6aa0]
00e7305c  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e73064  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e7306c  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e73074  488d05059a1800          LEA RAX,[0xffca80]
00e7307b  488d9c2450010000        LEA RBX,[RSP + 0x150]
00e73083  e838ca59ff              CALL 0x0040fac0
00e73088  488d0d3183c800          LEA RCX,[0x1afb3c0]
00e7308f  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e73097  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7309b  833d3e65420100          CMP dword ptr [0x022995e0],0x0
00e730a2  7410                    JZ 0x00e730b4
00e730a4  e8170c60ff              CALL 0x00473cc0
00e730a9  498903                  MOV qword ptr [R11],RAX
00e730ac  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e730b0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e730b4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e730b8  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e730c0  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e730c8  e8537aeaff              CALL 0x00d1ab20
00e730cd  440f11bc2458020000      MOVUPS xmmword ptr [RSP + 0x258],XMM15
00e730d6  488dbc2460020000        LEA RDI,[RSP + 0x260]
00e730de  6690                    NOP
00e730e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e730e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e730ea  e8931260ff              CALL 0x00474382
00e730ef  488b6d00                MOV RBP,qword ptr [RBP]
00e730f3  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e730fb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e730ff  488b4920                MOV RCX,qword ptr [RCX + 0x20]
00e73103  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e73107  4889c7                  MOV RDI,RAX
00e7310a  4889de                  MOV RSI,RBX
00e7310d  4889c8                  MOV RAX,RCX
00e73110  488b9c24f8020000        MOV RBX,qword ptr [RSP + 0x2f8]
00e73118  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e73120  ffd2                    CALL RDX
00e73122  488b1424                MOV RDX,qword ptr [RSP]
00e73126  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e7312e  488dbc2460020000        LEA RDI,[RSP + 0x260]
00e73136  488d742408              LEA RSI,[RSP + 0x8]
00e7313b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e73140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73145  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7314a  e8811560ff              CALL 0x004746d0
00e7314f  488b6d00                MOV RBP,qword ptr [RBP]
00e73153  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e7315b  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00e73163  488dbc24d8010000        LEA RDI,[RSP + 0x1d8]
00e7316b  488db42460020000        LEA RSI,[RSP + 0x260]
00e73173  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7317c  0f1f4000                NOP dword ptr [RAX]
00e73180  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73185  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7318a  e8411560ff              CALL 0x004746d0
00e7318f  488b6d00                MOV RBP,qword ptr [RBP]
00e73193  4885c0                  TEST RAX,RAX
00e73196  0f859d000000            JNZ 0x00e73239
00e7319c  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e731a4  48837a3800              CMP qword ptr [RDX + 0x38],0x0
00e731a9  751f                    JNZ 0x00e731ca
00e731ab  488bb42400020000        MOV RSI,qword ptr [RSP + 0x200]
00e731b3  4c8b842408020000        MOV R8,qword ptr [RSP + 0x208]
00e731bb  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e731c3  31c0                    XOR EAX,EAX
00e731c5  e96b020000              JMP 0x00e73435
00e731ca  488d054f910d00          LEA RAX,[0xf4c320]
00e731d1  e8aaf159ff              CALL 0x00412380
00e731d6  488d0de3720c00          LEA RCX,[0xf3a4c0]
00e731dd  488908                  MOV qword ptr [RAX],RCX
00e731e0  488d1529e8c700          LEA RDX,[0x1af1a10]
00e731e7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e731eb  48894810                MOV qword ptr [RAX + 0x10],RCX
00e731ef  488d0d0ae9c700          LEA RCX,[0x1af1b00]
00e731f6  48894818                MOV qword ptr [RAX + 0x18],RCX
00e731fa  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e73202  4889c1                  MOV RCX,RAX
00e73205  bf02000000              MOV EDI,0x2
00e7320a  4889fe                  MOV RSI,RDI
00e7320d  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e73215  e8868ceaff              CALL 0x00d1bea0
00e7321a  b890010000              MOV EAX,0x190
00e7321f  bbe9030000              MOV EBX,0x3e9
00e73224  488d0db87f2900          LEA RCX,[0x110b1e3]
00e7322b  bf1a000000              MOV EDI,0x1a
00e73230  4881c4e0020000          ADD RSP,0x2e0
00e73237  5d                      POP RBP
00e73238  c3                      RET
00e73239  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e73241  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e73249  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e73251  488b0558f13e01          MOV RAX,qword ptr [0x022623b0]
00e73258  f20f1005c8e5c800        MOVSD XMM0,qword ptr [0x01b01828]
00e73260  488b1dc9e5c800          MOV RBX,qword ptr [0x01b01830]
00e73267  488b0dcae5c800          MOV RCX,qword ptr [0x01b01838]
00e7326e  488b3dcbe5c800          MOV RDI,qword ptr [0x01b01840]
00e73275  488b35cce5c800          MOV RSI,qword ptr [0x01b01848]
00e7327c  4c8b05cde5c800          MOV R8,qword ptr [0x01b01850]
00e73283  4c8b0dcee5c800          MOV R9,qword ptr [0x01b01858]
00e7328a  4c8b15cfe5c800          MOV R10,qword ptr [0x01b01860]
00e73291  e8aa66e8ff              CALL 0x00cf9940
00e73296  488d0583f31c00          LEA RAX,[0x1042620]
00e7329d  488d9c24d0010000        LEA RBX,[RSP + 0x1d0]
00e732a5  e816c859ff              CALL 0x0040fac0
00e732aa  4889c3                  MOV RBX,RAX
00e732ad  488d056cf31c00          LEA RAX,[0x1042620]
00e732b4  e8a7e96aff              CALL 0x00521c60
00e732b9  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e732c1  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e732c9  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e732d1  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e732d9  e88286eaff              CALL 0x00d1b960
00e732de  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e732e6  488dbc2470010000        LEA RDI,[RSP + 0x170]
00e732ee  488d7fe0                LEA RDI,[RDI + -0x20]
00e732f2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e732fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e73300  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73305  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7330a  e87c1060ff              CALL 0x0047438b
00e7330f  488b6d00                MOV RBP,qword ptr [RBP]
00e73313  488d15a6710c00          LEA RDX,[0xf3a4c0]
00e7331a  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e73322  4c8d1d37e6c700          LEA R11,[0x1af1960]
00e73329  4c899c2478010000        MOV qword ptr [RSP + 0x178],R11
00e73331  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e73339  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e73341  31c0                    XOR EAX,EAX
00e73343  e8b8645eff              CALL 0x00459800
00e73348  e8d3c959ff              CALL 0x0040fd20
00e7334d  488d156c710c00          LEA RDX,[0xf3a4c0]
00e73354  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00e7335c  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e73364  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e7336c  4c8d1d0de6c700          LEA R11,[0x1af1980]
00e73373  4c899c2498010000        MOV qword ptr [RSP + 0x198],R11
00e7337b  4c8b9c24c0000000        MOV R11,qword ptr [RSP + 0xc0]
00e73383  4d85db                  TEST R11,R11
00e73386  7406                    JZ 0x00e7338e
00e73388  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e7338c  eb03                    JMP 0x00e73391
00e7338e  4c89d8                  MOV RAX,R11
00e73391  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e73399  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e733a1  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e733a9  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00e733b1  488d0dd8e5c700          LEA RCX,[0x1af1990]
00e733b8  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e733c0  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e733c8  e8d3c859ff              CALL 0x0040fca0
00e733cd  488d0d6c720c00          LEA RCX,[0xf3a640]
00e733d4  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e733dc  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e733e4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e733e9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e733f2  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e733fa  bb02000000              MOV EBX,0x2
00e733ff  31c9                    XOR ECX,ECX
00e73401  31ff                    XOR EDI,EDI
00e73403  488db42470010000        LEA RSI,[RSP + 0x170]
00e7340b  41b806000000            MOV R8D,0x6
00e73411  4d89c1                  MOV R9,R8
00e73414  e8a724c6ff              CALL 0x00ad58c0
00e73419  b8c8000000              MOV EAX,0xc8
00e7341e  31db                    XOR EBX,EBX
00e73420  31c9                    XOR ECX,ECX
00e73422  4889df                  MOV RDI,RBX
00e73425  4881c4e0020000          ADD RSP,0x2e0
00e7342c  5d                      POP RBP
00e7342d  c3                      RET
00e7342e  4883c620                ADD RSI,0x20
00e73432  48ffc0                  INC RAX
00e73435  4c39c0                  CMP RAX,R8
00e73438  7d6c                    JGE 0x00e734a6
00e7343a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e7343e  6690                    NOP
00e73440  48394e08                CMP qword ptr [RSI + 0x8],RCX
00e73444  75e8                    JNZ 0x00e7342e
00e73446  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e7344e  4889b42420010000        MOV qword ptr [RSP + 0x120],RSI
00e73456  488b1e                  MOV RBX,qword ptr [RSI]
00e73459  488b02                  MOV RAX,qword ptr [RDX]
00e7345c  0f1f4000                NOP dword ptr [RAX]
00e73460  e81b4359ff              CALL 0x00407780
00e73465  84c0                    TEST AL,AL
00e73467  7522                    JNZ 0x00e7348b
00e73469  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e73471  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e73479  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00e73481  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e73489  eba3                    JMP 0x00e7342e
00e7348b  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e73493  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00e7349b  4839f2                  CMP RDX,RSI
00e7349e  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e734a6  0f8c6dffffff            JL 0x00e73419
00e734ac  488d056d8e0d00          LEA RAX,[0xf4c320]
00e734b3  e8c8ee59ff              CALL 0x00412380
00e734b8  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e734c0  488d0df96f0c00          LEA RCX,[0xf3a4c0]
00e734c7  488908                  MOV qword ptr [RAX],RCX
00e734ca  488d155fe5c700          LEA RDX,[0x1af1a30]
00e734d1  48895008                MOV qword ptr [RAX + 0x8],RDX
00e734d5  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e734dd  488b1a                  MOV RBX,qword ptr [RDX]
00e734e0  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e734e4  4889d8                  MOV RAX,RBX
00e734e7  4889d3                  MOV RBX,RDX
00e734ea  e831c859ff              CALL 0x0040fd20
00e734ef  488d0dca6f0c00          LEA RCX,[0xf3a4c0]
00e734f6  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e734fe  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e73502  833dd760420100          CMP dword ptr [0x022995e0],0x0
00e73509  7410                    JZ 0x00e7351b
00e7350b  e8b00760ff              CALL 0x00473cc0
00e73510  498903                  MOV qword ptr [R11],RAX
00e73513  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e73517  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7351b  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7351f  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e73527  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e7352f  4889d1                  MOV RCX,RDX
00e73532  bf02000000              MOV EDI,0x2
00e73537  4889fe                  MOV RSI,RDI
00e7353a  e86189eaff              CALL 0x00d1bea0
00e7353f  b890010000              MOV EAX,0x190
00e73544  bbe9030000              MOV EBX,0x3e9
00e73549  488d0d75042a00          LEA RCX,[0x11139c5]
00e73550  bf20000000              MOV EDI,0x20
00e73555  4881c4e0020000          ADD RSP,0x2e0
00e7355c  5d                      POP RBP
00e7355d  c3                      RET
00e7355e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e73563  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e73568  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7356d  e86ee85fff              CALL 0x00471de0
00e73572  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e73577  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7357c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e73581  e9baf6ffff              JMP 0x00e72c40
