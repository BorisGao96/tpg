// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesStyleTransfer.func1
// function_id: FUNC-0xe4bbc0
// entry: 0xe4bbc0  body_end(excl): 0xe4c40a
// instructions: 384

00e4bbc0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4bbc8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4bbcc  0f861b080000            JBE 0x00e4c3ed
00e4bbd2  55                      PUSH RBP
00e4bbd3  4889e5                  MOV RBP,RSP
00e4bbd6  4881ec68010000          SUB RSP,0x168
00e4bbdd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4bbe5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4bbed  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4bbf4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4bbf8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4bc00  4889d8                  MOV RAX,RBX
00e4bc03  ffd1                    CALL RCX
00e4bc05  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4bc0a  7508                    JNZ 0x00e4bc14
00e4bc0c  31c9                    XOR ECX,ECX
00e4bc0e  31db                    XOR EBX,EBX
00e4bc10  31c0                    XOR EAX,EAX
00e4bc12  eb42                    JMP 0x00e4bc56
00e4bc14  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4bc1c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4bc23  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4bc2b  ffd2                    CALL RDX
00e4bc2d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4bc31  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4bc35  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4bc3d  488d055c9e1500          LEA RAX,[0xfa5aa0]
00e4bc44  e837425cff              CALL 0x0040fe80
00e4bc49  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4bc51  e8ca5e63ff              CALL 0x00481b20
00e4bc56  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4bc5b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4bc60  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4bc68  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4bc70  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4bc77  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4bc7f  90                      NOP
00e4bc80  ffd6                    CALL RSI
00e4bc82  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4bc8a  488d054feb1b00          LEA RAX,[0x100a7e0]
00e4bc91  e8ea665cff              CALL 0x00412380
00e4bc96  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4bc9b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4bc9f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4bca4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4bca8  833d31d9440100          CMP dword ptr [0x022995e0],0x0
00e4bcaf  750f                    JNZ 0x00e4bcc0
00e4bcb1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4bcb9  eb15                    JMP 0x00e4bcd0
00e4bcc0  e8db7f62ff              CALL 0x00473ca0
00e4bcc5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4bccd  498933                  MOV qword ptr [R11],RSI
00e4bcd0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4bcd8  488930                  MOV qword ptr [RAX],RSI
00e4bcdb  488d1dbeadca00          LEA RBX,[0x1af6aa0]
00e4bce2  4889c1                  MOV RCX,RAX
00e4bce5  488d05b4a21500          LEA RAX,[0xfa5fa0]
00e4bcec  e88f425cff              CALL 0x0040ff80
00e4bcf1  4885c0                  TEST RAX,RAX
00e4bcf4  7445                    JZ 0x00e4bd3b
00e4bcf6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4bcff  488d0d9aadca00          LEA RCX,[0x1af6aa0]
00e4bd06  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4bd0e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4bd16  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4bd1e  488d05bbe11b00          LEA RAX,[0x1009ee0]
00e4bd25  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4bd2d  e88e3d5cff              CALL 0x0040fac0
00e4bd32  488d0d5ff6ca00          LEA RCX,[0x1afb398]
00e4bd39  eb43                    JMP 0x00e4bd7e
00e4bd3b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4bd44  488d0d55adca00          LEA RCX,[0x1af6aa0]
00e4bd4b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4bd53  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4bd5b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4bd63  488d05160d1b00          LEA RAX,[0xffca80]
00e4bd6a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4bd72  e8493d5cff              CALL 0x0040fac0
00e4bd77  488d0d42f6ca00          LEA RCX,[0x1afb3c0]
00e4bd7e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4bd86  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4bd8a  833d4fd8440100          CMP dword ptr [0x022995e0],0x0
00e4bd91  7410                    JZ 0x00e4bda3
00e4bd93  e8287f62ff              CALL 0x00473cc0
00e4bd98  498903                  MOV qword ptr [R11],RAX
00e4bd9b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4bd9f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4bda3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4bda7  488d0552852200          LEA RAX,[0x1074300]
00e4bdae  e8cd655cff              CALL 0x00412380
00e4bdb3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4bdbb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4bdc3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4bdca  488d1d4fa10c00          LEA RBX,[0xf15f20]
00e4bdd1  4889c6                  MOV RSI,RAX
00e4bdd4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4bddc  4889f1                  MOV RCX,RSI
00e4bddf  90                      NOP
00e4bde0  ffd2                    CALL RDX
00e4bde2  4885c0                  TEST RAX,RAX
00e4bde5  0f84b9020000            JZ 0x00e4c0a4
00e4bdeb  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4bdef  4889d8                  MOV RAX,RBX
00e4bdf2  ffd1                    CALL RCX
00e4bdf4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4bdfc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4be04  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4be0c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4be13  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4be1b  ffd2                    CALL RDX
00e4be1d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4be25  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4be2a  488d05ef041000          LEA RAX,[0xf4c320]
00e4be31  e84a655cff              CALL 0x00412380
00e4be36  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4be3e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4be46  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4be4e  e8cd3e5cff              CALL 0x0040fd20
00e4be53  488d0d66e60e00          LEA RCX,[0xf3a4c0]
00e4be5a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4be62  48890a                  MOV qword ptr [RDX],RCX
00e4be65  833d74d7440100          CMP dword ptr [0x022995e0],0x0
00e4be6c  7410                    JZ 0x00e4be7e
00e4be6e  e84d7e62ff              CALL 0x00473cc0
00e4be73  498903                  MOV qword ptr [R11],RAX
00e4be76  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4be7a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4be7e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4be82  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4be8a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4be8f  e88c3e5cff              CALL 0x0040fd20
00e4be94  488d0d25e60e00          LEA RCX,[0xf3a4c0]
00e4be9b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4bea3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4bea7  833d32d7440100          CMP dword ptr [0x022995e0],0x0
00e4beae  7410                    JZ 0x00e4bec0
00e4beb0  e80b7e62ff              CALL 0x00473cc0
00e4beb5  498903                  MOV qword ptr [R11],RAX
00e4beb8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4bebc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4bec0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4bec4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4becc  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4bed4  4889d1                  MOV RCX,RDX
00e4bed7  bf02000000              MOV EDI,0x2
00e4bedc  4889fe                  MOV RSI,RDI
00e4bedf  90                      NOP
00e4bee0  e8bbffecff              CALL 0x00d1bea0
00e4bee5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4beed  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4bef4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4befc  41ffd0                  CALL R8
00e4beff  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4bf03  4889d8                  MOV RAX,RBX
00e4bf06  ffd2                    CALL RDX
00e4bf08  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4bf10  90                      NOP
00e4bf11  bb0c000000              MOV EBX,0xc
00e4bf16  488d0580dc2a00          LEA RAX,[0x10f9b9d]
00e4bf1d  0f1f00                  NOP dword ptr [RAX]
00e4bf20  e8db538fff              CALL 0x00741300
00e4bf25  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4bf2d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4bf35  488d05c4181000          LEA RAX,[0xf4d800]
00e4bf3c  0f1f4000                NOP dword ptr [RAX]
00e4bf40  e83b645cff              CALL 0x00412380
00e4bf45  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4bf4d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4bf55  488d15b2632c00          LEA RDX,[0x111230e]
00e4bf5c  488910                  MOV qword ptr [RAX],RDX
00e4bf5f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4bf67  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4bf6f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4bf77  488d05e2c91e00          LEA RAX,[0x1038960]
00e4bf7e  6690                    NOP
00e4bf80  e8dbbe5cff              CALL 0x00417e60
00e4bf85  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4bf8d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4bf95  833d44d6440100          CMP dword ptr [0x022995e0],0x0
00e4bf9c  750a                    JNZ 0x00e4bfa8
00e4bf9e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4bfa6  eb17                    JMP 0x00e4bfbf
00e4bfa8  e8137d62ff              CALL 0x00473cc0
00e4bfad  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4bfb5  49890b                  MOV qword ptr [R11],RCX
00e4bfb8  488b10                  MOV RDX,qword ptr [RAX]
00e4bfbb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4bfbf  488908                  MOV qword ptr [RAX],RCX
00e4bfc2  b8e9030000              MOV EAX,0x3e9
00e4bfc7  bb0a000000              MOV EBX,0xa
00e4bfcc  e88f1164ff              CALL 0x0048d160
00e4bfd1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4bfd9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4bfde  488b0db3634101          MOV RCX,qword ptr [0x02262398]
00e4bfe5  488d05d4321400          LEA RAX,[0xf8f2c0]
00e4bfec  4889cb                  MOV RBX,RCX
00e4bfef  b9e9030000              MOV ECX,0x3e9
00e4bff4  e847a55cff              CALL 0x00416540
00e4bff9  488b18                  MOV RBX,qword ptr [RAX]
00e4bffc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4c000  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4c009  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4c012  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4c01a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4c022  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4c027  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4c02f  31c0                    XOR EAX,EAX
00e4c031  488d3df81bca00          LEA RDI,[0x1aedc30]
00e4c038  be01000000              MOV ESI,0x1
00e4c03d  4c8d0598d92c00          LEA R8,[0x11199dc]
00e4c044  41b924000000            MOV R9D,0x24
00e4c04a  e8d1d460ff              CALL 0x00459520
00e4c04f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4c057  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4c05f  488d053ab51700          LEA RAX,[0xfc75a0]
00e4c066  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4c06e  e84d3a5cff              CALL 0x0040fac0
00e4c073  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c07b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4c07f  bb90010000              MOV EBX,0x190
00e4c084  4889c7                  MOV RDI,RAX
00e4c087  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c08f  4889ca                  MOV RDX,RCX
00e4c092  488d0d07b51700          LEA RCX,[0xfc75a0]
00e4c099  ffd2                    CALL RDX
00e4c09b  4881c468010000          ADD RSP,0x168
00e4c0a2  5d                      POP RBP
00e4c0a3  c3                      RET
00e4c0a4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c0ac  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4c0b3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c0bb  ffd2                    CALL RDX
00e4c0bd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4c0c5  488d0514e71b00          LEA RAX,[0x100a7e0]
00e4c0cc  e8af625cff              CALL 0x00412380
00e4c0d1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4c0d6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4c0da  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4c0df  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4c0e3  833df6d4440100          CMP dword ptr [0x022995e0],0x0
00e4c0ea  750a                    JNZ 0x00e4c0f6
00e4c0ec  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4c0f4  eb10                    JMP 0x00e4c106
00e4c0f6  e8a57b62ff              CALL 0x00473ca0
00e4c0fb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4c103  498913                  MOV qword ptr [R11],RDX
00e4c106  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4c10e  488910                  MOV qword ptr [RAX],RDX
00e4c111  488d1d88a9ca00          LEA RBX,[0x1af6aa0]
00e4c118  4889c1                  MOV RCX,RAX
00e4c11b  488d057e9e1500          LEA RAX,[0xfa5fa0]
00e4c122  e8593e5cff              CALL 0x0040ff80
00e4c127  4885c0                  TEST RAX,RAX
00e4c12a  743c                    JZ 0x00e4c168
00e4c12c  488d0d6da9ca00          LEA RCX,[0x1af6aa0]
00e4c133  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4c13b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4c143  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4c14b  488d058edd1b00          LEA RAX,[0x1009ee0]
00e4c152  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4c15a  e861395cff              CALL 0x0040fac0
00e4c15f  488d0d32f2ca00          LEA RCX,[0x1afb398]
00e4c166  eb3a                    JMP 0x00e4c1a2
00e4c168  488d0d31a9ca00          LEA RCX,[0x1af6aa0]
00e4c16f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4c177  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4c17f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4c187  488d05f2081b00          LEA RAX,[0xffca80]
00e4c18e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4c196  e825395cff              CALL 0x0040fac0
00e4c19b  488d0d1ef2ca00          LEA RCX,[0x1afb3c0]
00e4c1a2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4c1aa  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4c1ae  833d2bd4440100          CMP dword ptr [0x022995e0],0x0
00e4c1b5  7410                    JZ 0x00e4c1c7
00e4c1b7  e8047b62ff              CALL 0x00473cc0
00e4c1bc  498903                  MOV qword ptr [R11],RAX
00e4c1bf  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4c1c3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4c1c7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4c1cb  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4c1d4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4c1dc  488b3a                  MOV RDI,qword ptr [RDX]
00e4c1df  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4c1e3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4c1eb  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4c1f3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4c1fb  4c8d442460              LEA R8,[RSP + 0x60]
00e4c200  e8bbd8ffff              CALL 0x00e49ac0
00e4c205  483dc8000000            CMP RAX,0xc8
00e4c20b  0f84d3010000            JZ 0x00e4c3e4
00e4c211  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4c216  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4c21e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4c223  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4c228  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c230  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4c237  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c23f  90                      NOP
00e4c240  ffd2                    CALL RDX
00e4c242  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4c246  4889d8                  MOV RAX,RBX
00e4c249  ffd1                    CALL RCX
00e4c24b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4c253  90                      NOP
00e4c254  bb0c000000              MOV EBX,0xc
00e4c259  488d053dd92a00          LEA RAX,[0x10f9b9d]
00e4c260  e89b508fff              CALL 0x00741300
00e4c265  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4c26d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4c275  488d0584151000          LEA RAX,[0xf4d800]
00e4c27c  0f1f4000                NOP dword ptr [RAX]
00e4c280  e8fb605cff              CALL 0x00412380
00e4c285  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4c28d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4c295  488d0d72602c00          LEA RCX,[0x111230e]
00e4c29c  488908                  MOV qword ptr [RAX],RCX
00e4c29f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4c2a7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4c2af  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4c2b7  488d05a2c61e00          LEA RAX,[0x1038960]
00e4c2be  6690                    NOP
00e4c2c0  e89bbb5cff              CALL 0x00417e60
00e4c2c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4c2cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4c2d5  833d04d3440100          CMP dword ptr [0x022995e0],0x0
00e4c2dc  750a                    JNZ 0x00e4c2e8
00e4c2de  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4c2e6  eb17                    JMP 0x00e4c2ff
00e4c2e8  e8d37962ff              CALL 0x00473cc0
00e4c2ed  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4c2f5  49890b                  MOV qword ptr [R11],RCX
00e4c2f8  488b10                  MOV RDX,qword ptr [RAX]
00e4c2fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4c2ff  488908                  MOV qword ptr [RAX],RCX
00e4c302  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4c307  bb0a000000              MOV EBX,0xa
00e4c30c  e84f0e64ff              CALL 0x0048d160
00e4c311  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4c319  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4c31e  488b0d73604101          MOV RCX,qword ptr [0x02262398]
00e4c325  488d05942f1400          LEA RAX,[0xf8f2c0]
00e4c32c  4889cb                  MOV RBX,RCX
00e4c32f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4c334  e807a25cff              CALL 0x00416540
00e4c339  488b18                  MOV RBX,qword ptr [RAX]
00e4c33c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4c340  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4c349  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4c352  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4c35a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4c362  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4c367  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4c36f  31c0                    XOR EAX,EAX
00e4c371  488d3db818ca00          LEA RDI,[0x1aedc30]
00e4c378  be01000000              MOV ESI,0x1
00e4c37d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4c385  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4c38a  e891d160ff              CALL 0x00459520
00e4c38f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4c397  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4c39f  488d05fab11700          LEA RAX,[0xfc75a0]
00e4c3a6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4c3ae  e80d375cff              CALL 0x0040fac0
00e4c3b3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c3bb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4c3bf  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4c3c4  4889c7                  MOV RDI,RAX
00e4c3c7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c3cf  4889ca                  MOV RDX,RCX
00e4c3d2  488d0dc7b11700          LEA RCX,[0xfc75a0]
00e4c3d9  ffd2                    CALL RDX
00e4c3db  4881c468010000          ADD RSP,0x168
00e4c3e2  5d                      POP RBP
00e4c3e3  c3                      RET
00e4c3e4  4881c468010000          ADD RSP,0x168
00e4c3eb  5d                      POP RBP
00e4c3ec  c3                      RET
00e4c3ed  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4c3f2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4c3f7  e8445962ff              CALL 0x00471d40
00e4c3fc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4c401  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4c406  e9b5f7ffff              JMP 0x00e4bbc0
