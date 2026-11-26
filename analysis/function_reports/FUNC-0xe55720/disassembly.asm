// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesOcr.func1
// function_id: FUNC-0xe55720
// entry: 0xe55720  body_end(excl): 0xe55f6a
// instructions: 384

00e55720  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e55728  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5572c  0f861b080000            JBE 0x00e55f4d
00e55732  55                      PUSH RBP
00e55733  4889e5                  MOV RBP,RSP
00e55736  4881ec68010000          SUB RSP,0x168
00e5573d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e55745  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e5574d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e55754  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e55758  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e55760  4889d8                  MOV RAX,RBX
00e55763  ffd1                    CALL RCX
00e55765  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5576a  7508                    JNZ 0x00e55774
00e5576c  31c9                    XOR ECX,ECX
00e5576e  31db                    XOR EBX,EBX
00e55770  31c0                    XOR EAX,EAX
00e55772  eb42                    JMP 0x00e557b6
00e55774  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5577c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e55783  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5578b  ffd2                    CALL RDX
00e5578d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e55791  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e55795  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5579d  488d05fc021500          LEA RAX,[0xfa5aa0]
00e557a4  e8d7a65bff              CALL 0x0040fe80
00e557a9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e557b1  e86ac362ff              CALL 0x00481b20
00e557b6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e557bb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e557c0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e557c8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e557d0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e557d7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e557df  90                      NOP
00e557e0  ffd6                    CALL RSI
00e557e2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e557ea  488d05ef4f1b00          LEA RAX,[0x100a7e0]
00e557f1  e88acb5bff              CALL 0x00412380
00e557f6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e557fb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e557ff  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e55804  48895010                MOV qword ptr [RAX + 0x10],RDX
00e55808  833dd13d440100          CMP dword ptr [0x022995e0],0x0
00e5580f  750f                    JNZ 0x00e55820
00e55811  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e55819  eb15                    JMP 0x00e55830
00e55820  e87be461ff              CALL 0x00473ca0
00e55825  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e5582d  498933                  MOV qword ptr [R11],RSI
00e55830  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e55838  488930                  MOV qword ptr [RAX],RSI
00e5583b  488d1d5e12ca00          LEA RBX,[0x1af6aa0]
00e55842  4889c1                  MOV RCX,RAX
00e55845  488d0554071500          LEA RAX,[0xfa5fa0]
00e5584c  e82fa75bff              CALL 0x0040ff80
00e55851  4885c0                  TEST RAX,RAX
00e55854  7445                    JZ 0x00e5589b
00e55856  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e5585f  488d0d3a12ca00          LEA RCX,[0x1af6aa0]
00e55866  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5586e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e55876  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e5587e  488d055b461b00          LEA RAX,[0x1009ee0]
00e55885  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5588d  e82ea25bff              CALL 0x0040fac0
00e55892  488d0dff5aca00          LEA RCX,[0x1afb398]
00e55899  eb43                    JMP 0x00e558de
00e5589b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e558a4  488d0df511ca00          LEA RCX,[0x1af6aa0]
00e558ab  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e558b3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e558bb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e558c3  488d05b6711a00          LEA RAX,[0xffca80]
00e558ca  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e558d2  e8e9a15bff              CALL 0x0040fac0
00e558d7  488d0de25aca00          LEA RCX,[0x1afb3c0]
00e558de  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e558e6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e558ea  833def3c440100          CMP dword ptr [0x022995e0],0x0
00e558f1  7410                    JZ 0x00e55903
00e558f3  e8c8e361ff              CALL 0x00473cc0
00e558f8  498903                  MOV qword ptr [R11],RAX
00e558fb  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e558ff  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e55903  48894248                MOV qword ptr [RDX + 0x48],RAX
00e55907  488d05d2932200          LEA RAX,[0x107ece0]
00e5590e  e86dca5bff              CALL 0x00412380
00e55913  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5591b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e55923  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5592a  488d1d2f040c00          LEA RBX,[0xf15d60]
00e55931  4889c6                  MOV RSI,RAX
00e55934  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5593c  4889f1                  MOV RCX,RSI
00e5593f  90                      NOP
00e55940  ffd2                    CALL RDX
00e55942  4885c0                  TEST RAX,RAX
00e55945  0f84b9020000            JZ 0x00e55c04
00e5594b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5594f  4889d8                  MOV RAX,RBX
00e55952  ffd1                    CALL RCX
00e55954  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5595c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e55964  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5596c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e55973  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5597b  ffd2                    CALL RDX
00e5597d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e55985  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e5598a  488d058f690f00          LEA RAX,[0xf4c320]
00e55991  e8eac95bff              CALL 0x00412380
00e55996  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e5599e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e559a6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e559ae  e86da35bff              CALL 0x0040fd20
00e559b3  488d0d064b0e00          LEA RCX,[0xf3a4c0]
00e559ba  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e559c2  48890a                  MOV qword ptr [RDX],RCX
00e559c5  833d143c440100          CMP dword ptr [0x022995e0],0x0
00e559cc  7410                    JZ 0x00e559de
00e559ce  e8ede261ff              CALL 0x00473cc0
00e559d3  498903                  MOV qword ptr [R11],RAX
00e559d6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e559da  49897308                MOV qword ptr [R11 + 0x8],RSI
00e559de  48894208                MOV qword ptr [RDX + 0x8],RAX
00e559e2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e559ea  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e559ef  e82ca35bff              CALL 0x0040fd20
00e559f4  488d0dc54a0e00          LEA RCX,[0xf3a4c0]
00e559fb  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e55a03  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e55a07  833dd23b440100          CMP dword ptr [0x022995e0],0x0
00e55a0e  7410                    JZ 0x00e55a20
00e55a10  e8abe261ff              CALL 0x00473cc0
00e55a15  498903                  MOV qword ptr [R11],RAX
00e55a18  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e55a1c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e55a20  48894218                MOV qword ptr [RDX + 0x18],RAX
00e55a24  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e55a2c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e55a34  4889d1                  MOV RCX,RDX
00e55a37  bf02000000              MOV EDI,0x2
00e55a3c  4889fe                  MOV RSI,RDI
00e55a3f  90                      NOP
00e55a40  e85b64ecff              CALL 0x00d1bea0
00e55a45  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e55a4d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e55a54  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e55a5c  41ffd0                  CALL R8
00e55a5f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e55a63  4889d8                  MOV RAX,RBX
00e55a66  ffd2                    CALL RDX
00e55a68  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e55a70  90                      NOP
00e55a71  bb0c000000              MOV EBX,0xc
00e55a76  488d0520412a00          LEA RAX,[0x10f9b9d]
00e55a7d  0f1f00                  NOP dword ptr [RAX]
00e55a80  e87bb88eff              CALL 0x00741300
00e55a85  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e55a8d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e55a95  488d05647d0f00          LEA RAX,[0xf4d800]
00e55a9c  0f1f4000                NOP dword ptr [RAX]
00e55aa0  e8dbc85bff              CALL 0x00412380
00e55aa5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e55aad  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e55ab5  488d1552c82b00          LEA RDX,[0x111230e]
00e55abc  488910                  MOV qword ptr [RAX],RDX
00e55abf  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e55ac7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e55acf  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e55ad7  488d05822e1e00          LEA RAX,[0x1038960]
00e55ade  6690                    NOP
00e55ae0  e87b235cff              CALL 0x00417e60
00e55ae5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e55aed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e55af5  833de43a440100          CMP dword ptr [0x022995e0],0x0
00e55afc  750a                    JNZ 0x00e55b08
00e55afe  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e55b06  eb17                    JMP 0x00e55b1f
00e55b08  e8b3e161ff              CALL 0x00473cc0
00e55b0d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e55b15  49890b                  MOV qword ptr [R11],RCX
00e55b18  488b10                  MOV RDX,qword ptr [RAX]
00e55b1b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e55b1f  488908                  MOV qword ptr [RAX],RCX
00e55b22  b8e9030000              MOV EAX,0x3e9
00e55b27  bb0a000000              MOV EBX,0xa
00e55b2c  e82f7663ff              CALL 0x0048d160
00e55b31  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e55b39  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e55b3e  488b0d53c84001          MOV RCX,qword ptr [0x02262398]
00e55b45  488d0574971300          LEA RAX,[0xf8f2c0]
00e55b4c  4889cb                  MOV RBX,RCX
00e55b4f  b9e9030000              MOV ECX,0x3e9
00e55b54  e8e7095cff              CALL 0x00416540
00e55b59  488b18                  MOV RBX,qword ptr [RAX]
00e55b5c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e55b60  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e55b69  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e55b72  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e55b7a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e55b82  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e55b87  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e55b8f  31c0                    XOR EAX,EAX
00e55b91  488d3d9880c900          LEA RDI,[0x1aedc30]
00e55b98  be01000000              MOV ESI,0x1
00e55b9d  4c8d05383e2c00          LEA R8,[0x11199dc]
00e55ba4  41b924000000            MOV R9D,0x24
00e55baa  e8713960ff              CALL 0x00459520
00e55baf  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e55bb7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e55bbf  488d05da191700          LEA RAX,[0xfc75a0]
00e55bc6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e55bce  e8ed9e5bff              CALL 0x0040fac0
00e55bd3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e55bdb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e55bdf  bb90010000              MOV EBX,0x190
00e55be4  4889c7                  MOV RDI,RAX
00e55be7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e55bef  4889ca                  MOV RDX,RCX
00e55bf2  488d0da7191700          LEA RCX,[0xfc75a0]
00e55bf9  ffd2                    CALL RDX
00e55bfb  4881c468010000          ADD RSP,0x168
00e55c02  5d                      POP RBP
00e55c03  c3                      RET
00e55c04  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e55c0c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e55c13  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e55c1b  ffd2                    CALL RDX
00e55c1d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e55c25  488d05b44b1b00          LEA RAX,[0x100a7e0]
00e55c2c  e84fc75bff              CALL 0x00412380
00e55c31  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e55c36  48894808                MOV qword ptr [RAX + 0x8],RCX
00e55c3a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e55c3f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e55c43  833d9639440100          CMP dword ptr [0x022995e0],0x0
00e55c4a  750a                    JNZ 0x00e55c56
00e55c4c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e55c54  eb10                    JMP 0x00e55c66
00e55c56  e845e061ff              CALL 0x00473ca0
00e55c5b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e55c63  498913                  MOV qword ptr [R11],RDX
00e55c66  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e55c6e  488910                  MOV qword ptr [RAX],RDX
00e55c71  488d1d280eca00          LEA RBX,[0x1af6aa0]
00e55c78  4889c1                  MOV RCX,RAX
00e55c7b  488d051e031500          LEA RAX,[0xfa5fa0]
00e55c82  e8f9a25bff              CALL 0x0040ff80
00e55c87  4885c0                  TEST RAX,RAX
00e55c8a  743c                    JZ 0x00e55cc8
00e55c8c  488d0d0d0eca00          LEA RCX,[0x1af6aa0]
00e55c93  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e55c9b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e55ca3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e55cab  488d052e421b00          LEA RAX,[0x1009ee0]
00e55cb2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e55cba  e8019e5bff              CALL 0x0040fac0
00e55cbf  488d0dd256ca00          LEA RCX,[0x1afb398]
00e55cc6  eb3a                    JMP 0x00e55d02
00e55cc8  488d0dd10dca00          LEA RCX,[0x1af6aa0]
00e55ccf  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e55cd7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e55cdf  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e55ce7  488d05926d1a00          LEA RAX,[0xffca80]
00e55cee  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e55cf6  e8c59d5bff              CALL 0x0040fac0
00e55cfb  488d0dbe56ca00          LEA RCX,[0x1afb3c0]
00e55d02  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e55d0a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e55d0e  833dcb38440100          CMP dword ptr [0x022995e0],0x0
00e55d15  7410                    JZ 0x00e55d27
00e55d17  e8a4df61ff              CALL 0x00473cc0
00e55d1c  498903                  MOV qword ptr [R11],RAX
00e55d1f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e55d23  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e55d27  48894248                MOV qword ptr [RDX + 0x48],RAX
00e55d2b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e55d34  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e55d3c  488b3a                  MOV RDI,qword ptr [RDX]
00e55d3f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e55d43  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e55d4b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e55d53  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e55d5b  4c8d442460              LEA R8,[RSP + 0x60]
00e55d60  e85b3dffff              CALL 0x00e49ac0
00e55d65  483dc8000000            CMP RAX,0xc8
00e55d6b  0f84d3010000            JZ 0x00e55f44
00e55d71  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e55d76  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e55d7e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e55d83  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e55d88  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e55d90  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e55d97  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e55d9f  90                      NOP
00e55da0  ffd2                    CALL RDX
00e55da2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e55da6  4889d8                  MOV RAX,RBX
00e55da9  ffd1                    CALL RCX
00e55dab  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e55db3  90                      NOP
00e55db4  bb0c000000              MOV EBX,0xc
00e55db9  488d05dd3d2a00          LEA RAX,[0x10f9b9d]
00e55dc0  e83bb58eff              CALL 0x00741300
00e55dc5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e55dcd  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e55dd5  488d05247a0f00          LEA RAX,[0xf4d800]
00e55ddc  0f1f4000                NOP dword ptr [RAX]
00e55de0  e89bc55bff              CALL 0x00412380
00e55de5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e55ded  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e55df5  488d0d12c52b00          LEA RCX,[0x111230e]
00e55dfc  488908                  MOV qword ptr [RAX],RCX
00e55dff  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e55e07  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e55e0f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e55e17  488d05422b1e00          LEA RAX,[0x1038960]
00e55e1e  6690                    NOP
00e55e20  e83b205cff              CALL 0x00417e60
00e55e25  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e55e2d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e55e35  833da437440100          CMP dword ptr [0x022995e0],0x0
00e55e3c  750a                    JNZ 0x00e55e48
00e55e3e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e55e46  eb17                    JMP 0x00e55e5f
00e55e48  e873de61ff              CALL 0x00473cc0
00e55e4d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e55e55  49890b                  MOV qword ptr [R11],RCX
00e55e58  488b10                  MOV RDX,qword ptr [RAX]
00e55e5b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e55e5f  488908                  MOV qword ptr [RAX],RCX
00e55e62  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e55e67  bb0a000000              MOV EBX,0xa
00e55e6c  e8ef7263ff              CALL 0x0048d160
00e55e71  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e55e79  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e55e7e  488b0d13c54001          MOV RCX,qword ptr [0x02262398]
00e55e85  488d0534941300          LEA RAX,[0xf8f2c0]
00e55e8c  4889cb                  MOV RBX,RCX
00e55e8f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e55e94  e8a7065cff              CALL 0x00416540
00e55e99  488b18                  MOV RBX,qword ptr [RAX]
00e55e9c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e55ea0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e55ea9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e55eb2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e55eba  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e55ec2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e55ec7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e55ecf  31c0                    XOR EAX,EAX
00e55ed1  488d3d587dc900          LEA RDI,[0x1aedc30]
00e55ed8  be01000000              MOV ESI,0x1
00e55edd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e55ee5  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e55eea  e8313660ff              CALL 0x00459520
00e55eef  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e55ef7  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e55eff  488d059a161700          LEA RAX,[0xfc75a0]
00e55f06  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e55f0e  e8ad9b5bff              CALL 0x0040fac0
00e55f13  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e55f1b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e55f1f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e55f24  4889c7                  MOV RDI,RAX
00e55f27  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e55f2f  4889ca                  MOV RDX,RCX
00e55f32  488d0d67161700          LEA RCX,[0xfc75a0]
00e55f39  ffd2                    CALL RDX
00e55f3b  4881c468010000          ADD RSP,0x168
00e55f42  5d                      POP RBP
00e55f43  c3                      RET
00e55f44  4881c468010000          ADD RSP,0x168
00e55f4b  5d                      POP RBP
00e55f4c  c3                      RET
00e55f4d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e55f52  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e55f57  e8e4bd61ff              CALL 0x00471d40
00e55f5c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e55f61  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e55f66  e9b5f7ffff              JMP 0x00e55720
