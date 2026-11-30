// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetEmbeddingResult
// function_id: FUNC-0xd3aea0
// entry: 0xd3aea0  body_end(excl): 0xd3bb86
// instructions: 560

00d3aea0  4c8da42488feffff        LEA R12,[RSP + -0x178]
00d3aea8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3aeac  0f86850c0000            JBE 0x00d3bb37
00d3aeb2  55                      PUSH RBP
00d3aeb3  4889e5                  MOV RBP,RSP
00d3aeb6  4881ecf0010000          SUB RSP,0x1f0
00d3aebd  4c89842440020000        MOV qword ptr [RSP + 0x240],R8
00d3aec5  4c898c2448020000        MOV qword ptr [RSP + 0x248],R9
00d3aecd  4889bc2430020000        MOV qword ptr [RSP + 0x230],RDI
00d3aed5  4889b42438020000        MOV qword ptr [RSP + 0x238],RSI
00d3aedd  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d3aee5  4c89842440010000        MOV qword ptr [RSP + 0x140],R8
00d3aeed  4c898c2438010000        MOV qword ptr [RSP + 0x138],R9
00d3aef5  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d3aefd  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d3af05  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00d3af0e  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00d3af17  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d3af20  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00d3af29  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00d3af32  488d0527bb3000          LEA RAX,[0x1046a60]
00d3af39  e842746dff              CALL 0x00412380
00d3af3e  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d3af46  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00d3af4f  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d3af58  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d3af60  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d3af68  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00d3af70  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d3af78  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d3af80  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00d3af88  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00d3af90  4889b42470010000        MOV qword ptr [RSP + 0x170],RSI
00d3af98  488d0561a92b00          LEA RAX,[0xff5900]
00d3af9f  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d3afa7  e8144b6dff              CALL 0x0040fac0
00d3afac  4889c3                  MOV RBX,RAX
00d3afaf  488d054aa92b00          LEA RAX,[0xff5900]
00d3afb6  e8a56c7eff              CALL 0x00521c60
00d3afbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3afc0  4885ff                  TEST RDI,RDI
00d3afc3  0f8488010000            JZ 0x00d3b151
00d3afc9  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d3afce  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00d3afd6  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3afda  4889f0                  MOV RAX,RSI
00d3afdd  ffd1                    CALL RCX
00d3afdf  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d3afe7  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d3afef  488d052a132100          LEA RAX,[0xf4c320]
00d3aff6  e885736dff              CALL 0x00412380
00d3affb  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d3b003  488d0db6f41f00          LEA RCX,[0xf3a4c0]
00d3b00a  488908                  MOV qword ptr [RAX],RCX
00d3b00d  488d152ca6db00          LEA RDX,[0x1af5640]
00d3b014  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3b018  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3b020  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d3b028  e8f34c6dff              CALL 0x0040fd20
00d3b02d  488d0d8cf41f00          LEA RCX,[0xf3a4c0]
00d3b034  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3b03c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3b040  833d99e5550100          CMP dword ptr [0x022995e0],0x0
00d3b047  7410                    JZ 0x00d3b059
00d3b049  e8728c73ff              CALL 0x00473cc0
00d3b04e  498903                  MOV qword ptr [R11],RAX
00d3b051  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3b055  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3b059  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3b05d  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3b065  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d3b06d  4889d1                  MOV RCX,RDX
00d3b070  bf02000000              MOV EDI,0x2
00d3b075  4889fe                  MOV RSI,RDI
00d3b078  e8230efeff              CALL 0x00d1bea0
00d3b07d  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d3b082  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d3b08a  488d0d86513e00          LEA RCX,[0x1120217]
00d3b091  bf28000000              MOV EDI,0x28
00d3b096  e8a5c1d1ff              CALL 0x00a57240
00d3b09b  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d3b0a3  4c8b02                  MOV R8,qword ptr [RDX]
00d3b0a6  4c898424a8010000        MOV qword ptr [RSP + 0x1a8],R8
00d3b0ae  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00d3b0b2  0f118424b0010000        MOVUPS xmmword ptr [RSP + 0x1b0],XMM0
00d3b0ba  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00d3b0be  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d3b0c6  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00d3b0ca  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d3b0d2  0f104238                MOVUPS XMM0,xmmword ptr [RDX + 0x38]
00d3b0d6  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d3b0de  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00d3b0e6  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d3b0ee  488bbc24c0010000        MOV RDI,qword ptr [RSP + 0x1c0]
00d3b0f6  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00d3b0fe  4c8b8424d0010000        MOV R8,qword ptr [RSP + 0x1d0]
00d3b106  4c8b8c24d8010000        MOV R9,qword ptr [RSP + 0x1d8]
00d3b10e  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00d3b116  4c8b9c24e8010000        MOV R11,qword ptr [RSP + 0x1e8]
00d3b11e  4c8ba424a8010000        MOV R12,qword ptr [RSP + 0x1a8]
00d3b126  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d3b12e  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d3b136  48c7842410020000df270000  MOV qword ptr [RSP + 0x210],0x27df
00d3b142  4c89e0                  MOV RAX,R12
00d3b145  4889d3                  MOV RBX,RDX
00d3b148  4881c4f0010000          ADD RSP,0x1f0
00d3b14f  5d                      POP RBP
00d3b150  c3                      RET
00d3b151  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d3b159  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d3b15e  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d3b163  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3b16b  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d3b173  e8a8f3fdff              CALL 0x00d1a520
00d3b178  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00d3b180  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d3b188  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00d3b190  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00d3b198  4989c0                  MOV R8,RAX
00d3b19b  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d3b1a3  e8d8bcffff              CALL 0x00d36e80
00d3b1a8  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d3b1b0  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d3b1b5  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00d3b1bd  4c89442460              MOV qword ptr [RSP + 0x60],R8
00d3b1c2  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d3b1ca  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00d3b1d2  4c8b8c2438020000        MOV R9,qword ptr [RSP + 0x238]
00d3b1da  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d3b1e2  488d3d54f53b00          LEA RDI,[0x10fa73d]
00d3b1e9  be0c000000              MOV ESI,0xc
00d3b1ee  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00d3b1f6  e8458dffff              CALL 0x00d33f40
00d3b1fb  4889d9                  MOV RCX,RBX
00d3b1fe  488d3d9a143c00          LEA RDI,[0x10fc69f]
00d3b205  be0e000000              MOV ESI,0xe
00d3b20a  4889c3                  MOV RBX,RAX
00d3b20d  31c0                    XOR EAX,EAX
00d3b20f  e86ce271ff              CALL 0x00459480
00d3b214  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d3b21c  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3b221  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3b229  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d3b231  e82a07feff              CALL 0x00d1b960
00d3b236  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d3b23e  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d3b247  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00d3b250  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d3b259  488d0d60f21f00          LEA RCX,[0xf3a4c0]
00d3b260  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00d3b268  488d15e1a3db00          LEA RDX,[0x1af5650]
00d3b26f  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d3b277  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3b27c  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d3b284  e8974a6dff              CALL 0x0040fd20
00d3b289  488d0d30f21f00          LEA RCX,[0xf3a4c0]
00d3b290  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d3b298  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00d3b2a0  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d3b2a8  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d3b2ad  e86e4a6dff              CALL 0x0040fd20
00d3b2b2  488d0d07f21f00          LEA RCX,[0xf3a4c0]
00d3b2b9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d3b2c1  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00d3b2c9  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3b2d1  488d9c2478010000        LEA RBX,[RSP + 0x178]
00d3b2d9  bf03000000              MOV EDI,0x3
00d3b2de  4889f9                  MOV RCX,RDI
00d3b2e1  e85a96d9ff              CALL 0x00ad4940
00d3b2e6  90                      NOP
00d3b2e7  90                      NOP
00d3b2e8  488d05c154dc00          LEA RAX,[0x1b007b0]
00d3b2ef  488d1dcada5501          LEA RBX,[0x2298dc0]
00d3b2f6  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d3b2fe  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d3b303  488d35edeb3a00          LEA RSI,[0x10e9ef7]
00d3b30a  41b804000000            MOV R8D,0x4
00d3b310  e82bcffcff              CALL 0x00d08240
00d3b315  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d3b31d  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d3b322  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d3b327  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d3b32f  e88c4a6dff              CALL 0x0040fdc0
00d3b334  488d1da5e01e00          LEA RBX,[0xf293e0]
00d3b33b  4889c1                  MOV RCX,RAX
00d3b33e  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d3b346  e835d2fcff              CALL 0x00d08580
00d3b34b  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d3b353  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3b357  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d3b35b  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00d3b363  90                      NOP
00d3b364  90                      NOP
00d3b365  bb0c000000              MOV EBX,0xc
00d3b36a  488d052ce83b00          LEA RAX,[0x10f9b9d]
00d3b371  e88a5fa0ff              CALL 0x00741300
00d3b376  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d3b37e  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d3b386  488d0573242100          LEA RAX,[0xf4d800]
00d3b38d  e8ee6f6dff              CALL 0x00412380
00d3b392  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3b39a  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d3b3a2  488d0ddf2d3c00          LEA RCX,[0x10fe188]
00d3b3a9  488908                  MOV qword ptr [RAX],RCX
00d3b3ac  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d3b3b4  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d3b3bc  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d3b3c4  488d0595d52f00          LEA RAX,[0x1038960]
00d3b3cb  e890ca6dff              CALL 0x00417e60
00d3b3d0  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d3b3d8  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d3b3e0  833df9e1550100          CMP dword ptr [0x022995e0],0x0
00d3b3e7  750a                    JNZ 0x00d3b3f3
00d3b3e9  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d3b3f1  eb17                    JMP 0x00d3b40a
00d3b3f3  e8c88873ff              CALL 0x00473cc0
00d3b3f8  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d3b400  498913                  MOV qword ptr [R11],RDX
00d3b403  4c8b00                  MOV R8,qword ptr [RAX]
00d3b406  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3b40a  488910                  MOV qword ptr [RAX],RDX
00d3b40d  31c0                    XOR EAX,EAX
00d3b40f  488d1dc6883b00          LEA RBX,[0x10f3cdc]
00d3b416  b907000000              MOV ECX,0x7
00d3b41b  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00d3b423  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d3b428  e853e071ff              CALL 0x00459480
00d3b42d  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d3b432  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d3b43a  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d3b442  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d3b446  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d3b44a  4c898424b0000000        MOV qword ptr [RSP + 0xb0],R8
00d3b452  90                      NOP
00d3b453  488d058af73b00          LEA RAX,[0x10fabe4]
00d3b45a  bb0d000000              MOV EBX,0xd
00d3b45f  90                      NOP
00d3b460  e89b5ea0ff              CALL 0x00741300
00d3b465  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d3b46d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d3b475  488d0584232100          LEA RAX,[0xf4d800]
00d3b47c  0f1f4000                NOP dword ptr [RAX]
00d3b480  e8fb6e6dff              CALL 0x00412380
00d3b485  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d3b48a  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3b48e  833d4be1550100          CMP dword ptr [0x022995e0],0x0
00d3b495  750b                    JNZ 0x00d3b4a2
00d3b497  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d3b49f  90                      NOP
00d3b4a0  eb10                    JMP 0x00d3b4b2
00d3b4a2  e8f98773ff              CALL 0x00473ca0
00d3b4a7  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d3b4af  498913                  MOV qword ptr [R11],RDX
00d3b4b2  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d3b4ba  488910                  MOV qword ptr [RAX],RDX
00d3b4bd  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d3b4c5  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d3b4cd  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d3b4d5  488d0584d42f00          LEA RAX,[0x1038960]
00d3b4dc  0f1f4000                NOP dword ptr [RAX]
00d3b4e0  e87bc96dff              CALL 0x00417e60
00d3b4e5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d3b4ed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d3b4f5  833de4e0550100          CMP dword ptr [0x022995e0],0x0
00d3b4fc  750a                    JNZ 0x00d3b508
00d3b4fe  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d3b506  eb17                    JMP 0x00d3b51f
00d3b508  e8b38773ff              CALL 0x00473cc0
00d3b50d  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d3b515  49890b                  MOV qword ptr [R11],RCX
00d3b518  488b10                  MOV RDX,qword ptr [RAX]
00d3b51b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3b51f  488908                  MOV qword ptr [RAX],RCX
00d3b522  90                      NOP
00d3b523  48b900f2052a01000000    MOV RCX,0x12a05f200
00d3b52d  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d3b535  48894a38                MOV qword ptr [RDX + 0x38],RCX
00d3b539  48894a40                MOV qword ptr [RDX + 0x40],RCX
00d3b53d  48c78424e000000000000000  MOV qword ptr [RSP + 0xe0],0x0
00d3b549  488d0590ea2900          LEA RAX,[0xfd9fe0]
00d3b550  e82b6e6dff              CALL 0x00412380
00d3b555  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3b55d  488d0d5ca2feff          LEA RCX,[0xd257c0]
00d3b564  488908                  MOV qword ptr [RAX],RCX
00d3b567  488d05927b2b00          LEA RAX,[0xff3100]
00d3b56e  e80d6e6dff              CALL 0x00412380
00d3b573  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d3b578  48894808                MOV qword ptr [RAX + 0x8],RCX
00d3b57c  833d5de0550100          CMP dword ptr [0x022995e0],0x0
00d3b583  750a                    JNZ 0x00d3b58f
00d3b585  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d3b58d  eb10                    JMP 0x00d3b59f
00d3b58f  e80c8773ff              CALL 0x00473ca0
00d3b594  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d3b59c  498913                  MOV qword ptr [R11],RDX
00d3b59f  488910                  MOV qword ptr [RAX],RDX
00d3b5a2  48c7401811000000        MOV qword ptr [RAX + 0x18],0x11
00d3b5aa  488d150f4c3c00          LEA RDX,[0x11001c0]
00d3b5b1  48895010                MOV qword ptr [RAX + 0x10],RDX
00d3b5b5  833d24e0550100          CMP dword ptr [0x022995e0],0x0
00d3b5bc  750a                    JNZ 0x00d3b5c8
00d3b5be  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d3b5c6  eb18                    JMP 0x00d3b5e0
00d3b5c8  e8f38673ff              CALL 0x00473cc0
00d3b5cd  498903                  MOV qword ptr [R11],RAX
00d3b5d0  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d3b5d8  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d3b5dc  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3b5e0  48894208                MOV qword ptr [RDX + 0x8],RAX
00d3b5e4  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00d3b5ec  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d3b5f4  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d3b5fb  4c8d4301                LEA R8,[RBX + 0x1]
00d3b5ff  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d3b606  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d3b60d  4c39c1                  CMP RCX,R8
00d3b610  7327                    JNC 0x00d3b639
00d3b612  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d3b61a  4c89c3                  MOV RBX,R8
00d3b61d  bf01000000              MOV EDI,0x1
00d3b622  488d35f7912400          LEA RSI,[0xf84820]
00d3b629  e8b2a071ff              CALL 0x004556e0
00d3b62e  4989d8                  MOV R8,RBX
00d3b631  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3b639  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d3b641  4c89842480000000        MOV qword ptr [RSP + 0x80],R8
00d3b649  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d3b64e  4889da                  MOV RDX,RBX
00d3b651  4829cb                  SUB RBX,RCX
00d3b654  4929d0                  SUB R8,RDX
00d3b657  48c1e203                SHL RDX,0x3
00d3b65b  48c1fb3f                SAR RBX,0x3f
00d3b65f  4821da                  AND RDX,RBX
00d3b662  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d3b666  488dbc24e0000000        LEA RDI,[RSP + 0xe0]
00d3b66e  be01000000              MOV ESI,0x1
00d3b673  488d05a6912400          LEA RAX,[0xf84820]
00d3b67a  4c89c1                  MOV RCX,R8
00d3b67d  0f1f00                  NOP dword ptr [RAX]
00d3b680  e8dbd56dff              CALL 0x00418c60
00d3b685  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d3b68d  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d3b695  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d3b69c  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d3b6a1  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d3b6a8  833d31df550100          CMP dword ptr [0x022995e0],0x0
00d3b6af  750f                    JNZ 0x00d3b6c0
00d3b6b1  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d3b6b9  eb20                    JMP 0x00d3b6db
00d3b6c0  e8fb8573ff              CALL 0x00473cc0
00d3b6c5  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d3b6cd  49890b                  MOV qword ptr [R11],RCX
00d3b6d0  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d3b6d7  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3b6db  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d3b6e2  e879eefcff              CALL 0x00d0a560
00d3b6e7  4885ff                  TEST RDI,RDI
00d3b6ea  0f84cb010000            JZ 0x00d3b8bb
00d3b6f0  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d3b6f5  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00d3b6fd  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3b701  4889f0                  MOV RAX,RSI
00d3b704  ffd1                    CALL RCX
00d3b706  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d3b70e  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d3b716  488d05633d2100          LEA RAX,[0xf4f480]
00d3b71d  0f1f00                  NOP dword ptr [RAX]
00d3b720  e85b6c6dff              CALL 0x00412380
00d3b725  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3b72d  488d0d8ced1f00          LEA RCX,[0xf3a4c0]
00d3b734  488908                  MOV qword ptr [RAX],RCX
00d3b737  488d15229fdb00          LEA RDX,[0x1af5660]
00d3b73e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3b742  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3b74a  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d3b752  e8c9456dff              CALL 0x0040fd20
00d3b757  488d0d62ed1f00          LEA RCX,[0xf3a4c0]
00d3b75e  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d3b766  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3b76a  833d6fde550100          CMP dword ptr [0x022995e0],0x0
00d3b771  7410                    JZ 0x00d3b783
00d3b773  e8488573ff              CALL 0x00473cc0
00d3b778  498903                  MOV qword ptr [R11],RAX
00d3b77b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3b77f  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3b783  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3b787  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00d3b78f  4c894220                MOV qword ptr [RDX + 0x20],R8
00d3b793  833d46de550100          CMP dword ptr [0x022995e0],0x0
00d3b79a  750a                    JNZ 0x00d3b7a6
00d3b79c  4c8b842438010000        MOV R8,qword ptr [RSP + 0x138]
00d3b7a4  eb18                    JMP 0x00d3b7be
00d3b7a6  e8158573ff              CALL 0x00473cc0
00d3b7ab  4c8b842438010000        MOV R8,qword ptr [RSP + 0x138]
00d3b7b3  4d8903                  MOV qword ptr [R11],R8
00d3b7b6  4c8b4a28                MOV R9,qword ptr [RDX + 0x28]
00d3b7ba  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d3b7be  4c894228                MOV qword ptr [RDX + 0x28],R8
00d3b7c2  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3b7ca  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d3b7d2  4889d1                  MOV RCX,RDX
00d3b7d5  bf03000000              MOV EDI,0x3
00d3b7da  4889fe                  MOV RSI,RDI
00d3b7dd  0f1f00                  NOP dword ptr [RAX]
00d3b7e0  e8bb06feff              CALL 0x00d1bea0
00d3b7e5  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d3b7ea  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d3b7f2  488d0d7ef13c00          LEA RCX,[0x110a977]
00d3b7f9  bf19000000              MOV EDI,0x19
00d3b7fe  6690                    NOP
00d3b800  e83bbad1ff              CALL 0x00a57240
00d3b805  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d3b80d  4c8b02                  MOV R8,qword ptr [RDX]
00d3b810  4c898424a8010000        MOV qword ptr [RSP + 0x1a8],R8
00d3b818  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00d3b81c  0f118424b0010000        MOVUPS xmmword ptr [RSP + 0x1b0],XMM0
00d3b824  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00d3b828  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d3b830  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00d3b834  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d3b83c  0f104238                MOVUPS XMM0,xmmword ptr [RDX + 0x38]
00d3b840  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d3b848  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00d3b850  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d3b858  488bbc24c0010000        MOV RDI,qword ptr [RSP + 0x1c0]
00d3b860  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00d3b868  4c8b8424d0010000        MOV R8,qword ptr [RSP + 0x1d0]
00d3b870  4c8b8c24d8010000        MOV R9,qword ptr [RSP + 0x1d8]
00d3b878  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00d3b880  4c8b9c24e8010000        MOV R11,qword ptr [RSP + 0x1e8]
00d3b888  4c8ba424a8010000        MOV R12,qword ptr [RSP + 0x1a8]
00d3b890  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d3b898  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d3b8a0  48c7842410020000e0270000  MOV qword ptr [RSP + 0x210],0x27e0
00d3b8ac  4c89e0                  MOV RAX,R12
00d3b8af  4889d3                  MOV RBX,RDX
00d3b8b2  4881c4f0010000          ADD RSP,0x1f0
00d3b8b9  5d                      POP RBP
00d3b8ba  c3                      RET
00d3b8bb  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d3b8c0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d3b8c8  488d3dd1521e00          LEA RDI,[0xf20ba0]
00d3b8cf  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00d3b8d7  e824fb7dff              CALL 0x0051b400
00d3b8dc  0f1f4000                NOP dword ptr [RAX]
00d3b8e0  4885c0                  TEST RAX,RAX
00d3b8e3  0f84a5010000            JZ 0x00d3ba8e
00d3b8e9  488d05300a2100          LEA RAX,[0xf4c320]
00d3b8f0  e88b6a6dff              CALL 0x00412380
00d3b8f5  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d3b8fd  488d0dbceb1f00          LEA RCX,[0xf3a4c0]
00d3b904  488908                  MOV qword ptr [RAX],RCX
00d3b907  488d15629ddb00          LEA RDX,[0x1af5670]
00d3b90e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3b912  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d3b91a  31c0                    XOR EAX,EAX
00d3b91c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d3b921  e8dade71ff              CALL 0x00459800
00d3b926  e8f5436dff              CALL 0x0040fd20
00d3b92b  488d0d8eeb1f00          LEA RCX,[0xf3a4c0]
00d3b932  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d3b93a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3b93e  833d9bdc550100          CMP dword ptr [0x022995e0],0x0
00d3b945  7410                    JZ 0x00d3b957
00d3b947  e8748373ff              CALL 0x00473cc0
00d3b94c  498903                  MOV qword ptr [R11],RAX
00d3b94f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3b953  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3b957  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3b95b  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3b963  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d3b96b  4889d1                  MOV RCX,RDX
00d3b96e  bf02000000              MOV EDI,0x2
00d3b973  4889fe                  MOV RSI,RDI
00d3b976  e82505feff              CALL 0x00d1bea0
00d3b97b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3b980  e89bc8d1ff              CALL 0x00a58220
00d3b985  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d3b98d  488d05eca12c00          LEA RAX,[0x1005b80]
00d3b994  e8e7696dff              CALL 0x00412380
00d3b999  48c7400828000000        MOV qword ptr [RAX + 0x8],0x28
00d3b9a1  488d1597483e00          LEA RDX,[0x112023f]
00d3b9a8  488910                  MOV qword ptr [RAX],RDX
00d3b9ab  833d2edc550100          CMP dword ptr [0x022995e0],0x0
00d3b9b2  750c                    JNZ 0x00d3b9c0
00d3b9b4  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d3b9bc  eb12                    JMP 0x00d3b9d0
00d3b9c0  e8db8273ff              CALL 0x00473ca0
00d3b9c5  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d3b9cd  498913                  MOV qword ptr [R11],RDX
00d3b9d0  48895010                MOV qword ptr [RAX + 0x10],RDX
00d3b9d4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d3b9dc  4c8b22                  MOV R12,qword ptr [RDX]
00d3b9df  4c89a424a8010000        MOV qword ptr [RSP + 0x1a8],R12
00d3b9e7  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00d3b9eb  0f118424b0010000        MOVUPS xmmword ptr [RSP + 0x1b0],XMM0
00d3b9f3  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00d3b9f7  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d3b9ff  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00d3ba03  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d3ba0b  0f104238                MOVUPS XMM0,xmmword ptr [RDX + 0x38]
00d3ba0f  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d3ba17  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00d3ba1f  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3ba27  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d3ba2f  488bbc24c0010000        MOV RDI,qword ptr [RSP + 0x1c0]
00d3ba37  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00d3ba3f  4c8b8424d0010000        MOV R8,qword ptr [RSP + 0x1d0]
00d3ba47  4c8b8c24d8010000        MOV R9,qword ptr [RSP + 0x1d8]
00d3ba4f  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00d3ba57  4c8b9c24e8010000        MOV R11,qword ptr [RSP + 0x1e8]
00d3ba5f  4c8d25baaadb00          LEA R12,[0x1af6520]
00d3ba66  4c89a42400020000        MOV qword ptr [RSP + 0x200],R12
00d3ba6e  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00d3ba76  48c7842410020000e1270000  MOV qword ptr [RSP + 0x210],0x27e1
00d3ba82  4889d0                  MOV RAX,RDX
00d3ba85  4881c4f0010000          ADD RSP,0x1f0
00d3ba8c  5d                      POP RBP
00d3ba8d  c3                      RET
00d3ba8e  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d3ba96  4c8b22                  MOV R12,qword ptr [RDX]
00d3ba99  4c89a424a8010000        MOV qword ptr [RSP + 0x1a8],R12
00d3baa1  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00d3baa5  0f118424b0010000        MOVUPS xmmword ptr [RSP + 0x1b0],XMM0
00d3baad  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00d3bab1  0f118424c0010000        MOVUPS xmmword ptr [RSP + 0x1c0],XMM0
00d3bab9  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00d3babd  0f118424d0010000        MOVUPS xmmword ptr [RSP + 0x1d0],XMM0
00d3bac5  0f104238                MOVUPS XMM0,xmmword ptr [RDX + 0x38]
00d3bac9  0f118424e0010000        MOVUPS xmmword ptr [RSP + 0x1e0],XMM0
00d3bad1  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d3bad9  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3bae1  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d3bae9  488bbc24c0010000        MOV RDI,qword ptr [RSP + 0x1c0]
00d3baf1  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00d3baf9  4c8b8424d0010000        MOV R8,qword ptr [RSP + 0x1d0]
00d3bb01  4c8b8c24d8010000        MOV R9,qword ptr [RSP + 0x1d8]
00d3bb09  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00d3bb11  4c8b9c24e8010000        MOV R11,qword ptr [RSP + 0x1e8]
00d3bb19  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00d3bb22  48c784241002000000000000  MOV qword ptr [RSP + 0x210],0x0
00d3bb2e  4881c4f0010000          ADD RSP,0x1f0
00d3bb35  5d                      POP RBP
00d3bb36  c3                      RET
00d3bb37  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d3bb3c  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d3bb41  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d3bb46  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00d3bb4b  4889742440              MOV qword ptr [RSP + 0x40],RSI
00d3bb50  4c89442448              MOV qword ptr [RSP + 0x48],R8
00d3bb55  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00d3bb5a  e8816273ff              CALL 0x00471de0
00d3bb5f  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d3bb64  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d3bb69  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d3bb6e  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d3bb73  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d3bb78  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3bb7d  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00d3bb82  e919f3ffff              JMP 0x00d3aea0
