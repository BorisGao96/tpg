// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesIDPicture
// function_id: FUNC-0xe6e440
// entry: 0xe6e440  body_end(excl): 0xe6f224
// instructions: 633

00e6e440  4c8da424c0fbffff        LEA R12,[RSP + -0x440]
00e6e448  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6e44c  0f86a60d0000            JBE 0x00e6f1f8
00e6e452  55                      PUSH RBP
00e6e453  4889e5                  MOV RBP,RSP
00e6e456  4881ecb8040000          SUB RSP,0x4b8
00e6e45d  48898424c8040000        MOV qword ptr [RSP + 0x4c8],RAX
00e6e465  48899c24d0040000        MOV qword ptr [RSP + 0x4d0],RBX
00e6e46d  48898c24d8040000        MOV qword ptr [RSP + 0x4d8],RCX
00e6e475  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6e47c  4889c8                  MOV RAX,RCX
00e6e47f  90                      NOP
00e6e480  ffd2                    CALL RDX
00e6e482  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e6e487  7508                    JNZ 0x00e6e491
00e6e489  31c9                    XOR ECX,ECX
00e6e48b  31db                    XOR EBX,EBX
00e6e48d  31c0                    XOR EAX,EAX
00e6e48f  eb42                    JMP 0x00e6e4d3
00e6e491  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6e499  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6e4a0  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e4a8  ffd2                    CALL RDX
00e6e4aa  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6e4ae  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e6e4b2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e6e4ba  488d05df751300          LEA RAX,[0xfa5aa0]
00e6e4c1  e8ba195aff              CALL 0x0040fe80
00e6e4c6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e6e4ce  e84d3661ff              CALL 0x00481b20
00e6e4d3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e6e4db  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e6e4e3  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e6e4eb  488b9424d0040000        MOV RDX,qword ptr [RSP + 0x4d0]
00e6e4f3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6e4fa  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e502  ffd6                    CALL RSI
00e6e504  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6e50c  488d05cdc21900          LEA RAX,[0x100a7e0]
00e6e513  e8683e5aff              CALL 0x00412380
00e6e518  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6e520  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6e524  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e6e52c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6e530  833da9b0420100          CMP dword ptr [0x022995e0],0x0
00e6e537  750a                    JNZ 0x00e6e543
00e6e539  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6e541  eb10                    JMP 0x00e6e553
00e6e543  e8585760ff              CALL 0x00473ca0
00e6e548  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6e550  498933                  MOV qword ptr [R11],RSI
00e6e553  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e6e55b  488930                  MOV qword ptr [RAX],RSI
00e6e55e  488d1d3b85c800          LEA RBX,[0x1af6aa0]
00e6e565  4889c1                  MOV RCX,RAX
00e6e568  488d05317a1300          LEA RAX,[0xfa5fa0]
00e6e56f  e80c1a5aff              CALL 0x0040ff80
00e6e574  4885c0                  TEST RAX,RAX
00e6e577  7445                    JZ 0x00e6e5be
00e6e579  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e6e582  488d0d1785c800          LEA RCX,[0x1af6aa0]
00e6e589  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6e591  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6e599  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e6e5a1  488d0538b91900          LEA RAX,[0x1009ee0]
00e6e5a8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6e5b0  e80b155aff              CALL 0x0040fac0
00e6e5b5  488d0ddccdc800          LEA RCX,[0x1afb398]
00e6e5bc  eb43                    JMP 0x00e6e601
00e6e5be  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e6e5c7  488d0dd284c800          LEA RCX,[0x1af6aa0]
00e6e5ce  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6e5d6  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6e5de  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e6e5e6  488d0593e41800          LEA RAX,[0xffca80]
00e6e5ed  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6e5f5  e8c6145aff              CALL 0x0040fac0
00e6e5fa  488d0dbfcdc800          LEA RCX,[0x1afb3c0]
00e6e601  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6e609  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6e60d  833dccaf420100          CMP dword ptr [0x022995e0],0x0
00e6e614  7410                    JZ 0x00e6e626
00e6e616  e8a55660ff              CALL 0x00473cc0
00e6e61b  498903                  MOV qword ptr [R11],RAX
00e6e61e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6e622  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6e626  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6e62a  488d056ff52200          LEA RAX,[0x109dba0]
00e6e631  e84a3d5aff              CALL 0x00412380
00e6e636  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6e63e  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6e646  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6e64d  488d1d4c760a00          LEA RBX,[0xf15ca0]
00e6e654  4889c6                  MOV RSI,RAX
00e6e657  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e65f  4889f1                  MOV RCX,RSI
00e6e662  ffd2                    CALL RDX
00e6e664  4885c0                  TEST RAX,RAX
00e6e667  0f85b1040000            JNZ 0x00e6eb1e
00e6e66d  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6e675  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6e67c  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e684  ffd2                    CALL RDX
00e6e686  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6e68e  488d054bc11900          LEA RAX,[0x100a7e0]
00e6e695  e8e63c5aff              CALL 0x00412380
00e6e69a  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6e6a2  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6e6a6  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6e6ae  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6e6b2  833d27af420100          CMP dword ptr [0x022995e0],0x0
00e6e6b9  750a                    JNZ 0x00e6e6c5
00e6e6bb  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6e6c3  eb10                    JMP 0x00e6e6d5
00e6e6c5  e8d65560ff              CALL 0x00473ca0
00e6e6ca  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6e6d2  498913                  MOV qword ptr [R11],RDX
00e6e6d5  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e6e6dd  488910                  MOV qword ptr [RAX],RDX
00e6e6e0  488d1db983c800          LEA RBX,[0x1af6aa0]
00e6e6e7  4889c1                  MOV RCX,RAX
00e6e6ea  488d05af781300          LEA RAX,[0xfa5fa0]
00e6e6f1  e88a185aff              CALL 0x0040ff80
00e6e6f6  4885c0                  TEST RAX,RAX
00e6e6f9  743c                    JZ 0x00e6e737
00e6e6fb  488d0d9e83c800          LEA RCX,[0x1af6aa0]
00e6e702  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6e70a  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6e712  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e6e71a  488d05bfb71900          LEA RAX,[0x1009ee0]
00e6e721  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6e729  e892135aff              CALL 0x0040fac0
00e6e72e  488d0d63ccc800          LEA RCX,[0x1afb398]
00e6e735  eb3a                    JMP 0x00e6e771
00e6e737  488d0d6283c800          LEA RCX,[0x1af6aa0]
00e6e73e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6e746  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6e74e  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e6e756  488d0523e31800          LEA RAX,[0xffca80]
00e6e75d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6e765  e856135aff              CALL 0x0040fac0
00e6e76a  488d0d4fccc800          LEA RCX,[0x1afb3c0]
00e6e771  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6e779  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6e77d  833d5cae420100          CMP dword ptr [0x022995e0],0x0
00e6e784  7410                    JZ 0x00e6e796
00e6e786  e8355560ff              CALL 0x00473cc0
00e6e78b  498903                  MOV qword ptr [R11],RAX
00e6e78e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6e792  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6e796  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6e79a  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6e7a2  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6e7aa  e871c3eaff              CALL 0x00d1ab20
00e6e7af  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e6e7b7  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e6e7bf  440f11bc24f0020000      MOVUPS xmmword ptr [RSP + 0x2f0],XMM15
00e6e7c8  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00e6e7d0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6e7d9  0f1f8000000000          NOP dword ptr [RAX]
00e6e7e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6e7e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6e7ea  e8935b60ff              CALL 0x00474382
00e6e7ef  488b6d00                MOV RBP,qword ptr [RBP]
00e6e7f3  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00e6e7fb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6e7ff  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e6e803  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e6e807  4889c7                  MOV RDI,RAX
00e6e80a  4889f0                  MOV RAX,RSI
00e6e80d  4889de                  MOV RSI,RBX
00e6e810  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e6e818  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6e820  ffd2                    CALL RDX
00e6e822  488b1424                MOV RDX,qword ptr [RSP]
00e6e826  48899424f0020000        MOV qword ptr [RSP + 0x2f0],RDX
00e6e82e  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00e6e836  488d742408              LEA RSI,[RSP + 0x8]
00e6e83b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6e840  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6e845  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6e84a  e8815e60ff              CALL 0x004746d0
00e6e84f  488b6d00                MOV RBP,qword ptr [RBP]
00e6e853  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e6e85b  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e6e863  488dbc2470020000        LEA RDI,[RSP + 0x270]
00e6e86b  488db424f8020000        LEA RSI,[RSP + 0x2f8]
00e6e873  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6e87c  0f1f4000                NOP dword ptr [RAX]
00e6e880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6e885  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6e88a  e8415e60ff              CALL 0x004746d0
00e6e88f  488b6d00                MOV RBP,qword ptr [RBP]
00e6e893  4885c0                  TEST RAX,RAX
00e6e896  0f859d000000            JNZ 0x00e6e939
00e6e89c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6e8a4  48837e6000              CMP qword ptr [RSI + 0x60],0x0
00e6e8a9  751f                    JNZ 0x00e6e8ca
00e6e8ab  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00e6e8b3  4c8b8424a0020000        MOV R8,qword ptr [RSP + 0x2a0]
00e6e8bb  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e6e8c3  31c0                    XOR EAX,EAX
00e6e8c5  e905080000              JMP 0x00e6f0cf
00e6e8ca  488d054fda0d00          LEA RAX,[0xf4c320]
00e6e8d1  e8aa3a5aff              CALL 0x00412380
00e6e8d6  488d0de3bb0c00          LEA RCX,[0xf3a4c0]
00e6e8dd  488908                  MOV qword ptr [RAX],RCX
00e6e8e0  488d152931c800          LEA RDX,[0x1af1a10]
00e6e8e7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6e8eb  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6e8ef  488d0d0a32c800          LEA RCX,[0x1af1b00]
00e6e8f6  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6e8fa  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6e902  4889c1                  MOV RCX,RAX
00e6e905  bf02000000              MOV EDI,0x2
00e6e90a  4889fe                  MOV RSI,RDI
00e6e90d  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6e915  e886d5eaff              CALL 0x00d1bea0
00e6e91a  b890010000              MOV EAX,0x190
00e6e91f  bbe9030000              MOV EBX,0x3e9
00e6e924  488d0db8c82900          LEA RCX,[0x110b1e3]
00e6e92b  bf1a000000              MOV EDI,0x1a
00e6e930  4881c4b8040000          ADD RSP,0x4b8
00e6e937  5d                      POP RBP
00e6e938  c3                      RET
00e6e939  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e6e941  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e6e949  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e6e951  488b05583a3f01          MOV RAX,qword ptr [0x022623b0]
00e6e958  f20f1005c82ec900        MOVSD XMM0,qword ptr [0x01b01828]
00e6e960  488b1dc92ec900          MOV RBX,qword ptr [0x01b01830]
00e6e967  488b0dca2ec900          MOV RCX,qword ptr [0x01b01838]
00e6e96e  488b3dcb2ec900          MOV RDI,qword ptr [0x01b01840]
00e6e975  488b35cc2ec900          MOV RSI,qword ptr [0x01b01848]
00e6e97c  4c8b05cd2ec900          MOV R8,qword ptr [0x01b01850]
00e6e983  4c8b0dce2ec900          MOV R9,qword ptr [0x01b01858]
00e6e98a  4c8b15cf2ec900          MOV R10,qword ptr [0x01b01860]
00e6e991  e8aaafe8ff              CALL 0x00cf9940
00e6e996  488d05833c1d00          LEA RAX,[0x1042620]
00e6e99d  488d9c2468020000        LEA RBX,[RSP + 0x268]
00e6e9a5  e816115aff              CALL 0x0040fac0
00e6e9aa  4889c3                  MOV RBX,RAX
00e6e9ad  488d056c3c1d00          LEA RAX,[0x1042620]
00e6e9b4  e8a7326bff              CALL 0x00521c60
00e6e9b9  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e6e9c1  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6e9c9  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6e9d1  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6e9d9  e882cfeaff              CALL 0x00d1b960
00e6e9de  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e6e9e6  488dbc2408020000        LEA RDI,[RSP + 0x208]
00e6e9ee  488d7fe0                LEA RDI,[RDI + -0x20]
00e6e9f2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6e9fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6ea00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ea05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ea0a  e87c5960ff              CALL 0x0047438b
00e6ea0f  488b6d00                MOV RBP,qword ptr [RBP]
00e6ea13  488d15a6ba0c00          LEA RDX,[0xf3a4c0]
00e6ea1a  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e6ea22  4c8d1d372fc800          LEA R11,[0x1af1960]
00e6ea29  4c899c2410020000        MOV qword ptr [RSP + 0x210],R11
00e6ea31  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e6ea39  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e6ea41  31c0                    XOR EAX,EAX
00e6ea43  e8b8ad5eff              CALL 0x00459800
00e6ea48  e8d3125aff              CALL 0x0040fd20
00e6ea4d  488d156cba0c00          LEA RDX,[0xf3a4c0]
00e6ea54  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e6ea5c  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e6ea64  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e6ea6c  4c8d1d0d2fc800          LEA R11,[0x1af1980]
00e6ea73  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e6ea7b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6ea83  4d85db                  TEST R11,R11
00e6ea86  7406                    JZ 0x00e6ea8e
00e6ea88  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6ea8c  eb03                    JMP 0x00e6ea91
00e6ea8e  4c89d8                  MOV RAX,R11
00e6ea91  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e6ea99  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6eaa1  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e6eaa9  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e6eab1  488d0dd82ec800          LEA RCX,[0x1af1990]
00e6eab8  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e6eac0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6eac8  e8d3115aff              CALL 0x0040fca0
00e6eacd  488d0d6cbb0c00          LEA RCX,[0xf3a640]
00e6ead4  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e6eadc  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e6eae4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6eae9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6eaf2  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e6eafa  bb02000000              MOV EBX,0x2
00e6eaff  31ff                    XOR EDI,EDI
00e6eb01  488db42408020000        LEA RSI,[RSP + 0x208]
00e6eb09  41b806000000            MOV R8D,0x6
00e6eb0f  4d89c1                  MOV R9,R8
00e6eb12  31c9                    XOR ECX,ECX
00e6eb14  e8a76dc6ff              CALL 0x00ad58c0
00e6eb19  e91e010000              JMP 0x00e6ec3c
00e6eb1e  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e6eb22  4889d8                  MOV RAX,RBX
00e6eb25  ffd1                    CALL RCX
00e6eb27  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6eb2f  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e6eb37  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6eb3f  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e6eb46  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6eb4e  ffd2                    CALL RDX
00e6eb50  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e6eb58  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6eb60  488d05b9d70d00          LEA RAX,[0xf4c320]
00e6eb67  e814385aff              CALL 0x00412380
00e6eb6c  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6eb74  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6eb7c  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e6eb84  e897115aff              CALL 0x0040fd20
00e6eb89  488d0d30b90c00          LEA RCX,[0xf3a4c0]
00e6eb90  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6eb98  48890a                  MOV qword ptr [RDX],RCX
00e6eb9b  833d3eaa420100          CMP dword ptr [0x022995e0],0x0
00e6eba2  7410                    JZ 0x00e6ebb4
00e6eba4  e8175160ff              CALL 0x00473cc0
00e6eba9  498903                  MOV qword ptr [R11],RAX
00e6ebac  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6ebb0  49897308                MOV qword ptr [R11 + 0x8],RSI
00e6ebb4  48894208                MOV qword ptr [RDX + 0x8],RAX
00e6ebb8  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e6ebc0  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e6ebc8  e853115aff              CALL 0x0040fd20
00e6ebcd  488d0decb80c00          LEA RCX,[0xf3a4c0]
00e6ebd4  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6ebdc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6ebe0  833df9a9420100          CMP dword ptr [0x022995e0],0x0
00e6ebe7  7410                    JZ 0x00e6ebf9
00e6ebe9  e8d25060ff              CALL 0x00473cc0
00e6ebee  498903                  MOV qword ptr [R11],RAX
00e6ebf1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6ebf5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6ebf9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6ebfd  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6ec05  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6ec0d  4889d1                  MOV RCX,RDX
00e6ec10  bf02000000              MOV EDI,0x2
00e6ec15  4889fe                  MOV RSI,RDI
00e6ec18  e883d2eaff              CALL 0x00d1bea0
00e6ec1d  b890010000              MOV EAX,0x190
00e6ec22  bbe9030000              MOV EBX,0x3e9
00e6ec27  488d0daead2a00          LEA RCX,[0x11199dc]
00e6ec2e  bf24000000              MOV EDI,0x24
00e6ec33  4881c4b8040000          ADD RSP,0x4b8
00e6ec3a  5d                      POP RBP
00e6ec3b  c3                      RET
00e6ec3c  488dbc2408040000        LEA RDI,[RSP + 0x408]
00e6ec44  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6ec4c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ec51  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ec56  e84b5a60ff              CALL 0x004746a6
00e6ec5b  488b6d00                MOV RBP,qword ptr [RBP]
00e6ec5f  31c0                    XOR EAX,EAX
00e6ec61  eb03                    JMP 0x00e6ec66
00e6ec63  48ffc0                  INC RAX
00e6ec66  4883f802                CMP RAX,0x2
00e6ec6a  7d36                    JGE 0x00e6eca2
00e6ec6c  488b8cc438040000        MOV RCX,qword ptr [RSP + RAX*0x8 + 0x438]
00e6ec74  4885c9                  TEST RCX,RCX
00e6ec77  7c16                    JL 0x00e6ec8f
00e6ec79  0f1f8000000000          NOP dword ptr [RAX]
00e6ec80  4881f9ff000000          CMP RCX,0xff
00e6ec87  7eda                    JLE 0x00e6ec63
00e6ec89  4883f802                CMP RAX,0x2
00e6ec8d  eb04                    JMP 0x00e6ec93
00e6ec8f  4883f802                CMP RAX,0x2
00e6ec93  b82e000000              MOV EAX,0x2e
00e6ec98  488d0dc3732b00          LEA RCX,[0x1126062]
00e6ec9f  90                      NOP
00e6eca0  eb0a                    JMP 0x00e6ecac
00e6eca2  b800000000              MOV EAX,0x0
00e6eca7  b900000000              MOV ECX,0x0
00e6ecac  0f8ca0030000            JL 0x00e6f052
00e6ecb2  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6ecba  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6ecc2  e879f1eaff              CALL 0x00d1de40
00e6ecc7  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e6eccf  488d7fd0                LEA RDI,[RDI + -0x30]
00e6ecd3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6ecdc  0f1f4000                NOP dword ptr [RAX]
00e6ece0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ece5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ecea  e88a5660ff              CALL 0x00474379
00e6ecef  488b6d00                MOV RBP,qword ptr [RBP]
00e6ecf3  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6ecfb  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e6ed03  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6ed0b  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00e6ed13  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e6ed1b  488b11                  MOV RDX,qword ptr [RCX]
00e6ed1e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e6ed22  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e6ed2a  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e6ed32  48c78424a803000001000000  MOV qword ptr [RSP + 0x3a8],0x1
00e6ed3e  48c78424b803000000020000  MOV qword ptr [RSP + 0x3b8],0x200
00e6ed4a  48c78424b003000000020000  MOV qword ptr [RSP + 0x3b0],0x200
00e6ed56  48898424e0030000        MOV qword ptr [RSP + 0x3e0],RAX
00e6ed5e  48899c24e8030000        MOV qword ptr [RSP + 0x3e8],RBX
00e6ed66  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00e6ed6e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6ed72  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e6ed76  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e6ed7a  4889e7                  MOV RDI,RSP
00e6ed7d  488db42478030000        LEA RSI,[RSP + 0x378]
00e6ed85  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ed8a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ed8f  e82e5960ff              CALL 0x004746c2
00e6ed94  488b6d00                MOV RBP,qword ptr [RBP]
00e6ed98  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e6eda0  4889ca                  MOV RDX,RCX
00e6eda3  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6edab  ffd2                    CALL RDX
00e6edad  4885f6                  TEST RSI,RSI
00e6edb0  0f85b5000000            JNZ 0x00e6ee6b
00e6edb6  483d98750000            CMP RAX,0x7598
00e6edbc  747b                    JZ 0x00e6ee39
00e6edbe  6690                    NOP
00e6edc0  483d97750000            CMP RAX,0x7597
00e6edc6  743f                    JZ 0x00e6ee07
00e6edc8  4889f8                  MOV RAX,RDI
00e6edcb  e8d00e5aff              CALL 0x0040fca0
00e6edd0  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6edd8  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6eddf  488d1dc66e2900          LEA RBX,[0x1105cac]
00e6ede6  488d3d53b80c00          LEA RDI,[0xf3a640]
00e6eded  4889c6                  MOV RSI,RAX
00e6edf0  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6edf8  4889ca                  MOV RDX,RCX
00e6edfb  b916000000              MOV ECX,0x16
00e6ee00  ffd2                    CALL RDX
00e6ee02  e936020000              JMP 0x00e6f03d
00e6ee07  488b1d8a353f01          MOV RBX,qword ptr [0x02262398]
00e6ee0e  488d05ab041200          LEA RAX,[0xf8f2c0]
00e6ee15  b9ee030000              MOV ECX,0x3ee
00e6ee1a  e821775aff              CALL 0x00416540
00e6ee1f  488b08                  MOV RCX,qword ptr [RAX]
00e6ee22  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6ee26  b891010000              MOV EAX,0x191
00e6ee2b  bbee030000              MOV EBX,0x3ee
00e6ee30  4881c4b8040000          ADD RSP,0x4b8
00e6ee37  5d                      POP RBP
00e6ee38  c3                      RET
00e6ee39  488b1d58353f01          MOV RBX,qword ptr [0x02262398]
00e6ee40  488d0579041200          LEA RAX,[0xf8f2c0]
00e6ee47  b9ec030000              MOV ECX,0x3ec
00e6ee4c  e8ef765aff              CALL 0x00416540
00e6ee51  488b08                  MOV RCX,qword ptr [RAX]
00e6ee54  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6ee58  b891010000              MOV EAX,0x191
00e6ee5d  bbec030000              MOV EBX,0x3ec
00e6ee62  4881c4b8040000          ADD RSP,0x4b8
00e6ee69  5d                      POP RBP
00e6ee6a  c3                      RET
00e6ee6b  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e6ee73  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e6ee7b  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e6ee83  488b0526353f01          MOV RAX,qword ptr [0x022623b0]
00e6ee8a  f20f1005562ac900        MOVSD XMM0,qword ptr [0x01b018e8]
00e6ee92  488b1d572ac900          MOV RBX,qword ptr [0x01b018f0]
00e6ee99  488b0d582ac900          MOV RCX,qword ptr [0x01b018f8]
00e6eea0  488b3d592ac900          MOV RDI,qword ptr [0x01b01900]
00e6eea7  488b355a2ac900          MOV RSI,qword ptr [0x01b01908]
00e6eeae  4c8b055b2ac900          MOV R8,qword ptr [0x01b01910]
00e6eeb5  4c8b0d5c2ac900          MOV R9,qword ptr [0x01b01918]
00e6eebc  4c8b155d2ac900          MOV R10,qword ptr [0x01b01920]
00e6eec3  e878aae8ff              CALL 0x00cf9940
00e6eec8  488d0551371d00          LEA RAX,[0x1042620]
00e6eecf  488d9c2468020000        LEA RBX,[RSP + 0x268]
00e6eed7  e8e40b5aff              CALL 0x0040fac0
00e6eedc  4889c3                  MOV RBX,RAX
00e6eedf  488d053a371d00          LEA RAX,[0x1042620]
00e6eee6  e8752d6bff              CALL 0x00521c60
00e6eeeb  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e6eef3  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e6eefb  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6ef03  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6ef0b  e850caeaff              CALL 0x00d1b960
00e6ef10  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e6ef18  488dbc24a8010000        LEA RDI,[RSP + 0x1a8]
00e6ef20  488d7fe0                LEA RDI,[RDI + -0x20]
00e6ef24  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ef29  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ef2e  e8585460ff              CALL 0x0047438b
00e6ef33  488b6d00                MOV RBP,qword ptr [RBP]
00e6ef37  488d1582b50c00          LEA RDX,[0xf3a4c0]
00e6ef3e  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e6ef46  4c8d1d132ac800          LEA R11,[0x1af1960]
00e6ef4d  4c899c24b0010000        MOV qword ptr [RSP + 0x1b0],R11
00e6ef55  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e6ef5d  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6ef65  31c0                    XOR EAX,EAX
00e6ef67  e894a85eff              CALL 0x00459800
00e6ef6c  e8af0d5aff              CALL 0x0040fd20
00e6ef71  488d1548b50c00          LEA RDX,[0xf3a4c0]
00e6ef78  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e6ef80  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e6ef88  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e6ef90  4c8d1de929c800          LEA R11,[0x1af1980]
00e6ef97  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e6ef9f  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6efa7  4d85db                  TEST R11,R11
00e6efaa  7406                    JZ 0x00e6efb2
00e6efac  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6efb0  eb03                    JMP 0x00e6efb5
00e6efb2  4c89de                  MOV RSI,R11
00e6efb5  4889b424d8010000        MOV qword ptr [RSP + 0x1d8],RSI
00e6efbd  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6efc5  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e6efcd  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e6efd5  488d0db429c800          LEA RCX,[0x1af1990]
00e6efdc  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e6efe4  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6efec  e8af0c5aff              CALL 0x0040fca0
00e6eff1  488d0d48b60c00          LEA RCX,[0xf3a640]
00e6eff8  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e6f000  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e6f008  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6f00d  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6f016  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e6f01e  bb02000000              MOV EBX,0x2
00e6f023  31c9                    XOR ECX,ECX
00e6f025  31ff                    XOR EDI,EDI
00e6f027  488db424a8010000        LEA RSI,[RSP + 0x1a8]
00e6f02f  41b806000000            MOV R8D,0x6
00e6f035  4d89c1                  MOV R9,R8
00e6f038  e88368c6ff              CALL 0x00ad58c0
00e6f03d  b8c8000000              MOV EAX,0xc8
00e6f042  31db                    XOR EBX,EBX
00e6f044  31c9                    XOR ECX,ECX
00e6f046  4889df                  MOV RDI,RBX
00e6f049  4881c4b8040000          ADD RSP,0x4b8
00e6f050  5d                      POP RBP
00e6f051  c3                      RET
00e6f052  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e6f05a  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e6f062  488d05d7d70d00          LEA RAX,[0xf4c840]
00e6f069  e812335aff              CALL 0x00412380
00e6f06e  488d0d4bb40c00          LEA RCX,[0xf3a4c0]
00e6f075  488908                  MOV qword ptr [RAX],RCX
00e6f078  488d0d312ac800          LEA RCX,[0x1af1ab0]
00e6f07f  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6f083  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6f08b  4889c1                  MOV RCX,RAX
00e6f08e  bf01000000              MOV EDI,0x1
00e6f093  4889fe                  MOV RSI,RDI
00e6f096  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6f09e  6690                    NOP
00e6f0a0  e8fbcdeaff              CALL 0x00d1bea0
00e6f0a5  b890010000              MOV EAX,0x190
00e6f0aa  bbe9030000              MOV EBX,0x3e9
00e6f0af  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e6f0b7  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e6f0bf  4881c4b8040000          ADD RSP,0x4b8
00e6f0c6  5d                      POP RBP
00e6f0c7  c3                      RET
00e6f0c8  4883c220                ADD RDX,0x20
00e6f0cc  48ffc0                  INC RAX
00e6f0cf  4c39c0                  CMP RAX,R8
00e6f0d2  7d66                    JGE 0x00e6f13a
00e6f0d4  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e6f0d8  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e6f0dc  75ea                    JNZ 0x00e6f0c8
00e6f0de  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e6f0e6  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e6f0ee  488b1a                  MOV RBX,qword ptr [RDX]
00e6f0f1  488b06                  MOV RAX,qword ptr [RSI]
00e6f0f4  e8878659ff              CALL 0x00407780
00e6f0f9  84c0                    TEST AL,AL
00e6f0fb  7522                    JNZ 0x00e6f11f
00e6f0fd  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e6f105  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e6f10d  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6f115  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e6f11d  eba9                    JMP 0x00e6f0c8
00e6f11f  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e6f127  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e6f12f  4839d1                  CMP RCX,RDX
00e6f132  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6f13a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e6f140  0f8cf6faffff            JL 0x00e6ec3c
00e6f146  488d05d3d10d00          LEA RAX,[0xf4c320]
00e6f14d  e82e325aff              CALL 0x00412380
00e6f152  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e6f15a  488d0d5fb30c00          LEA RCX,[0xf3a4c0]
00e6f161  488908                  MOV qword ptr [RAX],RCX
00e6f164  488d15c528c800          LEA RDX,[0x1af1a30]
00e6f16b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6f16f  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e6f177  488b1a                  MOV RBX,qword ptr [RDX]
00e6f17a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6f17e  4889d8                  MOV RAX,RBX
00e6f181  4889d3                  MOV RBX,RDX
00e6f184  e8970b5aff              CALL 0x0040fd20
00e6f189  488d0d30b30c00          LEA RCX,[0xf3a4c0]
00e6f190  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e6f198  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6f19c  833d3da4420100          CMP dword ptr [0x022995e0],0x0
00e6f1a3  7410                    JZ 0x00e6f1b5
00e6f1a5  e8164b60ff              CALL 0x00473cc0
00e6f1aa  498903                  MOV qword ptr [R11],RAX
00e6f1ad  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6f1b1  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6f1b5  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6f1b9  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e6f1c1  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6f1c9  4889d1                  MOV RCX,RDX
00e6f1cc  bf02000000              MOV EDI,0x2
00e6f1d1  4889fe                  MOV RSI,RDI
00e6f1d4  e8c7cceaff              CALL 0x00d1bea0
00e6f1d9  b890010000              MOV EAX,0x190
00e6f1de  bbe9030000              MOV EBX,0x3e9
00e6f1e3  488d0ddb472a00          LEA RCX,[0x11139c5]
00e6f1ea  bf20000000              MOV EDI,0x20
00e6f1ef  4881c4b8040000          ADD RSP,0x4b8
00e6f1f6  5d                      POP RBP
00e6f1f7  c3                      RET
00e6f1f8  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6f1fd  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6f202  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6f207  e8d42b60ff              CALL 0x00471de0
00e6f20c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6f211  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6f216  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e6f21b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6f220  e91bf2ffff              JMP 0x00e6e440
