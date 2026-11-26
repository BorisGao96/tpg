// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.trimMessagesImgBase64
// function_id: FUNC-0xe449e0
// entry: 0xe449e0  body_end(excl): 0xe45318
// instructions: 495

00e449e0  4c8da424e8feffff        LEA R12,[RSP + -0x118]
00e449e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e449ec  0f86fc080000            JBE 0x00e452ee
00e449f2  55                      PUSH RBP
00e449f3  4889e5                  MOV RBP,RSP
00e449f6  4881ec90010000          SUB RSP,0x190
00e449fd  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e44a05  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e44a0d  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00e44a15  4889c2                  MOV RDX,RAX
00e44a18  31f6                    XOR ESI,ESI
00e44a1a  eb2b                    JMP 0x00e44a47
00e44a1c  4989443018              MOV qword ptr [R8 + RSI*0x1 + 0x18],RAX
00e44a21  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e44a29  4983c170                ADD R9,0x70
00e44a2d  488d7201                LEA RSI,[RDX + 0x1]
00e44a31  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e44a39  4c89c0                  MOV RAX,R8
00e44a3c  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e44a44  4c89ca                  MOV RDX,R9
00e44a47  4839f3                  CMP RBX,RSI
00e44a4a  0f8ed9000000            JLE 0x00e44b29
00e44a50  488dbc2420010000        LEA RDI,[RSP + 0x120]
00e44a58  4989f0                  MOV R8,RSI
00e44a5b  4889d6                  MOV RSI,RDX
00e44a5e  6690                    NOP
00e44a60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e44a65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e44a6a  e86ffc62ff              CALL 0x004746de
00e44a6f  488b6d00                MOV RBP,qword ptr [RBP]
00e44a73  4c8d0d66550e00          LEA R9,[0xf29fe0]
00e44a7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e44a80  4c398c2430010000        CMP qword ptr [RSP + 0x130],R9
00e44a88  7515                    JNZ 0x00e44a9f
00e44a8a  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e44a92  4c8b16                  MOV R10,qword ptr [RSI]
00e44a95  4c8b5e08                MOV R11,qword ptr [RSI + 0x8]
00e44a99  488b7610                MOV RSI,qword ptr [RSI + 0x10]
00e44a9d  eb11                    JMP 0x00e44ab0
00e44a9f  41ba00000000            MOV R10D,0x0
00e44aa5  41bb00000000            MOV R11D,0x0
00e44aab  be00000000              MOV ESI,0x0
00e44ab0  4c89442470              MOV qword ptr [RSP + 0x70],R8
00e44ab5  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e44abd  751c                    JNZ 0x00e44adb
00e44abf  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e44ac4  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00e44ac9  4c89942490000000        MOV qword ptr [RSP + 0x90],R10
00e44ad1  4d89d4                  MOV R12,R10
00e44ad4  31ff                    XOR EDI,EDI
00e44ad6  e9aa000000              JMP 0x00e44b85
00e44adb  4c89d0                  MOV RAX,R10
00e44ade  4c89db                  MOV RBX,R11
00e44ae1  4889f1                  MOV RCX,RSI
00e44ae4  e8d7b25cff              CALL 0x0040fdc0
00e44ae9  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e44aee  486bf270                IMUL RSI,RDX,0x70
00e44af2  488d3de7540e00          LEA RDI,[0xf29fe0]
00e44af9  4c8b8424a0010000        MOV R8,qword ptr [RSP + 0x1a0]
00e44b01  49897c3010              MOV qword ptr [R8 + RSI*0x1 + 0x10],RDI
00e44b06  833dd34a450100          CMP dword ptr [0x022995e0],0x0
00e44b0d  0f8409ffffff            JZ 0x00e44a1c
00e44b13  e8a8f162ff              CALL 0x00473cc0
00e44b18  498903                  MOV qword ptr [R11],RAX
00e44b1b  4d8b4c3018              MOV R9,qword ptr [R8 + RSI*0x1 + 0x18]
00e44b20  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e44b24  e9f3feffff              JMP 0x00e44a1c
00e44b29  4881c490010000          ADD RSP,0x190
00e44b30  5d                      POP RBP
00e44b31  c3                      RET
00e44b32  4c894c1008              MOV qword ptr [RAX + RDX*0x1 + 0x8],R9
00e44b37  4c8b9424b0000000        MOV R10,qword ptr [RSP + 0xb0]
00e44b3f  4983c210                ADD R10,0x10
00e44b43  498d7801                LEA RDI,[R8 + 0x1]
00e44b47  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00e44b4c  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e44b54  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e44b5c  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e44b64  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e44b6c  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e44b71  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e44b76  4c8d0d63540e00          LEA R9,[0xf29fe0]
00e44b7d  4c8ba42490000000        MOV R12,qword ptr [RSP + 0x90]
00e44b85  4c39df                  CMP RDI,R11
00e44b88  0f8d7f030000            JGE 0x00e44f0d
00e44b8e  4d8b2a                  MOV R13,qword ptr [R10]
00e44b91  4c8d3d687c1400          LEA R15,[0xf8c800]
00e44b98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e44ba0  4d39fd                  CMP R13,R15
00e44ba3  0f8532070000            JNZ 0x00e452db
00e44ba9  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00e44bae  4c899424b0000000        MOV qword ptr [RSP + 0xb0],R10
00e44bb6  498b5a08                MOV RBX,qword ptr [R10 + 0x8]
00e44bba  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e44bc2  4c89f8                  MOV RAX,R15
00e44bc5  488d0d77592a00          LEA RCX,[0x10ea543]
00e44bcc  bf04000000              MOV EDI,0x4
00e44bd1  e8ea2a5dff              CALL 0x004176c0
00e44bd6  488b10                  MOV RDX,qword ptr [RAX]
00e44bd9  488d35e0580f00          LEA RSI,[0xf3a4c0]
00e44be0  4839f2                  CMP RDX,RSI
00e44be3  0f85d0020000            JNZ 0x00e44eb9
00e44be9  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e44bed  4889d0                  MOV RAX,RDX
00e44bf0  488d0d29cdca00          LEA RCX,[0x1af1920]
00e44bf7  e8c43c5cff              CALL 0x004088c0
00e44bfc  0f1f4000                NOP dword ptr [RAX]
00e44c00  84c0                    TEST AL,AL
00e44c02  750c                    JNZ 0x00e44c10
00e44c04  488d35b5580f00          LEA RSI,[0xf3a4c0]
00e44c0b  e9a9020000              JMP 0x00e44eb9
00e44c10  488d05e97b1400          LEA RAX,[0xf8c800]
00e44c17  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e44c1f  488d0d061d2b00          LEA RCX,[0x10f692c]
00e44c26  bf09000000              MOV EDI,0x9
00e44c2b  e8902a5dff              CALL 0x004176c0
00e44c30  488d1dc97b1400          LEA RBX,[0xf8c800]
00e44c37  483918                  CMP qword ptr [RAX],RBX
00e44c3a  7506                    JNZ 0x00e44c42
00e44c3c  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e44c40  eb05                    JMP 0x00e44c47
00e44c42  ba00000000              MOV EDX,0x0
00e44c47  0f8565020000            JNZ 0x00e44eb2
00e44c4d  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e44c55  4889d8                  MOV RAX,RBX
00e44c58  4889d3                  MOV RBX,RDX
00e44c5b  488d0d9c4c2a00          LEA RCX,[0x10e98fe]
00e44c62  bf03000000              MOV EDI,0x3
00e44c67  e8542a5dff              CALL 0x004176c0
00e44c6c  488b10                  MOV RDX,qword ptr [RAX]
00e44c6f  4885d2                  TEST RDX,RDX
00e44c72  7468                    JZ 0x00e44cdc
00e44c74  448b4210                MOV R8D,dword ptr [RDX + 0x10]
00e44c78  4c8b4808                MOV R9,qword ptr [RAX + 0x8]
00e44c7c  0f1f4000                NOP dword ptr [RAX]
00e44c80  4181f8b8cd7807          CMP R8D,0x778cdb8
00e44c87  7435                    JZ 0x00e44cbe
00e44c89  4181f876de990d          CMP R8D,0xd99de76
00e44c90  7523                    JNZ 0x00e44cb5
00e44c92  4c8d0547530e00          LEA R8,[0xf29fe0]
00e44c99  4c39c2                  CMP RDX,R8
00e44c9c  7545                    JNZ 0x00e44ce3
00e44c9e  498b11                  MOV RDX,qword ptr [R9]
00e44ca1  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e44ca5  4c894c2468              MOV qword ptr [RSP + 0x68],R9
00e44caa  31c0                    XOR EAX,EAX
00e44cac  31c9                    XOR ECX,ECX
00e44cae  31db                    XOR EBX,EBX
00e44cb0  e94b040000              JMP 0x00e45100
00e44cb5  4c8d0524530e00          LEA R8,[0xf29fe0]
00e44cbc  eb25                    JMP 0x00e44ce3
00e44cbe  488d35fb570f00          LEA RSI,[0xf3a4c0]
00e44cc5  4839f2                  CMP RDX,RSI
00e44cc8  7509                    JNZ 0x00e44cd3
00e44cca  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00e44cce  4d8b01                  MOV R8,qword ptr [R9]
00e44cd1  eb15                    JMP 0x00e44ce8
00e44cd3  4c8d0506530e00          LEA R8,[0xf29fe0]
00e44cda  eb07                    JMP 0x00e44ce3
00e44cdc  4c8d05fd520e00          LEA R8,[0xf29fe0]
00e44ce3  31d2                    XOR EDX,EDX
00e44ce5  4531c0                  XOR R8D,R8D
00e44ce8  4c89c0                  MOV RAX,R8
00e44ceb  4889d3                  MOV RBX,RDX
00e44cee  488d0df53f2b00          LEA RCX,[0x10f8cea]
00e44cf5  bf0b000000              MOV EDI,0xb
00e44cfa  e801056dff              CALL 0x00515200
00e44cff  90                      NOP
00e44d00  4885c0                  TEST RAX,RAX
00e44d03  0f8ca2010000            JL 0x00e44eab
00e44d09  488d05f07a1400          LEA RAX,[0xf8c800]
00e44d10  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e44d18  488d0ddf4b2a00          LEA RCX,[0x10e98fe]
00e44d1f  bf03000000              MOV EDI,0x3
00e44d24  e897295dff              CALL 0x004176c0
00e44d29  488b10                  MOV RDX,qword ptr [RAX]
00e44d2c  4885d2                  TEST RDX,RDX
00e44d2f  746b                    JZ 0x00e44d9c
00e44d31  448b4a10                MOV R9D,dword ptr [RDX + 0x10]
00e44d35  4c8b5008                MOV R10,qword ptr [RAX + 0x8]
00e44d39  0f1f8000000000          NOP dword ptr [RAX]
00e44d40  4181f9b8cd7807          CMP R9D,0x778cdb8
00e44d47  7435                    JZ 0x00e44d7e
00e44d49  4181f976de990d          CMP R9D,0xd99de76
00e44d50  7523                    JNZ 0x00e44d75
00e44d52  4c8d0d87520e00          LEA R9,[0xf29fe0]
00e44d59  4c39ca                  CMP RDX,R9
00e44d5c  7545                    JNZ 0x00e44da3
00e44d5e  498b12                  MOV RDX,qword ptr [R10]
00e44d61  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e44d65  4c89542468              MOV qword ptr [RSP + 0x68],R10
00e44d6a  31c0                    XOR EAX,EAX
00e44d6c  31c9                    XOR ECX,ECX
00e44d6e  31db                    XOR EBX,EBX
00e44d70  e9ab010000              JMP 0x00e44f20
00e44d75  4c8d0d64520e00          LEA R9,[0xf29fe0]
00e44d7c  eb25                    JMP 0x00e44da3
00e44d7e  4c8d0d3b570f00          LEA R9,[0xf3a4c0]
00e44d85  4c39ca                  CMP RDX,R9
00e44d88  7509                    JNZ 0x00e44d93
00e44d8a  498b5208                MOV RDX,qword ptr [R10 + 0x8]
00e44d8e  4d8b12                  MOV R10,qword ptr [R10]
00e44d91  eb15                    JMP 0x00e44da8
00e44d93  4c8d0d46520e00          LEA R9,[0xf29fe0]
00e44d9a  eb07                    JMP 0x00e44da3
00e44d9c  4c8d0d3d520e00          LEA R9,[0xf29fe0]
00e44da3  31d2                    XOR EDX,EDX
00e44da5  4531d2                  XOR R10D,R10D
00e44da8  4c89d0                  MOV RAX,R10
00e44dab  4889d3                  MOV RBX,RDX
00e44dae  488d0d82082b00          LEA RCX,[0x10f5637]
00e44db5  bf08000000              MOV EDI,0x8
00e44dba  31f6                    XOR ESI,ESI
00e44dbc  49c7c0ffffffff          MOV R8,-0x1
00e44dc3  e878c96cff              CALL 0x00511740
00e44dc8  4883fb02                CMP RBX,0x2
00e44dcc  0f85d9000000            JNZ 0x00e44eab
00e44dd2  488b18                  MOV RBX,qword ptr [RAX]
00e44dd5  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e44dd9  31c0                    XOR EAX,EAX
00e44ddb  488d3d55082b00          LEA RDI,[0x10f5637]
00e44de2  be08000000              MOV ESI,0x8
00e44de7  e8944661ff              CALL 0x00459480
00e44dec  e82faf5cff              CALL 0x0040fd20
00e44df1  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e44df9  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e44e01  488d0df64a2a00          LEA RCX,[0x10e98fe]
00e44e08  bf03000000              MOV EDI,0x3
00e44e0d  488d05ec791400          LEA RAX,[0xf8c800]
00e44e14  e847305dff              CALL 0x00417e60
00e44e19  488d15a0560f00          LEA RDX,[0xf3a4c0]
00e44e20  488910                  MOV qword ptr [RAX],RDX
00e44e23  833db647450100          CMP dword ptr [0x022995e0],0x0
00e44e2a  750a                    JNZ 0x00e44e36
00e44e2c  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e44e34  eb18                    JMP 0x00e44e4e
00e44e36  e885ee62ff              CALL 0x00473cc0
00e44e3b  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e44e43  498933                  MOV qword ptr [R11],RSI
00e44e46  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00e44e4a  4d894308                MOV qword ptr [R11 + 0x8],R8
00e44e4e  48897008                MOV qword ptr [RAX + 0x8],RSI
00e44e52  488d05a7791400          LEA RAX,[0xf8c800]
00e44e59  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e44e61  488d0dc41a2b00          LEA RCX,[0x10f692c]
00e44e68  bf09000000              MOV EDI,0x9
00e44e6d  e8ee2f5dff              CALL 0x00417e60
00e44e72  488d1d87791400          LEA RBX,[0xf8c800]
00e44e79  488918                  MOV qword ptr [RAX],RBX
00e44e7c  833d5d47450100          CMP dword ptr [0x022995e0],0x0
00e44e83  750a                    JNZ 0x00e44e8f
00e44e85  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e44e8d  eb18                    JMP 0x00e44ea7
00e44e8f  e82cee62ff              CALL 0x00473cc0
00e44e94  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e44e9c  498913                  MOV qword ptr [R11],RDX
00e44e9f  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e44ea3  49897308                MOV qword ptr [R11 + 0x8],RSI
00e44ea7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e44eab  488d1d4e791400          LEA RBX,[0xf8c800]
00e44eb2  488d3507560f00          LEA RSI,[0xf3a4c0]
00e44eb9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00e44ebe  4989d0                  MOV R8,RDX
00e44ec1  48c1e204                SHL RDX,0x4
00e44ec5  488d1d34791400          LEA RBX,[0xf8c800]
00e44ecc  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e44ed4  48891c10                MOV qword ptr [RAX + RDX*0x1],RBX
00e44ed8  833d0147450100          CMP dword ptr [0x022995e0],0x0
00e44edf  90                      NOP
00e44ee0  750d                    JNZ 0x00e44eef
00e44ee2  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00e44eea  e943fcffff              JMP 0x00e44b32
00e44eef  e8cced62ff              CALL 0x00473cc0
00e44ef4  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00e44efc  4d890b                  MOV qword ptr [R11],R9
00e44eff  4c8b541008              MOV R10,qword ptr [RAX + RDX*0x1 + 0x8]
00e44f04  4d895308                MOV qword ptr [R11 + 0x8],R10
00e44f08  e925fcffff              JMP 0x00e44b32
00e44f0d  4d89e2                  MOV R10,R12
00e44f10  e9c6fbffff              JMP 0x00e44adb
00e44f15  4883c210                ADD RDX,0x10
00e44f19  48ffc0                  INC RAX
00e44f1c  0f1f4000                NOP dword ptr [RAX]
00e44f20  4c39d0                  CMP RAX,R10
00e44f23  0f8d01010000            JGE 0x00e4502a
00e44f29  4c8b1a                  MOV R11,qword ptr [RDX]
00e44f2c  4d85db                  TEST R11,R11
00e44f2f  0f84e9000000            JZ 0x00e4501e
00e44f35  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e44f3a  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e44f42  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e44f46  4c8b6a08                MOV R13,qword ptr [RDX + 0x8]
00e44f4a  4181fcb8cd7807          CMP R12D,0x778cdb8
00e44f51  7552                    JNZ 0x00e44fa5
00e44f53  4c8d2566550f00          LEA R12,[0xf3a4c0]
00e44f5a  4d39e3                  CMP R11,R12
00e44f5d  753a                    JNZ 0x00e44f99
00e44f5f  498b7d00                MOV RDI,qword ptr [R13]
00e44f63  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e44f67  31c0                    XOR EAX,EAX
00e44f69  e8124561ff              CALL 0x00459480
00e44f6e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e44f76  4c8d0d63500e00          LEA R9,[0xf29fe0]
00e44f7d  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00e44f82  4c8d2577781400          LEA R12,[0xf8c800]
00e44f89  4889d9                  MOV RCX,RBX
00e44f8c  4889c3                  MOV RBX,RAX
00e44f8f  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e44f94  e97cffffff              JMP 0x00e44f15
00e44f99  4c8d2560781400          LEA R12,[0xf8c800]
00e44fa0  e970ffffff              JMP 0x00e44f15
00e44fa5  4181fca495a138          CMP R12D,0x38a195a4
00e44fac  7564                    JNZ 0x00e45012
00e44fae  4c8d254b781400          LEA R12,[0xf8c800]
00e44fb5  4d39e3                  CMP R11,R12
00e44fb8  0f8557ffffff            JNZ 0x00e44f15
00e44fbe  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e44fc3  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e44fc8  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00e44fd0  488d7fe0                LEA RDI,[RDI + -0x20]
00e44fd4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e44fdd  0f1f00                  NOP dword ptr [RAX]
00e44fe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e44fe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e44fea  e89cf362ff              CALL 0x0047438b
00e44fef  488b6d00                MOV RBP,qword ptr [RBP]
00e44ff3  4c89e0                  MOV RAX,R12
00e44ff6  4c89eb                  MOV RBX,R13
00e44ff9  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00e45001  e8baf15cff              CALL 0x004141c0
00e45006  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e4500b  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e45010  eb4a                    JMP 0x00e4505c
00e45012  4c8d25e7771400          LEA R12,[0xf8c800]
00e45019  e9f7feffff              JMP 0x00e44f15
00e4501e  4c8d25db771400          LEA R12,[0xf8c800]
00e45025  e9ebfeffff              JMP 0x00e44f15
00e4502a  4889ca                  MOV RDX,RCX
00e4502d  4989da                  MOV R10,RBX
00e45030  e973fdffff              JMP 0x00e44da8
00e45035  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4503a  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e45042  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00e4504a  e811f45cff              CALL 0x00414460
00e4504f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e45054  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4505c  4883bc24c000000000      CMP qword ptr [RSP + 0xc0],0x0
00e45065  745e                    JZ 0x00e450c5
00e45067  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4506f  4c8b02                  MOV R8,qword ptr [RDX]
00e45072  4d85c0                  TEST R8,R8
00e45075  7443                    JZ 0x00e450ba
00e45077  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e4507f  90                      NOP
00e45080  7526                    JNZ 0x00e450a8
00e45082  4c8d0d37540f00          LEA R9,[0xf3a4c0]
00e45089  4d39c8                  CMP R8,R9
00e4508c  7521                    JNZ 0x00e450af
00e4508e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e45092  488b3a                  MOV RDI,qword ptr [RDX]
00e45095  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e45099  4889cb                  MOV RBX,RCX
00e4509c  4889c1                  MOV RCX,RAX
00e4509f  31c0                    XOR EAX,EAX
00e450a1  e8da4361ff              CALL 0x00459480
00e450a6  eb8d                    JMP 0x00e45035
00e450a8  4c8d0d11540f00          LEA R9,[0xf3a4c0]
00e450af  4889c3                  MOV RBX,RAX
00e450b2  4889c8                  MOV RAX,RCX
00e450b5  e97bffffff              JMP 0x00e45035
00e450ba  4889c3                  MOV RBX,RAX
00e450bd  4889c8                  MOV RAX,RCX
00e450c0  e970ffffff              JMP 0x00e45035
00e450c5  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e450cd  4c8d0d0c4f0e00          LEA R9,[0xf29fe0]
00e450d4  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00e450d9  4c8d2520771400          LEA R12,[0xf8c800]
00e450e0  4889cb                  MOV RBX,RCX
00e450e3  4889c1                  MOV RCX,RAX
00e450e6  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e450eb  e925feffff              JMP 0x00e44f15
00e450f0  4883c210                ADD RDX,0x10
00e450f4  48ffc0                  INC RAX
00e450f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e45100  4c39c8                  CMP RAX,R9
00e45103  0f8d08010000            JGE 0x00e45211
00e45109  4c8b12                  MOV R10,qword ptr [RDX]
00e4510c  4d85d2                  TEST R10,R10
00e4510f  0f84f0000000            JZ 0x00e45205
00e45115  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e4511a  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e45122  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e45126  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e4512a  4181fbb8cd7807          CMP R11D,0x778cdb8
00e45131  7553                    JNZ 0x00e45186
00e45133  4c8d1d86530f00          LEA R11,[0xf3a4c0]
00e4513a  4d39da                  CMP R10,R11
00e4513d  753b                    JNZ 0x00e4517a
00e4513f  498b3c24                MOV RDI,qword ptr [R12]
00e45143  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e45148  31c0                    XOR EAX,EAX
00e4514a  e8314361ff              CALL 0x00459480
00e4514f  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e45157  4c8d05824e0e00          LEA R8,[0xf29fe0]
00e4515e  4c8b4c2468              MOV R9,qword ptr [RSP + 0x68]
00e45163  4c8d1d96761400          LEA R11,[0xf8c800]
00e4516a  4889d9                  MOV RCX,RBX
00e4516d  4889c3                  MOV RBX,RAX
00e45170  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e45175  e976ffffff              JMP 0x00e450f0
00e4517a  4c8d1d7f761400          LEA R11,[0xf8c800]
00e45181  e96affffff              JMP 0x00e450f0
00e45186  4181fba495a138          CMP R11D,0x38a195a4
00e4518d  7566                    JNZ 0x00e451f5
00e4518f  4c8d1d6a761400          LEA R11,[0xf8c800]
00e45196  4d39da                  CMP R10,R11
00e45199  0f8551ffffff            JNZ 0x00e450f0
00e4519f  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e451a4  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e451ac  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00e451b4  488d7fe0                LEA RDI,[RDI + -0x20]
00e451b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e451c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e451c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e451ca  e8bcf162ff              CALL 0x0047438b
00e451cf  488b6d00                MOV RBP,qword ptr [RBP]
00e451d3  4c89d8                  MOV RAX,R11
00e451d6  4c89e3                  MOV RBX,R12
00e451d9  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00e451e1  e8daef5cff              CALL 0x004141c0
00e451e6  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e451eb  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e451f3  eb4e                    JMP 0x00e45243
00e451f5  4c8d1d04761400          LEA R11,[0xf8c800]
00e451fc  0f1f4000                NOP dword ptr [RAX]
00e45200  e9ebfeffff              JMP 0x00e450f0
00e45205  4c8d1df4751400          LEA R11,[0xf8c800]
00e4520c  e9dffeffff              JMP 0x00e450f0
00e45211  4889ca                  MOV RDX,RCX
00e45214  4989d8                  MOV R8,RBX
00e45217  e9ccfaffff              JMP 0x00e44ce8
00e4521c  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e45221  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e45229  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00e45231  e82af25cff              CALL 0x00414460
00e45236  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4523b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e45243  4883bc24c000000000      CMP qword ptr [RSP + 0xc0],0x0
00e4524c  7462                    JZ 0x00e452b0
00e4524e  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e45256  4c8b02                  MOV R8,qword ptr [RDX]
00e45259  4d85c0                  TEST R8,R8
00e4525c  7447                    JZ 0x00e452a5
00e4525e  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e45266  7526                    JNZ 0x00e4528e
00e45268  4c8d0d51520f00          LEA R9,[0xf3a4c0]
00e4526f  4d39c8                  CMP R8,R9
00e45272  7521                    JNZ 0x00e45295
00e45274  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e45278  488b3a                  MOV RDI,qword ptr [RDX]
00e4527b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4527f  4889cb                  MOV RBX,RCX
00e45282  4889c1                  MOV RCX,RAX
00e45285  31c0                    XOR EAX,EAX
00e45287  e8f44161ff              CALL 0x00459480
00e4528c  eb8e                    JMP 0x00e4521c
00e4528e  4c8d0d2b520f00          LEA R9,[0xf3a4c0]
00e45295  4889c3                  MOV RBX,RAX
00e45298  4889c8                  MOV RAX,RCX
00e4529b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e452a0  e977ffffff              JMP 0x00e4521c
00e452a5  4889c3                  MOV RBX,RAX
00e452a8  4889c8                  MOV RAX,RCX
00e452ab  e96cffffff              JMP 0x00e4521c
00e452b0  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e452b8  4c8d05214d0e00          LEA R8,[0xf29fe0]
00e452bf  4c8b4c2468              MOV R9,qword ptr [RSP + 0x68]
00e452c4  4c8d1d35751400          LEA R11,[0xf8c800]
00e452cb  4889cb                  MOV RBX,RCX
00e452ce  4889c1                  MOV RCX,RAX
00e452d1  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e452d6  e915feffff              JMP 0x00e450f0
00e452db  4c89e8                  MOV RAX,R13
00e452de  4c89fb                  MOV RBX,R15
00e452e1  488d0d38f81200          LEA RCX,[0xf74b20]
00e452e8  e853a65cff              CALL 0x0040f940
00e452ee  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e452f3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e452f8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e452fd  0f1f00                  NOP dword ptr [RAX]
00e45300  e8dbca62ff              CALL 0x00471de0
00e45305  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4530a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4530f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e45314  e9c7f6ffff              JMP 0x00e449e0
