// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).InterventionAnswer
// function_id: FUNC-0xd4bd80
// entry: 0xd4bd80  body_end(excl): 0xd4cb24
// instructions: 608

00d4bd80  4c8da42430fdffff        LEA R12,[RSP + -0x2d0]
00d4bd88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4bd8c  0f86520d0000            JBE 0x00d4cae4
00d4bd92  55                      PUSH RBP
00d4bd93  4889e5                  MOV RBP,RSP
00d4bd96  4881ec48030000          SUB RSP,0x348
00d4bd9d  66440fd6bc2440030000    MOVQ qword ptr [RSP + 0x340],XMM15
00d4bda7  4889bc2478030000        MOV qword ptr [RSP + 0x378],RDI
00d4bdaf  4889b42480030000        MOV qword ptr [RSP + 0x380],RSI
00d4bdb7  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00d4bdbf  48899c2468030000        MOV qword ptr [RSP + 0x368],RBX
00d4bdc7  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4bdcc  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00d4bdd5  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d4bdde  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00d4bde7  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00d4bdf0  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d4bdf9  48c784245803000000000000  MOV qword ptr [RSP + 0x358],0x0
00d4be05  4889d8                  MOV RAX,RBX
00d4be08  4889cb                  MOV RBX,RCX
00d4be0b  e890e2fcff              CALL 0x00d1a0a0
00d4be10  488d0589932f00          LEA RAX,[0x10451a0]
00d4be17  e864656cff              CALL 0x00412380
00d4be1c  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d4be24  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00d4be2d  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d4be36  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d4be3f  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00d4be47  488d7fd0                LEA RDI,[RDI + -0x30]
00d4be4b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4be50  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4be55  e8da8472ff              CALL 0x00474334
00d4be5a  488b6d00                MOV RBP,qword ptr [RBP]
00d4be5e  488d8c24f0010000        LEA RCX,[RSP + 0x1f0]
00d4be66  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d4be6e  e88de770ff              CALL 0x0045a600
00d4be73  89842464010000          MOV dword ptr [RSP + 0x164],EAX
00d4be7a  90                      NOP
00d4be7b  488d053eeb2f00          LEA RAX,[0x104a9c0]
00d4be82  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d4be8a  488d0d2c303a00          LEA RCX,[0x10eeebd]
00d4be91  bf05000000              MOV EDI,0x5
00d4be96  e8c5bf6cff              CALL 0x00417e60
00d4be9b  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4be9f  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4bea3  48ffc3                  INC RBX
00d4bea6  488b10                  MOV RDX,qword ptr [RAX]
00d4bea9  4839d9                  CMP RCX,RBX
00d4beac  734d                    JNC 0x00d4befb
00d4beae  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d4beb6  4889d0                  MOV RAX,RDX
00d4beb9  bf01000000              MOV EDI,0x1
00d4bebe  488d35fbe51e00          LEA RSI,[0xf3a4c0]
00d4bec5  e8169870ff              CALL 0x004556e0
00d4beca  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4bed2  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4bed6  833d03d7540100          CMP dword ptr [0x022995e0],0x0
00d4bedd  7410                    JZ 0x00d4beef
00d4bedf  90                      NOP
00d4bee0  e8db7d72ff              CALL 0x00473cc0
00d4bee5  498903                  MOV qword ptr [R11],RAX
00d4bee8  488b0a                  MOV RCX,qword ptr [RDX]
00d4beeb  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4beef  488902                  MOV qword ptr [RDX],RAX
00d4bef2  4889c1                  MOV RCX,RAX
00d4bef5  4889d0                  MOV RAX,RDX
00d4bef8  4889ca                  MOV RDX,RCX
00d4befb  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4beff  488d4bff                LEA RCX,[RBX + -0x1]
00d4bf03  48c1e104                SHL RCX,0x4
00d4bf07  488bb42480030000        MOV RSI,qword ptr [RSP + 0x380]
00d4bf0f  4889740a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RSI
00d4bf14  833dc5d6540100          CMP dword ptr [0x022995e0],0x0
00d4bf1b  750a                    JNZ 0x00d4bf27
00d4bf1d  488bbc2478030000        MOV RDI,qword ptr [RSP + 0x378]
00d4bf25  eb18                    JMP 0x00d4bf3f
00d4bf27  e8947d72ff              CALL 0x00473cc0
00d4bf2c  488bbc2478030000        MOV RDI,qword ptr [RSP + 0x378]
00d4bf34  49893b                  MOV qword ptr [R11],RDI
00d4bf37  4c8b040a                MOV R8,qword ptr [RDX + RCX*0x1]
00d4bf3b  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4bf3f  48893c0a                MOV qword ptr [RDX + RCX*0x1],RDI
00d4bf43  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d4bf4b  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00d4bf53  e8c8b7fcff              CALL 0x00d17720
00d4bf58  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d4bf60  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d4bf65  488d0d1b973a00          LEA RCX,[0x10f5687]
00d4bf6c  bf08000000              MOV EDI,0x8
00d4bf71  488d0548ea2f00          LEA RAX,[0x104a9c0]
00d4bf78  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d4bf80  e8dbbe6cff              CALL 0x00417e60
00d4bf85  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4bf89  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4bf8d  48ffc3                  INC RBX
00d4bf90  488b10                  MOV RDX,qword ptr [RAX]
00d4bf93  4839d9                  CMP RCX,RBX
00d4bf96  734c                    JNC 0x00d4bfe4
00d4bf98  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d4bfa0  4889d0                  MOV RAX,RDX
00d4bfa3  bf01000000              MOV EDI,0x1
00d4bfa8  488d3511e51e00          LEA RSI,[0xf3a4c0]
00d4bfaf  e82c9770ff              CALL 0x004556e0
00d4bfb4  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00d4bfbc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4bfc0  833d19d6540100          CMP dword ptr [0x022995e0],0x0
00d4bfc7  740f                    JZ 0x00d4bfd8
00d4bfc9  e8f27c72ff              CALL 0x00473cc0
00d4bfce  498903                  MOV qword ptr [R11],RAX
00d4bfd1  488b32                  MOV RSI,qword ptr [RDX]
00d4bfd4  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4bfd8  488902                  MOV qword ptr [RDX],RAX
00d4bfdb  4889c1                  MOV RCX,RAX
00d4bfde  4889d0                  MOV RAX,RDX
00d4bfe1  4889ca                  MOV RDX,RCX
00d4bfe4  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4bfe8  488d73ff                LEA RSI,[RBX + -0x1]
00d4bfec  48c1e604                SHL RSI,0x4
00d4bff0  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d4bff5  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d4bffa  833ddfd5540100          CMP dword ptr [0x022995e0],0x0
00d4c001  750a                    JNZ 0x00d4c00d
00d4c003  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00d4c00b  eb18                    JMP 0x00d4c025
00d4c00d  e8ae7c72ff              CALL 0x00473cc0
00d4c012  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00d4c01a  4d8903                  MOV qword ptr [R11],R8
00d4c01d  4c8b0c16                MOV R9,qword ptr [RSI + RDX*0x1]
00d4c021  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d4c025  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d4c029  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d4c031  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00d4c039  488d0d73ff3b00          LEA RCX,[0x110bfb3]
00d4c040  bf1a000000              MOV EDI,0x1a
00d4c045  e816b7ffff              CALL 0x00d47760
00d4c04a  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d4c053  4889d9                  MOV RCX,RBX
00d4c056  488d3dbd703c00          LEA RDI,[0x111311a]
00d4c05d  be1f000000              MOV ESI,0x1f
00d4c062  4889c3                  MOV RBX,RAX
00d4c065  31c0                    XOR EAX,EAX
00d4c067  e814d470ff              CALL 0x00459480
00d4c06c  e8af3c6cff              CALL 0x0040fd20
00d4c071  488d1548e41e00          LEA RDX,[0xf3a4c0]
00d4c078  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d4c080  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d4c088  488d05c9cf3900          LEA RAX,[0x10e9058]
00d4c08f  bb02000000              MOV EBX,0x2
00d4c094  488d8c2448010000        LEA RCX,[RSP + 0x148]
00d4c09c  bf01000000              MOV EDI,0x1
00d4c0a1  4889fe                  MOV RSI,RDI
00d4c0a4  e817417bff              CALL 0x005001c0
00d4c0a9  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d4c0b1  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4c0b6  488d05af823b00          LEA RAX,[0x110436c]
00d4c0bd  bb14000000              MOV EBX,0x14
00d4c0c2  e859b4ffff              CALL 0x00d47520
00d4c0c7  488d1df2cc5401          LEA RBX,[0x2298dc0]
00d4c0ce  4889c1                  MOV RCX,RAX
00d4c0d1  488d05d846db00          LEA RAX,[0x1b007b0]
00d4c0d8  e883297fff              CALL 0x0053ea60
00d4c0dd  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00d4c0e5  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d4c0ea  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d4c0f2  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d4c0f7  488d35f9dd3900          LEA RSI,[0x10e9ef7]
00d4c0fe  41b804000000            MOV R8D,0x4
00d4c104  e837c1fbff              CALL 0x00d08240
00d4c109  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d4c111  488d842458010000        LEA RAX,[RSP + 0x158]
00d4c119  e8e22084ff              CALL 0x0058e200
00d4c11e  6690                    NOP
00d4c120  e8fb3b6cff              CALL 0x0040fd20
00d4c125  488d1d94e31e00          LEA RBX,[0xf3a4c0]
00d4c12c  4889c1                  MOV RCX,RAX
00d4c12f  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d4c137  e844c4fbff              CALL 0x00d08580
00d4c13c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d4c144  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d4c148  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4c14c  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d4c154  90                      NOP
00d4c155  90                      NOP
00d4c156  bb07000000              MOV EBX,0x7
00d4c15b  488d0544853a00          LEA RAX,[0x10f46a6]
00d4c162  e899519fff              CALL 0x00741300
00d4c167  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4c16f  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4c174  488d0585162000          LEA RAX,[0xf4d800]
00d4c17b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4c180  e8fb616cff              CALL 0x00412380
00d4c185  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d4c18d  48c7400835000000        MOV qword ptr [RAX + 0x8],0x35
00d4c195  488d1567013e00          LEA RDX,[0x112c303]
00d4c19c  488910                  MOV qword ptr [RAX],RDX
00d4c19f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d4c1a7  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d4c1af  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d4c1b4  488d05a5c72e00          LEA RAX,[0x1038960]
00d4c1bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4c1c0  e89bbc6cff              CALL 0x00417e60
00d4c1c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4c1cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4c1d5  833d04d4540100          CMP dword ptr [0x022995e0],0x0
00d4c1dc  750a                    JNZ 0x00d4c1e8
00d4c1de  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d4c1e6  eb17                    JMP 0x00d4c1ff
00d4c1e8  e8d37a72ff              CALL 0x00473cc0
00d4c1ed  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d4c1f5  49890b                  MOV qword ptr [R11],RCX
00d4c1f8  488b10                  MOV RDX,qword ptr [RAX]
00d4c1fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4c1ff  488908                  MOV qword ptr [RAX],RCX
00d4c202  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4c20a  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d4c20e  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4c212  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00d4c21a  90                      NOP
00d4c21b  90                      NOP
00d4c21c  488d057ad93a00          LEA RAX,[0x10f9b9d]
00d4c223  bb0c000000              MOV EBX,0xc
00d4c228  e8d3509fff              CALL 0x00741300
00d4c22d  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4c235  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4c23a  488d05bf152000          LEA RAX,[0xf4d800]
00d4c241  e83a616cff              CALL 0x00412380
00d4c246  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d4c24e  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d4c256  488d0d688e3c00          LEA RCX,[0x11150c5]
00d4c25d  488908                  MOV qword ptr [RAX],RCX
00d4c260  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d4c268  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d4c270  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d4c275  488d05e4c62e00          LEA RAX,[0x1038960]
00d4c27c  0f1f4000                NOP dword ptr [RAX]
00d4c280  e8dbbb6cff              CALL 0x00417e60
00d4c285  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4c28d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4c295  833d44d3540100          CMP dword ptr [0x022995e0],0x0
00d4c29c  750a                    JNZ 0x00d4c2a8
00d4c29e  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d4c2a6  eb17                    JMP 0x00d4c2bf
00d4c2a8  e8137a72ff              CALL 0x00473cc0
00d4c2ad  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d4c2b5  49890b                  MOV qword ptr [R11],RCX
00d4c2b8  488b10                  MOV RDX,qword ptr [RAX]
00d4c2bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4c2bf  488908                  MOV qword ptr [RAX],RCX
00d4c2c2  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d4c2ca  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00d4c2d2  e809e9fcff              CALL 0x00d1abe0
00d4c2d7  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d4c2dc  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d4c2e4  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4c2ec  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d4c2f0  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4c2f4  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d4c2fc  90                      NOP
00d4c2fd  488d0505fb3a00          LEA RAX,[0x10fbe09]
00d4c304  bb0e000000              MOV EBX,0xe
00d4c309  e8f24f9fff              CALL 0x00741300
00d4c30e  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4c316  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4c31b  488d05de142000          LEA RAX,[0xf4d800]
00d4c322  e859606cff              CALL 0x00412380
00d4c327  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d4c32c  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4c330  833da9d2540100          CMP dword ptr [0x022995e0],0x0
00d4c337  750a                    JNZ 0x00d4c343
00d4c339  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4c341  eb10                    JMP 0x00d4c353
00d4c343  e8587972ff              CALL 0x00473ca0
00d4c348  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4c350  498913                  MOV qword ptr [R11],RDX
00d4c353  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d4c35b  488910                  MOV qword ptr [RAX],RDX
00d4c35e  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4c366  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d4c36e  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d4c373  488d05e6c52e00          LEA RAX,[0x1038960]
00d4c37a  e8e1ba6cff              CALL 0x00417e60
00d4c37f  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4c387  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4c38f  833d4ad2540100          CMP dword ptr [0x022995e0],0x0
00d4c396  750a                    JNZ 0x00d4c3a2
00d4c398  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d4c3a0  eb17                    JMP 0x00d4c3b9
00d4c3a2  e8197972ff              CALL 0x00473cc0
00d4c3a7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d4c3af  49890b                  MOV qword ptr [R11],RCX
00d4c3b2  488b10                  MOV RDX,qword ptr [RAX]
00d4c3b5  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4c3b9  488908                  MOV qword ptr [RAX],RCX
00d4c3bc  488b0d0d634f01          MOV RCX,qword ptr [0x022426d0]
00d4c3c3  488b150e634f01          MOV RDX,qword ptr [0x022426d8]
00d4c3ca  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d4c3d2  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d4c3d6  833d03d2540100          CMP dword ptr [0x022995e0],0x0
00d4c3dd  7411                    JZ 0x00d4c3f0
00d4c3df  90                      NOP
00d4c3e0  e8db7872ff              CALL 0x00473cc0
00d4c3e5  498913                  MOV qword ptr [R11],RDX
00d4c3e8  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d4c3ec  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4c3f0  48895360                MOV qword ptr [RBX + 0x60],RDX
00d4c3f4  48c78424c800000000000000  MOV qword ptr [RSP + 0xc8],0x0
00d4c400  488d05d9db2800          LEA RAX,[0xfd9fe0]
00d4c407  e8745f6cff              CALL 0x00412380
00d4c40c  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4c414  488d0da593fdff          LEA RCX,[0xd257c0]
00d4c41b  488908                  MOV qword ptr [RAX],RCX
00d4c41e  488d05db6c2a00          LEA RAX,[0xff3100]
00d4c425  e8565f6cff              CALL 0x00412380
00d4c42a  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00d4c432  488d0de16c3c00          LEA RCX,[0x111311a]
00d4c439  488908                  MOV qword ptr [RAX],RCX
00d4c43c  48c7401813000000        MOV qword ptr [RAX + 0x18],0x13
00d4c444  488d0dd1683b00          LEA RCX,[0x1102d1c]
00d4c44b  48894810                MOV qword ptr [RAX + 0x10],RCX
00d4c44f  833d8ad1540100          CMP dword ptr [0x022995e0],0x0
00d4c456  750a                    JNZ 0x00d4c462
00d4c458  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4c460  eb18                    JMP 0x00d4c47a
00d4c462  e8597872ff              CALL 0x00473cc0
00d4c467  498903                  MOV qword ptr [R11],RAX
00d4c46a  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4c472  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d4c476  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4c47a  48894208                MOV qword ptr [RDX + 0x8],RAX
00d4c47e  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d4c486  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d4c48e  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d4c495  4c8d4301                LEA R8,[RBX + 0x1]
00d4c499  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d4c4a0  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d4c4a7  4c39c1                  CMP RCX,R8
00d4c4aa  7321                    JNC 0x00d4c4cd
00d4c4ac  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4c4b1  4c89c3                  MOV RBX,R8
00d4c4b4  bf01000000              MOV EDI,0x1
00d4c4b9  488d3560832300          LEA RSI,[0xf84820]
00d4c4c0  e81b9270ff              CALL 0x004556e0
00d4c4c5  4989d8                  MOV R8,RBX
00d4c4c8  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d4c4cd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d4c4d5  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d4c4da  4c89442470              MOV qword ptr [RSP + 0x70],R8
00d4c4df  4889da                  MOV RDX,RBX
00d4c4e2  4829cb                  SUB RBX,RCX
00d4c4e5  4929d0                  SUB R8,RDX
00d4c4e8  48c1e203                SHL RDX,0x3
00d4c4ec  48c1fb3f                SAR RBX,0x3f
00d4c4f0  4821da                  AND RDX,RBX
00d4c4f3  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d4c4f7  488dbc24c8000000        LEA RDI,[RSP + 0xc8]
00d4c4ff  be01000000              MOV ESI,0x1
00d4c504  488d0515832300          LEA RAX,[0xf84820]
00d4c50b  4c89c1                  MOV RCX,R8
00d4c50e  e84dc76cff              CALL 0x00418c60
00d4c513  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d4c518  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d4c520  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d4c527  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d4c52c  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d4c533  833da6d0540100          CMP dword ptr [0x022995e0],0x0
00d4c53a  750a                    JNZ 0x00d4c546
00d4c53c  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4c544  eb1b                    JMP 0x00d4c561
00d4c546  e8757772ff              CALL 0x00473cc0
00d4c54b  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4c553  49890b                  MOV qword ptr [R11],RCX
00d4c556  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d4c55d  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4c561  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d4c568  e8f3dffbff              CALL 0x00d0a560
00d4c56d  4885ff                  TEST RDI,RDI
00d4c570  0f84b7010000            JZ 0x00d4c72d
00d4c576  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d4c57e  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d4c583  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4c587  4889f0                  MOV RAX,RSI
00d4c58a  ffd1                    CALL RCX
00d4c58c  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4c594  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4c599  488d05e02e2000          LEA RAX,[0xf4f480]
00d4c5a0  e8db5d6cff              CALL 0x00412380
00d4c5a5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4c5ad  488d0d0cdf1e00          LEA RCX,[0xf3a4c0]
00d4c5b4  488908                  MOV qword ptr [RAX],RCX
00d4c5b7  488d15a293da00          LEA RDX,[0x1af5960]
00d4c5be  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4c5c2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d4c5c7  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d4c5cf  e84c376cff              CALL 0x0040fd20
00d4c5d4  488d0de5de1e00          LEA RCX,[0xf3a4c0]
00d4c5db  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d4c5e3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4c5e7  833df2cf540100          CMP dword ptr [0x022995e0],0x0
00d4c5ee  7410                    JZ 0x00d4c600
00d4c5f0  e8cb7672ff              CALL 0x00473cc0
00d4c5f5  498903                  MOV qword ptr [R11],RAX
00d4c5f8  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4c5fc  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4c600  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4c604  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00d4c60c  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00d4c614  e807376cff              CALL 0x0040fd20
00d4c619  488d0da0de1e00          LEA RCX,[0xf3a4c0]
00d4c620  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d4c628  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4c62c  833dadcf540100          CMP dword ptr [0x022995e0],0x0
00d4c633  7410                    JZ 0x00d4c645
00d4c635  e8867672ff              CALL 0x00473cc0
00d4c63a  498903                  MOV qword ptr [R11],RAX
00d4c63d  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4c641  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4c645  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4c649  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d4c651  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00d4c659  4889d1                  MOV RCX,RDX
00d4c65c  bf03000000              MOV EDI,0x3
00d4c661  4889fe                  MOV RSI,RDI
00d4c664  e837f8fcff              CALL 0x00d1bea0
00d4c669  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d4c671  4c8b02                  MOV R8,qword ptr [RDX]
00d4c674  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00d4c67c  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00d4c680  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d4c688  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00d4c68c  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d4c694  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00d4c698  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d4c6a0  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d4c6a5  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d4c6ad  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d4c6b5  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d4c6bd  48c7842458030000b6270000  MOV qword ptr [RSP + 0x358],0x27b6
00d4c6c9  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4c6ce  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00d4c6d6  4c8b02                  MOV R8,qword ptr [RDX]
00d4c6d9  41ffd0                  CALL R8
00d4c6dc  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d4c6e4  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d4c6ec  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00d4c6f4  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d4c6fc  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d4c704  488bbc24d0010000        MOV RDI,qword ptr [RSP + 0x1d0]
00d4c70c  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00d4c714  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00d4c71c  4c8b8c24e8010000        MOV R9,qword ptr [RSP + 0x1e8]
00d4c724  4881c448030000          ADD RSP,0x348
00d4c72b  5d                      POP RBP
00d4c72c  c3                      RET
00d4c72d  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d4c735  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d4c73a  488d3d9f0b1d00          LEA RDI,[0xf1d2e0]
00d4c741  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00d4c749  e8b2ec7cff              CALL 0x0051b400
00d4c74e  4885c0                  TEST RAX,RAX
00d4c751  0f84b7010000            JZ 0x00d4c90e
00d4c757  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d4c75f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d4c764  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d4c768  4889d8                  MOV RAX,RBX
00d4c76b  ffd1                    CALL RCX
00d4c76d  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4c775  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4c77a  488d05ff2c2000          LEA RAX,[0xf4f480]
00d4c781  e8fa5b6cff              CALL 0x00412380
00d4c786  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d4c78e  488d0d2bdd1e00          LEA RCX,[0xf3a4c0]
00d4c795  488908                  MOV qword ptr [RAX],RCX
00d4c798  488d15d191da00          LEA RDX,[0x1af5970]
00d4c79f  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4c7a3  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d4c7a8  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d4c7b0  e86b356cff              CALL 0x0040fd20
00d4c7b5  488d0d04dd1e00          LEA RCX,[0xf3a4c0]
00d4c7bc  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d4c7c4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4c7c8  833d11ce540100          CMP dword ptr [0x022995e0],0x0
00d4c7cf  7410                    JZ 0x00d4c7e1
00d4c7d1  e8ea7472ff              CALL 0x00473cc0
00d4c7d6  498903                  MOV qword ptr [R11],RAX
00d4c7d9  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4c7dd  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4c7e1  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4c7e5  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00d4c7ed  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00d4c7f5  e826356cff              CALL 0x0040fd20
00d4c7fa  488d0dbfdc1e00          LEA RCX,[0xf3a4c0]
00d4c801  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d4c809  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4c80d  833dcccd540100          CMP dword ptr [0x022995e0],0x0
00d4c814  7410                    JZ 0x00d4c826
00d4c816  e8a57472ff              CALL 0x00473cc0
00d4c81b  498903                  MOV qword ptr [R11],RAX
00d4c81e  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4c822  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4c826  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4c82a  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d4c832  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00d4c83a  4889d1                  MOV RCX,RDX
00d4c83d  bf03000000              MOV EDI,0x3
00d4c842  4889fe                  MOV RSI,RDI
00d4c845  e856f6fcff              CALL 0x00d1bea0
00d4c84a  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d4c852  4c8b02                  MOV R8,qword ptr [RDX]
00d4c855  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00d4c85d  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00d4c861  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d4c869  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00d4c86d  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d4c875  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00d4c879  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d4c881  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d4c886  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d4c88e  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d4c896  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d4c89e  48c7842458030000b7270000  MOV qword ptr [RSP + 0x358],0x27b7
00d4c8aa  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4c8af  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00d4c8b7  4c8b02                  MOV R8,qword ptr [RDX]
00d4c8ba  41ffd0                  CALL R8
00d4c8bd  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d4c8c5  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d4c8cd  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d4c8d5  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00d4c8dd  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d4c8e5  488bbc24d0010000        MOV RDI,qword ptr [RSP + 0x1d0]
00d4c8ed  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00d4c8f5  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00d4c8fd  4c8b8c24e8010000        MOV R9,qword ptr [RSP + 0x1e8]
00d4c905  4881c448030000          ADD RSP,0x348
00d4c90c  5d                      POP RBP
00d4c90d  c3                      RET
00d4c90e  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d4c916  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00d4c91e  6690                    NOP
00d4c920  e83bf0fcff              CALL 0x00d1b960
00d4c925  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d4c92d  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00d4c936  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d4c93f  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00d4c948  488d0d71db1e00          LEA RCX,[0xf3a4c0]
00d4c94f  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d4c957  488d152290da00          LEA RDX,[0x1af5980]
00d4c95e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00d4c966  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00d4c96e  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00d4c976  e8a5336cff              CALL 0x0040fd20
00d4c97b  488d0d3edb1e00          LEA RCX,[0xf3a4c0]
00d4c982  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d4c98a  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00d4c992  31c0                    XOR EAX,EAX
00d4c994  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4c99c  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d4c9a1  e85ace70ff              CALL 0x00459800
00d4c9a6  e875336cff              CALL 0x0040fd20
00d4c9ab  488d0d0edb1e00          LEA RCX,[0xf3a4c0]
00d4c9b2  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00d4c9ba  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00d4c9c2  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d4c9ca  488d9c2488010000        LEA RBX,[RSP + 0x188]
00d4c9d2  b903000000              MOV ECX,0x3
00d4c9d7  4889cf                  MOV RDI,RCX
00d4c9da  e8617fd8ff              CALL 0x00ad4940
00d4c9df  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d4c9e7  488b11                  MOV RDX,qword ptr [RCX]
00d4c9ea  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00d4c9f2  0f104108                MOVUPS XMM0,xmmword ptr [RCX + 0x8]
00d4c9f6  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d4c9fe  0f104118                MOVUPS XMM0,xmmword ptr [RCX + 0x18]
00d4ca02  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d4ca0a  0f104128                MOVUPS XMM0,xmmword ptr [RCX + 0x28]
00d4ca0e  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d4ca16  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d4ca1f  48c784245803000000000000  MOV qword ptr [RSP + 0x358],0x0
00d4ca2b  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4ca30  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00d4ca38  488b0a                  MOV RCX,qword ptr [RDX]
00d4ca3b  ffd1                    CALL RCX
00d4ca3d  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d4ca45  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d4ca4d  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d4ca55  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00d4ca5d  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d4ca65  488bbc24d0010000        MOV RDI,qword ptr [RSP + 0x1d0]
00d4ca6d  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00d4ca75  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00d4ca7d  4c8b8c24e8010000        MOV R9,qword ptr [RSP + 0x1e8]
00d4ca85  4881c448030000          ADD RSP,0x348
00d4ca8c  5d                      POP RBP
00d4ca8d  c3                      RET
00d4cae4  4889442410              MOV qword ptr [RSP + 0x10],RAX
00d4cae9  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00d4caee  48894c2420              MOV qword ptr [RSP + 0x20],RCX
00d4caf3  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00d4caf8  4889742430              MOV qword ptr [RSP + 0x30],RSI
00d4cafd  0f1f00                  NOP dword ptr [RAX]
00d4cb00  e8db5272ff              CALL 0x00471de0
00d4cb05  488b442410              MOV RAX,qword ptr [RSP + 0x10]
00d4cb0a  488b5c2418              MOV RBX,qword ptr [RSP + 0x18]
00d4cb0f  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d4cb14  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00d4cb19  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d4cb1e  6690                    NOP
00d4cb20  e95bf2ffff              JMP 0x00d4bd80
