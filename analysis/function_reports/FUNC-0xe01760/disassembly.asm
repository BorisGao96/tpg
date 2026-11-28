// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessSensitiveInputRejectNotStream
// function_id: FUNC-0xe01760
// entry: 0xe01760  body_end(excl): 0xe01d94
// instructions: 268

00e01760  4c8da424b0feffff        LEA R12,[RSP + -0x150]
00e01768  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e0176c  0f86c9050000            JBE 0x00e01d3b
00e01772  55                      PUSH RBP
00e01773  4889e5                  MOV RBP,RSP
00e01776  4881ecc8010000          SUB RSP,0x1c8
00e0177d  4889b42450030000        MOV qword ptr [RSP + 0x350],RSI
00e01785  48899c2438030000        MOV qword ptr [RSP + 0x338],RBX
00e0178d  4889bc2448030000        MOV qword ptr [RSP + 0x348],RDI
00e01795  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e0179d  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e017a5  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e017ad  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e017b5  4989f8                  MOV R8,RDI
00e017b8  4989f1                  MOV R9,RSI
00e017bb  4889d7                  MOV RDI,RDX
00e017be  4c89d6                  MOV RSI,R10
00e017c1  e8ba3c0200              CALL 0x00e25480
00e017c6  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e017ce  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e017d6  e80566f1ff              CALL 0x00d17de0
00e017db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e017e0  4885db                  TEST RBX,RBX
00e017e3  7508                    JNZ 0x00e017ed
00e017e5  31db                    XOR EBX,EBX
00e017e7  31c9                    XOR ECX,ECX
00e017e9  31c0                    XOR EAX,EAX
00e017eb  eb65                    JMP 0x00e01852
00e017ed  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e017f5  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e017fd  0f1f00                  NOP dword ptr [RAX]
00e01800  e8db65f1ff              CALL 0x00d17de0
00e01805  4889d9                  MOV RCX,RBX
00e01808  4889c3                  MOV RBX,RAX
00e0180b  488d8424b0000000        LEA RAX,[RSP + 0xb0]
00e01813  e8a88165ff              CALL 0x004599c0
00e01818  e8839b72ff              CALL 0x0052b3a0
00e0181d  0f1f00                  NOP dword ptr [RAX]
00e01820  84c0                    TEST AL,AL
00e01822  7508                    JNZ 0x00e0182c
00e01824  31db                    XOR EBX,EBX
00e01826  31c9                    XOR ECX,ECX
00e01828  31c0                    XOR EAX,EAX
00e0182a  eb26                    JMP 0x00e01852
00e0182c  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01834  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0183c  0f1f4000                NOP dword ptr [RAX]
00e01840  e89b65f1ff              CALL 0x00d17de0
00e01845  4889d9                  MOV RCX,RBX
00e01848  4889c3                  MOV RBX,RAX
00e0184b  31c0                    XOR EAX,EAX
00e0184d  e86e8165ff              CALL 0x004599c0
00e01852  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e01857  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e0185f  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e01864  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e0186c  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e01874  e84766f1ff              CALL 0x00d17ec0
00e01879  4885db                  TEST RBX,RBX
00e0187c  7508                    JNZ 0x00e01886
00e0187e  31db                    XOR EBX,EBX
00e01880  31c9                    XOR ECX,ECX
00e01882  31c0                    XOR EAX,EAX
00e01884  eb22                    JMP 0x00e018a8
00e01886  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e0188e  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e01896  e82566f1ff              CALL 0x00d17ec0
00e0189b  4889d9                  MOV RCX,RBX
00e0189e  4889c3                  MOV RBX,RAX
00e018a1  31c0                    XOR EAX,EAX
00e018a3  e8188165ff              CALL 0x004599c0
00e018a8  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e018b0  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e018b5  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e018ba  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e018c2  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e018ca  e8116ff1ff              CALL 0x00d187e0
00e018cf  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e018d7  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e018df  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e018e7  e8345ef1ff              CALL 0x00d17720
00e018ec  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e018f4  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e018fc  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01904  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0190c  e84f60f1ff              CALL 0x00d17960
00e01911  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e01919  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e01921  488d0d71dc2f00          LEA RCX,[0x10ff599]
00e01928  bf11000000              MOV EDI,0x11
00e0192d  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01935  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0193d  0f1f00                  NOP dword ptr [RAX]
00e01940  e8db770100              CALL 0x00e19120
00e01945  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e0194d  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e01955  488d0d7a952f00          LEA RCX,[0x10faed6]
00e0195c  bf0d000000              MOV EDI,0xd
00e01961  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01969  e8b2770100              CALL 0x00e19120
00e0196e  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e01976  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0197e  488d0dec832f00          LEA RCX,[0x10f9d71]
00e01985  bf0c000000              MOV EDI,0xc
00e0198a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01992  e889770100              CALL 0x00e19120
00e01997  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e0199f  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e019a7  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e019af  e82c8cf1ff              CALL 0x00d1a5e0
00e019b4  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e019b9  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e019c1  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e019c9  e8528bf1ff              CALL 0x00d1a520
00e019ce  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e019d3  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e019db  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e019e3  e8f88bf1ff              CALL 0x00d1a5e0
00e019e8  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e019ed  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e019f6  488dbc2428010000        LEA RDI,[RSP + 0x128]
00e019fe  488d7fe0                LEA RDI,[RDI + -0x20]
00e01a02  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01a07  488d6c24f0              LEA RBP,[RSP + -0x10]
00e01a0c  e8632967ff              CALL 0x00474374
00e01a11  488b6d00                MOV RBP,qword ptr [RBP]
00e01a15  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e01a1d  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00e01a25  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e01a2d  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e01a35  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e01a3d  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00e01a45  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e01a4d  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e01a55  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e01a5d  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e01a65  488d0554a51500          LEA RAX,[0xf5bfc0]
00e01a6c  e80f0961ff              CALL 0x00412380
00e01a71  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e01a79  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00e01a81  488d0d76552f00          LEA RCX,[0x10f6ffe]
00e01a88  488908                  MOV qword ptr [RAX],RCX
00e01a8b  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e01a93  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e01a9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e01aa0  e87be260ff              CALL 0x0040fd20
00e01aa5  488d0d148a1300          LEA RCX,[0xf3a4c0]
00e01aac  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e01ab4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e01ab8  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e01abd  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e01ac2  4829fe                  SUB RSI,RDI
00e01ac5  833d147b490100          CMP dword ptr [0x022995e0],0x0
00e01acc  7410                    JZ 0x00e01ade
00e01ace  e8ed2167ff              CALL 0x00473cc0
00e01ad3  498903                  MOV qword ptr [R11],RAX
00e01ad6  488b7a18                MOV RDI,qword ptr [RDX + 0x18]
00e01ada  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e01ade  48894218                MOV qword ptr [RDX + 0x18],RAX
00e01ae2  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00e01aea  833def7a490100          CMP dword ptr [0x022995e0],0x0
00e01af1  740c                    JZ 0x00e01aff
00e01af3  488b7a60                MOV RDI,qword ptr [RDX + 0x60]
00e01af7  e8a42167ff              CALL 0x00473ca0
00e01afc  49893b                  MOV qword ptr [R11],RDI
00e01aff  488d0d85a22f00          LEA RCX,[0x10fbd8b]
00e01b06  48894a60                MOV qword ptr [RDX + 0x60],RCX
00e01b0a  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e01b12  48c784242801000001000000  MOV qword ptr [RSP + 0x128],0x1
00e01b1e  48c784243001000001000000  MOV qword ptr [RSP + 0x130],0x1
00e01b2a  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e01b32  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e01b3a  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e01b42  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e01b4a  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e01b52  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e01b5a  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e01b5f  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e01b67  4889b42490010000        MOV qword ptr [RSP + 0x190],RSI
00e01b6f  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e01b77  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e01b7f  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e01b84  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e01b8c  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e01b91  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e01b99  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e01ba1  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e01ba9  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e01bae  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e01bb6  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e01bbb  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e01bc3  488d0596cc2700          LEA RAX,[0x107e860]
00e01bca  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e01bd2  e8e9de60ff              CALL 0x0040fac0
00e01bd7  4889c3                  MOV RBX,RAX
00e01bda  488d057fcc2700          LEA RAX,[0x107e860]
00e01be1  e87a0072ff              CALL 0x00521c60
00e01be6  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e01bee  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e01bf3  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e01bf8  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01c00  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e01c08  e8b358f1ff              CALL 0x00d174c0
00e01c0d  84c0                    TEST AL,AL
00e01c0f  0f8504010000            JNZ 0x00e01d19
00e01c15  31c0                    XOR EAX,EAX
00e01c17  bb0a000000              MOV EBX,0xa
00e01c1c  0f1f4000                NOP dword ptr [RAX]
00e01c20  e83bb568ff              CALL 0x0048d160
00e01c25  e8f6e060ff              CALL 0x0040fd20
00e01c2a  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e01c32  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e01c39  488d1db8e32e00          LEA RBX,[0x10efff8]
00e01c40  488d3d79881300          LEA RDI,[0xf3a4c0]
00e01c47  4889c6                  MOV RSI,RAX
00e01c4a  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e01c52  b906000000              MOV ECX,0x6
00e01c57  ffd2                    CALL RDX
00e01c59  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e01c61  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e01c69  e8b2e060ff              CALL 0x0040fd20
00e01c6e  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e01c76  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e01c7d  488d1dc34c2f00          LEA RBX,[0x10f6947]
00e01c84  488d3d35881300          LEA RDI,[0xf3a4c0]
00e01c8b  4889c6                  MOV RSI,RAX
00e01c8e  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e01c96  b909000000              MOV ECX,0x9
00e01c9b  ffd2                    CALL RDX
00e01c9d  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e01ca5  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e01cad  e8ae9cf1ff              CALL 0x00d1b960
00e01cb2  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e01cba  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e01cc2  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e01cca  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e01cd2  e8a9760100              CALL 0x00e19380
00e01cd7  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e01ce0  e83be060ff              CALL 0x0040fd20
00e01ce5  488d0dd4871300          LEA RCX,[0xf3a4c0]
00e01cec  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e01cf4  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e01cfc  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e01d04  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e01d0c  b901000000              MOV ECX,0x1
00e01d11  4889cf                  MOV RDI,RCX
00e01d14  e8272ccdff              CALL 0x00ad4940
00e01d19  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e01d21  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e01d26  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e01d2b  31ff                    XOR EDI,EDI
00e01d2d  31f6                    XOR ESI,ESI
00e01d2f  4531c0                  XOR R8D,R8D
00e01d32  4881c4c8010000          ADD RSP,0x1c8
00e01d39  5d                      POP RBP
00e01d3a  c3                      RET
00e01d3b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e01d43  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e01d4b  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e01d53  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e01d5b  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e01d63  e8780067ff              CALL 0x00471de0
00e01d68  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e01d70  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e01d78  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e01d80  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e01d88  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e01d90  e9cbf9ffff              JMP 0x00e01760
