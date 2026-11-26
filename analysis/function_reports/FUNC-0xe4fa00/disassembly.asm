// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSR.func1
// function_id: FUNC-0xe4fa00
// entry: 0xe4fa00  body_end(excl): 0xe5024a
// instructions: 384

00e4fa00  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4fa08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4fa0c  0f861b080000            JBE 0x00e5022d
00e4fa12  55                      PUSH RBP
00e4fa13  4889e5                  MOV RBP,RSP
00e4fa16  4881ec68010000          SUB RSP,0x168
00e4fa1d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4fa25  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4fa2d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4fa34  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4fa38  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4fa40  4889d8                  MOV RAX,RBX
00e4fa43  ffd1                    CALL RCX
00e4fa45  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4fa4a  7508                    JNZ 0x00e4fa54
00e4fa4c  31c9                    XOR ECX,ECX
00e4fa4e  31db                    XOR EBX,EBX
00e4fa50  31c0                    XOR EAX,EAX
00e4fa52  eb42                    JMP 0x00e4fa96
00e4fa54  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4fa5c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4fa63  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fa6b  ffd2                    CALL RDX
00e4fa6d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4fa71  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4fa75  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4fa7d  488d051c601500          LEA RAX,[0xfa5aa0]
00e4fa84  e8f7035cff              CALL 0x0040fe80
00e4fa89  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4fa91  e88a2063ff              CALL 0x00481b20
00e4fa96  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4fa9b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4faa0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4faa8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4fab0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4fab7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fabf  90                      NOP
00e4fac0  ffd6                    CALL RSI
00e4fac2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4faca  488d050fad1b00          LEA RAX,[0x100a7e0]
00e4fad1  e8aa285cff              CALL 0x00412380
00e4fad6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4fadb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4fadf  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4fae4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4fae8  833df19a440100          CMP dword ptr [0x022995e0],0x0
00e4faef  750f                    JNZ 0x00e4fb00
00e4faf1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4faf9  eb15                    JMP 0x00e4fb10
00e4fb00  e89b4162ff              CALL 0x00473ca0
00e4fb05  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4fb0d  498933                  MOV qword ptr [R11],RSI
00e4fb10  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4fb18  488930                  MOV qword ptr [RAX],RSI
00e4fb1b  488d1d7e6fca00          LEA RBX,[0x1af6aa0]
00e4fb22  4889c1                  MOV RCX,RAX
00e4fb25  488d0574641500          LEA RAX,[0xfa5fa0]
00e4fb2c  e84f045cff              CALL 0x0040ff80
00e4fb31  4885c0                  TEST RAX,RAX
00e4fb34  7445                    JZ 0x00e4fb7b
00e4fb36  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4fb3f  488d0d5a6fca00          LEA RCX,[0x1af6aa0]
00e4fb46  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4fb4e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4fb56  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4fb5e  488d057ba31b00          LEA RAX,[0x1009ee0]
00e4fb65  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4fb6d  e84eff5bff              CALL 0x0040fac0
00e4fb72  488d0d1fb8ca00          LEA RCX,[0x1afb398]
00e4fb79  eb43                    JMP 0x00e4fbbe
00e4fb7b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4fb84  488d0d156fca00          LEA RCX,[0x1af6aa0]
00e4fb8b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4fb93  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4fb9b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4fba3  488d05d6ce1a00          LEA RAX,[0xffca80]
00e4fbaa  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4fbb2  e809ff5bff              CALL 0x0040fac0
00e4fbb7  488d0d02b8ca00          LEA RCX,[0x1afb3c0]
00e4fbbe  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4fbc6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4fbca  833d0f9a440100          CMP dword ptr [0x022995e0],0x0
00e4fbd1  7410                    JZ 0x00e4fbe3
00e4fbd3  e8e84062ff              CALL 0x00473cc0
00e4fbd8  498903                  MOV qword ptr [R11],RAX
00e4fbdb  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4fbdf  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4fbe3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4fbe7  488d05b27f2400          LEA RAX,[0x1097ba0]
00e4fbee  e88d275cff              CALL 0x00412380
00e4fbf3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4fbfb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4fc03  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4fc0a  488d1d0f620c00          LEA RBX,[0xf15e20]
00e4fc11  4889c6                  MOV RSI,RAX
00e4fc14  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fc1c  4889f1                  MOV RCX,RSI
00e4fc1f  90                      NOP
00e4fc20  ffd2                    CALL RDX
00e4fc22  4885c0                  TEST RAX,RAX
00e4fc25  0f84b9020000            JZ 0x00e4fee4
00e4fc2b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4fc2f  4889d8                  MOV RAX,RBX
00e4fc32  ffd1                    CALL RCX
00e4fc34  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4fc3c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4fc44  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4fc4c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4fc53  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fc5b  ffd2                    CALL RDX
00e4fc5d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4fc65  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4fc6a  488d05afc60f00          LEA RAX,[0xf4c320]
00e4fc71  e80a275cff              CALL 0x00412380
00e4fc76  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4fc7e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4fc86  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4fc8e  e88d005cff              CALL 0x0040fd20
00e4fc93  488d0d26a80e00          LEA RCX,[0xf3a4c0]
00e4fc9a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4fca2  48890a                  MOV qword ptr [RDX],RCX
00e4fca5  833d3499440100          CMP dword ptr [0x022995e0],0x0
00e4fcac  7410                    JZ 0x00e4fcbe
00e4fcae  e80d4062ff              CALL 0x00473cc0
00e4fcb3  498903                  MOV qword ptr [R11],RAX
00e4fcb6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4fcba  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4fcbe  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4fcc2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4fcca  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4fccf  e84c005cff              CALL 0x0040fd20
00e4fcd4  488d0de5a70e00          LEA RCX,[0xf3a4c0]
00e4fcdb  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4fce3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4fce7  833df298440100          CMP dword ptr [0x022995e0],0x0
00e4fcee  7410                    JZ 0x00e4fd00
00e4fcf0  e8cb3f62ff              CALL 0x00473cc0
00e4fcf5  498903                  MOV qword ptr [R11],RAX
00e4fcf8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4fcfc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4fd00  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4fd04  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4fd0c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4fd14  4889d1                  MOV RCX,RDX
00e4fd17  bf02000000              MOV EDI,0x2
00e4fd1c  4889fe                  MOV RSI,RDI
00e4fd1f  90                      NOP
00e4fd20  e87bc1ecff              CALL 0x00d1bea0
00e4fd25  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4fd2d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4fd34  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fd3c  41ffd0                  CALL R8
00e4fd3f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4fd43  4889d8                  MOV RAX,RBX
00e4fd46  ffd2                    CALL RDX
00e4fd48  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4fd50  90                      NOP
00e4fd51  bb0c000000              MOV EBX,0xc
00e4fd56  488d05409e2a00          LEA RAX,[0x10f9b9d]
00e4fd5d  0f1f00                  NOP dword ptr [RAX]
00e4fd60  e89b158fff              CALL 0x00741300
00e4fd65  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4fd6d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4fd75  488d0584da0f00          LEA RAX,[0xf4d800]
00e4fd7c  0f1f4000                NOP dword ptr [RAX]
00e4fd80  e8fb255cff              CALL 0x00412380
00e4fd85  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4fd8d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4fd95  488d1572252c00          LEA RDX,[0x111230e]
00e4fd9c  488910                  MOV qword ptr [RAX],RDX
00e4fd9f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4fda7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4fdaf  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4fdb7  488d05a28b1e00          LEA RAX,[0x1038960]
00e4fdbe  6690                    NOP
00e4fdc0  e89b805cff              CALL 0x00417e60
00e4fdc5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4fdcd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4fdd5  833d0498440100          CMP dword ptr [0x022995e0],0x0
00e4fddc  750a                    JNZ 0x00e4fde8
00e4fdde  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4fde6  eb17                    JMP 0x00e4fdff
00e4fde8  e8d33e62ff              CALL 0x00473cc0
00e4fded  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4fdf5  49890b                  MOV qword ptr [R11],RCX
00e4fdf8  488b10                  MOV RDX,qword ptr [RAX]
00e4fdfb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4fdff  488908                  MOV qword ptr [RAX],RCX
00e4fe02  b8e9030000              MOV EAX,0x3e9
00e4fe07  bb0a000000              MOV EBX,0xa
00e4fe0c  e84fd363ff              CALL 0x0048d160
00e4fe11  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4fe19  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4fe1e  488b0d73254101          MOV RCX,qword ptr [0x02262398]
00e4fe25  488d0594f41300          LEA RAX,[0xf8f2c0]
00e4fe2c  4889cb                  MOV RBX,RCX
00e4fe2f  b9e9030000              MOV ECX,0x3e9
00e4fe34  e807675cff              CALL 0x00416540
00e4fe39  488b18                  MOV RBX,qword ptr [RAX]
00e4fe3c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4fe40  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4fe49  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4fe52  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4fe5a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4fe62  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4fe67  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4fe6f  31c0                    XOR EAX,EAX
00e4fe71  488d3db8ddc900          LEA RDI,[0x1aedc30]
00e4fe78  be01000000              MOV ESI,0x1
00e4fe7d  4c8d05589b2c00          LEA R8,[0x11199dc]
00e4fe84  41b924000000            MOV R9D,0x24
00e4fe8a  e8919660ff              CALL 0x00459520
00e4fe8f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4fe97  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4fe9f  488d05fa761700          LEA RAX,[0xfc75a0]
00e4fea6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4feae  e80dfc5bff              CALL 0x0040fac0
00e4feb3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4febb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4febf  bb90010000              MOV EBX,0x190
00e4fec4  4889c7                  MOV RDI,RAX
00e4fec7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fecf  4889ca                  MOV RDX,RCX
00e4fed2  488d0dc7761700          LEA RCX,[0xfc75a0]
00e4fed9  ffd2                    CALL RDX
00e4fedb  4881c468010000          ADD RSP,0x168
00e4fee2  5d                      POP RBP
00e4fee3  c3                      RET
00e4fee4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4feec  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4fef3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4fefb  ffd2                    CALL RDX
00e4fefd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4ff05  488d05d4a81b00          LEA RAX,[0x100a7e0]
00e4ff0c  e86f245cff              CALL 0x00412380
00e4ff11  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4ff16  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4ff1a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4ff1f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4ff23  833db696440100          CMP dword ptr [0x022995e0],0x0
00e4ff2a  750a                    JNZ 0x00e4ff36
00e4ff2c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4ff34  eb10                    JMP 0x00e4ff46
00e4ff36  e8653d62ff              CALL 0x00473ca0
00e4ff3b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4ff43  498913                  MOV qword ptr [R11],RDX
00e4ff46  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4ff4e  488910                  MOV qword ptr [RAX],RDX
00e4ff51  488d1d486bca00          LEA RBX,[0x1af6aa0]
00e4ff58  4889c1                  MOV RCX,RAX
00e4ff5b  488d053e601500          LEA RAX,[0xfa5fa0]
00e4ff62  e819005cff              CALL 0x0040ff80
00e4ff67  4885c0                  TEST RAX,RAX
00e4ff6a  743c                    JZ 0x00e4ffa8
00e4ff6c  488d0d2d6bca00          LEA RCX,[0x1af6aa0]
00e4ff73  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4ff7b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4ff83  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4ff8b  488d054e9f1b00          LEA RAX,[0x1009ee0]
00e4ff92  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4ff9a  e821fb5bff              CALL 0x0040fac0
00e4ff9f  488d0df2b3ca00          LEA RCX,[0x1afb398]
00e4ffa6  eb3a                    JMP 0x00e4ffe2
00e4ffa8  488d0df16aca00          LEA RCX,[0x1af6aa0]
00e4ffaf  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4ffb7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4ffbf  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4ffc7  488d05b2ca1a00          LEA RAX,[0xffca80]
00e4ffce  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4ffd6  e8e5fa5bff              CALL 0x0040fac0
00e4ffdb  488d0ddeb3ca00          LEA RCX,[0x1afb3c0]
00e4ffe2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4ffea  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4ffee  833deb95440100          CMP dword ptr [0x022995e0],0x0
00e4fff5  7410                    JZ 0x00e50007
00e4fff7  e8c43c62ff              CALL 0x00473cc0
00e4fffc  498903                  MOV qword ptr [R11],RAX
00e4ffff  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e50003  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e50007  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5000b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e50014  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e5001c  488b3a                  MOV RDI,qword ptr [RDX]
00e5001f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e50023  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e5002b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e50033  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e5003b  4c8d442460              LEA R8,[RSP + 0x60]
00e50040  e87b9affff              CALL 0x00e49ac0
00e50045  483dc8000000            CMP RAX,0xc8
00e5004b  0f84d3010000            JZ 0x00e50224
00e50051  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e50056  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e5005e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e50063  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e50068  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e50070  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e50077  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5007f  90                      NOP
00e50080  ffd2                    CALL RDX
00e50082  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e50086  4889d8                  MOV RAX,RBX
00e50089  ffd1                    CALL RCX
00e5008b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e50093  90                      NOP
00e50094  bb0c000000              MOV EBX,0xc
00e50099  488d05fd9a2a00          LEA RAX,[0x10f9b9d]
00e500a0  e85b128fff              CALL 0x00741300
00e500a5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e500ad  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e500b5  488d0544d70f00          LEA RAX,[0xf4d800]
00e500bc  0f1f4000                NOP dword ptr [RAX]
00e500c0  e8bb225cff              CALL 0x00412380
00e500c5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e500cd  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e500d5  488d0d32222c00          LEA RCX,[0x111230e]
00e500dc  488908                  MOV qword ptr [RAX],RCX
00e500df  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e500e7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e500ef  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e500f7  488d0562881e00          LEA RAX,[0x1038960]
00e500fe  6690                    NOP
00e50100  e85b7d5cff              CALL 0x00417e60
00e50105  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5010d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e50115  833dc494440100          CMP dword ptr [0x022995e0],0x0
00e5011c  750a                    JNZ 0x00e50128
00e5011e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e50126  eb17                    JMP 0x00e5013f
00e50128  e8933b62ff              CALL 0x00473cc0
00e5012d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e50135  49890b                  MOV qword ptr [R11],RCX
00e50138  488b10                  MOV RDX,qword ptr [RAX]
00e5013b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5013f  488908                  MOV qword ptr [RAX],RCX
00e50142  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e50147  bb0a000000              MOV EBX,0xa
00e5014c  e80fd063ff              CALL 0x0048d160
00e50151  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e50159  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5015e  488b0d33224101          MOV RCX,qword ptr [0x02262398]
00e50165  488d0554f11300          LEA RAX,[0xf8f2c0]
00e5016c  4889cb                  MOV RBX,RCX
00e5016f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e50174  e8c7635cff              CALL 0x00416540
00e50179  488b18                  MOV RBX,qword ptr [RAX]
00e5017c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e50180  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e50189  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e50192  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5019a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e501a2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e501a7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e501af  31c0                    XOR EAX,EAX
00e501b1  488d3d78dac900          LEA RDI,[0x1aedc30]
00e501b8  be01000000              MOV ESI,0x1
00e501bd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e501c5  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e501ca  e8519360ff              CALL 0x00459520
00e501cf  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e501d7  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e501df  488d05ba731700          LEA RAX,[0xfc75a0]
00e501e6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e501ee  e8cdf85bff              CALL 0x0040fac0
00e501f3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e501fb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e501ff  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e50204  4889c7                  MOV RDI,RAX
00e50207  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5020f  4889ca                  MOV RDX,RCX
00e50212  488d0d87731700          LEA RCX,[0xfc75a0]
00e50219  ffd2                    CALL RDX
00e5021b  4881c468010000          ADD RSP,0x168
00e50222  5d                      POP RBP
00e50223  c3                      RET
00e50224  4881c468010000          ADD RSP,0x168
00e5022b  5d                      POP RBP
00e5022c  c3                      RET
00e5022d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e50232  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e50237  e8041b62ff              CALL 0x00471d40
00e5023c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e50241  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e50246  e9b5f7ffff              JMP 0x00e4fa00
