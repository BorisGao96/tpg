// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesChangeBg
// function_id: FUNC-0xe74f60
// entry: 0xe74f60  body_end(excl): 0xe75d78
// instructions: 638

00e74f60  4c8da424b8fbffff        LEA R12,[RSP + -0x448]
00e74f68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e74f6c  0f86da0d0000            JBE 0x00e75d4c
00e74f72  55                      PUSH RBP
00e74f73  4889e5                  MOV RBP,RSP
00e74f76  4881ecc0040000          SUB RSP,0x4c0
00e74f7d  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e74f85  48899c24d8040000        MOV qword ptr [RSP + 0x4d8],RBX
00e74f8d  48898c24e0040000        MOV qword ptr [RSP + 0x4e0],RCX
00e74f95  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e74f9c  4889c8                  MOV RAX,RCX
00e74f9f  90                      NOP
00e74fa0  ffd2                    CALL RDX
00e74fa2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e74fa7  7508                    JNZ 0x00e74fb1
00e74fa9  31c9                    XOR ECX,ECX
00e74fab  31db                    XOR EBX,EBX
00e74fad  31c0                    XOR EAX,EAX
00e74faf  eb42                    JMP 0x00e74ff3
00e74fb1  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e74fb9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e74fc0  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e74fc8  ffd2                    CALL RDX
00e74fca  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e74fce  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e74fd2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e74fda  488d05bf0a1300          LEA RAX,[0xfa5aa0]
00e74fe1  e89aae59ff              CALL 0x0040fe80
00e74fe6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e74fee  e82dcb60ff              CALL 0x00481b20
00e74ff3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e74ffb  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e75003  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7500b  488b9424d8040000        MOV RDX,qword ptr [RSP + 0x4d8]
00e75013  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7501a  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e75022  ffd6                    CALL RSI
00e75024  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e7502c  488d05ad571900          LEA RAX,[0x100a7e0]
00e75033  e848d359ff              CALL 0x00412380
00e75038  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e75040  48894808                MOV qword ptr [RAX + 0x8],RCX
00e75044  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e7504c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e75050  833d8945420100          CMP dword ptr [0x022995e0],0x0
00e75057  750a                    JNZ 0x00e75063
00e75059  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e75061  eb10                    JMP 0x00e75073
00e75063  e838ec5fff              CALL 0x00473ca0
00e75068  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e75070  498933                  MOV qword ptr [R11],RSI
00e75073  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7507b  488930                  MOV qword ptr [RAX],RSI
00e7507e  488d1d1b1ac800          LEA RBX,[0x1af6aa0]
00e75085  4889c1                  MOV RCX,RAX
00e75088  488d05110f1300          LEA RAX,[0xfa5fa0]
00e7508f  e8ecae59ff              CALL 0x0040ff80
00e75094  4885c0                  TEST RAX,RAX
00e75097  7445                    JZ 0x00e750de
00e75099  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e750a2  488d0df719c800          LEA RCX,[0x1af6aa0]
00e750a9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e750b1  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e750b9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e750c1  488d05184e1900          LEA RAX,[0x1009ee0]
00e750c8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e750d0  e8eba959ff              CALL 0x0040fac0
00e750d5  488d0dbc62c800          LEA RCX,[0x1afb398]
00e750dc  eb43                    JMP 0x00e75121
00e750de  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e750e7  488d0db219c800          LEA RCX,[0x1af6aa0]
00e750ee  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e750f6  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e750fe  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e75106  488d0573791800          LEA RAX,[0xffca80]
00e7510d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e75115  e8a6a959ff              CALL 0x0040fac0
00e7511a  488d0d9f62c800          LEA RCX,[0x1afb3c0]
00e75121  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e75129  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7512d  833dac44420100          CMP dword ptr [0x022995e0],0x0
00e75134  7410                    JZ 0x00e75146
00e75136  e885eb5fff              CALL 0x00473cc0
00e7513b  498903                  MOV qword ptr [R11],RAX
00e7513e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e75142  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e75146  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7514a  488d05cf282200          LEA RAX,[0x1097a20]
00e75151  e82ad259ff              CALL 0x00412380
00e75156  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e7515e  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e75166  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7516d  488d1dec090a00          LEA RBX,[0xf15b60]
00e75174  4889c6                  MOV RSI,RAX
00e75177  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e7517f  4889f1                  MOV RCX,RSI
00e75182  ffd2                    CALL RDX
00e75184  4885c0                  TEST RAX,RAX
00e75187  0f841e010000            JZ 0x00e752ab
00e7518d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e75191  4889d8                  MOV RAX,RBX
00e75194  ffd1                    CALL RCX
00e75196  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e7519e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e751a6  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e751ae  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e751b5  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e751bd  ffd2                    CALL RDX
00e751bf  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e751c7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e751cf  488d054a710d00          LEA RAX,[0xf4c320]
00e751d6  e8a5d159ff              CALL 0x00412380
00e751db  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e751e3  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e751eb  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e751f3  e828ab59ff              CALL 0x0040fd20
00e751f8  488d0dc1520c00          LEA RCX,[0xf3a4c0]
00e751ff  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e75207  48890a                  MOV qword ptr [RDX],RCX
00e7520a  833dcf43420100          CMP dword ptr [0x022995e0],0x0
00e75211  7410                    JZ 0x00e75223
00e75213  e8a8ea5fff              CALL 0x00473cc0
00e75218  498903                  MOV qword ptr [R11],RAX
00e7521b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7521f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e75223  48894208                MOV qword ptr [RDX + 0x8],RAX
00e75227  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e7522f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e75237  e8e4aa59ff              CALL 0x0040fd20
00e7523c  488d0d7d520c00          LEA RCX,[0xf3a4c0]
00e75243  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e7524b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7524f  833d8a43420100          CMP dword ptr [0x022995e0],0x0
00e75256  7410                    JZ 0x00e75268
00e75258  e863ea5fff              CALL 0x00473cc0
00e7525d  498903                  MOV qword ptr [R11],RAX
00e75260  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e75264  4d894308                MOV qword ptr [R11 + 0x8],R8
00e75268  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7526c  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e75274  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e7527c  4889d1                  MOV RCX,RDX
00e7527f  bf02000000              MOV EDI,0x2
00e75284  4889fe                  MOV RSI,RDI
00e75287  e8146ceaff              CALL 0x00d1bea0
00e7528c  b890010000              MOV EAX,0x190
00e75291  bbe9030000              MOV EBX,0x3e9
00e75296  488d0d3f472a00          LEA RCX,[0x11199dc]
00e7529d  bf24000000              MOV EDI,0x24
00e752a2  4881c4c0040000          ADD RSP,0x4c0
00e752a9  5d                      POP RBP
00e752aa  c3                      RET
00e752ab  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e752b3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e752ba  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e752c2  ffd2                    CALL RDX
00e752c4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e752cc  488d050d551900          LEA RAX,[0x100a7e0]
00e752d3  e8a8d059ff              CALL 0x00412380
00e752d8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e752e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e752e4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e752ec  48894810                MOV qword ptr [RAX + 0x10],RCX
00e752f0  833de942420100          CMP dword ptr [0x022995e0],0x0
00e752f7  750a                    JNZ 0x00e75303
00e752f9  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e75301  eb10                    JMP 0x00e75313
00e75303  e898e95fff              CALL 0x00473ca0
00e75308  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e75310  498913                  MOV qword ptr [R11],RDX
00e75313  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7531b  488910                  MOV qword ptr [RAX],RDX
00e7531e  488d1d7b17c800          LEA RBX,[0x1af6aa0]
00e75325  4889c1                  MOV RCX,RAX
00e75328  488d05710c1300          LEA RAX,[0xfa5fa0]
00e7532f  e84cac59ff              CALL 0x0040ff80
00e75334  4885c0                  TEST RAX,RAX
00e75337  743c                    JZ 0x00e75375
00e75339  488d0d6017c800          LEA RCX,[0x1af6aa0]
00e75340  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e75348  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e75350  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e75358  488d05814b1900          LEA RAX,[0x1009ee0]
00e7535f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e75367  e854a759ff              CALL 0x0040fac0
00e7536c  488d0d2560c800          LEA RCX,[0x1afb398]
00e75373  eb3a                    JMP 0x00e753af
00e75375  488d0d2417c800          LEA RCX,[0x1af6aa0]
00e7537c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e75384  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e7538c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e75394  488d05e5761800          LEA RAX,[0xffca80]
00e7539b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e753a3  e818a759ff              CALL 0x0040fac0
00e753a8  488d0d1160c800          LEA RCX,[0x1afb3c0]
00e753af  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e753b7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e753bb  833d1e42420100          CMP dword ptr [0x022995e0],0x0
00e753c2  7410                    JZ 0x00e753d4
00e753c4  e8f7e85fff              CALL 0x00473cc0
00e753c9  498903                  MOV qword ptr [R11],RAX
00e753cc  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e753d0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e753d4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e753d8  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e753e0  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e753e8  e83357eaff              CALL 0x00d1ab20
00e753ed  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e753f5  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e753fd  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e75406  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e7540e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e75417  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e75420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e75425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7542a  e853ef5fff              CALL 0x00474382
00e7542f  488b6d00                MOV RBP,qword ptr [RBP]
00e75433  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e7543b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7543f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e75443  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e75447  4889c7                  MOV RDI,RAX
00e7544a  4889f0                  MOV RAX,RSI
00e7544d  4889de                  MOV RSI,RBX
00e75450  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e75458  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e75460  ffd2                    CALL RDX
00e75462  488b1424                MOV RDX,qword ptr [RSP]
00e75466  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e7546e  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e75476  488d742408              LEA RSI,[RSP + 0x8]
00e7547b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e75480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e75485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7548a  e841f25fff              CALL 0x004746d0
00e7548f  488b6d00                MOV RBP,qword ptr [RBP]
00e75493  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e7549b  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e754a3  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e754ab  488db42418030000        LEA RSI,[RSP + 0x318]
00e754b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e754bc  0f1f4000                NOP dword ptr [RAX]
00e754c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e754c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e754ca  e801f25fff              CALL 0x004746d0
00e754cf  488b6d00                MOV RBP,qword ptr [RBP]
00e754d3  4885c0                  TEST RAX,RAX
00e754d6  0f859d000000            JNZ 0x00e75579
00e754dc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e754e4  48837e4800              CMP qword ptr [RSI + 0x48],0x0
00e754e9  751f                    JNZ 0x00e7550a
00e754eb  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e754f3  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e754fb  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e75503  31c0                    XOR EAX,EAX
00e75505  e91f070000              JMP 0x00e75c29
00e7550a  488d050f6e0d00          LEA RAX,[0xf4c320]
00e75511  e86ace59ff              CALL 0x00412380
00e75516  488d0da34f0c00          LEA RCX,[0xf3a4c0]
00e7551d  488908                  MOV qword ptr [RAX],RCX
00e75520  488d15e9c4c700          LEA RDX,[0x1af1a10]
00e75527  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7552b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7552f  488d0dcac5c700          LEA RCX,[0x1af1b00]
00e75536  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7553a  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e75542  4889c1                  MOV RCX,RAX
00e75545  bf02000000              MOV EDI,0x2
00e7554a  4889fe                  MOV RSI,RDI
00e7554d  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e75555  e84669eaff              CALL 0x00d1bea0
00e7555a  b890010000              MOV EAX,0x190
00e7555f  bbe9030000              MOV EBX,0x3e9
00e75564  488d0d785c2900          LEA RCX,[0x110b1e3]
00e7556b  bf1a000000              MOV EDI,0x1a
00e75570  4881c4c0040000          ADD RSP,0x4c0
00e75577  5d                      POP RBP
00e75578  c3                      RET
00e75579  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e75581  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e75589  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e75591  488b0518ce3e01          MOV RAX,qword ptr [0x022623b0]
00e75598  f20f100588c2c800        MOVSD XMM0,qword ptr [0x01b01828]
00e755a0  488b1d89c2c800          MOV RBX,qword ptr [0x01b01830]
00e755a7  488b0d8ac2c800          MOV RCX,qword ptr [0x01b01838]
00e755ae  488b3d8bc2c800          MOV RDI,qword ptr [0x01b01840]
00e755b5  488b358cc2c800          MOV RSI,qword ptr [0x01b01848]
00e755bc  4c8b058dc2c800          MOV R8,qword ptr [0x01b01850]
00e755c3  4c8b0d8ec2c800          MOV R9,qword ptr [0x01b01858]
00e755ca  4c8b158fc2c800          MOV R10,qword ptr [0x01b01860]
00e755d1  e86a43e8ff              CALL 0x00cf9940
00e755d6  488d0543d01c00          LEA RAX,[0x1042620]
00e755dd  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e755e5  e8d6a459ff              CALL 0x0040fac0
00e755ea  4889c3                  MOV RBX,RAX
00e755ed  488d052cd01c00          LEA RAX,[0x1042620]
00e755f4  e867c66aff              CALL 0x00521c60
00e755f9  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e75601  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e75609  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e75611  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e75619  e84263eaff              CALL 0x00d1b960
00e7561e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e75626  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e7562e  488d7fe0                LEA RDI,[RDI + -0x20]
00e75632  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7563b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e75640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e75645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7564a  e83ced5fff              CALL 0x0047438b
00e7564f  488b6d00                MOV RBP,qword ptr [RBP]
00e75653  488d15664e0c00          LEA RDX,[0xf3a4c0]
00e7565a  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e75662  4c8d1df7c2c700          LEA R11,[0x1af1960]
00e75669  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e75671  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e75679  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e75681  31c0                    XOR EAX,EAX
00e75683  e878415eff              CALL 0x00459800
00e75688  e893a659ff              CALL 0x0040fd20
00e7568d  488d152c4e0c00          LEA RDX,[0xf3a4c0]
00e75694  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e7569c  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e756a4  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e756ac  4c8d1dcdc2c700          LEA R11,[0x1af1980]
00e756b3  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00e756bb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e756c3  4d85db                  TEST R11,R11
00e756c6  7406                    JZ 0x00e756ce
00e756c8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e756cc  eb03                    JMP 0x00e756d1
00e756ce  4c89d8                  MOV RAX,R11
00e756d1  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e756d9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e756e1  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e756e9  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e756f1  488d0d98c2c700          LEA RCX,[0x1af1990]
00e756f8  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e75700  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e75708  e893a559ff              CALL 0x0040fca0
00e7570d  488d0d2c4f0c00          LEA RCX,[0xf3a640]
00e75714  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e7571c  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e75724  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e75729  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e75732  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e7573a  bb02000000              MOV EBX,0x2
00e7573f  31ff                    XOR EDI,EDI
00e75741  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e75749  41b806000000            MOV R8D,0x6
00e7574f  4d89c1                  MOV R9,R8
00e75752  31c9                    XOR ECX,ECX
00e75754  e86701c6ff              CALL 0x00ad58c0
00e75759  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e75761  488b0e                  MOV RCX,qword ptr [RSI]
00e75764  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00e7576c  488d4e08                LEA RCX,[RSI + 0x8]
00e75770  488dbc2430040000        LEA RDI,[RSP + 0x430]
00e75778  4889f0                  MOV RAX,RSI
00e7577b  4889ce                  MOV RSI,RCX
00e7577e  6690                    NOP
00e75780  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e75785  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7578a  e833ef5fff              CALL 0x004746c2
00e7578f  488b6d00                MOV RBP,qword ptr [RBP]
00e75793  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e7579b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e757a0  4885c9                  TEST RCX,RCX
00e757a3  7419                    JZ 0x00e757be
00e757a5  4883390a                CMP qword ptr [RCX],0xa
00e757a9  7613                    JBE 0x00e757be
00e757ab  b901000000              MOV ECX,0x1
00e757b0  ba17000000              MOV EDX,0x17
00e757b5  488d1d161b2900          LEA RBX,[0x11072d2]
00e757bc  eb06                    JMP 0x00e757c4
00e757be  31c9                    XOR ECX,ECX
00e757c0  31d2                    XOR EDX,EDX
00e757c2  31db                    XOR EBX,EBX
00e757c4  84c9                    TEST CL,CL
00e757c6  0f85e2030000            JNZ 0x00e75bae
00e757cc  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e757d4  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e757dc  0f1f4000                NOP dword ptr [RAX]
00e757e0  e85b86eaff              CALL 0x00d1de40
00e757e5  488dbc2498030000        LEA RDI,[RSP + 0x398]
00e757ed  488d7fd0                LEA RDI,[RDI + -0x30]
00e757f1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e757fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e75800  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e75805  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7580a  e86aeb5fff              CALL 0x00474379
00e7580f  488b6d00                MOV RBP,qword ptr [RBP]
00e75813  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e7581b  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e75823  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e7582b  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e75833  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e7583b  488b11                  MOV RDX,qword ptr [RCX]
00e7583e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e75842  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e7584a  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00e75852  48c78424c803000001000000  MOV qword ptr [RSP + 0x3c8],0x1
00e7585e  48c78424d803000000020000  MOV qword ptr [RSP + 0x3d8],0x200
00e7586a  48c78424d003000000020000  MOV qword ptr [RSP + 0x3d0],0x200
00e75876  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e7587e  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e75886  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e7588e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e75892  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e75896  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7589a  4889e7                  MOV RDI,RSP
00e7589d  488db42498030000        LEA RSI,[RSP + 0x398]
00e758a5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e758aa  488d6c24f0              LEA RBP,[RSP + -0x10]
00e758af  e80eee5fff              CALL 0x004746c2
00e758b4  488b6d00                MOV RBP,qword ptr [RBP]
00e758b8  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e758c0  4889ca                  MOV RDX,RCX
00e758c3  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e758cb  ffd2                    CALL RDX
00e758cd  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e758d5  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e758dd  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e758e5  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e758ed  4885f6                  TEST RSI,RSI
00e758f0  0f85bf000000            JNZ 0x00e759b5
00e758f6  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e758fe  6690                    NOP
00e75900  4881fa98750000          CMP RDX,0x7598
00e75907  747a                    JZ 0x00e75983
00e75909  4881fa97750000          CMP RDX,0x7597
00e75910  743f                    JZ 0x00e75951
00e75912  4889f8                  MOV RAX,RDI
00e75915  e886a359ff              CALL 0x0040fca0
00e7591a  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e75922  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e75929  488d1d7c032900          LEA RBX,[0x1105cac]
00e75930  488d3d094d0c00          LEA RDI,[0xf3a640]
00e75937  4889c6                  MOV RSI,RAX
00e7593a  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e75942  4889ca                  MOV RDX,RCX
00e75945  b916000000              MOV ECX,0x16
00e7594a  ffd2                    CALL RDX
00e7594c  e948020000              JMP 0x00e75b99
00e75951  488b1d40ca3e01          MOV RBX,qword ptr [0x02262398]
00e75958  488d0561991100          LEA RAX,[0xf8f2c0]
00e7595f  b9ee030000              MOV ECX,0x3ee
00e75964  e8d70b5aff              CALL 0x00416540
00e75969  488b08                  MOV RCX,qword ptr [RAX]
00e7596c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e75970  b891010000              MOV EAX,0x191
00e75975  bbee030000              MOV EBX,0x3ee
00e7597a  4881c4c0040000          ADD RSP,0x4c0
00e75981  5d                      POP RBP
00e75982  c3                      RET
00e75983  488b1d0eca3e01          MOV RBX,qword ptr [0x02262398]
00e7598a  488d052f991100          LEA RAX,[0xf8f2c0]
00e75991  b9ec030000              MOV ECX,0x3ec
00e75996  e8a50b5aff              CALL 0x00416540
00e7599b  488b08                  MOV RCX,qword ptr [RAX]
00e7599e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e759a2  b891010000              MOV EAX,0x191
00e759a7  bbec030000              MOV EBX,0x3ec
00e759ac  4881c4c0040000          ADD RSP,0x4c0
00e759b3  5d                      POP RBP
00e759b4  c3                      RET
00e759b5  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e759bd  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e759c5  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e759cd  488b05dcc93e01          MOV RAX,qword ptr [0x022623b0]
00e759d4  f20f10050cbfc800        MOVSD XMM0,qword ptr [0x01b018e8]
00e759dc  488b1d0dbfc800          MOV RBX,qword ptr [0x01b018f0]
00e759e3  488b0d0ebfc800          MOV RCX,qword ptr [0x01b018f8]
00e759ea  488b3d0fbfc800          MOV RDI,qword ptr [0x01b01900]
00e759f1  488b3510bfc800          MOV RSI,qword ptr [0x01b01908]
00e759f8  4c8b0511bfc800          MOV R8,qword ptr [0x01b01910]
00e759ff  4c8b0d12bfc800          MOV R9,qword ptr [0x01b01918]
00e75a06  4c8b1513bfc800          MOV R10,qword ptr [0x01b01920]
00e75a0d  e82e3fe8ff              CALL 0x00cf9940
00e75a12  488d05479d1900          LEA RAX,[0x100f760]
00e75a19  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e75a21  e89aa059ff              CALL 0x0040fac0
00e75a26  4889c3                  MOV RBX,RAX
00e75a29  488d05309d1900          LEA RAX,[0x100f760]
00e75a30  e82bc26aff              CALL 0x00521c60
00e75a35  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e75a3d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e75a45  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e75a4d  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e75a55  e8065feaff              CALL 0x00d1b960
00e75a5a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e75a62  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e75a6a  488d7fe0                LEA RDI,[RDI + -0x20]
00e75a6e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e75a77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e75a80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e75a85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e75a8a  e8fce85fff              CALL 0x0047438b
00e75a8f  488b6d00                MOV RBP,qword ptr [RBP]
00e75a93  488d15264a0c00          LEA RDX,[0xf3a4c0]
00e75a9a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e75aa2  4c8d1d67c0c700          LEA R11,[0x1af1b10]
00e75aa9  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e75ab1  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e75ab9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e75ac1  31c0                    XOR EAX,EAX
00e75ac3  e8383d5eff              CALL 0x00459800
00e75ac8  e853a259ff              CALL 0x0040fd20
00e75acd  488d15ec490c00          LEA RDX,[0xf3a4c0]
00e75ad4  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e75adc  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e75ae4  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e75aec  4c8d1d8dbec700          LEA R11,[0x1af1980]
00e75af3  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e75afb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e75b03  4d85db                  TEST R11,R11
00e75b06  7406                    JZ 0x00e75b0e
00e75b08  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e75b0c  eb03                    JMP 0x00e75b11
00e75b0e  4c89de                  MOV RSI,R11
00e75b11  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e75b19  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e75b21  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e75b29  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e75b31  488d0d58bec700          LEA RCX,[0x1af1990]
00e75b38  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e75b40  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e75b48  e853a159ff              CALL 0x0040fca0
00e75b4d  488d0dec4a0c00          LEA RCX,[0xf3a640]
00e75b54  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e75b5c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e75b64  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e75b69  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e75b72  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e75b7a  bb02000000              MOV EBX,0x2
00e75b7f  31c9                    XOR ECX,ECX
00e75b81  31ff                    XOR EDI,EDI
00e75b83  488db42428020000        LEA RSI,[RSP + 0x228]
00e75b8b  41b806000000            MOV R8D,0x6
00e75b91  4d89c1                  MOV R9,R8
00e75b94  e827fdc5ff              CALL 0x00ad58c0
00e75b99  b8c8000000              MOV EAX,0xc8
00e75b9e  31db                    XOR EBX,EBX
00e75ba0  31c9                    XOR ECX,ECX
00e75ba2  4889df                  MOV RDI,RBX
00e75ba5  4881c4c0040000          ADD RSP,0x4c0
00e75bac  5d                      POP RBP
00e75bad  c3                      RET
00e75bae  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e75bb6  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e75bbe  488d057b6c0d00          LEA RAX,[0xf4c840]
00e75bc5  e8b6c759ff              CALL 0x00412380
00e75bca  488d0def480c00          LEA RCX,[0xf3a4c0]
00e75bd1  488908                  MOV qword ptr [RAX],RCX
00e75bd4  488d0dd5bec700          LEA RCX,[0x1af1ab0]
00e75bdb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e75bdf  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e75be7  4889c1                  MOV RCX,RAX
00e75bea  bf01000000              MOV EDI,0x1
00e75bef  4889fe                  MOV RSI,RDI
00e75bf2  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e75bfa  e8a162eaff              CALL 0x00d1bea0
00e75bff  b890010000              MOV EAX,0x190
00e75c04  bbe9030000              MOV EBX,0x3e9
00e75c09  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e75c11  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e75c19  4881c4c0040000          ADD RSP,0x4c0
00e75c20  5d                      POP RBP
00e75c21  c3                      RET
00e75c22  4883c220                ADD RDX,0x20
00e75c26  48ffc0                  INC RAX
00e75c29  4c39c0                  CMP RAX,R8
00e75c2c  7d66                    JGE 0x00e75c94
00e75c2e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e75c32  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e75c36  75ea                    JNZ 0x00e75c22
00e75c38  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e75c40  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e75c48  488b1a                  MOV RBX,qword ptr [RDX]
00e75c4b  488b06                  MOV RAX,qword ptr [RSI]
00e75c4e  e82d1b59ff              CALL 0x00407780
00e75c53  84c0                    TEST AL,AL
00e75c55  7522                    JNZ 0x00e75c79
00e75c57  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e75c5f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e75c67  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e75c6f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e75c77  eba9                    JMP 0x00e75c22
00e75c79  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e75c81  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e75c89  4839d1                  CMP RCX,RDX
00e75c8c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e75c94  0f8cbffaffff            JL 0x00e75759
00e75c9a  488d057f660d00          LEA RAX,[0xf4c320]
00e75ca1  e8dac659ff              CALL 0x00412380
00e75ca6  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e75cae  488d0d0b480c00          LEA RCX,[0xf3a4c0]
00e75cb5  488908                  MOV qword ptr [RAX],RCX
00e75cb8  488d1571bdc700          LEA RDX,[0x1af1a30]
00e75cbf  48895008                MOV qword ptr [RAX + 0x8],RDX
00e75cc3  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e75ccb  488b1a                  MOV RBX,qword ptr [RDX]
00e75cce  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e75cd2  4889d8                  MOV RAX,RBX
00e75cd5  4889d3                  MOV RBX,RDX
00e75cd8  e843a059ff              CALL 0x0040fd20
00e75cdd  488d0ddc470c00          LEA RCX,[0xf3a4c0]
00e75ce4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e75cec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e75cf0  833de938420100          CMP dword ptr [0x022995e0],0x0
00e75cf7  7410                    JZ 0x00e75d09
00e75cf9  e8c2df5fff              CALL 0x00473cc0
00e75cfe  498903                  MOV qword ptr [R11],RAX
00e75d01  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e75d05  4d894308                MOV qword ptr [R11 + 0x8],R8
00e75d09  48894218                MOV qword ptr [RDX + 0x18],RAX
00e75d0d  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e75d15  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e75d1d  4889d1                  MOV RCX,RDX
00e75d20  bf02000000              MOV EDI,0x2
00e75d25  4889fe                  MOV RSI,RDI
00e75d28  e87361eaff              CALL 0x00d1bea0
00e75d2d  b890010000              MOV EAX,0x190
00e75d32  bbe9030000              MOV EBX,0x3e9
00e75d37  488d0d87dc2900          LEA RCX,[0x11139c5]
00e75d3e  bf20000000              MOV EDI,0x20
00e75d43  4881c4c0040000          ADD RSP,0x4c0
00e75d4a  5d                      POP RBP
00e75d4b  c3                      RET
00e75d4c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e75d51  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e75d56  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e75d5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e75d60  e87bc05fff              CALL 0x00471de0
00e75d65  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e75d6a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e75d6f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e75d74  e9e7f1ffff              JMP 0x00e74f60
