// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesPanoramaGen.func1
// function_id: FUNC-0xe4cd80
// entry: 0xe4cd80  body_end(excl): 0xe4d5ca
// instructions: 384

00e4cd80  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4cd88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4cd8c  0f861b080000            JBE 0x00e4d5ad
00e4cd92  55                      PUSH RBP
00e4cd93  4889e5                  MOV RBP,RSP
00e4cd96  4881ec68010000          SUB RSP,0x168
00e4cd9d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4cda5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4cdad  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4cdb4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4cdb8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4cdc0  4889d8                  MOV RAX,RBX
00e4cdc3  ffd1                    CALL RCX
00e4cdc5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4cdca  7508                    JNZ 0x00e4cdd4
00e4cdcc  31c9                    XOR ECX,ECX
00e4cdce  31db                    XOR EBX,EBX
00e4cdd0  31c0                    XOR EAX,EAX
00e4cdd2  eb42                    JMP 0x00e4ce16
00e4cdd4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4cddc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4cde3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4cdeb  ffd2                    CALL RDX
00e4cded  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4cdf1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4cdf5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4cdfd  488d059c8c1500          LEA RAX,[0xfa5aa0]
00e4ce04  e877305cff              CALL 0x0040fe80
00e4ce09  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4ce11  e80a4d63ff              CALL 0x00481b20
00e4ce16  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4ce1b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4ce20  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4ce28  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4ce30  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4ce37  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ce3f  90                      NOP
00e4ce40  ffd6                    CALL RSI
00e4ce42  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4ce4a  488d058fd91b00          LEA RAX,[0x100a7e0]
00e4ce51  e82a555cff              CALL 0x00412380
00e4ce56  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4ce5b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4ce5f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4ce64  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4ce68  833d71c7440100          CMP dword ptr [0x022995e0],0x0
00e4ce6f  750f                    JNZ 0x00e4ce80
00e4ce71  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4ce79  eb15                    JMP 0x00e4ce90
00e4ce80  e81b6e62ff              CALL 0x00473ca0
00e4ce85  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4ce8d  498933                  MOV qword ptr [R11],RSI
00e4ce90  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4ce98  488930                  MOV qword ptr [RAX],RSI
00e4ce9b  488d1dfe9bca00          LEA RBX,[0x1af6aa0]
00e4cea2  4889c1                  MOV RCX,RAX
00e4cea5  488d05f4901500          LEA RAX,[0xfa5fa0]
00e4ceac  e8cf305cff              CALL 0x0040ff80
00e4ceb1  4885c0                  TEST RAX,RAX
00e4ceb4  7445                    JZ 0x00e4cefb
00e4ceb6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4cebf  488d0dda9bca00          LEA RCX,[0x1af6aa0]
00e4cec6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4cece  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4ced6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4cede  488d05fbcf1b00          LEA RAX,[0x1009ee0]
00e4cee5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4ceed  e8ce2b5cff              CALL 0x0040fac0
00e4cef2  488d0d9fe4ca00          LEA RCX,[0x1afb398]
00e4cef9  eb43                    JMP 0x00e4cf3e
00e4cefb  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4cf04  488d0d959bca00          LEA RCX,[0x1af6aa0]
00e4cf0b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4cf13  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4cf1b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4cf23  488d0556fb1a00          LEA RAX,[0xffca80]
00e4cf2a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4cf32  e8892b5cff              CALL 0x0040fac0
00e4cf37  488d0d82e4ca00          LEA RCX,[0x1afb3c0]
00e4cf3e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4cf46  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4cf4a  833d8fc6440100          CMP dword ptr [0x022995e0],0x0
00e4cf51  7410                    JZ 0x00e4cf63
00e4cf53  e8686d62ff              CALL 0x00473cc0
00e4cf58  498903                  MOV qword ptr [R11],RAX
00e4cf5b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4cf5f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4cf63  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4cf67  488d0512972000          LEA RAX,[0x1056680]
00e4cf6e  e80d545cff              CALL 0x00412380
00e4cf73  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4cf7b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4cf83  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4cf8a  488d1d4f8e0c00          LEA RBX,[0xf15de0]
00e4cf91  4889c6                  MOV RSI,RAX
00e4cf94  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4cf9c  4889f1                  MOV RCX,RSI
00e4cf9f  90                      NOP
00e4cfa0  ffd2                    CALL RDX
00e4cfa2  4885c0                  TEST RAX,RAX
00e4cfa5  0f84b9020000            JZ 0x00e4d264
00e4cfab  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4cfaf  4889d8                  MOV RAX,RBX
00e4cfb2  ffd1                    CALL RCX
00e4cfb4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4cfbc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4cfc4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4cfcc  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4cfd3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4cfdb  ffd2                    CALL RDX
00e4cfdd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4cfe5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4cfea  488d052ff30f00          LEA RAX,[0xf4c320]
00e4cff1  e88a535cff              CALL 0x00412380
00e4cff6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4cffe  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4d006  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4d00e  e80d2d5cff              CALL 0x0040fd20
00e4d013  488d0da6d40e00          LEA RCX,[0xf3a4c0]
00e4d01a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4d022  48890a                  MOV qword ptr [RDX],RCX
00e4d025  833db4c5440100          CMP dword ptr [0x022995e0],0x0
00e4d02c  7410                    JZ 0x00e4d03e
00e4d02e  e88d6c62ff              CALL 0x00473cc0
00e4d033  498903                  MOV qword ptr [R11],RAX
00e4d036  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4d03a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4d03e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4d042  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4d04a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4d04f  e8cc2c5cff              CALL 0x0040fd20
00e4d054  488d0d65d40e00          LEA RCX,[0xf3a4c0]
00e4d05b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4d063  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4d067  833d72c5440100          CMP dword ptr [0x022995e0],0x0
00e4d06e  7410                    JZ 0x00e4d080
00e4d070  e84b6c62ff              CALL 0x00473cc0
00e4d075  498903                  MOV qword ptr [R11],RAX
00e4d078  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4d07c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4d080  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4d084  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4d08c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4d094  4889d1                  MOV RCX,RDX
00e4d097  bf02000000              MOV EDI,0x2
00e4d09c  4889fe                  MOV RSI,RDI
00e4d09f  90                      NOP
00e4d0a0  e8fbedecff              CALL 0x00d1bea0
00e4d0a5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4d0ad  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4d0b4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d0bc  41ffd0                  CALL R8
00e4d0bf  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4d0c3  4889d8                  MOV RAX,RBX
00e4d0c6  ffd2                    CALL RDX
00e4d0c8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4d0d0  90                      NOP
00e4d0d1  bb0c000000              MOV EBX,0xc
00e4d0d6  488d05c0ca2a00          LEA RAX,[0x10f9b9d]
00e4d0dd  0f1f00                  NOP dword ptr [RAX]
00e4d0e0  e81b428fff              CALL 0x00741300
00e4d0e5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4d0ed  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4d0f5  488d0504071000          LEA RAX,[0xf4d800]
00e4d0fc  0f1f4000                NOP dword ptr [RAX]
00e4d100  e87b525cff              CALL 0x00412380
00e4d105  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4d10d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4d115  488d15f2512c00          LEA RDX,[0x111230e]
00e4d11c  488910                  MOV qword ptr [RAX],RDX
00e4d11f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4d127  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4d12f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4d137  488d0522b81e00          LEA RAX,[0x1038960]
00e4d13e  6690                    NOP
00e4d140  e81bad5cff              CALL 0x00417e60
00e4d145  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4d14d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4d155  833d84c4440100          CMP dword ptr [0x022995e0],0x0
00e4d15c  750a                    JNZ 0x00e4d168
00e4d15e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4d166  eb17                    JMP 0x00e4d17f
00e4d168  e8536b62ff              CALL 0x00473cc0
00e4d16d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4d175  49890b                  MOV qword ptr [R11],RCX
00e4d178  488b10                  MOV RDX,qword ptr [RAX]
00e4d17b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4d17f  488908                  MOV qword ptr [RAX],RCX
00e4d182  b8e9030000              MOV EAX,0x3e9
00e4d187  bb0a000000              MOV EBX,0xa
00e4d18c  e8cfff63ff              CALL 0x0048d160
00e4d191  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4d199  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4d19e  488b0df3514101          MOV RCX,qword ptr [0x02262398]
00e4d1a5  488d0514211400          LEA RAX,[0xf8f2c0]
00e4d1ac  4889cb                  MOV RBX,RCX
00e4d1af  b9e9030000              MOV ECX,0x3e9
00e4d1b4  e887935cff              CALL 0x00416540
00e4d1b9  488b18                  MOV RBX,qword ptr [RAX]
00e4d1bc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4d1c0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4d1c9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4d1d2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4d1da  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4d1e2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4d1e7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4d1ef  31c0                    XOR EAX,EAX
00e4d1f1  488d3d380aca00          LEA RDI,[0x1aedc30]
00e4d1f8  be01000000              MOV ESI,0x1
00e4d1fd  4c8d05d8c72c00          LEA R8,[0x11199dc]
00e4d204  41b924000000            MOV R9D,0x24
00e4d20a  e811c360ff              CALL 0x00459520
00e4d20f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4d217  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4d21f  488d057aa31700          LEA RAX,[0xfc75a0]
00e4d226  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4d22e  e88d285cff              CALL 0x0040fac0
00e4d233  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d23b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4d23f  bb90010000              MOV EBX,0x190
00e4d244  4889c7                  MOV RDI,RAX
00e4d247  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d24f  4889ca                  MOV RDX,RCX
00e4d252  488d0d47a31700          LEA RCX,[0xfc75a0]
00e4d259  ffd2                    CALL RDX
00e4d25b  4881c468010000          ADD RSP,0x168
00e4d262  5d                      POP RBP
00e4d263  c3                      RET
00e4d264  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d26c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4d273  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d27b  ffd2                    CALL RDX
00e4d27d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4d285  488d0554d51b00          LEA RAX,[0x100a7e0]
00e4d28c  e8ef505cff              CALL 0x00412380
00e4d291  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4d296  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4d29a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4d29f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4d2a3  833d36c3440100          CMP dword ptr [0x022995e0],0x0
00e4d2aa  750a                    JNZ 0x00e4d2b6
00e4d2ac  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4d2b4  eb10                    JMP 0x00e4d2c6
00e4d2b6  e8e56962ff              CALL 0x00473ca0
00e4d2bb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4d2c3  498913                  MOV qword ptr [R11],RDX
00e4d2c6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4d2ce  488910                  MOV qword ptr [RAX],RDX
00e4d2d1  488d1dc897ca00          LEA RBX,[0x1af6aa0]
00e4d2d8  4889c1                  MOV RCX,RAX
00e4d2db  488d05be8c1500          LEA RAX,[0xfa5fa0]
00e4d2e2  e8992c5cff              CALL 0x0040ff80
00e4d2e7  4885c0                  TEST RAX,RAX
00e4d2ea  743c                    JZ 0x00e4d328
00e4d2ec  488d0dad97ca00          LEA RCX,[0x1af6aa0]
00e4d2f3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4d2fb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4d303  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4d30b  488d05cecb1b00          LEA RAX,[0x1009ee0]
00e4d312  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4d31a  e8a1275cff              CALL 0x0040fac0
00e4d31f  488d0d72e0ca00          LEA RCX,[0x1afb398]
00e4d326  eb3a                    JMP 0x00e4d362
00e4d328  488d0d7197ca00          LEA RCX,[0x1af6aa0]
00e4d32f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4d337  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4d33f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4d347  488d0532f71a00          LEA RAX,[0xffca80]
00e4d34e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4d356  e865275cff              CALL 0x0040fac0
00e4d35b  488d0d5ee0ca00          LEA RCX,[0x1afb3c0]
00e4d362  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4d36a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4d36e  833d6bc2440100          CMP dword ptr [0x022995e0],0x0
00e4d375  7410                    JZ 0x00e4d387
00e4d377  e8446962ff              CALL 0x00473cc0
00e4d37c  498903                  MOV qword ptr [R11],RAX
00e4d37f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4d383  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4d387  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4d38b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4d394  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4d39c  488b3a                  MOV RDI,qword ptr [RDX]
00e4d39f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4d3a3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4d3ab  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4d3b3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4d3bb  4c8d442460              LEA R8,[RSP + 0x60]
00e4d3c0  e8fbc6ffff              CALL 0x00e49ac0
00e4d3c5  483dc8000000            CMP RAX,0xc8
00e4d3cb  0f84d3010000            JZ 0x00e4d5a4
00e4d3d1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4d3d6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4d3de  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4d3e3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4d3e8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d3f0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4d3f7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d3ff  90                      NOP
00e4d400  ffd2                    CALL RDX
00e4d402  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4d406  4889d8                  MOV RAX,RBX
00e4d409  ffd1                    CALL RCX
00e4d40b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4d413  90                      NOP
00e4d414  bb0c000000              MOV EBX,0xc
00e4d419  488d057dc72a00          LEA RAX,[0x10f9b9d]
00e4d420  e8db3e8fff              CALL 0x00741300
00e4d425  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4d42d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4d435  488d05c4031000          LEA RAX,[0xf4d800]
00e4d43c  0f1f4000                NOP dword ptr [RAX]
00e4d440  e83b4f5cff              CALL 0x00412380
00e4d445  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4d44d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4d455  488d0db24e2c00          LEA RCX,[0x111230e]
00e4d45c  488908                  MOV qword ptr [RAX],RCX
00e4d45f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4d467  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4d46f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4d477  488d05e2b41e00          LEA RAX,[0x1038960]
00e4d47e  6690                    NOP
00e4d480  e8dba95cff              CALL 0x00417e60
00e4d485  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4d48d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4d495  833d44c1440100          CMP dword ptr [0x022995e0],0x0
00e4d49c  750a                    JNZ 0x00e4d4a8
00e4d49e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4d4a6  eb17                    JMP 0x00e4d4bf
00e4d4a8  e8136862ff              CALL 0x00473cc0
00e4d4ad  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4d4b5  49890b                  MOV qword ptr [R11],RCX
00e4d4b8  488b10                  MOV RDX,qword ptr [RAX]
00e4d4bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4d4bf  488908                  MOV qword ptr [RAX],RCX
00e4d4c2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4d4c7  bb0a000000              MOV EBX,0xa
00e4d4cc  e88ffc63ff              CALL 0x0048d160
00e4d4d1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4d4d9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4d4de  488b0db34e4101          MOV RCX,qword ptr [0x02262398]
00e4d4e5  488d05d41d1400          LEA RAX,[0xf8f2c0]
00e4d4ec  4889cb                  MOV RBX,RCX
00e4d4ef  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4d4f4  e847905cff              CALL 0x00416540
00e4d4f9  488b18                  MOV RBX,qword ptr [RAX]
00e4d4fc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4d500  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4d509  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4d512  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4d51a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4d522  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4d527  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4d52f  31c0                    XOR EAX,EAX
00e4d531  488d3df806ca00          LEA RDI,[0x1aedc30]
00e4d538  be01000000              MOV ESI,0x1
00e4d53d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4d545  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4d54a  e8d1bf60ff              CALL 0x00459520
00e4d54f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4d557  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4d55f  488d053aa01700          LEA RAX,[0xfc75a0]
00e4d566  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4d56e  e84d255cff              CALL 0x0040fac0
00e4d573  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4d57b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4d57f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4d584  4889c7                  MOV RDI,RAX
00e4d587  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4d58f  4889ca                  MOV RDX,RCX
00e4d592  488d0d07a01700          LEA RCX,[0xfc75a0]
00e4d599  ffd2                    CALL RDX
00e4d59b  4881c468010000          ADD RSP,0x168
00e4d5a2  5d                      POP RBP
00e4d5a3  c3                      RET
00e4d5a4  4881c468010000          ADD RSP,0x168
00e4d5ab  5d                      POP RBP
00e4d5ac  c3                      RET
00e4d5ad  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4d5b2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4d5b7  e8844762ff              CALL 0x00471d40
00e4d5bc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4d5c1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4d5c6  e9b5f7ffff              JMP 0x00e4cd80
