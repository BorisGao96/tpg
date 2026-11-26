// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesIDPicture.func1
// function_id: FUNC-0xe4e820
// entry: 0xe4e820  body_end(excl): 0xe4f06a
// instructions: 384

00e4e820  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4e828  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4e82c  0f861b080000            JBE 0x00e4f04d
00e4e832  55                      PUSH RBP
00e4e833  4889e5                  MOV RBP,RSP
00e4e836  4881ec68010000          SUB RSP,0x168
00e4e83d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4e845  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4e84d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4e854  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4e858  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4e860  4889d8                  MOV RAX,RBX
00e4e863  ffd1                    CALL RCX
00e4e865  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4e86a  7508                    JNZ 0x00e4e874
00e4e86c  31c9                    XOR ECX,ECX
00e4e86e  31db                    XOR EBX,EBX
00e4e870  31c0                    XOR EAX,EAX
00e4e872  eb42                    JMP 0x00e4e8b6
00e4e874  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4e87c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4e883  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e88b  ffd2                    CALL RDX
00e4e88d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4e891  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4e895  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4e89d  488d05fc711500          LEA RAX,[0xfa5aa0]
00e4e8a4  e8d7155cff              CALL 0x0040fe80
00e4e8a9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4e8b1  e86a3263ff              CALL 0x00481b20
00e4e8b6  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4e8bb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4e8c0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4e8c8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4e8d0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4e8d7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4e8df  90                      NOP
00e4e8e0  ffd6                    CALL RSI
00e4e8e2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4e8ea  488d05efbe1b00          LEA RAX,[0x100a7e0]
00e4e8f1  e88a3a5cff              CALL 0x00412380
00e4e8f6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4e8fb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4e8ff  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4e904  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4e908  833dd1ac440100          CMP dword ptr [0x022995e0],0x0
00e4e90f  750f                    JNZ 0x00e4e920
00e4e911  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4e919  eb15                    JMP 0x00e4e930
00e4e920  e87b5362ff              CALL 0x00473ca0
00e4e925  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4e92d  498933                  MOV qword ptr [R11],RSI
00e4e930  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4e938  488930                  MOV qword ptr [RAX],RSI
00e4e93b  488d1d5e81ca00          LEA RBX,[0x1af6aa0]
00e4e942  4889c1                  MOV RCX,RAX
00e4e945  488d0554761500          LEA RAX,[0xfa5fa0]
00e4e94c  e82f165cff              CALL 0x0040ff80
00e4e951  4885c0                  TEST RAX,RAX
00e4e954  7445                    JZ 0x00e4e99b
00e4e956  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4e95f  488d0d3a81ca00          LEA RCX,[0x1af6aa0]
00e4e966  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4e96e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4e976  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4e97e  488d055bb51b00          LEA RAX,[0x1009ee0]
00e4e985  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4e98d  e82e115cff              CALL 0x0040fac0
00e4e992  488d0dffc9ca00          LEA RCX,[0x1afb398]
00e4e999  eb43                    JMP 0x00e4e9de
00e4e99b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4e9a4  488d0df580ca00          LEA RCX,[0x1af6aa0]
00e4e9ab  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4e9b3  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4e9bb  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4e9c3  488d05b6e01a00          LEA RAX,[0xffca80]
00e4e9ca  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4e9d2  e8e9105cff              CALL 0x0040fac0
00e4e9d7  488d0de2c9ca00          LEA RCX,[0x1afb3c0]
00e4e9de  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4e9e6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4e9ea  833defab440100          CMP dword ptr [0x022995e0],0x0
00e4e9f1  7410                    JZ 0x00e4ea03
00e4e9f3  e8c85262ff              CALL 0x00473cc0
00e4e9f8  498903                  MOV qword ptr [R11],RAX
00e4e9fb  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4e9ff  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4ea03  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4ea07  488d0592f12400          LEA RAX,[0x109dba0]
00e4ea0e  e86d395cff              CALL 0x00412380
00e4ea13  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4ea1b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4ea23  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4ea2a  488d1d6f720c00          LEA RBX,[0xf15ca0]
00e4ea31  4889c6                  MOV RSI,RAX
00e4ea34  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ea3c  4889f1                  MOV RCX,RSI
00e4ea3f  90                      NOP
00e4ea40  ffd2                    CALL RDX
00e4ea42  4885c0                  TEST RAX,RAX
00e4ea45  0f84b9020000            JZ 0x00e4ed04
00e4ea4b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4ea4f  4889d8                  MOV RAX,RBX
00e4ea52  ffd1                    CALL RCX
00e4ea54  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4ea5c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4ea64  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4ea6c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4ea73  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ea7b  ffd2                    CALL RDX
00e4ea7d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4ea85  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4ea8a  488d058fd80f00          LEA RAX,[0xf4c320]
00e4ea91  e8ea385cff              CALL 0x00412380
00e4ea96  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4ea9e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4eaa6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4eaae  e86d125cff              CALL 0x0040fd20
00e4eab3  488d0d06ba0e00          LEA RCX,[0xf3a4c0]
00e4eaba  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4eac2  48890a                  MOV qword ptr [RDX],RCX
00e4eac5  833d14ab440100          CMP dword ptr [0x022995e0],0x0
00e4eacc  7410                    JZ 0x00e4eade
00e4eace  e8ed5162ff              CALL 0x00473cc0
00e4ead3  498903                  MOV qword ptr [R11],RAX
00e4ead6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4eada  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4eade  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4eae2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4eaea  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4eaef  e82c125cff              CALL 0x0040fd20
00e4eaf4  488d0dc5b90e00          LEA RCX,[0xf3a4c0]
00e4eafb  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4eb03  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4eb07  833dd2aa440100          CMP dword ptr [0x022995e0],0x0
00e4eb0e  7410                    JZ 0x00e4eb20
00e4eb10  e8ab5162ff              CALL 0x00473cc0
00e4eb15  498903                  MOV qword ptr [R11],RAX
00e4eb18  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4eb1c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4eb20  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4eb24  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4eb2c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4eb34  4889d1                  MOV RCX,RDX
00e4eb37  bf02000000              MOV EDI,0x2
00e4eb3c  4889fe                  MOV RSI,RDI
00e4eb3f  90                      NOP
00e4eb40  e85bd3ecff              CALL 0x00d1bea0
00e4eb45  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4eb4d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4eb54  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4eb5c  41ffd0                  CALL R8
00e4eb5f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4eb63  4889d8                  MOV RAX,RBX
00e4eb66  ffd2                    CALL RDX
00e4eb68  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4eb70  90                      NOP
00e4eb71  bb0c000000              MOV EBX,0xc
00e4eb76  488d0520b02a00          LEA RAX,[0x10f9b9d]
00e4eb7d  0f1f00                  NOP dword ptr [RAX]
00e4eb80  e87b278fff              CALL 0x00741300
00e4eb85  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4eb8d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4eb95  488d0564ec0f00          LEA RAX,[0xf4d800]
00e4eb9c  0f1f4000                NOP dword ptr [RAX]
00e4eba0  e8db375cff              CALL 0x00412380
00e4eba5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4ebad  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4ebb5  488d1552372c00          LEA RDX,[0x111230e]
00e4ebbc  488910                  MOV qword ptr [RAX],RDX
00e4ebbf  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4ebc7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4ebcf  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4ebd7  488d05829d1e00          LEA RAX,[0x1038960]
00e4ebde  6690                    NOP
00e4ebe0  e87b925cff              CALL 0x00417e60
00e4ebe5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4ebed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4ebf5  833de4a9440100          CMP dword ptr [0x022995e0],0x0
00e4ebfc  750a                    JNZ 0x00e4ec08
00e4ebfe  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4ec06  eb17                    JMP 0x00e4ec1f
00e4ec08  e8b35062ff              CALL 0x00473cc0
00e4ec0d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4ec15  49890b                  MOV qword ptr [R11],RCX
00e4ec18  488b10                  MOV RDX,qword ptr [RAX]
00e4ec1b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4ec1f  488908                  MOV qword ptr [RAX],RCX
00e4ec22  b8e9030000              MOV EAX,0x3e9
00e4ec27  bb0a000000              MOV EBX,0xa
00e4ec2c  e82fe563ff              CALL 0x0048d160
00e4ec31  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4ec39  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4ec3e  488b0d53374101          MOV RCX,qword ptr [0x02262398]
00e4ec45  488d0574061400          LEA RAX,[0xf8f2c0]
00e4ec4c  4889cb                  MOV RBX,RCX
00e4ec4f  b9e9030000              MOV ECX,0x3e9
00e4ec54  e8e7785cff              CALL 0x00416540
00e4ec59  488b18                  MOV RBX,qword ptr [RAX]
00e4ec5c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4ec60  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4ec69  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4ec72  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4ec7a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4ec82  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4ec87  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4ec8f  31c0                    XOR EAX,EAX
00e4ec91  488d3d98efc900          LEA RDI,[0x1aedc30]
00e4ec98  be01000000              MOV ESI,0x1
00e4ec9d  4c8d0538ad2c00          LEA R8,[0x11199dc]
00e4eca4  41b924000000            MOV R9D,0x24
00e4ecaa  e871a860ff              CALL 0x00459520
00e4ecaf  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4ecb7  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4ecbf  488d05da881700          LEA RAX,[0xfc75a0]
00e4ecc6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4ecce  e8ed0d5cff              CALL 0x0040fac0
00e4ecd3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4ecdb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4ecdf  bb90010000              MOV EBX,0x190
00e4ece4  4889c7                  MOV RDI,RAX
00e4ece7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ecef  4889ca                  MOV RDX,RCX
00e4ecf2  488d0da7881700          LEA RCX,[0xfc75a0]
00e4ecf9  ffd2                    CALL RDX
00e4ecfb  4881c468010000          ADD RSP,0x168
00e4ed02  5d                      POP RBP
00e4ed03  c3                      RET
00e4ed04  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4ed0c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4ed13  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ed1b  ffd2                    CALL RDX
00e4ed1d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4ed25  488d05b4ba1b00          LEA RAX,[0x100a7e0]
00e4ed2c  e84f365cff              CALL 0x00412380
00e4ed31  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4ed36  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4ed3a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4ed3f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4ed43  833d96a8440100          CMP dword ptr [0x022995e0],0x0
00e4ed4a  750a                    JNZ 0x00e4ed56
00e4ed4c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4ed54  eb10                    JMP 0x00e4ed66
00e4ed56  e8454f62ff              CALL 0x00473ca0
00e4ed5b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4ed63  498913                  MOV qword ptr [R11],RDX
00e4ed66  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4ed6e  488910                  MOV qword ptr [RAX],RDX
00e4ed71  488d1d287dca00          LEA RBX,[0x1af6aa0]
00e4ed78  4889c1                  MOV RCX,RAX
00e4ed7b  488d051e721500          LEA RAX,[0xfa5fa0]
00e4ed82  e8f9115cff              CALL 0x0040ff80
00e4ed87  4885c0                  TEST RAX,RAX
00e4ed8a  743c                    JZ 0x00e4edc8
00e4ed8c  488d0d0d7dca00          LEA RCX,[0x1af6aa0]
00e4ed93  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4ed9b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4eda3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4edab  488d052eb11b00          LEA RAX,[0x1009ee0]
00e4edb2  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4edba  e8010d5cff              CALL 0x0040fac0
00e4edbf  488d0dd2c5ca00          LEA RCX,[0x1afb398]
00e4edc6  eb3a                    JMP 0x00e4ee02
00e4edc8  488d0dd17cca00          LEA RCX,[0x1af6aa0]
00e4edcf  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4edd7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4eddf  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4ede7  488d0592dc1a00          LEA RAX,[0xffca80]
00e4edee  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4edf6  e8c50c5cff              CALL 0x0040fac0
00e4edfb  488d0dbec5ca00          LEA RCX,[0x1afb3c0]
00e4ee02  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4ee0a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4ee0e  833dcba7440100          CMP dword ptr [0x022995e0],0x0
00e4ee15  7410                    JZ 0x00e4ee27
00e4ee17  e8a44e62ff              CALL 0x00473cc0
00e4ee1c  498903                  MOV qword ptr [R11],RAX
00e4ee1f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4ee23  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4ee27  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4ee2b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4ee34  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4ee3c  488b3a                  MOV RDI,qword ptr [RDX]
00e4ee3f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4ee43  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4ee4b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4ee53  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4ee5b  4c8d442460              LEA R8,[RSP + 0x60]
00e4ee60  e85bacffff              CALL 0x00e49ac0
00e4ee65  483dc8000000            CMP RAX,0xc8
00e4ee6b  0f84d3010000            JZ 0x00e4f044
00e4ee71  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4ee76  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4ee7e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4ee83  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4ee88  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4ee90  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4ee97  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ee9f  90                      NOP
00e4eea0  ffd2                    CALL RDX
00e4eea2  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4eea6  4889d8                  MOV RAX,RBX
00e4eea9  ffd1                    CALL RCX
00e4eeab  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4eeb3  90                      NOP
00e4eeb4  bb0c000000              MOV EBX,0xc
00e4eeb9  488d05ddac2a00          LEA RAX,[0x10f9b9d]
00e4eec0  e83b248fff              CALL 0x00741300
00e4eec5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4eecd  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4eed5  488d0524e90f00          LEA RAX,[0xf4d800]
00e4eedc  0f1f4000                NOP dword ptr [RAX]
00e4eee0  e89b345cff              CALL 0x00412380
00e4eee5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4eeed  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4eef5  488d0d12342c00          LEA RCX,[0x111230e]
00e4eefc  488908                  MOV qword ptr [RAX],RCX
00e4eeff  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4ef07  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4ef0f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4ef17  488d05429a1e00          LEA RAX,[0x1038960]
00e4ef1e  6690                    NOP
00e4ef20  e83b8f5cff              CALL 0x00417e60
00e4ef25  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4ef2d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4ef35  833da4a6440100          CMP dword ptr [0x022995e0],0x0
00e4ef3c  750a                    JNZ 0x00e4ef48
00e4ef3e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4ef46  eb17                    JMP 0x00e4ef5f
00e4ef48  e8734d62ff              CALL 0x00473cc0
00e4ef4d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4ef55  49890b                  MOV qword ptr [R11],RCX
00e4ef58  488b10                  MOV RDX,qword ptr [RAX]
00e4ef5b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4ef5f  488908                  MOV qword ptr [RAX],RCX
00e4ef62  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4ef67  bb0a000000              MOV EBX,0xa
00e4ef6c  e8efe163ff              CALL 0x0048d160
00e4ef71  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4ef79  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4ef7e  488b0d13344101          MOV RCX,qword ptr [0x02262398]
00e4ef85  488d0534031400          LEA RAX,[0xf8f2c0]
00e4ef8c  4889cb                  MOV RBX,RCX
00e4ef8f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4ef94  e8a7755cff              CALL 0x00416540
00e4ef99  488b18                  MOV RBX,qword ptr [RAX]
00e4ef9c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4efa0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4efa9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4efb2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4efba  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4efc2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4efc7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4efcf  31c0                    XOR EAX,EAX
00e4efd1  488d3d58ecc900          LEA RDI,[0x1aedc30]
00e4efd8  be01000000              MOV ESI,0x1
00e4efdd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4efe5  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4efea  e831a560ff              CALL 0x00459520
00e4efef  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4eff7  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4efff  488d059a851700          LEA RAX,[0xfc75a0]
00e4f006  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4f00e  e8ad0a5cff              CALL 0x0040fac0
00e4f013  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4f01b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4f01f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4f024  4889c7                  MOV RDI,RAX
00e4f027  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4f02f  4889ca                  MOV RDX,RCX
00e4f032  488d0d67851700          LEA RCX,[0xfc75a0]
00e4f039  ffd2                    CALL RDX
00e4f03b  4881c468010000          ADD RSP,0x168
00e4f042  5d                      POP RBP
00e4f043  c3                      RET
00e4f044  4881c468010000          ADD RSP,0x168
00e4f04b  5d                      POP RBP
00e4f04c  c3                      RET
00e4f04d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4f052  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4f057  e8e42c62ff              CALL 0x00471d40
00e4f05c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4f061  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4f066  e9b5f7ffff              JMP 0x00e4e820
