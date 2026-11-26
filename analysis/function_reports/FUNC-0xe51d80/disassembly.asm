// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSamClickMatting.func1
// function_id: FUNC-0xe51d80
// entry: 0xe51d80  body_end(excl): 0xe525ca
// instructions: 384

00e51d80  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e51d88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e51d8c  0f861b080000            JBE 0x00e525ad
00e51d92  55                      PUSH RBP
00e51d93  4889e5                  MOV RBP,RSP
00e51d96  4881ec68010000          SUB RSP,0x168
00e51d9d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e51da5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e51dad  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e51db4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e51db8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e51dc0  4889d8                  MOV RAX,RBX
00e51dc3  ffd1                    CALL RCX
00e51dc5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e51dca  7508                    JNZ 0x00e51dd4
00e51dcc  31c9                    XOR ECX,ECX
00e51dce  31db                    XOR EBX,EBX
00e51dd0  31c0                    XOR EAX,EAX
00e51dd2  eb42                    JMP 0x00e51e16
00e51dd4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e51ddc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e51de3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e51deb  ffd2                    CALL RDX
00e51ded  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e51df1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e51df5  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e51dfd  488d059c3c1500          LEA RAX,[0xfa5aa0]
00e51e04  e877e05bff              CALL 0x0040fe80
00e51e09  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e51e11  e80afd62ff              CALL 0x00481b20
00e51e16  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e51e1b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e51e20  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e51e28  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e51e30  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e51e37  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e51e3f  90                      NOP
00e51e40  ffd6                    CALL RSI
00e51e42  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e51e4a  488d058f891b00          LEA RAX,[0x100a7e0]
00e51e51  e82a055cff              CALL 0x00412380
00e51e56  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e51e5b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e51e5f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e51e64  48895010                MOV qword ptr [RAX + 0x10],RDX
00e51e68  833d7177440100          CMP dword ptr [0x022995e0],0x0
00e51e6f  750f                    JNZ 0x00e51e80
00e51e71  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e51e79  eb15                    JMP 0x00e51e90
00e51e80  e81b1e62ff              CALL 0x00473ca0
00e51e85  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e51e8d  498933                  MOV qword ptr [R11],RSI
00e51e90  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e51e98  488930                  MOV qword ptr [RAX],RSI
00e51e9b  488d1dfe4bca00          LEA RBX,[0x1af6aa0]
00e51ea2  4889c1                  MOV RCX,RAX
00e51ea5  488d05f4401500          LEA RAX,[0xfa5fa0]
00e51eac  e8cfe05bff              CALL 0x0040ff80
00e51eb1  4885c0                  TEST RAX,RAX
00e51eb4  7445                    JZ 0x00e51efb
00e51eb6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e51ebf  488d0dda4bca00          LEA RCX,[0x1af6aa0]
00e51ec6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e51ece  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e51ed6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e51ede  488d05fb7f1b00          LEA RAX,[0x1009ee0]
00e51ee5  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e51eed  e8cedb5bff              CALL 0x0040fac0
00e51ef2  488d0d9f94ca00          LEA RCX,[0x1afb398]
00e51ef9  eb43                    JMP 0x00e51f3e
00e51efb  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e51f04  488d0d954bca00          LEA RCX,[0x1af6aa0]
00e51f0b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e51f13  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e51f1b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e51f23  488d0556ab1a00          LEA RAX,[0xffca80]
00e51f2a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e51f32  e889db5bff              CALL 0x0040fac0
00e51f37  488d0d8294ca00          LEA RCX,[0x1afb3c0]
00e51f3e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e51f46  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e51f4a  833d8f76440100          CMP dword ptr [0x022995e0],0x0
00e51f51  7410                    JZ 0x00e51f63
00e51f53  e8681d62ff              CALL 0x00473cc0
00e51f58  498903                  MOV qword ptr [R11],RAX
00e51f5b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e51f5f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e51f63  48894248                MOV qword ptr [RDX + 0x48],RAX
00e51f67  488d05d2de2500          LEA RAX,[0x10afe40]
00e51f6e  e80d045cff              CALL 0x00412380
00e51f73  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e51f7b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e51f83  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e51f8a  488d1d0f3f0c00          LEA RBX,[0xf15ea0]
00e51f91  4889c6                  MOV RSI,RAX
00e51f94  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e51f9c  4889f1                  MOV RCX,RSI
00e51f9f  90                      NOP
00e51fa0  ffd2                    CALL RDX
00e51fa2  4885c0                  TEST RAX,RAX
00e51fa5  0f84b9020000            JZ 0x00e52264
00e51fab  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e51faf  4889d8                  MOV RAX,RBX
00e51fb2  ffd1                    CALL RCX
00e51fb4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e51fbc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e51fc4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e51fcc  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e51fd3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e51fdb  ffd2                    CALL RDX
00e51fdd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e51fe5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e51fea  488d052fa30f00          LEA RAX,[0xf4c320]
00e51ff1  e88a035cff              CALL 0x00412380
00e51ff6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e51ffe  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e52006  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e5200e  e80ddd5bff              CALL 0x0040fd20
00e52013  488d0da6840e00          LEA RCX,[0xf3a4c0]
00e5201a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e52022  48890a                  MOV qword ptr [RDX],RCX
00e52025  833db475440100          CMP dword ptr [0x022995e0],0x0
00e5202c  7410                    JZ 0x00e5203e
00e5202e  e88d1c62ff              CALL 0x00473cc0
00e52033  498903                  MOV qword ptr [R11],RAX
00e52036  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5203a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5203e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e52042  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e5204a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5204f  e8ccdc5bff              CALL 0x0040fd20
00e52054  488d0d65840e00          LEA RCX,[0xf3a4c0]
00e5205b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e52063  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e52067  833d7275440100          CMP dword ptr [0x022995e0],0x0
00e5206e  7410                    JZ 0x00e52080
00e52070  e84b1c62ff              CALL 0x00473cc0
00e52075  498903                  MOV qword ptr [R11],RAX
00e52078  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5207c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e52080  48894218                MOV qword ptr [RDX + 0x18],RAX
00e52084  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e5208c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e52094  4889d1                  MOV RCX,RDX
00e52097  bf02000000              MOV EDI,0x2
00e5209c  4889fe                  MOV RSI,RDI
00e5209f  90                      NOP
00e520a0  e8fb9decff              CALL 0x00d1bea0
00e520a5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e520ad  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e520b4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e520bc  41ffd0                  CALL R8
00e520bf  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e520c3  4889d8                  MOV RAX,RBX
00e520c6  ffd2                    CALL RDX
00e520c8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e520d0  90                      NOP
00e520d1  bb0c000000              MOV EBX,0xc
00e520d6  488d05c07a2a00          LEA RAX,[0x10f9b9d]
00e520dd  0f1f00                  NOP dword ptr [RAX]
00e520e0  e81bf28eff              CALL 0x00741300
00e520e5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e520ed  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e520f5  488d0504b70f00          LEA RAX,[0xf4d800]
00e520fc  0f1f4000                NOP dword ptr [RAX]
00e52100  e87b025cff              CALL 0x00412380
00e52105  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e5210d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e52115  488d15f2012c00          LEA RDX,[0x111230e]
00e5211c  488910                  MOV qword ptr [RAX],RDX
00e5211f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e52127  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5212f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e52137  488d0522681e00          LEA RAX,[0x1038960]
00e5213e  6690                    NOP
00e52140  e81b5d5cff              CALL 0x00417e60
00e52145  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5214d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e52155  833d8474440100          CMP dword ptr [0x022995e0],0x0
00e5215c  750a                    JNZ 0x00e52168
00e5215e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e52166  eb17                    JMP 0x00e5217f
00e52168  e8531b62ff              CALL 0x00473cc0
00e5216d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e52175  49890b                  MOV qword ptr [R11],RCX
00e52178  488b10                  MOV RDX,qword ptr [RAX]
00e5217b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5217f  488908                  MOV qword ptr [RAX],RCX
00e52182  b8e9030000              MOV EAX,0x3e9
00e52187  bb0a000000              MOV EBX,0xa
00e5218c  e8cfaf63ff              CALL 0x0048d160
00e52191  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e52199  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5219e  488b0df3014101          MOV RCX,qword ptr [0x02262398]
00e521a5  488d0514d11300          LEA RAX,[0xf8f2c0]
00e521ac  4889cb                  MOV RBX,RCX
00e521af  b9e9030000              MOV ECX,0x3e9
00e521b4  e887435cff              CALL 0x00416540
00e521b9  488b18                  MOV RBX,qword ptr [RAX]
00e521bc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e521c0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e521c9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e521d2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e521da  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e521e2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e521e7  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e521ef  31c0                    XOR EAX,EAX
00e521f1  488d3d38bac900          LEA RDI,[0x1aedc30]
00e521f8  be01000000              MOV ESI,0x1
00e521fd  4c8d05d8772c00          LEA R8,[0x11199dc]
00e52204  41b924000000            MOV R9D,0x24
00e5220a  e8117360ff              CALL 0x00459520
00e5220f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e52217  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e5221f  488d057a531700          LEA RAX,[0xfc75a0]
00e52226  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e5222e  e88dd85bff              CALL 0x0040fac0
00e52233  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5223b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5223f  bb90010000              MOV EBX,0x190
00e52244  4889c7                  MOV RDI,RAX
00e52247  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5224f  4889ca                  MOV RDX,RCX
00e52252  488d0d47531700          LEA RCX,[0xfc75a0]
00e52259  ffd2                    CALL RDX
00e5225b  4881c468010000          ADD RSP,0x168
00e52262  5d                      POP RBP
00e52263  c3                      RET
00e52264  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5226c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e52273  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5227b  ffd2                    CALL RDX
00e5227d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e52285  488d0554851b00          LEA RAX,[0x100a7e0]
00e5228c  e8ef005cff              CALL 0x00412380
00e52291  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e52296  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5229a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e5229f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e522a3  833d3673440100          CMP dword ptr [0x022995e0],0x0
00e522aa  750a                    JNZ 0x00e522b6
00e522ac  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e522b4  eb10                    JMP 0x00e522c6
00e522b6  e8e51962ff              CALL 0x00473ca0
00e522bb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e522c3  498913                  MOV qword ptr [R11],RDX
00e522c6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e522ce  488910                  MOV qword ptr [RAX],RDX
00e522d1  488d1dc847ca00          LEA RBX,[0x1af6aa0]
00e522d8  4889c1                  MOV RCX,RAX
00e522db  488d05be3c1500          LEA RAX,[0xfa5fa0]
00e522e2  e899dc5bff              CALL 0x0040ff80
00e522e7  4885c0                  TEST RAX,RAX
00e522ea  743c                    JZ 0x00e52328
00e522ec  488d0dad47ca00          LEA RCX,[0x1af6aa0]
00e522f3  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e522fb  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e52303  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e5230b  488d05ce7b1b00          LEA RAX,[0x1009ee0]
00e52312  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5231a  e8a1d75bff              CALL 0x0040fac0
00e5231f  488d0d7290ca00          LEA RCX,[0x1afb398]
00e52326  eb3a                    JMP 0x00e52362
00e52328  488d0d7147ca00          LEA RCX,[0x1af6aa0]
00e5232f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e52337  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e5233f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e52347  488d0532a71a00          LEA RAX,[0xffca80]
00e5234e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e52356  e865d75bff              CALL 0x0040fac0
00e5235b  488d0d5e90ca00          LEA RCX,[0x1afb3c0]
00e52362  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e5236a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5236e  833d6b72440100          CMP dword ptr [0x022995e0],0x0
00e52375  7410                    JZ 0x00e52387
00e52377  e8441962ff              CALL 0x00473cc0
00e5237c  498903                  MOV qword ptr [R11],RAX
00e5237f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e52383  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e52387  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5238b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e52394  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e5239c  488b3a                  MOV RDI,qword ptr [RDX]
00e5239f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e523a3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e523ab  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e523b3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e523bb  4c8d442460              LEA R8,[RSP + 0x60]
00e523c0  e8fb76ffff              CALL 0x00e49ac0
00e523c5  483dc8000000            CMP RAX,0xc8
00e523cb  0f84d3010000            JZ 0x00e525a4
00e523d1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e523d6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e523de  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e523e3  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e523e8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e523f0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e523f7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e523ff  90                      NOP
00e52400  ffd2                    CALL RDX
00e52402  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e52406  4889d8                  MOV RAX,RBX
00e52409  ffd1                    CALL RCX
00e5240b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e52413  90                      NOP
00e52414  bb0c000000              MOV EBX,0xc
00e52419  488d057d772a00          LEA RAX,[0x10f9b9d]
00e52420  e8dbee8eff              CALL 0x00741300
00e52425  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5242d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e52435  488d05c4b30f00          LEA RAX,[0xf4d800]
00e5243c  0f1f4000                NOP dword ptr [RAX]
00e52440  e83bff5bff              CALL 0x00412380
00e52445  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5244d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e52455  488d0db2fe2b00          LEA RCX,[0x111230e]
00e5245c  488908                  MOV qword ptr [RAX],RCX
00e5245f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e52467  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5246f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e52477  488d05e2641e00          LEA RAX,[0x1038960]
00e5247e  6690                    NOP
00e52480  e8db595cff              CALL 0x00417e60
00e52485  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5248d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e52495  833d4471440100          CMP dword ptr [0x022995e0],0x0
00e5249c  750a                    JNZ 0x00e524a8
00e5249e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e524a6  eb17                    JMP 0x00e524bf
00e524a8  e8131862ff              CALL 0x00473cc0
00e524ad  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e524b5  49890b                  MOV qword ptr [R11],RCX
00e524b8  488b10                  MOV RDX,qword ptr [RAX]
00e524bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e524bf  488908                  MOV qword ptr [RAX],RCX
00e524c2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e524c7  bb0a000000              MOV EBX,0xa
00e524cc  e88fac63ff              CALL 0x0048d160
00e524d1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e524d9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e524de  488b0db3fe4001          MOV RCX,qword ptr [0x02262398]
00e524e5  488d05d4cd1300          LEA RAX,[0xf8f2c0]
00e524ec  4889cb                  MOV RBX,RCX
00e524ef  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e524f4  e847405cff              CALL 0x00416540
00e524f9  488b18                  MOV RBX,qword ptr [RAX]
00e524fc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e52500  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e52509  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e52512  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5251a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e52522  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e52527  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e5252f  31c0                    XOR EAX,EAX
00e52531  488d3df8b6c900          LEA RDI,[0x1aedc30]
00e52538  be01000000              MOV ESI,0x1
00e5253d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e52545  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e5254a  e8d16f60ff              CALL 0x00459520
00e5254f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e52557  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e5255f  488d053a501700          LEA RAX,[0xfc75a0]
00e52566  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e5256e  e84dd55bff              CALL 0x0040fac0
00e52573  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5257b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5257f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e52584  4889c7                  MOV RDI,RAX
00e52587  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5258f  4889ca                  MOV RDX,RCX
00e52592  488d0d07501700          LEA RCX,[0xfc75a0]
00e52599  ffd2                    CALL RDX
00e5259b  4881c468010000          ADD RSP,0x168
00e525a2  5d                      POP RBP
00e525a3  c3                      RET
00e525a4  4881c468010000          ADD RSP,0x168
00e525ab  5d                      POP RBP
00e525ac  c3                      RET
00e525ad  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e525b2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e525b7  e884f761ff              CALL 0x00471d40
00e525bc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e525c1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e525c6  e9b5f7ffff              JMP 0x00e51d80
