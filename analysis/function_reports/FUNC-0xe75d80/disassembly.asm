// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesColor
// function_id: FUNC-0xe75d80
// entry: 0xe75d80  body_end(excl): 0xe76db8
// instructions: 724

00e75d80  4c8da42438faffff        LEA R12,[RSP + -0x5c8]
00e75d88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e75d8c  0f86fa0f0000            JBE 0x00e76d8c
00e75d92  55                      PUSH RBP
00e75d93  4889e5                  MOV RBP,RSP
00e75d96  4881ec40060000          SUB RSP,0x640
00e75d9d  4889842450060000        MOV qword ptr [RSP + 0x650],RAX
00e75da5  48899c2458060000        MOV qword ptr [RSP + 0x658],RBX
00e75dad  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e75db5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e75dbc  4889c8                  MOV RAX,RCX
00e75dbf  90                      NOP
00e75dc0  ffd2                    CALL RDX
00e75dc2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e75dc7  7508                    JNZ 0x00e75dd1
00e75dc9  31c9                    XOR ECX,ECX
00e75dcb  31db                    XOR EBX,EBX
00e75dcd  31c0                    XOR EAX,EAX
00e75dcf  eb42                    JMP 0x00e75e13
00e75dd1  488b8c2458060000        MOV RCX,qword ptr [RSP + 0x658]
00e75dd9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e75de0  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e75de8  ffd2                    CALL RDX
00e75dea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e75dee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e75df2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e75dfa  488d059ffc1200          LEA RAX,[0xfa5aa0]
00e75e01  e87aa059ff              CALL 0x0040fe80
00e75e06  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e75e0e  e80dbd60ff              CALL 0x00481b20
00e75e13  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e75e1b  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e75e23  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e75e2b  488b942458060000        MOV RDX,qword ptr [RSP + 0x658]
00e75e33  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e75e3a  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e75e42  ffd6                    CALL RSI
00e75e44  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e75e4c  488d058d491900          LEA RAX,[0x100a7e0]
00e75e53  e828c559ff              CALL 0x00412380
00e75e58  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e75e60  48894808                MOV qword ptr [RAX + 0x8],RCX
00e75e64  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e75e6c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e75e70  833d6937420100          CMP dword ptr [0x022995e0],0x0
00e75e77  750a                    JNZ 0x00e75e83
00e75e79  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e75e81  eb10                    JMP 0x00e75e93
00e75e83  e818de5fff              CALL 0x00473ca0
00e75e88  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e75e90  498933                  MOV qword ptr [R11],RSI
00e75e93  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e75e9b  488930                  MOV qword ptr [RAX],RSI
00e75e9e  488d1dfb0bc800          LEA RBX,[0x1af6aa0]
00e75ea5  4889c1                  MOV RCX,RAX
00e75ea8  488d05f1001300          LEA RAX,[0xfa5fa0]
00e75eaf  e8cca059ff              CALL 0x0040ff80
00e75eb4  4885c0                  TEST RAX,RAX
00e75eb7  7445                    JZ 0x00e75efe
00e75eb9  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e75ec2  488d0dd70bc800          LEA RCX,[0x1af6aa0]
00e75ec9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e75ed1  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e75ed9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e75ee1  488d05f83f1900          LEA RAX,[0x1009ee0]
00e75ee8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e75ef0  e8cb9b59ff              CALL 0x0040fac0
00e75ef5  488d0d9c54c800          LEA RCX,[0x1afb398]
00e75efc  eb43                    JMP 0x00e75f41
00e75efe  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e75f07  488d0d920bc800          LEA RCX,[0x1af6aa0]
00e75f0e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e75f16  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e75f1e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e75f26  488d05536b1800          LEA RAX,[0xffca80]
00e75f2d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e75f35  e8869b59ff              CALL 0x0040fac0
00e75f3a  488d0d7f54c800          LEA RCX,[0x1afb3c0]
00e75f41  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e75f49  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e75f4d  833d8c36420100          CMP dword ptr [0x022995e0],0x0
00e75f54  7410                    JZ 0x00e75f66
00e75f56  e865dd5fff              CALL 0x00473cc0
00e75f5b  498903                  MOV qword ptr [R11],RAX
00e75f5e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e75f62  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e75f66  48894248                MOV qword ptr [RDX + 0x48],RAX
00e75f6a  488d050fa82100          LEA RAX,[0x1090780]
00e75f71  e80ac459ff              CALL 0x00412380
00e75f76  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e75f7e  488b8c2458060000        MOV RCX,qword ptr [RSP + 0x658]
00e75f86  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e75f8d  488d1d0cfc0900          LEA RBX,[0xf15ba0]
00e75f94  4889c6                  MOV RSI,RAX
00e75f97  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e75f9f  4889f1                  MOV RCX,RSI
00e75fa2  ffd2                    CALL RDX
00e75fa4  4885c0                  TEST RAX,RAX
00e75fa7  0f841e010000            JZ 0x00e760cb
00e75fad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e75fb1  4889d8                  MOV RAX,RBX
00e75fb4  ffd1                    CALL RCX
00e75fb6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e75fbe  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e75fc6  488b8c2458060000        MOV RCX,qword ptr [RSP + 0x658]
00e75fce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e75fd5  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e75fdd  ffd2                    CALL RDX
00e75fdf  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e75fe7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e75fef  488d052a630d00          LEA RAX,[0xf4c320]
00e75ff6  e885c359ff              CALL 0x00412380
00e75ffb  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e76003  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e7600b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e76013  e8089d59ff              CALL 0x0040fd20
00e76018  488d0da1440c00          LEA RCX,[0xf3a4c0]
00e7601f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e76027  48890a                  MOV qword ptr [RDX],RCX
00e7602a  833daf35420100          CMP dword ptr [0x022995e0],0x0
00e76031  7410                    JZ 0x00e76043
00e76033  e888dc5fff              CALL 0x00473cc0
00e76038  498903                  MOV qword ptr [R11],RAX
00e7603b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7603f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e76043  48894208                MOV qword ptr [RDX + 0x8],RAX
00e76047  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e7604f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e76057  e8c49c59ff              CALL 0x0040fd20
00e7605c  488d0d5d440c00          LEA RCX,[0xf3a4c0]
00e76063  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e7606b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7606f  833d6a35420100          CMP dword ptr [0x022995e0],0x0
00e76076  7410                    JZ 0x00e76088
00e76078  e843dc5fff              CALL 0x00473cc0
00e7607d  498903                  MOV qword ptr [R11],RAX
00e76080  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e76084  4d894308                MOV qword ptr [R11 + 0x8],R8
00e76088  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7608c  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76094  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e7609c  4889d1                  MOV RCX,RDX
00e7609f  bf02000000              MOV EDI,0x2
00e760a4  4889fe                  MOV RSI,RDI
00e760a7  e8f45deaff              CALL 0x00d1bea0
00e760ac  b890010000              MOV EAX,0x190
00e760b1  bbe9030000              MOV EBX,0x3e9
00e760b6  488d0d1f392a00          LEA RCX,[0x11199dc]
00e760bd  bf24000000              MOV EDI,0x24
00e760c2  4881c440060000          ADD RSP,0x640
00e760c9  5d                      POP RBP
00e760ca  c3                      RET
00e760cb  488b8c2458060000        MOV RCX,qword ptr [RSP + 0x658]
00e760d3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e760da  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e760e2  ffd2                    CALL RDX
00e760e4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e760ec  488d05ed461900          LEA RAX,[0x100a7e0]
00e760f3  e888c259ff              CALL 0x00412380
00e760f8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e76100  48894808                MOV qword ptr [RAX + 0x8],RCX
00e76104  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7610c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e76110  833dc934420100          CMP dword ptr [0x022995e0],0x0
00e76117  750a                    JNZ 0x00e76123
00e76119  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e76121  eb10                    JMP 0x00e76133
00e76123  e878db5fff              CALL 0x00473ca0
00e76128  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e76130  498913                  MOV qword ptr [R11],RDX
00e76133  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7613b  488910                  MOV qword ptr [RAX],RDX
00e7613e  488d1d5b09c800          LEA RBX,[0x1af6aa0]
00e76145  4889c1                  MOV RCX,RAX
00e76148  488d0551fe1200          LEA RAX,[0xfa5fa0]
00e7614f  e82c9e59ff              CALL 0x0040ff80
00e76154  4885c0                  TEST RAX,RAX
00e76157  743c                    JZ 0x00e76195
00e76159  488d0d4009c800          LEA RCX,[0x1af6aa0]
00e76160  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e76168  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e76170  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e76178  488d05613d1900          LEA RAX,[0x1009ee0]
00e7617f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e76187  e8349959ff              CALL 0x0040fac0
00e7618c  488d0d0552c800          LEA RCX,[0x1afb398]
00e76193  eb3a                    JMP 0x00e761cf
00e76195  488d0d0409c800          LEA RCX,[0x1af6aa0]
00e7619c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e761a4  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e761ac  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e761b4  488d05c5681800          LEA RAX,[0xffca80]
00e761bb  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e761c3  e8f89859ff              CALL 0x0040fac0
00e761c8  488d0df151c800          LEA RCX,[0x1afb3c0]
00e761cf  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e761d7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e761db  833dfe33420100          CMP dword ptr [0x022995e0],0x0
00e761e2  7410                    JZ 0x00e761f4
00e761e4  e8d7da5fff              CALL 0x00473cc0
00e761e9  498903                  MOV qword ptr [R11],RAX
00e761ec  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e761f0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e761f4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e761f8  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76200  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e76208  e81349eaff              CALL 0x00d1ab20
00e7620d  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e76215  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e7621d  440f11bc24f8030000      MOVUPS xmmword ptr [RSP + 0x3f8],XMM15
00e76226  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e7622e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e76237  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e76240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e76245  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7624a  e833e15fff              CALL 0x00474382
00e7624f  488b6d00                MOV RBP,qword ptr [RBP]
00e76253  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00e7625b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7625f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e76263  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e76267  4889c7                  MOV RDI,RAX
00e7626a  4889f0                  MOV RAX,RSI
00e7626d  4889de                  MOV RSI,RBX
00e76270  488b9c2458060000        MOV RBX,qword ptr [RSP + 0x658]
00e76278  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00e76280  ffd2                    CALL RDX
00e76282  488b1424                MOV RDX,qword ptr [RSP]
00e76286  48899424f8030000        MOV qword ptr [RSP + 0x3f8],RDX
00e7628e  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e76296  488d742408              LEA RSI,[RSP + 0x8]
00e7629b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e762a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e762a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e762aa  e821e45fff              CALL 0x004746d0
00e762af  488b6d00                MOV RBP,qword ptr [RBP]
00e762b3  488b9424f8030000        MOV RDX,qword ptr [RSP + 0x3f8]
00e762bb  4889942470030000        MOV qword ptr [RSP + 0x370],RDX
00e762c3  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e762cb  488db42400040000        LEA RSI,[RSP + 0x400]
00e762d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e762dc  0f1f4000                NOP dword ptr [RAX]
00e762e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e762e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e762ea  e8e1e35fff              CALL 0x004746d0
00e762ef  488b6d00                MOV RBP,qword ptr [RBP]
00e762f3  4885c0                  TEST RAX,RAX
00e762f6  0f859d000000            JNZ 0x00e76399
00e762fc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e76304  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00e76309  751f                    JNZ 0x00e7632a
00e7630b  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e76313  4c8b8424a8030000        MOV R8,qword ptr [RSP + 0x3a8]
00e7631b  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e76323  31c0                    XOR EAX,EAX
00e76325  e93f090000              JMP 0x00e76c69
00e7632a  488d05ef5f0d00          LEA RAX,[0xf4c320]
00e76331  e84ac059ff              CALL 0x00412380
00e76336  488d0d83410c00          LEA RCX,[0xf3a4c0]
00e7633d  488908                  MOV qword ptr [RAX],RCX
00e76340  488d15c9b6c700          LEA RDX,[0x1af1a10]
00e76347  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7634b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7634f  488d0daab7c700          LEA RCX,[0x1af1b00]
00e76356  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7635a  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e76362  4889c1                  MOV RCX,RAX
00e76365  bf02000000              MOV EDI,0x2
00e7636a  4889fe                  MOV RSI,RDI
00e7636d  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76375  e8265beaff              CALL 0x00d1bea0
00e7637a  b890010000              MOV EAX,0x190
00e7637f  bbe9030000              MOV EBX,0x3e9
00e76384  488d0d584e2900          LEA RCX,[0x110b1e3]
00e7638b  bf1a000000              MOV EDI,0x1a
00e76390  4881c440060000          ADD RSP,0x640
00e76397  5d                      POP RBP
00e76398  c3                      RET
00e76399  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e763a1  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e763a9  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e763b1  488b05f8bf3e01          MOV RAX,qword ptr [0x022623b0]
00e763b8  f20f100568b4c800        MOVSD XMM0,qword ptr [0x01b01828]
00e763c0  488b1d69b4c800          MOV RBX,qword ptr [0x01b01830]
00e763c7  488b0d6ab4c800          MOV RCX,qword ptr [0x01b01838]
00e763ce  488b3d6bb4c800          MOV RDI,qword ptr [0x01b01840]
00e763d5  488b356cb4c800          MOV RSI,qword ptr [0x01b01848]
00e763dc  4c8b056db4c800          MOV R8,qword ptr [0x01b01850]
00e763e3  4c8b0d6eb4c800          MOV R9,qword ptr [0x01b01858]
00e763ea  4c8b156fb4c800          MOV R10,qword ptr [0x01b01860]
00e763f1  e84a35e8ff              CALL 0x00cf9940
00e763f6  488d0523c21c00          LEA RAX,[0x1042620]
00e763fd  488d9c2470030000        LEA RBX,[RSP + 0x370]
00e76405  e8b69659ff              CALL 0x0040fac0
00e7640a  4889c3                  MOV RBX,RAX
00e7640d  488d050cc21c00          LEA RAX,[0x1042620]
00e76414  e847b86aff              CALL 0x00521c60
00e76419  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e76421  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e76429  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76431  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e76439  e82255eaff              CALL 0x00d1b960
00e7643e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e76446  488dbc2488020000        LEA RDI,[RSP + 0x288]
00e7644e  488d7fe0                LEA RDI,[RDI + -0x20]
00e76452  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7645b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e76460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e76465  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7646a  e81cdf5fff              CALL 0x0047438b
00e7646f  488b6d00                MOV RBP,qword ptr [RBP]
00e76473  488d1546400c00          LEA RDX,[0xf3a4c0]
00e7647a  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e76482  4c8d1dd7b4c700          LEA R11,[0x1af1960]
00e76489  4c899c2490020000        MOV qword ptr [RSP + 0x290],R11
00e76491  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e76499  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e764a1  31c0                    XOR EAX,EAX
00e764a3  e858335eff              CALL 0x00459800
00e764a8  e8739859ff              CALL 0x0040fd20
00e764ad  488d150c400c00          LEA RDX,[0xf3a4c0]
00e764b4  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e764bc  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00e764c4  48899424a8020000        MOV qword ptr [RSP + 0x2a8],RDX
00e764cc  4c8d1dadb4c700          LEA R11,[0x1af1980]
00e764d3  4c899c24b0020000        MOV qword ptr [RSP + 0x2b0],R11
00e764db  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e764e3  4d85db                  TEST R11,R11
00e764e6  7406                    JZ 0x00e764ee
00e764e8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e764ec  eb03                    JMP 0x00e764f1
00e764ee  4c89d8                  MOV RAX,R11
00e764f1  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e764f9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e76501  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e76509  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00e76511  488d0d78b4c700          LEA RCX,[0x1af1990]
00e76518  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e76520  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e76528  e8739759ff              CALL 0x0040fca0
00e7652d  488d0d0c410c00          LEA RCX,[0xf3a640]
00e76534  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e7653c  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e76544  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e76549  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e76552  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e7655a  bb02000000              MOV EBX,0x2
00e7655f  31ff                    XOR EDI,EDI
00e76561  488db42488020000        LEA RSI,[RSP + 0x288]
00e76569  41b806000000            MOV R8D,0x6
00e7656f  4d89c1                  MOV R9,R8
00e76572  31c9                    XOR ECX,ECX
00e76574  e847f3c5ff              CALL 0x00ad58c0
00e76579  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e76581  488b0e                  MOV RCX,qword ptr [RSI]
00e76584  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e7658c  488d4e08                LEA RCX,[RSI + 0x8]
00e76590  488dbc24f0020000        LEA RDI,[RSP + 0x2f0]
00e76598  4889f0                  MOV RAX,RSI
00e7659b  4889ce                  MOV RSI,RCX
00e7659e  6690                    NOP
00e765a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e765a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e765aa  e821e15fff              CALL 0x004746d0
00e765af  488b6d00                MOV RBP,qword ptr [RBP]
00e765b3  4883bc241003000000      CMP qword ptr [RSP + 0x310],0x0
00e765bc  0f1f4000                NOP dword ptr [RAX]
00e765c0  0f84ea000000            JZ 0x00e766b0
00e765c6  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e765cf  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00e765d8  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00e765e1  440f11bc24a8050000      MOVUPS xmmword ptr [RSP + 0x5a8],XMM15
00e765ea  488dbc24b0050000        LEA RDI,[RSP + 0x5b0]
00e765f2  488d7fd0                LEA RDI,[RDI + -0x30]
00e765f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e765ff  90                      NOP
00e76600  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e76605  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7660a  e86add5fff              CALL 0x00474379
00e7660f  488b6d00                MOV RBP,qword ptr [RBP]
00e76613  488d8424a8050000        LEA RAX,[RSP + 0x5a8]
00e7661b  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e76623  e8d83f5eff              CALL 0x0045a600
00e76628  89842404020000          MOV dword ptr [RSP + 0x204],EAX
00e7662f  488d056a5e1100          LEA RAX,[0xf8c4a0]
00e76636  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00e7663e  488d0d223f2700          LEA RCX,[0x10ea567]
00e76645  bf04000000              MOV EDI,0x4
00e7664a  e811185aff              CALL 0x00417e60
00e7664f  c60001                  MOV byte ptr [RAX],0x1
00e76652  488d05475e1100          LEA RAX,[0xf8c4a0]
00e76659  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00e76661  488d0d3ff02700          LEA RCX,[0x10f56a7]
00e76668  bf08000000              MOV EDI,0x8
00e7666d  e8ee175aff              CALL 0x00417e60
00e76672  c60001                  MOV byte ptr [RAX],0x1
00e76675  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e7667d  488b08                  MOV RCX,qword ptr [RAX]
00e76680  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e76684  488d05155e1100          LEA RAX,[0xf8c4a0]
00e7668b  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00e76693  e8e8135aff              CALL 0x00417a80
00e76698  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e766a0  84db                    TEST BL,BL
00e766a2  0f84fc000000            JZ 0x00e767a4
00e766a8  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e766b0  4883bc242003000000      CMP qword ptr [RSP + 0x320],0x0
00e766b9  0f84c2000000            JZ 0x00e76781
00e766bf  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e766c8  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e766d1  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e766da  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00e766e3  488dbc2418050000        LEA RDI,[RSP + 0x518]
00e766eb  488d7fd0                LEA RDI,[RDI + -0x30]
00e766ef  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e766f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e76700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e76705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7670a  e86adc5fff              CALL 0x00474379
00e7670f  488b6d00                MOV RBP,qword ptr [RBP]
00e76713  488d842410050000        LEA RAX,[RSP + 0x510]
00e7671b  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e76723  e8d83e5eff              CALL 0x0045a600
00e76728  898424d4010000          MOV dword ptr [RSP + 0x1d4],EAX
00e7672f  488d056a5d1100          LEA RAX,[0xf8c4a0]
00e76736  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e7673e  488d0de5bd2700          LEA RCX,[0x10f252a]
00e76745  bf06000000              MOV EDI,0x6
00e7674a  e811175aff              CALL 0x00417e60
00e7674f  c60001                  MOV byte ptr [RAX],0x1
00e76752  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e7675a  488b08                  MOV RCX,qword ptr [RAX]
00e7675d  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e76761  488d05385d1100          LEA RAX,[0xf8c4a0]
00e76768  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e76770  e80b135aff              CALL 0x00417a80
00e76775  84db                    TEST BL,BL
00e76777  7410                    JZ 0x00e76789
00e76779  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e76781  31c9                    XOR ECX,ECX
00e76783  31d2                    XOR EDX,EDX
00e76785  31db                    XOR EBX,EBX
00e76787  eb37                    JMP 0x00e767c0
00e76789  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e76791  b901000000              MOV ECX,0x1
00e76796  ba16000000              MOV EDX,0x16
00e7679b  488d1d8ef52800          LEA RBX,[0x1105d30]
00e767a2  eb1c                    JMP 0x00e767c0
00e767a4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e767ac  b901000000              MOV ECX,0x1
00e767b1  ba16000000              MOV EDX,0x16
00e767b6  488d1d5df52800          LEA RBX,[0x1105d1a]
00e767bd  0f1f00                  NOP dword ptr [RAX]
00e767c0  84c9                    TEST CL,CL
00e767c2  0f8526040000            JNZ 0x00e76bee
00e767c8  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e767d0  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e767d8  e86376eaff              CALL 0x00d1de40
00e767dd  488dbc2480040000        LEA RDI,[RSP + 0x480]
00e767e5  488d7fd0                LEA RDI,[RDI + -0x30]
00e767e9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e767ee  488d6c24f0              LEA RBP,[RSP + -0x10]
00e767f3  e881db5fff              CALL 0x00474379
00e767f8  488b6d00                MOV RBP,qword ptr [RBP]
00e767fc  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e76804  48898c2480040000        MOV qword ptr [RSP + 0x480],RCX
00e7680c  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e76814  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00e7681c  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e76824  488b11                  MOV RDX,qword ptr [RCX]
00e76827  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e7682b  4889942490040000        MOV qword ptr [RSP + 0x490],RDX
00e76833  48898c2498040000        MOV qword ptr [RSP + 0x498],RCX
00e7683b  48c78424b004000001000000  MOV qword ptr [RSP + 0x4b0],0x1
00e76847  48c78424c004000000020000  MOV qword ptr [RSP + 0x4c0],0x200
00e76853  48c78424b804000000020000  MOV qword ptr [RSP + 0x4b8],0x200
00e7685f  48898424e8040000        MOV qword ptr [RSP + 0x4e8],RAX
00e76867  48899c24f0040000        MOV qword ptr [RSP + 0x4f0],RBX
00e7686f  4883bc24980400000b      CMP qword ptr [RSP + 0x498],0xb
00e76878  7540                    JNZ 0x00e768ba
00e7687a  488b942490040000        MOV RDX,qword ptr [RSP + 0x490]
00e76882  49b833363043565f5330    MOV R8,0x30535f5643303633
00e7688c  4c3902                  CMP qword ptr [RDX],R8
00e7688f  7529                    JNZ 0x00e768ba
00e76891  66817a085f56            CMP word ptr [RDX + 0x8],0x565f
00e76897  7521                    JNZ 0x00e768ba
00e76899  807a0a35                CMP byte ptr [RDX + 0xa],0x35
00e7689d  751b                    JNZ 0x00e768ba
00e7689f  488d157b242800          LEA RDX,[0x10f8d21]
00e768a6  4889942490040000        MOV qword ptr [RSP + 0x490],RDX
00e768ae  48c78424980400000b000000  MOV qword ptr [RSP + 0x498],0xb
00e768ba  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00e768c2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e768c6  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e768ca  498b5038                MOV RDX,qword ptr [R8 + 0x38]
00e768ce  4889e7                  MOV RDI,RSP
00e768d1  488db42480040000        LEA RSI,[RSP + 0x480]
00e768d9  0f1f8000000000          NOP dword ptr [RAX]
00e768e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e768e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e768ea  e8d3dd5fff              CALL 0x004746c2
00e768ef  488b6d00                MOV RBP,qword ptr [RBP]
00e768f3  488b9c2458060000        MOV RBX,qword ptr [RSP + 0x658]
00e768fb  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00e76903  ffd2                    CALL RDX
00e76905  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e7690d  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e76915  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e7691d  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e76925  4885f6                  TEST RSI,RSI
00e76928  0f85cb000000            JNZ 0x00e769f9
00e7692e  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e76936  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7693f  90                      NOP
00e76940  4881fa98750000          CMP RDX,0x7598
00e76947  0f847a000000            JZ 0x00e769c7
00e7694d  4881fa97750000          CMP RDX,0x7597
00e76954  743f                    JZ 0x00e76995
00e76956  4889f8                  MOV RAX,RDI
00e76959  e8429359ff              CALL 0x0040fca0
00e7695e  488b8c2458060000        MOV RCX,qword ptr [RSP + 0x658]
00e76966  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e7696d  488d1d38f32800          LEA RBX,[0x1105cac]
00e76974  488d3dc53c0c00          LEA RDI,[0xf3a640]
00e7697b  4889c6                  MOV RSI,RAX
00e7697e  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e76986  4889ca                  MOV RDX,RCX
00e76989  b916000000              MOV ECX,0x16
00e7698e  ffd2                    CALL RDX
00e76990  e944020000              JMP 0x00e76bd9
00e76995  488b1dfcb93e01          MOV RBX,qword ptr [0x02262398]
00e7699c  488d051d891100          LEA RAX,[0xf8f2c0]
00e769a3  b9ee030000              MOV ECX,0x3ee
00e769a8  e893fb59ff              CALL 0x00416540
00e769ad  488b08                  MOV RCX,qword ptr [RAX]
00e769b0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e769b4  b891010000              MOV EAX,0x191
00e769b9  bbee030000              MOV EBX,0x3ee
00e769be  4881c440060000          ADD RSP,0x640
00e769c5  5d                      POP RBP
00e769c6  c3                      RET
00e769c7  488b1dcab93e01          MOV RBX,qword ptr [0x02262398]
00e769ce  488d05eb881100          LEA RAX,[0xf8f2c0]
00e769d5  b9ec030000              MOV ECX,0x3ec
00e769da  e861fb59ff              CALL 0x00416540
00e769df  488b08                  MOV RCX,qword ptr [RAX]
00e769e2  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e769e6  b891010000              MOV EAX,0x191
00e769eb  bbec030000              MOV EBX,0x3ec
00e769f0  4881c440060000          ADD RSP,0x640
00e769f7  5d                      POP RBP
00e769f8  c3                      RET
00e769f9  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e76a01  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e76a09  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e76a11  488b0598b93e01          MOV RAX,qword ptr [0x022623b0]
00e76a18  f20f1005c8aec800        MOVSD XMM0,qword ptr [0x01b018e8]
00e76a20  488b1dc9aec800          MOV RBX,qword ptr [0x01b018f0]
00e76a27  488b0dcaaec800          MOV RCX,qword ptr [0x01b018f8]
00e76a2e  488b3dcbaec800          MOV RDI,qword ptr [0x01b01900]
00e76a35  488b35ccaec800          MOV RSI,qword ptr [0x01b01908]
00e76a3c  4c8b05cdaec800          MOV R8,qword ptr [0x01b01910]
00e76a43  4c8b0dceaec800          MOV R9,qword ptr [0x01b01918]
00e76a4a  4c8b15cfaec800          MOV R10,qword ptr [0x01b01920]
00e76a51  e8ea2ee8ff              CALL 0x00cf9940
00e76a56  488d05038d1900          LEA RAX,[0x100f760]
00e76a5d  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e76a65  e8569059ff              CALL 0x0040fac0
00e76a6a  4889c3                  MOV RBX,RAX
00e76a6d  488d05ec8c1900          LEA RAX,[0x100f760]
00e76a74  e8e7b16aff              CALL 0x00521c60
00e76a79  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e76a81  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e76a89  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76a91  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e76a99  e8c24eeaff              CALL 0x00d1b960
00e76a9e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e76aa6  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e76aae  488d7fe0                LEA RDI,[RDI + -0x20]
00e76ab2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e76abb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e76ac0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e76ac5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e76aca  e8bcd85fff              CALL 0x0047438b
00e76acf  488b6d00                MOV RBP,qword ptr [RBP]
00e76ad3  488d15e6390c00          LEA RDX,[0xf3a4c0]
00e76ada  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e76ae2  4c8d1d27b0c700          LEA R11,[0x1af1b10]
00e76ae9  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e76af1  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e76af9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e76b01  31c0                    XOR EAX,EAX
00e76b03  e8f82c5eff              CALL 0x00459800
00e76b08  e8139259ff              CALL 0x0040fd20
00e76b0d  488d15ac390c00          LEA RDX,[0xf3a4c0]
00e76b14  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e76b1c  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e76b24  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e76b2c  4c8d1d4daec700          LEA R11,[0x1af1980]
00e76b33  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e76b3b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e76b43  4d85db                  TEST R11,R11
00e76b46  7406                    JZ 0x00e76b4e
00e76b48  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e76b4c  eb03                    JMP 0x00e76b51
00e76b4e  4c89de                  MOV RSI,R11
00e76b51  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e76b59  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e76b61  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e76b69  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e76b71  488d0d18aec700          LEA RCX,[0x1af1990]
00e76b78  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e76b80  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e76b88  e8139159ff              CALL 0x0040fca0
00e76b8d  488d0dac3a0c00          LEA RCX,[0xf3a640]
00e76b94  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e76b9c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e76ba4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e76ba9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e76bb2  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e76bba  bb02000000              MOV EBX,0x2
00e76bbf  31c9                    XOR ECX,ECX
00e76bc1  31ff                    XOR EDI,EDI
00e76bc3  488db42428020000        LEA RSI,[RSP + 0x228]
00e76bcb  41b806000000            MOV R8D,0x6
00e76bd1  4d89c1                  MOV R9,R8
00e76bd4  e8e7ecc5ff              CALL 0x00ad58c0
00e76bd9  b8c8000000              MOV EAX,0xc8
00e76bde  31db                    XOR EBX,EBX
00e76be0  31c9                    XOR ECX,ECX
00e76be2  4889df                  MOV RDI,RBX
00e76be5  4881c440060000          ADD RSP,0x640
00e76bec  5d                      POP RBP
00e76bed  c3                      RET
00e76bee  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e76bf6  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e76bfe  488d053b5c0d00          LEA RAX,[0xf4c840]
00e76c05  e876b759ff              CALL 0x00412380
00e76c0a  488d0daf380c00          LEA RCX,[0xf3a4c0]
00e76c11  488908                  MOV qword ptr [RAX],RCX
00e76c14  488d0d95aec700          LEA RCX,[0x1af1ab0]
00e76c1b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e76c1f  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e76c27  4889c1                  MOV RCX,RAX
00e76c2a  bf01000000              MOV EDI,0x1
00e76c2f  4889fe                  MOV RSI,RDI
00e76c32  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76c3a  e86152eaff              CALL 0x00d1bea0
00e76c3f  b890010000              MOV EAX,0x190
00e76c44  bbe9030000              MOV EBX,0x3e9
00e76c49  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e76c51  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e76c59  4881c440060000          ADD RSP,0x640
00e76c60  5d                      POP RBP
00e76c61  c3                      RET
00e76c62  4883c220                ADD RDX,0x20
00e76c66  48ffc0                  INC RAX
00e76c69  4c39c0                  CMP RAX,R8
00e76c6c  7d66                    JGE 0x00e76cd4
00e76c6e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e76c72  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e76c76  75ea                    JNZ 0x00e76c62
00e76c78  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e76c80  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e76c88  488b1a                  MOV RBX,qword ptr [RDX]
00e76c8b  488b06                  MOV RAX,qword ptr [RSI]
00e76c8e  e8ed0a59ff              CALL 0x00407780
00e76c93  84c0                    TEST AL,AL
00e76c95  7522                    JNZ 0x00e76cb9
00e76c97  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e76c9f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e76ca7  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e76caf  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e76cb7  eba9                    JMP 0x00e76c62
00e76cb9  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e76cc1  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e76cc9  4839d1                  CMP RCX,RDX
00e76ccc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e76cd4  0f8c9ff8ffff            JL 0x00e76579
00e76cda  488d053f560d00          LEA RAX,[0xf4c320]
00e76ce1  e89ab659ff              CALL 0x00412380
00e76ce6  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e76cee  488d0dcb370c00          LEA RCX,[0xf3a4c0]
00e76cf5  488908                  MOV qword ptr [RAX],RCX
00e76cf8  488d1531adc700          LEA RDX,[0x1af1a30]
00e76cff  48895008                MOV qword ptr [RAX + 0x8],RDX
00e76d03  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e76d0b  488b1a                  MOV RBX,qword ptr [RDX]
00e76d0e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e76d12  4889d8                  MOV RAX,RBX
00e76d15  4889d3                  MOV RBX,RDX
00e76d18  e8039059ff              CALL 0x0040fd20
00e76d1d  488d0d9c370c00          LEA RCX,[0xf3a4c0]
00e76d24  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e76d2c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e76d30  833da928420100          CMP dword ptr [0x022995e0],0x0
00e76d37  7410                    JZ 0x00e76d49
00e76d39  e882cf5fff              CALL 0x00473cc0
00e76d3e  498903                  MOV qword ptr [R11],RAX
00e76d41  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e76d45  4d894308                MOV qword ptr [R11 + 0x8],R8
00e76d49  48894218                MOV qword ptr [RDX + 0x18],RAX
00e76d4d  488b842458060000        MOV RAX,qword ptr [RSP + 0x658]
00e76d55  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e76d5d  4889d1                  MOV RCX,RDX
00e76d60  bf02000000              MOV EDI,0x2
00e76d65  4889fe                  MOV RSI,RDI
00e76d68  e83351eaff              CALL 0x00d1bea0
00e76d6d  b890010000              MOV EAX,0x190
00e76d72  bbe9030000              MOV EBX,0x3e9
00e76d77  488d0d47cc2900          LEA RCX,[0x11139c5]
00e76d7e  bf20000000              MOV EDI,0x20
00e76d83  4881c440060000          ADD RSP,0x640
00e76d8a  5d                      POP RBP
00e76d8b  c3                      RET
00e76d8c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e76d91  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e76d96  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e76d9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e76da0  e83bb05fff              CALL 0x00471de0
00e76da5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e76daa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e76daf  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e76db4  e9c7efffff              JMP 0x00e75d80
