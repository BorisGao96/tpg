// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEval
// function_id: FUNC-0xdf7a00
// entry: 0xdf7a00  body_end(excl): 0xdf82bd
// instructions: 407

00df7a00  4c8da42458ffffff        LEA R12,[RSP + -0xa8]
00df7a08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df7a0c  0f8684080000            JBE 0x00df8296
00df7a12  55                      PUSH RBP
00df7a13  4889e5                  MOV RBP,RSP
00df7a16  4881ec20010000          SUB RSP,0x120
00df7a1d  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00df7a25  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00df7a2d  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00df7a35  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00df7a3d  488d057cea2500          LEA RAX,[0x10564c0]
00df7a44  e837a961ff              CALL 0x00412380
00df7a49  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00df7a51  833d881b4a0100          CMP dword ptr [0x022995e0],0x0
00df7a58  741f                    JZ 0x00df7a79
00df7a5a  4889c3                  MOV RBX,RAX
00df7a5d  488d8c2430010000        LEA RCX,[RSP + 0x130]
00df7a65  488d0554ea2500          LEA RAX,[0x10564c0]
00df7a6c  e8af1062ff              CALL 0x00418b20
00df7a71  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00df7a79  0f10842430010000        MOVUPS XMM0,xmmword ptr [RSP + 0x130]
00df7a81  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00df7a84  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00df7a8c  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00df7a90  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00df7a98  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00df7a9c  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00df7aa4  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00df7aa8  4883782800              CMP qword ptr [RAX + 0x28],0x0
00df7aad  753b                    JNZ 0x00df7aea
00df7aaf  488d054a2a1400          LEA RAX,[0xf3a500]
00df7ab6  e8c5a861ff              CALL 0x00412380
00df7abb  833d1e1b4a0100          CMP dword ptr [0x022995e0],0x0
00df7ac2  750a                    JNZ 0x00df7ace
00df7ac4  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df7acc  eb18                    JMP 0x00df7ae6
00df7ace  e8edc167ff              CALL 0x00473cc0
00df7ad3  498903                  MOV qword ptr [R11],RAX
00df7ad6  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df7ade  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00df7ae2  49895308                MOV qword ptr [R11 + 0x8],RDX
00df7ae6  48894128                MOV qword ptr [RCX + 0x28],RAX
00df7aea  488d050f2a1400          LEA RAX,[0xf3a500]
00df7af1  e88aa861ff              CALL 0x00412380
00df7af6  c60001                  MOV byte ptr [RAX],0x1
00df7af9  833de01a4a0100          CMP dword ptr [0x022995e0],0x0
00df7b00  750a                    JNZ 0x00df7b0c
00df7b02  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df7b0a  eb18                    JMP 0x00df7b24
00df7b0c  e8afc167ff              CALL 0x00473cc0
00df7b11  498903                  MOV qword ptr [R11],RAX
00df7b14  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df7b1c  488b4b38                MOV RCX,qword ptr [RBX + 0x38]
00df7b20  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df7b24  48894338                MOV qword ptr [RBX + 0x38],RAX
00df7b28  488d0591e92500          LEA RAX,[0x10564c0]
00df7b2f  e88c7f61ff              CALL 0x0040fac0
00df7b34  4889c3                  MOV RBX,RAX
00df7b37  488d0582e92500          LEA RAX,[0x10564c0]
00df7b3e  6690                    NOP
00df7b40  e81ba172ff              CALL 0x00521c60
00df7b45  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00df7b4d  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00df7b52  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df7b5a  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00df7b5e  488b7118                MOV RSI,qword ptr [RCX + 0x18]
00df7b62  488b7920                MOV RDI,qword ptr [RCX + 0x20]
00df7b66  4889d0                  MOV RAX,RDX
00df7b69  4889f3                  MOV RBX,RSI
00df7b6c  4889f9                  MOV RCX,RDI
00df7b6f  e84c8261ff              CALL 0x0040fdc0
00df7b74  4889c3                  MOV RBX,RAX
00df7b77  488d05220b1300          LEA RAX,[0xf286a0]
00df7b7e  6690                    NOP
00df7b80  e8dba072ff              CALL 0x00521c60
00df7b85  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00df7b8d  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00df7b92  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00df7b9a  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00df7ba2  e8b93df2ff              CALL 0x00d1b960
00df7ba7  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00df7baf  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00df7bb8  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00df7bc1  488d0df8281400          LEA RCX,[0xf3a4c0]
00df7bc8  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00df7bd0  488d1539c2cf00          LEA RDX,[0x1af3e10]
00df7bd7  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00df7bdf  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00df7be7  31c0                    XOR EAX,EAX
00df7be9  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00df7bee  e80d1c66ff              CALL 0x00459800
00df7bf3  e8288161ff              CALL 0x0040fd20
00df7bf8  488d0dc1281400          LEA RCX,[0xf3a4c0]
00df7bff  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00df7c07  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00df7c0f  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00df7c17  488d9c2400010000        LEA RBX,[RSP + 0x100]
00df7c1f  bf02000000              MOV EDI,0x2
00df7c24  4889f9                  MOV RCX,RDI
00df7c27  e814cdcdff              CALL 0x00ad4940
00df7c2c  31c0                    XOR EAX,EAX
00df7c2e  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00df7c36  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00df7c3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df7c40  e8bb1b66ff              CALL 0x00459800
00df7c45  e8d68061ff              CALL 0x0040fd20
00df7c4a  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7c52  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df7c59  488d1dbea82f00          LEA RBX,[0x10f251e]
00df7c60  488d3d59281400          LEA RDI,[0xf3a4c0]
00df7c67  4889c6                  MOV RSI,RAX
00df7c6a  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7c72  b906000000              MOV ECX,0x6
00df7c77  ffd2                    CALL RDX
00df7c79  31c0                    XOR EAX,EAX
00df7c7b  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00df7c83  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00df7c88  e8731b66ff              CALL 0x00459800
00df7c8d  e88e8061ff              CALL 0x0040fd20
00df7c92  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7c9a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df7ca1  488d1de7d92f00          LEA RBX,[0x10f568f]
00df7ca8  488d3d11281400          LEA RDI,[0xf3a4c0]
00df7caf  4889c6                  MOV RSI,RAX
00df7cb2  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7cba  b908000000              MOV ECX,0x8
00df7cbf  90                      NOP
00df7cc0  ffd2                    CALL RDX
00df7cc2  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df7cca  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00df7cce  803a00                  CMP byte ptr [RDX],0x0
00df7cd1  0f8477050000            JZ 0x00df824e
00df7cd7  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df7cdf  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df7ce7  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00df7cef  e86c0e0000              CALL 0x00df8b60
00df7cf4  4885c9                  TEST RCX,RCX
00df7cf7  0f85de030000            JNZ 0x00df80db
00df7cfd  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00df7d02  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00df7d0a  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00df7d12  4889c7                  MOV RDI,RAX
00df7d15  4889de                  MOV RSI,RBX
00df7d18  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df7d20  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df7d28  e813100000              CALL 0x00df8d40
00df7d2d  4885c9                  TEST RCX,RCX
00df7d30  0f8536020000            JNZ 0x00df7f6c
00df7d36  488d05a36a2500          LEA RAX,[0x104e7e0]
00df7d3d  0f1f00                  NOP dword ptr [RAX]
00df7d40  e83ba661ff              CALL 0x00412380
00df7d45  488d0d74050000          LEA RCX,[0xdf82c0]
00df7d4c  488908                  MOV qword ptr [RAX],RCX
00df7d4f  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7d57  48894808                MOV qword ptr [RAX + 0x8],RCX
00df7d5b  833d7e184a0100          CMP dword ptr [0x022995e0],0x0
00df7d62  751c                    JNZ 0x00df7d80
00df7d64  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00df7d6c  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df7d74  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00df7d7c  eb2a                    JMP 0x00df7da8
00df7d80  e85bbf67ff              CALL 0x00473ce0
00df7d85  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00df7d8d  498913                  MOV qword ptr [R11],RDX
00df7d90  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df7d98  49895b08                MOV qword ptr [R11 + 0x8],RBX
00df7d9c  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00df7da4  49897310                MOV qword ptr [R11 + 0x10],RSI
00df7da8  48895010                MOV qword ptr [RAX + 0x10],RDX
00df7dac  48895818                MOV qword ptr [RAX + 0x18],RBX
00df7db0  48897020                MOV qword ptr [RAX + 0x20],RSI
00df7db4  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00df7db9  48895830                MOV qword ptr [RAX + 0x30],RBX
00df7dbd  833d1c184a0100          CMP dword ptr [0x022995e0],0x0
00df7dc4  750a                    JNZ 0x00df7dd0
00df7dc6  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00df7dce  eb10                    JMP 0x00df7de0
00df7dd0  e8cbbe67ff              CALL 0x00473ca0
00df7dd5  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00df7ddd  49891b                  MOV qword ptr [R11],RBX
00df7de0  48895828                MOV qword ptr [RAX + 0x28],RBX
00df7de4  e8570765ff              CALL 0x00448540
00df7de9  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7df1  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00df7df8  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7e00  ffd2                    CALL RDX
00df7e02  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00df7e06  4889d8                  MOV RAX,RBX
00df7e09  ffd1                    CALL RCX
00df7e0b  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00df7e13  90                      NOP
00df7e14  bb11000000              MOV EBX,0x11
00df7e19  488d050c7e3000          LEA RAX,[0x10ffc2c]
00df7e20  e8db9494ff              CALL 0x00741300
00df7e25  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00df7e2d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00df7e35  488d05c4591500          LEA RAX,[0xf4d800]
00df7e3c  0f1f4000                NOP dword ptr [RAX]
00df7e40  e83ba561ff              CALL 0x00412380
00df7e45  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00df7e4d  48c7400802000000        MOV qword ptr [RAX + 0x8],0x2
00df7e55  488d0d06132f00          LEA RCX,[0x10e9162]
00df7e5c  488908                  MOV qword ptr [RAX],RCX
00df7e5f  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df7e67  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00df7e6f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00df7e77  488d05e20a2400          LEA RAX,[0x1038960]
00df7e7e  6690                    NOP
00df7e80  e8dbff61ff              CALL 0x00417e60
00df7e85  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00df7e8d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00df7e95  833d44174a0100          CMP dword ptr [0x022995e0],0x0
00df7e9c  750a                    JNZ 0x00df7ea8
00df7e9e  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00df7ea6  eb17                    JMP 0x00df7ebf
00df7ea8  e813be67ff              CALL 0x00473cc0
00df7ead  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00df7eb5  49890b                  MOV qword ptr [R11],RCX
00df7eb8  488b10                  MOV RDX,qword ptr [RAX]
00df7ebb  49895308                MOV qword ptr [R11 + 0x8],RDX
00df7ebf  488908                  MOV qword ptr [RAX],RCX
00df7ec2  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7eca  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00df7ed1  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7ed9  ffd2                    CALL RDX
00df7edb  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00df7ee3  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00df7eeb  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7ef3  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00df7efa  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7f02  ffd1                    CALL RCX
00df7f04  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00df7f0c  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00df7f14  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00df7f18  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00df7f20  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00df7f28  488d05717b1c00          LEA RAX,[0xfbfaa0]
00df7f2f  e84c7f61ff              CALL 0x0040fe80
00df7f34  4889c3                  MOV RBX,RAX
00df7f37  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00df7f3f  488bbc24b8000000        MOV RDI,qword ptr [RSP + 0xb8]
00df7f47  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00df7f4f  e82c7af3ff              CALL 0x00d2f980
00df7f54  31c0                    XOR EAX,EAX
00df7f56  31db                    XOR EBX,EBX
00df7f58  4889d9                  MOV RCX,RBX
00df7f5b  31ff                    XOR EDI,EDI
00df7f5d  4889c6                  MOV RSI,RAX
00df7f60  4989c8                  MOV R8,RCX
00df7f63  4881c420010000          ADD RSP,0x120
00df7f6a  5d                      POP RBP
00df7f6b  c3                      RET
00df7f6c  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00df7f71  4889742470              MOV qword ptr [RSP + 0x70],RSI
00df7f76  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00df7f7e  4889f0                  MOV RAX,RSI
00df7f81  bb0a000000              MOV EBX,0xa
00df7f86  e8d55169ff              CALL 0x0048d160
00df7f8b  e8907d61ff              CALL 0x0040fd20
00df7f90  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7f98  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df7f9f  488d1d52802f00          LEA RBX,[0x10efff8]
00df7fa6  488d3d13251400          LEA RDI,[0xf3a4c0]
00df7fad  4889c6                  MOV RSI,RAX
00df7fb0  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7fb8  b906000000              MOV ECX,0x6
00df7fbd  ffd2                    CALL RDX
00df7fbf  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df7fc7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df7fce  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df7fd6  488d1d0cea2f00          LEA RBX,[0x10f69e9]
00df7fdd  488d3d5c261400          LEA RDI,[0xf3a640]
00df7fe4  488d355d91cf00          LEA RSI,[0x1af1148]
00df7feb  b909000000              MOV ECX,0x9
00df7ff0  ffd2                    CALL RDX
00df7ff2  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00df7ff7  e8e40f0200              CALL 0x00e18fe0
00df7ffc  4889d9                  MOV RCX,RBX
00df7fff  4889c3                  MOV RBX,RAX
00df8002  31c0                    XOR EAX,EAX
00df8004  e8f71766ff              CALL 0x00459800
00df8009  e8127d61ff              CALL 0x0040fd20
00df800e  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df8016  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df801d  488d1d23e92f00          LEA RBX,[0x10f6947]
00df8024  488d3d95241400          LEA RDI,[0xf3a4c0]
00df802b  4889c6                  MOV RSI,RAX
00df802e  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df8036  b909000000              MOV ECX,0x9
00df803b  ffd2                    CALL RDX
00df803d  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00df8045  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00df804d  e80e39f2ff              CALL 0x00d1b960
00df8052  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00df805a  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df8062  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00df806a  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df8072  e809130200              CALL 0x00e19380
00df8077  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00df8080  e89b7c61ff              CALL 0x0040fd20
00df8085  488d0d34241400          LEA RCX,[0xf3a4c0]
00df808c  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00df8094  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00df809c  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00df80a4  488d9c24f0000000        LEA RBX,[RSP + 0xf0]
00df80ac  b901000000              MOV ECX,0x1
00df80b1  4889cf                  MOV RDI,RCX
00df80b4  e887c8cdff              CALL 0x00ad4940
00df80b9  31c0                    XOR EAX,EAX
00df80bb  31db                    XOR EBX,EBX
00df80bd  4889d9                  MOV RCX,RBX
00df80c0  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00df80c5  488bb424a8000000        MOV RSI,qword ptr [RSP + 0xa8]
00df80cd  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00df80d2  4881c420010000          ADD RSP,0x120
00df80d9  5d                      POP RBP
00df80da  c3                      RET
00df80db  4889742470              MOV qword ptr [RSP + 0x70],RSI
00df80e0  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00df80e5  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00df80ed  4889f0                  MOV RAX,RSI
00df80f0  bb0a000000              MOV EBX,0xa
00df80f5  e8665069ff              CALL 0x0048d160
00df80fa  e8217c61ff              CALL 0x0040fd20
00df80ff  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df8107  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df810e  488d1de37e2f00          LEA RBX,[0x10efff8]
00df8115  488d3da4231400          LEA RDI,[0xf3a4c0]
00df811c  4889c6                  MOV RSI,RAX
00df811f  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df8127  b906000000              MOV ECX,0x6
00df812c  ffd2                    CALL RDX
00df812e  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df8136  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df813d  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df8145  488d1d9de82f00          LEA RBX,[0x10f69e9]
00df814c  488d3ded241400          LEA RDI,[0xf3a640]
00df8153  488d35ee8fcf00          LEA RSI,[0x1af1148]
00df815a  b909000000              MOV ECX,0x9
00df815f  90                      NOP
00df8160  ffd2                    CALL RDX
00df8162  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00df8167  e8740e0200              CALL 0x00e18fe0
00df816c  4889d9                  MOV RCX,RBX
00df816f  4889c3                  MOV RBX,RAX
00df8172  31c0                    XOR EAX,EAX
00df8174  e8871666ff              CALL 0x00459800
00df8179  e8a27b61ff              CALL 0x0040fd20
00df817e  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00df8186  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df818d  488d1db3e72f00          LEA RBX,[0x10f6947]
00df8194  488d3d25231400          LEA RDI,[0xf3a4c0]
00df819b  4889c6                  MOV RSI,RAX
00df819e  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00df81a6  b909000000              MOV ECX,0x9
00df81ab  ffd2                    CALL RDX
00df81ad  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00df81b5  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00df81bd  0f1f00                  NOP dword ptr [RAX]
00df81c0  e89b37f2ff              CALL 0x00d1b960
00df81c5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00df81cd  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df81d5  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00df81dd  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df81e5  e896110200              CALL 0x00e19380
00df81ea  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00df81f3  e8287b61ff              CALL 0x0040fd20
00df81f8  488d0dc1221400          LEA RCX,[0xf3a4c0]
00df81ff  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00df8207  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00df820f  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00df8217  488d9c24f0000000        LEA RBX,[RSP + 0xf0]
00df821f  b901000000              MOV ECX,0x1
00df8224  4889cf                  MOV RDI,RCX
00df8227  e814c7cdff              CALL 0x00ad4940
00df822c  31c0                    XOR EAX,EAX
00df822e  31db                    XOR EBX,EBX
00df8230  4889d9                  MOV RCX,RBX
00df8233  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00df8238  488bb424a8000000        MOV RSI,qword ptr [RSP + 0xa8]
00df8240  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00df8245  4881c420010000          ADD RSP,0x120
00df824c  5d                      POP RBP
00df824d  c3                      RET
00df824e  0f1001                  MOVUPS XMM0,xmmword ptr [RCX]
00df8251  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00df8255  0f104110                MOVUPS XMM0,xmmword ptr [RCX + 0x10]
00df8259  0f11442410              MOVUPS xmmword ptr [RSP + 0x10],XMM0
00df825e  0f104120                MOVUPS XMM0,xmmword ptr [RCX + 0x20]
00df8262  0f11442420              MOVUPS xmmword ptr [RSP + 0x20],XMM0
00df8267  0f104130                MOVUPS XMM0,xmmword ptr [RCX + 0x30]
00df826b  0f11442430              MOVUPS xmmword ptr [RSP + 0x30],XMM0
00df8270  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df8278  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df8280  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00df8288  e833b80100              CALL 0x00e13ac0
00df828d  4881c420010000          ADD RSP,0x120
00df8294  5d                      POP RBP
00df8295  c3                      RET
00df8296  4889442448              MOV qword ptr [RSP + 0x48],RAX
00df829b  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00df82a0  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00df82a5  e8369b67ff              CALL 0x00471de0
00df82aa  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00df82af  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00df82b4  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df82b9  e942f7ffff              JMP 0x00df7a00
