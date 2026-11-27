// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesDoodle
// function_id: FUNC-0xe6a780
// entry: 0xe6a780  body_end(excl): 0xe6b798
// instructions: 737

00e6a780  4c8da424f8faffff        LEA R12,[RSP + -0x508]
00e6a788  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6a78c  0f86da0f0000            JBE 0x00e6b76c
00e6a792  55                      PUSH RBP
00e6a793  4889e5                  MOV RBP,RSP
00e6a796  4881ec80050000          SUB RSP,0x580
00e6a79d  4889842490050000        MOV qword ptr [RSP + 0x590],RAX
00e6a7a5  48899c2498050000        MOV qword ptr [RSP + 0x598],RBX
00e6a7ad  48898c24a0050000        MOV qword ptr [RSP + 0x5a0],RCX
00e6a7b5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6a7bc  4889c8                  MOV RAX,RCX
00e6a7bf  90                      NOP
00e6a7c0  ffd2                    CALL RDX
00e6a7c2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e6a7c7  7508                    JNZ 0x00e6a7d1
00e6a7c9  31c9                    XOR ECX,ECX
00e6a7cb  31db                    XOR EBX,EBX
00e6a7cd  31c0                    XOR EAX,EAX
00e6a7cf  eb42                    JMP 0x00e6a813
00e6a7d1  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e6a7d9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6a7e0  488b8424a0050000        MOV RAX,qword ptr [RSP + 0x5a0]
00e6a7e8  ffd2                    CALL RDX
00e6a7ea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6a7ee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e6a7f2  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6a7fa  488d059fb21300          LEA RAX,[0xfa5aa0]
00e6a801  e87a565aff              CALL 0x0040fe80
00e6a806  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00e6a80e  e80d7361ff              CALL 0x00481b20
00e6a813  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e6a81b  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e6a823  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e6a82b  488b942498050000        MOV RDX,qword ptr [RSP + 0x598]
00e6a833  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6a83a  488b8424a0050000        MOV RAX,qword ptr [RSP + 0x5a0]
00e6a842  ffd6                    CALL RSI
00e6a844  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6a84c  488d058dff1900          LEA RAX,[0x100a7e0]
00e6a853  e8287b5aff              CALL 0x00412380
00e6a858  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6a860  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6a864  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e6a86c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6a870  833d69ed420100          CMP dword ptr [0x022995e0],0x0
00e6a877  750a                    JNZ 0x00e6a883
00e6a879  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e6a881  eb10                    JMP 0x00e6a893
00e6a883  e8189460ff              CALL 0x00473ca0
00e6a888  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e6a890  498933                  MOV qword ptr [R11],RSI
00e6a893  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e6a89b  488930                  MOV qword ptr [RAX],RSI
00e6a89e  488d1dfbc1c800          LEA RBX,[0x1af6aa0]
00e6a8a5  4889c1                  MOV RCX,RAX
00e6a8a8  488d05f1b61300          LEA RAX,[0xfa5fa0]
00e6a8af  e8cc565aff              CALL 0x0040ff80
00e6a8b4  4885c0                  TEST RAX,RAX
00e6a8b7  7445                    JZ 0x00e6a8fe
00e6a8b9  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00e6a8c2  488d0dd7c1c800          LEA RCX,[0x1af6aa0]
00e6a8c9  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e6a8d1  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e6a8d9  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00e6a8e1  488d05f8f51900          LEA RAX,[0x1009ee0]
00e6a8e8  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e6a8f0  e8cb515aff              CALL 0x0040fac0
00e6a8f5  488d0d9c0ac900          LEA RCX,[0x1afb398]
00e6a8fc  eb43                    JMP 0x00e6a941
00e6a8fe  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e6a907  488d0d92c1c800          LEA RCX,[0x1af6aa0]
00e6a90e  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6a916  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e6a91e  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e6a926  488d0553211900          LEA RAX,[0xffca80]
00e6a92d  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6a935  e886515aff              CALL 0x0040fac0
00e6a93a  488d0d7f0ac900          LEA RCX,[0x1afb3c0]
00e6a941  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e6a949  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6a94d  833d8cec420100          CMP dword ptr [0x022995e0],0x0
00e6a954  7410                    JZ 0x00e6a966
00e6a956  e8659360ff              CALL 0x00473cc0
00e6a95b  498903                  MOV qword ptr [R11],RAX
00e6a95e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6a962  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6a966  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6a96a  488d054f422100          LEA RAX,[0x107ebc0]
00e6a971  e80a7a5aff              CALL 0x00412380
00e6a976  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e6a97e  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e6a986  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6a98d  488d1d8cb20a00          LEA RBX,[0xf15c20]
00e6a994  4889c6                  MOV RSI,RAX
00e6a997  488b8424a0050000        MOV RAX,qword ptr [RSP + 0x5a0]
00e6a99f  4889f1                  MOV RCX,RSI
00e6a9a2  ffd2                    CALL RDX
00e6a9a4  4885c0                  TEST RAX,RAX
00e6a9a7  0f841e010000            JZ 0x00e6aacb
00e6a9ad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e6a9b1  4889d8                  MOV RAX,RBX
00e6a9b4  ffd1                    CALL RCX
00e6a9b6  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e6a9be  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e6a9c6  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e6a9ce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e6a9d5  488b8424a0050000        MOV RAX,qword ptr [RSP + 0x5a0]
00e6a9dd  ffd2                    CALL RDX
00e6a9df  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6a9e7  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e6a9ef  488d052a190e00          LEA RAX,[0xf4c320]
00e6a9f6  e885795aff              CALL 0x00412380
00e6a9fb  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6aa03  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e6aa0b  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e6aa13  e808535aff              CALL 0x0040fd20
00e6aa18  488d0da1fa0c00          LEA RCX,[0xf3a4c0]
00e6aa1f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6aa27  48890a                  MOV qword ptr [RDX],RCX
00e6aa2a  833dafeb420100          CMP dword ptr [0x022995e0],0x0
00e6aa31  7410                    JZ 0x00e6aa43
00e6aa33  e8889260ff              CALL 0x00473cc0
00e6aa38  498903                  MOV qword ptr [R11],RAX
00e6aa3b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6aa3f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e6aa43  48894208                MOV qword ptr [RDX + 0x8],RAX
00e6aa47  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e6aa4f  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6aa57  e8c4525aff              CALL 0x0040fd20
00e6aa5c  488d0d5dfa0c00          LEA RCX,[0xf3a4c0]
00e6aa63  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6aa6b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6aa6f  833d6aeb420100          CMP dword ptr [0x022995e0],0x0
00e6aa76  7410                    JZ 0x00e6aa88
00e6aa78  e8439260ff              CALL 0x00473cc0
00e6aa7d  498903                  MOV qword ptr [R11],RAX
00e6aa80  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6aa84  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6aa88  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6aa8c  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6aa94  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6aa9c  4889d1                  MOV RCX,RDX
00e6aa9f  bf02000000              MOV EDI,0x2
00e6aaa4  4889fe                  MOV RSI,RDI
00e6aaa7  e8f413ebff              CALL 0x00d1bea0
00e6aaac  b890010000              MOV EAX,0x190
00e6aab1  bbe9030000              MOV EBX,0x3e9
00e6aab6  488d0d1fef2a00          LEA RCX,[0x11199dc]
00e6aabd  bf24000000              MOV EDI,0x24
00e6aac2  4881c480050000          ADD RSP,0x580
00e6aac9  5d                      POP RBP
00e6aaca  c3                      RET
00e6aacb  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e6aad3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6aada  488b8424a0050000        MOV RAX,qword ptr [RSP + 0x5a0]
00e6aae2  ffd2                    CALL RDX
00e6aae4  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6aaec  488d05edfc1900          LEA RAX,[0x100a7e0]
00e6aaf3  e888785aff              CALL 0x00412380
00e6aaf8  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6ab00  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6ab04  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6ab0c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6ab10  833dc9ea420100          CMP dword ptr [0x022995e0],0x0
00e6ab17  750a                    JNZ 0x00e6ab23
00e6ab19  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e6ab21  eb10                    JMP 0x00e6ab33
00e6ab23  e8789160ff              CALL 0x00473ca0
00e6ab28  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e6ab30  498913                  MOV qword ptr [R11],RDX
00e6ab33  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e6ab3b  488910                  MOV qword ptr [RAX],RDX
00e6ab3e  488d1d5bbfc800          LEA RBX,[0x1af6aa0]
00e6ab45  4889c1                  MOV RCX,RAX
00e6ab48  488d0551b41300          LEA RAX,[0xfa5fa0]
00e6ab4f  e82c545aff              CALL 0x0040ff80
00e6ab54  4885c0                  TEST RAX,RAX
00e6ab57  743c                    JZ 0x00e6ab95
00e6ab59  488d0d40bfc800          LEA RCX,[0x1af6aa0]
00e6ab60  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e6ab68  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e6ab70  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e6ab78  488d0561f31900          LEA RAX,[0x1009ee0]
00e6ab7f  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e6ab87  e8344f5aff              CALL 0x0040fac0
00e6ab8c  488d0d0508c900          LEA RCX,[0x1afb398]
00e6ab93  eb3a                    JMP 0x00e6abcf
00e6ab95  488d0d04bfc800          LEA RCX,[0x1af6aa0]
00e6ab9c  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6aba4  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e6abac  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e6abb4  488d05c51e1900          LEA RAX,[0xffca80]
00e6abbb  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6abc3  e8f84e5aff              CALL 0x0040fac0
00e6abc8  488d0df107c900          LEA RCX,[0x1afb3c0]
00e6abcf  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e6abd7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6abdb  833dfee9420100          CMP dword ptr [0x022995e0],0x0
00e6abe2  7410                    JZ 0x00e6abf4
00e6abe4  e8d79060ff              CALL 0x00473cc0
00e6abe9  498903                  MOV qword ptr [R11],RAX
00e6abec  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6abf0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6abf4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6abf8  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6ac00  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6ac08  e813ffeaff              CALL 0x00d1ab20
00e6ac0d  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e6ac15  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6ac1d  440f11bc24d0030000      MOVUPS xmmword ptr [RSP + 0x3d0],XMM15
00e6ac26  488dbc24d8030000        LEA RDI,[RSP + 0x3d8]
00e6ac2e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6ac37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6ac40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ac45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ac4a  e8339760ff              CALL 0x00474382
00e6ac4f  488b6d00                MOV RBP,qword ptr [RBP]
00e6ac53  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00e6ac5b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6ac5f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e6ac63  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e6ac67  4889c7                  MOV RDI,RAX
00e6ac6a  4889f0                  MOV RAX,RSI
00e6ac6d  4889de                  MOV RSI,RBX
00e6ac70  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e6ac78  488b8c24a0050000        MOV RCX,qword ptr [RSP + 0x5a0]
00e6ac80  ffd2                    CALL RDX
00e6ac82  488b1424                MOV RDX,qword ptr [RSP]
00e6ac86  48899424d0030000        MOV qword ptr [RSP + 0x3d0],RDX
00e6ac8e  488dbc24d8030000        LEA RDI,[RSP + 0x3d8]
00e6ac96  488d742408              LEA RSI,[RSP + 0x8]
00e6ac9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6aca0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6aca5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6acaa  e8219a60ff              CALL 0x004746d0
00e6acaf  488b6d00                MOV RBP,qword ptr [RBP]
00e6acb3  488b9424d0030000        MOV RDX,qword ptr [RSP + 0x3d0]
00e6acbb  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00e6acc3  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e6accb  488db424d8030000        LEA RSI,[RSP + 0x3d8]
00e6acd3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6acdc  0f1f4000                NOP dword ptr [RAX]
00e6ace0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ace5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6acea  e8e19960ff              CALL 0x004746d0
00e6acef  488b6d00                MOV RBP,qword ptr [RBP]
00e6acf3  4885c0                  TEST RAX,RAX
00e6acf6  0f859d000000            JNZ 0x00e6ad99
00e6acfc  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e6ad04  48837e3800              CMP qword ptr [RSI + 0x38],0x0
00e6ad09  751f                    JNZ 0x00e6ad2a
00e6ad0b  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e6ad13  4c8b842480030000        MOV R8,qword ptr [RSP + 0x380]
00e6ad1b  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00e6ad23  31c0                    XOR EAX,EAX
00e6ad25  e91f090000              JMP 0x00e6b649
00e6ad2a  488d05ef150e00          LEA RAX,[0xf4c320]
00e6ad31  e84a765aff              CALL 0x00412380
00e6ad36  488d0d83f70c00          LEA RCX,[0xf3a4c0]
00e6ad3d  488908                  MOV qword ptr [RAX],RCX
00e6ad40  488d15c96cc800          LEA RDX,[0x1af1a10]
00e6ad47  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6ad4b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6ad4f  488d0daa6dc800          LEA RCX,[0x1af1b00]
00e6ad56  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6ad5a  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6ad62  4889c1                  MOV RCX,RAX
00e6ad65  bf02000000              MOV EDI,0x2
00e6ad6a  4889fe                  MOV RSI,RDI
00e6ad6d  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6ad75  e82611ebff              CALL 0x00d1bea0
00e6ad7a  b890010000              MOV EAX,0x190
00e6ad7f  bbe9030000              MOV EBX,0x3e9
00e6ad84  488d0d58042a00          LEA RCX,[0x110b1e3]
00e6ad8b  bf1a000000              MOV EDI,0x1a
00e6ad90  4881c480050000          ADD RSP,0x580
00e6ad97  5d                      POP RBP
00e6ad98  c3                      RET
00e6ad99  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e6ada1  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e6ada9  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e6adb1  488b05f8753f01          MOV RAX,qword ptr [0x022623b0]
00e6adb8  f20f1005686ac900        MOVSD XMM0,qword ptr [0x01b01828]
00e6adc0  488b1d696ac900          MOV RBX,qword ptr [0x01b01830]
00e6adc7  488b0d6a6ac900          MOV RCX,qword ptr [0x01b01838]
00e6adce  488b3d6b6ac900          MOV RDI,qword ptr [0x01b01840]
00e6add5  488b356c6ac900          MOV RSI,qword ptr [0x01b01848]
00e6addc  4c8b056d6ac900          MOV R8,qword ptr [0x01b01850]
00e6ade3  4c8b0d6e6ac900          MOV R9,qword ptr [0x01b01858]
00e6adea  4c8b156f6ac900          MOV R10,qword ptr [0x01b01860]
00e6adf1  e84aebe8ff              CALL 0x00cf9940
00e6adf6  488d0523781d00          LEA RAX,[0x1042620]
00e6adfd  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e6ae05  e8b64c5aff              CALL 0x0040fac0
00e6ae0a  4889c3                  MOV RBX,RAX
00e6ae0d  488d050c781d00          LEA RAX,[0x1042620]
00e6ae14  e8476e6bff              CALL 0x00521c60
00e6ae19  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e6ae21  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e6ae29  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6ae31  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6ae39  e8220bebff              CALL 0x00d1b960
00e6ae3e  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e6ae46  488dbc2468020000        LEA RDI,[RSP + 0x268]
00e6ae4e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6ae52  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6ae5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6ae60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6ae65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6ae6a  e81c9560ff              CALL 0x0047438b
00e6ae6f  488b6d00                MOV RBP,qword ptr [RBP]
00e6ae73  488d1546f60c00          LEA RDX,[0xf3a4c0]
00e6ae7a  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e6ae82  4c8d1dd76ac800          LEA R11,[0x1af1960]
00e6ae89  4c899c2470020000        MOV qword ptr [RSP + 0x270],R11
00e6ae91  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e6ae99  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e6aea1  31c0                    XOR EAX,EAX
00e6aea3  e858e95eff              CALL 0x00459800
00e6aea8  e8734e5aff              CALL 0x0040fd20
00e6aead  488d150cf60c00          LEA RDX,[0xf3a4c0]
00e6aeb4  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e6aebc  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e6aec4  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e6aecc  4c8d1dad6ac800          LEA R11,[0x1af1980]
00e6aed3  4c899c2490020000        MOV qword ptr [RSP + 0x290],R11
00e6aedb  4c8b9c24d8000000        MOV R11,qword ptr [RSP + 0xd8]
00e6aee3  4d85db                  TEST R11,R11
00e6aee6  7406                    JZ 0x00e6aeee
00e6aee8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6aeec  eb03                    JMP 0x00e6aef1
00e6aeee  4c89d8                  MOV RAX,R11
00e6aef1  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00e6aef9  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6af01  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e6af09  48899424a8020000        MOV qword ptr [RSP + 0x2a8],RDX
00e6af11  488d0d786ac800          LEA RCX,[0x1af1990]
00e6af18  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e6af20  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e6af28  e8734d5aff              CALL 0x0040fca0
00e6af2d  488d0d0cf70c00          LEA RCX,[0xf3a640]
00e6af34  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e6af3c  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e6af44  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6af49  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6af52  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e6af5a  bb02000000              MOV EBX,0x2
00e6af5f  31ff                    XOR EDI,EDI
00e6af61  488db42468020000        LEA RSI,[RSP + 0x268]
00e6af69  41b806000000            MOV R8D,0x6
00e6af6f  4d89c1                  MOV R9,R8
00e6af72  31c9                    XOR ECX,ECX
00e6af74  e847a9c6ff              CALL 0x00ad58c0
00e6af79  488dbc24c8020000        LEA RDI,[RSP + 0x2c8]
00e6af81  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e6af89  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6af8e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6af93  e8389760ff              CALL 0x004746d0
00e6af98  488b6d00                MOV RBP,qword ptr [RBP]
00e6af9c  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00e6afa4  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00e6afac  e86fdf5fff              CALL 0x00468f20
00e6afb1  483df4010000            CMP RAX,0x1f4
00e6afb7  7e16                    JLE 0x00e6afcf
00e6afb9  b801000000              MOV EAX,0x1
00e6afbe  b91e000000              MOV ECX,0x1e
00e6afc3  488d15515e2a00          LEA RDX,[0x1110e1b]
00e6afca  e971010000              JMP 0x00e6b140
00e6afcf  4883bc240803000000      CMP qword ptr [RSP + 0x308],0x0
00e6afd8  0f8449010000            JZ 0x00e6b127
00e6afde  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e6afe7  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e6aff0  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e6aff9  440f11bc24e8040000      MOVUPS xmmword ptr [RSP + 0x4e8],XMM15
00e6b002  488dbc24f0040000        LEA RDI,[RSP + 0x4f0]
00e6b00a  488d7fd0                LEA RDI,[RDI + -0x30]
00e6b00e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6b017  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6b020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6b025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6b02a  e84a9360ff              CALL 0x00474379
00e6b02f  488b6d00                MOV RBP,qword ptr [RBP]
00e6b033  488d8424e8040000        LEA RAX,[RSP + 0x4e8]
00e6b03b  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e6b043  e8b8f55eff              CALL 0x0045a600
00e6b048  898424e4010000          MOV dword ptr [RSP + 0x1e4],EAX
00e6b04f  488d054a141200          LEA RAX,[0xf8c4a0]
00e6b056  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00e6b05e  488d0dd9fe2800          LEA RCX,[0x10faf3e]
00e6b065  bf0d000000              MOV EDI,0xd
00e6b06a  e8f1cd5aff              CALL 0x00417e60
00e6b06f  c60001                  MOV byte ptr [RAX],0x1
00e6b072  488d0527141200          LEA RAX,[0xf8c4a0]
00e6b079  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00e6b081  488d0de4df2700          LEA RCX,[0x10e906c]
00e6b088  bf02000000              MOV EDI,0x2
00e6b08d  e8cecd5aff              CALL 0x00417e60
00e6b092  c60001                  MOV byte ptr [RAX],0x1
00e6b095  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e6b09d  488b08                  MOV RCX,qword ptr [RAX]
00e6b0a0  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e6b0a8  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6b0ac  4889bc24b8000000        MOV qword ptr [RSP + 0xb8],RDI
00e6b0b4  488d05e5131200          LEA RAX,[0xf8c4a0]
00e6b0bb  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00e6b0c3  e8b8c95aff              CALL 0x00417a80
00e6b0c8  84db                    TEST BL,BL
00e6b0ca  7463                    JZ 0x00e6b12f
00e6b0cc  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6b0d4  4883f902                CMP RCX,0x2
00e6b0d8  7534                    JNZ 0x00e6b10e
00e6b0da  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e6b0e2  6681396675              CMP word ptr [RCX],0x7566
00e6b0e7  7404                    JZ 0x00e6b0ed
00e6b0e9  31c9                    XOR ECX,ECX
00e6b0eb  eb23                    JMP 0x00e6b110
00e6b0ed  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00e6b0f5  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00e6b0fd  0f1f00                  NOP dword ptr [RAX]
00e6b100  e81bde5fff              CALL 0x00468f20
00e6b105  4883f804                CMP RAX,0x4
00e6b109  0f9fc1                  SETG CL
00e6b10c  eb02                    JMP 0x00e6b110
00e6b10e  31c9                    XOR ECX,ECX
00e6b110  84c9                    TEST CL,CL
00e6b112  7413                    JZ 0x00e6b127
00e6b114  b801000000              MOV EAX,0x1
00e6b119  b91c000000              MOV ECX,0x1c
00e6b11e  488d15e22e2a00          LEA RDX,[0x110e007]
00e6b125  eb19                    JMP 0x00e6b140
00e6b127  31c0                    XOR EAX,EAX
00e6b129  31c9                    XOR ECX,ECX
00e6b12b  31d2                    XOR EDX,EDX
00e6b12d  eb11                    JMP 0x00e6b140
00e6b12f  b801000000              MOV EAX,0x1
00e6b134  b923000000              MOV ECX,0x23
00e6b139  488d155ad02a00          LEA RDX,[0x111819a]
00e6b140  84c0                    TEST AL,AL
00e6b142  0f8586040000            JNZ 0x00e6b5ce
00e6b148  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6b150  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6b158  e8e32cebff              CALL 0x00d1de40
00e6b15d  488dbc2458040000        LEA RDI,[RSP + 0x458]
00e6b165  488d7fd0                LEA RDI,[RDI + -0x30]
00e6b169  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6b16e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6b173  e8019260ff              CALL 0x00474379
00e6b178  488b6d00                MOV RBP,qword ptr [RBP]
00e6b17c  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e6b184  48898c2458040000        MOV qword ptr [RSP + 0x458],RCX
00e6b18c  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e6b194  48898c2460040000        MOV qword ptr [RSP + 0x460],RCX
00e6b19c  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e6b1a4  488b11                  MOV RDX,qword ptr [RCX]
00e6b1a7  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e6b1ab  4889942468040000        MOV qword ptr [RSP + 0x468],RDX
00e6b1b3  4889b42470040000        MOV qword ptr [RSP + 0x470],RSI
00e6b1bb  48c784248804000001000000  MOV qword ptr [RSP + 0x488],0x1
00e6b1c7  48c784249804000000020000  MOV qword ptr [RSP + 0x498],0x200
00e6b1d3  48c784249004000000020000  MOV qword ptr [RSP + 0x490],0x200
00e6b1df  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00e6b1e7  48899c24c8040000        MOV qword ptr [RSP + 0x4c8],RBX
00e6b1ef  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e6b1f3  4883fa0b                CMP RDX,0xb
00e6b1f7  0f858c000000            JNZ 0x00e6b289
00e6b1fd  4c8b01                  MOV R8,qword ptr [RCX]
00e6b200  49b933363043565f5330    MOV R9,0x30535f5643303633
00e6b20a  4d3908                  CMP qword ptr [R8],R9
00e6b20d  751c                    JNZ 0x00e6b22b
00e6b20f  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6b216  750d                    JNZ 0x00e6b225
00e6b218  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6b21d  7473                    JZ 0x00e6b292
00e6b21f  4883fa0b                CMP RDX,0xb
00e6b223  eb0a                    JMP 0x00e6b22f
00e6b225  4883fa0b                CMP RDX,0xb
00e6b229  eb04                    JMP 0x00e6b22f
00e6b22b  4883fa0b                CMP RDX,0xb
00e6b22f  7558                    JNZ 0x00e6b289
00e6b231  49b933363043565f4330    MOV R9,0x30435f5643303633
00e6b23b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6b240  4d3908                  CMP qword ptr [R8],R9
00e6b243  751d                    JNZ 0x00e6b262
00e6b245  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6b24c  750d                    JNZ 0x00e6b25b
00e6b24e  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6b253  743d                    JZ 0x00e6b292
00e6b255  4883fa0b                CMP RDX,0xb
00e6b259  eb0b                    JMP 0x00e6b266
00e6b25b  4883fa0b                CMP RDX,0xb
00e6b25f  90                      NOP
00e6b260  eb04                    JMP 0x00e6b266
00e6b262  4883fa0b                CMP RDX,0xb
00e6b266  7521                    JNZ 0x00e6b289
00e6b268  48ba33363043565f5730    MOV RDX,0x30575f5643303633
00e6b272  493910                  CMP qword ptr [R8],RDX
00e6b275  7512                    JNZ 0x00e6b289
00e6b277  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6b27e  6690                    NOP
00e6b280  7507                    JNZ 0x00e6b289
00e6b282  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6b287  7409                    JZ 0x00e6b292
00e6b289  440f11bc24c0040000      MOVUPS xmmword ptr [RSP + 0x4c0],XMM15
00e6b292  488b942490050000        MOV RDX,qword ptr [RSP + 0x590]
00e6b29a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6b29e  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e6b2a2  498b5038                MOV RDX,qword ptr [R8 + 0x38]
00e6b2a6  4889e7                  MOV RDI,RSP
00e6b2a9  488db42458040000        LEA RSI,[RSP + 0x458]
00e6b2b1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6b2ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e6b2c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6b2c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6b2ca  e8f39360ff              CALL 0x004746c2
00e6b2cf  488b6d00                MOV RBP,qword ptr [RBP]
00e6b2d3  488b9c2498050000        MOV RBX,qword ptr [RSP + 0x598]
00e6b2db  488b8c24a0050000        MOV RCX,qword ptr [RSP + 0x5a0]
00e6b2e3  ffd2                    CALL RDX
00e6b2e5  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e6b2ed  48899c24c0010000        MOV qword ptr [RSP + 0x1c0],RBX
00e6b2f5  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00e6b2fd  4889bc24d0010000        MOV qword ptr [RSP + 0x1d0],RDI
00e6b305  4885f6                  TEST RSI,RSI
00e6b308  0f85cb000000            JNZ 0x00e6b3d9
00e6b30e  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e6b316  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6b31f  90                      NOP
00e6b320  4881fa98750000          CMP RDX,0x7598
00e6b327  0f847a000000            JZ 0x00e6b3a7
00e6b32d  4881fa97750000          CMP RDX,0x7597
00e6b334  743f                    JZ 0x00e6b375
00e6b336  4889f8                  MOV RAX,RDI
00e6b339  e862495aff              CALL 0x0040fca0
00e6b33e  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00e6b346  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6b34d  488d1d58a92900          LEA RBX,[0x1105cac]
00e6b354  488d3de5f20c00          LEA RDI,[0xf3a640]
00e6b35b  4889c6                  MOV RSI,RAX
00e6b35e  488b8424a0050000        MOV RAX,qword ptr [RSP + 0x5a0]
00e6b366  4889ca                  MOV RDX,RCX
00e6b369  b916000000              MOV ECX,0x16
00e6b36e  ffd2                    CALL RDX
00e6b370  e944020000              JMP 0x00e6b5b9
00e6b375  488b1d1c703f01          MOV RBX,qword ptr [0x02262398]
00e6b37c  488d053d3f1200          LEA RAX,[0xf8f2c0]
00e6b383  b9ee030000              MOV ECX,0x3ee
00e6b388  e8b3b15aff              CALL 0x00416540
00e6b38d  488b08                  MOV RCX,qword ptr [RAX]
00e6b390  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6b394  b891010000              MOV EAX,0x191
00e6b399  bbee030000              MOV EBX,0x3ee
00e6b39e  4881c480050000          ADD RSP,0x580
00e6b3a5  5d                      POP RBP
00e6b3a6  c3                      RET
00e6b3a7  488b1dea6f3f01          MOV RBX,qword ptr [0x02262398]
00e6b3ae  488d050b3f1200          LEA RAX,[0xf8f2c0]
00e6b3b5  b9ec030000              MOV ECX,0x3ec
00e6b3ba  e881b15aff              CALL 0x00416540
00e6b3bf  488b08                  MOV RCX,qword ptr [RAX]
00e6b3c2  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6b3c6  b891010000              MOV EAX,0x191
00e6b3cb  bbec030000              MOV EBX,0x3ec
00e6b3d0  4881c480050000          ADD RSP,0x580
00e6b3d7  5d                      POP RBP
00e6b3d8  c3                      RET
00e6b3d9  4889b424d8000000        MOV qword ptr [RSP + 0xd8],RSI
00e6b3e1  4c898c24d0000000        MOV qword ptr [RSP + 0xd0],R9
00e6b3e9  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e6b3f1  488b05b86f3f01          MOV RAX,qword ptr [0x022623b0]
00e6b3f8  f20f1005e864c900        MOVSD XMM0,qword ptr [0x01b018e8]
00e6b400  488b1de964c900          MOV RBX,qword ptr [0x01b018f0]
00e6b407  488b0dea64c900          MOV RCX,qword ptr [0x01b018f8]
00e6b40e  488b3deb64c900          MOV RDI,qword ptr [0x01b01900]
00e6b415  488b35ec64c900          MOV RSI,qword ptr [0x01b01908]
00e6b41c  4c8b05ed64c900          MOV R8,qword ptr [0x01b01910]
00e6b423  4c8b0dee64c900          MOV R9,qword ptr [0x01b01918]
00e6b42a  4c8b15ef64c900          MOV R10,qword ptr [0x01b01920]
00e6b431  e80ae5e8ff              CALL 0x00cf9940
00e6b436  488d0523431a00          LEA RAX,[0x100f760]
00e6b43d  488d9c24b8010000        LEA RBX,[RSP + 0x1b8]
00e6b445  e876465aff              CALL 0x0040fac0
00e6b44a  4889c3                  MOV RBX,RAX
00e6b44d  488d050c431a00          LEA RAX,[0x100f760]
00e6b454  e807686bff              CALL 0x00521c60
00e6b459  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e6b461  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6b469  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6b471  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6b479  e8e204ebff              CALL 0x00d1b960
00e6b47e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e6b486  488dbc2408020000        LEA RDI,[RSP + 0x208]
00e6b48e  488d7fe0                LEA RDI,[RDI + -0x20]
00e6b492  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6b49b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6b4a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6b4a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6b4aa  e8dc8e60ff              CALL 0x0047438b
00e6b4af  488b6d00                MOV RBP,qword ptr [RBP]
00e6b4b3  488d1506f00c00          LEA RDX,[0xf3a4c0]
00e6b4ba  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e6b4c2  4c8d1d4766c800          LEA R11,[0x1af1b10]
00e6b4c9  4c899c2410020000        MOV qword ptr [RSP + 0x210],R11
00e6b4d1  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00e6b4d9  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e6b4e1  31c0                    XOR EAX,EAX
00e6b4e3  e818e35eff              CALL 0x00459800
00e6b4e8  e833485aff              CALL 0x0040fd20
00e6b4ed  488d15ccef0c00          LEA RDX,[0xf3a4c0]
00e6b4f4  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e6b4fc  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e6b504  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e6b50c  4c8d1d6d64c800          LEA R11,[0x1af1980]
00e6b513  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e6b51b  4c8b9c24d8000000        MOV R11,qword ptr [RSP + 0xd8]
00e6b523  4d85db                  TEST R11,R11
00e6b526  7406                    JZ 0x00e6b52e
00e6b528  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6b52c  eb03                    JMP 0x00e6b531
00e6b52e  4c89de                  MOV RSI,R11
00e6b531  4889b42438020000        MOV qword ptr [RSP + 0x238],RSI
00e6b539  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6b541  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e6b549  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e6b551  488d0d3864c800          LEA RCX,[0x1af1990]
00e6b558  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e6b560  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e6b568  e833475aff              CALL 0x0040fca0
00e6b56d  488d0dccf00c00          LEA RCX,[0xf3a640]
00e6b574  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e6b57c  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e6b584  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6b589  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6b592  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e6b59a  bb02000000              MOV EBX,0x2
00e6b59f  31c9                    XOR ECX,ECX
00e6b5a1  31ff                    XOR EDI,EDI
00e6b5a3  488db42408020000        LEA RSI,[RSP + 0x208]
00e6b5ab  41b806000000            MOV R8D,0x6
00e6b5b1  4d89c1                  MOV R9,R8
00e6b5b4  e807a3c6ff              CALL 0x00ad58c0
00e6b5b9  b8c8000000              MOV EAX,0xc8
00e6b5be  31db                    XOR EBX,EBX
00e6b5c0  31c9                    XOR ECX,ECX
00e6b5c2  4889df                  MOV RDI,RBX
00e6b5c5  4881c480050000          ADD RSP,0x580
00e6b5cc  5d                      POP RBP
00e6b5cd  c3                      RET
00e6b5ce  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e6b5d6  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e6b5de  488d055b120e00          LEA RAX,[0xf4c840]
00e6b5e5  e8966d5aff              CALL 0x00412380
00e6b5ea  488d0dcfee0c00          LEA RCX,[0xf3a4c0]
00e6b5f1  488908                  MOV qword ptr [RAX],RCX
00e6b5f4  488d0db564c800          LEA RCX,[0x1af1ab0]
00e6b5fb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6b5ff  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6b607  4889c1                  MOV RCX,RAX
00e6b60a  bf01000000              MOV EDI,0x1
00e6b60f  4889fe                  MOV RSI,RDI
00e6b612  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6b61a  e88108ebff              CALL 0x00d1bea0
00e6b61f  b890010000              MOV EAX,0x190
00e6b624  bbe9030000              MOV EBX,0x3e9
00e6b629  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6b631  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e6b639  4881c480050000          ADD RSP,0x580
00e6b640  5d                      POP RBP
00e6b641  c3                      RET
00e6b642  4883c220                ADD RDX,0x20
00e6b646  48ffc0                  INC RAX
00e6b649  4c39c0                  CMP RAX,R8
00e6b64c  7d66                    JGE 0x00e6b6b4
00e6b64e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e6b652  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e6b656  75ea                    JNZ 0x00e6b642
00e6b658  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e6b660  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00e6b668  488b1a                  MOV RBX,qword ptr [RDX]
00e6b66b  488b06                  MOV RAX,qword ptr [RSI]
00e6b66e  e80dc159ff              CALL 0x00407780
00e6b673  84c0                    TEST AL,AL
00e6b675  7522                    JNZ 0x00e6b699
00e6b677  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e6b67f  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e6b687  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e6b68f  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00e6b697  eba9                    JMP 0x00e6b642
00e6b699  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e6b6a1  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e6b6a9  4839d1                  CMP RCX,RDX
00e6b6ac  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e6b6b4  0f8cbff8ffff            JL 0x00e6af79
00e6b6ba  488d055f0c0e00          LEA RAX,[0xf4c320]
00e6b6c1  e8ba6c5aff              CALL 0x00412380
00e6b6c6  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6b6ce  488d0debed0c00          LEA RCX,[0xf3a4c0]
00e6b6d5  488908                  MOV qword ptr [RAX],RCX
00e6b6d8  488d155163c800          LEA RDX,[0x1af1a30]
00e6b6df  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6b6e3  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e6b6eb  488b1a                  MOV RBX,qword ptr [RDX]
00e6b6ee  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6b6f2  4889d8                  MOV RAX,RBX
00e6b6f5  4889d3                  MOV RBX,RDX
00e6b6f8  e823465aff              CALL 0x0040fd20
00e6b6fd  488d0dbced0c00          LEA RCX,[0xf3a4c0]
00e6b704  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6b70c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6b710  833dc9de420100          CMP dword ptr [0x022995e0],0x0
00e6b717  7410                    JZ 0x00e6b729
00e6b719  e8a28560ff              CALL 0x00473cc0
00e6b71e  498903                  MOV qword ptr [R11],RAX
00e6b721  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6b725  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6b729  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6b72d  488b842498050000        MOV RAX,qword ptr [RSP + 0x598]
00e6b735  488b9c24a0050000        MOV RBX,qword ptr [RSP + 0x5a0]
00e6b73d  4889d1                  MOV RCX,RDX
00e6b740  bf02000000              MOV EDI,0x2
00e6b745  4889fe                  MOV RSI,RDI
00e6b748  e85307ebff              CALL 0x00d1bea0
00e6b74d  b890010000              MOV EAX,0x190
00e6b752  bbe9030000              MOV EBX,0x3e9
00e6b757  488d0d67822a00          LEA RCX,[0x11139c5]
00e6b75e  bf20000000              MOV EDI,0x20
00e6b763  4881c480050000          ADD RSP,0x580
00e6b76a  5d                      POP RBP
00e6b76b  c3                      RET
00e6b76c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6b771  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6b776  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6b77b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6b780  e85b6660ff              CALL 0x00471de0
00e6b785  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6b78a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6b78f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e6b794  e9e7efffff              JMP 0x00e6a780
