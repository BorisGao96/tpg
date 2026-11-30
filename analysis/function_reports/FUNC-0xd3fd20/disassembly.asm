// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent
// function_id: FUNC-0xd3fd20
// entry: 0xd3fd20  body_end(excl): 0xd40856
// instructions: 490

00d3fd20  4c8da424d8feffff        LEA R12,[RSP + -0x128]
00d3fd28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3fd2c  0f86e90a0000            JBE 0x00d4081b
00d3fd32  55                      PUSH RBP
00d3fd33  4889e5                  MOV RBP,RSP
00d3fd36  4881eca0010000          SUB RSP,0x1a0
00d3fd3d  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00d3fd45  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00d3fd4e  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00d3fd56  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d3fd5e  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3fd63  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3fd6f  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d3fd78  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3fd81  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3fd8a  31c0                    XOR EAX,EAX
00d3fd8c  4c8d05c4623b00          LEA R8,[0x10f6057]
00d3fd93  41b908000000            MOV R9D,0x8
00d3fd99  488d1d39663d00          LEA RBX,[0x11163d9]
00d3fda0  b921000000              MOV ECX,0x21
00d3fda5  e8769771ff              CALL 0x00459520
00d3fdaa  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d3fdaf  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d3fdb7  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3fdbf  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3fdc7  e894bbfdff              CALL 0x00d1b960
00d3fdcc  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d3fdd4  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d3fddd  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d3fde6  488d15d3a61f00          LEA RDX,[0xf3a4c0]
00d3fded  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00d3fdf5  4c8d15145adb00          LEA R10,[0x1af5810]
00d3fdfc  4c89942478010000        MOV qword ptr [RSP + 0x178],R10
00d3fe04  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d3fe09  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d3fe11  e80aff6cff              CALL 0x0040fd20
00d3fe16  488d15a3a61f00          LEA RDX,[0xf3a4c0]
00d3fe1d  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d3fe25  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d3fe2d  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d3fe35  488d9c2470010000        LEA RBX,[RSP + 0x170]
00d3fe3d  b902000000              MOV ECX,0x2
00d3fe42  4889cf                  MOV RDI,RCX
00d3fe45  e8f64ad9ff              CALL 0x00ad4940
00d3fe4a  488d05cfe22f00          LEA RAX,[0x103e120]
00d3fe51  e82a256dff              CALL 0x00412380
00d3fe56  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d3fe5e  90                      NOP
00d3fe5f  488d1d5a8f5501          LEA RBX,[0x2298dc0]
00d3fe66  488d0df7943a00          LEA RCX,[0x10e9364]
00d3fe6d  bf03000000              MOV EDI,0x3
00d3fe72  488bb42498000000        MOV RSI,qword ptr [RSP + 0x98]
00d3fe7a  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d3fe7f  4531c9                  XOR R9D,R9D
00d3fe82  4531d2                  XOR R10D,R10D
00d3fe85  488d052409dc00          LEA RAX,[0x1b007b0]
00d3fe8c  e8ef0aa6ff              CALL 0x007a0980
00d3fe91  4885db                  TEST RBX,RBX
00d3fe94  0f842f010000            JZ 0x00d3ffc9
00d3fe9a  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d3fe9f  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d3fea7  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3feab  4889c8                  MOV RAX,RCX
00d3feae  ffd2                    CALL RDX
00d3feb0  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3feb8  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3febd  488d055cc42000          LEA RAX,[0xf4c320]
00d3fec4  e8b7246dff              CALL 0x00412380
00d3fec9  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d3fed1  488d0de8a51f00          LEA RCX,[0xf3a4c0]
00d3fed8  488908                  MOV qword ptr [RAX],RCX
00d3fedb  488d153e59db00          LEA RDX,[0x1af5820]
00d3fee2  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3fee6  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3feeb  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3fef3  e828fe6cff              CALL 0x0040fd20
00d3fef8  488d0dc1a51f00          LEA RCX,[0xf3a4c0]
00d3feff  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d3ff07  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3ff0b  833dce96550100          CMP dword ptr [0x022995e0],0x0
00d3ff12  7410                    JZ 0x00d3ff24
00d3ff14  e8a73d73ff              CALL 0x00473cc0
00d3ff19  498903                  MOV qword ptr [R11],RAX
00d3ff1c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3ff20  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3ff24  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3ff28  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3ff30  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3ff38  4889d1                  MOV RCX,RDX
00d3ff3b  bf02000000              MOV EDI,0x2
00d3ff40  4889fe                  MOV RSI,RDI
00d3ff43  e858bffdff              CALL 0x00d1bea0
00d3ff48  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d3ff4d  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3ff55  488d0dad3e3f00          LEA RCX,[0x1133e09]
00d3ff5c  bf42000000              MOV EDI,0x42
00d3ff61  e8da72d1ff              CALL 0x00a57240
00d3ff66  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3ff6f  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3ff7b  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3ff83  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3ff8b  48c74424483f2a0000      MOV qword ptr [RSP + 0x48],0x2a3f
00d3ff94  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3ff9c  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3ffa4  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3ffac  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3ffb4  4889de                  MOV RSI,RBX
00d3ffb7  41b83f2a0000            MOV R8D,0x2a3f
00d3ffbd  4889d3                  MOV RBX,RDX
00d3ffc0  4881c4a0010000          ADD RSP,0x1a0
00d3ffc7  5d                      POP RBP
00d3ffc8  c3                      RET
00d3ffc9  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d3ffd1  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d3ffd5  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d3ffdd  90                      NOP
00d3ffde  bb0d000000              MOV EBX,0xd
00d3ffe3  488d05faab3b00          LEA RAX,[0x10fabe4]
00d3ffea  e81113a0ff              CALL 0x00741300
00d3ffef  4889c1                  MOV RCX,RAX
00d3fff2  4889df                  MOV RDI,RBX
00d3fff5  488d0564892f00          LEA RAX,[0x1038960]
00d3fffc  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d40004  e8577e6dff              CALL 0x00417e60
00d40009  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4000d  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d40011  48ffc3                  INC RBX
00d40014  488b10                  MOV RDX,qword ptr [RAX]
00d40017  4839d9                  CMP RCX,RBX
00d4001a  734c                    JNC 0x00d40068
00d4001c  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d40024  4889d0                  MOV RAX,RDX
00d40027  bf01000000              MOV EDI,0x1
00d4002c  488d358da41f00          LEA RSI,[0xf3a4c0]
00d40033  e8a85671ff              CALL 0x004556e0
00d40038  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d40040  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d40044  833d9595550100          CMP dword ptr [0x022995e0],0x0
00d4004b  740f                    JZ 0x00d4005c
00d4004d  e86e3c73ff              CALL 0x00473cc0
00d40052  498903                  MOV qword ptr [R11],RAX
00d40055  488b0a                  MOV RCX,qword ptr [RDX]
00d40058  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4005c  488902                  MOV qword ptr [RDX],RAX
00d4005f  4889c1                  MOV RCX,RAX
00d40062  4889d0                  MOV RAX,RDX
00d40065  4889ca                  MOV RDX,RCX
00d40068  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4006c  488d4bff                LEA RCX,[RBX + -0x1]
00d40070  48c1e104                SHL RCX,0x4
00d40074  48c7440a083a000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x3a
00d4007d  833d5c95550100          CMP dword ptr [0x022995e0],0x0
00d40084  740c                    JZ 0x00d40092
00d40086  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d4008a  e8113c73ff              CALL 0x00473ca0
00d4008f  498933                  MOV qword ptr [R11],RSI
00d40092  488d35a7f93e00          LEA RSI,[0x112fa40]
00d40099  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d4009d  90                      NOP
00d4009e  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d400a6  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d400ae  e8ad18a2ff              CALL 0x00761960
00d400b3  4885db                  TEST RBX,RBX
00d400b6  0f85f4050000            JNZ 0x00d406b0
00d400bc  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d400c4  0f84a7030000            JZ 0x00d40471
00d400ca  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d400d2  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d400d6  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d400da  8402                    TEST byte ptr [RDX],AL
00d400dc  48c784245801000000000000  MOV qword ptr [RSP + 0x158],0x0
00d400e8  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d400f1  488d35c8070000          LEA RSI,[0xd408c0]
00d400f8  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00d40100  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d40108  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d40110  488d8c2458010000        LEA RCX,[RSP + 0x158]
00d40118  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d40120  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d40125  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d40129  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d4012d  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d40135  488d0564592600          LEA RAX,[0xfa5aa0]
00d4013c  0f1f4000                NOP dword ptr [RAX]
00d40140  e83bfd6cff              CALL 0x0040fe80
00d40145  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00d4014d  e8ce1974ff              CALL 0x00481b20
00d40152  4885ff                  TEST RDI,RDI
00d40155  0f8443010000            JZ 0x00d4029e
00d4015b  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d40160  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d40168  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4016c  4889f0                  MOV RAX,RSI
00d4016f  ffd1                    CALL RCX
00d40171  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d40179  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4017e  488d059bc12000          LEA RAX,[0xf4c320]
00d40185  e8f6216dff              CALL 0x00412380
00d4018a  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d40192  488d0d27a31f00          LEA RCX,[0xf3a4c0]
00d40199  488908                  MOV qword ptr [RAX],RCX
00d4019c  488d159d56db00          LEA RDX,[0x1af5840]
00d401a3  48895008                MOV qword ptr [RAX + 0x8],RDX
00d401a7  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d401ac  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d401b4  e867fb6cff              CALL 0x0040fd20
00d401b9  488d0d00a31f00          LEA RCX,[0xf3a4c0]
00d401c0  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d401c8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d401cc  833d0d94550100          CMP dword ptr [0x022995e0],0x0
00d401d3  7410                    JZ 0x00d401e5
00d401d5  e8e63a73ff              CALL 0x00473cc0
00d401da  498903                  MOV qword ptr [R11],RAX
00d401dd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d401e1  4d894308                MOV qword ptr [R11 + 0x8],R8
00d401e5  48894218                MOV qword ptr [RDX + 0x18],RAX
00d401e9  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d401f1  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d401f9  4889d1                  MOV RCX,RDX
00d401fc  bf02000000              MOV EDI,0x2
00d40201  4889fe                  MOV RSI,RDI
00d40204  e897bcfdff              CALL 0x00d1bea0
00d40209  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d4020e  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d40216  488d0d95923e00          LEA RCX,[0x11294b2]
00d4021d  bf31000000              MOV EDI,0x31
00d40222  e81970d1ff              CALL 0x00a57240
00d40227  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d40230  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d4023c  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d40244  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d4024c  48c7442448412a0000      MOV qword ptr [RSP + 0x48],0x2a41
00d40255  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4025a  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d40262  4c8b02                  MOV R8,qword ptr [RDX]
00d40265  41ffd0                  CALL R8
00d40268  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d4026d  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d40275  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d4027d  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d40285  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d4028d  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d40295  4881c4a0010000          ADD RSP,0x1a0
00d4029c  5d                      POP RBP
00d4029d  c3                      RET
00d4029e  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d402a6  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d402ab  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d402b3  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d402b7  e8a463a7ff              CALL 0x007b6660
00d402bc  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d402c4  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d402c9  488d05b0f12000          LEA RAX,[0xf4f480]
00d402d0  e8ab206dff              CALL 0x00412380
00d402d5  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d402dd  488d0ddca11f00          LEA RCX,[0xf3a4c0]
00d402e4  488908                  MOV qword ptr [RAX],RCX
00d402e7  488d156255db00          LEA RDX,[0x1af5850]
00d402ee  48895008                MOV qword ptr [RAX + 0x8],RDX
00d402f2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d402f7  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d402ff  90                      NOP
00d40300  e81bfa6cff              CALL 0x0040fd20
00d40305  488d0db4a11f00          LEA RCX,[0xf3a4c0]
00d4030c  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d40314  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d40318  833dc192550100          CMP dword ptr [0x022995e0],0x0
00d4031f  90                      NOP
00d40320  7410                    JZ 0x00d40332
00d40322  e8993973ff              CALL 0x00473cc0
00d40327  498903                  MOV qword ptr [R11],RAX
00d4032a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4032e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d40332  48894218                MOV qword ptr [RDX + 0x18],RAX
00d40336  31c0                    XOR EAX,EAX
00d40338  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00d40340  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d40345  e8b69471ff              CALL 0x00459800
00d4034a  e8d1f96cff              CALL 0x0040fd20
00d4034f  488d156aa11f00          LEA RDX,[0xf3a4c0]
00d40356  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4035e  48895120                MOV qword ptr [RCX + 0x20],RDX
00d40362  833d7792550100          CMP dword ptr [0x022995e0],0x0
00d40369  7410                    JZ 0x00d4037b
00d4036b  e8503973ff              CALL 0x00473cc0
00d40370  498903                  MOV qword ptr [R11],RAX
00d40373  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d40377  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4037b  48894128                MOV qword ptr [RCX + 0x28],RAX
00d4037f  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d40387  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d4038f  bf03000000              MOV EDI,0x3
00d40394  4889fe                  MOV RSI,RDI
00d40397  e804bbfdff              CALL 0x00d1bea0
00d4039c  0f1f4000                NOP dword ptr [RAX]
00d403a0  e87b7ed1ff              CALL 0x00a58220
00d403a5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d403ad  488d05cc572c00          LEA RAX,[0x1005b80]
00d403b4  e8c71f6dff              CALL 0x00412380
00d403b9  48c740083e000000        MOV qword ptr [RAX + 0x8],0x3e
00d403c1  488d156b193f00          LEA RDX,[0x1131d33]
00d403c8  488910                  MOV qword ptr [RAX],RDX
00d403cb  833d0e92550100          CMP dword ptr [0x022995e0],0x0
00d403d2  750c                    JNZ 0x00d403e0
00d403d4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d403dc  eb12                    JMP 0x00d403f0
00d403e0  e8bb3873ff              CALL 0x00473ca0
00d403e5  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d403ed  49890b                  MOV qword ptr [R11],RCX
00d403f0  48894810                MOV qword ptr [RAX + 0x10],RCX
00d403f4  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d403fd  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d40409  488d0d1061db00          LEA RCX,[0x1af6520]
00d40410  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d40418  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d40420  48c7442448412a0000      MOV qword ptr [RSP + 0x48],0x2a41
00d40429  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4042e  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d40436  488b02                  MOV RAX,qword ptr [RDX]
00d40439  ffd0                    CALL RAX
00d4043b  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d40440  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d40448  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d40450  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d40458  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d40460  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d40468  4881c4a0010000          ADD RSP,0x1a0
00d4046f  5d                      POP RBP
00d40470  c3                      RET
00d40471  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d40475  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d40479  8402                    TEST byte ptr [RDX],AL
00d4047b  48c784244001000000000000  MOV qword ptr [RSP + 0x140],0x0
00d40487  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d40490  488d35c9030000          LEA RSI,[0xd40860]
00d40497  4889b42440010000        MOV qword ptr [RSP + 0x140],RSI
00d4049f  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d404a7  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d404af  488d8c2440010000        LEA RCX,[RSP + 0x140]
00d404b7  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00d404bf  c644244702              MOV byte ptr [RSP + 0x47],0x2
00d404c4  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d404c8  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d404cc  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d404d4  488d05c5552600          LEA RAX,[0xfa5aa0]
00d404db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d404e0  e89bf96cff              CALL 0x0040fe80
00d404e5  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d404ed  e82e1674ff              CALL 0x00481b20
00d404f2  4885ff                  TEST RDI,RDI
00d404f5  0f8443010000            JZ 0x00d4063e
00d404fb  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d40500  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00d40508  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4050c  4889f0                  MOV RAX,RSI
00d4050f  ffd1                    CALL RCX
00d40511  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d40519  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4051e  488d05fbbd2000          LEA RAX,[0xf4c320]
00d40525  e8561e6dff              CALL 0x00412380
00d4052a  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d40532  488d0d879f1f00          LEA RCX,[0xf3a4c0]
00d40539  488908                  MOV qword ptr [RAX],RCX
00d4053c  488d15fd52db00          LEA RDX,[0x1af5840]
00d40543  48895008                MOV qword ptr [RAX + 0x8],RDX
00d40547  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d4054c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d40554  e8c7f76cff              CALL 0x0040fd20
00d40559  488d0d609f1f00          LEA RCX,[0xf3a4c0]
00d40560  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d40568  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4056c  833d6d90550100          CMP dword ptr [0x022995e0],0x0
00d40573  7410                    JZ 0x00d40585
00d40575  e8463773ff              CALL 0x00473cc0
00d4057a  498903                  MOV qword ptr [R11],RAX
00d4057d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d40581  4d894308                MOV qword ptr [R11 + 0x8],R8
00d40585  48894218                MOV qword ptr [RDX + 0x18],RAX
00d40589  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d40591  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d40599  4889d1                  MOV RCX,RDX
00d4059c  bf02000000              MOV EDI,0x2
00d405a1  4889fe                  MOV RSI,RDI
00d405a4  e8f7b8fdff              CALL 0x00d1bea0
00d405a9  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d405ae  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d405b6  488d0d7ceb3e00          LEA RCX,[0x112f139]
00d405bd  bf39000000              MOV EDI,0x39
00d405c2  e8796cd1ff              CALL 0x00a57240
00d405c7  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d405d0  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d405dc  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d405e4  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d405ec  48c7442448412a0000      MOV qword ptr [RSP + 0x48],0x2a41
00d405f5  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d405fa  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d40602  4c8b02                  MOV R8,qword ptr [RDX]
00d40605  41ffd0                  CALL R8
00d40608  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d4060d  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d40615  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d4061d  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d40625  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d4062d  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d40635  4881c4a0010000          ADD RSP,0x1a0
00d4063c  5d                      POP RBP
00d4063d  c3                      RET
00d4063e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d40646  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d4064e  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d40656  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4065f  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d40668  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d4066d  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d40675  488b02                  MOV RAX,qword ptr [RDX]
00d40678  ffd0                    CALL RAX
00d4067a  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d4067f  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d40687  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d4068f  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d40697  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d4069f  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d406a7  4881c4a0010000          ADD RSP,0x1a0
00d406ae  5d                      POP RBP
00d406af  c3                      RET
00d406b0  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d406b5  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00d406bd  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d406c1  4889c8                  MOV RAX,RCX
00d406c4  ffd2                    CALL RDX
00d406c6  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d406ce  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d406d3  488d0546bc2000          LEA RAX,[0xf4c320]
00d406da  e8a11c6dff              CALL 0x00412380
00d406df  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d406e7  488d0dd29d1f00          LEA RCX,[0xf3a4c0]
00d406ee  488908                  MOV qword ptr [RAX],RCX
00d406f1  488d153851db00          LEA RDX,[0x1af5830]
00d406f8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d406fc  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d40701  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d40709  e812f66cff              CALL 0x0040fd20
00d4070e  488d0dab9d1f00          LEA RCX,[0xf3a4c0]
00d40715  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4071d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d40721  833db88e550100          CMP dword ptr [0x022995e0],0x0
00d40728  7410                    JZ 0x00d4073a
00d4072a  e8913573ff              CALL 0x00473cc0
00d4072f  498903                  MOV qword ptr [R11],RAX
00d40732  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d40736  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4073a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4073e  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d40746  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d4074e  4889d1                  MOV RCX,RDX
00d40751  bf02000000              MOV EDI,0x2
00d40756  4889fe                  MOV RSI,RDI
00d40759  e842b7fdff              CALL 0x00d1bea0
00d4075e  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d40763  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d4076b  488d0d192d3f00          LEA RCX,[0x113348b]
00d40772  bf41000000              MOV EDI,0x41
00d40777  e8c46ad1ff              CALL 0x00a57240
00d4077c  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d40785  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d40791  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d40799  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d407a1  48c7442448402a0000      MOV qword ptr [RSP + 0x48],0x2a40
00d407aa  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d407b2  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d407ba  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d407c2  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d407ca  4889de                  MOV RSI,RBX
00d407cd  41b8402a0000            MOV R8D,0x2a40
00d407d3  4889d3                  MOV RBX,RDX
00d407d6  4881c4a0010000          ADD RSP,0x1a0
00d407dd  5d                      POP RBP
00d407de  c3                      RET
00d4081b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d40820  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d40825  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4082a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4082f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d40834  e8a71573ff              CALL 0x00471de0
00d40839  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4083e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d40843  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d40848  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4084d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d40852  e9c9f4ffff              JMP 0x00d3fd20
