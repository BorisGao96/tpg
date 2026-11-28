// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).UpdateLog.func1
// function_id: FUNC-0xea0920
// entry: 0xea0920  body_end(excl): 0xea0e24
// instructions: 222

00ea0920  4c8da424f0feffff        LEA R12,[RSP + -0x110]
00ea0928  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea092c  0f86d3040000            JBE 0x00ea0e05
00ea0932  55                      PUSH RBP
00ea0933  4889e5                  MOV RBP,RSP
00ea0936  4881ec88010000          SUB RSP,0x188
00ea093d  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00ea0945  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00ea094d  488b88f8000000          MOV RCX,qword ptr [RAX + 0xf8]
00ea0954  4889d8                  MOV RAX,RBX
00ea0957  ffd1                    CALL RCX
00ea0959  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0961  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0969  e8f2a6e7ff              CALL 0x00d1b060
00ea096e  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00ea0973  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00ea097b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea0980  4883fb0d                CMP RBX,0xd
00ea0984  751e                    JNZ 0x00ea09a4
00ea0986  48b9746f6f6c735f656e    MOV RCX,0x6e655f736c6f6f74
00ea0990  483908                  CMP qword ptr [RAX],RCX
00ea0993  750f                    JNZ 0x00ea09a4
00ea0995  8178086c617267          CMP dword ptr [RAX + 0x8],0x6772616c
00ea099c  7506                    JNZ 0x00ea09a4
00ea099e  80780c65                CMP byte ptr [RAX + 0xc],0x65
00ea09a2  7462                    JZ 0x00ea0a06
00ea09a4  4883fb0e                CMP RBX,0xe
00ea09a8  7522                    JNZ 0x00ea09cc
00ea09aa  48b9746f6f6c735f7265    MOV RCX,0x65725f736c6f6f74
00ea09b4  483908                  CMP qword ptr [RAX],RCX
00ea09b7  7527                    JNZ 0x00ea09e0
00ea09b9  8178086d6f7665          CMP dword ptr [RAX + 0x8],0x65766f6d
00ea09c0  751e                    JNZ 0x00ea09e0
00ea09c2  6681780c6267            CMP word ptr [RAX + 0xc],0x6762
00ea09c8  743c                    JZ 0x00ea0a06
00ea09ca  eb14                    JMP 0x00ea09e0
00ea09cc  48b9746f6f6c735f7265    MOV RCX,0x65725f736c6f6f74
00ea09d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea09df  90                      NOP
00ea09e0  4883fb0c                CMP RBX,0xc
00ea09e4  0f8512040000            JNZ 0x00ea0dfc
00ea09ea  483908                  CMP qword ptr [RAX],RCX
00ea09ed  0f8509040000            JNZ 0x00ea0dfc
00ea09f3  8178086d6f7665          CMP dword ptr [RAX + 0x8],0x65766f6d
00ea09fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00ea0a00  0f85f6030000            JNZ 0x00ea0dfc
00ea0a06  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0a0e  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0a16  e8056de7ff              CALL 0x00d17720
00ea0a1b  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00ea0a23  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00ea0a2b  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0a33  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0a3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea0a40  e81ba3e7ff              CALL 0x00d1ad60
00ea0a45  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00ea0a4d  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00ea0a55  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0a5d  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0a65  e8f6a8e7ff              CALL 0x00d1b360
00ea0a6a  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00ea0a72  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00ea0a7a  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0a82  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0a8a  e891a9e7ff              CALL 0x00d1b420
00ea0a8f  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00ea0a97  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00ea0a9c  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0aa4  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0aac  e82faae7ff              CALL 0x00d1b4e0
00ea0ab1  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00ea0ab9  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00ea0abe  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0ac6  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0ace  e8cdaae7ff              CALL 0x00d1b5a0
00ea0ad3  4889442468              MOV qword ptr [RSP + 0x68],RAX
00ea0ad8  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0ae0  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0ae8  e873abe7ff              CALL 0x00d1b660
00ea0aed  4889442460              MOV qword ptr [RSP + 0x60],RAX
00ea0af2  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0afa  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0b02  e819ace7ff              CALL 0x00d1b720
00ea0b07  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea0b0c  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0b14  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0b1c  0f1f4000                NOP dword ptr [RAX]
00ea0b20  e8bbace7ff              CALL 0x00d1b7e0
00ea0b25  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea0b2a  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0b32  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0b3a  e8e1abe7ff              CALL 0x00d1b720
00ea0b3f  4889442448              MOV qword ptr [RSP + 0x48],RAX
00ea0b44  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0b4c  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0b54  e847ade7ff              CALL 0x00d1b8a0
00ea0b59  4889442440              MOV qword ptr [RSP + 0x40],RAX
00ea0b5e  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0b66  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0b6e  e82da4e7ff              CALL 0x00d1afa0
00ea0b73  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00ea0b78  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00ea0b7d  4829d1                  SUB RCX,RDX
00ea0b80  488b1559a5c600          MOV RDX,qword ptr [0x01b0b0e0]
00ea0b87  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00ea0b8f  488dbc24e8000000        LEA RDI,[RSP + 0xe8]
00ea0b97  488d354aa5c600          LEA RSI,[0x1b0b0e8]
00ea0b9e  6690                    NOP
00ea0ba0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea0ba5  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea0baa  e8053b5dff              CALL 0x004746b4
00ea0baf  488b6d00                MOV RBP,qword ptr [RBP]
00ea0bb3  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00ea0bbb  48899424f0000000        MOV qword ptr [RSP + 0xf0],RDX
00ea0bc3  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00ea0bcb  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00ea0bd3  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00ea0bdb  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00ea0be3  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00ea0beb  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00ea0bf3  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00ea0bfb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00ea0c03  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00ea0c0b  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00ea0c13  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00ea0c1b  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00ea0c23  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00ea0c28  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00ea0c30  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00ea0c38  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00ea0c40  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00ea0c45  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00ea0c4d  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00ea0c52  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00ea0c5a  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea0c5f  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00ea0c67  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00ea0c6c  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00ea0c74  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00ea0c7c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea0c81  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00ea0c89  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00ea0c91  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00ea0c99  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00ea0c9e  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00ea0ca6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00ea0cae  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00ea0cb6  488d0563062000          LEA RAX,[0x10a1320]
00ea0cbd  488d9c24e0000000        LEA RBX,[RSP + 0xe0]
00ea0cc5  e8f6ed56ff              CALL 0x0040fac0
00ea0cca  4889c3                  MOV RBX,RAX
00ea0ccd  488d054c062000          LEA RAX,[0x10a1320]
00ea0cd4  e8870f68ff              CALL 0x00521c60
00ea0cd9  0f1f8000000000          NOP dword ptr [RAX]
00ea0ce0  4885ff                  TEST RDI,RDI
00ea0ce3  0f84b6000000            JZ 0x00ea0d9f
00ea0ce9  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00ea0ced  4889f0                  MOV RAX,RSI
00ea0cf0  ffd1                    CALL RCX
00ea0cf2  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00ea0cfa  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00ea0d02  488d0517b60a00          LEA RAX,[0xf4c320]
00ea0d09  e8721657ff              CALL 0x00412380
00ea0d0e  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00ea0d16  488d0da3970900          LEA RCX,[0xf3a4c0]
00ea0d1d  488908                  MOV qword ptr [RAX],RCX
00ea0d20  488d15d90cc500          LEA RDX,[0x1af1a00]
00ea0d27  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0d2b  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00ea0d33  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00ea0d3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea0d40  e8dbef56ff              CALL 0x0040fd20
00ea0d45  488d0d74970900          LEA RCX,[0xf3a4c0]
00ea0d4c  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00ea0d54  48894a10                MOV qword ptr [RDX + 0x10],RCX
00ea0d58  833d81883f0100          CMP dword ptr [0x022995e0],0x0
00ea0d5f  90                      NOP
00ea0d60  7410                    JZ 0x00ea0d72
00ea0d62  e8592f5dff              CALL 0x00473cc0
00ea0d67  498903                  MOV qword ptr [R11],RAX
00ea0d6a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00ea0d6e  4d894308                MOV qword ptr [R11 + 0x8],R8
00ea0d72  48894218                MOV qword ptr [RDX + 0x18],RAX
00ea0d76  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00ea0d7e  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00ea0d86  4889d1                  MOV RCX,RDX
00ea0d89  bf02000000              MOV EDI,0x2
00ea0d8e  4889fe                  MOV RSI,RDI
00ea0d91  e80ab1e7ff              CALL 0x00d1bea0
00ea0d96  4881c488010000          ADD RSP,0x188
00ea0d9d  5d                      POP RBP
00ea0d9e  c3                      RET
00ea0d9f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00ea0da4  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00ea0dac  488d0533122600          LEA RAX,[0x1101fe6]
00ea0db3  bb13000000              MOV EBX,0x13
00ea0db8  e803b3e7ff              CALL 0x00d1c0c0
00ea0dbd  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00ea0dc5  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00ea0dcd  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00ea0dd2  31c0                    XOR EAX,EAX
00ea0dd4  e8278a5bff              CALL 0x00459800
00ea0dd9  4889d9                  MOV RCX,RBX
00ea0ddc  31ff                    XOR EDI,EDI
00ea0dde  31f6                    XOR ESI,ESI
00ea0de0  4989f0                  MOV R8,RSI
00ea0de3  4889c3                  MOV RBX,RAX
00ea0de6  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00ea0dee  e82d13c3ff              CALL 0x00ad2120
00ea0df3  4881c488010000          ADD RSP,0x188
00ea0dfa  5d                      POP RBP
00ea0dfb  c3                      RET
00ea0dfc  4881c488010000          ADD RSP,0x188
00ea0e03  5d                      POP RBP
00ea0e04  c3                      RET
00ea0e05  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea0e0a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea0e0f  e8cc0f5dff              CALL 0x00471de0
00ea0e14  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea0e19  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea0e1e  6690                    NOP
00ea0e20  e9fbfaffff              JMP 0x00ea0920
