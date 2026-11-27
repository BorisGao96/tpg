// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesOcrTable
// function_id: FUNC-0xe78840
// entry: 0xe78840  body_end(excl): 0xe796f8
// instructions: 661

00e78840  4c8da42418fbffff        LEA R12,[RSP + -0x4e8]
00e78848  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7884c  0f867a0e0000            JBE 0x00e796cc
00e78852  55                      PUSH RBP
00e78853  4889e5                  MOV RBP,RSP
00e78856  4881ec60050000          SUB RSP,0x560
00e7885d  4889842470050000        MOV qword ptr [RSP + 0x570],RAX
00e78865  48899c2478050000        MOV qword ptr [RSP + 0x578],RBX
00e7886d  48898c2480050000        MOV qword ptr [RSP + 0x580],RCX
00e78875  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e7887c  4889c8                  MOV RAX,RCX
00e7887f  90                      NOP
00e78880  ffd2                    CALL RDX
00e78882  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e78887  7508                    JNZ 0x00e78891
00e78889  31c9                    XOR ECX,ECX
00e7888b  31db                    XOR EBX,EBX
00e7888d  31c0                    XOR EAX,EAX
00e7888f  eb42                    JMP 0x00e788d3
00e78891  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e78899  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e788a0  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e788a8  ffd2                    CALL RDX
00e788aa  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e788ae  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e788b2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e788ba  488d05dfd11200          LEA RAX,[0xfa5aa0]
00e788c1  e8ba7559ff              CALL 0x0040fe80
00e788c6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e788ce  e84d9260ff              CALL 0x00481b20
00e788d3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e788db  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e788e3  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e788eb  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00e788f3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e788fa  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e78902  ffd6                    CALL RSI
00e78904  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e7890c  488d05cd1e1900          LEA RAX,[0x100a7e0]
00e78913  e8689a59ff              CALL 0x00412380
00e78918  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e78920  48894808                MOV qword ptr [RAX + 0x8],RCX
00e78924  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e7892c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e78930  833da90c420100          CMP dword ptr [0x022995e0],0x0
00e78937  750a                    JNZ 0x00e78943
00e78939  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e78941  eb10                    JMP 0x00e78953
00e78943  e858b35fff              CALL 0x00473ca0
00e78948  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e78950  498933                  MOV qword ptr [R11],RSI
00e78953  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7895b  488930                  MOV qword ptr [RAX],RSI
00e7895e  488d1d3be1c700          LEA RBX,[0x1af6aa0]
00e78965  4889c1                  MOV RCX,RAX
00e78968  488d0531d61200          LEA RAX,[0xfa5fa0]
00e7896f  e80c7659ff              CALL 0x0040ff80
00e78974  4885c0                  TEST RAX,RAX
00e78977  7445                    JZ 0x00e789be
00e78979  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e78982  488d0d17e1c700          LEA RCX,[0x1af6aa0]
00e78989  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e78991  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e78999  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e789a1  488d0538151900          LEA RAX,[0x1009ee0]
00e789a8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e789b0  e80b7159ff              CALL 0x0040fac0
00e789b5  488d0ddc29c800          LEA RCX,[0x1afb398]
00e789bc  eb43                    JMP 0x00e78a01
00e789be  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e789c7  488d0dd2e0c700          LEA RCX,[0x1af6aa0]
00e789ce  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e789d6  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e789de  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e789e6  488d0593401800          LEA RAX,[0xffca80]
00e789ed  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e789f5  e8c67059ff              CALL 0x0040fac0
00e789fa  488d0dbf29c800          LEA RCX,[0x1afb3c0]
00e78a01  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e78a09  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e78a0d  833dcc0b420100          CMP dword ptr [0x022995e0],0x0
00e78a14  7410                    JZ 0x00e78a26
00e78a16  e8a5b25fff              CALL 0x00473cc0
00e78a1b  498903                  MOV qword ptr [R11],RAX
00e78a1e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e78a22  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e78a26  48894248                MOV qword ptr [RDX + 0x48],RAX
00e78a2a  488d05afb71f00          LEA RAX,[0x10741e0]
00e78a31  e84a9959ff              CALL 0x00412380
00e78a36  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e78a3e  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e78a46  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e78a4d  488d1d4cd30900          LEA RBX,[0xf15da0]
00e78a54  4889c6                  MOV RSI,RAX
00e78a57  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e78a5f  4889f1                  MOV RCX,RSI
00e78a62  ffd2                    CALL RDX
00e78a64  4885c0                  TEST RAX,RAX
00e78a67  0f841e010000            JZ 0x00e78b8b
00e78a6d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e78a71  4889d8                  MOV RAX,RBX
00e78a74  ffd1                    CALL RCX
00e78a76  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e78a7e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e78a86  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e78a8e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e78a95  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e78a9d  ffd2                    CALL RDX
00e78a9f  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e78aa7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e78aaf  488d056a380d00          LEA RAX,[0xf4c320]
00e78ab6  e8c59859ff              CALL 0x00412380
00e78abb  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e78ac3  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e78acb  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e78ad3  e8487259ff              CALL 0x0040fd20
00e78ad8  488d0de1190c00          LEA RCX,[0xf3a4c0]
00e78adf  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e78ae7  48890a                  MOV qword ptr [RDX],RCX
00e78aea  833def0a420100          CMP dword ptr [0x022995e0],0x0
00e78af1  7410                    JZ 0x00e78b03
00e78af3  e8c8b15fff              CALL 0x00473cc0
00e78af8  498903                  MOV qword ptr [R11],RAX
00e78afb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e78aff  49897308                MOV qword ptr [R11 + 0x8],RSI
00e78b03  48894208                MOV qword ptr [RDX + 0x8],RAX
00e78b07  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e78b0f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e78b17  e8047259ff              CALL 0x0040fd20
00e78b1c  488d0d9d190c00          LEA RCX,[0xf3a4c0]
00e78b23  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e78b2b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e78b2f  833daa0a420100          CMP dword ptr [0x022995e0],0x0
00e78b36  7410                    JZ 0x00e78b48
00e78b38  e883b15fff              CALL 0x00473cc0
00e78b3d  498903                  MOV qword ptr [R11],RAX
00e78b40  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e78b44  4d894308                MOV qword ptr [R11 + 0x8],R8
00e78b48  48894218                MOV qword ptr [RDX + 0x18],RAX
00e78b4c  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e78b54  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e78b5c  4889d1                  MOV RCX,RDX
00e78b5f  bf02000000              MOV EDI,0x2
00e78b64  4889fe                  MOV RSI,RDI
00e78b67  e83433eaff              CALL 0x00d1bea0
00e78b6c  b890010000              MOV EAX,0x190
00e78b71  bbe9030000              MOV EBX,0x3e9
00e78b76  488d0d5f0e2a00          LEA RCX,[0x11199dc]
00e78b7d  bf24000000              MOV EDI,0x24
00e78b82  4881c460050000          ADD RSP,0x560
00e78b89  5d                      POP RBP
00e78b8a  c3                      RET
00e78b8b  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e78b93  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e78b9a  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e78ba2  ffd2                    CALL RDX
00e78ba4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e78bac  488d052d1c1900          LEA RAX,[0x100a7e0]
00e78bb3  e8c89759ff              CALL 0x00412380
00e78bb8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e78bc0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e78bc4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e78bcc  48894810                MOV qword ptr [RAX + 0x10],RCX
00e78bd0  833d090a420100          CMP dword ptr [0x022995e0],0x0
00e78bd7  750a                    JNZ 0x00e78be3
00e78bd9  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e78be1  eb10                    JMP 0x00e78bf3
00e78be3  e8b8b05fff              CALL 0x00473ca0
00e78be8  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e78bf0  498913                  MOV qword ptr [R11],RDX
00e78bf3  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e78bfb  488910                  MOV qword ptr [RAX],RDX
00e78bfe  488d1d9bdec700          LEA RBX,[0x1af6aa0]
00e78c05  4889c1                  MOV RCX,RAX
00e78c08  488d0591d31200          LEA RAX,[0xfa5fa0]
00e78c0f  e86c7359ff              CALL 0x0040ff80
00e78c14  4885c0                  TEST RAX,RAX
00e78c17  743c                    JZ 0x00e78c55
00e78c19  488d0d80dec700          LEA RCX,[0x1af6aa0]
00e78c20  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e78c28  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e78c30  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e78c38  488d05a1121900          LEA RAX,[0x1009ee0]
00e78c3f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e78c47  e8746e59ff              CALL 0x0040fac0
00e78c4c  488d0d4527c800          LEA RCX,[0x1afb398]
00e78c53  eb3a                    JMP 0x00e78c8f
00e78c55  488d0d44dec700          LEA RCX,[0x1af6aa0]
00e78c5c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e78c64  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e78c6c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e78c74  488d05053e1800          LEA RAX,[0xffca80]
00e78c7b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e78c83  e8386e59ff              CALL 0x0040fac0
00e78c88  488d0d3127c800          LEA RCX,[0x1afb3c0]
00e78c8f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e78c97  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e78c9b  833d3e09420100          CMP dword ptr [0x022995e0],0x0
00e78ca2  7410                    JZ 0x00e78cb4
00e78ca4  e817b05fff              CALL 0x00473cc0
00e78ca9  498903                  MOV qword ptr [R11],RAX
00e78cac  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e78cb0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e78cb4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e78cb8  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e78cc0  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e78cc8  e8531eeaff              CALL 0x00d1ab20
00e78ccd  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e78cd5  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e78cdd  440f11bc24b0030000      MOVUPS xmmword ptr [RSP + 0x3b0],XMM15
00e78ce6  488dbc24b8030000        LEA RDI,[RSP + 0x3b8]
00e78cee  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e78cf7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e78d00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78d05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e78d0a  e873b65fff              CALL 0x00474382
00e78d0f  488b6d00                MOV RBP,qword ptr [RBP]
00e78d13  488b8c2470050000        MOV RCX,qword ptr [RSP + 0x570]
00e78d1b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e78d1f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e78d23  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e78d27  4889c7                  MOV RDI,RAX
00e78d2a  4889f0                  MOV RAX,RSI
00e78d2d  4889de                  MOV RSI,RBX
00e78d30  488b9c2478050000        MOV RBX,qword ptr [RSP + 0x578]
00e78d38  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e78d40  ffd2                    CALL RDX
00e78d42  488b1424                MOV RDX,qword ptr [RSP]
00e78d46  48899424b0030000        MOV qword ptr [RSP + 0x3b0],RDX
00e78d4e  488dbc24b8030000        LEA RDI,[RSP + 0x3b8]
00e78d56  488d742408              LEA RSI,[RSP + 0x8]
00e78d5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e78d60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78d65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e78d6a  e861b95fff              CALL 0x004746d0
00e78d6f  488b6d00                MOV RBP,qword ptr [RBP]
00e78d73  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00e78d7b  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00e78d83  488dbc2430030000        LEA RDI,[RSP + 0x330]
00e78d8b  488db424b8030000        LEA RSI,[RSP + 0x3b8]
00e78d93  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e78d9c  0f1f4000                NOP dword ptr [RAX]
00e78da0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78da5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e78daa  e821b95fff              CALL 0x004746d0
00e78daf  488b6d00                MOV RBP,qword ptr [RBP]
00e78db3  4885c0                  TEST RAX,RAX
00e78db6  0f859d000000            JNZ 0x00e78e59
00e78dbc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e78dc4  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00e78dc9  751f                    JNZ 0x00e78dea
00e78dcb  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e78dd3  4c8b842460030000        MOV R8,qword ptr [RSP + 0x360]
00e78ddb  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e78de3  31c0                    XOR EAX,EAX
00e78de5  e9bf070000              JMP 0x00e795a9
00e78dea  488d052f350d00          LEA RAX,[0xf4c320]
00e78df1  e88a9559ff              CALL 0x00412380
00e78df6  488d0dc3160c00          LEA RCX,[0xf3a4c0]
00e78dfd  488908                  MOV qword ptr [RAX],RCX
00e78e00  488d15098cc700          LEA RDX,[0x1af1a10]
00e78e07  48895008                MOV qword ptr [RAX + 0x8],RDX
00e78e0b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e78e0f  488d0dea8cc700          LEA RCX,[0x1af1b00]
00e78e16  48894818                MOV qword ptr [RAX + 0x18],RCX
00e78e1a  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e78e22  4889c1                  MOV RCX,RAX
00e78e25  bf02000000              MOV EDI,0x2
00e78e2a  4889fe                  MOV RSI,RDI
00e78e2d  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e78e35  e86630eaff              CALL 0x00d1bea0
00e78e3a  b890010000              MOV EAX,0x190
00e78e3f  bbe9030000              MOV EBX,0x3e9
00e78e44  488d0d98232900          LEA RCX,[0x110b1e3]
00e78e4b  bf1a000000              MOV EDI,0x1a
00e78e50  4881c460050000          ADD RSP,0x560
00e78e57  5d                      POP RBP
00e78e58  c3                      RET
00e78e59  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e78e61  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e78e69  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e78e71  488b0538953e01          MOV RAX,qword ptr [0x022623b0]
00e78e78  f20f1005a889c800        MOVSD XMM0,qword ptr [0x01b01828]
00e78e80  488b1da989c800          MOV RBX,qword ptr [0x01b01830]
00e78e87  488b0daa89c800          MOV RCX,qword ptr [0x01b01838]
00e78e8e  488b3dab89c800          MOV RDI,qword ptr [0x01b01840]
00e78e95  488b35ac89c800          MOV RSI,qword ptr [0x01b01848]
00e78e9c  4c8b05ad89c800          MOV R8,qword ptr [0x01b01850]
00e78ea3  4c8b0dae89c800          MOV R9,qword ptr [0x01b01858]
00e78eaa  4c8b15af89c800          MOV R10,qword ptr [0x01b01860]
00e78eb1  e88a0ae8ff              CALL 0x00cf9940
00e78eb6  488d0563971c00          LEA RAX,[0x1042620]
00e78ebd  488d9c2428030000        LEA RBX,[RSP + 0x328]
00e78ec5  e8f66b59ff              CALL 0x0040fac0
00e78eca  4889c3                  MOV RBX,RAX
00e78ecd  488d054c971c00          LEA RAX,[0x1042620]
00e78ed4  e8878d6aff              CALL 0x00521c60
00e78ed9  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e78ee1  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e78ee9  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e78ef1  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e78ef9  e8622aeaff              CALL 0x00d1b960
00e78efe  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e78f06  488dbc2458020000        LEA RDI,[RSP + 0x258]
00e78f0e  488d7fe0                LEA RDI,[RDI + -0x20]
00e78f12  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e78f1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e78f20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e78f25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e78f2a  e85cb45fff              CALL 0x0047438b
00e78f2f  488b6d00                MOV RBP,qword ptr [RBP]
00e78f33  488d1586150c00          LEA RDX,[0xf3a4c0]
00e78f3a  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e78f42  4c8d1d178ac700          LEA R11,[0x1af1960]
00e78f49  4c899c2460020000        MOV qword ptr [RSP + 0x260],R11
00e78f51  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e78f59  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e78f61  31c0                    XOR EAX,EAX
00e78f63  e898085eff              CALL 0x00459800
00e78f68  e8b36d59ff              CALL 0x0040fd20
00e78f6d  488d154c150c00          LEA RDX,[0xf3a4c0]
00e78f74  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e78f7c  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e78f84  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e78f8c  4c8d1ded89c700          LEA R11,[0x1af1980]
00e78f93  4c899c2480020000        MOV qword ptr [RSP + 0x280],R11
00e78f9b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e78fa3  4d85db                  TEST R11,R11
00e78fa6  7406                    JZ 0x00e78fae
00e78fa8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e78fac  eb03                    JMP 0x00e78fb1
00e78fae  4c89d8                  MOV RAX,R11
00e78fb1  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e78fb9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e78fc1  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e78fc9  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e78fd1  488d0db889c700          LEA RCX,[0x1af1990]
00e78fd8  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e78fe0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e78fe8  e8b36c59ff              CALL 0x0040fca0
00e78fed  488d0d4c160c00          LEA RCX,[0xf3a640]
00e78ff4  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e78ffc  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e79004  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e79009  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e79012  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e7901a  bb02000000              MOV EBX,0x2
00e7901f  31ff                    XOR EDI,EDI
00e79021  488db42458020000        LEA RSI,[RSP + 0x258]
00e79029  41b806000000            MOV R8D,0x6
00e7902f  4d89c1                  MOV R9,R8
00e79032  31c9                    XOR ECX,ECX
00e79034  e887c8c5ff              CALL 0x00ad58c0
00e79039  488dbc24b8020000        LEA RDI,[RSP + 0x2b8]
00e79041  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e79049  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7904e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e79053  e886b65fff              CALL 0x004746de
00e79058  488b6d00                MOV RBP,qword ptr [RBP]
00e7905c  4883bc24e002000000      CMP qword ptr [RSP + 0x2e0],0x0
00e79065  0f84d1000000            JZ 0x00e7913c
00e7906b  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e79074  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e7907d  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e79086  440f11bc24c8040000      MOVUPS xmmword ptr [RSP + 0x4c8],XMM15
00e7908f  488dbc24d0040000        LEA RDI,[RSP + 0x4d0]
00e79097  488d7fd0                LEA RDI,[RDI + -0x30]
00e7909b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e790a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e790a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e790aa  e8cab25fff              CALL 0x00474379
00e790af  488b6d00                MOV RBP,qword ptr [RBP]
00e790b3  488d8424c8040000        LEA RAX,[RSP + 0x4c8]
00e790bb  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e790c3  e838155eff              CALL 0x0045a600
00e790c8  898424d4010000          MOV dword ptr [RSP + 0x1d4],EAX
00e790cf  488d05ca331100          LEA RAX,[0xf8c4a0]
00e790d6  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e790de  488d0d005e2700          LEA RCX,[0x10eeee5]
00e790e5  bf05000000              MOV EDI,0x5
00e790ea  e871ed59ff              CALL 0x00417e60
00e790ef  c60001                  MOV byte ptr [RAX],0x1
00e790f2  488d05a7331100          LEA RAX,[0xf8c4a0]
00e790f9  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e79101  488d0de25d2700          LEA RCX,[0x10eeeea]
00e79108  bf05000000              MOV EDI,0x5
00e7910d  e84eed59ff              CALL 0x00417e60
00e79112  c60001                  MOV byte ptr [RAX],0x1
00e79115  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00e7911d  488b08                  MOV RCX,qword ptr [RAX]
00e79120  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e79124  488d0575331100          LEA RAX,[0xf8c4a0]
00e7912b  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e79133  e848e959ff              CALL 0x00417a80
00e79138  84db                    TEST BL,BL
00e7913a  7408                    JZ 0x00e79144
00e7913c  31c0                    XOR EAX,EAX
00e7913e  31c9                    XOR ECX,ECX
00e79140  31d2                    XOR EDX,EDX
00e79142  eb11                    JMP 0x00e79155
00e79144  b801000000              MOV EAX,0x1
00e79149  b916000000              MOV ECX,0x16
00e7914e  488d15dbcb2800          LEA RDX,[0x1105d30]
00e79155  84c0                    TEST AL,AL
00e79157  0f85d1030000            JNZ 0x00e7952e
00e7915d  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e79165  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e7916d  e8ce4ceaff              CALL 0x00d1de40
00e79172  488dbc2438040000        LEA RDI,[RSP + 0x438]
00e7917a  488d7fd0                LEA RDI,[RDI + -0x30]
00e7917e  6690                    NOP
00e79180  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79185  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7918a  e8eab15fff              CALL 0x00474379
00e7918f  488b6d00                MOV RBP,qword ptr [RBP]
00e79193  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e7919b  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00e791a3  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e791ab  48898c2440040000        MOV qword ptr [RSP + 0x440],RCX
00e791b3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e791bb  488b11                  MOV RDX,qword ptr [RCX]
00e791be  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e791c2  4889942448040000        MOV qword ptr [RSP + 0x448],RDX
00e791ca  48898c2450040000        MOV qword ptr [RSP + 0x450],RCX
00e791d2  48c784246804000001000000  MOV qword ptr [RSP + 0x468],0x1
00e791de  48c784247804000000020000  MOV qword ptr [RSP + 0x478],0x200
00e791ea  48c784247004000000020000  MOV qword ptr [RSP + 0x470],0x200
00e791f6  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e791fe  48899c24a8040000        MOV qword ptr [RSP + 0x4a8],RBX
00e79206  488b8c2470050000        MOV RCX,qword ptr [RSP + 0x570]
00e7920e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e79212  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e79216  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7921a  4889e7                  MOV RDI,RSP
00e7921d  488db42438040000        LEA RSI,[RSP + 0x438]
00e79225  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7922a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7922f  e88eb45fff              CALL 0x004746c2
00e79234  488b6d00                MOV RBP,qword ptr [RBP]
00e79238  488b9c2478050000        MOV RBX,qword ptr [RSP + 0x578]
00e79240  4889ca                  MOV RDX,RCX
00e79243  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e7924b  ffd2                    CALL RDX
00e7924d  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e79255  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e7925d  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e79265  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e7926d  4885f6                  TEST RSI,RSI
00e79270  0f85bf000000            JNZ 0x00e79335
00e79276  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e7927e  6690                    NOP
00e79280  4881fa98750000          CMP RDX,0x7598
00e79287  747a                    JZ 0x00e79303
00e79289  4881fa97750000          CMP RDX,0x7597
00e79290  743f                    JZ 0x00e792d1
00e79292  4889f8                  MOV RAX,RDI
00e79295  e8066a59ff              CALL 0x0040fca0
00e7929a  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e792a2  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e792a9  488d1dfcc92800          LEA RBX,[0x1105cac]
00e792b0  488d3d89130c00          LEA RDI,[0xf3a640]
00e792b7  4889c6                  MOV RSI,RAX
00e792ba  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e792c2  4889ca                  MOV RDX,RCX
00e792c5  b916000000              MOV ECX,0x16
00e792ca  ffd2                    CALL RDX
00e792cc  e948020000              JMP 0x00e79519
00e792d1  488b1dc0903e01          MOV RBX,qword ptr [0x02262398]
00e792d8  488d05e15f1100          LEA RAX,[0xf8f2c0]
00e792df  b9ee030000              MOV ECX,0x3ee
00e792e4  e857d259ff              CALL 0x00416540
00e792e9  488b08                  MOV RCX,qword ptr [RAX]
00e792ec  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e792f0  b891010000              MOV EAX,0x191
00e792f5  bbee030000              MOV EBX,0x3ee
00e792fa  4881c460050000          ADD RSP,0x560
00e79301  5d                      POP RBP
00e79302  c3                      RET
00e79303  488b1d8e903e01          MOV RBX,qword ptr [0x02262398]
00e7930a  488d05af5f1100          LEA RAX,[0xf8f2c0]
00e79311  b9ec030000              MOV ECX,0x3ec
00e79316  e825d259ff              CALL 0x00416540
00e7931b  488b08                  MOV RCX,qword ptr [RAX]
00e7931e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e79322  b891010000              MOV EAX,0x191
00e79327  bbec030000              MOV EBX,0x3ec
00e7932c  4881c460050000          ADD RSP,0x560
00e79333  5d                      POP RBP
00e79334  c3                      RET
00e79335  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e7933d  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e79345  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e7934d  488b055c903e01          MOV RAX,qword ptr [0x022623b0]
00e79354  f20f10058c85c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e7935c  488b1d8d85c800          MOV RBX,qword ptr [0x01b018f0]
00e79363  488b0d8e85c800          MOV RCX,qword ptr [0x01b018f8]
00e7936a  488b3d8f85c800          MOV RDI,qword ptr [0x01b01900]
00e79371  488b359085c800          MOV RSI,qword ptr [0x01b01908]
00e79378  4c8b059185c800          MOV R8,qword ptr [0x01b01910]
00e7937f  4c8b0d9285c800          MOV R9,qword ptr [0x01b01918]
00e79386  4c8b159385c800          MOV R10,qword ptr [0x01b01920]
00e7938d  e8ae05e8ff              CALL 0x00cf9940
00e79392  488d05c7631900          LEA RAX,[0x100f760]
00e79399  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e793a1  e81a6759ff              CALL 0x0040fac0
00e793a6  4889c3                  MOV RBX,RAX
00e793a9  488d05b0631900          LEA RAX,[0x100f760]
00e793b0  e8ab886aff              CALL 0x00521c60
00e793b5  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e793bd  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e793c5  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e793cd  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e793d5  e88625eaff              CALL 0x00d1b960
00e793da  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e793e2  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00e793ea  488d7fe0                LEA RDI,[RDI + -0x20]
00e793ee  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e793f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e79400  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e79405  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7940a  e87caf5fff              CALL 0x0047438b
00e7940f  488b6d00                MOV RBP,qword ptr [RBP]
00e79413  488d15a6100c00          LEA RDX,[0xf3a4c0]
00e7941a  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e79422  4c8d1de786c700          LEA R11,[0x1af1b10]
00e79429  4c899c2400020000        MOV qword ptr [RSP + 0x200],R11
00e79431  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e79439  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e79441  31c0                    XOR EAX,EAX
00e79443  e8b8035eff              CALL 0x00459800
00e79448  e8d36859ff              CALL 0x0040fd20
00e7944d  488d156c100c00          LEA RDX,[0xf3a4c0]
00e79454  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e7945c  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e79464  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e7946c  4c8d1d0d85c700          LEA R11,[0x1af1980]
00e79473  4c899c2420020000        MOV qword ptr [RSP + 0x220],R11
00e7947b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e79483  4d85db                  TEST R11,R11
00e79486  7406                    JZ 0x00e7948e
00e79488  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e7948c  eb03                    JMP 0x00e79491
00e7948e  4c89de                  MOV RSI,R11
00e79491  4889b42428020000        MOV qword ptr [RSP + 0x228],RSI
00e79499  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e794a1  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e794a9  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e794b1  488d0dd884c700          LEA RCX,[0x1af1990]
00e794b8  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e794c0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e794c8  e8d36759ff              CALL 0x0040fca0
00e794cd  488d0d6c110c00          LEA RCX,[0xf3a640]
00e794d4  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e794dc  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e794e4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e794e9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e794f2  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e794fa  bb02000000              MOV EBX,0x2
00e794ff  31c9                    XOR ECX,ECX
00e79501  31ff                    XOR EDI,EDI
00e79503  488db424f8010000        LEA RSI,[RSP + 0x1f8]
00e7950b  41b806000000            MOV R8D,0x6
00e79511  4d89c1                  MOV R9,R8
00e79514  e8a7c3c5ff              CALL 0x00ad58c0
00e79519  b8c8000000              MOV EAX,0xc8
00e7951e  31db                    XOR EBX,EBX
00e79520  31c9                    XOR ECX,ECX
00e79522  4889df                  MOV RDI,RBX
00e79525  4881c460050000          ADD RSP,0x560
00e7952c  5d                      POP RBP
00e7952d  c3                      RET
00e7952e  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e79536  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e7953e  488d05fb320d00          LEA RAX,[0xf4c840]
00e79545  e8368e59ff              CALL 0x00412380
00e7954a  488d0d6f0f0c00          LEA RCX,[0xf3a4c0]
00e79551  488908                  MOV qword ptr [RAX],RCX
00e79554  488d0d5585c700          LEA RCX,[0x1af1ab0]
00e7955b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7955f  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e79567  4889c1                  MOV RCX,RAX
00e7956a  bf01000000              MOV EDI,0x1
00e7956f  4889fe                  MOV RSI,RDI
00e79572  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e7957a  e82129eaff              CALL 0x00d1bea0
00e7957f  b890010000              MOV EAX,0x190
00e79584  bbe9030000              MOV EBX,0x3e9
00e79589  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e79591  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e79599  4881c460050000          ADD RSP,0x560
00e795a0  5d                      POP RBP
00e795a1  c3                      RET
00e795a2  4883c220                ADD RDX,0x20
00e795a6  48ffc0                  INC RAX
00e795a9  4c39c0                  CMP RAX,R8
00e795ac  7d66                    JGE 0x00e79614
00e795ae  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e795b2  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e795b6  75ea                    JNZ 0x00e795a2
00e795b8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e795c0  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e795c8  488b1a                  MOV RBX,qword ptr [RDX]
00e795cb  488b06                  MOV RAX,qword ptr [RSI]
00e795ce  e8ade158ff              CALL 0x00407780
00e795d3  84c0                    TEST AL,AL
00e795d5  7522                    JNZ 0x00e795f9
00e795d7  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e795df  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e795e7  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e795ef  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e795f7  eba9                    JMP 0x00e795a2
00e795f9  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e79601  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e79609  4839d1                  CMP RCX,RDX
00e7960c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e79614  0f8c1ffaffff            JL 0x00e79039
00e7961a  488d05ff2c0d00          LEA RAX,[0xf4c320]
00e79621  e85a8d59ff              CALL 0x00412380
00e79626  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e7962e  488d0d8b0e0c00          LEA RCX,[0xf3a4c0]
00e79635  488908                  MOV qword ptr [RAX],RCX
00e79638  488d15f183c700          LEA RDX,[0x1af1a30]
00e7963f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e79643  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e7964b  488b1a                  MOV RBX,qword ptr [RDX]
00e7964e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e79652  4889d8                  MOV RAX,RBX
00e79655  4889d3                  MOV RBX,RDX
00e79658  e8c36659ff              CALL 0x0040fd20
00e7965d  488d0d5c0e0c00          LEA RCX,[0xf3a4c0]
00e79664  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e7966c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e79670  833d69ff410100          CMP dword ptr [0x022995e0],0x0
00e79677  7410                    JZ 0x00e79689
00e79679  e842a65fff              CALL 0x00473cc0
00e7967e  498903                  MOV qword ptr [R11],RAX
00e79681  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e79685  4d894308                MOV qword ptr [R11 + 0x8],R8
00e79689  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7968d  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00e79695  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e7969d  4889d1                  MOV RCX,RDX
00e796a0  bf02000000              MOV EDI,0x2
00e796a5  4889fe                  MOV RSI,RDI
00e796a8  e8f327eaff              CALL 0x00d1bea0
00e796ad  b890010000              MOV EAX,0x190
00e796b2  bbe9030000              MOV EBX,0x3e9
00e796b7  488d0d07a32900          LEA RCX,[0x11139c5]
00e796be  bf20000000              MOV EDI,0x20
00e796c3  4881c460050000          ADD RSP,0x560
00e796ca  5d                      POP RBP
00e796cb  c3                      RET
00e796cc  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e796d1  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e796d6  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e796db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e796e0  e8fb865fff              CALL 0x00471de0
00e796e5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e796ea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e796ef  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e796f4  e947f1ffff              JMP 0x00e78840
