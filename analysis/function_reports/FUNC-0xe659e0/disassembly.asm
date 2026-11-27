// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForEvaluate
// function_id: FUNC-0xe659e0
// entry: 0xe659e0  body_end(excl): 0xe65e94
// instructions: 273

00e659e0  4c8da42450ffffff        LEA R12,[RSP + -0xb0]
00e659e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e659ec  0f8699040000            JBE 0x00e65e8b
00e659f2  55                      PUSH RBP
00e659f3  4889e5                  MOV RBP,RSP
00e659f6  4881ec28010000          SUB RSP,0x128
00e659fd  4883bc244001000003      CMP qword ptr [RSP + 0x140],0x3
00e65a06  7d04                    JGE 0x00e65a0c
00e65a08  31c0                    XOR EAX,EAX
00e65a0a  eb19                    JMP 0x00e65a25
00e65a0c  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e65a14  488d1d283f2800          LEA RBX,[0x10e9943]
00e65a1b  b903000000              MOV ECX,0x3
00e65a20  e85b1d5aff              CALL 0x00407780
00e65a25  84c0                    TEST AL,AL
00e65a27  0f85f9010000            JNZ 0x00e65c26
00e65a2d  4883bc244001000006      CMP qword ptr [RSP + 0x140],0x6
00e65a36  7c24                    JL 0x00e65a5c
00e65a38  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e65a40  488d1dbfca2800          LEA RBX,[0x10f2506]
00e65a47  b906000000              MOV ECX,0x6
00e65a4c  e82f1d5aff              CALL 0x00407780
00e65a51  84c0                    TEST AL,AL
00e65a53  7407                    JZ 0x00e65a5c
00e65a55  ba01000000              MOV EDX,0x1
00e65a5a  eb27                    JMP 0x00e65a83
00e65a5c  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e65a64  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e65a6c  488d0d99ca2800          LEA RCX,[0x10f250c]
00e65a73  bf06000000              MOV EDI,0x6
00e65a78  e883f76aff              CALL 0x00515200
00e65a7d  4885c0                  TEST RAX,RAX
00e65a80  0f9dc2                  SETGE DL
00e65a83  84d2                    TEST DL,DL
00e65a85  0f84f1030000            JZ 0x00e65e7c
00e65a8b  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e65a93  4885d2                  TEST RDX,RDX
00e65a96  742b                    JZ 0x00e65ac3
00e65a98  488b12                  MOV RDX,qword ptr [RDX]
00e65a9b  48ffca                  DEC RDX
00e65a9e  6690                    NOP
00e65aa0  4881faff070000          CMP RDX,0x7ff
00e65aa7  761a                    JBE 0x00e65ac3
00e65aa9  b801000000              MOV EAX,0x1
00e65aae  488d1d48b32a00          LEA RBX,[0x1110dfd]
00e65ab5  b91e000000              MOV ECX,0x1e
00e65aba  4881c428010000          ADD RSP,0x128
00e65ac1  5d                      POP RBP
00e65ac2  c3                      RET
00e65ac3  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e65acb  4885d2                  TEST RDX,RDX
00e65ace  7435                    JZ 0x00e65b05
00e65ad0  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65ad4  0f57c9                  XORPS XMM1,XMM1
00e65ad7  660f2ec1                UCOMISD XMM0,XMM1
00e65adb  720e                    JC 0x00e65aeb
00e65add  f20f101593b3c800        MOVSD XMM2,qword ptr [0x01af0e78]
00e65ae5  660f2ed0                UCOMISD XMM2,XMM0
00e65ae9  7325                    JNC 0x00e65b10
00e65aeb  b801000000              MOV EAX,0x1
00e65af0  488d1d619b2a00          LEA RBX,[0x110f658]
00e65af7  b91d000000              MOV ECX,0x1d
00e65afc  4881c428010000          ADD RSP,0x128
00e65b03  5d                      POP RBP
00e65b04  c3                      RET
00e65b05  0f57c9                  XORPS XMM1,XMM1
00e65b08  f20f101568b3c800        MOVSD XMM2,qword ptr [0x01af0e78]
00e65b10  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e65b18  4885d2                  TEST RDX,RDX
00e65b1b  742a                    JZ 0x00e65b47
00e65b1d  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65b21  660f2ec1                UCOMISD XMM0,XMM1
00e65b25  7206                    JC 0x00e65b2d
00e65b27  660f2ed0                UCOMISD XMM2,XMM0
00e65b2b  731a                    JNC 0x00e65b47
00e65b2d  b801000000              MOV EAX,0x1
00e65b32  488d1d6b172a00          LEA RBX,[0x11072a4]
00e65b39  b917000000              MOV ECX,0x17
00e65b3e  4881c428010000          ADD RSP,0x128
00e65b45  5d                      POP RBP
00e65b46  c3                      RET
00e65b47  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e65b4f  4885d2                  TEST RDX,RDX
00e65b52  7423                    JZ 0x00e65b77
00e65b54  48813a00040000          CMP qword ptr [RDX],0x400
00e65b5b  761a                    JBE 0x00e65b77
00e65b5d  b801000000              MOV EAX,0x1
00e65b62  488d1d60562a00          LEA RBX,[0x110b1c9]
00e65b69  b91a000000              MOV ECX,0x1a
00e65b6e  4881c428010000          ADD RSP,0x128
00e65b75  5d                      POP RBP
00e65b76  c3                      RET
00e65b77  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e65b7f  90                      NOP
00e65b80  4885d2                  TEST RDX,RDX
00e65b83  7432                    JZ 0x00e65bb7
00e65b85  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65b89  660f2ec2                UCOMISD XMM0,XMM2
00e65b8d  720e                    JC 0x00e65b9d
00e65b8f  f20f100d89b3c800        MOVSD XMM1,qword ptr [0x01af0f20]
00e65b97  660f2ec8                UCOMISD XMM1,XMM0
00e65b9b  731a                    JNC 0x00e65bb7
00e65b9d  b801000000              MOV EAX,0x1
00e65ba2  488d1d7b3e2b00          LEA RBX,[0x1119a24]
00e65ba9  b924000000              MOV ECX,0x24
00e65bae  4881c428010000          ADD RSP,0x128
00e65bb5  5d                      POP RBP
00e65bb6  c3                      RET
00e65bb7  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e65bbf  90                      NOP
00e65bc0  4885d2                  TEST RDX,RDX
00e65bc3  7426                    JZ 0x00e65beb
00e65bc5  488b12                  MOV RDX,qword ptr [RDX]
00e65bc8  48ffca                  DEC RDX
00e65bcb  4883fa04                CMP RDX,0x4
00e65bcf  761a                    JBE 0x00e65beb
00e65bd1  b801000000              MOV EAX,0x1
00e65bd6  488d1d11012a00          LEA RBX,[0x1105cee]
00e65bdd  b916000000              MOV ECX,0x16
00e65be2  4881c428010000          ADD RSP,0x128
00e65be9  5d                      POP RBP
00e65bea  c3                      RET
00e65beb  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e65bf3  4885d2                  TEST RDX,RDX
00e65bf6  0f8480020000            JZ 0x00e65e7c
00e65bfc  488b12                  MOV RDX,qword ptr [RDX]
00e65bff  48ffca                  DEC RDX
00e65c02  4883fa04                CMP RDX,0x4
00e65c06  0f8670020000            JBE 0x00e65e7c
00e65c0c  b801000000              MOV EAX,0x1
00e65c11  488d1dbf6b2a00          LEA RBX,[0x110c7d7]
00e65c18  b91b000000              MOV ECX,0x1b
00e65c1d  4881c428010000          ADD RSP,0x128
00e65c24  5d                      POP RBP
00e65c25  c3                      RET
00e65c26  440f117c2428            MOVUPS xmmword ptr [RSP + 0x28],XMM15
00e65c2c  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00e65c32  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00e65c38  488d7c2458              LEA RDI,[RSP + 0x58]
00e65c3d  488d7fd0                LEA RDI,[RDI + -0x30]
00e65c41  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e65c46  488d6c24f0              LEA RBP,[RSP + -0x10]
00e65c4b  e812e760ff              CALL 0x00474362
00e65c50  488b6d00                MOV RBP,qword ptr [RBP]
00e65c54  488d442458              LEA RAX,[RSP + 0x58]
00e65c59  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e65c5e  6690                    NOP
00e65c60  e89b495fff              CALL 0x0045a600
00e65c65  89442434                MOV dword ptr [RSP + 0x34],EAX
00e65c69  488d05d0671200          LEA RAX,[0xf8c440]
00e65c70  488d5c2428              LEA RBX,[RSP + 0x28]
00e65c75  488d0d2e992900          LEA RCX,[0x10ff5aa]
00e65c7c  bf11000000              MOV EDI,0x11
00e65c81  e8da215bff              CALL 0x00417e60
00e65c86  48c70000400000          MOV qword ptr [RAX],0x4000
00e65c8d  488d05ac671200          LEA RAX,[0xf8c440]
00e65c94  488d5c2428              LEA RBX,[RSP + 0x28]
00e65c99  488d0d6a522900          LEA RCX,[0x10faf0a]
00e65ca0  bf0d000000              MOV EDI,0xd
00e65ca5  e8b6215bff              CALL 0x00417e60
00e65caa  48c70000100000          MOV qword ptr [RAX],0x1000
00e65cb1  488d0588671200          LEA RAX,[0xf8c440]
00e65cb8  488d5c2428              LEA RBX,[RSP + 0x28]
00e65cbd  488d0d12922800          LEA RCX,[0x10eeed6]
00e65cc4  bf05000000              MOV EDI,0x5
00e65cc9  e892215bff              CALL 0x00417e60
00e65cce  48c70000200000          MOV qword ptr [RAX],0x2000
00e65cd5  488d0564671200          LEA RAX,[0xf8c440]
00e65cdc  488d5c2428              LEA RBX,[RSP + 0x28]
00e65ce1  488d0d710c2900          LEA RCX,[0x10f6959]
00e65ce8  bf09000000              MOV EDI,0x9
00e65ced  e86e215bff              CALL 0x00417e60
00e65cf2  48c70000800000          MOV qword ptr [RAX],0x8000
00e65cf9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e65d01  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e65d09  488d0530671200          LEA RAX,[0xf8c440]
00e65d10  488d5c2428              LEA RBX,[RSP + 0x28]
00e65d15  e8a6195bff              CALL 0x004176c0
00e65d1a  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e65d22  4885c9                  TEST RCX,RCX
00e65d25  744b                    JZ 0x00e65d72
00e65d27  488b11                  MOV RDX,qword ptr [RCX]
00e65d2a  488b00                  MOV RAX,qword ptr [RAX]
00e65d2d  4885d2                  TEST RDX,RDX
00e65d30  7e05                    JLE 0x00e65d37
00e65d32  4839c2                  CMP RDX,RAX
00e65d35  7e3b                    JLE 0x00e65d72
00e65d37  bb0a000000              MOV EBX,0xa
00e65d3c  0f1f4000                NOP dword ptr [RAX]
00e65d40  e81b7462ff              CALL 0x0048d160
00e65d45  b91a000000              MOV ECX,0x1a
00e65d4a  4889c7                  MOV RDI,RAX
00e65d4d  4889de                  MOV RSI,RBX
00e65d50  31c0                    XOR EAX,EAX
00e65d52  488d1d56542a00          LEA RBX,[0x110b1af]
00e65d59  e822375fff              CALL 0x00459480
00e65d5e  4889d9                  MOV RCX,RBX
00e65d61  4889c3                  MOV RBX,RAX
00e65d64  b801000000              MOV EAX,0x1
00e65d69  4881c428010000          ADD RSP,0x128
00e65d70  5d                      POP RBP
00e65d71  c3                      RET
00e65d72  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e65d7a  4885d2                  TEST RDX,RDX
00e65d7d  7435                    JZ 0x00e65db4
00e65d7f  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65d83  0f57c9                  XORPS XMM1,XMM1
00e65d86  660f2ec1                UCOMISD XMM0,XMM1
00e65d8a  720e                    JC 0x00e65d9a
00e65d8c  f20f10158cb1c800        MOVSD XMM2,qword ptr [0x01af0f20]
00e65d94  660f2ed0                UCOMISD XMM2,XMM0
00e65d98  7325                    JNC 0x00e65dbf
00e65d9a  b801000000              MOV EAX,0x1
00e65d9f  488d1d95982a00          LEA RBX,[0x110f63b]
00e65da6  b91d000000              MOV ECX,0x1d
00e65dab  4881c428010000          ADD RSP,0x128
00e65db2  5d                      POP RBP
00e65db3  c3                      RET
00e65db4  0f57c9                  XORPS XMM1,XMM1
00e65db7  f20f101561b1c800        MOVSD XMM2,qword ptr [0x01af0f20]
00e65dbf  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e65dc7  4885d2                  TEST RDX,RDX
00e65dca  7432                    JZ 0x00e65dfe
00e65dcc  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65dd0  660f2ec1                UCOMISD XMM0,XMM1
00e65dd4  760e                    JBE 0x00e65de4
00e65dd6  f20f100d9ab0c800        MOVSD XMM1,qword ptr [0x01af0e78]
00e65dde  660f2ec8                UCOMISD XMM1,XMM0
00e65de2  731a                    JNC 0x00e65dfe
00e65de4  b801000000              MOV EAX,0x1
00e65de9  488d1de8fe2900          LEA RBX,[0x1105cd8]
00e65df0  b916000000              MOV ECX,0x16
00e65df5  4881c428010000          ADD RSP,0x128
00e65dfc  5d                      POP RBP
00e65dfd  c3                      RET
00e65dfe  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e65e06  4885d2                  TEST RDX,RDX
00e65e09  7432                    JZ 0x00e65e3d
00e65e0b  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65e0f  f20f100d39b1c800        MOVSD XMM1,qword ptr [0x01af0f50]
00e65e17  660f2ec1                UCOMISD XMM0,XMM1
00e65e1b  7206                    JC 0x00e65e23
00e65e1d  660f2ed0                UCOMISD XMM2,XMM0
00e65e21  7322                    JNC 0x00e65e45
00e65e23  b801000000              MOV EAX,0x1
00e65e28  488d1dd13b2b00          LEA RBX,[0x1119a00]
00e65e2f  b924000000              MOV ECX,0x24
00e65e34  4881c428010000          ADD RSP,0x128
00e65e3b  5d                      POP RBP
00e65e3c  c3                      RET
00e65e3d  f20f100d0bb1c800        MOVSD XMM1,qword ptr [0x01af0f50]
00e65e45  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e65e4d  4885d2                  TEST RDX,RDX
00e65e50  742a                    JZ 0x00e65e7c
00e65e52  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e65e56  660f2ec1                UCOMISD XMM0,XMM1
00e65e5a  7206                    JC 0x00e65e62
00e65e5c  660f2ed0                UCOMISD XMM2,XMM0
00e65e60  731a                    JNC 0x00e65e7c
00e65e62  b801000000              MOV EAX,0x1
00e65e67  488d1d09232b00          LEA RBX,[0x1118177]
00e65e6e  b923000000              MOV ECX,0x23
00e65e73  4881c428010000          ADD RSP,0x128
00e65e7a  5d                      POP RBP
00e65e7b  c3                      RET
00e65e7c  31c0                    XOR EAX,EAX
00e65e7e  31db                    XOR EBX,EBX
00e65e80  31c9                    XOR ECX,ECX
00e65e82  4881c428010000          ADD RSP,0x128
00e65e89  5d                      POP RBP
00e65e8a  c3                      RET
00e65e8b  e850bf60ff              CALL 0x00471de0
00e65e90  e94bfbffff              JMP 0x00e659e0
