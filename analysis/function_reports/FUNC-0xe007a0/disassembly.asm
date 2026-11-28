// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessWhiteAnswerNotStream
// function_id: FUNC-0xe007a0
// entry: 0xe007a0  body_end(excl): 0xe00deb
// instructions: 271

00e007a0  4c8da424b0feffff        LEA R12,[RSP + -0x150]
00e007a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e007ac  0f86e0050000            JBE 0x00e00d92
00e007b2  55                      PUSH RBP
00e007b3  4889e5                  MOV RBP,RSP
00e007b6  4881ecc8010000          SUB RSP,0x1c8
00e007bd  4889b42450030000        MOV qword ptr [RSP + 0x350],RSI
00e007c5  48899c2438030000        MOV qword ptr [RSP + 0x338],RBX
00e007cd  4889bc2448030000        MOV qword ptr [RSP + 0x348],RDI
00e007d5  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e007dd  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e007e5  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e007ed  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e007f5  4989f8                  MOV R8,RDI
00e007f8  4989f1                  MOV R9,RSI
00e007fb  4889d7                  MOV RDI,RDX
00e007fe  4c89d6                  MOV RSI,R10
00e00801  e87a4c0200              CALL 0x00e25480
00e00806  b8d0070000              MOV EAX,0x7d0
00e0080b  e8101487ff              CALL 0x00671c20
00e00810  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e00818  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e00820  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e00828  e8f38666ff              CALL 0x00468f20
00e0082d  486bd032                IMUL RDX,RAX,0x32
00e00831  4c8b9424a8000000        MOV R10,qword ptr [RSP + 0xa8]
00e00839  4c01d2                  ADD RDX,R10
00e0083c  4869c240420f00          IMUL RAX,RDX,0xf4240
00e00843  e8f80067ff              CALL 0x00470940
00e00848  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00850  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00858  e88375f1ff              CALL 0x00d17de0
00e0085d  0f1f00                  NOP dword ptr [RAX]
00e00860  4885db                  TEST RBX,RBX
00e00863  7508                    JNZ 0x00e0086d
00e00865  31db                    XOR EBX,EBX
00e00867  31c9                    XOR ECX,ECX
00e00869  31c0                    XOR EAX,EAX
00e0086b  eb65                    JMP 0x00e008d2
00e0086d  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00875  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0087d  0f1f00                  NOP dword ptr [RAX]
00e00880  e85b75f1ff              CALL 0x00d17de0
00e00885  4889d9                  MOV RCX,RBX
00e00888  4889c3                  MOV RBX,RAX
00e0088b  488d8424b0000000        LEA RAX,[RSP + 0xb0]
00e00893  e8289165ff              CALL 0x004599c0
00e00898  e803ab72ff              CALL 0x0052b3a0
00e0089d  0f1f00                  NOP dword ptr [RAX]
00e008a0  84c0                    TEST AL,AL
00e008a2  7508                    JNZ 0x00e008ac
00e008a4  31db                    XOR EBX,EBX
00e008a6  31c9                    XOR ECX,ECX
00e008a8  31c0                    XOR EAX,EAX
00e008aa  eb26                    JMP 0x00e008d2
00e008ac  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e008b4  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e008bc  0f1f4000                NOP dword ptr [RAX]
00e008c0  e81b75f1ff              CALL 0x00d17de0
00e008c5  4889d9                  MOV RCX,RBX
00e008c8  4889c3                  MOV RBX,RAX
00e008cb  31c0                    XOR EAX,EAX
00e008cd  e8ee9065ff              CALL 0x004599c0
00e008d2  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e008d7  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e008df  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e008e4  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e008ec  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e008f4  e8c775f1ff              CALL 0x00d17ec0
00e008f9  4885db                  TEST RBX,RBX
00e008fc  7508                    JNZ 0x00e00906
00e008fe  31db                    XOR EBX,EBX
00e00900  31c9                    XOR ECX,ECX
00e00902  31c0                    XOR EAX,EAX
00e00904  eb22                    JMP 0x00e00928
00e00906  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e0090e  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00916  e8a575f1ff              CALL 0x00d17ec0
00e0091b  4889d9                  MOV RCX,RBX
00e0091e  4889c3                  MOV RBX,RAX
00e00921  31c0                    XOR EAX,EAX
00e00923  e8989065ff              CALL 0x004599c0
00e00928  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e00930  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e00935  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e0093a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00942  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0094a  e8917ef1ff              CALL 0x00d187e0
00e0094f  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e00957  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0095f  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00967  e8b46df1ff              CALL 0x00d17720
00e0096c  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e00974  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e0097c  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00984  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0098c  e8cf6ff1ff              CALL 0x00d17960
00e00991  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e00999  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e009a1  488d0df1eb2f00          LEA RCX,[0x10ff599]
00e009a8  bf11000000              MOV EDI,0x11
00e009ad  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e009b5  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e009bd  0f1f00                  NOP dword ptr [RAX]
00e009c0  e85b870100              CALL 0x00e19120
00e009c5  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e009cd  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e009d5  488d0dfaa42f00          LEA RCX,[0x10faed6]
00e009dc  bf0d000000              MOV EDI,0xd
00e009e1  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e009e9  e832870100              CALL 0x00e19120
00e009ee  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e009f6  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e009fe  488d0d6c932f00          LEA RCX,[0x10f9d71]
00e00a05  bf0c000000              MOV EDI,0xc
00e00a0a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00a12  e809870100              CALL 0x00e19120
00e00a17  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e00a1f  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00a27  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00a2f  e8ac9bf1ff              CALL 0x00d1a5e0
00e00a34  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e00a39  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00a41  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00a49  e8d29af1ff              CALL 0x00d1a520
00e00a4e  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e00a53  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00a5b  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00a63  e8789bf1ff              CALL 0x00d1a5e0
00e00a68  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e00a6d  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e00a76  488dbc2428010000        LEA RDI,[RSP + 0x128]
00e00a7e  488d7fe0                LEA RDI,[RDI + -0x20]
00e00a82  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e00a87  488d6c24f0              LEA RBP,[RSP + -0x10]
00e00a8c  e8e33867ff              CALL 0x00474374
00e00a91  488b6d00                MOV RBP,qword ptr [RBP]
00e00a95  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e00a9d  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00e00aa5  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e00aad  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e00ab5  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e00abd  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00e00ac5  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e00acd  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e00ad5  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e00add  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e00ae5  488d05d4b41500          LEA RAX,[0xf5bfc0]
00e00aec  e88f1861ff              CALL 0x00412380
00e00af1  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e00af9  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00e00b01  488d0df6642f00          LEA RCX,[0x10f6ffe]
00e00b08  488908                  MOV qword ptr [RAX],RCX
00e00b0b  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e00b13  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e00b1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e00b20  e8fbf160ff              CALL 0x0040fd20
00e00b25  488d0d94991300          LEA RCX,[0xf3a4c0]
00e00b2c  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e00b34  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e00b38  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e00b3d  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e00b42  4829fe                  SUB RSI,RDI
00e00b45  833d948a490100          CMP dword ptr [0x022995e0],0x0
00e00b4c  7410                    JZ 0x00e00b5e
00e00b4e  e86d3167ff              CALL 0x00473cc0
00e00b53  498903                  MOV qword ptr [R11],RAX
00e00b56  488b7a18                MOV RDI,qword ptr [RDX + 0x18]
00e00b5a  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e00b5e  48894218                MOV qword ptr [RDX + 0x18],RAX
00e00b62  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e00b6a  48c784242801000001000000  MOV qword ptr [RSP + 0x128],0x1
00e00b76  48c784243001000001000000  MOV qword ptr [RSP + 0x130],0x1
00e00b82  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e00b8a  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e00b92  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e00b9a  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e00ba2  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e00baa  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e00bb2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e00bb7  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e00bbf  4889b42490010000        MOV qword ptr [RSP + 0x190],RSI
00e00bc7  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e00bcf  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e00bd7  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e00bdc  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e00be4  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e00be9  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e00bf1  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e00bf9  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e00c01  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e00c06  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e00c0e  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e00c13  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e00c1b  488d053edc2700          LEA RAX,[0x107e860]
00e00c22  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e00c2a  e891ee60ff              CALL 0x0040fac0
00e00c2f  4889c3                  MOV RBX,RAX
00e00c32  488d0527dc2700          LEA RAX,[0x107e860]
00e00c39  e8221072ff              CALL 0x00521c60
00e00c3e  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e00c46  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e00c4b  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e00c50  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00c58  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00c60  e85b68f1ff              CALL 0x00d174c0
00e00c65  84c0                    TEST AL,AL
00e00c67  0f8503010000            JNZ 0x00e00d70
00e00c6d  31c0                    XOR EAX,EAX
00e00c6f  bb0a000000              MOV EBX,0xa
00e00c74  e8e7c468ff              CALL 0x0048d160
00e00c79  e8a2f060ff              CALL 0x0040fd20
00e00c7e  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e00c86  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e00c8d  488d1d64f32e00          LEA RBX,[0x10efff8]
00e00c94  488d3d25981300          LEA RDI,[0xf3a4c0]
00e00c9b  4889c6                  MOV RSI,RAX
00e00c9e  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e00ca6  b906000000              MOV ECX,0x6
00e00cab  ffd2                    CALL RDX
00e00cad  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e00cb5  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e00cbd  0f1f00                  NOP dword ptr [RAX]
00e00cc0  e85bf060ff              CALL 0x0040fd20
00e00cc5  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e00ccd  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e00cd4  488d1d6c5c2f00          LEA RBX,[0x10f6947]
00e00cdb  488d3dde971300          LEA RDI,[0xf3a4c0]
00e00ce2  4889c6                  MOV RSI,RAX
00e00ce5  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e00ced  b909000000              MOV ECX,0x9
00e00cf2  ffd2                    CALL RDX
00e00cf4  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e00cfc  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e00d04  e857acf1ff              CALL 0x00d1b960
00e00d09  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e00d11  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e00d19  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e00d21  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e00d29  e852860100              CALL 0x00e19380
00e00d2e  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e00d37  e8e4ef60ff              CALL 0x0040fd20
00e00d3c  488d0d7d971300          LEA RCX,[0xf3a4c0]
00e00d43  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e00d4b  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e00d53  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e00d5b  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e00d63  b901000000              MOV ECX,0x1
00e00d68  4889cf                  MOV RDI,RCX
00e00d6b  e8d03bcdff              CALL 0x00ad4940
00e00d70  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e00d78  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e00d7d  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e00d82  31ff                    XOR EDI,EDI
00e00d84  31f6                    XOR ESI,ESI
00e00d86  4531c0                  XOR R8D,R8D
00e00d89  4881c4c8010000          ADD RSP,0x1c8
00e00d90  5d                      POP RBP
00e00d91  c3                      RET
00e00d92  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e00d9a  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e00da2  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e00daa  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e00db2  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e00dba  e8211067ff              CALL 0x00471de0
00e00dbf  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e00dc7  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e00dcf  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e00dd7  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e00ddf  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e00de7  e9b4f9ffff              JMP 0x00e007a0
