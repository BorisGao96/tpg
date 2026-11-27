// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateRun
// function_id: FUNC-0xe83d80
// entry: 0xe83d80  body_end(excl): 0xe84938
// instructions: 548

00e83d80  4c8da42460fdffff        LEA R12,[RSP + -0x2a0]
00e83d88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e83d8c  0f867a0b0000            JBE 0x00e8490c
00e83d92  55                      PUSH RBP
00e83d93  4889e5                  MOV RBP,RSP
00e83d96  4881ec18030000          SUB RSP,0x318
00e83d9d  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00e83da5  48898c2438030000        MOV qword ptr [RSP + 0x338],RCX
00e83dad  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e83db5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e83dbc  4889c8                  MOV RAX,RCX
00e83dbf  90                      NOP
00e83dc0  ffd2                    CALL RDX
00e83dc2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e83dc7  7508                    JNZ 0x00e83dd1
00e83dc9  31c9                    XOR ECX,ECX
00e83dcb  31db                    XOR EBX,EBX
00e83dcd  31c0                    XOR EAX,EAX
00e83dcf  eb42                    JMP 0x00e83e13
00e83dd1  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e83dd9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e83de0  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e83de8  ffd2                    CALL RDX
00e83dea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e83dee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e83df2  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00e83dfa  488d059f1c1200          LEA RAX,[0xfa5aa0]
00e83e01  e87ac058ff              CALL 0x0040fe80
00e83e06  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e83e0e  e80ddd5fff              CALL 0x00481b20
00e83e13  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e83e1b  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e83e23  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e83e2b  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e83e33  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e83e3a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e83e42  ffd6                    CALL RSI
00e83e44  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e83e4c  488d058d691800          LEA RAX,[0x100a7e0]
00e83e53  e828e558ff              CALL 0x00412380
00e83e58  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e83e60  48894808                MOV qword ptr [RAX + 0x8],RCX
00e83e64  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e83e6c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e83e70  833d6957410100          CMP dword ptr [0x022995e0],0x0
00e83e77  750a                    JNZ 0x00e83e83
00e83e79  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e83e81  eb10                    JMP 0x00e83e93
00e83e83  e818fe5eff              CALL 0x00473ca0
00e83e88  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e83e90  498933                  MOV qword ptr [R11],RSI
00e83e93  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e83e9b  488930                  MOV qword ptr [RAX],RSI
00e83e9e  488d1dfb2bc700          LEA RBX,[0x1af6aa0]
00e83ea5  4889c1                  MOV RCX,RAX
00e83ea8  488d05f1201200          LEA RAX,[0xfa5fa0]
00e83eaf  e8ccc058ff              CALL 0x0040ff80
00e83eb4  4885c0                  TEST RAX,RAX
00e83eb7  7445                    JZ 0x00e83efe
00e83eb9  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e83ec2  488d0dd72bc700          LEA RCX,[0x1af6aa0]
00e83ec9  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e83ed1  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e83ed9  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e83ee1  488d05f85f1800          LEA RAX,[0x1009ee0]
00e83ee8  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e83ef0  e8cbbb58ff              CALL 0x0040fac0
00e83ef5  488d0d9c74c700          LEA RCX,[0x1afb398]
00e83efc  eb43                    JMP 0x00e83f41
00e83efe  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e83f07  488d0d922bc700          LEA RCX,[0x1af6aa0]
00e83f0e  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e83f16  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e83f1e  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e83f26  488d05538b1700          LEA RAX,[0xffca80]
00e83f2d  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e83f35  e886bb58ff              CALL 0x0040fac0
00e83f3a  488d0d7f74c700          LEA RCX,[0x1afb3c0]
00e83f41  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e83f49  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e83f4d  833d8c56410100          CMP dword ptr [0x022995e0],0x0
00e83f54  7410                    JZ 0x00e83f66
00e83f56  e865fd5eff              CALL 0x00473cc0
00e83f5b  498903                  MOV qword ptr [R11],RAX
00e83f5e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e83f62  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e83f66  48894248                MOV qword ptr [RDX + 0x48],RAX
00e83f6a  488d05af041f00          LEA RAX,[0x1074420]
00e83f71  e80ae458ff              CALL 0x00412380
00e83f76  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e83f7e  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e83f86  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e83f8d  488d1d4c290900          LEA RBX,[0xf168e0]
00e83f94  4889c6                  MOV RSI,RAX
00e83f97  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e83f9f  4889f1                  MOV RCX,RSI
00e83fa2  ffd2                    CALL RDX
00e83fa4  4885c0                  TEST RAX,RAX
00e83fa7  0f841e010000            JZ 0x00e840cb
00e83fad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e83fb1  4889d8                  MOV RAX,RBX
00e83fb4  ffd1                    CALL RCX
00e83fb6  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e83fbe  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e83fc6  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e83fce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e83fd5  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e83fdd  ffd2                    CALL RDX
00e83fdf  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e83fe7  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e83fef  488d052a830c00          LEA RAX,[0xf4c320]
00e83ff6  e885e358ff              CALL 0x00412380
00e83ffb  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e84003  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e8400b  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e84013  e808bd58ff              CALL 0x0040fd20
00e84018  488d0da1640b00          LEA RCX,[0xf3a4c0]
00e8401f  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e84027  48890a                  MOV qword ptr [RDX],RCX
00e8402a  833daf55410100          CMP dword ptr [0x022995e0],0x0
00e84031  7410                    JZ 0x00e84043
00e84033  e888fc5eff              CALL 0x00473cc0
00e84038  498903                  MOV qword ptr [R11],RAX
00e8403b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8403f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e84043  48894208                MOV qword ptr [RDX + 0x8],RAX
00e84047  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e8404f  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e84057  e8c4bc58ff              CALL 0x0040fd20
00e8405c  488d0d5d640b00          LEA RCX,[0xf3a4c0]
00e84063  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e8406b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8406f  833d6a55410100          CMP dword ptr [0x022995e0],0x0
00e84076  7410                    JZ 0x00e84088
00e84078  e843fc5eff              CALL 0x00473cc0
00e8407d  498903                  MOV qword ptr [R11],RAX
00e84080  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e84084  4d894308                MOV qword ptr [R11 + 0x8],R8
00e84088  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8408c  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e84094  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e8409c  4889d1                  MOV RCX,RDX
00e8409f  bf02000000              MOV EDI,0x2
00e840a4  4889fe                  MOV RSI,RDI
00e840a7  e8f47de9ff              CALL 0x00d1bea0
00e840ac  b890010000              MOV EAX,0x190
00e840b1  bbe9030000              MOV EBX,0x3e9
00e840b6  488d0d1f592900          LEA RCX,[0x11199dc]
00e840bd  bf24000000              MOV EDI,0x24
00e840c2  4881c418030000          ADD RSP,0x318
00e840c9  5d                      POP RBP
00e840ca  c3                      RET
00e840cb  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e840d3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e840da  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e840e2  ffd2                    CALL RDX
00e840e4  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e840ec  488d05ed661800          LEA RAX,[0x100a7e0]
00e840f3  e888e258ff              CALL 0x00412380
00e840f8  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e84100  48894808                MOV qword ptr [RAX + 0x8],RCX
00e84104  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e8410c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e84110  833dc954410100          CMP dword ptr [0x022995e0],0x0
00e84117  750a                    JNZ 0x00e84123
00e84119  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e84121  eb10                    JMP 0x00e84133
00e84123  e878fb5eff              CALL 0x00473ca0
00e84128  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e84130  498913                  MOV qword ptr [R11],RDX
00e84133  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e8413b  488910                  MOV qword ptr [RAX],RDX
00e8413e  488d1d5b29c700          LEA RBX,[0x1af6aa0]
00e84145  4889c1                  MOV RCX,RAX
00e84148  488d05511e1200          LEA RAX,[0xfa5fa0]
00e8414f  e82cbe58ff              CALL 0x0040ff80
00e84154  4885c0                  TEST RAX,RAX
00e84157  743c                    JZ 0x00e84195
00e84159  488d0d4029c700          LEA RCX,[0x1af6aa0]
00e84160  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e84168  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e84170  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e84178  488d05615d1800          LEA RAX,[0x1009ee0]
00e8417f  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e84187  e834b958ff              CALL 0x0040fac0
00e8418c  488d0d0572c700          LEA RCX,[0x1afb398]
00e84193  eb3a                    JMP 0x00e841cf
00e84195  488d0d0429c700          LEA RCX,[0x1af6aa0]
00e8419c  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e841a4  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e841ac  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e841b4  488d05c5881700          LEA RAX,[0xffca80]
00e841bb  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e841c3  e8f8b858ff              CALL 0x0040fac0
00e841c8  488d0df171c700          LEA RCX,[0x1afb3c0]
00e841cf  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e841d7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e841db  833dfe53410100          CMP dword ptr [0x022995e0],0x0
00e841e2  7410                    JZ 0x00e841f4
00e841e4  e8d7fa5eff              CALL 0x00473cc0
00e841e9  498903                  MOV qword ptr [R11],RAX
00e841ec  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e841f0  49897308                MOV qword ptr [R11 + 0x8],RSI
00e841f4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e841f8  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e84200  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e84205  0f84c6020000            JZ 0x00e844d1
00e8420b  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e84213  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e8421b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e84220  e8fb68e9ff              CALL 0x00d1ab20
00e84225  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00e8422e  488dbc2498020000        LEA RDI,[RSP + 0x298]
00e84236  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8423f  90                      NOP
00e84240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e84245  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8424a  e833015fff              CALL 0x00474382
00e8424f  488b6d00                MOV RBP,qword ptr [RBP]
00e84253  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e8425b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e8425f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e84263  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e84267  4889c7                  MOV RDI,RAX
00e8426a  4889f0                  MOV RAX,RSI
00e8426d  4889de                  MOV RSI,RBX
00e84270  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e84278  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e84280  ffd2                    CALL RDX
00e84282  488b1424                MOV RDX,qword ptr [RSP]
00e84286  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e8428e  488dbc2498020000        LEA RDI,[RSP + 0x298]
00e84296  488d742408              LEA RSI,[RSP + 0x8]
00e8429b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e842a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e842a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e842aa  e821045fff              CALL 0x004746d0
00e842af  488b6d00                MOV RBP,qword ptr [RBP]
00e842b3  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00e842bb  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e842c3  488dbc2410020000        LEA RDI,[RSP + 0x210]
00e842cb  488db42498020000        LEA RSI,[RSP + 0x298]
00e842d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e842dc  0f1f4000                NOP dword ptr [RAX]
00e842e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e842e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e842ea  e8e1035fff              CALL 0x004746d0
00e842ef  488b6d00                MOV RBP,qword ptr [RBP]
00e842f3  4885c0                  TEST RAX,RAX
00e842f6  7524                    JNZ 0x00e8431c
00e842f8  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e84300  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e84308  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00e84310  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e84318  31c0                    XOR EAX,EAX
00e8431a  eb44                    JMP 0x00e84360
00e8431c  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e84324  488b1d6de03d01          MOV RBX,qword ptr [0x02262398]
00e8432b  488d058eaf1000          LEA RAX,[0xf8f2c0]
00e84332  e8092259ff              CALL 0x00416540
00e84337  488b08                  MOV RCX,qword ptr [RAX]
00e8433a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e8433e  b8f4010000              MOV EAX,0x1f4
00e84343  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e8434b  4881c418030000          ADD RSP,0x318
00e84352  5d                      POP RBP
00e84353  c3                      RET
00e84354  4883c220                ADD RDX,0x20
00e84358  48ffc0                  INC RAX
00e8435b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e84360  4839f0                  CMP RAX,RSI
00e84363  0f8de2000000            JGE 0x00e8444b
00e84369  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e84371  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e84379  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e8437d  4c898424d8000000        MOV qword ptr [RSP + 0xd8],R8
00e84385  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e84389  488b1a                  MOV RBX,qword ptr [RDX]
00e8438c  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e84394  4c39c1                  CMP RCX,R8
00e84397  7404                    JZ 0x00e8439d
00e84399  31c9                    XOR ECX,ECX
00e8439b  eb3b                    JMP 0x00e843d8
00e8439d  488b4710                MOV RAX,qword ptr [RDI + 0x10]
00e843a1  e8da3358ff              CALL 0x00407780
00e843a6  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e843ae  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e843b6  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e843be  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e843c6  4c8b8424d8000000        MOV R8,qword ptr [RSP + 0xd8]
00e843ce  89c1                    MOV ECX,EAX
00e843d0  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e843d8  84c9                    TEST CL,CL
00e843da  7407                    JZ 0x00e843e3
00e843dc  b901000000              MOV ECX,0x1
00e843e1  eb5d                    JMP 0x00e84440
00e843e3  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e843eb  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e843f3  e86835e9ff              CALL 0x00d17960
00e843f8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e84400  4839cb                  CMP RBX,RCX
00e84403  7404                    JZ 0x00e84409
00e84405  31c0                    XOR EAX,EAX
00e84407  eb10                    JMP 0x00e84419
00e84409  4889d9                  MOV RCX,RBX
00e8440c  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e84414  e8673358ff              CALL 0x00407780
00e84419  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e84421  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e84429  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e84431  89c1                    MOV ECX,EAX
00e84433  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e8443b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e84440  84c9                    TEST CL,CL
00e84442  0f840cffffff            JZ 0x00e84354
00e84448  4839f0                  CMP RAX,RSI
00e8444b  0f8d08040000            JGE 0x00e84859
00e84451  488b5738                MOV RDX,qword ptr [RDI + 0x38]
00e84455  4885d2                  TEST RDX,RDX
00e84458  7474                    JZ 0x00e844ce
00e8445a  803a00                  CMP byte ptr [RDX],0x0
00e8445d  756f                    JNZ 0x00e844ce
00e8445f  488d05ba7e0c00          LEA RAX,[0xf4c320]
00e84466  e815df58ff              CALL 0x00412380
00e8446b  488d0d4e600b00          LEA RCX,[0xf3a4c0]
00e84472  488908                  MOV qword ptr [RAX],RCX
00e84475  488d1594d5c600          LEA RDX,[0x1af1a10]
00e8447c  48895008                MOV qword ptr [RAX + 0x8],RDX
00e84480  48894810                MOV qword ptr [RAX + 0x10],RCX
00e84484  488d0d95d5c600          LEA RCX,[0x1af1a20]
00e8448b  48894818                MOV qword ptr [RAX + 0x18],RCX
00e8448f  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e84497  4889c1                  MOV RCX,RAX
00e8449a  bf02000000              MOV EDI,0x2
00e8449f  4889fe                  MOV RSI,RDI
00e844a2  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e844aa  e8f179e9ff              CALL 0x00d1bea0
00e844af  b890010000              MOV EAX,0x190
00e844b4  bbe9030000              MOV EBX,0x3e9
00e844b9  488d0dd56c2800          LEA RCX,[0x110b195]
00e844c0  bf1a000000              MOV EDI,0x1a
00e844c5  4881c418030000          ADD RSP,0x318
00e844cc  5d                      POP RBP
00e844cd  c3                      RET
00e844ce  4889fa                  MOV RDX,RDI
00e844d1  488b32                  MOV RSI,qword ptr [RDX]
00e844d4  48893424                MOV qword ptr [RSP],RSI
00e844d8  0f104208                MOVUPS XMM0,xmmword ptr [RDX + 0x8]
00e844dc  0f11442408              MOVUPS xmmword ptr [RSP + 0x8],XMM0
00e844e1  0f104218                MOVUPS XMM0,xmmword ptr [RDX + 0x18]
00e844e5  0f11442418              MOVUPS xmmword ptr [RSP + 0x18],XMM0
00e844ea  0f104228                MOVUPS XMM0,xmmword ptr [RDX + 0x28]
00e844ee  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e844f3  0f104238                MOVUPS XMM0,xmmword ptr [RDX + 0x38]
00e844f7  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e844fc  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e84504  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e8450c  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e84514  e827040000              CALL 0x00e84940
00e84519  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e8451e  4c8b642450              MOV R12,qword ptr [RSP + 0x50]
00e84523  4c8b6c2458              MOV R13,qword ptr [RSP + 0x58]
00e84528  440fb67c2448            MOVZX R15D,byte ptr [RSP + 0x48]
00e8452e  48837c246000            CMP qword ptr [RSP + 0x60],0x0
00e84534  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e8453c  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00e84544  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e8454c  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00e84554  4889b424e0010000        MOV qword ptr [RSP + 0x1e0],RSI
00e8455c  4c898424e8010000        MOV qword ptr [RSP + 0x1e8],R8
00e84564  4c898c24f0010000        MOV qword ptr [RSP + 0x1f0],R9
00e8456c  4c899424f8010000        MOV qword ptr [RSP + 0x1f8],R10
00e84574  4c899c2400020000        MOV qword ptr [RSP + 0x200],R11
00e8457c  488bb424c0010000        MOV RSI,qword ptr [RSP + 0x1c0]
00e84584  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00e8458c  0f108424c8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1c8]
00e84594  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00e8459c  0f108424d8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1d8]
00e845a4  0f11842490010000        MOVUPS xmmword ptr [RSP + 0x190],XMM0
00e845ac  0f108424e8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1e8]
00e845b4  0f118424a0010000        MOVUPS xmmword ptr [RSP + 0x1a0],XMM0
00e845bc  0f108424f8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1f8]
00e845c4  0f118424b0010000        MOVUPS xmmword ptr [RSP + 0x1b0],XMM0
00e845cc  0f854c020000            JNZ 0x00e8481e
00e845d2  4584ff                  TEST R15B,R15B
00e845d5  0f84c1000000            JZ 0x00e8469c
00e845db  4c89a42408010000        MOV qword ptr [RSP + 0x108],R12
00e845e3  4c89ac24b0000000        MOV qword ptr [RSP + 0xb0],R13
00e845eb  488d052e7d0c00          LEA RAX,[0xf4c320]
00e845f2  e889dd58ff              CALL 0x00412380
00e845f7  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e845ff  488d0dba5e0b00          LEA RCX,[0xf3a4c0]
00e84606  488908                  MOV qword ptr [RAX],RCX
00e84609  488d1530d4c600          LEA RDX,[0x1af1a40]
00e84610  48895008                MOV qword ptr [RAX + 0x8],RDX
00e84614  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e8461c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e84624  e8f7b658ff              CALL 0x0040fd20
00e84629  488d0d905e0b00          LEA RCX,[0xf3a4c0]
00e84630  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e84638  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8463c  833d9d4f410100          CMP dword ptr [0x022995e0],0x0
00e84643  7410                    JZ 0x00e84655
00e84645  e876f65eff              CALL 0x00473cc0
00e8464a  498903                  MOV qword ptr [R11],RAX
00e8464d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e84651  4d894308                MOV qword ptr [R11 + 0x8],R8
00e84655  48894218                MOV qword ptr [RDX + 0x18],RAX
00e84659  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e84661  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e84669  4889d1                  MOV RCX,RDX
00e8466c  bf02000000              MOV EDI,0x2
00e84671  4889fe                  MOV RSI,RDI
00e84674  e82778e9ff              CALL 0x00d1bea0
00e84679  b890010000              MOV EAX,0x190
00e8467e  bbe9030000              MOV EBX,0x3e9
00e84683  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e8468b  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e84693  4881c418030000          ADD RSP,0x318
00e8469a  5d                      POP RBP
00e8469b  c3                      RET
00e8469c  488d057dfd1e00          LEA RAX,[0x1074420]
00e846a3  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e846ab  e810b458ff              CALL 0x0040fac0
00e846b0  4889c3                  MOV RBX,RAX
00e846b3  488d0566fd1e00          LEA RAX,[0x1074420]
00e846ba  e8a1d569ff              CALL 0x00521c60
00e846bf  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e846c7  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e846cf  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e846d7  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e846df  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e846e6  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e846ee  ffd2                    CALL RDX
00e846f0  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e846f8  488d05e1601800          LEA RAX,[0x100a7e0]
00e846ff  90                      NOP
00e84700  e87bdc58ff              CALL 0x00412380
00e84705  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e8470d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e84711  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e84719  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8471d  833dbc4e410100          CMP dword ptr [0x022995e0],0x0
00e84724  750a                    JNZ 0x00e84730
00e84726  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e8472e  eb10                    JMP 0x00e84740
00e84730  e86bf55eff              CALL 0x00473ca0
00e84735  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e8473d  498913                  MOV qword ptr [R11],RDX
00e84740  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e84748  488910                  MOV qword ptr [RAX],RDX
00e8474b  488d1d4e23c700          LEA RBX,[0x1af6aa0]
00e84752  4889c1                  MOV RCX,RAX
00e84755  488d0544181200          LEA RAX,[0xfa5fa0]
00e8475c  0f1f4000                NOP dword ptr [RAX]
00e84760  e81bb858ff              CALL 0x0040ff80
00e84765  4885c0                  TEST RAX,RAX
00e84768  743c                    JZ 0x00e847a6
00e8476a  488d0d2f23c700          LEA RCX,[0x1af6aa0]
00e84771  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e84779  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e84781  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e84789  488d0550571800          LEA RAX,[0x1009ee0]
00e84790  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e84798  e823b358ff              CALL 0x0040fac0
00e8479d  488d0df46bc700          LEA RCX,[0x1afb398]
00e847a4  eb3a                    JMP 0x00e847e0
00e847a6  488d0df322c700          LEA RCX,[0x1af6aa0]
00e847ad  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e847b5  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e847bd  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e847c5  488d05b4821700          LEA RAX,[0xffca80]
00e847cc  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e847d4  e8e7b258ff              CALL 0x0040fac0
00e847d9  488d0de06bc700          LEA RCX,[0x1afb3c0]
00e847e0  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e847e8  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e847ec  833ded4d410100          CMP dword ptr [0x022995e0],0x0
00e847f3  7410                    JZ 0x00e84805
00e847f5  e8c6f45eff              CALL 0x00473cc0
00e847fa  498903                  MOV qword ptr [R11],RAX
00e847fd  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e84801  49897308                MOV qword ptr [R11 + 0x8],RSI
00e84805  48894248                MOV qword ptr [RDX + 0x48],RAX
00e84809  b8c8000000              MOV EAX,0xc8
00e8480e  31db                    XOR EBX,EBX
00e84810  31c9                    XOR ECX,ECX
00e84812  4889df                  MOV RDI,RBX
00e84815  4881c418030000          ADD RSP,0x318
00e8481c  5d                      POP RBP
00e8481d  c3                      RET
00e8481e  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e84826  488b1d6bdb3d01          MOV RBX,qword ptr [0x02262398]
00e8482d  488d058caa1000          LEA RAX,[0xf8f2c0]
00e84834  4889d1                  MOV RCX,RDX
00e84837  e8041d59ff              CALL 0x00416540
00e8483c  488b08                  MOV RCX,qword ptr [RAX]
00e8483f  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e84843  b8f4010000              MOV EAX,0x1f4
00e84848  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e84850  4881c418030000          ADD RSP,0x318
00e84857  5d                      POP RBP
00e84858  c3                      RET
00e84859  488d05c07a0c00          LEA RAX,[0xf4c320]
00e84860  e81bdb58ff              CALL 0x00412380
00e84865  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e8486d  488d0d4c5c0b00          LEA RCX,[0xf3a4c0]
00e84874  488908                  MOV qword ptr [RAX],RCX
00e84877  488d15b2d1c600          LEA RDX,[0x1af1a30]
00e8487e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e84882  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e8488a  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e8488e  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e84892  4889d8                  MOV RAX,RBX
00e84895  4889d3                  MOV RBX,RDX
00e84898  e883b458ff              CALL 0x0040fd20
00e8489d  488d0d1c5c0b00          LEA RCX,[0xf3a4c0]
00e848a4  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e848ac  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e848b0  833d294d410100          CMP dword ptr [0x022995e0],0x0
00e848b7  7410                    JZ 0x00e848c9
00e848b9  e802f45eff              CALL 0x00473cc0
00e848be  498903                  MOV qword ptr [R11],RAX
00e848c1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e848c5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e848c9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e848cd  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e848d5  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e848dd  4889d1                  MOV RCX,RDX
00e848e0  bf02000000              MOV EDI,0x2
00e848e5  4889fe                  MOV RSI,RDI
00e848e8  e8b375e9ff              CALL 0x00d1bea0
00e848ed  b890010000              MOV EAX,0x190
00e848f2  bbe9030000              MOV EBX,0x3e9
00e848f7  488d0dc7f02800          LEA RCX,[0x11139c5]
00e848fe  bf20000000              MOV EDI,0x20
00e84903  4881c418030000          ADD RSP,0x318
00e8490a  5d                      POP RBP
00e8490b  c3                      RET
00e8490c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e84911  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e84916  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8491b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e84920  e8bbd45eff              CALL 0x00471de0
00e84925  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8492a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8492f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e84934  e947f4ffff              JMP 0x00e83d80
