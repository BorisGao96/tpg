// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForOpenaiImagesGenerations
// function_id: FUNC-0xe628c0
// entry: 0xe628c0  body_end(excl): 0xe633fd
// instructions: 536

00e628c0  4c8da42440fdffff        LEA R12,[RSP + -0x2c0]
00e628c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e628cc  0f86040b0000            JBE 0x00e633d6
00e628d2  55                      PUSH RBP
00e628d3  4889e5                  MOV RBP,RSP
00e628d6  4881ec38030000          SUB RSP,0x338
00e628dd  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e628e5  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e628ed  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e628f5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e628fc  4889c8                  MOV RAX,RCX
00e628ff  90                      NOP
00e62900  ffd2                    CALL RDX
00e62902  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e62907  7508                    JNZ 0x00e62911
00e62909  31c9                    XOR ECX,ECX
00e6290b  31db                    XOR EBX,EBX
00e6290d  31c0                    XOR EAX,EAX
00e6290f  eb42                    JMP 0x00e62953
00e62911  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e62919  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e62920  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e62928  ffd2                    CALL RDX
00e6292a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6292e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e62932  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e6293a  488d055f311400          LEA RAX,[0xfa5aa0]
00e62941  e83ad55aff              CALL 0x0040fe80
00e62946  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e6294e  e8cdf161ff              CALL 0x00481b20
00e62953  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e6295b  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e62963  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e6296b  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e62973  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6297a  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e62982  ffd6                    CALL RSI
00e62984  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6298c  488d054d7e1a00          LEA RAX,[0x100a7e0]
00e62993  e8e8f95aff              CALL 0x00412380
00e62998  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e629a0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e629a4  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e629ac  48895010                MOV qword ptr [RAX + 0x10],RDX
00e629b0  833d296c430100          CMP dword ptr [0x022995e0],0x0
00e629b7  750a                    JNZ 0x00e629c3
00e629b9  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e629c1  eb10                    JMP 0x00e629d3
00e629c3  e8d81261ff              CALL 0x00473ca0
00e629c8  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e629d0  498933                  MOV qword ptr [R11],RSI
00e629d3  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e629db  488930                  MOV qword ptr [RAX],RSI
00e629de  488d1dbb40c900          LEA RBX,[0x1af6aa0]
00e629e5  4889c1                  MOV RCX,RAX
00e629e8  488d05b1351400          LEA RAX,[0xfa5fa0]
00e629ef  e88cd55aff              CALL 0x0040ff80
00e629f4  4885c0                  TEST RAX,RAX
00e629f7  7445                    JZ 0x00e62a3e
00e629f9  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e62a02  488d0d9740c900          LEA RCX,[0x1af6aa0]
00e62a09  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e62a11  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e62a19  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e62a21  488d05b8741a00          LEA RAX,[0x1009ee0]
00e62a28  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e62a30  e88bd05aff              CALL 0x0040fac0
00e62a35  488d0d5c89c900          LEA RCX,[0x1afb398]
00e62a3c  eb43                    JMP 0x00e62a81
00e62a3e  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e62a47  488d0d5240c900          LEA RCX,[0x1af6aa0]
00e62a4e  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e62a56  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e62a5e  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00e62a66  488d0513a01900          LEA RAX,[0xffca80]
00e62a6d  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e62a75  e846d05aff              CALL 0x0040fac0
00e62a7a  488d0d3f89c900          LEA RCX,[0x1afb3c0]
00e62a81  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e62a89  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e62a8d  833d4c6b430100          CMP dword ptr [0x022995e0],0x0
00e62a94  7410                    JZ 0x00e62aa6
00e62a96  e8251261ff              CALL 0x00473cc0
00e62a9b  498903                  MOV qword ptr [R11],RAX
00e62a9e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e62aa2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e62aa6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e62aaa  488d054fc32100          LEA RAX,[0x107ee00]
00e62ab1  e8caf85aff              CALL 0x00412380
00e62ab6  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e62abe  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e62ac6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e62acd  488d1dcc340b00          LEA RBX,[0xf15fa0]
00e62ad4  4889c6                  MOV RSI,RAX
00e62ad7  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e62adf  4889f1                  MOV RCX,RSI
00e62ae2  ffd2                    CALL RDX
00e62ae4  4885c0                  TEST RAX,RAX
00e62ae7  0f841e010000            JZ 0x00e62c0b
00e62aed  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e62af1  4889d8                  MOV RAX,RBX
00e62af4  ffd1                    CALL RCX
00e62af6  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e62afe  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e62b06  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e62b0e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e62b15  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e62b1d  ffd2                    CALL RDX
00e62b1f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e62b27  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e62b2f  488d05ea970e00          LEA RAX,[0xf4c320]
00e62b36  e845f85aff              CALL 0x00412380
00e62b3b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e62b43  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e62b4b  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e62b53  e8c8d15aff              CALL 0x0040fd20
00e62b58  488d0d61790d00          LEA RCX,[0xf3a4c0]
00e62b5f  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e62b67  48890a                  MOV qword ptr [RDX],RCX
00e62b6a  833d6f6a430100          CMP dword ptr [0x022995e0],0x0
00e62b71  7410                    JZ 0x00e62b83
00e62b73  e8481161ff              CALL 0x00473cc0
00e62b78  498903                  MOV qword ptr [R11],RAX
00e62b7b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e62b7f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e62b83  48894208                MOV qword ptr [RDX + 0x8],RAX
00e62b87  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e62b8f  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e62b97  e884d15aff              CALL 0x0040fd20
00e62b9c  488d0d1d790d00          LEA RCX,[0xf3a4c0]
00e62ba3  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e62bab  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e62baf  833d2a6a430100          CMP dword ptr [0x022995e0],0x0
00e62bb6  7410                    JZ 0x00e62bc8
00e62bb8  e8031161ff              CALL 0x00473cc0
00e62bbd  498903                  MOV qword ptr [R11],RAX
00e62bc0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e62bc4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e62bc8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e62bcc  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e62bd4  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e62bdc  4889d1                  MOV RCX,RDX
00e62bdf  bf02000000              MOV EDI,0x2
00e62be4  4889fe                  MOV RSI,RDI
00e62be7  e8b492ebff              CALL 0x00d1bea0
00e62bec  b890010000              MOV EAX,0x190
00e62bf1  bbe9030000              MOV EBX,0x3e9
00e62bf6  488d0ddf6d2b00          LEA RCX,[0x11199dc]
00e62bfd  bf24000000              MOV EDI,0x24
00e62c02  4881c438030000          ADD RSP,0x338
00e62c09  5d                      POP RBP
00e62c0a  c3                      RET
00e62c0b  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e62c13  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e62c1a  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e62c22  ffd2                    CALL RDX
00e62c24  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e62c2c  488d05ad7b1a00          LEA RAX,[0x100a7e0]
00e62c33  e848f75aff              CALL 0x00412380
00e62c38  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e62c40  48894808                MOV qword ptr [RAX + 0x8],RCX
00e62c44  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e62c4c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e62c50  833d8969430100          CMP dword ptr [0x022995e0],0x0
00e62c57  750a                    JNZ 0x00e62c63
00e62c59  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e62c61  eb10                    JMP 0x00e62c73
00e62c63  e8381061ff              CALL 0x00473ca0
00e62c68  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e62c70  498913                  MOV qword ptr [R11],RDX
00e62c73  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e62c7b  488910                  MOV qword ptr [RAX],RDX
00e62c7e  488d1d1b3ec900          LEA RBX,[0x1af6aa0]
00e62c85  4889c1                  MOV RCX,RAX
00e62c88  488d0511331400          LEA RAX,[0xfa5fa0]
00e62c8f  e8ecd25aff              CALL 0x0040ff80
00e62c94  4885c0                  TEST RAX,RAX
00e62c97  743c                    JZ 0x00e62cd5
00e62c99  488d0d003ec900          LEA RCX,[0x1af6aa0]
00e62ca0  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e62ca8  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e62cb0  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e62cb8  488d0521721a00          LEA RAX,[0x1009ee0]
00e62cbf  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e62cc7  e8f4cd5aff              CALL 0x0040fac0
00e62ccc  488d0dc586c900          LEA RCX,[0x1afb398]
00e62cd3  eb3a                    JMP 0x00e62d0f
00e62cd5  488d0dc43dc900          LEA RCX,[0x1af6aa0]
00e62cdc  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e62ce4  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e62cec  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e62cf4  488d05859d1900          LEA RAX,[0xffca80]
00e62cfb  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e62d03  e8b8cd5aff              CALL 0x0040fac0
00e62d08  488d0db186c900          LEA RCX,[0x1afb3c0]
00e62d0f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e62d17  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e62d1b  833dbe68430100          CMP dword ptr [0x022995e0],0x0
00e62d22  7410                    JZ 0x00e62d34
00e62d24  e8970f61ff              CALL 0x00473cc0
00e62d29  498903                  MOV qword ptr [R11],RAX
00e62d2c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e62d30  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e62d34  48894248                MOV qword ptr [RDX + 0x48],RAX
00e62d38  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e62d40  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e62d48  e8d37debff              CALL 0x00d1ab20
00e62d4d  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e62d55  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e62d5d  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e62d66  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e62d6e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e62d77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e62d80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e62d85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e62d8a  e8f31561ff              CALL 0x00474382
00e62d8f  488b6d00                MOV RBP,qword ptr [RBP]
00e62d93  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e62d9b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e62d9f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e62da3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e62da7  4889c7                  MOV RDI,RAX
00e62daa  4889f0                  MOV RAX,RSI
00e62dad  4889de                  MOV RSI,RBX
00e62db0  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e62db8  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e62dc0  ffd2                    CALL RDX
00e62dc2  488b1424                MOV RDX,qword ptr [RSP]
00e62dc6  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e62dce  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e62dd6  488d742408              LEA RSI,[RSP + 0x8]
00e62ddb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e62de0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e62de5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e62dea  e8e11861ff              CALL 0x004746d0
00e62def  488b6d00                MOV RBP,qword ptr [RBP]
00e62df3  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e62dfb  4889942498010000        MOV qword ptr [RSP + 0x198],RDX
00e62e03  488dbc24a0010000        LEA RDI,[RSP + 0x1a0]
00e62e0b  488db42428020000        LEA RSI,[RSP + 0x228]
00e62e13  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e62e1c  0f1f4000                NOP dword ptr [RAX]
00e62e20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e62e25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e62e2a  e8a11861ff              CALL 0x004746d0
00e62e2f  488b6d00                MOV RBP,qword ptr [RBP]
00e62e33  4885c0                  TEST RAX,RAX
00e62e36  7524                    JNZ 0x00e62e5c
00e62e38  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e62e40  4c8b8c24d0010000        MOV R9,qword ptr [RSP + 0x1d0]
00e62e48  4c898c2400010000        MOV qword ptr [RSP + 0x100],R9
00e62e50  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00e62e58  31c0                    XOR EAX,EAX
00e62e5a  eb44                    JMP 0x00e62ea0
00e62e5c  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e62e64  488b1d2df53f01          MOV RBX,qword ptr [0x02262398]
00e62e6b  488d054ec41200          LEA RAX,[0xf8f2c0]
00e62e72  e8c9365bff              CALL 0x00416540
00e62e77  488b08                  MOV RCX,qword ptr [RAX]
00e62e7a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e62e7e  b8f4010000              MOV EAX,0x1f4
00e62e83  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e62e8b  4881c438030000          ADD RSP,0x338
00e62e92  5d                      POP RBP
00e62e93  c3                      RET
00e62e94  4883c220                ADD RDX,0x20
00e62e98  48ffc0                  INC RAX
00e62e9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e62ea0  4c39c8                  CMP RAX,R9
00e62ea3  7d6a                    JGE 0x00e62f0f
00e62ea5  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00e62ea9  498b4b08                MOV RCX,qword ptr [R11 + 0x8]
00e62ead  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e62eb1  75e1                    JNZ 0x00e62e94
00e62eb3  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e62ebb  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e62ec3  488b1a                  MOV RBX,qword ptr [RDX]
00e62ec6  498b03                  MOV RAX,qword ptr [R11]
00e62ec9  e8b2485aff              CALL 0x00407780
00e62ece  84c0                    TEST AL,AL
00e62ed0  7522                    JNZ 0x00e62ef4
00e62ed2  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e62eda  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e62ee2  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e62eea  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00e62ef2  eba0                    JMP 0x00e62e94
00e62ef4  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e62efc  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e62f04  4c39ca                  CMP RDX,R9
00e62f07  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00e62f0f  0f8d1d040000            JGE 0x00e63332
00e62f15  498b5240                MOV RDX,qword ptr [R10 + 0x40]
00e62f19  4885d2                  TEST RDX,RDX
00e62f1c  7409                    JZ 0x00e62f27
00e62f1e  4c8b0a                  MOV R9,qword ptr [RDX]
00e62f21  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e62f25  eb05                    JMP 0x00e62f2c
00e62f27  31d2                    XOR EDX,EDX
00e62f29  4531c9                  XOR R9D,R9D
00e62f2c  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e62f34  4c898c2420010000        MOV qword ptr [RSP + 0x120],R9
00e62f3c  4d8b5a30                MOV R11,qword ptr [R10 + 0x30]
00e62f40  498b03                  MOV RAX,qword ptr [R11]
00e62f43  498b5b08                MOV RBX,qword ptr [R11 + 0x8]
00e62f47  488d0d72afc800          LEA RCX,[0x1aedec0]
00e62f4e  bf01000000              MOV EDI,0x1
00e62f53  31f6                    XOR ESI,ESI
00e62f55  49c7c0ffffffff          MOV R8,-0x1
00e62f5c  0f1f4000                NOP dword ptr [RAX]
00e62f60  e8dbe76aff              CALL 0x00511740
00e62f65  4885db                  TEST RBX,RBX
00e62f68  0f865d040000            JBE 0x00e633cb
00e62f6e  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e62f76  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e62f7e  488b08                  MOV RCX,qword ptr [RAX]
00e62f81  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e62f85  4889c8                  MOV RAX,RCX
00e62f88  e8f35962ff              CALL 0x00488980
00e62f8d  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e62f95  4883f901                CMP RCX,0x1
00e62f99  0f861f040000            JBE 0x00e633be
00e62f9f  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e62fa7  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e62faf  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e62fb3  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00e62fb7  e8c45962ff              CALL 0x00488980
00e62fbc  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e62fc4  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e62fcc  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e62fd4  e84747ebff              CALL 0x00d17720
00e62fd9  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e62fe1  488d7fd0                LEA RDI,[RDI + -0x30]
00e62fe5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e62fea  488d6c24f0              LEA RBP,[RSP + -0x10]
00e62fef  e8851361ff              CALL 0x00474379
00e62ff4  488b6d00                MOV RBP,qword ptr [RBP]
00e62ff8  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e63000  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e63008  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e63010  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e63018  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e63020  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00e63024  488b32                  MOV RSI,qword ptr [RDX]
00e63027  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6302b  4889b424b8020000        MOV qword ptr [RSP + 0x2b8],RSI
00e63033  48899424c0020000        MOV qword ptr [RSP + 0x2c0],RDX
00e6303b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6303f  488b12                  MOV RDX,qword ptr [RDX]
00e63042  48899424d8020000        MOV qword ptr [RSP + 0x2d8],RDX
00e6304a  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e63052  48899424e0020000        MOV qword ptr [RSP + 0x2e0],RDX
00e6305a  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e63062  48899424e8020000        MOV qword ptr [RSP + 0x2e8],RDX
00e6306a  488b4920                MOV RCX,qword ptr [RCX + 0x20]
00e6306e  488b11                  MOV RDX,qword ptr [RCX]
00e63071  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e63075  4889942420030000        MOV qword ptr [RSP + 0x320],RDX
00e6307d  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e63085  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e6308d  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00e63095  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e6309d  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e630a5  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e630ad  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e630b5  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e630bd  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e630c1  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e630c5  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e630c9  4889e7                  MOV RDI,RSP
00e630cc  488db424a8020000        LEA RSI,[RSP + 0x2a8]
00e630d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e630dd  0f1f00                  NOP dword ptr [RAX]
00e630e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e630e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e630ea  e8d31561ff              CALL 0x004746c2
00e630ef  488b6d00                MOV RBP,qword ptr [RBP]
00e630f3  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e630fb  4889ca                  MOV RDX,RCX
00e630fe  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e63106  ffd2                    CALL RDX
00e63108  4885f6                  TEST RSI,RSI
00e6310b  0f85e6010000            JNZ 0x00e632f7
00e63111  483d98750000            CMP RAX,0x7598
00e63117  0f841a010000            JZ 0x00e63237
00e6311d  0f1f00                  NOP dword ptr [RAX]
00e63120  483d97750000            CMP RAX,0x7597
00e63126  0f85bc000000            JNZ 0x00e631e8
00e6312c  488d05ed910e00          LEA RAX,[0xf4c320]
00e63133  e848f25aff              CALL 0x00412380
00e63138  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e63140  488d0d79730d00          LEA RCX,[0xf3a4c0]
00e63147  488908                  MOV qword ptr [RAX],RCX
00e6314a  488d0d1fe9c800          LEA RCX,[0x1af1a70]
00e63151  48894808                MOV qword ptr [RAX + 0x8],RCX
00e63155  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e6315d  4889c8                  MOV RAX,RCX
00e63160  e83bcb5aff              CALL 0x0040fca0
00e63165  488d0dd4740d00          LEA RCX,[0xf3a640]
00e6316c  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e63174  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e63178  833d6164430100          CMP dword ptr [0x022995e0],0x0
00e6317f  90                      NOP
00e63180  7410                    JZ 0x00e63192
00e63182  e8390b61ff              CALL 0x00473cc0
00e63187  498903                  MOV qword ptr [R11],RAX
00e6318a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6318e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e63192  48894218                MOV qword ptr [RDX + 0x18],RAX
00e63196  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e6319e  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e631a6  4889d1                  MOV RCX,RDX
00e631a9  bf02000000              MOV EDI,0x2
00e631ae  4889fe                  MOV RSI,RDI
00e631b1  e8ea8cebff              CALL 0x00d1bea0
00e631b6  488b1ddbf13f01          MOV RBX,qword ptr [0x02262398]
00e631bd  488d05fcc01200          LEA RAX,[0xf8f2c0]
00e631c4  b9ee030000              MOV ECX,0x3ee
00e631c9  e872335bff              CALL 0x00416540
00e631ce  488b08                  MOV RCX,qword ptr [RAX]
00e631d1  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e631d5  b891010000              MOV EAX,0x191
00e631da  bbee030000              MOV EBX,0x3ee
00e631df  4881c438030000          ADD RSP,0x338
00e631e6  5d                      POP RBP
00e631e7  c3                      RET
00e631e8  4889f8                  MOV RAX,RDI
00e631eb  e8b0ca5aff              CALL 0x0040fca0
00e631f0  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e631f8  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e631ff  488d1da62a2a00          LEA RBX,[0x1105cac]
00e63206  488d3d33740d00          LEA RDI,[0xf3a640]
00e6320d  4889c6                  MOV RSI,RAX
00e63210  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e63218  4889ca                  MOV RDX,RCX
00e6321b  b916000000              MOV ECX,0x16
00e63220  ffd2                    CALL RDX
00e63222  b8c8000000              MOV EAX,0xc8
00e63227  31db                    XOR EBX,EBX
00e63229  31c9                    XOR ECX,ECX
00e6322b  4889df                  MOV RDI,RBX
00e6322e  4881c438030000          ADD RSP,0x338
00e63235  5d                      POP RBP
00e63236  c3                      RET
00e63237  488d05e2900e00          LEA RAX,[0xf4c320]
00e6323e  6690                    NOP
00e63240  e83bf15aff              CALL 0x00412380
00e63245  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e6324d  488d0d6c720d00          LEA RCX,[0xf3a4c0]
00e63254  488908                  MOV qword ptr [RAX],RCX
00e63257  488d0d02e8c800          LEA RCX,[0x1af1a60]
00e6325e  48894808                MOV qword ptr [RAX + 0x8],RCX
00e63262  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e6326a  4889c8                  MOV RAX,RCX
00e6326d  e82eca5aff              CALL 0x0040fca0
00e63272  488d0dc7730d00          LEA RCX,[0xf3a640]
00e63279  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e63281  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e63285  833d5463430100          CMP dword ptr [0x022995e0],0x0
00e6328c  7410                    JZ 0x00e6329e
00e6328e  e82d0a61ff              CALL 0x00473cc0
00e63293  498903                  MOV qword ptr [R11],RAX
00e63296  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6329a  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6329e  48894218                MOV qword ptr [RDX + 0x18],RAX
00e632a2  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e632aa  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e632b2  4889d1                  MOV RCX,RDX
00e632b5  bf02000000              MOV EDI,0x2
00e632ba  4889fe                  MOV RSI,RDI
00e632bd  0f1f00                  NOP dword ptr [RAX]
00e632c0  e8db8bebff              CALL 0x00d1bea0
00e632c5  488b1dccf03f01          MOV RBX,qword ptr [0x02262398]
00e632cc  488d05edbf1200          LEA RAX,[0xf8f2c0]
00e632d3  b9ec030000              MOV ECX,0x3ec
00e632d8  e863325bff              CALL 0x00416540
00e632dd  488b08                  MOV RCX,qword ptr [RAX]
00e632e0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e632e4  b891010000              MOV EAX,0x191
00e632e9  bbec030000              MOV EBX,0x3ec
00e632ee  4881c438030000          ADD RSP,0x338
00e632f5  5d                      POP RBP
00e632f6  c3                      RET
00e632f7  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e632ff  488b1d92f03f01          MOV RBX,qword ptr [0x02262398]
00e63306  488d05b3bf1200          LEA RAX,[0xf8f2c0]
00e6330d  4c89c9                  MOV RCX,R9
00e63310  e82b325bff              CALL 0x00416540
00e63315  488b08                  MOV RCX,qword ptr [RAX]
00e63318  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6331c  b8f4010000              MOV EAX,0x1f4
00e63321  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e63329  4881c438030000          ADD RSP,0x338
00e63330  5d                      POP RBP
00e63331  c3                      RET
00e63332  488d05e78f0e00          LEA RAX,[0xf4c320]
00e63339  e842f05aff              CALL 0x00412380
00e6333e  488d0d7b710d00          LEA RCX,[0xf3a4c0]
00e63345  488908                  MOV qword ptr [RAX],RCX
00e63348  488d0de1e6c800          LEA RCX,[0x1af1a30]
00e6334f  48894808                MOV qword ptr [RAX + 0x8],RCX
00e63353  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e6335b  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e6335f  488d157ace0a00          LEA RDX,[0xf101e0]
00e63366  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6336a  833d6f62430100          CMP dword ptr [0x022995e0],0x0
00e63371  7408                    JZ 0x00e6337b
00e63373  e8280961ff              CALL 0x00473ca0
00e63378  49890b                  MOV qword ptr [R11],RCX
00e6337b  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6337f  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e63387  4889c1                  MOV RCX,RAX
00e6338a  bf02000000              MOV EDI,0x2
00e6338f  4889fe                  MOV RSI,RDI
00e63392  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e6339a  e8018bebff              CALL 0x00d1bea0
00e6339f  b890010000              MOV EAX,0x190
00e633a4  bbe9030000              MOV EBX,0x3e9
00e633a9  488d0d15062b00          LEA RCX,[0x11139c5]
00e633b0  bf20000000              MOV EDI,0x20
00e633b5  4881c438030000          ADD RSP,0x338
00e633bc  5d                      POP RBP
00e633bd  c3                      RET
00e633be  b801000000              MOV EAX,0x1
00e633c3  4889c1                  MOV RCX,RAX
00e633c6  e8950c61ff              CALL 0x00474060
00e633cb  31c0                    XOR EAX,EAX
00e633cd  4889c1                  MOV RCX,RAX
00e633d0  e88b0c61ff              CALL 0x00474060
00e633d6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e633db  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e633e0  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e633e5  e8f6e960ff              CALL 0x00471de0
00e633ea  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e633ef  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e633f4  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e633f9  e9c2f4ffff              JMP 0x00e628c0
