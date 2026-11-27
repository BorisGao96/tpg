// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesOcr
// function_id: FUNC-0xe76dc0
// entry: 0xe76dc0  body_end(excl): 0xe77ae5
// instructions: 589

00e76dc0  4c8da42460fcffff        LEA R12,[RSP + -0x3a0]
00e76dc8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e76dcc  0f86ec0c0000            JBE 0x00e77abe
00e76dd2  55                      PUSH RBP
00e76dd3  4889e5                  MOV RBP,RSP
00e76dd6  4881ec18040000          SUB RSP,0x418
00e76ddd  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e76de5  48899c2430040000        MOV qword ptr [RSP + 0x430],RBX
00e76ded  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00e76df5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e76dfc  4889c8                  MOV RAX,RCX
00e76dff  90                      NOP
00e76e00  ffd2                    CALL RDX
00e76e02  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e76e07  7508                    JNZ 0x00e76e11
00e76e09  31c9                    XOR ECX,ECX
00e76e0b  31db                    XOR EBX,EBX
00e76e0d  31c0                    XOR EAX,EAX
00e76e0f  eb42                    JMP 0x00e76e53
00e76e11  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e76e19  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e76e20  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e76e28  ffd2                    CALL RDX
00e76e2a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e76e2e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e76e32  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e76e3a  488d055fec1200          LEA RAX,[0xfa5aa0]
00e76e41  e83a9059ff              CALL 0x0040fe80
00e76e46  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e76e4e  e8cdac60ff              CALL 0x00481b20
00e76e53  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e76e5b  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e76e63  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e76e6b  488b942430040000        MOV RDX,qword ptr [RSP + 0x430]
00e76e73  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e76e7a  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e76e82  ffd6                    CALL RSI
00e76e84  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e76e8c  488d054d391900          LEA RAX,[0x100a7e0]
00e76e93  e8e8b459ff              CALL 0x00412380
00e76e98  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e76ea0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e76ea4  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e76eac  48895010                MOV qword ptr [RAX + 0x10],RDX
00e76eb0  833d2927420100          CMP dword ptr [0x022995e0],0x0
00e76eb7  750a                    JNZ 0x00e76ec3
00e76eb9  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e76ec1  eb10                    JMP 0x00e76ed3
00e76ec3  e8d8cd5fff              CALL 0x00473ca0
00e76ec8  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e76ed0  498933                  MOV qword ptr [R11],RSI
00e76ed3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e76edb  488930                  MOV qword ptr [RAX],RSI
00e76ede  488d1dbbfbc700          LEA RBX,[0x1af6aa0]
00e76ee5  4889c1                  MOV RCX,RAX
00e76ee8  488d05b1f01200          LEA RAX,[0xfa5fa0]
00e76eef  e88c9059ff              CALL 0x0040ff80
00e76ef4  4885c0                  TEST RAX,RAX
00e76ef7  7445                    JZ 0x00e76f3e
00e76ef9  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e76f02  488d0d97fbc700          LEA RCX,[0x1af6aa0]
00e76f09  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e76f11  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e76f19  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e76f21  488d05b82f1900          LEA RAX,[0x1009ee0]
00e76f28  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e76f30  e88b8b59ff              CALL 0x0040fac0
00e76f35  488d0d5c44c800          LEA RCX,[0x1afb398]
00e76f3c  eb43                    JMP 0x00e76f81
00e76f3e  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e76f47  488d0d52fbc700          LEA RCX,[0x1af6aa0]
00e76f4e  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e76f56  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e76f5e  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00e76f66  488d05135b1800          LEA RAX,[0xffca80]
00e76f6d  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e76f75  e8468b59ff              CALL 0x0040fac0
00e76f7a  488d0d3f44c800          LEA RCX,[0x1afb3c0]
00e76f81  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e76f89  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e76f8d  833d4c26420100          CMP dword ptr [0x022995e0],0x0
00e76f94  7410                    JZ 0x00e76fa6
00e76f96  e825cd5fff              CALL 0x00473cc0
00e76f9b  498903                  MOV qword ptr [R11],RAX
00e76f9e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e76fa2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e76fa6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e76faa  488d052f7d2000          LEA RAX,[0x107ece0]
00e76fb1  e8cab359ff              CALL 0x00412380
00e76fb6  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e76fbe  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e76fc6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e76fcd  488d1d8ced0900          LEA RBX,[0xf15d60]
00e76fd4  4889c6                  MOV RSI,RAX
00e76fd7  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e76fdf  4889f1                  MOV RCX,RSI
00e76fe2  ffd2                    CALL RDX
00e76fe4  4885c0                  TEST RAX,RAX
00e76fe7  0f841e010000            JZ 0x00e7710b
00e76fed  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e76ff1  4889d8                  MOV RAX,RBX
00e76ff4  ffd1                    CALL RCX
00e76ff6  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e76ffe  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e77006  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e7700e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e77015  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e7701d  ffd2                    CALL RDX
00e7701f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e77027  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e7702f  488d05ea520d00          LEA RAX,[0xf4c320]
00e77036  e845b359ff              CALL 0x00412380
00e7703b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e77043  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e7704b  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e77053  e8c88c59ff              CALL 0x0040fd20
00e77058  488d0d61340c00          LEA RCX,[0xf3a4c0]
00e7705f  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e77067  48890a                  MOV qword ptr [RDX],RCX
00e7706a  833d6f25420100          CMP dword ptr [0x022995e0],0x0
00e77071  7410                    JZ 0x00e77083
00e77073  e848cc5fff              CALL 0x00473cc0
00e77078  498903                  MOV qword ptr [R11],RAX
00e7707b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7707f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e77083  48894208                MOV qword ptr [RDX + 0x8],RAX
00e77087  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e7708f  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e77097  e8848c59ff              CALL 0x0040fd20
00e7709c  488d0d1d340c00          LEA RCX,[0xf3a4c0]
00e770a3  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e770ab  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e770af  833d2a25420100          CMP dword ptr [0x022995e0],0x0
00e770b6  7410                    JZ 0x00e770c8
00e770b8  e803cc5fff              CALL 0x00473cc0
00e770bd  498903                  MOV qword ptr [R11],RAX
00e770c0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e770c4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e770c8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e770cc  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e770d4  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e770dc  4889d1                  MOV RCX,RDX
00e770df  bf02000000              MOV EDI,0x2
00e770e4  4889fe                  MOV RSI,RDI
00e770e7  e8b44deaff              CALL 0x00d1bea0
00e770ec  b890010000              MOV EAX,0x190
00e770f1  bbe9030000              MOV EBX,0x3e9
00e770f6  488d0ddf282a00          LEA RCX,[0x11199dc]
00e770fd  bf24000000              MOV EDI,0x24
00e77102  4881c418040000          ADD RSP,0x418
00e77109  5d                      POP RBP
00e7710a  c3                      RET
00e7710b  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e77113  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7711a  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77122  ffd2                    CALL RDX
00e77124  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e7712c  488d05ad361900          LEA RAX,[0x100a7e0]
00e77133  e848b259ff              CALL 0x00412380
00e77138  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e77140  48894808                MOV qword ptr [RAX + 0x8],RCX
00e77144  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e7714c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e77150  833d8924420100          CMP dword ptr [0x022995e0],0x0
00e77157  750a                    JNZ 0x00e77163
00e77159  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e77161  eb10                    JMP 0x00e77173
00e77163  e838cb5fff              CALL 0x00473ca0
00e77168  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e77170  498913                  MOV qword ptr [R11],RDX
00e77173  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e7717b  488910                  MOV qword ptr [RAX],RDX
00e7717e  488d1d1bf9c700          LEA RBX,[0x1af6aa0]
00e77185  4889c1                  MOV RCX,RAX
00e77188  488d0511ee1200          LEA RAX,[0xfa5fa0]
00e7718f  e8ec8d59ff              CALL 0x0040ff80
00e77194  4885c0                  TEST RAX,RAX
00e77197  743c                    JZ 0x00e771d5
00e77199  488d0d00f9c700          LEA RCX,[0x1af6aa0]
00e771a0  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e771a8  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e771b0  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e771b8  488d05212d1900          LEA RAX,[0x1009ee0]
00e771bf  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e771c7  e8f48859ff              CALL 0x0040fac0
00e771cc  488d0dc541c800          LEA RCX,[0x1afb398]
00e771d3  eb3a                    JMP 0x00e7720f
00e771d5  488d0dc4f8c700          LEA RCX,[0x1af6aa0]
00e771dc  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e771e4  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e771ec  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e771f4  488d0585581800          LEA RAX,[0xffca80]
00e771fb  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e77203  e8b88859ff              CALL 0x0040fac0
00e77208  488d0db141c800          LEA RCX,[0x1afb3c0]
00e7720f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e77217  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7721b  833dbe23420100          CMP dword ptr [0x022995e0],0x0
00e77222  7410                    JZ 0x00e77234
00e77224  e897ca5fff              CALL 0x00473cc0
00e77229  498903                  MOV qword ptr [R11],RAX
00e7722c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e77230  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e77234  48894248                MOV qword ptr [RDX + 0x48],RAX
00e77238  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e77240  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e77248  e8d338eaff              CALL 0x00d1ab20
00e7724d  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e77255  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e7725d  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00e77266  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e7726e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e77277  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e77280  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e77285  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7728a  e8f3d05fff              CALL 0x00474382
00e7728f  488b6d00                MOV RBP,qword ptr [RBP]
00e77293  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e7729b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7729f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e772a3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e772a7  4889c7                  MOV RDI,RAX
00e772aa  4889f0                  MOV RAX,RSI
00e772ad  4889de                  MOV RSI,RBX
00e772b0  488b9c2430040000        MOV RBX,qword ptr [RSP + 0x430]
00e772b8  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e772c0  ffd2                    CALL RDX
00e772c2  488b1424                MOV RDX,qword ptr [RSP]
00e772c6  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e772ce  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e772d6  488d742408              LEA RSI,[RSP + 0x8]
00e772db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e772e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e772e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e772ea  e8e1d35fff              CALL 0x004746d0
00e772ef  488b6d00                MOV RBP,qword ptr [RBP]
00e772f3  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e772fb  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e77303  488dbc2480020000        LEA RDI,[RSP + 0x280]
00e7730b  488db42408030000        LEA RSI,[RSP + 0x308]
00e77313  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7731c  0f1f4000                NOP dword ptr [RAX]
00e77320  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e77325  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7732a  e8a1d35fff              CALL 0x004746d0
00e7732f  488b6d00                MOV RBP,qword ptr [RBP]
00e77333  4885c0                  TEST RAX,RAX
00e77336  0f859d000000            JNZ 0x00e773d9
00e7733c  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e77344  48837a2800              CMP qword ptr [RDX + 0x28],0x0
00e77349  751f                    JNZ 0x00e7736a
00e7734b  488bb424a8020000        MOV RSI,qword ptr [RSP + 0x2a8]
00e77353  488bbc24b0020000        MOV RDI,qword ptr [RSP + 0x2b0]
00e7735b  4889bc24f0000000        MOV qword ptr [RSP + 0xf0],RDI
00e77363  31c0                    XOR EAX,EAX
00e77365  e92b060000              JMP 0x00e77995
00e7736a  488d05af4f0d00          LEA RAX,[0xf4c320]
00e77371  e80ab059ff              CALL 0x00412380
00e77376  488d0d43310c00          LEA RCX,[0xf3a4c0]
00e7737d  488908                  MOV qword ptr [RAX],RCX
00e77380  488d1589a6c700          LEA RDX,[0x1af1a10]
00e77387  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7738b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7738f  488d0d6aa7c700          LEA RCX,[0x1af1b00]
00e77396  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7739a  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e773a2  4889c1                  MOV RCX,RAX
00e773a5  bf02000000              MOV EDI,0x2
00e773aa  4889fe                  MOV RSI,RDI
00e773ad  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e773b5  e8e64aeaff              CALL 0x00d1bea0
00e773ba  b890010000              MOV EAX,0x190
00e773bf  bbe9030000              MOV EBX,0x3e9
00e773c4  488d0d183e2900          LEA RCX,[0x110b1e3]
00e773cb  bf1a000000              MOV EDI,0x1a
00e773d0  4881c418040000          ADD RSP,0x418
00e773d7  5d                      POP RBP
00e773d8  c3                      RET
00e773d9  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e773e1  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e773e9  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e773f1  488b05b8af3e01          MOV RAX,qword ptr [0x022623b0]
00e773f8  f20f100528a4c800        MOVSD XMM0,qword ptr [0x01b01828]
00e77400  488b1d29a4c800          MOV RBX,qword ptr [0x01b01830]
00e77407  488b0d2aa4c800          MOV RCX,qword ptr [0x01b01838]
00e7740e  488b3d2ba4c800          MOV RDI,qword ptr [0x01b01840]
00e77415  488b352ca4c800          MOV RSI,qword ptr [0x01b01848]
00e7741c  4c8b052da4c800          MOV R8,qword ptr [0x01b01850]
00e77423  4c8b0d2ea4c800          MOV R9,qword ptr [0x01b01858]
00e7742a  4c8b152fa4c800          MOV R10,qword ptr [0x01b01860]
00e77431  e80a25e8ff              CALL 0x00cf9940
00e77436  488d05e3b11c00          LEA RAX,[0x1042620]
00e7743d  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e77445  e8768659ff              CALL 0x0040fac0
00e7744a  4889c3                  MOV RBX,RAX
00e7744d  488d05ccb11c00          LEA RAX,[0x1042620]
00e77454  e807a86aff              CALL 0x00521c60
00e77459  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e77461  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e77469  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e77471  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e77479  e8e244eaff              CALL 0x00d1b960
00e7747e  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e77486  488dbc24b8010000        LEA RDI,[RSP + 0x1b8]
00e7748e  488d7fe0                LEA RDI,[RDI + -0x20]
00e77492  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7749b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e774a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e774a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e774aa  e8dcce5fff              CALL 0x0047438b
00e774af  488b6d00                MOV RBP,qword ptr [RBP]
00e774b3  488d1506300c00          LEA RDX,[0xf3a4c0]
00e774ba  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e774c2  4c8d1d97a4c700          LEA R11,[0x1af1960]
00e774c9  4c899c24c0010000        MOV qword ptr [RSP + 0x1c0],R11
00e774d1  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00e774d9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e774e1  31c0                    XOR EAX,EAX
00e774e3  e818235eff              CALL 0x00459800
00e774e8  e8338859ff              CALL 0x0040fd20
00e774ed  488d15cc2f0c00          LEA RDX,[0xf3a4c0]
00e774f4  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e774fc  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e77504  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e7750c  4c8d1d6da4c700          LEA R11,[0x1af1980]
00e77513  4c899c24e0010000        MOV qword ptr [RSP + 0x1e0],R11
00e7751b  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e77523  4d85db                  TEST R11,R11
00e77526  7406                    JZ 0x00e7752e
00e77528  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e7752c  eb03                    JMP 0x00e77531
00e7752e  4c89d8                  MOV RAX,R11
00e77531  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e77539  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e77541  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e77549  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e77551  488d0d38a4c700          LEA RCX,[0x1af1990]
00e77558  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e77560  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e77568  e8338759ff              CALL 0x0040fca0
00e7756d  488d0dcc300c00          LEA RCX,[0xf3a640]
00e77574  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e7757c  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e77584  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e77589  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e77592  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e7759a  bb02000000              MOV EBX,0x2
00e7759f  31ff                    XOR EDI,EDI
00e775a1  488db424b8010000        LEA RSI,[RSP + 0x1b8]
00e775a9  41b806000000            MOV R8D,0x6
00e775af  4d89c1                  MOV R9,R8
00e775b2  31c9                    XOR ECX,ECX
00e775b4  e807e3c5ff              CALL 0x00ad58c0
00e775b9  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e775c1  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e775c9  e87268eaff              CALL 0x00d1de40
00e775ce  488dbc2488030000        LEA RDI,[RSP + 0x388]
00e775d6  488d7fd0                LEA RDI,[RDI + -0x30]
00e775da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e775e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e775e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e775ea  e88acd5fff              CALL 0x00474379
00e775ef  488b6d00                MOV RBP,qword ptr [RBP]
00e775f3  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e775fb  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00e77603  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7760b  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e77613  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e7761b  488b11                  MOV RDX,qword ptr [RCX]
00e7761e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e77622  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e7762a  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e77632  48c78424b803000001000000  MOV qword ptr [RSP + 0x3b8],0x1
00e7763e  48c78424c803000000020000  MOV qword ptr [RSP + 0x3c8],0x200
00e7764a  48c78424c003000000020000  MOV qword ptr [RSP + 0x3c0],0x200
00e77656  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e7765e  48899c24f8030000        MOV qword ptr [RSP + 0x3f8],RBX
00e77666  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e7766e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e77672  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e77676  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7767a  4889e7                  MOV RDI,RSP
00e7767d  488db42488030000        LEA RSI,[RSP + 0x388]
00e77685  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7768a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7768f  e82ed05fff              CALL 0x004746c2
00e77694  488b6d00                MOV RBP,qword ptr [RBP]
00e77698  488b9c2430040000        MOV RBX,qword ptr [RSP + 0x430]
00e776a0  4889ca                  MOV RDX,RCX
00e776a3  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e776ab  ffd2                    CALL RDX
00e776ad  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e776b5  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00e776bd  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e776c5  4889bc24b0010000        MOV qword ptr [RSP + 0x1b0],RDI
00e776cd  4885f6                  TEST RSI,RSI
00e776d0  0f85bf000000            JNZ 0x00e77795
00e776d6  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e776de  6690                    NOP
00e776e0  4881fa98750000          CMP RDX,0x7598
00e776e7  747a                    JZ 0x00e77763
00e776e9  4881fa97750000          CMP RDX,0x7597
00e776f0  743f                    JZ 0x00e77731
00e776f2  4889f8                  MOV RAX,RDI
00e776f5  e8a68559ff              CALL 0x0040fca0
00e776fa  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e77702  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e77709  488d1d9ce52800          LEA RBX,[0x1105cac]
00e77710  488d3d292f0c00          LEA RDI,[0xf3a640]
00e77717  4889c6                  MOV RSI,RAX
00e7771a  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77722  4889ca                  MOV RDX,RCX
00e77725  b916000000              MOV ECX,0x16
00e7772a  ffd2                    CALL RDX
00e7772c  e948020000              JMP 0x00e77979
00e77731  488b1d60ac3e01          MOV RBX,qword ptr [0x02262398]
00e77738  488d05817b1100          LEA RAX,[0xf8f2c0]
00e7773f  b9ee030000              MOV ECX,0x3ee
00e77744  e8f7ed59ff              CALL 0x00416540
00e77749  488b08                  MOV RCX,qword ptr [RAX]
00e7774c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e77750  b891010000              MOV EAX,0x191
00e77755  bbee030000              MOV EBX,0x3ee
00e7775a  4881c418040000          ADD RSP,0x418
00e77761  5d                      POP RBP
00e77762  c3                      RET
00e77763  488b1d2eac3e01          MOV RBX,qword ptr [0x02262398]
00e7776a  488d054f7b1100          LEA RAX,[0xf8f2c0]
00e77771  b9ec030000              MOV ECX,0x3ec
00e77776  e8c5ed59ff              CALL 0x00416540
00e7777b  488b08                  MOV RCX,qword ptr [RAX]
00e7777e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e77782  b891010000              MOV EAX,0x191
00e77787  bbec030000              MOV EBX,0x3ec
00e7778c  4881c418040000          ADD RSP,0x418
00e77793  5d                      POP RBP
00e77794  c3                      RET
00e77795  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00e7779d  4c898c24c0000000        MOV qword ptr [RSP + 0xc0],R9
00e777a5  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e777ad  488b05fcab3e01          MOV RAX,qword ptr [0x022623b0]
00e777b4  f20f10052ca1c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e777bc  488b1d2da1c800          MOV RBX,qword ptr [0x01b018f0]
00e777c3  488b0d2ea1c800          MOV RCX,qword ptr [0x01b018f8]
00e777ca  488b3d2fa1c800          MOV RDI,qword ptr [0x01b01900]
00e777d1  488b3530a1c800          MOV RSI,qword ptr [0x01b01908]
00e777d8  4c8b0531a1c800          MOV R8,qword ptr [0x01b01910]
00e777df  4c8b0d32a1c800          MOV R9,qword ptr [0x01b01918]
00e777e6  4c8b1533a1c800          MOV R10,qword ptr [0x01b01920]
00e777ed  e84e21e8ff              CALL 0x00cf9940
00e777f2  488d05677f1900          LEA RAX,[0x100f760]
00e777f9  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e77801  e8ba8259ff              CALL 0x0040fac0
00e77806  4889c3                  MOV RBX,RAX
00e77809  488d05507f1900          LEA RAX,[0x100f760]
00e77810  e84ba46aff              CALL 0x00521c60
00e77815  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e7781d  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e77825  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e7782d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e77835  e82641eaff              CALL 0x00d1b960
00e7783a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e77842  488dbc2418020000        LEA RDI,[RSP + 0x218]
00e7784a  488d7fe0                LEA RDI,[RDI + -0x20]
00e7784e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e77857  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e77860  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e77865  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7786a  e81ccb5fff              CALL 0x0047438b
00e7786f  488b6d00                MOV RBP,qword ptr [RBP]
00e77873  488d15462c0c00          LEA RDX,[0xf3a4c0]
00e7787a  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e77882  4c8d1d87a2c700          LEA R11,[0x1af1b10]
00e77889  4c899c2420020000        MOV qword ptr [RSP + 0x220],R11
00e77891  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e77899  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e778a1  31c0                    XOR EAX,EAX
00e778a3  e8581f5eff              CALL 0x00459800
00e778a8  e8738459ff              CALL 0x0040fd20
00e778ad  488d150c2c0c00          LEA RDX,[0xf3a4c0]
00e778b4  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e778bc  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e778c4  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e778cc  4c8d1dada0c700          LEA R11,[0x1af1980]
00e778d3  4c899c2440020000        MOV qword ptr [RSP + 0x240],R11
00e778db  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e778e3  4d85db                  TEST R11,R11
00e778e6  7406                    JZ 0x00e778ee
00e778e8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e778ec  eb03                    JMP 0x00e778f1
00e778ee  4c89de                  MOV RSI,R11
00e778f1  4889b42448020000        MOV qword ptr [RSP + 0x248],RSI
00e778f9  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e77901  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e77909  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e77911  488d0d78a0c700          LEA RCX,[0x1af1990]
00e77918  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e77920  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e77928  e8738359ff              CALL 0x0040fca0
00e7792d  488d0d0c2d0c00          LEA RCX,[0xf3a640]
00e77934  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e7793c  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e77944  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e77949  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e77952  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e7795a  bb02000000              MOV EBX,0x2
00e7795f  31c9                    XOR ECX,ECX
00e77961  31ff                    XOR EDI,EDI
00e77963  488db42418020000        LEA RSI,[RSP + 0x218]
00e7796b  41b806000000            MOV R8D,0x6
00e77971  4d89c1                  MOV R9,R8
00e77974  e847dfc5ff              CALL 0x00ad58c0
00e77979  b8c8000000              MOV EAX,0xc8
00e7797e  31db                    XOR EBX,EBX
00e77980  31c9                    XOR ECX,ECX
00e77982  4889df                  MOV RDI,RBX
00e77985  4881c418040000          ADD RSP,0x418
00e7798c  5d                      POP RBP
00e7798d  c3                      RET
00e7798e  4883c620                ADD RSI,0x20
00e77992  48ffc0                  INC RAX
00e77995  4839f8                  CMP RAX,RDI
00e77998  7d6c                    JGE 0x00e77a06
00e7799a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e7799e  6690                    NOP
00e779a0  48394e08                CMP qword ptr [RSI + 0x8],RCX
00e779a4  75e8                    JNZ 0x00e7798e
00e779a6  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e779ae  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00e779b6  488b1e                  MOV RBX,qword ptr [RSI]
00e779b9  488b02                  MOV RAX,qword ptr [RDX]
00e779bc  0f1f4000                NOP dword ptr [RAX]
00e779c0  e8bbfd58ff              CALL 0x00407780
00e779c5  84c0                    TEST AL,AL
00e779c7  7522                    JNZ 0x00e779eb
00e779c9  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e779d1  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e779d9  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e779e1  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00e779e9  eba3                    JMP 0x00e7798e
00e779eb  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e779f3  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e779fb  4839d1                  CMP RCX,RDX
00e779fe  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e77a06  0f8cadfbffff            JL 0x00e775b9
00e77a0c  488d050d490d00          LEA RAX,[0xf4c320]
00e77a13  e868a959ff              CALL 0x00412380
00e77a18  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e77a20  488d0d992a0c00          LEA RCX,[0xf3a4c0]
00e77a27  488908                  MOV qword ptr [RAX],RCX
00e77a2a  488d15ff9fc700          LEA RDX,[0x1af1a30]
00e77a31  48895008                MOV qword ptr [RAX + 0x8],RDX
00e77a35  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e77a3d  488b1a                  MOV RBX,qword ptr [RDX]
00e77a40  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e77a44  4889d8                  MOV RAX,RBX
00e77a47  4889d3                  MOV RBX,RDX
00e77a4a  e8d18259ff              CALL 0x0040fd20
00e77a4f  488d0d6a2a0c00          LEA RCX,[0xf3a4c0]
00e77a56  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e77a5e  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e77a62  833d771b420100          CMP dword ptr [0x022995e0],0x0
00e77a69  7410                    JZ 0x00e77a7b
00e77a6b  e850c25fff              CALL 0x00473cc0
00e77a70  498903                  MOV qword ptr [R11],RAX
00e77a73  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e77a77  4d894308                MOV qword ptr [R11 + 0x8],R8
00e77a7b  48894218                MOV qword ptr [RDX + 0x18],RAX
00e77a7f  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e77a87  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e77a8f  4889d1                  MOV RCX,RDX
00e77a92  bf02000000              MOV EDI,0x2
00e77a97  4889fe                  MOV RSI,RDI
00e77a9a  e80144eaff              CALL 0x00d1bea0
00e77a9f  b890010000              MOV EAX,0x190
00e77aa4  bbe9030000              MOV EBX,0x3e9
00e77aa9  488d0d15bf2900          LEA RCX,[0x11139c5]
00e77ab0  bf20000000              MOV EDI,0x20
00e77ab5  4881c418040000          ADD RSP,0x418
00e77abc  5d                      POP RBP
00e77abd  c3                      RET
00e77abe  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e77ac3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e77ac8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e77acd  e80ea35fff              CALL 0x00471de0
00e77ad2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e77ad7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e77adc  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e77ae1  e9daf2ffff              JMP 0x00e76dc0
