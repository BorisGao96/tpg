// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesInfer
// function_id: FUNC-0xe71e60
// entry: 0xe71e60  body_end(excl): 0xe72c38
// instructions: 620

00e71e60  4c8da42450fcffff        LEA R12,[RSP + -0x3b0]
00e71e68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e71e6c  0f869a0d0000            JBE 0x00e72c0c
00e71e72  55                      PUSH RBP
00e71e73  4889e5                  MOV RBP,RSP
00e71e76  4881ec28040000          SUB RSP,0x428
00e71e7d  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e71e85  48899c2440040000        MOV qword ptr [RSP + 0x440],RBX
00e71e8d  48898c2448040000        MOV qword ptr [RSP + 0x448],RCX
00e71e95  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e71e9c  4889c8                  MOV RAX,RCX
00e71e9f  90                      NOP
00e71ea0  ffd2                    CALL RDX
00e71ea2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e71ea7  7508                    JNZ 0x00e71eb1
00e71ea9  31c9                    XOR ECX,ECX
00e71eab  31db                    XOR EBX,EBX
00e71ead  31c0                    XOR EAX,EAX
00e71eaf  eb42                    JMP 0x00e71ef3
00e71eb1  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e71eb9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e71ec0  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e71ec8  ffd2                    CALL RDX
00e71eca  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e71ece  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e71ed2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e71eda  488d05bf3b1300          LEA RAX,[0xfa5aa0]
00e71ee1  e89adf59ff              CALL 0x0040fe80
00e71ee6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e71eee  e82dfc60ff              CALL 0x00481b20
00e71ef3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e71efb  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e71f03  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e71f0b  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00e71f13  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e71f1a  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e71f22  ffd6                    CALL RSI
00e71f24  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e71f2c  488d05ad881900          LEA RAX,[0x100a7e0]
00e71f33  e848045aff              CALL 0x00412380
00e71f38  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e71f40  48894808                MOV qword ptr [RAX + 0x8],RCX
00e71f44  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e71f4c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e71f50  833d8976420100          CMP dword ptr [0x022995e0],0x0
00e71f57  750a                    JNZ 0x00e71f63
00e71f59  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e71f61  eb10                    JMP 0x00e71f73
00e71f63  e8381d60ff              CALL 0x00473ca0
00e71f68  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e71f70  498933                  MOV qword ptr [R11],RSI
00e71f73  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e71f7b  488930                  MOV qword ptr [RAX],RSI
00e71f7e  488d1d1b4bc800          LEA RBX,[0x1af6aa0]
00e71f85  4889c1                  MOV RCX,RAX
00e71f88  488d0511401300          LEA RAX,[0xfa5fa0]
00e71f8f  e8ecdf59ff              CALL 0x0040ff80
00e71f94  4885c0                  TEST RAX,RAX
00e71f97  7445                    JZ 0x00e71fde
00e71f99  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e71fa2  488d0df74ac800          LEA RCX,[0x1af6aa0]
00e71fa9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e71fb1  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e71fb9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e71fc1  488d05187f1900          LEA RAX,[0x1009ee0]
00e71fc8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e71fd0  e8ebda59ff              CALL 0x0040fac0
00e71fd5  488d0dbc93c800          LEA RCX,[0x1afb398]
00e71fdc  eb43                    JMP 0x00e72021
00e71fde  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e71fe7  488d0db24ac800          LEA RCX,[0x1af6aa0]
00e71fee  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e71ff6  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e71ffe  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e72006  488d0573aa1800          LEA RAX,[0xffca80]
00e7200d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e72015  e8a6da59ff              CALL 0x0040fac0
00e7201a  488d0d9f93c800          LEA RCX,[0x1afb3c0]
00e72021  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e72029  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7202d  833dac75420100          CMP dword ptr [0x022995e0],0x0
00e72034  7410                    JZ 0x00e72046
00e72036  e8851c60ff              CALL 0x00473cc0
00e7203b  498903                  MOV qword ptr [R11],RAX
00e7203e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e72042  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e72046  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7204a  488d05af042300          LEA RAX,[0x10a2500]
00e72051  e82a035aff              CALL 0x00412380
00e72056  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e7205e  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e72066  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7206d  488d1dac3c0a00          LEA RBX,[0xf15d20]
00e72074  4889c6                  MOV RSI,RAX
00e72077  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7207f  4889f1                  MOV RCX,RSI
00e72082  ffd2                    CALL RDX
00e72084  4885c0                  TEST RAX,RAX
00e72087  0f841e010000            JZ 0x00e721ab
00e7208d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e72091  4889d8                  MOV RAX,RBX
00e72094  ffd1                    CALL RCX
00e72096  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e7209e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e720a6  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e720ae  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e720b5  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e720bd  ffd2                    CALL RDX
00e720bf  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e720c7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e720cf  488d054aa20d00          LEA RAX,[0xf4c320]
00e720d6  e8a5025aff              CALL 0x00412380
00e720db  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e720e3  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e720eb  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e720f3  e828dc59ff              CALL 0x0040fd20
00e720f8  488d0dc1830c00          LEA RCX,[0xf3a4c0]
00e720ff  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e72107  48890a                  MOV qword ptr [RDX],RCX
00e7210a  833dcf74420100          CMP dword ptr [0x022995e0],0x0
00e72111  7410                    JZ 0x00e72123
00e72113  e8a81b60ff              CALL 0x00473cc0
00e72118  498903                  MOV qword ptr [R11],RAX
00e7211b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7211f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e72123  48894208                MOV qword ptr [RDX + 0x8],RAX
00e72127  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e7212f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e72137  e8e4db59ff              CALL 0x0040fd20
00e7213c  488d0d7d830c00          LEA RCX,[0xf3a4c0]
00e72143  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e7214b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7214f  833d8a74420100          CMP dword ptr [0x022995e0],0x0
00e72156  7410                    JZ 0x00e72168
00e72158  e8631b60ff              CALL 0x00473cc0
00e7215d  498903                  MOV qword ptr [R11],RAX
00e72160  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e72164  4d894308                MOV qword ptr [R11 + 0x8],R8
00e72168  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7216c  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e72174  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7217c  4889d1                  MOV RCX,RDX
00e7217f  bf02000000              MOV EDI,0x2
00e72184  4889fe                  MOV RSI,RDI
00e72187  e8149deaff              CALL 0x00d1bea0
00e7218c  b890010000              MOV EAX,0x190
00e72191  bbe9030000              MOV EBX,0x3e9
00e72196  488d0d3f782a00          LEA RCX,[0x11199dc]
00e7219d  bf24000000              MOV EDI,0x24
00e721a2  4881c428040000          ADD RSP,0x428
00e721a9  5d                      POP RBP
00e721aa  c3                      RET
00e721ab  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e721b3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e721ba  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e721c2  ffd2                    CALL RDX
00e721c4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e721cc  488d050d861900          LEA RAX,[0x100a7e0]
00e721d3  e8a8015aff              CALL 0x00412380
00e721d8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e721e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e721e4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e721ec  48894810                MOV qword ptr [RAX + 0x10],RCX
00e721f0  833de973420100          CMP dword ptr [0x022995e0],0x0
00e721f7  750a                    JNZ 0x00e72203
00e721f9  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e72201  eb10                    JMP 0x00e72213
00e72203  e8981a60ff              CALL 0x00473ca0
00e72208  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e72210  498913                  MOV qword ptr [R11],RDX
00e72213  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e7221b  488910                  MOV qword ptr [RAX],RDX
00e7221e  488d1d7b48c800          LEA RBX,[0x1af6aa0]
00e72225  4889c1                  MOV RCX,RAX
00e72228  488d05713d1300          LEA RAX,[0xfa5fa0]
00e7222f  e84cdd59ff              CALL 0x0040ff80
00e72234  4885c0                  TEST RAX,RAX
00e72237  743c                    JZ 0x00e72275
00e72239  488d0d6048c800          LEA RCX,[0x1af6aa0]
00e72240  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e72248  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e72250  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e72258  488d05817c1900          LEA RAX,[0x1009ee0]
00e7225f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e72267  e854d859ff              CALL 0x0040fac0
00e7226c  488d0d2591c800          LEA RCX,[0x1afb398]
00e72273  eb3a                    JMP 0x00e722af
00e72275  488d0d2448c800          LEA RCX,[0x1af6aa0]
00e7227c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e72284  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e7228c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e72294  488d05e5a71800          LEA RAX,[0xffca80]
00e7229b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e722a3  e818d859ff              CALL 0x0040fac0
00e722a8  488d0d1191c800          LEA RCX,[0x1afb3c0]
00e722af  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e722b7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e722bb  833d1e73420100          CMP dword ptr [0x022995e0],0x0
00e722c2  7410                    JZ 0x00e722d4
00e722c4  e8f71960ff              CALL 0x00473cc0
00e722c9  498903                  MOV qword ptr [R11],RAX
00e722cc  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e722d0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e722d4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e722d8  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e722e0  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e722e8  e83388eaff              CALL 0x00d1ab20
00e722ed  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e722f5  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e722fd  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e72306  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e7230e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e72317  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e72320  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e72325  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7232a  e8532060ff              CALL 0x00474382
00e7232f  488b6d00                MOV RBP,qword ptr [RBP]
00e72333  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e7233b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7233f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e72343  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e72347  4889c7                  MOV RDI,RAX
00e7234a  4889f0                  MOV RAX,RSI
00e7234d  4889de                  MOV RSI,RBX
00e72350  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e72358  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e72360  ffd2                    CALL RDX
00e72362  488b1424                MOV RDX,qword ptr [RSP]
00e72366  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e7236e  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e72376  488d742408              LEA RSI,[RSP + 0x8]
00e7237b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e72380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e72385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7238a  e8412360ff              CALL 0x004746d0
00e7238f  488b6d00                MOV RBP,qword ptr [RBP]
00e72393  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e7239b  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e723a3  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e723ab  488db42418030000        LEA RSI,[RSP + 0x318]
00e723b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e723bc  0f1f4000                NOP dword ptr [RAX]
00e723c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e723c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e723ca  e8012360ff              CALL 0x004746d0
00e723cf  488b6d00                MOV RBP,qword ptr [RBP]
00e723d3  4885c0                  TEST RAX,RAX
00e723d6  0f859d000000            JNZ 0x00e72479
00e723dc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e723e4  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00e723e9  751f                    JNZ 0x00e7240a
00e723eb  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e723f3  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e723fb  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e72403  31c0                    XOR EAX,EAX
00e72405  e9df060000              JMP 0x00e72ae9
00e7240a  488d050f9f0d00          LEA RAX,[0xf4c320]
00e72411  e86aff59ff              CALL 0x00412380
00e72416  488d0da3800c00          LEA RCX,[0xf3a4c0]
00e7241d  488908                  MOV qword ptr [RAX],RCX
00e72420  488d15e9f5c700          LEA RDX,[0x1af1a10]
00e72427  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7242b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7242f  488d0dcaf6c700          LEA RCX,[0x1af1b00]
00e72436  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7243a  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e72442  4889c1                  MOV RCX,RAX
00e72445  bf02000000              MOV EDI,0x2
00e7244a  4889fe                  MOV RSI,RDI
00e7244d  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e72455  e8469aeaff              CALL 0x00d1bea0
00e7245a  b890010000              MOV EAX,0x190
00e7245f  bbe9030000              MOV EBX,0x3e9
00e72464  488d0d788d2900          LEA RCX,[0x110b1e3]
00e7246b  bf1a000000              MOV EDI,0x1a
00e72470  4881c428040000          ADD RSP,0x428
00e72477  5d                      POP RBP
00e72478  c3                      RET
00e72479  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e72481  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e72489  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e72491  488b0518ff3e01          MOV RAX,qword ptr [0x022623b0]
00e72498  f20f100588f3c800        MOVSD XMM0,qword ptr [0x01b01828]
00e724a0  488b1d89f3c800          MOV RBX,qword ptr [0x01b01830]
00e724a7  488b0d8af3c800          MOV RCX,qword ptr [0x01b01838]
00e724ae  488b3d8bf3c800          MOV RDI,qword ptr [0x01b01840]
00e724b5  488b358cf3c800          MOV RSI,qword ptr [0x01b01848]
00e724bc  4c8b058df3c800          MOV R8,qword ptr [0x01b01850]
00e724c3  4c8b0d8ef3c800          MOV R9,qword ptr [0x01b01858]
00e724ca  4c8b158ff3c800          MOV R10,qword ptr [0x01b01860]
00e724d1  e86a74e8ff              CALL 0x00cf9940
00e724d6  488d0543011d00          LEA RAX,[0x1042620]
00e724dd  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e724e5  e8d6d559ff              CALL 0x0040fac0
00e724ea  4889c3                  MOV RBX,RAX
00e724ed  488d052c011d00          LEA RAX,[0x1042620]
00e724f4  e867f76aff              CALL 0x00521c60
00e724f9  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e72501  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e72509  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e72511  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e72519  e84294eaff              CALL 0x00d1b960
00e7251e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e72526  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e7252e  488d7fe0                LEA RDI,[RDI + -0x20]
00e72532  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7253b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e72540  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e72545  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7254a  e83c1e60ff              CALL 0x0047438b
00e7254f  488b6d00                MOV RBP,qword ptr [RBP]
00e72553  488d15667f0c00          LEA RDX,[0xf3a4c0]
00e7255a  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e72562  4c8d1df7f3c700          LEA R11,[0x1af1960]
00e72569  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e72571  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e72579  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e72581  31c0                    XOR EAX,EAX
00e72583  e878725eff              CALL 0x00459800
00e72588  e893d759ff              CALL 0x0040fd20
00e7258d  488d152c7f0c00          LEA RDX,[0xf3a4c0]
00e72594  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e7259c  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e725a4  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e725ac  4c8d1dcdf3c700          LEA R11,[0x1af1980]
00e725b3  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00e725bb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e725c3  4d85db                  TEST R11,R11
00e725c6  7406                    JZ 0x00e725ce
00e725c8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e725cc  eb03                    JMP 0x00e725d1
00e725ce  4c89d8                  MOV RAX,R11
00e725d1  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e725d9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e725e1  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e725e9  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e725f1  488d0d98f3c700          LEA RCX,[0x1af1990]
00e725f8  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e72600  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e72608  e893d659ff              CALL 0x0040fca0
00e7260d  488d0d2c800c00          LEA RCX,[0xf3a640]
00e72614  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e7261c  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e72624  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e72629  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e72632  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e7263a  bb02000000              MOV EBX,0x2
00e7263f  31ff                    XOR EDI,EDI
00e72641  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e72649  41b806000000            MOV R8D,0x6
00e7264f  4d89c1                  MOV R9,R8
00e72652  31c9                    XOR ECX,ECX
00e72654  e86732c6ff              CALL 0x00ad58c0
00e72659  4889e7                  MOV RDI,RSP
00e7265c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e72664  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e72669  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7266e  e8412060ff              CALL 0x004746b4
00e72673  488b6d00                MOV RBP,qword ptr [RBP]
00e72677  e864910000              CALL 0x00e7b7e0
00e7267c  0f1f4000                NOP dword ptr [RAX]
00e72680  84c0                    TEST AL,AL
00e72682  0f85e6030000            JNZ 0x00e72a6e
00e72688  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e72690  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e72698  e8a3b7eaff              CALL 0x00d1de40
00e7269d  488dbc2498030000        LEA RDI,[RSP + 0x398]
00e726a5  488d7fd0                LEA RDI,[RDI + -0x30]
00e726a9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e726ae  488d6c24f0              LEA RBP,[RSP + -0x10]
00e726b3  e8c11c60ff              CALL 0x00474379
00e726b8  488b6d00                MOV RBP,qword ptr [RBP]
00e726bc  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e726c4  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e726cc  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e726d4  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e726dc  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e726e4  488b11                  MOV RDX,qword ptr [RCX]
00e726e7  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e726eb  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e726f3  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00e726fb  48c78424c803000001000000  MOV qword ptr [RSP + 0x3c8],0x1
00e72707  48c78424d803000000020000  MOV qword ptr [RSP + 0x3d8],0x200
00e72713  48c78424d003000000020000  MOV qword ptr [RSP + 0x3d0],0x200
00e7271f  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e72727  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e7272f  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e72737  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7273b  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e7273f  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e72743  4889e7                  MOV RDI,RSP
00e72746  488db42498030000        LEA RSI,[RSP + 0x398]
00e7274e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e72757  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e72760  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e72765  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7276a  e8531f60ff              CALL 0x004746c2
00e7276f  488b6d00                MOV RBP,qword ptr [RBP]
00e72773  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e7277b  4889ca                  MOV RDX,RCX
00e7277e  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e72786  ffd2                    CALL RDX
00e72788  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e72790  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e72798  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e727a0  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e727a8  4885f6                  TEST RSI,RSI
00e727ab  0f85c4000000            JNZ 0x00e72875
00e727b1  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e727b9  0f1f8000000000          NOP dword ptr [RAX]
00e727c0  4881fa98750000          CMP RDX,0x7598
00e727c7  747a                    JZ 0x00e72843
00e727c9  4881fa97750000          CMP RDX,0x7597
00e727d0  743f                    JZ 0x00e72811
00e727d2  4889f8                  MOV RAX,RDI
00e727d5  e8c6d459ff              CALL 0x0040fca0
00e727da  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e727e2  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e727e9  488d1dbc342900          LEA RBX,[0x1105cac]
00e727f0  488d3d497e0c00          LEA RDI,[0xf3a640]
00e727f7  4889c6                  MOV RSI,RAX
00e727fa  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e72802  4889ca                  MOV RDX,RCX
00e72805  b916000000              MOV ECX,0x16
00e7280a  ffd2                    CALL RDX
00e7280c  e948020000              JMP 0x00e72a59
00e72811  488b1d80fb3e01          MOV RBX,qword ptr [0x02262398]
00e72818  488d05a1ca1100          LEA RAX,[0xf8f2c0]
00e7281f  b9ee030000              MOV ECX,0x3ee
00e72824  e8173d5aff              CALL 0x00416540
00e72829  488b08                  MOV RCX,qword ptr [RAX]
00e7282c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e72830  b891010000              MOV EAX,0x191
00e72835  bbee030000              MOV EBX,0x3ee
00e7283a  4881c428040000          ADD RSP,0x428
00e72841  5d                      POP RBP
00e72842  c3                      RET
00e72843  488b1d4efb3e01          MOV RBX,qword ptr [0x02262398]
00e7284a  488d056fca1100          LEA RAX,[0xf8f2c0]
00e72851  b9ec030000              MOV ECX,0x3ec
00e72856  e8e53c5aff              CALL 0x00416540
00e7285b  488b08                  MOV RCX,qword ptr [RAX]
00e7285e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e72862  b891010000              MOV EAX,0x191
00e72867  bbec030000              MOV EBX,0x3ec
00e7286c  4881c428040000          ADD RSP,0x428
00e72873  5d                      POP RBP
00e72874  c3                      RET
00e72875  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e7287d  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e72885  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e7288d  488b051cfb3e01          MOV RAX,qword ptr [0x022623b0]
00e72894  f20f10054cf0c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e7289c  488b1d4df0c800          MOV RBX,qword ptr [0x01b018f0]
00e728a3  488b0d4ef0c800          MOV RCX,qword ptr [0x01b018f8]
00e728aa  488b3d4ff0c800          MOV RDI,qword ptr [0x01b01900]
00e728b1  488b3550f0c800          MOV RSI,qword ptr [0x01b01908]
00e728b8  4c8b0551f0c800          MOV R8,qword ptr [0x01b01910]
00e728bf  4c8b0d52f0c800          MOV R9,qword ptr [0x01b01918]
00e728c6  4c8b1553f0c800          MOV R10,qword ptr [0x01b01920]
00e728cd  e86e70e8ff              CALL 0x00cf9940
00e728d2  488d0587ce1900          LEA RAX,[0x100f760]
00e728d9  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e728e1  e8dad159ff              CALL 0x0040fac0
00e728e6  4889c3                  MOV RBX,RAX
00e728e9  488d0570ce1900          LEA RAX,[0x100f760]
00e728f0  e86bf36aff              CALL 0x00521c60
00e728f5  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e728fd  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e72905  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e7290d  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e72915  e84690eaff              CALL 0x00d1b960
00e7291a  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e72922  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e7292a  488d7fe0                LEA RDI,[RDI + -0x20]
00e7292e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e72937  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e72940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e72945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7294a  e83c1a60ff              CALL 0x0047438b
00e7294f  488b6d00                MOV RBP,qword ptr [RBP]
00e72953  488d15667b0c00          LEA RDX,[0xf3a4c0]
00e7295a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e72962  4c8d1da7f1c700          LEA R11,[0x1af1b10]
00e72969  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e72971  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e72979  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e72981  31c0                    XOR EAX,EAX
00e72983  e8786e5eff              CALL 0x00459800
00e72988  e893d359ff              CALL 0x0040fd20
00e7298d  488d152c7b0c00          LEA RDX,[0xf3a4c0]
00e72994  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e7299c  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e729a4  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e729ac  4c8d1dcdefc700          LEA R11,[0x1af1980]
00e729b3  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e729bb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e729c3  4d85db                  TEST R11,R11
00e729c6  7406                    JZ 0x00e729ce
00e729c8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e729cc  eb03                    JMP 0x00e729d1
00e729ce  4c89de                  MOV RSI,R11
00e729d1  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e729d9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e729e1  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e729e9  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e729f1  488d0d98efc700          LEA RCX,[0x1af1990]
00e729f8  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e72a00  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e72a08  e893d259ff              CALL 0x0040fca0
00e72a0d  488d0d2c7c0c00          LEA RCX,[0xf3a640]
00e72a14  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e72a1c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e72a24  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e72a29  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e72a32  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e72a3a  bb02000000              MOV EBX,0x2
00e72a3f  31c9                    XOR ECX,ECX
00e72a41  31ff                    XOR EDI,EDI
00e72a43  488db42428020000        LEA RSI,[RSP + 0x228]
00e72a4b  41b806000000            MOV R8D,0x6
00e72a51  4d89c1                  MOV R9,R8
00e72a54  e8672ec6ff              CALL 0x00ad58c0
00e72a59  b8c8000000              MOV EAX,0xc8
00e72a5e  31db                    XOR EBX,EBX
00e72a60  31c9                    XOR ECX,ECX
00e72a62  4889df                  MOV RDI,RBX
00e72a65  4881c428040000          ADD RSP,0x428
00e72a6c  5d                      POP RBP
00e72a6d  c3                      RET
00e72a6e  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e72a76  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e72a7e  488d05bb9d0d00          LEA RAX,[0xf4c840]
00e72a85  e8f6f859ff              CALL 0x00412380
00e72a8a  488d0d2f7a0c00          LEA RCX,[0xf3a4c0]
00e72a91  488908                  MOV qword ptr [RAX],RCX
00e72a94  488d0d15f0c700          LEA RCX,[0x1af1ab0]
00e72a9b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e72a9f  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e72aa7  4889c1                  MOV RCX,RAX
00e72aaa  bf01000000              MOV EDI,0x1
00e72aaf  4889fe                  MOV RSI,RDI
00e72ab2  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e72aba  e8e193eaff              CALL 0x00d1bea0
00e72abf  b890010000              MOV EAX,0x190
00e72ac4  bbe9030000              MOV EBX,0x3e9
00e72ac9  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e72ad1  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e72ad9  4881c428040000          ADD RSP,0x428
00e72ae0  5d                      POP RBP
00e72ae1  c3                      RET
00e72ae2  4883c220                ADD RDX,0x20
00e72ae6  48ffc0                  INC RAX
00e72ae9  4c39c0                  CMP RAX,R8
00e72aec  7d66                    JGE 0x00e72b54
00e72aee  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e72af2  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e72af6  75ea                    JNZ 0x00e72ae2
00e72af8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e72b00  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e72b08  488b1a                  MOV RBX,qword ptr [RDX]
00e72b0b  488b06                  MOV RAX,qword ptr [RSI]
00e72b0e  e86d4c59ff              CALL 0x00407780
00e72b13  84c0                    TEST AL,AL
00e72b15  7522                    JNZ 0x00e72b39
00e72b17  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e72b1f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e72b27  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e72b2f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e72b37  eba9                    JMP 0x00e72ae2
00e72b39  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e72b41  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e72b49  4839d1                  CMP RCX,RDX
00e72b4c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e72b54  0f8cfffaffff            JL 0x00e72659
00e72b5a  488d05bf970d00          LEA RAX,[0xf4c320]
00e72b61  e81af859ff              CALL 0x00412380
00e72b66  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e72b6e  488d0d4b790c00          LEA RCX,[0xf3a4c0]
00e72b75  488908                  MOV qword ptr [RAX],RCX
00e72b78  488d15b1eec700          LEA RDX,[0x1af1a30]
00e72b7f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e72b83  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e72b8b  488b1a                  MOV RBX,qword ptr [RDX]
00e72b8e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e72b92  4889d8                  MOV RAX,RBX
00e72b95  4889d3                  MOV RBX,RDX
00e72b98  e883d159ff              CALL 0x0040fd20
00e72b9d  488d0d1c790c00          LEA RCX,[0xf3a4c0]
00e72ba4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e72bac  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e72bb0  833d296a420100          CMP dword ptr [0x022995e0],0x0
00e72bb7  7410                    JZ 0x00e72bc9
00e72bb9  e8021160ff              CALL 0x00473cc0
00e72bbe  498903                  MOV qword ptr [R11],RAX
00e72bc1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e72bc5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e72bc9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e72bcd  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e72bd5  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e72bdd  4889d1                  MOV RCX,RDX
00e72be0  bf02000000              MOV EDI,0x2
00e72be5  4889fe                  MOV RSI,RDI
00e72be8  e8b392eaff              CALL 0x00d1bea0
00e72bed  b890010000              MOV EAX,0x190
00e72bf2  bbe9030000              MOV EBX,0x3e9
00e72bf7  488d0dc70d2a00          LEA RCX,[0x11139c5]
00e72bfe  bf20000000              MOV EDI,0x20
00e72c03  4881c428040000          ADD RSP,0x428
00e72c0a  5d                      POP RBP
00e72c0b  c3                      RET
00e72c0c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e72c11  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e72c16  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e72c1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e72c20  e8bbf15fff              CALL 0x00471de0
00e72c25  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e72c2a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e72c2f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e72c34  e927f2ffff              JMP 0x00e71e60
