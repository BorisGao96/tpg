// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEvaluate
// function_id: FUNC-0xdf6760
// entry: 0xdf6760  body_end(excl): 0xdf7132
// instructions: 447

00df6760  4c8da424d0feffff        LEA R12,[RSP + -0x130]
00df6768  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df676c  0f8687090000            JBE 0x00df70f9
00df6772  55                      PUSH RBP
00df6773  4889e5                  MOV RBP,RSP
00df6776  4881eca8010000          SUB RSP,0x1a8
00df677d  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00df6785  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00df678d  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00df6795  488d0584ff2b00          LEA RAX,[0x10b6720]
00df679c  0f1f4000                NOP dword ptr [RAX]
00df67a0  e8dbbb61ff              CALL 0x00412380
00df67a5  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00df67ad  833d2c2e4a0100          CMP dword ptr [0x022995e0],0x0
00df67b4  741f                    JZ 0x00df67d5
00df67b6  4889c3                  MOV RBX,RAX
00df67b9  488d8c24b8010000        LEA RCX,[RSP + 0x1b8]
00df67c1  488d0558ff2b00          LEA RAX,[0x10b6720]
00df67c8  e8532362ff              CALL 0x00418b20
00df67cd  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df67d5  4889c7                  MOV RDI,RAX
00df67d8  488db424b8010000        LEA RSI,[RSP + 0x1b8]
00df67e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df67e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df67ea  e89bde67ff              CALL 0x0047468a
00df67ef  488b6d00                MOV RBP,qword ptr [RBP]
00df67f3  4883786800              CMP qword ptr [RAX + 0x68],0x0
00df67f8  753e                    JNZ 0x00df6838
00df67fa  488d05ff3c1400          LEA RAX,[0xf3a500]
00df6801  e87abb61ff              CALL 0x00412380
00df6806  833dd32d4a0100          CMP dword ptr [0x022995e0],0x0
00df680d  750a                    JNZ 0x00df6819
00df680f  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df6817  eb18                    JMP 0x00df6831
00df6819  e8a2d467ff              CALL 0x00473cc0
00df681e  498903                  MOV qword ptr [R11],RAX
00df6821  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df6829  488b5368                MOV RDX,qword ptr [RBX + 0x68]
00df682d  49895308                MOV qword ptr [R11 + 0x8],RDX
00df6831  48894368                MOV qword ptr [RBX + 0x68],RAX
00df6835  4889d8                  MOV RAX,RBX
00df6838  4883b8c000000000        CMP qword ptr [RAX + 0xc0],0x0
00df6840  7547                    JNZ 0x00df6889
00df6842  488d05b73c1400          LEA RAX,[0xf3a500]
00df6849  e832bb61ff              CALL 0x00412380
00df684e  c60001                  MOV byte ptr [RAX],0x1
00df6851  833d882d4a0100          CMP dword ptr [0x022995e0],0x0
00df6858  750a                    JNZ 0x00df6864
00df685a  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df6862  eb1b                    JMP 0x00df687f
00df6864  e857d467ff              CALL 0x00473cc0
00df6869  498903                  MOV qword ptr [R11],RAX
00df686c  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df6874  488b93c0000000          MOV RDX,qword ptr [RBX + 0xc0]
00df687b  49895308                MOV qword ptr [R11 + 0x8],RDX
00df687f  488983c0000000          MOV qword ptr [RBX + 0xc0],RAX
00df6886  4889d8                  MOV RAX,RBX
00df6889  4883b8c800000000        CMP qword ptr [RAX + 0xc8],0x0
00df6891  7547                    JNZ 0x00df68da
00df6893  488d05663c1400          LEA RAX,[0xf3a500]
00df689a  e8e1ba61ff              CALL 0x00412380
00df689f  c60001                  MOV byte ptr [RAX],0x1
00df68a2  833d372d4a0100          CMP dword ptr [0x022995e0],0x0
00df68a9  750a                    JNZ 0x00df68b5
00df68ab  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df68b3  eb1b                    JMP 0x00df68d0
00df68b5  e806d467ff              CALL 0x00473cc0
00df68ba  498903                  MOV qword ptr [R11],RAX
00df68bd  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df68c5  488b93c8000000          MOV RDX,qword ptr [RBX + 0xc8]
00df68cc  49895308                MOV qword ptr [R11 + 0x8],RDX
00df68d0  488983c8000000          MOV qword ptr [RBX + 0xc8],RAX
00df68d7  4889d8                  MOV RAX,RBX
00df68da  488b90c8000000          MOV RDX,qword ptr [RAX + 0xc8]
00df68e1  4885d2                  TEST RDX,RDX
00df68e4  7445                    JZ 0x00df692b
00df68e6  4c8b842490020000        MOV R8,qword ptr [RSP + 0x290]
00df68ee  4d8b8870010000          MOV R9,qword ptr [R8 + 0x170]
00df68f5  0fb612                  MOVZX EDX,byte ptr [RDX]
00df68f8  4c8d15c1c14101          LEA R10,[0x2212ac0]
00df68ff  498d34d2                LEA RSI,[R10 + RDX*0x8]
00df6903  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df690b  488d1dfacb3000          LEA RBX,[0x110350c]
00df6912  b914000000              MOV ECX,0x14
00df6917  488d3de23b1400          LEA RDI,[0xf3a500]
00df691e  6690                    NOP
00df6920  41ffd1                  CALL R9
00df6923  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df692b  4889c3                  MOV RBX,RAX
00df692e  488d05ebfd2b00          LEA RAX,[0x10b6720]
00df6935  e8869161ff              CALL 0x0040fac0
00df693a  4889c3                  MOV RBX,RAX
00df693d  488d05dcfd2b00          LEA RAX,[0x10b6720]
00df6944  e817b372ff              CALL 0x00521c60
00df6949  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00df6951  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00df6959  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00df6961  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00df6965  488b7118                MOV RSI,qword ptr [RCX + 0x18]
00df6969  488b7920                MOV RDI,qword ptr [RCX + 0x20]
00df696d  4889d0                  MOV RAX,RDX
00df6970  4889f3                  MOV RBX,RSI
00df6973  4889f9                  MOV RCX,RDI
00df6976  e8459461ff              CALL 0x0040fdc0
00df697b  4889c3                  MOV RBX,RAX
00df697e  488d05fb601300          LEA RAX,[0xf2ca80]
00df6985  e8d6b272ff              CALL 0x00521c60
00df698a  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00df6992  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00df699a  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00df69a2  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00df69aa  e8b14ff2ff              CALL 0x00d1b960
00df69af  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00df69b7  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00df69c0  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00df69c9  488d0df03a1400          LEA RCX,[0xf3a4c0]
00df69d0  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00df69d8  488d1521d4cf00          LEA RDX,[0x1af3e00]
00df69df  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00df69e7  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00df69ef  31c0                    XOR EAX,EAX
00df69f1  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00df69f9  e8022e66ff              CALL 0x00459800
00df69fe  6690                    NOP
00df6a00  e81b9361ff              CALL 0x0040fd20
00df6a05  488d0db43a1400          LEA RCX,[0xf3a4c0]
00df6a0c  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00df6a14  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00df6a1c  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00df6a24  488d9c2488010000        LEA RBX,[RSP + 0x188]
00df6a2c  bf02000000              MOV EDI,0x2
00df6a31  4889f9                  MOV RCX,RDI
00df6a34  e807dfcdff              CALL 0x00ad4940
00df6a39  31c0                    XOR EAX,EAX
00df6a3b  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00df6a43  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00df6a4b  e8b02d66ff              CALL 0x00459800
00df6a50  e8cb9261ff              CALL 0x0040fd20
00df6a55  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6a5d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6a64  488d1db3ba2f00          LEA RBX,[0x10f251e]
00df6a6b  488d3d4e3a1400          LEA RDI,[0xf3a4c0]
00df6a72  4889c6                  MOV RSI,RAX
00df6a75  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6a7d  b906000000              MOV ECX,0x6
00df6a82  ffd2                    CALL RDX
00df6a84  31c0                    XOR EAX,EAX
00df6a86  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00df6a8e  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00df6a96  e8652d66ff              CALL 0x00459800
00df6a9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df6aa0  e87b9261ff              CALL 0x0040fd20
00df6aa5  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6aad  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6ab4  488d1dd4eb2f00          LEA RBX,[0x10f568f]
00df6abb  488d3dfe391400          LEA RDI,[0xf3a4c0]
00df6ac2  4889c6                  MOV RSI,RAX
00df6ac5  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6acd  b908000000              MOV ECX,0x8
00df6ad2  ffd2                    CALL RDX
00df6ad4  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00df6adc  48c746080c000000        MOV qword ptr [RSI + 0x8],0xc
00df6ae4  833df52a4a0100          CMP dword ptr [0x022995e0],0x0
00df6aeb  740b                    JZ 0x00df6af8
00df6aed  488b16                  MOV RDX,qword ptr [RSI]
00df6af0  e8abd167ff              CALL 0x00473ca0
00df6af5  498913                  MOV qword ptr [R11],RDX
00df6af8  488d158a323000          LEA RDX,[0x10f9d89]
00df6aff  488916                  MOV qword ptr [RSI],RDX
00df6b02  488b5668                MOV RDX,qword ptr [RSI + 0x68]
00df6b06  803a00                  CMP byte ptr [RDX],0x0
00df6b09  0f84a0050000            JZ 0x00df70af
00df6b0f  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00df6b17  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00df6b1f  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00df6b27  e834200000              CALL 0x00df8b60
00df6b2c  4885c9                  TEST RCX,RCX
00df6b2f  0f85fa030000            JNZ 0x00df6f2f
00df6b35  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00df6b3d  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00df6b45  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00df6b4d  4889c7                  MOV RDI,RAX
00df6b50  4889de                  MOV RSI,RBX
00df6b53  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00df6b5b  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00df6b63  e8d8210000              CALL 0x00df8d40
00df6b68  4885c9                  TEST RCX,RCX
00df6b6b  0f853b020000            JNZ 0x00df6dac
00df6b71  488d05487d2500          LEA RAX,[0x104e8c0]
00df6b78  e803b861ff              CALL 0x00412380
00df6b7d  488d0dbc050000          LEA RCX,[0xdf7140]
00df6b84  488908                  MOV qword ptr [RAX],RCX
00df6b87  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6b8f  48894808                MOV qword ptr [RAX + 0x8],RCX
00df6b93  833d462a4a0100          CMP dword ptr [0x022995e0],0x0
00df6b9a  751a                    JNZ 0x00df6bb6
00df6b9c  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00df6ba4  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df6bac  488bb42488020000        MOV RSI,qword ptr [RSP + 0x288]
00df6bb4  eb28                    JMP 0x00df6bde
00df6bb6  e825d167ff              CALL 0x00473ce0
00df6bbb  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00df6bc3  498913                  MOV qword ptr [R11],RDX
00df6bc6  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df6bce  49895b08                MOV qword ptr [R11 + 0x8],RBX
00df6bd2  488bb42488020000        MOV RSI,qword ptr [RSP + 0x288]
00df6bda  49897310                MOV qword ptr [R11 + 0x10],RSI
00df6bde  48895010                MOV qword ptr [RAX + 0x10],RDX
00df6be2  48895818                MOV qword ptr [RAX + 0x18],RBX
00df6be6  48897020                MOV qword ptr [RAX + 0x20],RSI
00df6bea  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df6bf2  48895830                MOV qword ptr [RAX + 0x30],RBX
00df6bf6  833de3294a0100          CMP dword ptr [0x022995e0],0x0
00df6bfd  750a                    JNZ 0x00df6c09
00df6bff  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00df6c07  eb10                    JMP 0x00df6c19
00df6c09  e892d067ff              CALL 0x00473ca0
00df6c0e  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00df6c16  49891b                  MOV qword ptr [R11],RBX
00df6c19  48895828                MOV qword ptr [RAX + 0x28],RBX
00df6c1d  0f1f00                  NOP dword ptr [RAX]
00df6c20  e81b1965ff              CALL 0x00448540
00df6c25  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6c2d  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00df6c34  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6c3c  ffd2                    CALL RDX
00df6c3e  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00df6c42  4889d8                  MOV RAX,RBX
00df6c45  ffd1                    CALL RCX
00df6c47  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00df6c4f  90                      NOP
00df6c50  bb11000000              MOV EBX,0x11
00df6c55  488d05d08f3000          LEA RAX,[0x10ffc2c]
00df6c5c  0f1f4000                NOP dword ptr [RAX]
00df6c60  e89ba694ff              CALL 0x00741300
00df6c65  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00df6c6d  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00df6c75  488d05846b1500          LEA RAX,[0xf4d800]
00df6c7c  0f1f4000                NOP dword ptr [RAX]
00df6c80  e8fbb661ff              CALL 0x00412380
00df6c85  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00df6c8d  48c7400802000000        MOV qword ptr [RAX + 0x8],0x2
00df6c95  488d0dc6242f00          LEA RCX,[0x10e9162]
00df6c9c  488908                  MOV qword ptr [RAX],RCX
00df6c9f  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00df6ca7  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00df6caf  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00df6cb7  488d05a21c2400          LEA RAX,[0x1038960]
00df6cbe  6690                    NOP
00df6cc0  e89b1162ff              CALL 0x00417e60
00df6cc5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00df6ccd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00df6cd5  833d04294a0100          CMP dword ptr [0x022995e0],0x0
00df6cdc  750a                    JNZ 0x00df6ce8
00df6cde  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00df6ce6  eb17                    JMP 0x00df6cff
00df6ce8  e8d3cf67ff              CALL 0x00473cc0
00df6ced  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00df6cf5  49890b                  MOV qword ptr [R11],RCX
00df6cf8  488b10                  MOV RDX,qword ptr [RAX]
00df6cfb  49895308                MOV qword ptr [R11 + 0x8],RDX
00df6cff  488908                  MOV qword ptr [RAX],RCX
00df6d02  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6d0a  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00df6d11  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6d19  ffd2                    CALL RDX
00df6d1b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00df6d23  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00df6d2b  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6d33  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00df6d3a  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6d42  ffd1                    CALL RCX
00df6d44  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00df6d4c  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00df6d54  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00df6d58  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00df6d60  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00df6d68  488d05318d1c00          LEA RAX,[0xfbfaa0]
00df6d6f  e80c9161ff              CALL 0x0040fe80
00df6d74  4889c3                  MOV RBX,RAX
00df6d77  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00df6d7f  488bbc2448010000        MOV RDI,qword ptr [RSP + 0x148]
00df6d87  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00df6d8f  e8ec8bf3ff              CALL 0x00d2f980
00df6d94  31c0                    XOR EAX,EAX
00df6d96  31db                    XOR EBX,EBX
00df6d98  4889d9                  MOV RCX,RBX
00df6d9b  31ff                    XOR EDI,EDI
00df6d9d  4889c6                  MOV RSI,RAX
00df6da0  4989c8                  MOV R8,RCX
00df6da3  4881c4a8010000          ADD RSP,0x1a8
00df6daa  5d                      POP RBP
00df6dab  c3                      RET
00df6dac  4889bc2438010000        MOV qword ptr [RSP + 0x138],RDI
00df6db4  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00df6dbc  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00df6dc4  4889f0                  MOV RAX,RSI
00df6dc7  bb0a000000              MOV EBX,0xa
00df6dcc  e88f6369ff              CALL 0x0048d160
00df6dd1  e84a8f61ff              CALL 0x0040fd20
00df6dd6  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6dde  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6de5  488d1d0c922f00          LEA RBX,[0x10efff8]
00df6dec  488d3dcd361400          LEA RDI,[0xf3a4c0]
00df6df3  4889c6                  MOV RSI,RAX
00df6df6  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6dfe  b906000000              MOV ECX,0x6
00df6e03  ffd2                    CALL RDX
00df6e05  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6e0d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6e14  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6e1c  488d1dc6fb2f00          LEA RBX,[0x10f69e9]
00df6e23  488d3d16381400          LEA RDI,[0xf3a640]
00df6e2a  488d3517a3cf00          LEA RSI,[0x1af1148]
00df6e31  b909000000              MOV ECX,0x9
00df6e36  ffd2                    CALL RDX
00df6e38  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00df6e40  e89b210200              CALL 0x00e18fe0
00df6e45  4889d9                  MOV RCX,RBX
00df6e48  4889c3                  MOV RBX,RAX
00df6e4b  31c0                    XOR EAX,EAX
00df6e4d  e8ae2966ff              CALL 0x00459800
00df6e52  e8c98e61ff              CALL 0x0040fd20
00df6e57  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6e5f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6e66  488d1ddafa2f00          LEA RBX,[0x10f6947]
00df6e6d  488d3d4c361400          LEA RDI,[0xf3a4c0]
00df6e74  4889c6                  MOV RSI,RAX
00df6e77  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6e7f  b909000000              MOV ECX,0x9
00df6e84  ffd2                    CALL RDX
00df6e86  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00df6e8e  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00df6e96  e8c54af2ff              CALL 0x00d1b960
00df6e9b  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00df6ea3  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00df6eab  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00df6eb3  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00df6ebb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df6ec0  e8bb240200              CALL 0x00e19380
00df6ec5  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00df6ece  e84d8e61ff              CALL 0x0040fd20
00df6ed3  488d0de6351400          LEA RCX,[0xf3a4c0]
00df6eda  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00df6ee2  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00df6eea  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00df6ef2  488d9c2478010000        LEA RBX,[RSP + 0x178]
00df6efa  b901000000              MOV ECX,0x1
00df6eff  4889cf                  MOV RDI,RCX
00df6f02  e839dacdff              CALL 0x00ad4940
00df6f07  31c0                    XOR EAX,EAX
00df6f09  31db                    XOR EBX,EBX
00df6f0b  4889d9                  MOV RCX,RBX
00df6f0e  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00df6f16  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00df6f1e  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00df6f26  4881c4a8010000          ADD RSP,0x1a8
00df6f2d  5d                      POP RBP
00df6f2e  c3                      RET
00df6f2f  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00df6f37  4889bc2438010000        MOV qword ptr [RSP + 0x138],RDI
00df6f3f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00df6f47  4889f0                  MOV RAX,RSI
00df6f4a  bb0a000000              MOV EBX,0xa
00df6f4f  e80c6269ff              CALL 0x0048d160
00df6f54  e8c78d61ff              CALL 0x0040fd20
00df6f59  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6f61  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6f68  488d1d89902f00          LEA RBX,[0x10efff8]
00df6f6f  488d3d4a351400          LEA RDI,[0xf3a4c0]
00df6f76  4889c6                  MOV RSI,RAX
00df6f79  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6f81  b906000000              MOV ECX,0x6
00df6f86  ffd2                    CALL RDX
00df6f88  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6f90  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6f97  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df6f9f  488d1d43fa2f00          LEA RBX,[0x10f69e9]
00df6fa6  488d3d93361400          LEA RDI,[0xf3a640]
00df6fad  488d3594a1cf00          LEA RSI,[0x1af1148]
00df6fb4  b909000000              MOV ECX,0x9
00df6fb9  ffd2                    CALL RDX
00df6fbb  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00df6fc3  e818200200              CALL 0x00e18fe0
00df6fc8  4889d9                  MOV RCX,RBX
00df6fcb  4889c3                  MOV RBX,RAX
00df6fce  31c0                    XOR EAX,EAX
00df6fd0  e82b2866ff              CALL 0x00459800
00df6fd5  e8468d61ff              CALL 0x0040fd20
00df6fda  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00df6fe2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df6fe9  488d1d57f92f00          LEA RBX,[0x10f6947]
00df6ff0  488d3dc9341400          LEA RDI,[0xf3a4c0]
00df6ff7  4889c6                  MOV RSI,RAX
00df6ffa  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00df7002  b909000000              MOV ECX,0x9
00df7007  ffd2                    CALL RDX
00df7009  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00df7011  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00df7019  e84249f2ff              CALL 0x00d1b960
00df701e  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00df7026  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00df702e  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00df7036  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00df703e  6690                    NOP
00df7040  e83b230200              CALL 0x00e19380
00df7045  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00df704e  e8cd8c61ff              CALL 0x0040fd20
00df7053  488d0d66341400          LEA RCX,[0xf3a4c0]
00df705a  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00df7062  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00df706a  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00df7072  488d9c2478010000        LEA RBX,[RSP + 0x178]
00df707a  b901000000              MOV ECX,0x1
00df707f  4889cf                  MOV RDI,RCX
00df7082  e8b9d8cdff              CALL 0x00ad4940
00df7087  31c0                    XOR EAX,EAX
00df7089  31db                    XOR EBX,EBX
00df708b  4889d9                  MOV RCX,RBX
00df708e  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00df7096  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00df709e  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00df70a6  4881c4a8010000          ADD RSP,0x1a8
00df70ad  5d                      POP RBP
00df70ae  c3                      RET
00df70af  4889e7                  MOV RDI,RSP
00df70b2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df70bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df70c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df70c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df70ca  e8bbd567ff              CALL 0x0047468a
00df70cf  488b6d00                MOV RBP,qword ptr [RBP]
00df70d3  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00df70db  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00df70e3  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00df70eb  e810b20100              CALL 0x00e12300
00df70f0  4881c4a8010000          ADD RSP,0x1a8
00df70f7  5d                      POP RBP
00df70f8  c3                      RET
00df70f9  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00df7101  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00df7109  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00df7111  e8caac67ff              CALL 0x00471de0
00df7116  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00df711e  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df7126  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df712e  e92df6ffff              JMP 0x00df6760
