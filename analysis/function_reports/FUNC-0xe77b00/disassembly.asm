// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesAutoRmWatermark
// function_id: FUNC-0xe77b00
// entry: 0xe77b00  body_end(excl): 0xe78825
// instructions: 589

00e77b00  4c8da42460fcffff        LEA R12,[RSP + -0x3a0]
00e77b08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e77b0c  0f86ec0c0000            JBE 0x00e787fe
00e77b12  55                      PUSH RBP
00e77b13  4889e5                  MOV RBP,RSP
00e77b16  4881ec18040000          SUB RSP,0x418
00e77b1d  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e77b25  48899c2430040000        MOV qword ptr [RSP + 0x430],RBX
00e77b2d  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00e77b35  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e77b3c  4889c8                  MOV RAX,RCX
00e77b3f  90                      NOP
00e77b40  ffd2                    CALL RDX
00e77b42  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e77b47  7508                    JNZ 0x00e77b51
00e77b49  31c9                    XOR ECX,ECX
00e77b4b  31db                    XOR EBX,EBX
00e77b4d  31c0                    XOR EAX,EAX
00e77b4f  eb42                    JMP 0x00e77b93
00e77b51  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e77b59  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e77b60  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77b68  ffd2                    CALL RDX
00e77b6a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e77b6e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e77b72  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e77b7a  488d051fdf1200          LEA RAX,[0xfa5aa0]
00e77b81  e8fa8259ff              CALL 0x0040fe80
00e77b86  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e77b8e  e88d9f60ff              CALL 0x00481b20
00e77b93  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e77b9b  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e77ba3  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e77bab  488b942430040000        MOV RDX,qword ptr [RSP + 0x430]
00e77bb3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e77bba  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77bc2  ffd6                    CALL RSI
00e77bc4  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e77bcc  488d050d2c1900          LEA RAX,[0x100a7e0]
00e77bd3  e8a8a759ff              CALL 0x00412380
00e77bd8  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e77be0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e77be4  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e77bec  48895010                MOV qword ptr [RAX + 0x10],RDX
00e77bf0  833de919420100          CMP dword ptr [0x022995e0],0x0
00e77bf7  750a                    JNZ 0x00e77c03
00e77bf9  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e77c01  eb10                    JMP 0x00e77c13
00e77c03  e898c05fff              CALL 0x00473ca0
00e77c08  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e77c10  498933                  MOV qword ptr [R11],RSI
00e77c13  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e77c1b  488930                  MOV qword ptr [RAX],RSI
00e77c1e  488d1d7beec700          LEA RBX,[0x1af6aa0]
00e77c25  4889c1                  MOV RCX,RAX
00e77c28  488d0571e31200          LEA RAX,[0xfa5fa0]
00e77c2f  e84c8359ff              CALL 0x0040ff80
00e77c34  4885c0                  TEST RAX,RAX
00e77c37  7445                    JZ 0x00e77c7e
00e77c39  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e77c42  488d0d57eec700          LEA RCX,[0x1af6aa0]
00e77c49  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e77c51  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e77c59  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e77c61  488d0578221900          LEA RAX,[0x1009ee0]
00e77c68  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e77c70  e84b7e59ff              CALL 0x0040fac0
00e77c75  488d0d1c37c800          LEA RCX,[0x1afb398]
00e77c7c  eb43                    JMP 0x00e77cc1
00e77c7e  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e77c87  488d0d12eec700          LEA RCX,[0x1af6aa0]
00e77c8e  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e77c96  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e77c9e  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00e77ca6  488d05d34d1800          LEA RAX,[0xffca80]
00e77cad  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e77cb5  e8067e59ff              CALL 0x0040fac0
00e77cba  488d0dff36c800          LEA RCX,[0x1afb3c0]
00e77cc1  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e77cc9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e77ccd  833d0c19420100          CMP dword ptr [0x022995e0],0x0
00e77cd4  7410                    JZ 0x00e77ce6
00e77cd6  e8e5bf5fff              CALL 0x00473cc0
00e77cdb  498903                  MOV qword ptr [R11],RAX
00e77cde  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e77ce2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e77ce6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e77cea  488d058f6c2000          LEA RAX,[0x107e980]
00e77cf1  e88aa659ff              CALL 0x00412380
00e77cf6  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e77cfe  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e77d06  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e77d0d  488d1dccdd0900          LEA RBX,[0xf15ae0]
00e77d14  4889c6                  MOV RSI,RAX
00e77d17  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77d1f  4889f1                  MOV RCX,RSI
00e77d22  ffd2                    CALL RDX
00e77d24  4885c0                  TEST RAX,RAX
00e77d27  0f841e010000            JZ 0x00e77e4b
00e77d2d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e77d31  4889d8                  MOV RAX,RBX
00e77d34  ffd1                    CALL RCX
00e77d36  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e77d3e  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e77d46  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e77d4e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e77d55  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77d5d  ffd2                    CALL RDX
00e77d5f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e77d67  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e77d6f  488d05aa450d00          LEA RAX,[0xf4c320]
00e77d76  e805a659ff              CALL 0x00412380
00e77d7b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e77d83  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e77d8b  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e77d93  e8887f59ff              CALL 0x0040fd20
00e77d98  488d0d21270c00          LEA RCX,[0xf3a4c0]
00e77d9f  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e77da7  48890a                  MOV qword ptr [RDX],RCX
00e77daa  833d2f18420100          CMP dword ptr [0x022995e0],0x0
00e77db1  7410                    JZ 0x00e77dc3
00e77db3  e808bf5fff              CALL 0x00473cc0
00e77db8  498903                  MOV qword ptr [R11],RAX
00e77dbb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e77dbf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e77dc3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e77dc7  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e77dcf  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e77dd7  e8447f59ff              CALL 0x0040fd20
00e77ddc  488d0ddd260c00          LEA RCX,[0xf3a4c0]
00e77de3  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e77deb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e77def  833dea17420100          CMP dword ptr [0x022995e0],0x0
00e77df6  7410                    JZ 0x00e77e08
00e77df8  e8c3be5fff              CALL 0x00473cc0
00e77dfd  498903                  MOV qword ptr [R11],RAX
00e77e00  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e77e04  4d894308                MOV qword ptr [R11 + 0x8],R8
00e77e08  48894218                MOV qword ptr [RDX + 0x18],RAX
00e77e0c  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e77e14  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e77e1c  4889d1                  MOV RCX,RDX
00e77e1f  bf02000000              MOV EDI,0x2
00e77e24  4889fe                  MOV RSI,RDI
00e77e27  e87440eaff              CALL 0x00d1bea0
00e77e2c  b890010000              MOV EAX,0x190
00e77e31  bbe9030000              MOV EBX,0x3e9
00e77e36  488d0d9f1b2a00          LEA RCX,[0x11199dc]
00e77e3d  bf24000000              MOV EDI,0x24
00e77e42  4881c418040000          ADD RSP,0x418
00e77e49  5d                      POP RBP
00e77e4a  c3                      RET
00e77e4b  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e77e53  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e77e5a  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e77e62  ffd2                    CALL RDX
00e77e64  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e77e6c  488d056d291900          LEA RAX,[0x100a7e0]
00e77e73  e808a559ff              CALL 0x00412380
00e77e78  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e77e80  48894808                MOV qword ptr [RAX + 0x8],RCX
00e77e84  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e77e8c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e77e90  833d4917420100          CMP dword ptr [0x022995e0],0x0
00e77e97  750a                    JNZ 0x00e77ea3
00e77e99  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e77ea1  eb10                    JMP 0x00e77eb3
00e77ea3  e8f8bd5fff              CALL 0x00473ca0
00e77ea8  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e77eb0  498913                  MOV qword ptr [R11],RDX
00e77eb3  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e77ebb  488910                  MOV qword ptr [RAX],RDX
00e77ebe  488d1ddbebc700          LEA RBX,[0x1af6aa0]
00e77ec5  4889c1                  MOV RCX,RAX
00e77ec8  488d05d1e01200          LEA RAX,[0xfa5fa0]
00e77ecf  e8ac8059ff              CALL 0x0040ff80
00e77ed4  4885c0                  TEST RAX,RAX
00e77ed7  743c                    JZ 0x00e77f15
00e77ed9  488d0dc0ebc700          LEA RCX,[0x1af6aa0]
00e77ee0  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e77ee8  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e77ef0  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e77ef8  488d05e11f1900          LEA RAX,[0x1009ee0]
00e77eff  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e77f07  e8b47b59ff              CALL 0x0040fac0
00e77f0c  488d0d8534c800          LEA RCX,[0x1afb398]
00e77f13  eb3a                    JMP 0x00e77f4f
00e77f15  488d0d84ebc700          LEA RCX,[0x1af6aa0]
00e77f1c  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e77f24  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e77f2c  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e77f34  488d05454b1800          LEA RAX,[0xffca80]
00e77f3b  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e77f43  e8787b59ff              CALL 0x0040fac0
00e77f48  488d0d7134c800          LEA RCX,[0x1afb3c0]
00e77f4f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e77f57  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e77f5b  833d7e16420100          CMP dword ptr [0x022995e0],0x0
00e77f62  7410                    JZ 0x00e77f74
00e77f64  e857bd5fff              CALL 0x00473cc0
00e77f69  498903                  MOV qword ptr [R11],RAX
00e77f6c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e77f70  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e77f74  48894248                MOV qword ptr [RDX + 0x48],RAX
00e77f78  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e77f80  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e77f88  e8932beaff              CALL 0x00d1ab20
00e77f8d  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e77f95  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e77f9d  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00e77fa6  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e77fae  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e77fb7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e77fc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e77fc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e77fca  e8b3c35fff              CALL 0x00474382
00e77fcf  488b6d00                MOV RBP,qword ptr [RBP]
00e77fd3  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e77fdb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e77fdf  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e77fe3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e77fe7  4889c7                  MOV RDI,RAX
00e77fea  4889f0                  MOV RAX,RSI
00e77fed  4889de                  MOV RSI,RBX
00e77ff0  488b9c2430040000        MOV RBX,qword ptr [RSP + 0x430]
00e77ff8  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e78000  ffd2                    CALL RDX
00e78002  488b1424                MOV RDX,qword ptr [RSP]
00e78006  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e7800e  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e78016  488d742408              LEA RSI,[RSP + 0x8]
00e7801b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e78020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7802a  e8a1c65fff              CALL 0x004746d0
00e7802f  488b6d00                MOV RBP,qword ptr [RBP]
00e78033  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e7803b  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e78043  488dbc2480020000        LEA RDI,[RSP + 0x280]
00e7804b  488db42408030000        LEA RSI,[RSP + 0x308]
00e78053  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7805c  0f1f4000                NOP dword ptr [RAX]
00e78060  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78065  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7806a  e861c65fff              CALL 0x004746d0
00e7806f  488b6d00                MOV RBP,qword ptr [RBP]
00e78073  4885c0                  TEST RAX,RAX
00e78076  0f859d000000            JNZ 0x00e78119
00e7807c  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e78084  48837a2800              CMP qword ptr [RDX + 0x28],0x0
00e78089  751f                    JNZ 0x00e780aa
00e7808b  488bb424a8020000        MOV RSI,qword ptr [RSP + 0x2a8]
00e78093  488bbc24b0020000        MOV RDI,qword ptr [RSP + 0x2b0]
00e7809b  4889bc24f0000000        MOV qword ptr [RSP + 0xf0],RDI
00e780a3  31c0                    XOR EAX,EAX
00e780a5  e92b060000              JMP 0x00e786d5
00e780aa  488d056f420d00          LEA RAX,[0xf4c320]
00e780b1  e8caa259ff              CALL 0x00412380
00e780b6  488d0d03240c00          LEA RCX,[0xf3a4c0]
00e780bd  488908                  MOV qword ptr [RAX],RCX
00e780c0  488d154999c700          LEA RDX,[0x1af1a10]
00e780c7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e780cb  48894810                MOV qword ptr [RAX + 0x10],RCX
00e780cf  488d0d2a9ac700          LEA RCX,[0x1af1b00]
00e780d6  48894818                MOV qword ptr [RAX + 0x18],RCX
00e780da  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e780e2  4889c1                  MOV RCX,RAX
00e780e5  bf02000000              MOV EDI,0x2
00e780ea  4889fe                  MOV RSI,RDI
00e780ed  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e780f5  e8a63deaff              CALL 0x00d1bea0
00e780fa  b890010000              MOV EAX,0x190
00e780ff  bbe9030000              MOV EBX,0x3e9
00e78104  488d0dd8302900          LEA RCX,[0x110b1e3]
00e7810b  bf1a000000              MOV EDI,0x1a
00e78110  4881c418040000          ADD RSP,0x418
00e78117  5d                      POP RBP
00e78118  c3                      RET
00e78119  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e78121  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e78129  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e78131  488b0578a23e01          MOV RAX,qword ptr [0x022623b0]
00e78138  f20f1005e896c800        MOVSD XMM0,qword ptr [0x01b01828]
00e78140  488b1de996c800          MOV RBX,qword ptr [0x01b01830]
00e78147  488b0dea96c800          MOV RCX,qword ptr [0x01b01838]
00e7814e  488b3deb96c800          MOV RDI,qword ptr [0x01b01840]
00e78155  488b35ec96c800          MOV RSI,qword ptr [0x01b01848]
00e7815c  4c8b05ed96c800          MOV R8,qword ptr [0x01b01850]
00e78163  4c8b0dee96c800          MOV R9,qword ptr [0x01b01858]
00e7816a  4c8b15ef96c800          MOV R10,qword ptr [0x01b01860]
00e78171  e8ca17e8ff              CALL 0x00cf9940
00e78176  488d05a3a41c00          LEA RAX,[0x1042620]
00e7817d  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e78185  e8367959ff              CALL 0x0040fac0
00e7818a  4889c3                  MOV RBX,RAX
00e7818d  488d058ca41c00          LEA RAX,[0x1042620]
00e78194  e8c79a6aff              CALL 0x00521c60
00e78199  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e781a1  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e781a9  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e781b1  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e781b9  e8a237eaff              CALL 0x00d1b960
00e781be  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e781c6  488dbc24b8010000        LEA RDI,[RSP + 0x1b8]
00e781ce  488d7fe0                LEA RDI,[RDI + -0x20]
00e781d2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e781db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e781e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e781e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e781ea  e89cc15fff              CALL 0x0047438b
00e781ef  488b6d00                MOV RBP,qword ptr [RBP]
00e781f3  488d15c6220c00          LEA RDX,[0xf3a4c0]
00e781fa  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e78202  4c8d1d5797c700          LEA R11,[0x1af1960]
00e78209  4c899c24c0010000        MOV qword ptr [RSP + 0x1c0],R11
00e78211  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00e78219  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e78221  31c0                    XOR EAX,EAX
00e78223  e8d8155eff              CALL 0x00459800
00e78228  e8f37a59ff              CALL 0x0040fd20
00e7822d  488d158c220c00          LEA RDX,[0xf3a4c0]
00e78234  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e7823c  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e78244  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e7824c  4c8d1d2d97c700          LEA R11,[0x1af1980]
00e78253  4c899c24e0010000        MOV qword ptr [RSP + 0x1e0],R11
00e7825b  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e78263  4d85db                  TEST R11,R11
00e78266  7406                    JZ 0x00e7826e
00e78268  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e7826c  eb03                    JMP 0x00e78271
00e7826e  4c89d8                  MOV RAX,R11
00e78271  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e78279  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e78281  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e78289  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e78291  488d0df896c700          LEA RCX,[0x1af1990]
00e78298  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e782a0  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e782a8  e8f37959ff              CALL 0x0040fca0
00e782ad  488d0d8c230c00          LEA RCX,[0xf3a640]
00e782b4  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e782bc  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e782c4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e782c9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e782d2  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e782da  bb02000000              MOV EBX,0x2
00e782df  31ff                    XOR EDI,EDI
00e782e1  488db424b8010000        LEA RSI,[RSP + 0x1b8]
00e782e9  41b806000000            MOV R8D,0x6
00e782ef  4d89c1                  MOV R9,R8
00e782f2  31c9                    XOR ECX,ECX
00e782f4  e8c7d5c5ff              CALL 0x00ad58c0
00e782f9  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e78301  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e78309  e8325beaff              CALL 0x00d1de40
00e7830e  488dbc2488030000        LEA RDI,[RSP + 0x388]
00e78316  488d7fd0                LEA RDI,[RDI + -0x30]
00e7831a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e78320  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78325  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7832a  e84ac05fff              CALL 0x00474379
00e7832f  488b6d00                MOV RBP,qword ptr [RBP]
00e78333  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e7833b  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00e78343  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7834b  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e78353  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e7835b  488b11                  MOV RDX,qword ptr [RCX]
00e7835e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e78362  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e7836a  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e78372  48c78424b803000001000000  MOV qword ptr [RSP + 0x3b8],0x1
00e7837e  48c78424c803000000020000  MOV qword ptr [RSP + 0x3c8],0x200
00e7838a  48c78424c003000000020000  MOV qword ptr [RSP + 0x3c0],0x200
00e78396  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e7839e  48899c24f8030000        MOV qword ptr [RSP + 0x3f8],RBX
00e783a6  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e783ae  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e783b2  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e783b6  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e783ba  4889e7                  MOV RDI,RSP
00e783bd  488db42488030000        LEA RSI,[RSP + 0x388]
00e783c5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e783ca  488d6c24f0              LEA RBP,[RSP + -0x10]
00e783cf  e8eec25fff              CALL 0x004746c2
00e783d4  488b6d00                MOV RBP,qword ptr [RBP]
00e783d8  488b9c2430040000        MOV RBX,qword ptr [RSP + 0x430]
00e783e0  4889ca                  MOV RDX,RCX
00e783e3  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e783eb  ffd2                    CALL RDX
00e783ed  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e783f5  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00e783fd  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e78405  4889bc24b0010000        MOV qword ptr [RSP + 0x1b0],RDI
00e7840d  4885f6                  TEST RSI,RSI
00e78410  0f85bf000000            JNZ 0x00e784d5
00e78416  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e7841e  6690                    NOP
00e78420  4881fa98750000          CMP RDX,0x7598
00e78427  747a                    JZ 0x00e784a3
00e78429  4881fa97750000          CMP RDX,0x7597
00e78430  743f                    JZ 0x00e78471
00e78432  4889f8                  MOV RAX,RDI
00e78435  e8667859ff              CALL 0x0040fca0
00e7843a  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e78442  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e78449  488d1d5cd82800          LEA RBX,[0x1105cac]
00e78450  488d3de9210c00          LEA RDI,[0xf3a640]
00e78457  4889c6                  MOV RSI,RAX
00e7845a  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00e78462  4889ca                  MOV RDX,RCX
00e78465  b916000000              MOV ECX,0x16
00e7846a  ffd2                    CALL RDX
00e7846c  e948020000              JMP 0x00e786b9
00e78471  488b1d209f3e01          MOV RBX,qword ptr [0x02262398]
00e78478  488d05416e1100          LEA RAX,[0xf8f2c0]
00e7847f  b9ee030000              MOV ECX,0x3ee
00e78484  e8b7e059ff              CALL 0x00416540
00e78489  488b08                  MOV RCX,qword ptr [RAX]
00e7848c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e78490  b891010000              MOV EAX,0x191
00e78495  bbee030000              MOV EBX,0x3ee
00e7849a  4881c418040000          ADD RSP,0x418
00e784a1  5d                      POP RBP
00e784a2  c3                      RET
00e784a3  488b1dee9e3e01          MOV RBX,qword ptr [0x02262398]
00e784aa  488d050f6e1100          LEA RAX,[0xf8f2c0]
00e784b1  b9ec030000              MOV ECX,0x3ec
00e784b6  e885e059ff              CALL 0x00416540
00e784bb  488b08                  MOV RCX,qword ptr [RAX]
00e784be  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e784c2  b891010000              MOV EAX,0x191
00e784c7  bbec030000              MOV EBX,0x3ec
00e784cc  4881c418040000          ADD RSP,0x418
00e784d3  5d                      POP RBP
00e784d4  c3                      RET
00e784d5  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00e784dd  4c898c24c0000000        MOV qword ptr [RSP + 0xc0],R9
00e784e5  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e784ed  488b05bc9e3e01          MOV RAX,qword ptr [0x022623b0]
00e784f4  f20f1005ec93c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e784fc  488b1ded93c800          MOV RBX,qword ptr [0x01b018f0]
00e78503  488b0dee93c800          MOV RCX,qword ptr [0x01b018f8]
00e7850a  488b3def93c800          MOV RDI,qword ptr [0x01b01900]
00e78511  488b35f093c800          MOV RSI,qword ptr [0x01b01908]
00e78518  4c8b05f193c800          MOV R8,qword ptr [0x01b01910]
00e7851f  4c8b0df293c800          MOV R9,qword ptr [0x01b01918]
00e78526  4c8b15f393c800          MOV R10,qword ptr [0x01b01920]
00e7852d  e80e14e8ff              CALL 0x00cf9940
00e78532  488d0527721900          LEA RAX,[0x100f760]
00e78539  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e78541  e87a7559ff              CALL 0x0040fac0
00e78546  4889c3                  MOV RBX,RAX
00e78549  488d0510721900          LEA RAX,[0x100f760]
00e78550  e80b976aff              CALL 0x00521c60
00e78555  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e7855d  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e78565  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e7856d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e78575  e8e633eaff              CALL 0x00d1b960
00e7857a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e78582  488dbc2418020000        LEA RDI,[RSP + 0x218]
00e7858a  488d7fe0                LEA RDI,[RDI + -0x20]
00e7858e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e78597  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e785a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e785a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e785aa  e8dcbd5fff              CALL 0x0047438b
00e785af  488b6d00                MOV RBP,qword ptr [RBP]
00e785b3  488d15061f0c00          LEA RDX,[0xf3a4c0]
00e785ba  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e785c2  4c8d1d4795c700          LEA R11,[0x1af1b10]
00e785c9  4c899c2420020000        MOV qword ptr [RSP + 0x220],R11
00e785d1  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e785d9  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e785e1  31c0                    XOR EAX,EAX
00e785e3  e818125eff              CALL 0x00459800
00e785e8  e8337759ff              CALL 0x0040fd20
00e785ed  488d15cc1e0c00          LEA RDX,[0xf3a4c0]
00e785f4  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e785fc  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e78604  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e7860c  4c8d1d6d93c700          LEA R11,[0x1af1980]
00e78613  4c899c2440020000        MOV qword ptr [RSP + 0x240],R11
00e7861b  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e78623  4d85db                  TEST R11,R11
00e78626  7406                    JZ 0x00e7862e
00e78628  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e7862c  eb03                    JMP 0x00e78631
00e7862e  4c89de                  MOV RSI,R11
00e78631  4889b42448020000        MOV qword ptr [RSP + 0x248],RSI
00e78639  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e78641  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e78649  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e78651  488d0d3893c700          LEA RCX,[0x1af1990]
00e78658  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e78660  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e78668  e8337659ff              CALL 0x0040fca0
00e7866d  488d0dcc1f0c00          LEA RCX,[0xf3a640]
00e78674  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e7867c  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e78684  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e78689  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e78692  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e7869a  bb02000000              MOV EBX,0x2
00e7869f  31c9                    XOR ECX,ECX
00e786a1  31ff                    XOR EDI,EDI
00e786a3  488db42418020000        LEA RSI,[RSP + 0x218]
00e786ab  41b806000000            MOV R8D,0x6
00e786b1  4d89c1                  MOV R9,R8
00e786b4  e807d2c5ff              CALL 0x00ad58c0
00e786b9  b8c8000000              MOV EAX,0xc8
00e786be  31db                    XOR EBX,EBX
00e786c0  31c9                    XOR ECX,ECX
00e786c2  4889df                  MOV RDI,RBX
00e786c5  4881c418040000          ADD RSP,0x418
00e786cc  5d                      POP RBP
00e786cd  c3                      RET
00e786ce  4883c620                ADD RSI,0x20
00e786d2  48ffc0                  INC RAX
00e786d5  4839f8                  CMP RAX,RDI
00e786d8  7d6c                    JGE 0x00e78746
00e786da  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e786de  6690                    NOP
00e786e0  48394e08                CMP qword ptr [RSI + 0x8],RCX
00e786e4  75e8                    JNZ 0x00e786ce
00e786e6  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e786ee  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00e786f6  488b1e                  MOV RBX,qword ptr [RSI]
00e786f9  488b02                  MOV RAX,qword ptr [RDX]
00e786fc  0f1f4000                NOP dword ptr [RAX]
00e78700  e87bf058ff              CALL 0x00407780
00e78705  84c0                    TEST AL,AL
00e78707  7522                    JNZ 0x00e7872b
00e78709  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e78711  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e78719  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e78721  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00e78729  eba3                    JMP 0x00e786ce
00e7872b  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e78733  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e7873b  4839d1                  CMP RCX,RDX
00e7873e  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e78746  0f8cadfbffff            JL 0x00e782f9
00e7874c  488d05cd3b0d00          LEA RAX,[0xf4c320]
00e78753  e8289c59ff              CALL 0x00412380
00e78758  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e78760  488d0d591d0c00          LEA RCX,[0xf3a4c0]
00e78767  488908                  MOV qword ptr [RAX],RCX
00e7876a  488d15bf92c700          LEA RDX,[0x1af1a30]
00e78771  48895008                MOV qword ptr [RAX + 0x8],RDX
00e78775  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e7877d  488b1a                  MOV RBX,qword ptr [RDX]
00e78780  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e78784  4889d8                  MOV RAX,RBX
00e78787  4889d3                  MOV RBX,RDX
00e7878a  e8917559ff              CALL 0x0040fd20
00e7878f  488d0d2a1d0c00          LEA RCX,[0xf3a4c0]
00e78796  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e7879e  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e787a2  833d370e420100          CMP dword ptr [0x022995e0],0x0
00e787a9  7410                    JZ 0x00e787bb
00e787ab  e810b55fff              CALL 0x00473cc0
00e787b0  498903                  MOV qword ptr [R11],RAX
00e787b3  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e787b7  4d894308                MOV qword ptr [R11 + 0x8],R8
00e787bb  48894218                MOV qword ptr [RDX + 0x18],RAX
00e787bf  488b842430040000        MOV RAX,qword ptr [RSP + 0x430]
00e787c7  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e787cf  4889d1                  MOV RCX,RDX
00e787d2  bf02000000              MOV EDI,0x2
00e787d7  4889fe                  MOV RSI,RDI
00e787da  e8c136eaff              CALL 0x00d1bea0
00e787df  b890010000              MOV EAX,0x190
00e787e4  bbe9030000              MOV EBX,0x3e9
00e787e9  488d0dd5b12900          LEA RCX,[0x11139c5]
00e787f0  bf20000000              MOV EDI,0x20
00e787f5  4881c418040000          ADD RSP,0x418
00e787fc  5d                      POP RBP
00e787fd  c3                      RET
00e787fe  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e78803  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e78808  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7880d  e8ce955fff              CALL 0x00471de0
00e78812  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e78817  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7881c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e78821  e9daf2ffff              JMP 0x00e77b00
