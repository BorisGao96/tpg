// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForModerations
// function_id: FUNC-0xe7c5a0
// entry: 0xe7c5a0  body_end(excl): 0xe7d184
// instructions: 586

00e7c5a0  4c8da424f0fcffff        LEA R12,[RSP + -0x310]
00e7c5a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7c5ac  0f86a60b0000            JBE 0x00e7d158
00e7c5b2  55                      PUSH RBP
00e7c5b3  4889e5                  MOV RBP,RSP
00e7c5b6  4881ec88030000          SUB RSP,0x388
00e7c5bd  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00e7c5c5  48899c24a0030000        MOV qword ptr [RSP + 0x3a0],RBX
00e7c5cd  48898c24a8030000        MOV qword ptr [RSP + 0x3a8],RCX
00e7c5d5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e7c5dc  4889c8                  MOV RAX,RCX
00e7c5df  90                      NOP
00e7c5e0  ffd2                    CALL RDX
00e7c5e2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e7c5e7  7508                    JNZ 0x00e7c5f1
00e7c5e9  31c9                    XOR ECX,ECX
00e7c5eb  31db                    XOR EBX,EBX
00e7c5ed  31c0                    XOR EAX,EAX
00e7c5ef  eb42                    JMP 0x00e7c633
00e7c5f1  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00e7c5f9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7c600  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e7c608  ffd2                    CALL RDX
00e7c60a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7c60e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e7c612  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e7c61a  488d057f941200          LEA RAX,[0xfa5aa0]
00e7c621  e85a3859ff              CALL 0x0040fe80
00e7c626  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e7c62e  e8ed5460ff              CALL 0x00481b20
00e7c633  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e7c63b  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e7c643  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7c64b  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e7c653  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7c65a  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e7c662  ffd6                    CALL RSI
00e7c664  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e7c66c  488d056de11800          LEA RAX,[0x100a7e0]
00e7c673  e8085d59ff              CALL 0x00412380
00e7c678  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e7c680  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7c684  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e7c68c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e7c690  833d49cf410100          CMP dword ptr [0x022995e0],0x0
00e7c697  750a                    JNZ 0x00e7c6a3
00e7c699  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e7c6a1  eb10                    JMP 0x00e7c6b3
00e7c6a3  e8f8755fff              CALL 0x00473ca0
00e7c6a8  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e7c6b0  498933                  MOV qword ptr [R11],RSI
00e7c6b3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e7c6bb  488930                  MOV qword ptr [RAX],RSI
00e7c6be  488d1ddba3c700          LEA RBX,[0x1af6aa0]
00e7c6c5  4889c1                  MOV RCX,RAX
00e7c6c8  488d05d1981200          LEA RAX,[0xfa5fa0]
00e7c6cf  e8ac3859ff              CALL 0x0040ff80
00e7c6d4  4885c0                  TEST RAX,RAX
00e7c6d7  7445                    JZ 0x00e7c71e
00e7c6d9  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e7c6e2  488d0db7a3c700          LEA RCX,[0x1af6aa0]
00e7c6e9  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e7c6f1  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e7c6f9  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e7c701  488d05d8d71800          LEA RAX,[0x1009ee0]
00e7c708  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e7c710  e8ab3359ff              CALL 0x0040fac0
00e7c715  488d0d7cecc700          LEA RCX,[0x1afb398]
00e7c71c  eb43                    JMP 0x00e7c761
00e7c71e  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00e7c727  488d0d72a3c700          LEA RCX,[0x1af6aa0]
00e7c72e  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e7c736  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e7c73e  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00e7c746  488d0533031800          LEA RAX,[0xffca80]
00e7c74d  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e7c755  e8663359ff              CALL 0x0040fac0
00e7c75a  488d0d5fecc700          LEA RCX,[0x1afb3c0]
00e7c761  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e7c769  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7c76d  833d6cce410100          CMP dword ptr [0x022995e0],0x0
00e7c774  7410                    JZ 0x00e7c786
00e7c776  e845755fff              CALL 0x00473cc0
00e7c77b  498903                  MOV qword ptr [R11],RAX
00e7c77e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7c782  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7c786  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7c78a  488d058fbb1e00          LEA RAX,[0x1068320]
00e7c791  e8ea5b59ff              CALL 0x00412380
00e7c796  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e7c79e  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00e7c7a6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7c7ad  488d1d2c980900          LEA RBX,[0xf15fe0]
00e7c7b4  4889c6                  MOV RSI,RAX
00e7c7b7  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e7c7bf  4889f1                  MOV RCX,RSI
00e7c7c2  ffd2                    CALL RDX
00e7c7c4  4885c0                  TEST RAX,RAX
00e7c7c7  0f841e010000            JZ 0x00e7c8eb
00e7c7cd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e7c7d1  4889d8                  MOV RAX,RBX
00e7c7d4  ffd1                    CALL RCX
00e7c7d6  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e7c7de  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e7c7e6  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00e7c7ee  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e7c7f5  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e7c7fd  ffd2                    CALL RDX
00e7c7ff  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7c807  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e7c80f  488d050afb0c00          LEA RAX,[0xf4c320]
00e7c816  e8655b59ff              CALL 0x00412380
00e7c81b  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e7c823  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e7c82b  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e7c833  e8e83459ff              CALL 0x0040fd20
00e7c838  488d0d81dc0b00          LEA RCX,[0xf3a4c0]
00e7c83f  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e7c847  48890a                  MOV qword ptr [RDX],RCX
00e7c84a  833d8fcd410100          CMP dword ptr [0x022995e0],0x0
00e7c851  7410                    JZ 0x00e7c863
00e7c853  e868745fff              CALL 0x00473cc0
00e7c858  498903                  MOV qword ptr [R11],RAX
00e7c85b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7c85f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e7c863  48894208                MOV qword ptr [RDX + 0x8],RAX
00e7c867  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e7c86f  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e7c877  e8a43459ff              CALL 0x0040fd20
00e7c87c  488d0d3ddc0b00          LEA RCX,[0xf3a4c0]
00e7c883  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e7c88b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7c88f  833d4acd410100          CMP dword ptr [0x022995e0],0x0
00e7c896  7410                    JZ 0x00e7c8a8
00e7c898  e823745fff              CALL 0x00473cc0
00e7c89d  498903                  MOV qword ptr [R11],RAX
00e7c8a0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7c8a4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7c8a8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7c8ac  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e7c8b4  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00e7c8bc  4889d1                  MOV RCX,RDX
00e7c8bf  bf02000000              MOV EDI,0x2
00e7c8c4  4889fe                  MOV RSI,RDI
00e7c8c7  e8d4f5e9ff              CALL 0x00d1bea0
00e7c8cc  b890010000              MOV EAX,0x190
00e7c8d1  bbe9030000              MOV EBX,0x3e9
00e7c8d6  488d0dffd02900          LEA RCX,[0x11199dc]
00e7c8dd  bf24000000              MOV EDI,0x24
00e7c8e2  4881c488030000          ADD RSP,0x388
00e7c8e9  5d                      POP RBP
00e7c8ea  c3                      RET
00e7c8eb  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00e7c8f3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7c8fa  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e7c902  ffd2                    CALL RDX
00e7c904  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e7c90c  488d05cdde1800          LEA RAX,[0x100a7e0]
00e7c913  e8685a59ff              CALL 0x00412380
00e7c918  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e7c920  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7c924  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e7c92c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7c930  833da9cc410100          CMP dword ptr [0x022995e0],0x0
00e7c937  750a                    JNZ 0x00e7c943
00e7c939  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e7c941  eb10                    JMP 0x00e7c953
00e7c943  e858735fff              CALL 0x00473ca0
00e7c948  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e7c950  498913                  MOV qword ptr [R11],RDX
00e7c953  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e7c95b  488910                  MOV qword ptr [RAX],RDX
00e7c95e  488d1d3ba1c700          LEA RBX,[0x1af6aa0]
00e7c965  4889c1                  MOV RCX,RAX
00e7c968  488d0531961200          LEA RAX,[0xfa5fa0]
00e7c96f  e80c3659ff              CALL 0x0040ff80
00e7c974  4885c0                  TEST RAX,RAX
00e7c977  743c                    JZ 0x00e7c9b5
00e7c979  488d0d20a1c700          LEA RCX,[0x1af6aa0]
00e7c980  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e7c988  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e7c990  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e7c998  488d0541d51800          LEA RAX,[0x1009ee0]
00e7c99f  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e7c9a7  e8143159ff              CALL 0x0040fac0
00e7c9ac  488d0de5e9c700          LEA RCX,[0x1afb398]
00e7c9b3  eb3a                    JMP 0x00e7c9ef
00e7c9b5  488d0de4a0c700          LEA RCX,[0x1af6aa0]
00e7c9bc  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e7c9c4  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e7c9cc  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e7c9d4  488d05a5001800          LEA RAX,[0xffca80]
00e7c9db  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e7c9e3  e8d83059ff              CALL 0x0040fac0
00e7c9e8  488d0dd1e9c700          LEA RCX,[0x1afb3c0]
00e7c9ef  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e7c9f7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7c9fb  833ddecb410100          CMP dword ptr [0x022995e0],0x0
00e7ca02  7410                    JZ 0x00e7ca14
00e7ca04  e8b7725fff              CALL 0x00473cc0
00e7ca09  498903                  MOV qword ptr [R11],RAX
00e7ca0c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7ca10  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7ca14  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7ca18  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e7ca20  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e7ca25  752b                    JNZ 0x00e7ca52
00e7ca27  48c741081a000000        MOV qword ptr [RCX + 0x8],0x1a
00e7ca2f  833daacb410100          CMP dword ptr [0x022995e0],0x0
00e7ca36  7410                    JZ 0x00e7ca48
00e7ca38  488b11                  MOV RDX,qword ptr [RCX]
00e7ca3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7ca40  e85b725fff              CALL 0x00473ca0
00e7ca45  498913                  MOV qword ptr [R11],RDX
00e7ca48  488d1512e72800          LEA RDX,[0x110b161]
00e7ca4f  488911                  MOV qword ptr [RCX],RDX
00e7ca52  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e7ca5a  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00e7ca62  e8b9e0e9ff              CALL 0x00d1ab20
00e7ca67  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7ca6f  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e7ca77  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e7ca80  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e7ca88  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7ca8d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7ca92  e8eb785fff              CALL 0x00474382
00e7ca97  488b6d00                MOV RBP,qword ptr [RBP]
00e7ca9b  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00e7caa3  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7caa7  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e7caab  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e7caaf  4889c7                  MOV RDI,RAX
00e7cab2  4889f0                  MOV RAX,RSI
00e7cab5  4889de                  MOV RSI,RBX
00e7cab8  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00e7cac0  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00e7cac8  ffd2                    CALL RDX
00e7caca  488b1424                MOV RDX,qword ptr [RSP]
00e7cace  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e7cad6  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e7cade  488d742408              LEA RSI,[RSP + 0x8]
00e7cae3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7cae8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7caed  e8de7b5fff              CALL 0x004746d0
00e7caf2  488b6d00                MOV RBP,qword ptr [RBP]
00e7caf6  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e7cafe  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e7cb06  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00e7cb0e  488db42478020000        LEA RSI,[RSP + 0x278]
00e7cb16  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7cb1f  90                      NOP
00e7cb20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7cb25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7cb2a  e8a17b5fff              CALL 0x004746d0
00e7cb2f  488b6d00                MOV RBP,qword ptr [RBP]
00e7cb33  4885c0                  TEST RAX,RAX
00e7cb36  7524                    JNZ 0x00e7cb5c
00e7cb38  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e7cb40  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e7cb48  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00e7cb50  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e7cb58  31c0                    XOR EAX,EAX
00e7cb5a  eb44                    JMP 0x00e7cba0
00e7cb5c  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e7cb64  488b1d2d583e01          MOV RBX,qword ptr [0x02262398]
00e7cb6b  488d054e271100          LEA RAX,[0xf8f2c0]
00e7cb72  e8c99959ff              CALL 0x00416540
00e7cb77  488b08                  MOV RCX,qword ptr [RAX]
00e7cb7a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7cb7e  b8f4010000              MOV EAX,0x1f4
00e7cb83  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e7cb8b  4881c488030000          ADD RSP,0x388
00e7cb92  5d                      POP RBP
00e7cb93  c3                      RET
00e7cb94  4883c220                ADD RDX,0x20
00e7cb98  48ffc0                  INC RAX
00e7cb9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7cba0  4c39c0                  CMP RAX,R8
00e7cba3  7d66                    JGE 0x00e7cc0b
00e7cba5  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e7cba9  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e7cbad  75e5                    JNZ 0x00e7cb94
00e7cbaf  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e7cbb7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e7cbbf  488b1a                  MOV RBX,qword ptr [RDX]
00e7cbc2  488b06                  MOV RAX,qword ptr [RSI]
00e7cbc5  e8b6ab58ff              CALL 0x00407780
00e7cbca  84c0                    TEST AL,AL
00e7cbcc  7522                    JNZ 0x00e7cbf0
00e7cbce  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e7cbd6  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e7cbde  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e7cbe6  4c8b8424e8000000        MOV R8,qword ptr [RSP + 0xe8]
00e7cbee  eba4                    JMP 0x00e7cb94
00e7cbf0  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7cbf8  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e7cc00  4839d1                  CMP RCX,RDX
00e7cc03  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e7cc0b  7d68                    JGE 0x00e7cc75
00e7cc0d  488b0e                  MOV RCX,qword ptr [RSI]
00e7cc10  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e7cc18  488d4e08                LEA RCX,[RSI + 0x8]
00e7cc1c  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e7cc24  4889f0                  MOV RAX,RSI
00e7cc27  4889ce                  MOV RSI,RCX
00e7cc2a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7cc2f  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7cc34  e8b37a5fff              CALL 0x004746ec
00e7cc39  488b6d00                MOV RBP,qword ptr [RBP]
00e7cc3d  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e7cc45  4885c9                  TEST RCX,RCX
00e7cc48  7415                    JZ 0x00e7cc5f
00e7cc4a  4883f901                CMP RCX,0x1
00e7cc4e  7f0f                    JG 0x00e7cc5f
00e7cc50  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e7cc58  31d2                    XOR EDX,EDX
00e7cc5a  e936040000              JMP 0x00e7d095
00e7cc5f  b901000000              MOV ECX,0x1
00e7cc64  ba19000000              MOV EDX,0x19
00e7cc69  488d1db9d02800          LEA RBX,[0x1109d29]
00e7cc70  e9b6000000              JMP 0x00e7cd2b
00e7cc75  488d05a4f60c00          LEA RAX,[0xf4c320]
00e7cc7c  0f1f4000                NOP dword ptr [RAX]
00e7cc80  e8fb5659ff              CALL 0x00412380
00e7cc85  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e7cc8d  488d0d2cd80b00          LEA RCX,[0xf3a4c0]
00e7cc94  488908                  MOV qword ptr [RAX],RCX
00e7cc97  488d15924dc700          LEA RDX,[0x1af1a30]
00e7cc9e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7cca2  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e7ccaa  488b1a                  MOV RBX,qword ptr [RDX]
00e7ccad  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7ccb1  4889d8                  MOV RAX,RBX
00e7ccb4  4889d3                  MOV RBX,RDX
00e7ccb7  e8643059ff              CALL 0x0040fd20
00e7ccbc  488d0dfdd70b00          LEA RCX,[0xf3a4c0]
00e7ccc3  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e7cccb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7cccf  833d0ac9410100          CMP dword ptr [0x022995e0],0x0
00e7ccd6  7410                    JZ 0x00e7cce8
00e7ccd8  e8e36f5fff              CALL 0x00473cc0
00e7ccdd  498903                  MOV qword ptr [R11],RAX
00e7cce0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7cce4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7cce8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7ccec  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e7ccf4  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00e7ccfc  4889d1                  MOV RCX,RDX
00e7ccff  bf02000000              MOV EDI,0x2
00e7cd04  4889fe                  MOV RSI,RDI
00e7cd07  e894f1e9ff              CALL 0x00d1bea0
00e7cd0c  b890010000              MOV EAX,0x190
00e7cd11  bbe9030000              MOV EBX,0x3e9
00e7cd16  488d0da86c2900          LEA RCX,[0x11139c5]
00e7cd1d  bf20000000              MOV EDI,0x20
00e7cd22  4881c488030000          ADD RSP,0x388
00e7cd29  5d                      POP RBP
00e7cd2a  c3                      RET
00e7cd2b  84c9                    TEST CL,CL
00e7cd2d  0f84c6000000            JZ 0x00e7cdf9
00e7cd33  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e7cd3b  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e7cd43  488d05d6f50c00          LEA RAX,[0xf4c320]
00e7cd4a  e8315659ff              CALL 0x00412380
00e7cd4f  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e7cd57  488d0d62d70b00          LEA RCX,[0xf3a4c0]
00e7cd5e  488908                  MOV qword ptr [RAX],RCX
00e7cd61  488d15484dc700          LEA RDX,[0x1af1ab0]
00e7cd68  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7cd6c  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e7cd74  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e7cd7c  0f1f4000                NOP dword ptr [RAX]
00e7cd80  e89b2f59ff              CALL 0x0040fd20
00e7cd85  488d0d34d70b00          LEA RCX,[0xf3a4c0]
00e7cd8c  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e7cd94  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7cd98  833d41c8410100          CMP dword ptr [0x022995e0],0x0
00e7cd9f  90                      NOP
00e7cda0  7410                    JZ 0x00e7cdb2
00e7cda2  e8196f5fff              CALL 0x00473cc0
00e7cda7  498903                  MOV qword ptr [R11],RAX
00e7cdaa  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7cdae  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7cdb2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7cdb6  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e7cdbe  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00e7cdc6  4889d1                  MOV RCX,RDX
00e7cdc9  bf02000000              MOV EDI,0x2
00e7cdce  4889fe                  MOV RSI,RDI
00e7cdd1  e8caf0e9ff              CALL 0x00d1bea0
00e7cdd6  b890010000              MOV EAX,0x190
00e7cddb  bbe9030000              MOV EBX,0x3e9
00e7cde0  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7cde8  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e7cdf0  4881c488030000          ADD RSP,0x388
00e7cdf7  5d                      POP RBP
00e7cdf8  c3                      RET
00e7cdf9  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e7ce01  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00e7ce09  e812d7e9ff              CALL 0x00d1a520
00e7ce0e  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00e7ce16  488d7fd0                LEA RDI,[RDI + -0x30]
00e7ce1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e7ce20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7ce25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7ce2a  e84a755fff              CALL 0x00474379
00e7ce2f  488b6d00                MOV RBP,qword ptr [RBP]
00e7ce33  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e7ce3b  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e7ce43  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e7ce4b  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e7ce53  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e7ce5b  488b11                  MOV RDX,qword ptr [RCX]
00e7ce5e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e7ce62  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e7ce6a  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e7ce72  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e7ce7a  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00e7ce82  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7ce86  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e7ce8a  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7ce8e  4889e7                  MOV RDI,RSP
00e7ce91  488db424f8020000        LEA RSI,[RSP + 0x2f8]
00e7ce99  0f1f8000000000          NOP dword ptr [RAX]
00e7cea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7cea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7ceaa  e813785fff              CALL 0x004746c2
00e7ceaf  488b6d00                MOV RBP,qword ptr [RBP]
00e7ceb3  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00e7cebb  4889ca                  MOV RDX,RCX
00e7cebe  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00e7cec6  ffd2                    CALL RDX
00e7cec8  4885f6                  TEST RSI,RSI
00e7cecb  0f85d0000000            JNZ 0x00e7cfa1
00e7ced1  483d98750000            CMP RAX,0x7598
00e7ced7  0f8491000000            JZ 0x00e7cf6e
00e7cedd  0f1f00                  NOP dword ptr [RAX]
00e7cee0  483d97750000            CMP RAX,0x7597
00e7cee6  7537                    JNZ 0x00e7cf1f
00e7cee8  488b1da9543e01          MOV RBX,qword ptr [0x02262398]
00e7ceef  488d05ca231100          LEA RAX,[0xf8f2c0]
00e7cef6  b9ee030000              MOV ECX,0x3ee
00e7cefb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7cf00  e83b9659ff              CALL 0x00416540
00e7cf05  488b08                  MOV RCX,qword ptr [RAX]
00e7cf08  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7cf0c  b891010000              MOV EAX,0x191
00e7cf11  bbee030000              MOV EBX,0x3ee
00e7cf16  4881c488030000          ADD RSP,0x388
00e7cf1d  5d                      POP RBP
00e7cf1e  c3                      RET
00e7cf1f  4889f8                  MOV RAX,RDI
00e7cf22  e8792d59ff              CALL 0x0040fca0
00e7cf27  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00e7cf2f  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e7cf36  488d1d6f8d2800          LEA RBX,[0x1105cac]
00e7cf3d  488d3dfcd60b00          LEA RDI,[0xf3a640]
00e7cf44  4889c6                  MOV RSI,RAX
00e7cf47  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e7cf4f  4889ca                  MOV RDX,RCX
00e7cf52  b916000000              MOV ECX,0x16
00e7cf57  ffd2                    CALL RDX
00e7cf59  b8c8000000              MOV EAX,0xc8
00e7cf5e  31db                    XOR EBX,EBX
00e7cf60  31c9                    XOR ECX,ECX
00e7cf62  4889df                  MOV RDI,RBX
00e7cf65  4881c488030000          ADD RSP,0x388
00e7cf6c  5d                      POP RBP
00e7cf6d  c3                      RET
00e7cf6e  488b1d23543e01          MOV RBX,qword ptr [0x02262398]
00e7cf75  488d0544231100          LEA RAX,[0xf8f2c0]
00e7cf7c  b9ec030000              MOV ECX,0x3ec
00e7cf81  e8ba9559ff              CALL 0x00416540
00e7cf86  488b08                  MOV RCX,qword ptr [RAX]
00e7cf89  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7cf8d  b891010000              MOV EAX,0x191
00e7cf92  bbec030000              MOV EBX,0x3ec
00e7cf97  4881c488030000          ADD RSP,0x388
00e7cf9e  5d                      POP RBP
00e7cf9f  90                      NOP
00e7cfa0  c3                      RET
00e7cfa1  4c898c24c0000000        MOV qword ptr [RSP + 0xc0],R9
00e7cfa9  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00e7cfad  4c89c0                  MOV RAX,R8
00e7cfb0  ffd1                    CALL RCX
00e7cfb2  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e7cfba  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e7cfc2  488d0557f30c00          LEA RAX,[0xf4c320]
00e7cfc9  e8b25359ff              CALL 0x00412380
00e7cfce  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e7cfd6  488d0de3d40b00          LEA RCX,[0xf3a4c0]
00e7cfdd  488908                  MOV qword ptr [RAX],RCX
00e7cfe0  488d15394bc700          LEA RDX,[0x1af1b20]
00e7cfe7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7cfeb  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e7cff3  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e7cffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7d000  e81b2d59ff              CALL 0x0040fd20
00e7d005  488d0db4d40b00          LEA RCX,[0xf3a4c0]
00e7d00c  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e7d014  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7d018  833dc1c5410100          CMP dword ptr [0x022995e0],0x0
00e7d01f  90                      NOP
00e7d020  7410                    JZ 0x00e7d032
00e7d022  e8996c5fff              CALL 0x00473cc0
00e7d027  498903                  MOV qword ptr [R11],RAX
00e7d02a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7d02e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7d032  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7d036  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e7d03e  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00e7d046  4889d1                  MOV RCX,RDX
00e7d049  bf02000000              MOV EDI,0x2
00e7d04e  4889fe                  MOV RSI,RDI
00e7d051  e84aeee9ff              CALL 0x00d1bea0
00e7d056  488b1d3b533e01          MOV RBX,qword ptr [0x02262398]
00e7d05d  488d055c221100          LEA RAX,[0xf8f2c0]
00e7d064  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e7d06c  e8cf9459ff              CALL 0x00416540
00e7d071  488b08                  MOV RCX,qword ptr [RAX]
00e7d074  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7d078  b8f4010000              MOV EAX,0x1f4
00e7d07d  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e7d085  4881c488030000          ADD RSP,0x388
00e7d08c  5d                      POP RBP
00e7d08d  c3                      RET
00e7d08e  4883c110                ADD RCX,0x10
00e7d092  48ffc2                  INC RDX
00e7d095  4885d2                  TEST RDX,RDX
00e7d098  7f6b                    JG 0x00e7d105
00e7d09a  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e7d09e  6690                    NOP
00e7d0a0  4885db                  TEST RBX,RBX
00e7d0a3  7507                    JNZ 0x00e7d0ac
00e7d0a5  bb01000000              MOV EBX,0x1
00e7d0aa  eb3c                    JMP 0x00e7d0e8
00e7d0ac  48899424e8000000        MOV qword ptr [RSP + 0xe8],RDX
00e7d0b4  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00e7d0bc  488b01                  MOV RAX,qword ptr [RCX]
00e7d0bf  90                      NOP
00e7d0c0  e85bbe5eff              CALL 0x00468f20
00e7d0c5  483de8030000            CMP RAX,0x3e8
00e7d0cb  0f9fc1                  SETG CL
00e7d0ce  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e7d0d6  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e7d0de  89cb                    MOV EBX,ECX
00e7d0e0  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e7d0e8  84db                    TEST BL,BL
00e7d0ea  74a2                    JZ 0x00e7d08e
00e7d0ec  b901000000              MOV ECX,0x1
00e7d0f1  ba2b000000              MOV EDX,0x2b
00e7d0f6  488d1d805d2a00          LEA RBX,[0x1122e7d]
00e7d0fd  0f1f00                  NOP dword ptr [RAX]
00e7d100  e926fcffff              JMP 0x00e7cd2b
00e7d105  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e7d10d  4885c9                  TEST RCX,RCX
00e7d110  743b                    JZ 0x00e7d14d
00e7d112  488b09                  MOV RCX,qword ptr [RCX]
00e7d115  4885c9                  TEST RCX,RCX
00e7d118  7412                    JZ 0x00e7d12c
00e7d11a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e7d120  4883f901                CMP RCX,0x1
00e7d124  7406                    JZ 0x00e7d12c
00e7d126  4883f902                CMP RCX,0x2
00e7d12a  750b                    JNZ 0x00e7d137
00e7d12c  31c9                    XOR ECX,ECX
00e7d12e  31d2                    XOR EDX,EDX
00e7d130  31db                    XOR EBX,EBX
00e7d132  e9f4fbffff              JMP 0x00e7cd2b
00e7d137  b901000000              MOV ECX,0x1
00e7d13c  ba1e000000              MOV EDX,0x1e
00e7d141  488d1d0f3d2900          LEA RBX,[0x1110e57]
00e7d148  e9defbffff              JMP 0x00e7cd2b
00e7d14d  31c9                    XOR ECX,ECX
00e7d14f  31d2                    XOR EDX,EDX
00e7d151  31db                    XOR EBX,EBX
00e7d153  e9d3fbffff              JMP 0x00e7cd2b
00e7d158  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7d15d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7d162  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7d167  e8744c5fff              CALL 0x00471de0
00e7d16c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7d171  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7d176  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e7d17b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7d180  e91bf4ffff              JMP 0x00e7c5a0
