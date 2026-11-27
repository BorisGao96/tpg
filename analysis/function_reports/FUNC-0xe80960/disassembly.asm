// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForModifyAssistant
// function_id: FUNC-0xe80960
// entry: 0xe80960  body_end(excl): 0xe81464
// instructions: 514

00e80960  4c8da42480fdffff        LEA R12,[RSP + -0x280]
00e80968  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8096c  0f86c90a0000            JBE 0x00e8143b
00e80972  55                      PUSH RBP
00e80973  4889e5                  MOV RBP,RSP
00e80976  4881ecf8020000          SUB RSP,0x2f8
00e8097d  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e80985  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e8098d  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e80995  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e8099c  4889c8                  MOV RAX,RCX
00e8099f  90                      NOP
00e809a0  ffd2                    CALL RDX
00e809a2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e809a7  7508                    JNZ 0x00e809b1
00e809a9  31c9                    XOR ECX,ECX
00e809ab  31db                    XOR EBX,EBX
00e809ad  31c0                    XOR EAX,EAX
00e809af  eb42                    JMP 0x00e809f3
00e809b1  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e809b9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e809c0  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e809c8  ffd2                    CALL RDX
00e809ca  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e809ce  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e809d2  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00e809da  488d05bf501200          LEA RAX,[0xfa5aa0]
00e809e1  e89af458ff              CALL 0x0040fe80
00e809e6  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e809ee  e82d1160ff              CALL 0x00481b20
00e809f3  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e809fb  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e80a03  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e80a0b  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e80a13  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e80a1a  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e80a22  ffd6                    CALL RSI
00e80a24  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e80a2c  488d05ad9d1800          LEA RAX,[0x100a7e0]
00e80a33  e8481959ff              CALL 0x00412380
00e80a38  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e80a40  48894808                MOV qword ptr [RAX + 0x8],RCX
00e80a44  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e80a4c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e80a50  833d898b410100          CMP dword ptr [0x022995e0],0x0
00e80a57  750a                    JNZ 0x00e80a63
00e80a59  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e80a61  eb10                    JMP 0x00e80a73
00e80a63  e838325fff              CALL 0x00473ca0
00e80a68  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e80a70  498933                  MOV qword ptr [R11],RSI
00e80a73  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e80a7b  488930                  MOV qword ptr [RAX],RSI
00e80a7e  488d1d1b60c700          LEA RBX,[0x1af6aa0]
00e80a85  4889c1                  MOV RCX,RAX
00e80a88  488d0511551200          LEA RAX,[0xfa5fa0]
00e80a8f  e8ecf458ff              CALL 0x0040ff80
00e80a94  4885c0                  TEST RAX,RAX
00e80a97  7445                    JZ 0x00e80ade
00e80a99  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e80aa2  488d0df75fc700          LEA RCX,[0x1af6aa0]
00e80aa9  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e80ab1  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e80ab9  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e80ac1  488d0518941800          LEA RAX,[0x1009ee0]
00e80ac8  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e80ad0  e8ebef58ff              CALL 0x0040fac0
00e80ad5  488d0dbca8c700          LEA RCX,[0x1afb398]
00e80adc  eb43                    JMP 0x00e80b21
00e80ade  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e80ae7  488d0db25fc700          LEA RCX,[0x1af6aa0]
00e80aee  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e80af6  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e80afe  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e80b06  488d0573bf1700          LEA RAX,[0xffca80]
00e80b0d  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e80b15  e8a6ef58ff              CALL 0x0040fac0
00e80b1a  488d0d9fa8c700          LEA RCX,[0x1afb3c0]
00e80b21  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e80b29  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e80b2d  833dac8a410100          CMP dword ptr [0x022995e0],0x0
00e80b34  7410                    JZ 0x00e80b46
00e80b36  e885315fff              CALL 0x00473cc0
00e80b3b  498903                  MOV qword ptr [R11],RAX
00e80b3e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e80b42  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e80b46  48894248                MOV qword ptr [RDX + 0x48],RAX
00e80b4a  488d05cf7b1e00          LEA RAX,[0x1068720]
00e80b51  e82a1859ff              CALL 0x00412380
00e80b56  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e80b5e  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e80b66  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e80b6d  488d1dec5e0900          LEA RBX,[0xf16a60]
00e80b74  4889c6                  MOV RSI,RAX
00e80b77  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e80b7f  4889f1                  MOV RCX,RSI
00e80b82  ffd2                    CALL RDX
00e80b84  4885c0                  TEST RAX,RAX
00e80b87  0f841e010000            JZ 0x00e80cab
00e80b8d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e80b91  4889d8                  MOV RAX,RBX
00e80b94  ffd1                    CALL RCX
00e80b96  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e80b9e  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e80ba6  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e80bae  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e80bb5  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e80bbd  ffd2                    CALL RDX
00e80bbf  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e80bc7  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e80bcf  488d054ab70c00          LEA RAX,[0xf4c320]
00e80bd6  e8a51759ff              CALL 0x00412380
00e80bdb  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e80be3  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e80beb  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e80bf3  e828f158ff              CALL 0x0040fd20
00e80bf8  488d0dc1980b00          LEA RCX,[0xf3a4c0]
00e80bff  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e80c07  48890a                  MOV qword ptr [RDX],RCX
00e80c0a  833dcf89410100          CMP dword ptr [0x022995e0],0x0
00e80c11  7410                    JZ 0x00e80c23
00e80c13  e8a8305fff              CALL 0x00473cc0
00e80c18  498903                  MOV qword ptr [R11],RAX
00e80c1b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e80c1f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e80c23  48894208                MOV qword ptr [RDX + 0x8],RAX
00e80c27  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e80c2f  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e80c37  e8e4f058ff              CALL 0x0040fd20
00e80c3c  488d0d7d980b00          LEA RCX,[0xf3a4c0]
00e80c43  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e80c4b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e80c4f  833d8a89410100          CMP dword ptr [0x022995e0],0x0
00e80c56  7410                    JZ 0x00e80c68
00e80c58  e863305fff              CALL 0x00473cc0
00e80c5d  498903                  MOV qword ptr [R11],RAX
00e80c60  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e80c64  4d894308                MOV qword ptr [R11 + 0x8],R8
00e80c68  48894218                MOV qword ptr [RDX + 0x18],RAX
00e80c6c  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e80c74  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e80c7c  4889d1                  MOV RCX,RDX
00e80c7f  bf02000000              MOV EDI,0x2
00e80c84  4889fe                  MOV RSI,RDI
00e80c87  e814b2e9ff              CALL 0x00d1bea0
00e80c8c  b890010000              MOV EAX,0x190
00e80c91  bbe9030000              MOV EBX,0x3e9
00e80c96  488d0d3f8d2900          LEA RCX,[0x11199dc]
00e80c9d  bf24000000              MOV EDI,0x24
00e80ca2  4881c4f8020000          ADD RSP,0x2f8
00e80ca9  5d                      POP RBP
00e80caa  c3                      RET
00e80cab  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e80cb3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e80cba  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e80cc2  ffd2                    CALL RDX
00e80cc4  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e80ccc  488d050d9b1800          LEA RAX,[0x100a7e0]
00e80cd3  e8a81659ff              CALL 0x00412380
00e80cd8  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e80ce0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e80ce4  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e80cec  48894810                MOV qword ptr [RAX + 0x10],RCX
00e80cf0  833de988410100          CMP dword ptr [0x022995e0],0x0
00e80cf7  750a                    JNZ 0x00e80d03
00e80cf9  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e80d01  eb10                    JMP 0x00e80d13
00e80d03  e8982f5fff              CALL 0x00473ca0
00e80d08  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e80d10  498913                  MOV qword ptr [R11],RDX
00e80d13  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e80d1b  488910                  MOV qword ptr [RAX],RDX
00e80d1e  488d1d7b5dc700          LEA RBX,[0x1af6aa0]
00e80d25  4889c1                  MOV RCX,RAX
00e80d28  488d0571521200          LEA RAX,[0xfa5fa0]
00e80d2f  e84cf258ff              CALL 0x0040ff80
00e80d34  4885c0                  TEST RAX,RAX
00e80d37  743c                    JZ 0x00e80d75
00e80d39  488d0d605dc700          LEA RCX,[0x1af6aa0]
00e80d40  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e80d48  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e80d50  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e80d58  488d0581911800          LEA RAX,[0x1009ee0]
00e80d5f  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e80d67  e854ed58ff              CALL 0x0040fac0
00e80d6c  488d0d25a6c700          LEA RCX,[0x1afb398]
00e80d73  eb3a                    JMP 0x00e80daf
00e80d75  488d0d245dc700          LEA RCX,[0x1af6aa0]
00e80d7c  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e80d84  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e80d8c  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e80d94  488d05e5bc1700          LEA RAX,[0xffca80]
00e80d9b  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e80da3  e818ed58ff              CALL 0x0040fac0
00e80da8  488d0d11a6c700          LEA RCX,[0x1afb3c0]
00e80daf  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e80db7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e80dbb  833d1e88410100          CMP dword ptr [0x022995e0],0x0
00e80dc2  7410                    JZ 0x00e80dd4
00e80dc4  e8f72e5fff              CALL 0x00473cc0
00e80dc9  498903                  MOV qword ptr [R11],RAX
00e80dcc  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e80dd0  49897308                MOV qword ptr [R11 + 0x8],RSI
00e80dd4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e80dd8  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e80de0  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e80de5  0f8449020000            JZ 0x00e81034
00e80deb  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e80df3  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e80dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e80e00  e81b9de9ff              CALL 0x00d1ab20
00e80e05  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e80e0e  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e80e16  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e80e1f  90                      NOP
00e80e20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e80e25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e80e2a  e853355fff              CALL 0x00474382
00e80e2f  488b6d00                MOV RBP,qword ptr [RBP]
00e80e33  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e80e3b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e80e3f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e80e43  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e80e47  4889c7                  MOV RDI,RAX
00e80e4a  4889f0                  MOV RAX,RSI
00e80e4d  4889de                  MOV RSI,RBX
00e80e50  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e80e58  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e80e60  ffd2                    CALL RDX
00e80e62  488b1424                MOV RDX,qword ptr [RSP]
00e80e66  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e80e6e  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e80e76  488d742408              LEA RSI,[RSP + 0x8]
00e80e7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e80e80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e80e85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e80e8a  e841385fff              CALL 0x004746d0
00e80e8f  488b6d00                MOV RBP,qword ptr [RBP]
00e80e93  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e80e9b  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e80ea3  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00e80eab  488db42478020000        LEA RSI,[RSP + 0x278]
00e80eb3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e80ebc  0f1f4000                NOP dword ptr [RAX]
00e80ec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e80ec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e80eca  e801385fff              CALL 0x004746d0
00e80ecf  488b6d00                MOV RBP,qword ptr [RBP]
00e80ed3  4885c0                  TEST RAX,RAX
00e80ed6  7524                    JNZ 0x00e80efc
00e80ed8  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e80ee0  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e80ee8  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00e80ef0  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e80ef8  31c0                    XOR EAX,EAX
00e80efa  eb44                    JMP 0x00e80f40
00e80efc  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e80f04  488b1d8d143e01          MOV RBX,qword ptr [0x02262398]
00e80f0b  488d05aee31000          LEA RAX,[0xf8f2c0]
00e80f12  e8295659ff              CALL 0x00416540
00e80f17  488b08                  MOV RCX,qword ptr [RAX]
00e80f1a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e80f1e  b8f4010000              MOV EAX,0x1f4
00e80f23  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e80f2b  4881c4f8020000          ADD RSP,0x2f8
00e80f32  5d                      POP RBP
00e80f33  c3                      RET
00e80f34  4883c220                ADD RDX,0x20
00e80f38  48ffc0                  INC RAX
00e80f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e80f40  4839f0                  CMP RAX,RSI
00e80f43  0f8de2000000            JGE 0x00e8102b
00e80f49  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e80f51  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e80f59  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e80f5d  4c898424d8000000        MOV qword ptr [RSP + 0xd8],R8
00e80f65  488b4f08                MOV RCX,qword ptr [RDI + 0x8]
00e80f69  488b1a                  MOV RBX,qword ptr [RDX]
00e80f6c  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e80f74  4c39c1                  CMP RCX,R8
00e80f77  7404                    JZ 0x00e80f7d
00e80f79  31c9                    XOR ECX,ECX
00e80f7b  eb3a                    JMP 0x00e80fb7
00e80f7d  488b07                  MOV RAX,qword ptr [RDI]
00e80f80  e8fb6758ff              CALL 0x00407780
00e80f85  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e80f8d  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e80f95  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e80f9d  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e80fa5  4c8b8424d8000000        MOV R8,qword ptr [RSP + 0xd8]
00e80fad  89c1                    MOV ECX,EAX
00e80faf  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e80fb7  84c9                    TEST CL,CL
00e80fb9  7407                    JZ 0x00e80fc2
00e80fbb  b901000000              MOV ECX,0x1
00e80fc0  eb5e                    JMP 0x00e81020
00e80fc2  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e80fca  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e80fd2  e88969e9ff              CALL 0x00d17960
00e80fd7  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e80fdf  90                      NOP
00e80fe0  4839cb                  CMP RBX,RCX
00e80fe3  7404                    JZ 0x00e80fe9
00e80fe5  31c0                    XOR EAX,EAX
00e80fe7  eb10                    JMP 0x00e80ff9
00e80fe9  4889d9                  MOV RCX,RBX
00e80fec  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e80ff4  e8876758ff              CALL 0x00407780
00e80ff9  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e81001  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e81009  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e81011  89c1                    MOV ECX,EAX
00e81013  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e8101b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e81020  84c9                    TEST CL,CL
00e81022  0f840cffffff            JZ 0x00e80f34
00e81028  4839f0                  CMP RAX,RSI
00e8102b  0f8d58030000            JGE 0x00e81389
00e81031  4889fa                  MOV RDX,RDI
00e81034  488b32                  MOV RSI,qword ptr [RDX]
00e81037  48893424                MOV qword ptr [RSP],RSI
00e8103b  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00e8103f  0f11442408              MOVUPS xmmword ptr [RSP + 0x8],XMM0
00e81044  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00e81048  0f11442418              MOVUPS xmmword ptr [RSP + 0x18],XMM0
00e8104d  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00e81051  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e81056  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e8105e  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e81066  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e8106e  e80d040000              CALL 0x00e81480
00e81073  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e81078  4c8b642440              MOV R12,qword ptr [RSP + 0x40]
00e8107d  48837c244800            CMP qword ptr [RSP + 0x48],0x0
00e81083  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e8108b  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e81093  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e8109b  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00e810a3  4889b424d0010000        MOV qword ptr [RSP + 0x1d0],RSI
00e810ab  4c898424d8010000        MOV qword ptr [RSP + 0x1d8],R8
00e810b3  4c898c24e0010000        MOV qword ptr [RSP + 0x1e0],R9
00e810bb  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e810c3  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00e810cb  0f108424b8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1b8]
00e810d3  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00e810db  0f108424c8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1c8]
00e810e3  0f11842490010000        MOVUPS xmmword ptr [RSP + 0x190],XMM0
00e810eb  0f108424d8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1d8]
00e810f3  0f118424a0010000        MOVUPS xmmword ptr [RSP + 0x1a0],XMM0
00e810fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e81100  0f8548020000            JNZ 0x00e8134e
00e81106  4584d2                  TEST R10B,R10B
00e81109  0f84c1000000            JZ 0x00e811d0
00e8110f  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e81117  4c89a424b0000000        MOV qword ptr [RSP + 0xb0],R12
00e8111f  488d05fab10c00          LEA RAX,[0xf4c320]
00e81126  e8551259ff              CALL 0x00412380
00e8112b  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e81133  488d0d86930b00          LEA RCX,[0xf3a4c0]
00e8113a  488908                  MOV qword ptr [RAX],RCX
00e8113d  488d15fc08c700          LEA RDX,[0x1af1a40]
00e81144  48895008                MOV qword ptr [RAX + 0x8],RDX
00e81148  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e81150  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e81158  e8c3eb58ff              CALL 0x0040fd20
00e8115d  488d0d5c930b00          LEA RCX,[0xf3a4c0]
00e81164  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e8116c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e81170  833d6984410100          CMP dword ptr [0x022995e0],0x0
00e81177  7410                    JZ 0x00e81189
00e81179  e8422b5fff              CALL 0x00473cc0
00e8117e  498903                  MOV qword ptr [R11],RAX
00e81181  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e81185  4d894308                MOV qword ptr [R11 + 0x8],R8
00e81189  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8118d  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e81195  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e8119d  4889d1                  MOV RCX,RDX
00e811a0  bf02000000              MOV EDI,0x2
00e811a5  4889fe                  MOV RSI,RDI
00e811a8  e8f3ace9ff              CALL 0x00d1bea0
00e811ad  b890010000              MOV EAX,0x190
00e811b2  bbe9030000              MOV EBX,0x3e9
00e811b7  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e811bf  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e811c7  4881c4f8020000          ADD RSP,0x2f8
00e811ce  5d                      POP RBP
00e811cf  c3                      RET
00e811d0  488d0549751e00          LEA RAX,[0x1068720]
00e811d7  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e811df  90                      NOP
00e811e0  e8dbe858ff              CALL 0x0040fac0
00e811e5  4889c3                  MOV RBX,RAX
00e811e8  488d0531751e00          LEA RAX,[0x1068720]
00e811ef  e86c0a6aff              CALL 0x00521c60
00e811f4  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e811fc  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e81204  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e8120c  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e81214  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e8121b  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e81223  ffd2                    CALL RDX
00e81225  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e8122d  488d05ac951800          LEA RAX,[0x100a7e0]
00e81234  e8471159ff              CALL 0x00412380
00e81239  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e81241  48894808                MOV qword ptr [RAX + 0x8],RCX
00e81245  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e8124d  48894810                MOV qword ptr [RAX + 0x10],RCX
00e81251  833d8883410100          CMP dword ptr [0x022995e0],0x0
00e81258  750a                    JNZ 0x00e81264
00e8125a  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e81262  eb10                    JMP 0x00e81274
00e81264  e8372a5fff              CALL 0x00473ca0
00e81269  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e81271  498913                  MOV qword ptr [R11],RDX
00e81274  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e8127c  488910                  MOV qword ptr [RAX],RDX
00e8127f  488d1d1a58c700          LEA RBX,[0x1af6aa0]
00e81286  4889c1                  MOV RCX,RAX
00e81289  488d05104d1200          LEA RAX,[0xfa5fa0]
00e81290  e8ebec58ff              CALL 0x0040ff80
00e81295  4885c0                  TEST RAX,RAX
00e81298  743c                    JZ 0x00e812d6
00e8129a  488d0dff57c700          LEA RCX,[0x1af6aa0]
00e812a1  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e812a9  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e812b1  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e812b9  488d05208c1800          LEA RAX,[0x1009ee0]
00e812c0  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e812c8  e8f3e758ff              CALL 0x0040fac0
00e812cd  488d0dc4a0c700          LEA RCX,[0x1afb398]
00e812d4  eb3a                    JMP 0x00e81310
00e812d6  488d0dc357c700          LEA RCX,[0x1af6aa0]
00e812dd  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e812e5  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e812ed  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e812f5  488d0584b71700          LEA RAX,[0xffca80]
00e812fc  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e81304  e8b7e758ff              CALL 0x0040fac0
00e81309  488d0db0a0c700          LEA RCX,[0x1afb3c0]
00e81310  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e81318  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e8131c  833dbd82410100          CMP dword ptr [0x022995e0],0x0
00e81323  7410                    JZ 0x00e81335
00e81325  e896295fff              CALL 0x00473cc0
00e8132a  498903                  MOV qword ptr [R11],RAX
00e8132d  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e81331  49897308                MOV qword ptr [R11 + 0x8],RSI
00e81335  48894248                MOV qword ptr [RDX + 0x48],RAX
00e81339  b8c8000000              MOV EAX,0xc8
00e8133e  31db                    XOR EBX,EBX
00e81340  31c9                    XOR ECX,ECX
00e81342  4889df                  MOV RDI,RBX
00e81345  4881c4f8020000          ADD RSP,0x2f8
00e8134c  5d                      POP RBP
00e8134d  c3                      RET
00e8134e  4c899c24b8000000        MOV qword ptr [RSP + 0xb8],R11
00e81356  488b1d3b103e01          MOV RBX,qword ptr [0x02262398]
00e8135d  488d055cdf1000          LEA RAX,[0xf8f2c0]
00e81364  4c89d9                  MOV RCX,R11
00e81367  e8d45159ff              CALL 0x00416540
00e8136c  488b08                  MOV RCX,qword ptr [RAX]
00e8136f  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e81373  b8f4010000              MOV EAX,0x1f4
00e81378  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e81380  4881c4f8020000          ADD RSP,0x2f8
00e81387  5d                      POP RBP
00e81388  c3                      RET
00e81389  488d0590af0c00          LEA RAX,[0xf4c320]
00e81390  e8eb0f59ff              CALL 0x00412380
00e81395  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e8139d  488d0d1c910b00          LEA RCX,[0xf3a4c0]
00e813a4  488908                  MOV qword ptr [RAX],RCX
00e813a7  488d158206c700          LEA RDX,[0x1af1a30]
00e813ae  48895008                MOV qword ptr [RAX + 0x8],RDX
00e813b2  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e813ba  488b1a                  MOV RBX,qword ptr [RDX]
00e813bd  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e813c1  4889d8                  MOV RAX,RBX
00e813c4  4889d3                  MOV RBX,RDX
00e813c7  e854e958ff              CALL 0x0040fd20
00e813cc  488d0ded900b00          LEA RCX,[0xf3a4c0]
00e813d3  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e813db  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e813df  833dfa81410100          CMP dword ptr [0x022995e0],0x0
00e813e6  7410                    JZ 0x00e813f8
00e813e8  e8d3285fff              CALL 0x00473cc0
00e813ed  498903                  MOV qword ptr [R11],RAX
00e813f0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e813f4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e813f8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e813fc  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e81404  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e8140c  4889d1                  MOV RCX,RDX
00e8140f  bf02000000              MOV EDI,0x2
00e81414  4889fe                  MOV RSI,RDI
00e81417  e884aae9ff              CALL 0x00d1bea0
00e8141c  b890010000              MOV EAX,0x190
00e81421  bbe9030000              MOV EBX,0x3e9
00e81426  488d0d98252900          LEA RCX,[0x11139c5]
00e8142d  bf20000000              MOV EDI,0x20
00e81432  4881c4f8020000          ADD RSP,0x2f8
00e81439  5d                      POP RBP
00e8143a  c3                      RET
00e8143b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e81440  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e81445  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8144a  e891095fff              CALL 0x00471de0
00e8144f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e81454  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e81459  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e8145e  6690                    NOP
00e81460  e9fbf4ffff              JMP 0x00e80960
