// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSR
// function_id: FUNC-0xe70180
// entry: 0xe70180  body_end(excl): 0xe70f58
// instructions: 620

00e70180  4c8da42450fcffff        LEA R12,[RSP + -0x3b0]
00e70188  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7018c  0f869a0d0000            JBE 0x00e70f2c
00e70192  55                      PUSH RBP
00e70193  4889e5                  MOV RBP,RSP
00e70196  4881ec28040000          SUB RSP,0x428
00e7019d  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e701a5  48899c2440040000        MOV qword ptr [RSP + 0x440],RBX
00e701ad  48898c2448040000        MOV qword ptr [RSP + 0x448],RCX
00e701b5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e701bc  4889c8                  MOV RAX,RCX
00e701bf  90                      NOP
00e701c0  ffd2                    CALL RDX
00e701c2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e701c7  7508                    JNZ 0x00e701d1
00e701c9  31c9                    XOR ECX,ECX
00e701cb  31db                    XOR EBX,EBX
00e701cd  31c0                    XOR EAX,EAX
00e701cf  eb42                    JMP 0x00e70213
00e701d1  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e701d9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e701e0  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e701e8  ffd2                    CALL RDX
00e701ea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e701ee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e701f2  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e701fa  488d059f581300          LEA RAX,[0xfa5aa0]
00e70201  e87afc59ff              CALL 0x0040fe80
00e70206  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e7020e  e80d1961ff              CALL 0x00481b20
00e70213  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e7021b  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e70223  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7022b  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00e70233  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7023a  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e70242  ffd6                    CALL RSI
00e70244  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e7024c  488d058da51900          LEA RAX,[0x100a7e0]
00e70253  e828215aff              CALL 0x00412380
00e70258  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e70260  48894808                MOV qword ptr [RAX + 0x8],RCX
00e70264  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e7026c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e70270  833d6993420100          CMP dword ptr [0x022995e0],0x0
00e70277  750a                    JNZ 0x00e70283
00e70279  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e70281  eb10                    JMP 0x00e70293
00e70283  e8183a60ff              CALL 0x00473ca0
00e70288  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e70290  498933                  MOV qword ptr [R11],RSI
00e70293  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7029b  488930                  MOV qword ptr [RAX],RSI
00e7029e  488d1dfb67c800          LEA RBX,[0x1af6aa0]
00e702a5  4889c1                  MOV RCX,RAX
00e702a8  488d05f15c1300          LEA RAX,[0xfa5fa0]
00e702af  e8ccfc59ff              CALL 0x0040ff80
00e702b4  4885c0                  TEST RAX,RAX
00e702b7  7445                    JZ 0x00e702fe
00e702b9  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e702c2  488d0dd767c800          LEA RCX,[0x1af6aa0]
00e702c9  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e702d1  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e702d9  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e702e1  488d05f89b1900          LEA RAX,[0x1009ee0]
00e702e8  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e702f0  e8cbf759ff              CALL 0x0040fac0
00e702f5  488d0d9cb0c800          LEA RCX,[0x1afb398]
00e702fc  eb43                    JMP 0x00e70341
00e702fe  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e70307  488d0d9267c800          LEA RCX,[0x1af6aa0]
00e7030e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e70316  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e7031e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e70326  488d0553c71800          LEA RAX,[0xffca80]
00e7032d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e70335  e886f759ff              CALL 0x0040fac0
00e7033a  488d0d7fb0c800          LEA RCX,[0x1afb3c0]
00e70341  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e70349  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7034d  833d8c92420100          CMP dword ptr [0x022995e0],0x0
00e70354  7410                    JZ 0x00e70366
00e70356  e8653960ff              CALL 0x00473cc0
00e7035b  498903                  MOV qword ptr [R11],RAX
00e7035e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e70362  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e70366  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7036a  488d052f782200          LEA RAX,[0x1097ba0]
00e70371  e80a205aff              CALL 0x00412380
00e70376  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e7037e  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e70386  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7038d  488d1d8c5a0a00          LEA RBX,[0xf15e20]
00e70394  4889c6                  MOV RSI,RAX
00e70397  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7039f  4889f1                  MOV RCX,RSI
00e703a2  ffd2                    CALL RDX
00e703a4  4885c0                  TEST RAX,RAX
00e703a7  0f841e010000            JZ 0x00e704cb
00e703ad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e703b1  4889d8                  MOV RAX,RBX
00e703b4  ffd1                    CALL RCX
00e703b6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e703be  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e703c6  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e703ce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e703d5  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e703dd  ffd2                    CALL RDX
00e703df  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e703e7  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e703ef  488d052abf0d00          LEA RAX,[0xf4c320]
00e703f6  e8851f5aff              CALL 0x00412380
00e703fb  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e70403  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e7040b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e70413  e808f959ff              CALL 0x0040fd20
00e70418  488d0da1a00c00          LEA RCX,[0xf3a4c0]
00e7041f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e70427  48890a                  MOV qword ptr [RDX],RCX
00e7042a  833daf91420100          CMP dword ptr [0x022995e0],0x0
00e70431  7410                    JZ 0x00e70443
00e70433  e8883860ff              CALL 0x00473cc0
00e70438  498903                  MOV qword ptr [R11],RAX
00e7043b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7043f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e70443  48894208                MOV qword ptr [RDX + 0x8],RAX
00e70447  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e7044f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e70457  e8c4f859ff              CALL 0x0040fd20
00e7045c  488d0d5da00c00          LEA RCX,[0xf3a4c0]
00e70463  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e7046b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7046f  833d6a91420100          CMP dword ptr [0x022995e0],0x0
00e70476  7410                    JZ 0x00e70488
00e70478  e8433860ff              CALL 0x00473cc0
00e7047d  498903                  MOV qword ptr [R11],RAX
00e70480  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e70484  4d894308                MOV qword ptr [R11 + 0x8],R8
00e70488  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7048c  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70494  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7049c  4889d1                  MOV RCX,RDX
00e7049f  bf02000000              MOV EDI,0x2
00e704a4  4889fe                  MOV RSI,RDI
00e704a7  e8f4b9eaff              CALL 0x00d1bea0
00e704ac  b890010000              MOV EAX,0x190
00e704b1  bbe9030000              MOV EBX,0x3e9
00e704b6  488d0d1f952a00          LEA RCX,[0x11199dc]
00e704bd  bf24000000              MOV EDI,0x24
00e704c2  4881c428040000          ADD RSP,0x428
00e704c9  5d                      POP RBP
00e704ca  c3                      RET
00e704cb  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e704d3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e704da  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e704e2  ffd2                    CALL RDX
00e704e4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e704ec  488d05eda21900          LEA RAX,[0x100a7e0]
00e704f3  e8881e5aff              CALL 0x00412380
00e704f8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e70500  48894808                MOV qword ptr [RAX + 0x8],RCX
00e70504  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7050c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e70510  833dc990420100          CMP dword ptr [0x022995e0],0x0
00e70517  750a                    JNZ 0x00e70523
00e70519  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e70521  eb10                    JMP 0x00e70533
00e70523  e8783760ff              CALL 0x00473ca0
00e70528  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e70530  498913                  MOV qword ptr [R11],RDX
00e70533  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e7053b  488910                  MOV qword ptr [RAX],RDX
00e7053e  488d1d5b65c800          LEA RBX,[0x1af6aa0]
00e70545  4889c1                  MOV RCX,RAX
00e70548  488d05515a1300          LEA RAX,[0xfa5fa0]
00e7054f  e82cfa59ff              CALL 0x0040ff80
00e70554  4885c0                  TEST RAX,RAX
00e70557  743c                    JZ 0x00e70595
00e70559  488d0d4065c800          LEA RCX,[0x1af6aa0]
00e70560  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e70568  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e70570  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e70578  488d0561991900          LEA RAX,[0x1009ee0]
00e7057f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e70587  e834f559ff              CALL 0x0040fac0
00e7058c  488d0d05aec800          LEA RCX,[0x1afb398]
00e70593  eb3a                    JMP 0x00e705cf
00e70595  488d0d0465c800          LEA RCX,[0x1af6aa0]
00e7059c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e705a4  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e705ac  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e705b4  488d05c5c41800          LEA RAX,[0xffca80]
00e705bb  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e705c3  e8f8f459ff              CALL 0x0040fac0
00e705c8  488d0df1adc800          LEA RCX,[0x1afb3c0]
00e705cf  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e705d7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e705db  833dfe8f420100          CMP dword ptr [0x022995e0],0x0
00e705e2  7410                    JZ 0x00e705f4
00e705e4  e8d73660ff              CALL 0x00473cc0
00e705e9  498903                  MOV qword ptr [R11],RAX
00e705ec  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e705f0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e705f4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e705f8  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70600  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e70608  e813a5eaff              CALL 0x00d1ab20
00e7060d  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e70615  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e7061d  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e70626  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e7062e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e70637  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e70640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e70645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7064a  e8333d60ff              CALL 0x00474382
00e7064f  488b6d00                MOV RBP,qword ptr [RBP]
00e70653  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e7065b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7065f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e70663  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e70667  4889c7                  MOV RDI,RAX
00e7066a  4889f0                  MOV RAX,RSI
00e7066d  4889de                  MOV RSI,RBX
00e70670  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e70678  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e70680  ffd2                    CALL RDX
00e70682  488b1424                MOV RDX,qword ptr [RSP]
00e70686  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e7068e  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e70696  488d742408              LEA RSI,[RSP + 0x8]
00e7069b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e706a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e706a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e706aa  e8214060ff              CALL 0x004746d0
00e706af  488b6d00                MOV RBP,qword ptr [RBP]
00e706b3  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e706bb  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e706c3  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e706cb  488db42418030000        LEA RSI,[RSP + 0x318]
00e706d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e706dc  0f1f4000                NOP dword ptr [RAX]
00e706e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e706e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e706ea  e8e13f60ff              CALL 0x004746d0
00e706ef  488b6d00                MOV RBP,qword ptr [RBP]
00e706f3  4885c0                  TEST RAX,RAX
00e706f6  0f859d000000            JNZ 0x00e70799
00e706fc  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e70704  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00e70709  751f                    JNZ 0x00e7072a
00e7070b  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e70713  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e7071b  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e70723  31c0                    XOR EAX,EAX
00e70725  e9df060000              JMP 0x00e70e09
00e7072a  488d05efbb0d00          LEA RAX,[0xf4c320]
00e70731  e84a1c5aff              CALL 0x00412380
00e70736  488d0d839d0c00          LEA RCX,[0xf3a4c0]
00e7073d  488908                  MOV qword ptr [RAX],RCX
00e70740  488d15c912c800          LEA RDX,[0x1af1a10]
00e70747  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7074b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7074f  488d0daa13c800          LEA RCX,[0x1af1b00]
00e70756  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7075a  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e70762  4889c1                  MOV RCX,RAX
00e70765  bf02000000              MOV EDI,0x2
00e7076a  4889fe                  MOV RSI,RDI
00e7076d  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70775  e826b7eaff              CALL 0x00d1bea0
00e7077a  b890010000              MOV EAX,0x190
00e7077f  bbe9030000              MOV EBX,0x3e9
00e70784  488d0d58aa2900          LEA RCX,[0x110b1e3]
00e7078b  bf1a000000              MOV EDI,0x1a
00e70790  4881c428040000          ADD RSP,0x428
00e70797  5d                      POP RBP
00e70798  c3                      RET
00e70799  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e707a1  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e707a9  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e707b1  488b05f81b3f01          MOV RAX,qword ptr [0x022623b0]
00e707b8  f20f10056810c900        MOVSD XMM0,qword ptr [0x01b01828]
00e707c0  488b1d6910c900          MOV RBX,qword ptr [0x01b01830]
00e707c7  488b0d6a10c900          MOV RCX,qword ptr [0x01b01838]
00e707ce  488b3d6b10c900          MOV RDI,qword ptr [0x01b01840]
00e707d5  488b356c10c900          MOV RSI,qword ptr [0x01b01848]
00e707dc  4c8b056d10c900          MOV R8,qword ptr [0x01b01850]
00e707e3  4c8b0d6e10c900          MOV R9,qword ptr [0x01b01858]
00e707ea  4c8b156f10c900          MOV R10,qword ptr [0x01b01860]
00e707f1  e84a91e8ff              CALL 0x00cf9940
00e707f6  488d05231e1d00          LEA RAX,[0x1042620]
00e707fd  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e70805  e8b6f259ff              CALL 0x0040fac0
00e7080a  4889c3                  MOV RBX,RAX
00e7080d  488d050c1e1d00          LEA RAX,[0x1042620]
00e70814  e847146bff              CALL 0x00521c60
00e70819  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e70821  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e70829  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70831  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e70839  e822b1eaff              CALL 0x00d1b960
00e7083e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e70846  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e7084e  488d7fe0                LEA RDI,[RDI + -0x20]
00e70852  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7085b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e70860  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e70865  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7086a  e81c3b60ff              CALL 0x0047438b
00e7086f  488b6d00                MOV RBP,qword ptr [RBP]
00e70873  488d15469c0c00          LEA RDX,[0xf3a4c0]
00e7087a  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e70882  4c8d1dd710c800          LEA R11,[0x1af1960]
00e70889  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e70891  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e70899  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e708a1  31c0                    XOR EAX,EAX
00e708a3  e8588f5eff              CALL 0x00459800
00e708a8  e873f459ff              CALL 0x0040fd20
00e708ad  488d150c9c0c00          LEA RDX,[0xf3a4c0]
00e708b4  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e708bc  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e708c4  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e708cc  4c8d1dad10c800          LEA R11,[0x1af1980]
00e708d3  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00e708db  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e708e3  4d85db                  TEST R11,R11
00e708e6  7406                    JZ 0x00e708ee
00e708e8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e708ec  eb03                    JMP 0x00e708f1
00e708ee  4c89d8                  MOV RAX,R11
00e708f1  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e708f9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e70901  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e70909  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e70911  488d0d7810c800          LEA RCX,[0x1af1990]
00e70918  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e70920  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e70928  e873f359ff              CALL 0x0040fca0
00e7092d  488d0d0c9d0c00          LEA RCX,[0xf3a640]
00e70934  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e7093c  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e70944  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e70949  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e70952  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e7095a  bb02000000              MOV EBX,0x2
00e7095f  31ff                    XOR EDI,EDI
00e70961  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e70969  41b806000000            MOV R8D,0x6
00e7096f  4d89c1                  MOV R9,R8
00e70972  31c9                    XOR ECX,ECX
00e70974  e8474fc6ff              CALL 0x00ad58c0
00e70979  4889e7                  MOV RDI,RSP
00e7097c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e70984  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e70989  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7098e  e82f3d60ff              CALL 0x004746c2
00e70993  488b6d00                MOV RBP,qword ptr [RBP]
00e70997  e804ac0000              CALL 0x00e7b5a0
00e7099c  0f1f4000                NOP dword ptr [RAX]
00e709a0  84c0                    TEST AL,AL
00e709a2  0f85e6030000            JNZ 0x00e70d8e
00e709a8  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e709b0  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e709b8  e883d4eaff              CALL 0x00d1de40
00e709bd  488dbc2498030000        LEA RDI,[RSP + 0x398]
00e709c5  488d7fd0                LEA RDI,[RDI + -0x30]
00e709c9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e709ce  488d6c24f0              LEA RBP,[RSP + -0x10]
00e709d3  e8a13960ff              CALL 0x00474379
00e709d8  488b6d00                MOV RBP,qword ptr [RBP]
00e709dc  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e709e4  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e709ec  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e709f4  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e709fc  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e70a04  488b11                  MOV RDX,qword ptr [RCX]
00e70a07  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e70a0b  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e70a13  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00e70a1b  48c78424c803000001000000  MOV qword ptr [RSP + 0x3c8],0x1
00e70a27  48c78424d803000000020000  MOV qword ptr [RSP + 0x3d8],0x200
00e70a33  48c78424d003000000020000  MOV qword ptr [RSP + 0x3d0],0x200
00e70a3f  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e70a47  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e70a4f  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e70a57  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e70a5b  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e70a5f  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e70a63  4889e7                  MOV RDI,RSP
00e70a66  488db42498030000        LEA RSI,[RSP + 0x398]
00e70a6e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e70a77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e70a80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e70a85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e70a8a  e8333c60ff              CALL 0x004746c2
00e70a8f  488b6d00                MOV RBP,qword ptr [RBP]
00e70a93  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00e70a9b  4889ca                  MOV RDX,RCX
00e70a9e  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e70aa6  ffd2                    CALL RDX
00e70aa8  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e70ab0  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e70ab8  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e70ac0  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e70ac8  4885f6                  TEST RSI,RSI
00e70acb  0f85c4000000            JNZ 0x00e70b95
00e70ad1  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e70ad9  0f1f8000000000          NOP dword ptr [RAX]
00e70ae0  4881fa98750000          CMP RDX,0x7598
00e70ae7  747a                    JZ 0x00e70b63
00e70ae9  4881fa97750000          CMP RDX,0x7597
00e70af0  743f                    JZ 0x00e70b31
00e70af2  4889f8                  MOV RAX,RDI
00e70af5  e8a6f159ff              CALL 0x0040fca0
00e70afa  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e70b02  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e70b09  488d1d9c512900          LEA RBX,[0x1105cac]
00e70b10  488d3d299b0c00          LEA RDI,[0xf3a640]
00e70b17  4889c6                  MOV RSI,RAX
00e70b1a  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e70b22  4889ca                  MOV RDX,RCX
00e70b25  b916000000              MOV ECX,0x16
00e70b2a  ffd2                    CALL RDX
00e70b2c  e948020000              JMP 0x00e70d79
00e70b31  488b1d60183f01          MOV RBX,qword ptr [0x02262398]
00e70b38  488d0581e71100          LEA RAX,[0xf8f2c0]
00e70b3f  b9ee030000              MOV ECX,0x3ee
00e70b44  e8f7595aff              CALL 0x00416540
00e70b49  488b08                  MOV RCX,qword ptr [RAX]
00e70b4c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e70b50  b891010000              MOV EAX,0x191
00e70b55  bbee030000              MOV EBX,0x3ee
00e70b5a  4881c428040000          ADD RSP,0x428
00e70b61  5d                      POP RBP
00e70b62  c3                      RET
00e70b63  488b1d2e183f01          MOV RBX,qword ptr [0x02262398]
00e70b6a  488d054fe71100          LEA RAX,[0xf8f2c0]
00e70b71  b9ec030000              MOV ECX,0x3ec
00e70b76  e8c5595aff              CALL 0x00416540
00e70b7b  488b08                  MOV RCX,qword ptr [RAX]
00e70b7e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e70b82  b891010000              MOV EAX,0x191
00e70b87  bbec030000              MOV EBX,0x3ec
00e70b8c  4881c428040000          ADD RSP,0x428
00e70b93  5d                      POP RBP
00e70b94  c3                      RET
00e70b95  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e70b9d  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e70ba5  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e70bad  488b05fc173f01          MOV RAX,qword ptr [0x022623b0]
00e70bb4  f20f10052c0dc900        MOVSD XMM0,qword ptr [0x01b018e8]
00e70bbc  488b1d2d0dc900          MOV RBX,qword ptr [0x01b018f0]
00e70bc3  488b0d2e0dc900          MOV RCX,qword ptr [0x01b018f8]
00e70bca  488b3d2f0dc900          MOV RDI,qword ptr [0x01b01900]
00e70bd1  488b35300dc900          MOV RSI,qword ptr [0x01b01908]
00e70bd8  4c8b05310dc900          MOV R8,qword ptr [0x01b01910]
00e70bdf  4c8b0d320dc900          MOV R9,qword ptr [0x01b01918]
00e70be6  4c8b15330dc900          MOV R10,qword ptr [0x01b01920]
00e70bed  e84e8de8ff              CALL 0x00cf9940
00e70bf2  488d0567eb1900          LEA RAX,[0x100f760]
00e70bf9  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e70c01  e8baee59ff              CALL 0x0040fac0
00e70c06  4889c3                  MOV RBX,RAX
00e70c09  488d0550eb1900          LEA RAX,[0x100f760]
00e70c10  e84b106bff              CALL 0x00521c60
00e70c15  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e70c1d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e70c25  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70c2d  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e70c35  e826adeaff              CALL 0x00d1b960
00e70c3a  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e70c42  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e70c4a  488d7fe0                LEA RDI,[RDI + -0x20]
00e70c4e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e70c57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e70c60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e70c65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e70c6a  e81c3760ff              CALL 0x0047438b
00e70c6f  488b6d00                MOV RBP,qword ptr [RBP]
00e70c73  488d1546980c00          LEA RDX,[0xf3a4c0]
00e70c7a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e70c82  4c8d1d870ec800          LEA R11,[0x1af1b10]
00e70c89  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e70c91  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e70c99  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e70ca1  31c0                    XOR EAX,EAX
00e70ca3  e8588b5eff              CALL 0x00459800
00e70ca8  e873f059ff              CALL 0x0040fd20
00e70cad  488d150c980c00          LEA RDX,[0xf3a4c0]
00e70cb4  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e70cbc  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e70cc4  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e70ccc  4c8d1dad0cc800          LEA R11,[0x1af1980]
00e70cd3  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e70cdb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e70ce3  4d85db                  TEST R11,R11
00e70ce6  7406                    JZ 0x00e70cee
00e70ce8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e70cec  eb03                    JMP 0x00e70cf1
00e70cee  4c89de                  MOV RSI,R11
00e70cf1  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e70cf9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e70d01  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e70d09  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e70d11  488d0d780cc800          LEA RCX,[0x1af1990]
00e70d18  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e70d20  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e70d28  e873ef59ff              CALL 0x0040fca0
00e70d2d  488d0d0c990c00          LEA RCX,[0xf3a640]
00e70d34  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e70d3c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e70d44  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e70d49  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e70d52  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e70d5a  bb02000000              MOV EBX,0x2
00e70d5f  31c9                    XOR ECX,ECX
00e70d61  31ff                    XOR EDI,EDI
00e70d63  488db42428020000        LEA RSI,[RSP + 0x228]
00e70d6b  41b806000000            MOV R8D,0x6
00e70d71  4d89c1                  MOV R9,R8
00e70d74  e8474bc6ff              CALL 0x00ad58c0
00e70d79  b8c8000000              MOV EAX,0xc8
00e70d7e  31db                    XOR EBX,EBX
00e70d80  31c9                    XOR ECX,ECX
00e70d82  4889df                  MOV RDI,RBX
00e70d85  4881c428040000          ADD RSP,0x428
00e70d8c  5d                      POP RBP
00e70d8d  c3                      RET
00e70d8e  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e70d96  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e70d9e  488d059bba0d00          LEA RAX,[0xf4c840]
00e70da5  e8d6155aff              CALL 0x00412380
00e70daa  488d0d0f970c00          LEA RCX,[0xf3a4c0]
00e70db1  488908                  MOV qword ptr [RAX],RCX
00e70db4  488d0df50cc800          LEA RCX,[0x1af1ab0]
00e70dbb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e70dbf  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e70dc7  4889c1                  MOV RCX,RAX
00e70dca  bf01000000              MOV EDI,0x1
00e70dcf  4889fe                  MOV RSI,RDI
00e70dd2  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70dda  e8c1b0eaff              CALL 0x00d1bea0
00e70ddf  b890010000              MOV EAX,0x190
00e70de4  bbe9030000              MOV EBX,0x3e9
00e70de9  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e70df1  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e70df9  4881c428040000          ADD RSP,0x428
00e70e00  5d                      POP RBP
00e70e01  c3                      RET
00e70e02  4883c220                ADD RDX,0x20
00e70e06  48ffc0                  INC RAX
00e70e09  4c39c0                  CMP RAX,R8
00e70e0c  7d66                    JGE 0x00e70e74
00e70e0e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e70e12  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e70e16  75ea                    JNZ 0x00e70e02
00e70e18  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e70e20  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e70e28  488b1a                  MOV RBX,qword ptr [RDX]
00e70e2b  488b06                  MOV RAX,qword ptr [RSI]
00e70e2e  e84d6959ff              CALL 0x00407780
00e70e33  84c0                    TEST AL,AL
00e70e35  7522                    JNZ 0x00e70e59
00e70e37  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e70e3f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e70e47  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e70e4f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e70e57  eba9                    JMP 0x00e70e02
00e70e59  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e70e61  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e70e69  4839d1                  CMP RCX,RDX
00e70e6c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e70e74  0f8cfffaffff            JL 0x00e70979
00e70e7a  488d059fb40d00          LEA RAX,[0xf4c320]
00e70e81  e8fa145aff              CALL 0x00412380
00e70e86  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e70e8e  488d0d2b960c00          LEA RCX,[0xf3a4c0]
00e70e95  488908                  MOV qword ptr [RAX],RCX
00e70e98  488d15910bc800          LEA RDX,[0x1af1a30]
00e70e9f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e70ea3  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e70eab  488b1a                  MOV RBX,qword ptr [RDX]
00e70eae  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e70eb2  4889d8                  MOV RAX,RBX
00e70eb5  4889d3                  MOV RBX,RDX
00e70eb8  e863ee59ff              CALL 0x0040fd20
00e70ebd  488d0dfc950c00          LEA RCX,[0xf3a4c0]
00e70ec4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e70ecc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e70ed0  833d0987420100          CMP dword ptr [0x022995e0],0x0
00e70ed7  7410                    JZ 0x00e70ee9
00e70ed9  e8e22d60ff              CALL 0x00473cc0
00e70ede  498903                  MOV qword ptr [R11],RAX
00e70ee1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e70ee5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e70ee9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e70eed  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e70ef5  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e70efd  4889d1                  MOV RCX,RDX
00e70f00  bf02000000              MOV EDI,0x2
00e70f05  4889fe                  MOV RSI,RDI
00e70f08  e893afeaff              CALL 0x00d1bea0
00e70f0d  b890010000              MOV EAX,0x190
00e70f12  bbe9030000              MOV EBX,0x3e9
00e70f17  488d0da72a2a00          LEA RCX,[0x11139c5]
00e70f1e  bf20000000              MOV EDI,0x20
00e70f23  4881c428040000          ADD RSP,0x428
00e70f2a  5d                      POP RBP
00e70f2b  c3                      RET
00e70f2c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e70f31  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e70f36  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e70f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e70f40  e89b0e60ff              CALL 0x00471de0
00e70f45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e70f4a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e70f4f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e70f54  e927f2ffff              JMP 0x00e70180
