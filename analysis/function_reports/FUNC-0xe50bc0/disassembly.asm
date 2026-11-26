// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesInfer.func1
// function_id: FUNC-0xe50bc0
// entry: 0xe50bc0  body_end(excl): 0xe5140a
// instructions: 384

00e50bc0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e50bc8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e50bcc  0f861b080000            JBE 0x00e513ed
00e50bd2  55                      PUSH RBP
00e50bd3  4889e5                  MOV RBP,RSP
00e50bd6  4881ec68010000          SUB RSP,0x168
00e50bdd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e50be5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e50bed  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e50bf4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e50bf8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e50c00  4889d8                  MOV RAX,RBX
00e50c03  ffd1                    CALL RCX
00e50c05  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e50c0a  7508                    JNZ 0x00e50c14
00e50c0c  31c9                    XOR ECX,ECX
00e50c0e  31db                    XOR EBX,EBX
00e50c10  31c0                    XOR EAX,EAX
00e50c12  eb42                    JMP 0x00e50c56
00e50c14  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e50c1c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e50c23  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e50c2b  ffd2                    CALL RDX
00e50c2d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e50c31  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e50c35  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e50c3d  488d055c4e1500          LEA RAX,[0xfa5aa0]
00e50c44  e837f25bff              CALL 0x0040fe80
00e50c49  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e50c51  e8ca0e63ff              CALL 0x00481b20
00e50c56  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e50c5b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e50c60  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e50c68  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e50c70  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e50c77  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e50c7f  90                      NOP
00e50c80  ffd6                    CALL RSI
00e50c82  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e50c8a  488d054f9b1b00          LEA RAX,[0x100a7e0]
00e50c91  e8ea165cff              CALL 0x00412380
00e50c96  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e50c9b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e50c9f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e50ca4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e50ca8  833d3189440100          CMP dword ptr [0x022995e0],0x0
00e50caf  750f                    JNZ 0x00e50cc0
00e50cb1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e50cb9  eb15                    JMP 0x00e50cd0
00e50cc0  e8db2f62ff              CALL 0x00473ca0
00e50cc5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e50ccd  498933                  MOV qword ptr [R11],RSI
00e50cd0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e50cd8  488930                  MOV qword ptr [RAX],RSI
00e50cdb  488d1dbe5dca00          LEA RBX,[0x1af6aa0]
00e50ce2  4889c1                  MOV RCX,RAX
00e50ce5  488d05b4521500          LEA RAX,[0xfa5fa0]
00e50cec  e88ff25bff              CALL 0x0040ff80
00e50cf1  4885c0                  TEST RAX,RAX
00e50cf4  7445                    JZ 0x00e50d3b
00e50cf6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e50cff  488d0d9a5dca00          LEA RCX,[0x1af6aa0]
00e50d06  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e50d0e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e50d16  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e50d1e  488d05bb911b00          LEA RAX,[0x1009ee0]
00e50d25  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e50d2d  e88eed5bff              CALL 0x0040fac0
00e50d32  488d0d5fa6ca00          LEA RCX,[0x1afb398]
00e50d39  eb43                    JMP 0x00e50d7e
00e50d3b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e50d44  488d0d555dca00          LEA RCX,[0x1af6aa0]
00e50d4b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e50d53  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e50d5b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e50d63  488d0516bd1a00          LEA RAX,[0xffca80]
00e50d6a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e50d72  e849ed5bff              CALL 0x0040fac0
00e50d77  488d0d42a6ca00          LEA RCX,[0x1afb3c0]
00e50d7e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e50d86  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e50d8a  833d4f88440100          CMP dword ptr [0x022995e0],0x0
00e50d91  7410                    JZ 0x00e50da3
00e50d93  e8282f62ff              CALL 0x00473cc0
00e50d98  498903                  MOV qword ptr [R11],RAX
00e50d9b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e50d9f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e50da3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e50da7  488d0552172500          LEA RAX,[0x10a2500]
00e50dae  e8cd155cff              CALL 0x00412380
00e50db3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e50dbb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e50dc3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e50dca  488d1d4f4f0c00          LEA RBX,[0xf15d20]
00e50dd1  4889c6                  MOV RSI,RAX
00e50dd4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e50ddc  4889f1                  MOV RCX,RSI
00e50ddf  90                      NOP
00e50de0  ffd2                    CALL RDX
00e50de2  4885c0                  TEST RAX,RAX
00e50de5  0f84b9020000            JZ 0x00e510a4
00e50deb  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e50def  4889d8                  MOV RAX,RBX
00e50df2  ffd1                    CALL RCX
00e50df4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e50dfc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e50e04  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e50e0c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e50e13  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e50e1b  ffd2                    CALL RDX
00e50e1d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e50e25  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e50e2a  488d05efb40f00          LEA RAX,[0xf4c320]
00e50e31  e84a155cff              CALL 0x00412380
00e50e36  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e50e3e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e50e46  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e50e4e  e8cdee5bff              CALL 0x0040fd20
00e50e53  488d0d66960e00          LEA RCX,[0xf3a4c0]
00e50e5a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e50e62  48890a                  MOV qword ptr [RDX],RCX
00e50e65  833d7487440100          CMP dword ptr [0x022995e0],0x0
00e50e6c  7410                    JZ 0x00e50e7e
00e50e6e  e84d2e62ff              CALL 0x00473cc0
00e50e73  498903                  MOV qword ptr [R11],RAX
00e50e76  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e50e7a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e50e7e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e50e82  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e50e8a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e50e8f  e88cee5bff              CALL 0x0040fd20
00e50e94  488d0d25960e00          LEA RCX,[0xf3a4c0]
00e50e9b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e50ea3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e50ea7  833d3287440100          CMP dword ptr [0x022995e0],0x0
00e50eae  7410                    JZ 0x00e50ec0
00e50eb0  e80b2e62ff              CALL 0x00473cc0
00e50eb5  498903                  MOV qword ptr [R11],RAX
00e50eb8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e50ebc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e50ec0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e50ec4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e50ecc  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e50ed4  4889d1                  MOV RCX,RDX
00e50ed7  bf02000000              MOV EDI,0x2
00e50edc  4889fe                  MOV RSI,RDI
00e50edf  90                      NOP
00e50ee0  e8bbafecff              CALL 0x00d1bea0
00e50ee5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e50eed  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e50ef4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e50efc  41ffd0                  CALL R8
00e50eff  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e50f03  4889d8                  MOV RAX,RBX
00e50f06  ffd2                    CALL RDX
00e50f08  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e50f10  90                      NOP
00e50f11  bb0c000000              MOV EBX,0xc
00e50f16  488d05808c2a00          LEA RAX,[0x10f9b9d]
00e50f1d  0f1f00                  NOP dword ptr [RAX]
00e50f20  e8db038fff              CALL 0x00741300
00e50f25  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e50f2d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e50f35  488d05c4c80f00          LEA RAX,[0xf4d800]
00e50f3c  0f1f4000                NOP dword ptr [RAX]
00e50f40  e83b145cff              CALL 0x00412380
00e50f45  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e50f4d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e50f55  488d15b2132c00          LEA RDX,[0x111230e]
00e50f5c  488910                  MOV qword ptr [RAX],RDX
00e50f5f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e50f67  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e50f6f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e50f77  488d05e2791e00          LEA RAX,[0x1038960]
00e50f7e  6690                    NOP
00e50f80  e8db6e5cff              CALL 0x00417e60
00e50f85  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e50f8d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e50f95  833d4486440100          CMP dword ptr [0x022995e0],0x0
00e50f9c  750a                    JNZ 0x00e50fa8
00e50f9e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e50fa6  eb17                    JMP 0x00e50fbf
00e50fa8  e8132d62ff              CALL 0x00473cc0
00e50fad  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e50fb5  49890b                  MOV qword ptr [R11],RCX
00e50fb8  488b10                  MOV RDX,qword ptr [RAX]
00e50fbb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e50fbf  488908                  MOV qword ptr [RAX],RCX
00e50fc2  b8e9030000              MOV EAX,0x3e9
00e50fc7  bb0a000000              MOV EBX,0xa
00e50fcc  e88fc163ff              CALL 0x0048d160
00e50fd1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e50fd9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e50fde  488b0db3134101          MOV RCX,qword ptr [0x02262398]
00e50fe5  488d05d4e21300          LEA RAX,[0xf8f2c0]
00e50fec  4889cb                  MOV RBX,RCX
00e50fef  b9e9030000              MOV ECX,0x3e9
00e50ff4  e847555cff              CALL 0x00416540
00e50ff9  488b18                  MOV RBX,qword ptr [RAX]
00e50ffc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e51000  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e51009  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e51012  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e5101a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e51022  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e51027  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e5102f  31c0                    XOR EAX,EAX
00e51031  488d3df8cbc900          LEA RDI,[0x1aedc30]
00e51038  be01000000              MOV ESI,0x1
00e5103d  4c8d0598892c00          LEA R8,[0x11199dc]
00e51044  41b924000000            MOV R9D,0x24
00e5104a  e8d18460ff              CALL 0x00459520
00e5104f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e51057  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e5105f  488d053a651700          LEA RAX,[0xfc75a0]
00e51066  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e5106e  e84dea5bff              CALL 0x0040fac0
00e51073  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5107b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5107f  bb90010000              MOV EBX,0x190
00e51084  4889c7                  MOV RDI,RAX
00e51087  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5108f  4889ca                  MOV RDX,RCX
00e51092  488d0d07651700          LEA RCX,[0xfc75a0]
00e51099  ffd2                    CALL RDX
00e5109b  4881c468010000          ADD RSP,0x168
00e510a2  5d                      POP RBP
00e510a3  c3                      RET
00e510a4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e510ac  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e510b3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e510bb  ffd2                    CALL RDX
00e510bd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e510c5  488d0514971b00          LEA RAX,[0x100a7e0]
00e510cc  e8af125cff              CALL 0x00412380
00e510d1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e510d6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e510da  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e510df  48894810                MOV qword ptr [RAX + 0x10],RCX
00e510e3  833df684440100          CMP dword ptr [0x022995e0],0x0
00e510ea  750a                    JNZ 0x00e510f6
00e510ec  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e510f4  eb10                    JMP 0x00e51106
00e510f6  e8a52b62ff              CALL 0x00473ca0
00e510fb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e51103  498913                  MOV qword ptr [R11],RDX
00e51106  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e5110e  488910                  MOV qword ptr [RAX],RDX
00e51111  488d1d8859ca00          LEA RBX,[0x1af6aa0]
00e51118  4889c1                  MOV RCX,RAX
00e5111b  488d057e4e1500          LEA RAX,[0xfa5fa0]
00e51122  e859ee5bff              CALL 0x0040ff80
00e51127  4885c0                  TEST RAX,RAX
00e5112a  743c                    JZ 0x00e51168
00e5112c  488d0d6d59ca00          LEA RCX,[0x1af6aa0]
00e51133  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5113b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e51143  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e5114b  488d058e8d1b00          LEA RAX,[0x1009ee0]
00e51152  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5115a  e861e95bff              CALL 0x0040fac0
00e5115f  488d0d32a2ca00          LEA RCX,[0x1afb398]
00e51166  eb3a                    JMP 0x00e511a2
00e51168  488d0d3159ca00          LEA RCX,[0x1af6aa0]
00e5116f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e51177  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e5117f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e51187  488d05f2b81a00          LEA RAX,[0xffca80]
00e5118e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e51196  e825e95bff              CALL 0x0040fac0
00e5119b  488d0d1ea2ca00          LEA RCX,[0x1afb3c0]
00e511a2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e511aa  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e511ae  833d2b84440100          CMP dword ptr [0x022995e0],0x0
00e511b5  7410                    JZ 0x00e511c7
00e511b7  e8042b62ff              CALL 0x00473cc0
00e511bc  498903                  MOV qword ptr [R11],RAX
00e511bf  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e511c3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e511c7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e511cb  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e511d4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e511dc  488b3a                  MOV RDI,qword ptr [RDX]
00e511df  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e511e3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e511eb  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e511f3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e511fb  4c8d442460              LEA R8,[RSP + 0x60]
00e51200  e8bb88ffff              CALL 0x00e49ac0
00e51205  483dc8000000            CMP RAX,0xc8
00e5120b  0f84d3010000            JZ 0x00e513e4
00e51211  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e51216  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e5121e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e51223  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e51228  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e51230  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e51237  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5123f  90                      NOP
00e51240  ffd2                    CALL RDX
00e51242  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e51246  4889d8                  MOV RAX,RBX
00e51249  ffd1                    CALL RCX
00e5124b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e51253  90                      NOP
00e51254  bb0c000000              MOV EBX,0xc
00e51259  488d053d892a00          LEA RAX,[0x10f9b9d]
00e51260  e89b008fff              CALL 0x00741300
00e51265  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5126d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e51275  488d0584c50f00          LEA RAX,[0xf4d800]
00e5127c  0f1f4000                NOP dword ptr [RAX]
00e51280  e8fb105cff              CALL 0x00412380
00e51285  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5128d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e51295  488d0d72102c00          LEA RCX,[0x111230e]
00e5129c  488908                  MOV qword ptr [RAX],RCX
00e5129f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e512a7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e512af  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e512b7  488d05a2761e00          LEA RAX,[0x1038960]
00e512be  6690                    NOP
00e512c0  e89b6b5cff              CALL 0x00417e60
00e512c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e512cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e512d5  833d0483440100          CMP dword ptr [0x022995e0],0x0
00e512dc  750a                    JNZ 0x00e512e8
00e512de  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e512e6  eb17                    JMP 0x00e512ff
00e512e8  e8d32962ff              CALL 0x00473cc0
00e512ed  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e512f5  49890b                  MOV qword ptr [R11],RCX
00e512f8  488b10                  MOV RDX,qword ptr [RAX]
00e512fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e512ff  488908                  MOV qword ptr [RAX],RCX
00e51302  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e51307  bb0a000000              MOV EBX,0xa
00e5130c  e84fbe63ff              CALL 0x0048d160
00e51311  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e51319  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5131e  488b0d73104101          MOV RCX,qword ptr [0x02262398]
00e51325  488d0594df1300          LEA RAX,[0xf8f2c0]
00e5132c  4889cb                  MOV RBX,RCX
00e5132f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e51334  e807525cff              CALL 0x00416540
00e51339  488b18                  MOV RBX,qword ptr [RAX]
00e5133c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e51340  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e51349  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e51352  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5135a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e51362  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e51367  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e5136f  31c0                    XOR EAX,EAX
00e51371  488d3db8c8c900          LEA RDI,[0x1aedc30]
00e51378  be01000000              MOV ESI,0x1
00e5137d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e51385  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e5138a  e8918160ff              CALL 0x00459520
00e5138f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e51397  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e5139f  488d05fa611700          LEA RAX,[0xfc75a0]
00e513a6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e513ae  e80de75bff              CALL 0x0040fac0
00e513b3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e513bb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e513bf  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e513c4  4889c7                  MOV RDI,RAX
00e513c7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e513cf  4889ca                  MOV RDX,RCX
00e513d2  488d0dc7611700          LEA RCX,[0xfc75a0]
00e513d9  ffd2                    CALL RDX
00e513db  4881c468010000          ADD RSP,0x168
00e513e2  5d                      POP RBP
00e513e3  c3                      RET
00e513e4  4881c468010000          ADD RSP,0x168
00e513eb  5d                      POP RBP
00e513ec  c3                      RET
00e513ed  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e513f2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e513f7  e8440962ff              CALL 0x00471d40
00e513fc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e51401  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e51406  e9b5f7ffff              JMP 0x00e50bc0
