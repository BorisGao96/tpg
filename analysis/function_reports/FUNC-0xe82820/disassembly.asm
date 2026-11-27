// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateMessage
// function_id: FUNC-0xe82820
// entry: 0xe82820  body_end(excl): 0xe82f1a
// instructions: 352

00e82820  4c8d642490              LEA R12,[RSP + -0x70]
00e82825  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e82829  0f86c4060000            JBE 0x00e82ef3
00e8282f  55                      PUSH RBP
00e82830  4889e5                  MOV RBP,RSP
00e82833  4881ece8000000          SUB RSP,0xe8
00e8283a  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e82842  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e8284a  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e82851  4889c8                  MOV RAX,RCX
00e82854  ffd2                    CALL RDX
00e82856  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e8285b  7508                    JNZ 0x00e82865
00e8285d  31c9                    XOR ECX,ECX
00e8285f  31db                    XOR EBX,EBX
00e82861  31c0                    XOR EAX,EAX
00e82863  eb42                    JMP 0x00e828a7
00e82865  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e8286d  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e82874  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e8287c  ffd2                    CALL RDX
00e8287e  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e82882  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e82886  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e8288e  488d050b321200          LEA RAX,[0xfa5aa0]
00e82895  e8e6d558ff              CALL 0x0040fe80
00e8289a  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e828a2  e879f25fff              CALL 0x00481b20
00e828a7  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e828ac  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e828b1  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e828b6  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e828be  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e828c5  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e828cd  ffd6                    CALL RSI
00e828cf  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e828d7  488d05027f1800          LEA RAX,[0x100a7e0]
00e828de  6690                    NOP
00e828e0  e89bfa58ff              CALL 0x00412380
00e828e5  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e828ea  48894808                MOV qword ptr [RAX + 0x8],RCX
00e828ee  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e828f3  48895010                MOV qword ptr [RAX + 0x10],RDX
00e828f7  833de26c410100          CMP dword ptr [0x022995e0],0x0
00e828fe  6690                    NOP
00e82900  7507                    JNZ 0x00e82909
00e82902  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e82907  eb0d                    JMP 0x00e82916
00e82909  e892135fff              CALL 0x00473ca0
00e8290e  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e82913  498933                  MOV qword ptr [R11],RSI
00e82916  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e8291b  488930                  MOV qword ptr [RAX],RSI
00e8291e  488d1d7b41c700          LEA RBX,[0x1af6aa0]
00e82925  4889c1                  MOV RCX,RAX
00e82928  488d0571361200          LEA RAX,[0xfa5fa0]
00e8292f  e84cd658ff              CALL 0x0040ff80
00e82934  4885c0                  TEST RAX,RAX
00e82937  7442                    JZ 0x00e8297b
00e82939  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e82942  488d0d5741c700          LEA RCX,[0x1af6aa0]
00e82949  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e82951  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e82956  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e8295e  488d057b751800          LEA RAX,[0x1009ee0]
00e82965  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e8296d  e84ed158ff              CALL 0x0040fac0
00e82972  488d0d1f8ac700          LEA RCX,[0x1afb398]
00e82979  eb40                    JMP 0x00e829bb
00e8297b  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e82984  488d0d1541c700          LEA RCX,[0x1af6aa0]
00e8298b  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e82993  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e82998  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e829a0  488d05d9a01700          LEA RAX,[0xffca80]
00e829a7  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e829af  e80cd158ff              CALL 0x0040fac0
00e829b4  488d0d058ac700          LEA RCX,[0x1afb3c0]
00e829bb  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e829c3  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e829c7  833d126c410100          CMP dword ptr [0x022995e0],0x0
00e829ce  7410                    JZ 0x00e829e0
00e829d0  e8eb125fff              CALL 0x00473cc0
00e829d5  498903                  MOV qword ptr [R11],RAX
00e829d8  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e829dc  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e829e0  48894248                MOV qword ptr [RDX + 0x48],RAX
00e829e4  488d0555c21600          LEA RAX,[0xfeec40]
00e829eb  e890f958ff              CALL 0x00412380
00e829f0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e829f8  48c70000000000          MOV qword ptr [RAX],0x0
00e829ff  48c7401000000000        MOV qword ptr [RAX + 0x10],0x0
00e82a07  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e82a0f  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e82a16  488d1d833e0900          LEA RBX,[0xf168a0]
00e82a1d  4889c6                  MOV RSI,RAX
00e82a20  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e82a28  4889f1                  MOV RCX,RSI
00e82a2b  ffd2                    CALL RDX
00e82a2d  4885c0                  TEST RAX,RAX
00e82a30  0f8412010000            JZ 0x00e82b48
00e82a36  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e82a3a  4889d8                  MOV RAX,RBX
00e82a3d  ffd1                    CALL RCX
00e82a3f  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e82a47  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e82a4c  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e82a54  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e82a5b  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e82a63  ffd2                    CALL RDX
00e82a65  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e82a6d  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e82a72  488d05a7980c00          LEA RAX,[0xf4c320]
00e82a79  e802f958ff              CALL 0x00412380
00e82a7e  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e82a86  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e82a8b  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e82a93  e888d258ff              CALL 0x0040fd20
00e82a98  488d0d217a0b00          LEA RCX,[0xf3a4c0]
00e82a9f  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e82aa7  48890a                  MOV qword ptr [RDX],RCX
00e82aaa  833d2f6b410100          CMP dword ptr [0x022995e0],0x0
00e82ab1  7410                    JZ 0x00e82ac3
00e82ab3  e808125fff              CALL 0x00473cc0
00e82ab8  498903                  MOV qword ptr [R11],RAX
00e82abb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e82abf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e82ac3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e82ac7  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e82acf  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e82ad4  e847d258ff              CALL 0x0040fd20
00e82ad9  488d0de0790b00          LEA RCX,[0xf3a4c0]
00e82ae0  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e82ae8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e82aec  833ded6a410100          CMP dword ptr [0x022995e0],0x0
00e82af3  7410                    JZ 0x00e82b05
00e82af5  e8c6115fff              CALL 0x00473cc0
00e82afa  498903                  MOV qword ptr [R11],RAX
00e82afd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e82b01  4d894308                MOV qword ptr [R11 + 0x8],R8
00e82b05  48894218                MOV qword ptr [RDX + 0x18],RAX
00e82b09  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e82b11  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e82b19  4889d1                  MOV RCX,RDX
00e82b1c  bf02000000              MOV EDI,0x2
00e82b21  4889fe                  MOV RSI,RDI
00e82b24  e87793e9ff              CALL 0x00d1bea0
00e82b29  b890010000              MOV EAX,0x190
00e82b2e  bbe9030000              MOV EBX,0x3e9
00e82b33  488d0da26e2900          LEA RCX,[0x11199dc]
00e82b3a  bf24000000              MOV EDI,0x24
00e82b3f  4881c4e8000000          ADD RSP,0xe8
00e82b46  5d                      POP RBP
00e82b47  c3                      RET
00e82b48  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e82b50  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e82b57  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e82b5f  90                      NOP
00e82b60  ffd2                    CALL RDX
00e82b62  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e82b6a  488d056f7c1800          LEA RAX,[0x100a7e0]
00e82b71  e80af858ff              CALL 0x00412380
00e82b76  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e82b7b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e82b7f  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e82b84  48894810                MOV qword ptr [RAX + 0x10],RCX
00e82b88  833d516a410100          CMP dword ptr [0x022995e0],0x0
00e82b8f  7507                    JNZ 0x00e82b98
00e82b91  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e82b96  eb0d                    JMP 0x00e82ba5
00e82b98  e803115fff              CALL 0x00473ca0
00e82b9d  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e82ba2  498913                  MOV qword ptr [R11],RDX
00e82ba5  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e82baa  488910                  MOV qword ptr [RAX],RDX
00e82bad  488d1dec3ec700          LEA RBX,[0x1af6aa0]
00e82bb4  4889c1                  MOV RCX,RAX
00e82bb7  488d05e2331200          LEA RAX,[0xfa5fa0]
00e82bbe  6690                    NOP
00e82bc0  e8bbd358ff              CALL 0x0040ff80
00e82bc5  4885c0                  TEST RAX,RAX
00e82bc8  7439                    JZ 0x00e82c03
00e82bca  488d0dcf3ec700          LEA RCX,[0x1af6aa0]
00e82bd1  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e82bd9  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e82bde  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e82be6  488d05f3721800          LEA RAX,[0x1009ee0]
00e82bed  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e82bf5  e8c6ce58ff              CALL 0x0040fac0
00e82bfa  488d0d9787c700          LEA RCX,[0x1afb398]
00e82c01  eb37                    JMP 0x00e82c3a
00e82c03  488d0d963ec700          LEA RCX,[0x1af6aa0]
00e82c0a  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e82c12  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e82c17  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e82c1f  488d055a9e1700          LEA RAX,[0xffca80]
00e82c26  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e82c2e  e88dce58ff              CALL 0x0040fac0
00e82c33  488d0d8687c700          LEA RCX,[0x1afb3c0]
00e82c3a  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e82c42  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e82c46  833d9369410100          CMP dword ptr [0x022995e0],0x0
00e82c4d  7410                    JZ 0x00e82c5f
00e82c4f  e86c105fff              CALL 0x00473cc0
00e82c54  498903                  MOV qword ptr [R11],RAX
00e82c57  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e82c5b  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e82c5f  48894248                MOV qword ptr [RDX + 0x48],RAX
00e82c63  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e82c6b  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e82c6f  488b31                  MOV RSI,qword ptr [RCX]
00e82c72  4883fa04                CMP RDX,0x4
00e82c76  750a                    JNZ 0x00e82c82
00e82c78  813e75736572            CMP dword ptr [RSI],0x72657375
00e82c7e  6690                    NOP
00e82c80  742e                    JZ 0x00e82cb0
00e82c82  4883fa09                CMP RDX,0x9
00e82c86  7515                    JNZ 0x00e82c9d
00e82c88  48bf617373697374616e    MOV RDI,0x6e61747369737361
00e82c92  48393e                  CMP qword ptr [RSI],RDI
00e82c95  7506                    JNZ 0x00e82c9d
00e82c97  807e0874                CMP byte ptr [RSI + 0x8],0x74
00e82c9b  7413                    JZ 0x00e82cb0
00e82c9d  b801000000              MOV EAX,0x1
00e82ca2  bb26000000              MOV EBX,0x26
00e82ca7  488d3d969c2900          LEA RDI,[0x111c944]
00e82cae  eb06                    JMP 0x00e82cb6
00e82cb0  31c0                    XOR EAX,EAX
00e82cb2  31db                    XOR EBX,EBX
00e82cb4  31ff                    XOR EDI,EDI
00e82cb6  4c8b4110                MOV R8,qword ptr [RCX + 0x10]
00e82cba  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00e82cbe  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e82cc6  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e82cce  4c898424d8000000        MOV qword ptr [RSP + 0xd8],R8
00e82cd6  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e82cde  6690                    NOP
00e82ce0  84c0                    TEST AL,AL
00e82ce2  0f84ab000000            JZ 0x00e82d93
00e82ce8  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00e82ced  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e82cf2  488d0527960c00          LEA RAX,[0xf4c320]
00e82cf9  e882f658ff              CALL 0x00412380
00e82cfe  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e82d03  488d0db6770b00          LEA RCX,[0xf3a4c0]
00e82d0a  488908                  MOV qword ptr [RAX],RCX
00e82d0d  488d152cedc600          LEA RDX,[0x1af1a40]
00e82d14  48895008                MOV qword ptr [RAX + 0x8],RDX
00e82d18  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e82d1d  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e82d22  e8f9cf58ff              CALL 0x0040fd20
00e82d27  488d0d92770b00          LEA RCX,[0xf3a4c0]
00e82d2e  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e82d33  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e82d37  833da268410100          CMP dword ptr [0x022995e0],0x0
00e82d3e  6690                    NOP
00e82d40  7410                    JZ 0x00e82d52
00e82d42  e8790f5fff              CALL 0x00473cc0
00e82d47  498903                  MOV qword ptr [R11],RAX
00e82d4a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e82d4e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e82d52  48894218                MOV qword ptr [RDX + 0x18],RAX
00e82d56  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e82d5e  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e82d66  4889d1                  MOV RCX,RDX
00e82d69  bf02000000              MOV EDI,0x2
00e82d6e  4889fe                  MOV RSI,RDI
00e82d71  e82a91e9ff              CALL 0x00d1bea0
00e82d76  b890010000              MOV EAX,0x190
00e82d7b  bbe9030000              MOV EBX,0x3e9
00e82d80  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e82d85  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e82d8a  4881c4e8000000          ADD RSP,0xe8
00e82d91  5d                      POP RBP
00e82d92  c3                      RET
00e82d93  488d05a6be1600          LEA RAX,[0xfeec40]
00e82d9a  488d9c24c8000000        LEA RBX,[RSP + 0xc8]
00e82da2  e819cd58ff              CALL 0x0040fac0
00e82da7  4889c3                  MOV RBX,RAX
00e82daa  488d058fbe1600          LEA RAX,[0xfeec40]
00e82db1  e8aaee69ff              CALL 0x00521c60
00e82db6  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e82dbb  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e82dc0  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e82dc5  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e82dcd  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e82dd4  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e82ddc  ffd2                    CALL RDX
00e82dde  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e82de6  488d05f3791800          LEA RAX,[0x100a7e0]
00e82ded  e88ef558ff              CALL 0x00412380
00e82df2  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e82df7  48894808                MOV qword ptr [RAX + 0x8],RCX
00e82dfb  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e82e00  48894810                MOV qword ptr [RAX + 0x10],RCX
00e82e04  833dd567410100          CMP dword ptr [0x022995e0],0x0
00e82e0b  7507                    JNZ 0x00e82e14
00e82e0d  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e82e12  eb0d                    JMP 0x00e82e21
00e82e14  e8870e5fff              CALL 0x00473ca0
00e82e19  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e82e1e  498913                  MOV qword ptr [R11],RDX
00e82e21  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e82e26  488910                  MOV qword ptr [RAX],RDX
00e82e29  488d1d703cc700          LEA RBX,[0x1af6aa0]
00e82e30  4889c1                  MOV RCX,RAX
00e82e33  488d0566311200          LEA RAX,[0xfa5fa0]
00e82e3a  e841d158ff              CALL 0x0040ff80
00e82e3f  90                      NOP
00e82e40  4885c0                  TEST RAX,RAX
00e82e43  7439                    JZ 0x00e82e7e
00e82e45  488d0d543cc700          LEA RCX,[0x1af6aa0]
00e82e4c  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e82e54  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e82e59  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e82e61  488d0578701800          LEA RAX,[0x1009ee0]
00e82e68  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e82e70  e84bcc58ff              CALL 0x0040fac0
00e82e75  488d0d1c85c700          LEA RCX,[0x1afb398]
00e82e7c  eb37                    JMP 0x00e82eb5
00e82e7e  488d0d1b3cc700          LEA RCX,[0x1af6aa0]
00e82e85  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e82e8d  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e82e92  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e82e9a  488d05df9b1700          LEA RAX,[0xffca80]
00e82ea1  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e82ea9  e812cc58ff              CALL 0x0040fac0
00e82eae  488d0d0b85c700          LEA RCX,[0x1afb3c0]
00e82eb5  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e82ebd  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e82ec1  833d1867410100          CMP dword ptr [0x022995e0],0x0
00e82ec8  7410                    JZ 0x00e82eda
00e82eca  e8f10d5fff              CALL 0x00473cc0
00e82ecf  498903                  MOV qword ptr [R11],RAX
00e82ed2  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e82ed6  49897308                MOV qword ptr [R11 + 0x8],RSI
00e82eda  48894248                MOV qword ptr [RDX + 0x48],RAX
00e82ede  b8c8000000              MOV EAX,0xc8
00e82ee3  31db                    XOR EBX,EBX
00e82ee5  31c9                    XOR ECX,ECX
00e82ee7  4889df                  MOV RDI,RBX
00e82eea  4881c4e8000000          ADD RSP,0xe8
00e82ef1  5d                      POP RBP
00e82ef2  c3                      RET
00e82ef3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e82ef8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e82efd  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e82f02  e8d9ee5eff              CALL 0x00471de0
00e82f07  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e82f0c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e82f11  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e82f16  e905f9ffff              JMP 0x00e82820
