// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForAudioSpeech.func1
// function_id: FUNC-0xe57aa0
// entry: 0xe57aa0  body_end(excl): 0xe582ca
// instructions: 381

00e57aa0  4c8da42418ffffff        LEA R12,[RSP + -0xe8]
00e57aa8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e57aac  0f86fb070000            JBE 0x00e582ad
00e57ab2  55                      PUSH RBP
00e57ab3  4889e5                  MOV RBP,RSP
00e57ab6  4881ec60010000          SUB RSP,0x160
00e57abd  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e57ac5  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e57acd  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e57ad4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e57ad8  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e57ae0  4889d8                  MOV RAX,RBX
00e57ae3  ffd1                    CALL RCX
00e57ae5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e57aea  7508                    JNZ 0x00e57af4
00e57aec  31c9                    XOR ECX,ECX
00e57aee  31db                    XOR EBX,EBX
00e57af0  31c0                    XOR EAX,EAX
00e57af2  eb42                    JMP 0x00e57b36
00e57af4  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e57afc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e57b03  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57b0b  ffd2                    CALL RDX
00e57b0d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e57b11  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e57b15  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e57b1d  488d057cdf1400          LEA RAX,[0xfa5aa0]
00e57b24  e857835bff              CALL 0x0040fe80
00e57b29  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e57b31  e8ea9f62ff              CALL 0x00481b20
00e57b36  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e57b3b  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e57b40  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e57b48  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e57b50  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e57b57  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57b5f  90                      NOP
00e57b60  ffd6                    CALL RSI
00e57b62  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e57b6a  488d056f2c1b00          LEA RAX,[0x100a7e0]
00e57b71  e80aa85bff              CALL 0x00412380
00e57b76  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e57b7b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e57b7f  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e57b84  48895010                MOV qword ptr [RAX + 0x10],RDX
00e57b88  833d511a440100          CMP dword ptr [0x022995e0],0x0
00e57b8f  750f                    JNZ 0x00e57ba0
00e57b91  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e57b99  eb15                    JMP 0x00e57bb0
00e57ba0  e8fbc061ff              CALL 0x00473ca0
00e57ba5  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e57bad  498933                  MOV qword ptr [R11],RSI
00e57bb0  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e57bb8  488930                  MOV qword ptr [RAX],RSI
00e57bbb  488d1ddeeec900          LEA RBX,[0x1af6aa0]
00e57bc2  4889c1                  MOV RCX,RAX
00e57bc5  488d05d4e31400          LEA RAX,[0xfa5fa0]
00e57bcc  e8af835bff              CALL 0x0040ff80
00e57bd1  4885c0                  TEST RAX,RAX
00e57bd4  7445                    JZ 0x00e57c1b
00e57bd6  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e57bdf  488d0dbaeec900          LEA RCX,[0x1af6aa0]
00e57be6  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e57bee  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e57bf6  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00e57bfe  488d05db221b00          LEA RAX,[0x1009ee0]
00e57c05  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e57c0d  e8ae7e5bff              CALL 0x0040fac0
00e57c12  488d0d7f37ca00          LEA RCX,[0x1afb398]
00e57c19  eb43                    JMP 0x00e57c5e
00e57c1b  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e57c24  488d0d75eec900          LEA RCX,[0x1af6aa0]
00e57c2b  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e57c33  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e57c3b  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e57c43  488d05364e1a00          LEA RAX,[0xffca80]
00e57c4a  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e57c52  e8697e5bff              CALL 0x0040fac0
00e57c57  488d0d6237ca00          LEA RCX,[0x1afb3c0]
00e57c5e  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e57c66  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e57c6a  833d6f19440100          CMP dword ptr [0x022995e0],0x0
00e57c71  7410                    JZ 0x00e57c83
00e57c73  e848c061ff              CALL 0x00473cc0
00e57c78  498903                  MOV qword ptr [R11],RAX
00e57c7b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e57c7f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e57c83  48894248                MOV qword ptr [RDX + 0x48],RAX
00e57c87  488d05f2122300          LEA RAX,[0x1088f80]
00e57c8e  e8eda65bff              CALL 0x00412380
00e57c93  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e57c9b  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e57ca3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e57caa  488d1d6fda0b00          LEA RBX,[0xf15720]
00e57cb1  4889c6                  MOV RSI,RAX
00e57cb4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57cbc  4889f1                  MOV RCX,RSI
00e57cbf  90                      NOP
00e57cc0  ffd2                    CALL RDX
00e57cc2  4885c0                  TEST RAX,RAX
00e57cc5  0f84a5020000            JZ 0x00e57f70
00e57ccb  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e57ccf  4889d8                  MOV RAX,RBX
00e57cd2  ffd1                    CALL RCX
00e57cd4  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e57cdc  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e57ce1  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e57ce9  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e57cf0  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57cf8  ffd2                    CALL RDX
00e57cfa  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e57d02  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e57d07  488d0512460f00          LEA RAX,[0xf4c320]
00e57d0e  e86da65bff              CALL 0x00412380
00e57d13  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e57d1b  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e57d20  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e57d28  e8f37f5bff              CALL 0x0040fd20
00e57d2d  488d0d8c270e00          LEA RCX,[0xf3a4c0]
00e57d34  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e57d3c  48890a                  MOV qword ptr [RDX],RCX
00e57d3f  833d9a18440100          CMP dword ptr [0x022995e0],0x0
00e57d46  7410                    JZ 0x00e57d58
00e57d48  e873bf61ff              CALL 0x00473cc0
00e57d4d  498903                  MOV qword ptr [R11],RAX
00e57d50  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e57d54  49897308                MOV qword ptr [R11 + 0x8],RSI
00e57d58  48894208                MOV qword ptr [RDX + 0x8],RAX
00e57d5c  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e57d64  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e57d69  e8b27f5bff              CALL 0x0040fd20
00e57d6e  488d0d4b270e00          LEA RCX,[0xf3a4c0]
00e57d75  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e57d7d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e57d81  833d5818440100          CMP dword ptr [0x022995e0],0x0
00e57d88  7410                    JZ 0x00e57d9a
00e57d8a  e831bf61ff              CALL 0x00473cc0
00e57d8f  498903                  MOV qword ptr [R11],RAX
00e57d92  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e57d96  4d894308                MOV qword ptr [R11 + 0x8],R8
00e57d9a  48894218                MOV qword ptr [RDX + 0x18],RAX
00e57d9e  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e57da6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e57dae  4889d1                  MOV RCX,RDX
00e57db1  bf02000000              MOV EDI,0x2
00e57db6  4889fe                  MOV RSI,RDI
00e57db9  e8e240ecff              CALL 0x00d1bea0
00e57dbe  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e57dc6  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e57dcd  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57dd5  41ffd0                  CALL R8
00e57dd8  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e57ddc  4889d8                  MOV RAX,RBX
00e57ddf  90                      NOP
00e57de0  ffd2                    CALL RDX
00e57de2  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e57dea  90                      NOP
00e57deb  bb0c000000              MOV EBX,0xc
00e57df0  488d05a61d2a00          LEA RAX,[0x10f9b9d]
00e57df7  e804958eff              CALL 0x00741300
00e57dfc  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e57e04  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e57e09  488d05f0590f00          LEA RAX,[0xf4d800]
00e57e10  e86ba55bff              CALL 0x00412380
00e57e15  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e57e1d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e57e25  488d15e2a42b00          LEA RDX,[0x111230e]
00e57e2c  488910                  MOV qword ptr [RAX],RDX
00e57e2f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e57e37  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e57e3f  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e57e44  488d05150b1e00          LEA RAX,[0x1038960]
00e57e4b  e810005cff              CALL 0x00417e60
00e57e50  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e57e58  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e57e60  833d7917440100          CMP dword ptr [0x022995e0],0x0
00e57e67  750a                    JNZ 0x00e57e73
00e57e69  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e57e71  eb17                    JMP 0x00e57e8a
00e57e73  e848be61ff              CALL 0x00473cc0
00e57e78  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e57e80  49890b                  MOV qword ptr [R11],RCX
00e57e83  488b10                  MOV RDX,qword ptr [RAX]
00e57e86  49895308                MOV qword ptr [R11 + 0x8],RDX
00e57e8a  488908                  MOV qword ptr [RAX],RCX
00e57e8d  b8e9030000              MOV EAX,0x3e9
00e57e92  bb0a000000              MOV EBX,0xa
00e57e97  e8c45263ff              CALL 0x0048d160
00e57e9c  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e57ea4  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e57ea9  488b0de8a44001          MOV RCX,qword ptr [0x02262398]
00e57eb0  488d0509741300          LEA RAX,[0xf8f2c0]
00e57eb7  4889cb                  MOV RBX,RCX
00e57eba  b9e9030000              MOV ECX,0x3e9
00e57ebf  90                      NOP
00e57ec0  e87be65bff              CALL 0x00416540
00e57ec5  488b18                  MOV RBX,qword ptr [RAX]
00e57ec8  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e57ecc  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00e57ed5  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e57ede  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e57ee6  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00e57eee  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e57ef3  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e57efb  31c0                    XOR EAX,EAX
00e57efd  488d3d2c5dc900          LEA RDI,[0x1aedc30]
00e57f04  be01000000              MOV ESI,0x1
00e57f09  4c8d05cc1a2c00          LEA R8,[0x11199dc]
00e57f10  41b924000000            MOV R9D,0x24
00e57f16  e8051660ff              CALL 0x00459520
00e57f1b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e57f23  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e57f2b  488d056ef61600          LEA RAX,[0xfc75a0]
00e57f32  488d9c2440010000        LEA RBX,[RSP + 0x140]
00e57f3a  e8817b5bff              CALL 0x0040fac0
00e57f3f  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e57f47  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e57f4b  bb90010000              MOV EBX,0x190
00e57f50  4889c7                  MOV RDI,RAX
00e57f53  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57f5b  4889ca                  MOV RDX,RCX
00e57f5e  488d0d3bf61600          LEA RCX,[0xfc75a0]
00e57f65  ffd2                    CALL RDX
00e57f67  4881c460010000          ADD RSP,0x160
00e57f6e  5d                      POP RBP
00e57f6f  c3                      RET
00e57f70  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e57f78  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e57f7f  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e57f87  ffd2                    CALL RDX
00e57f89  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e57f91  488d0548281b00          LEA RAX,[0x100a7e0]
00e57f98  e8e3a35bff              CALL 0x00412380
00e57f9d  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e57fa2  48894808                MOV qword ptr [RAX + 0x8],RCX
00e57fa6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e57fab  48894810                MOV qword ptr [RAX + 0x10],RCX
00e57faf  833d2a16440100          CMP dword ptr [0x022995e0],0x0
00e57fb6  750a                    JNZ 0x00e57fc2
00e57fb8  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e57fc0  eb10                    JMP 0x00e57fd2
00e57fc2  e8d9bc61ff              CALL 0x00473ca0
00e57fc7  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e57fcf  498913                  MOV qword ptr [R11],RDX
00e57fd2  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e57fda  488910                  MOV qword ptr [RAX],RDX
00e57fdd  488d1dbceac900          LEA RBX,[0x1af6aa0]
00e57fe4  4889c1                  MOV RCX,RAX
00e57fe7  488d05b2df1400          LEA RAX,[0xfa5fa0]
00e57fee  e88d7f5bff              CALL 0x0040ff80
00e57ff3  4885c0                  TEST RAX,RAX
00e57ff6  743c                    JZ 0x00e58034
00e57ff8  488d0da1eac900          LEA RCX,[0x1af6aa0]
00e57fff  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e58007  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e5800f  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e58017  488d05c21e1b00          LEA RAX,[0x1009ee0]
00e5801e  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e58026  e8957a5bff              CALL 0x0040fac0
00e5802b  488d0d6633ca00          LEA RCX,[0x1afb398]
00e58032  eb3a                    JMP 0x00e5806e
00e58034  488d0d65eac900          LEA RCX,[0x1af6aa0]
00e5803b  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e58043  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e5804b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e58053  488d05264a1a00          LEA RAX,[0xffca80]
00e5805a  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e58062  e8597a5bff              CALL 0x0040fac0
00e58067  488d0d5233ca00          LEA RCX,[0x1afb3c0]
00e5806e  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e58076  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5807a  833d5f15440100          CMP dword ptr [0x022995e0],0x0
00e58081  7410                    JZ 0x00e58093
00e58083  e838bc61ff              CALL 0x00473cc0
00e58088  498903                  MOV qword ptr [R11],RAX
00e5808b  4c8b5248                MOV R10,qword ptr [RDX + 0x48]
00e5808f  4d895308                MOV qword ptr [R11 + 0x8],R10
00e58093  48894248                MOV qword ptr [RDX + 0x48],RAX
00e58097  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e5809f  488b3a                  MOV RDI,qword ptr [RDX]
00e580a2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e580a6  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e580aa  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e580ae  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e580b6  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e580be  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e580c6  e8352affff              CALL 0x00e4ab00
00e580cb  483dc8000000            CMP RAX,0xc8
00e580d1  0f84cd010000            JZ 0x00e582a4
00e580d7  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e580dc  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e580e1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e580e6  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e580ee  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e580f6  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e580fd  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e58105  ffd2                    CALL RDX
00e58107  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5810b  4889d8                  MOV RAX,RBX
00e5810e  ffd1                    CALL RCX
00e58110  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e58118  90                      NOP
00e58119  bb0c000000              MOV EBX,0xc
00e5811e  488d05781a2a00          LEA RAX,[0x10f9b9d]
00e58125  e8d6918eff              CALL 0x00741300
00e5812a  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e58132  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e58137  488d05c2560f00          LEA RAX,[0xf4d800]
00e5813e  6690                    NOP
00e58140  e83ba25bff              CALL 0x00412380
00e58145  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e5814d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e58155  488d0db2a12b00          LEA RCX,[0x111230e]
00e5815c  488908                  MOV qword ptr [RAX],RCX
00e5815f  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e58167  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e5816f  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e58174  488d05e5071e00          LEA RAX,[0x1038960]
00e5817b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e58180  e8dbfc5bff              CALL 0x00417e60
00e58185  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5818d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e58195  833d4414440100          CMP dword ptr [0x022995e0],0x0
00e5819c  750a                    JNZ 0x00e581a8
00e5819e  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e581a6  eb17                    JMP 0x00e581bf
00e581a8  e813bb61ff              CALL 0x00473cc0
00e581ad  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e581b5  49890b                  MOV qword ptr [R11],RCX
00e581b8  488b10                  MOV RDX,qword ptr [RAX]
00e581bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e581bf  488908                  MOV qword ptr [RAX],RCX
00e581c2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e581c7  bb0a000000              MOV EBX,0xa
00e581cc  e88f4f63ff              CALL 0x0048d160
00e581d1  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e581d9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e581de  488b0db3a14001          MOV RCX,qword ptr [0x02262398]
00e581e5  488d05d4701300          LEA RAX,[0xf8f2c0]
00e581ec  4889cb                  MOV RBX,RCX
00e581ef  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e581f4  e847e35bff              CALL 0x00416540
00e581f9  488b18                  MOV RBX,qword ptr [RAX]
00e581fc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e58200  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e58209  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00e58212  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e5821a  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e58222  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e58227  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e5822f  31c0                    XOR EAX,EAX
00e58231  488d3df859c900          LEA RDI,[0x1aedc30]
00e58238  be01000000              MOV ESI,0x1
00e5823d  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00e58245  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e5824a  e8d11260ff              CALL 0x00459520
00e5824f  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e58257  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e5825f  488d053af31600          LEA RAX,[0xfc75a0]
00e58266  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e5826e  e84d785bff              CALL 0x0040fac0
00e58273  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e5827b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5827f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e58284  4889c7                  MOV RDI,RAX
00e58287  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e5828f  4889ca                  MOV RDX,RCX
00e58292  488d0d07f31600          LEA RCX,[0xfc75a0]
00e58299  ffd2                    CALL RDX
00e5829b  4881c460010000          ADD RSP,0x160
00e582a2  5d                      POP RBP
00e582a3  c3                      RET
00e582a4  4881c460010000          ADD RSP,0x160
00e582ab  5d                      POP RBP
00e582ac  c3                      RET
00e582ad  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e582b2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e582b7  e8849a61ff              CALL 0x00471d40
00e582bc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e582c1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e582c6  e9d5f7ffff              JMP 0x00e57aa0
