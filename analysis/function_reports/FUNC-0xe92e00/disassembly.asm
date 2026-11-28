// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearch
// function_id: FUNC-0xe92e00
// entry: 0xe92e00  body_end(excl): 0xe934f8
// instructions: 324

00e92e00  4c8da42468faffff        LEA R12,[RSP + -0x598]
00e92e08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e92e0c  0f86bc060000            JBE 0x00e934ce
00e92e12  55                      PUSH RBP
00e92e13  4889e5                  MOV RBP,RSP
00e92e16  4881ec10060000          SUB RSP,0x610
00e92e1d  48899c2428060000        MOV qword ptr [RSP + 0x628],RBX
00e92e25  48898c2430060000        MOV qword ptr [RSP + 0x630],RCX
00e92e2d  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e92e35  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e92e3c  4889c8                  MOV RAX,RCX
00e92e3f  90                      NOP
00e92e40  ffd2                    CALL RDX
00e92e42  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e92e47  7508                    JNZ 0x00e92e51
00e92e49  31c9                    XOR ECX,ECX
00e92e4b  31db                    XOR EBX,EBX
00e92e4d  31c0                    XOR EAX,EAX
00e92e4f  eb42                    JMP 0x00e92e93
00e92e51  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e92e59  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e92e60  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e92e68  ffd2                    CALL RDX
00e92e6a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e92e6e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e92e72  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e92e7a  488d051f2c1100          LEA RAX,[0xfa5aa0]
00e92e81  e8facf57ff              CALL 0x0040fe80
00e92e86  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00e92e8e  e88dec5eff              CALL 0x00481b20
00e92e93  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e92e9b  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e92ea3  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e92eab  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e92eb3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e92eba  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e92ec2  ffd6                    CALL RSI
00e92ec4  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e92ecc  488d050d791700          LEA RAX,[0x100a7e0]
00e92ed3  e8a8f457ff              CALL 0x00412380
00e92ed8  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e92ee0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e92ee4  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e92eec  48894810                MOV qword ptr [RAX + 0x10],RCX
00e92ef0  833de966400100          CMP dword ptr [0x022995e0],0x0
00e92ef7  750a                    JNZ 0x00e92f03
00e92ef9  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e92f01  eb10                    JMP 0x00e92f13
00e92f03  e8980d5eff              CALL 0x00473ca0
00e92f08  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e92f10  498913                  MOV qword ptr [R11],RDX
00e92f13  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e92f1b  488910                  MOV qword ptr [RAX],RDX
00e92f1e  488d1d7b3bc600          LEA RBX,[0x1af6aa0]
00e92f25  4889c1                  MOV RCX,RAX
00e92f28  488d0571301100          LEA RAX,[0xfa5fa0]
00e92f2f  e84cd057ff              CALL 0x0040ff80
00e92f34  4885c0                  TEST RAX,RAX
00e92f37  7445                    JZ 0x00e92f7e
00e92f39  440f11bc2450030000      MOVUPS xmmword ptr [RSP + 0x350],XMM15
00e92f42  488d0d573bc600          LEA RCX,[0x1af6aa0]
00e92f49  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e92f51  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e92f59  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00e92f61  488d05786f1700          LEA RAX,[0x1009ee0]
00e92f68  488d9c2450030000        LEA RBX,[RSP + 0x350]
00e92f70  e84bcb57ff              CALL 0x0040fac0
00e92f75  488d0d1c84c600          LEA RCX,[0x1afb398]
00e92f7c  eb43                    JMP 0x00e92fc1
00e92f7e  440f11bc2440030000      MOVUPS xmmword ptr [RSP + 0x340],XMM15
00e92f87  488d0d123bc600          LEA RCX,[0x1af6aa0]
00e92f8e  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e92f96  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e92f9e  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00e92fa6  488d05d39a1600          LEA RAX,[0xffca80]
00e92fad  488d9c2440030000        LEA RBX,[RSP + 0x340]
00e92fb5  e806cb57ff              CALL 0x0040fac0
00e92fba  488d0dff83c600          LEA RCX,[0x1afb3c0]
00e92fc1  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e92fc9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e92fcd  833d0c66400100          CMP dword ptr [0x022995e0],0x0
00e92fd4  7410                    JZ 0x00e92fe6
00e92fd6  e8e50c5eff              CALL 0x00473cc0
00e92fdb  498903                  MOV qword ptr [R11],RAX
00e92fde  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e92fe2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e92fe6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e92fea  488d05ef292300          LEA RAX,[0x10c59e0]
00e92ff1  e88af357ff              CALL 0x00412380
00e92ff6  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e92ffe  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e93006  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e9300d  488d1d4c270800          LEA RBX,[0xf15760]
00e93014  4889c6                  MOV RSI,RAX
00e93017  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e9301f  4889f1                  MOV RCX,RSI
00e93022  ffd2                    CALL RDX
00e93024  4885c0                  TEST RAX,RAX
00e93027  0f841e010000            JZ 0x00e9314b
00e9302d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e93031  4889d8                  MOV RAX,RBX
00e93034  ffd1                    CALL RCX
00e93036  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e9303e  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e93046  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e9304e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e93055  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e9305d  ffd2                    CALL RDX
00e9305f  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e93067  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e9306f  488d05aa920b00          LEA RAX,[0xf4c320]
00e93076  e805f357ff              CALL 0x00412380
00e9307b  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e93083  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e9308b  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e93093  e888cc57ff              CALL 0x0040fd20
00e93098  488d0d21740a00          LEA RCX,[0xf3a4c0]
00e9309f  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e930a7  48890a                  MOV qword ptr [RDX],RCX
00e930aa  833d2f65400100          CMP dword ptr [0x022995e0],0x0
00e930b1  7410                    JZ 0x00e930c3
00e930b3  e8080c5eff              CALL 0x00473cc0
00e930b8  498903                  MOV qword ptr [R11],RAX
00e930bb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e930bf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e930c3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e930c7  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e930cf  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00e930d7  e844cc57ff              CALL 0x0040fd20
00e930dc  488d0ddd730a00          LEA RCX,[0xf3a4c0]
00e930e3  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e930eb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e930ef  833dea64400100          CMP dword ptr [0x022995e0],0x0
00e930f6  7410                    JZ 0x00e93108
00e930f8  e8c30b5eff              CALL 0x00473cc0
00e930fd  498903                  MOV qword ptr [R11],RAX
00e93100  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e93104  4d894308                MOV qword ptr [R11 + 0x8],R8
00e93108  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9310c  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e93114  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e9311c  4889d1                  MOV RCX,RDX
00e9311f  bf02000000              MOV EDI,0x2
00e93124  4889fe                  MOV RSI,RDI
00e93127  e8748de8ff              CALL 0x00d1bea0
00e9312c  b890010000              MOV EAX,0x190
00e93131  bbe9030000              MOV EBX,0x3e9
00e93136  488d0d9f682800          LEA RCX,[0x11199dc]
00e9313d  bf24000000              MOV EDI,0x24
00e93142  4881c410060000          ADD RSP,0x610
00e93149  5d                      POP RBP
00e9314a  c3                      RET
00e9314b  440f11bc24b8040000      MOVUPS xmmword ptr [RSP + 0x4b8],XMM15
00e93154  488dbc24c0040000        LEA RDI,[RSP + 0x4c0]
00e9315c  488d7fd0                LEA RDI,[RDI + -0x30]
00e93160  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93165  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9316a  e8c5115eff              CALL 0x00474334
00e9316f  488b6d00                MOV RBP,qword ptr [RBP]
00e93173  488bb42438030000        MOV RSI,qword ptr [RSP + 0x338]
00e9317b  488b16                  MOV RDX,qword ptr [RSI]
00e9317e  48891424                MOV qword ptr [RSP],RDX
00e93182  488d5608                LEA RDX,[RSI + 0x8]
00e93186  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e9318e  488d7c2408              LEA RDI,[RSP + 0x8]
00e93193  4889d6                  MOV RSI,RDX
00e93196  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9319f  90                      NOP
00e931a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e931a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e931aa  e86b145eff              CALL 0x0047461a
00e931af  488b6d00                MOV RBP,qword ptr [RBP]
00e931b3  488b9c2428060000        MOV RBX,qword ptr [RSP + 0x628]
00e931bb  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e931c3  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e931cb  e830030000              CALL 0x00e93500
00e931d0  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e931d8  48899424b8040000        MOV qword ptr [RSP + 0x4b8],RDX
00e931e0  488dbc24c0040000        LEA RDI,[RSP + 0x4c0]
00e931e8  488db42460010000        LEA RSI,[RSP + 0x160]
00e931f0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e931f9  0f1f8000000000          NOP dword ptr [RAX]
00e93200  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93205  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9320a  e80b145eff              CALL 0x0047461a
00e9320f  488b6d00                MOV RBP,qword ptr [RBP]
00e93213  488b9424b8040000        MOV RDX,qword ptr [RSP + 0x4b8]
00e9321b  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e93223  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e9322b  488db424c0040000        LEA RSI,[RSP + 0x4c0]
00e93233  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9323c  0f1f4000                NOP dword ptr [RAX]
00e93240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93245  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9324a  e8cb135eff              CALL 0x0047461a
00e9324f  488b6d00                MOV RBP,qword ptr [RBP]
00e93253  4885c0                  TEST RAX,RAX
00e93256  0f849b000000            JZ 0x00e932f7
00e9325c  0f1f4000                NOP dword ptr [RAX]
00e93260  4881f984270000          CMP RCX,0x2784
00e93267  7429                    JZ 0x00e93292
00e93269  4881f985270000          CMP RCX,0x2785
00e93270  7420                    JZ 0x00e93292
00e93272  4881f987270000          CMP RCX,0x2787
00e93279  7417                    JZ 0x00e93292
00e9327b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e93280  4881f978270000          CMP RCX,0x2778
00e93287  7409                    JZ 0x00e93292
00e93289  4881f979270000          CMP RCX,0x2779
00e93290  752d                    JNZ 0x00e932bf
00e93292  488b1dfff03c01          MOV RBX,qword ptr [0x02262398]
00e93299  488d0520c00f00          LEA RAX,[0xf8f2c0]
00e932a0  e89b3258ff              CALL 0x00416540
00e932a5  488b08                  MOV RCX,qword ptr [RAX]
00e932a8  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e932ac  b890010000              MOV EAX,0x190
00e932b1  bbe9030000              MOV EBX,0x3e9
00e932b6  4881c410060000          ADD RSP,0x610
00e932bd  5d                      POP RBP
00e932be  c3                      RET
00e932bf  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e932c7  488b1dcaf03c01          MOV RBX,qword ptr [0x02262398]
00e932ce  488d05ebbf0f00          LEA RAX,[0xf8f2c0]
00e932d5  e8663258ff              CALL 0x00416540
00e932da  488b08                  MOV RCX,qword ptr [RAX]
00e932dd  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e932e1  b8f4010000              MOV EAX,0x1f4
00e932e6  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e932ee  4881c410060000          ADD RSP,0x610
00e932f5  5d                      POP RBP
00e932f6  c3                      RET
00e932f7  833de262400100          CMP dword ptr [0x022995e0],0x0
00e932fe  6690                    NOP
00e93300  741c                    JZ 0x00e9331e
00e93302  488d05d7262300          LEA RAX,[0x10c59e0]
00e93309  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e93311  488d8c2460030000        LEA RCX,[RSP + 0x360]
00e93319  e8025858ff              CALL 0x00418b20
00e9331e  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e93326  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e9332e  48890b                  MOV qword ptr [RBX],RCX
00e93331  488bbc2408030000        MOV RDI,qword ptr [RSP + 0x308]
00e93339  488db42468030000        LEA RSI,[RSP + 0x368]
00e93341  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93346  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9334b  e8ca125eff              CALL 0x0047461a
00e93350  488b6d00                MOV RBP,qword ptr [RBP]
00e93354  488d0585262300          LEA RAX,[0x10c59e0]
00e9335b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e93360  e85bc757ff              CALL 0x0040fac0
00e93365  4889c3                  MOV RBX,RAX
00e93368  488d0571262300          LEA RAX,[0x10c59e0]
00e9336f  e8ece868ff              CALL 0x00521c60
00e93374  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e9337c  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e93384  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e9338c  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e93394  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e9339b  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e933a3  ffd2                    CALL RDX
00e933a5  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e933ad  488d052c741700          LEA RAX,[0x100a7e0]
00e933b4  e8c7ef57ff              CALL 0x00412380
00e933b9  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e933c1  48894808                MOV qword ptr [RAX + 0x8],RCX
00e933c5  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e933cd  48894810                MOV qword ptr [RAX + 0x10],RCX
00e933d1  833d0862400100          CMP dword ptr [0x022995e0],0x0
00e933d8  750a                    JNZ 0x00e933e4
00e933da  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e933e2  eb10                    JMP 0x00e933f4
00e933e4  e8b7085eff              CALL 0x00473ca0
00e933e9  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e933f1  498913                  MOV qword ptr [R11],RDX
00e933f4  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e933fc  488910                  MOV qword ptr [RAX],RDX
00e933ff  488d1d9a36c600          LEA RBX,[0x1af6aa0]
00e93406  4889c1                  MOV RCX,RAX
00e93409  488d05902b1100          LEA RAX,[0xfa5fa0]
00e93410  e86bcb57ff              CALL 0x0040ff80
00e93415  4885c0                  TEST RAX,RAX
00e93418  743c                    JZ 0x00e93456
00e9341a  488d0d7f36c600          LEA RCX,[0x1af6aa0]
00e93421  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e93429  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e93431  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e93439  488d05a06a1700          LEA RAX,[0x1009ee0]
00e93440  488d9c2450030000        LEA RBX,[RSP + 0x350]
00e93448  e873c657ff              CALL 0x0040fac0
00e9344d  488d0d447fc600          LEA RCX,[0x1afb398]
00e93454  eb3a                    JMP 0x00e93490
00e93456  488d0d4336c600          LEA RCX,[0x1af6aa0]
00e9345d  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e93465  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e9346d  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e93475  488d0504961600          LEA RAX,[0xffca80]
00e9347c  488d9c2440030000        LEA RBX,[RSP + 0x340]
00e93484  e837c657ff              CALL 0x0040fac0
00e93489  488d0d307fc600          LEA RCX,[0x1afb3c0]
00e93490  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e93498  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e9349c  833d3d61400100          CMP dword ptr [0x022995e0],0x0
00e934a3  7410                    JZ 0x00e934b5
00e934a5  e816085eff              CALL 0x00473cc0
00e934aa  498903                  MOV qword ptr [R11],RAX
00e934ad  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e934b1  49897308                MOV qword ptr [R11 + 0x8],RSI
00e934b5  48894248                MOV qword ptr [RDX + 0x48],RAX
00e934b9  b8c8000000              MOV EAX,0xc8
00e934be  31db                    XOR EBX,EBX
00e934c0  31c9                    XOR ECX,ECX
00e934c2  4889df                  MOV RDI,RBX
00e934c5  4881c410060000          ADD RSP,0x610
00e934cc  5d                      POP RBP
00e934cd  c3                      RET
00e934ce  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e934d3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e934d8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e934dd  0f1f00                  NOP dword ptr [RAX]
00e934e0  e8fbe85dff              CALL 0x00471de0
00e934e5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e934ea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e934ef  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e934f4  e907f9ffff              JMP 0x00e92e00
