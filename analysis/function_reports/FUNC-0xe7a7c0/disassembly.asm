// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForAudioSpeech
// function_id: FUNC-0xe7a7c0
// entry: 0xe7a7c0  body_end(excl): 0xe7b598
// instructions: 622

00e7a7c0  4c8da42448fcffff        LEA R12,[RSP + -0x3b8]
00e7a7c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7a7cc  0f869a0d0000            JBE 0x00e7b56c
00e7a7d2  55                      PUSH RBP
00e7a7d3  4889e5                  MOV RBP,RSP
00e7a7d6  4881ec30040000          SUB RSP,0x430
00e7a7dd  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00e7a7e5  48899c2448040000        MOV qword ptr [RSP + 0x448],RBX
00e7a7ed  48898c2450040000        MOV qword ptr [RSP + 0x450],RCX
00e7a7f5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e7a7fc  4889c8                  MOV RAX,RCX
00e7a7ff  90                      NOP
00e7a800  ffd2                    CALL RDX
00e7a802  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e7a807  7508                    JNZ 0x00e7a811
00e7a809  31c9                    XOR ECX,ECX
00e7a80b  31db                    XOR EBX,EBX
00e7a80d  31c0                    XOR EAX,EAX
00e7a80f  eb42                    JMP 0x00e7a853
00e7a811  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e7a819  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7a820  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e7a828  ffd2                    CALL RDX
00e7a82a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7a82e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e7a832  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e7a83a  488d055fb21200          LEA RAX,[0xfa5aa0]
00e7a841  e83a5659ff              CALL 0x0040fe80
00e7a846  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e7a84e  e8cd7260ff              CALL 0x00481b20
00e7a853  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e7a85b  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e7a863  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e7a86b  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e7a873  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7a87a  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e7a882  ffd6                    CALL RSI
00e7a884  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e7a88c  488d054dff1800          LEA RAX,[0x100a7e0]
00e7a893  e8e87a59ff              CALL 0x00412380
00e7a898  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7a8a0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7a8a4  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e7a8ac  48895010                MOV qword ptr [RAX + 0x10],RDX
00e7a8b0  833d29ed410100          CMP dword ptr [0x022995e0],0x0
00e7a8b7  750a                    JNZ 0x00e7a8c3
00e7a8b9  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e7a8c1  eb10                    JMP 0x00e7a8d3
00e7a8c3  e8d8935fff              CALL 0x00473ca0
00e7a8c8  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e7a8d0  498933                  MOV qword ptr [R11],RSI
00e7a8d3  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7a8db  488930                  MOV qword ptr [RAX],RSI
00e7a8de  488d1dbbc1c700          LEA RBX,[0x1af6aa0]
00e7a8e5  4889c1                  MOV RCX,RAX
00e7a8e8  488d05b1b61200          LEA RAX,[0xfa5fa0]
00e7a8ef  e88c5659ff              CALL 0x0040ff80
00e7a8f4  4885c0                  TEST RAX,RAX
00e7a8f7  7445                    JZ 0x00e7a93e
00e7a8f9  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e7a902  488d0d97c1c700          LEA RCX,[0x1af6aa0]
00e7a909  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e7a911  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e7a919  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e7a921  488d05b8f51800          LEA RAX,[0x1009ee0]
00e7a928  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e7a930  e88b5159ff              CALL 0x0040fac0
00e7a935  488d0d5c0ac800          LEA RCX,[0x1afb398]
00e7a93c  eb43                    JMP 0x00e7a981
00e7a93e  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e7a947  488d0d52c1c700          LEA RCX,[0x1af6aa0]
00e7a94e  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e7a956  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e7a95e  4889942498010000        MOV qword ptr [RSP + 0x198],RDX
00e7a966  488d0513211800          LEA RAX,[0xffca80]
00e7a96d  488d9c2490010000        LEA RBX,[RSP + 0x190]
00e7a975  e8465159ff              CALL 0x0040fac0
00e7a97a  488d0d3f0ac800          LEA RCX,[0x1afb3c0]
00e7a981  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e7a989  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7a98d  833d4cec410100          CMP dword ptr [0x022995e0],0x0
00e7a994  7410                    JZ 0x00e7a9a6
00e7a996  e825935fff              CALL 0x00473cc0
00e7a99b  498903                  MOV qword ptr [R11],RAX
00e7a99e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7a9a2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7a9a6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7a9aa  488d05cfe52000          LEA RAX,[0x1088f80]
00e7a9b1  e8ca7959ff              CALL 0x00412380
00e7a9b6  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e7a9be  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e7a9c6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7a9cd  488d1d4cad0900          LEA RBX,[0xf15720]
00e7a9d4  4889c6                  MOV RSI,RAX
00e7a9d7  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e7a9df  4889f1                  MOV RCX,RSI
00e7a9e2  ffd2                    CALL RDX
00e7a9e4  4885c0                  TEST RAX,RAX
00e7a9e7  0f841e010000            JZ 0x00e7ab0b
00e7a9ed  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e7a9f1  4889d8                  MOV RAX,RBX
00e7a9f4  ffd1                    CALL RCX
00e7a9f6  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e7a9fe  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e7aa06  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e7aa0e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e7aa15  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e7aa1d  ffd2                    CALL RDX
00e7aa1f  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e7aa27  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e7aa2f  488d05ea180d00          LEA RAX,[0xf4c320]
00e7aa36  e8457959ff              CALL 0x00412380
00e7aa3b  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e7aa43  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e7aa4b  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e7aa53  e8c85259ff              CALL 0x0040fd20
00e7aa58  488d0d61fa0b00          LEA RCX,[0xf3a4c0]
00e7aa5f  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e7aa67  48890a                  MOV qword ptr [RDX],RCX
00e7aa6a  833d6feb410100          CMP dword ptr [0x022995e0],0x0
00e7aa71  7410                    JZ 0x00e7aa83
00e7aa73  e848925fff              CALL 0x00473cc0
00e7aa78  498903                  MOV qword ptr [R11],RAX
00e7aa7b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7aa7f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e7aa83  48894208                MOV qword ptr [RDX + 0x8],RAX
00e7aa87  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e7aa8f  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e7aa97  e8845259ff              CALL 0x0040fd20
00e7aa9c  488d0d1dfa0b00          LEA RCX,[0xf3a4c0]
00e7aaa3  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e7aaab  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7aaaf  833d2aeb410100          CMP dword ptr [0x022995e0],0x0
00e7aab6  7410                    JZ 0x00e7aac8
00e7aab8  e803925fff              CALL 0x00473cc0
00e7aabd  498903                  MOV qword ptr [R11],RAX
00e7aac0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7aac4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7aac8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7aacc  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7aad4  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7aadc  4889d1                  MOV RCX,RDX
00e7aadf  bf02000000              MOV EDI,0x2
00e7aae4  4889fe                  MOV RSI,RDI
00e7aae7  e8b413eaff              CALL 0x00d1bea0
00e7aaec  b890010000              MOV EAX,0x190
00e7aaf1  bbe9030000              MOV EBX,0x3e9
00e7aaf6  488d0ddfee2900          LEA RCX,[0x11199dc]
00e7aafd  bf24000000              MOV EDI,0x24
00e7ab02  4881c430040000          ADD RSP,0x430
00e7ab09  5d                      POP RBP
00e7ab0a  c3                      RET
00e7ab0b  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e7ab13  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7ab1a  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e7ab22  ffd2                    CALL RDX
00e7ab24  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e7ab2c  488d05adfc1800          LEA RAX,[0x100a7e0]
00e7ab33  e8487859ff              CALL 0x00412380
00e7ab38  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e7ab40  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7ab44  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e7ab4c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7ab50  833d89ea410100          CMP dword ptr [0x022995e0],0x0
00e7ab57  750a                    JNZ 0x00e7ab63
00e7ab59  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e7ab61  eb10                    JMP 0x00e7ab73
00e7ab63  e838915fff              CALL 0x00473ca0
00e7ab68  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e7ab70  498913                  MOV qword ptr [R11],RDX
00e7ab73  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e7ab7b  488910                  MOV qword ptr [RAX],RDX
00e7ab7e  488d1d1bbfc700          LEA RBX,[0x1af6aa0]
00e7ab85  4889c1                  MOV RCX,RAX
00e7ab88  488d0511b41200          LEA RAX,[0xfa5fa0]
00e7ab8f  e8ec5359ff              CALL 0x0040ff80
00e7ab94  4885c0                  TEST RAX,RAX
00e7ab97  743c                    JZ 0x00e7abd5
00e7ab99  488d0d00bfc700          LEA RCX,[0x1af6aa0]
00e7aba0  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e7aba8  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e7abb0  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e7abb8  488d0521f31800          LEA RAX,[0x1009ee0]
00e7abbf  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e7abc7  e8f44e59ff              CALL 0x0040fac0
00e7abcc  488d0dc507c800          LEA RCX,[0x1afb398]
00e7abd3  eb3a                    JMP 0x00e7ac0f
00e7abd5  488d0dc4bec700          LEA RCX,[0x1af6aa0]
00e7abdc  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e7abe4  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e7abec  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e7abf4  488d05851e1800          LEA RAX,[0xffca80]
00e7abfb  488d9c2490010000        LEA RBX,[RSP + 0x190]
00e7ac03  e8b84e59ff              CALL 0x0040fac0
00e7ac08  488d0db107c800          LEA RCX,[0x1afb3c0]
00e7ac0f  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e7ac17  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7ac1b  833dbee9410100          CMP dword ptr [0x022995e0],0x0
00e7ac22  7410                    JZ 0x00e7ac34
00e7ac24  e897905fff              CALL 0x00473cc0
00e7ac29  498903                  MOV qword ptr [R11],RAX
00e7ac2c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7ac30  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7ac34  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7ac38  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7ac40  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7ac48  e8d3fee9ff              CALL 0x00d1ab20
00e7ac4d  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e7ac55  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e7ac5d  440f11bc2418030000      MOVUPS xmmword ptr [RSP + 0x318],XMM15
00e7ac66  488dbc2420030000        LEA RDI,[RSP + 0x320]
00e7ac6e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7ac77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7ac80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7ac85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7ac8a  e8f3965fff              CALL 0x00474382
00e7ac8f  488b6d00                MOV RBP,qword ptr [RBP]
00e7ac93  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e7ac9b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7ac9f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e7aca3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e7aca7  4889c7                  MOV RDI,RAX
00e7acaa  4889f0                  MOV RAX,RSI
00e7acad  4889de                  MOV RSI,RBX
00e7acb0  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7acb8  488b8c2450040000        MOV RCX,qword ptr [RSP + 0x450]
00e7acc0  ffd2                    CALL RDX
00e7acc2  488b1424                MOV RDX,qword ptr [RSP]
00e7acc6  4889942418030000        MOV qword ptr [RSP + 0x318],RDX
00e7acce  488dbc2420030000        LEA RDI,[RSP + 0x320]
00e7acd6  488d742408              LEA RSI,[RSP + 0x8]
00e7acdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7ace0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7ace5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7acea  e8e1995fff              CALL 0x004746d0
00e7acef  488b6d00                MOV RBP,qword ptr [RBP]
00e7acf3  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e7acfb  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e7ad03  488dbc2498020000        LEA RDI,[RSP + 0x298]
00e7ad0b  488db42420030000        LEA RSI,[RSP + 0x320]
00e7ad13  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7ad1c  0f1f4000                NOP dword ptr [RAX]
00e7ad20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7ad25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7ad2a  e8a1995fff              CALL 0x004746d0
00e7ad2f  488b6d00                MOV RBP,qword ptr [RBP]
00e7ad33  4885c0                  TEST RAX,RAX
00e7ad36  0f859d000000            JNZ 0x00e7add9
00e7ad3c  488bb42488010000        MOV RSI,qword ptr [RSP + 0x188]
00e7ad44  48837e5000              CMP qword ptr [RSI + 0x50],0x0
00e7ad49  751f                    JNZ 0x00e7ad6a
00e7ad4b  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00e7ad53  4c8b8424c8020000        MOV R8,qword ptr [RSP + 0x2c8]
00e7ad5b  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00e7ad63  31c0                    XOR EAX,EAX
00e7ad65  e9df060000              JMP 0x00e7b449
00e7ad6a  488d05af150d00          LEA RAX,[0xf4c320]
00e7ad71  e80a7659ff              CALL 0x00412380
00e7ad76  488d0d43f70b00          LEA RCX,[0xf3a4c0]
00e7ad7d  488908                  MOV qword ptr [RAX],RCX
00e7ad80  488d15896cc700          LEA RDX,[0x1af1a10]
00e7ad87  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7ad8b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7ad8f  488d0d6a6dc700          LEA RCX,[0x1af1b00]
00e7ad96  48894818                MOV qword ptr [RAX + 0x18],RCX
00e7ad9a  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7ada2  4889c1                  MOV RCX,RAX
00e7ada5  bf02000000              MOV EDI,0x2
00e7adaa  4889fe                  MOV RSI,RDI
00e7adad  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7adb5  e8e610eaff              CALL 0x00d1bea0
00e7adba  b890010000              MOV EAX,0x190
00e7adbf  bbe9030000              MOV EBX,0x3e9
00e7adc4  488d0d18042900          LEA RCX,[0x110b1e3]
00e7adcb  bf1a000000              MOV EDI,0x1a
00e7add0  4881c430040000          ADD RSP,0x430
00e7add7  5d                      POP RBP
00e7add8  c3                      RET
00e7add9  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e7ade1  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e7ade9  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e7adf1  488b05b8753e01          MOV RAX,qword ptr [0x022623b0]
00e7adf8  f20f1005286ac800        MOVSD XMM0,qword ptr [0x01b01828]
00e7ae00  488b1d296ac800          MOV RBX,qword ptr [0x01b01830]
00e7ae07  488b0d2a6ac800          MOV RCX,qword ptr [0x01b01838]
00e7ae0e  488b3d2b6ac800          MOV RDI,qword ptr [0x01b01840]
00e7ae15  488b352c6ac800          MOV RSI,qword ptr [0x01b01848]
00e7ae1c  4c8b052d6ac800          MOV R8,qword ptr [0x01b01850]
00e7ae23  4c8b0d2e6ac800          MOV R9,qword ptr [0x01b01858]
00e7ae2a  4c8b152f6ac800          MOV R10,qword ptr [0x01b01860]
00e7ae31  e80aebe7ff              CALL 0x00cf9940
00e7ae36  488d05e3771c00          LEA RAX,[0x1042620]
00e7ae3d  488d9c2490020000        LEA RBX,[RSP + 0x290]
00e7ae45  e8764c59ff              CALL 0x0040fac0
00e7ae4a  4889c3                  MOV RBX,RAX
00e7ae4d  488d05cc771c00          LEA RAX,[0x1042620]
00e7ae54  e8076e6aff              CALL 0x00521c60
00e7ae59  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e7ae61  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e7ae69  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7ae71  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7ae79  e8e20aeaff              CALL 0x00d1b960
00e7ae7e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e7ae86  488dbc24d0010000        LEA RDI,[RSP + 0x1d0]
00e7ae8e  488d7fe0                LEA RDI,[RDI + -0x20]
00e7ae92  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7ae9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7aea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7aea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7aeaa  e8dc945fff              CALL 0x0047438b
00e7aeaf  488b6d00                MOV RBP,qword ptr [RBP]
00e7aeb3  488d1506f60b00          LEA RDX,[0xf3a4c0]
00e7aeba  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00e7aec2  4c8d1d976ac700          LEA R11,[0x1af1960]
00e7aec9  4c899c24d8010000        MOV qword ptr [RSP + 0x1d8],R11
00e7aed1  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00e7aed9  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e7aee1  31c0                    XOR EAX,EAX
00e7aee3  e818e95dff              CALL 0x00459800
00e7aee8  e8334e59ff              CALL 0x0040fd20
00e7aeed  488d15ccf50b00          LEA RDX,[0xf3a4c0]
00e7aef4  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00e7aefc  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e7af04  48899424f0010000        MOV qword ptr [RSP + 0x1f0],RDX
00e7af0c  4c8d1d6d6ac700          LEA R11,[0x1af1980]
00e7af13  4c899c24f8010000        MOV qword ptr [RSP + 0x1f8],R11
00e7af1b  4c8b9c24d8000000        MOV R11,qword ptr [RSP + 0xd8]
00e7af23  4d85db                  TEST R11,R11
00e7af26  7406                    JZ 0x00e7af2e
00e7af28  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e7af2c  eb03                    JMP 0x00e7af31
00e7af2e  4c89d8                  MOV RAX,R11
00e7af31  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e7af39  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e7af41  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e7af49  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e7af51  488d0d386ac700          LEA RCX,[0x1af1990]
00e7af58  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e7af60  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e7af68  e8334d59ff              CALL 0x0040fca0
00e7af6d  488d0dccf60b00          LEA RCX,[0xf3a640]
00e7af74  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e7af7c  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e7af84  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e7af89  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e7af92  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e7af9a  bb02000000              MOV EBX,0x2
00e7af9f  31ff                    XOR EDI,EDI
00e7afa1  488db424d0010000        LEA RSI,[RSP + 0x1d0]
00e7afa9  41b806000000            MOV R8D,0x6
00e7afaf  4d89c1                  MOV R9,R8
00e7afb2  31c9                    XOR ECX,ECX
00e7afb4  e807a9c5ff              CALL 0x00ad58c0
00e7afb9  4889e7                  MOV RDI,RSP
00e7afbc  488bb42488010000        MOV RSI,qword ptr [RSP + 0x188]
00e7afc4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7afc9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7afce  e819975fff              CALL 0x004746ec
00e7afd3  488b6d00                MOV RBP,qword ptr [RBP]
00e7afd7  e8a40d0000              CALL 0x00e7bd80
00e7afdc  0f1f4000                NOP dword ptr [RAX]
00e7afe0  84c0                    TEST AL,AL
00e7afe2  0f85e6030000            JNZ 0x00e7b3ce
00e7afe8  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7aff0  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7aff8  e823f5e9ff              CALL 0x00d1a520
00e7affd  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7b005  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7b00d  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7b015  e806c7e9ff              CALL 0x00d17720
00e7b01a  488dbc24a0030000        LEA RDI,[RSP + 0x3a0]
00e7b022  488d7fd0                LEA RDI,[RDI + -0x30]
00e7b026  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b02b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b030  e844935fff              CALL 0x00474379
00e7b035  488b6d00                MOV RBP,qword ptr [RBP]
00e7b039  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e7b041  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e7b049  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7b051  48898c24a8030000        MOV qword ptr [RSP + 0x3a8],RCX
00e7b059  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e7b061  488b11                  MOV RDX,qword ptr [RCX]
00e7b064  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e7b068  48899424b0030000        MOV qword ptr [RSP + 0x3b0],RDX
00e7b070  48898c24b8030000        MOV qword ptr [RSP + 0x3b8],RCX
00e7b078  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7b080  48898c24c0030000        MOV qword ptr [RSP + 0x3c0],RCX
00e7b088  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e7b090  48899c24f0030000        MOV qword ptr [RSP + 0x3f0],RBX
00e7b098  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e7b0a0  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7b0a4  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e7b0a8  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e7b0ac  4889e7                  MOV RDI,RSP
00e7b0af  488db424a0030000        LEA RSI,[RSP + 0x3a0]
00e7b0b7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b0c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b0c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b0ca  e8f3955fff              CALL 0x004746c2
00e7b0cf  488b6d00                MOV RBP,qword ptr [RBP]
00e7b0d3  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e7b0db  4889ca                  MOV RDX,RCX
00e7b0de  488b8c2450040000        MOV RCX,qword ptr [RSP + 0x450]
00e7b0e6  ffd2                    CALL RDX
00e7b0e8  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e7b0f0  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e7b0f8  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e7b100  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00e7b108  4885f6                  TEST RSI,RSI
00e7b10b  0f85c4000000            JNZ 0x00e7b1d5
00e7b111  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e7b119  0f1f8000000000          NOP dword ptr [RAX]
00e7b120  4881fa98750000          CMP RDX,0x7598
00e7b127  747a                    JZ 0x00e7b1a3
00e7b129  4881fa97750000          CMP RDX,0x7597
00e7b130  743f                    JZ 0x00e7b171
00e7b132  4889f8                  MOV RAX,RDI
00e7b135  e8664b59ff              CALL 0x0040fca0
00e7b13a  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e7b142  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e7b149  488d1d5cab2800          LEA RBX,[0x1105cac]
00e7b150  488d3de9f40b00          LEA RDI,[0xf3a640]
00e7b157  4889c6                  MOV RSI,RAX
00e7b15a  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e7b162  4889ca                  MOV RDX,RCX
00e7b165  b916000000              MOV ECX,0x16
00e7b16a  ffd2                    CALL RDX
00e7b16c  e948020000              JMP 0x00e7b3b9
00e7b171  488b1d20723e01          MOV RBX,qword ptr [0x02262398]
00e7b178  488d0541411100          LEA RAX,[0xf8f2c0]
00e7b17f  b9ee030000              MOV ECX,0x3ee
00e7b184  e8b7b359ff              CALL 0x00416540
00e7b189  488b08                  MOV RCX,qword ptr [RAX]
00e7b18c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7b190  b891010000              MOV EAX,0x191
00e7b195  bbee030000              MOV EBX,0x3ee
00e7b19a  4881c430040000          ADD RSP,0x430
00e7b1a1  5d                      POP RBP
00e7b1a2  c3                      RET
00e7b1a3  488b1dee713e01          MOV RBX,qword ptr [0x02262398]
00e7b1aa  488d050f411100          LEA RAX,[0xf8f2c0]
00e7b1b1  b9ec030000              MOV ECX,0x3ec
00e7b1b6  e885b359ff              CALL 0x00416540
00e7b1bb  488b08                  MOV RCX,qword ptr [RAX]
00e7b1be  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7b1c2  b891010000              MOV EAX,0x191
00e7b1c7  bbec030000              MOV EBX,0x3ec
00e7b1cc  4881c430040000          ADD RSP,0x430
00e7b1d3  5d                      POP RBP
00e7b1d4  c3                      RET
00e7b1d5  4c89842440010000        MOV qword ptr [RSP + 0x140],R8
00e7b1dd  4c898c24d0000000        MOV qword ptr [RSP + 0xd0],R9
00e7b1e5  4889b424d8000000        MOV qword ptr [RSP + 0xd8],RSI
00e7b1ed  488b05bc713e01          MOV RAX,qword ptr [0x022623b0]
00e7b1f4  f20f1005ec66c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e7b1fc  488b1ded66c800          MOV RBX,qword ptr [0x01b018f0]
00e7b203  488b0dee66c800          MOV RCX,qword ptr [0x01b018f8]
00e7b20a  488b3def66c800          MOV RDI,qword ptr [0x01b01900]
00e7b211  488b35f066c800          MOV RSI,qword ptr [0x01b01908]
00e7b218  4c8b05f166c800          MOV R8,qword ptr [0x01b01910]
00e7b21f  4c8b0df266c800          MOV R9,qword ptr [0x01b01918]
00e7b226  4c8b15f366c800          MOV R10,qword ptr [0x01b01920]
00e7b22d  e80ee7e7ff              CALL 0x00cf9940
00e7b232  488d0527451900          LEA RAX,[0x100f760]
00e7b239  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e7b241  e87a4859ff              CALL 0x0040fac0
00e7b246  4889c3                  MOV RBX,RAX
00e7b249  488d0510451900          LEA RAX,[0x100f760]
00e7b250  e80b6a6aff              CALL 0x00521c60
00e7b255  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e7b25d  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7b265  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7b26d  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7b275  e8e606eaff              CALL 0x00d1b960
00e7b27a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e7b282  488dbc2430020000        LEA RDI,[RSP + 0x230]
00e7b28a  488d7fe0                LEA RDI,[RDI + -0x20]
00e7b28e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b297  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b2a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b2a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b2aa  e8dc905fff              CALL 0x0047438b
00e7b2af  488b6d00                MOV RBP,qword ptr [RBP]
00e7b2b3  488d1506f20b00          LEA RDX,[0xf3a4c0]
00e7b2ba  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00e7b2c2  4c8d1d4768c700          LEA R11,[0x1af1b10]
00e7b2c9  4c899c2438020000        MOV qword ptr [RSP + 0x238],R11
00e7b2d1  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e7b2d9  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e7b2e1  31c0                    XOR EAX,EAX
00e7b2e3  e818e55dff              CALL 0x00459800
00e7b2e8  e8334a59ff              CALL 0x0040fd20
00e7b2ed  488d15ccf10b00          LEA RDX,[0xf3a4c0]
00e7b2f4  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e7b2fc  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00e7b304  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00e7b30c  4c8d1d6d66c700          LEA R11,[0x1af1980]
00e7b313  4c899c2458020000        MOV qword ptr [RSP + 0x258],R11
00e7b31b  4c8b9c24d8000000        MOV R11,qword ptr [RSP + 0xd8]
00e7b323  4d85db                  TEST R11,R11
00e7b326  7406                    JZ 0x00e7b32e
00e7b328  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e7b32c  eb03                    JMP 0x00e7b331
00e7b32e  4c89de                  MOV RSI,R11
00e7b331  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e7b339  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e7b341  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e7b349  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e7b351  488d0d3866c700          LEA RCX,[0x1af1990]
00e7b358  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e7b360  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e7b368  e8334959ff              CALL 0x0040fca0
00e7b36d  488d0dccf20b00          LEA RCX,[0xf3a640]
00e7b374  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e7b37c  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e7b384  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e7b389  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e7b392  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e7b39a  bb02000000              MOV EBX,0x2
00e7b39f  31c9                    XOR ECX,ECX
00e7b3a1  31ff                    XOR EDI,EDI
00e7b3a3  488db42430020000        LEA RSI,[RSP + 0x230]
00e7b3ab  41b806000000            MOV R8D,0x6
00e7b3b1  4d89c1                  MOV R9,R8
00e7b3b4  e807a5c5ff              CALL 0x00ad58c0
00e7b3b9  b8c8000000              MOV EAX,0xc8
00e7b3be  31db                    XOR EBX,EBX
00e7b3c0  31c9                    XOR ECX,ECX
00e7b3c2  4889df                  MOV RDI,RBX
00e7b3c5  4881c430040000          ADD RSP,0x430
00e7b3cc  5d                      POP RBP
00e7b3cd  c3                      RET
00e7b3ce  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e7b3d6  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e7b3de  488d055b140d00          LEA RAX,[0xf4c840]
00e7b3e5  e8966f59ff              CALL 0x00412380
00e7b3ea  488d0dcff00b00          LEA RCX,[0xf3a4c0]
00e7b3f1  488908                  MOV qword ptr [RAX],RCX
00e7b3f4  488d0db566c700          LEA RCX,[0x1af1ab0]
00e7b3fb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7b3ff  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7b407  4889c1                  MOV RCX,RAX
00e7b40a  bf01000000              MOV EDI,0x1
00e7b40f  4889fe                  MOV RSI,RDI
00e7b412  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7b41a  e8810aeaff              CALL 0x00d1bea0
00e7b41f  b890010000              MOV EAX,0x190
00e7b424  bbe9030000              MOV EBX,0x3e9
00e7b429  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e7b431  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e7b439  4881c430040000          ADD RSP,0x430
00e7b440  5d                      POP RBP
00e7b441  c3                      RET
00e7b442  4883c220                ADD RDX,0x20
00e7b446  48ffc0                  INC RAX
00e7b449  4c39c0                  CMP RAX,R8
00e7b44c  7d66                    JGE 0x00e7b4b4
00e7b44e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e7b452  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e7b456  75ea                    JNZ 0x00e7b442
00e7b458  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e7b460  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e7b468  488b1a                  MOV RBX,qword ptr [RDX]
00e7b46b  488b06                  MOV RAX,qword ptr [RSI]
00e7b46e  e80dc358ff              CALL 0x00407780
00e7b473  84c0                    TEST AL,AL
00e7b475  7522                    JNZ 0x00e7b499
00e7b477  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e7b47f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e7b487  488bb42488010000        MOV RSI,qword ptr [RSP + 0x188]
00e7b48f  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00e7b497  eba9                    JMP 0x00e7b442
00e7b499  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e7b4a1  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e7b4a9  4839d1                  CMP RCX,RDX
00e7b4ac  488bb42488010000        MOV RSI,qword ptr [RSP + 0x188]
00e7b4b4  0f8cfffaffff            JL 0x00e7afb9
00e7b4ba  488d055f0e0d00          LEA RAX,[0xf4c320]
00e7b4c1  e8ba6e59ff              CALL 0x00412380
00e7b4c6  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e7b4ce  488d0debef0b00          LEA RCX,[0xf3a4c0]
00e7b4d5  488908                  MOV qword ptr [RAX],RCX
00e7b4d8  488d155165c700          LEA RDX,[0x1af1a30]
00e7b4df  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7b4e3  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e7b4eb  488b1a                  MOV RBX,qword ptr [RDX]
00e7b4ee  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7b4f2  4889d8                  MOV RAX,RBX
00e7b4f5  4889d3                  MOV RBX,RDX
00e7b4f8  e8234859ff              CALL 0x0040fd20
00e7b4fd  488d0dbcef0b00          LEA RCX,[0xf3a4c0]
00e7b504  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e7b50c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7b510  833dc9e0410100          CMP dword ptr [0x022995e0],0x0
00e7b517  7410                    JZ 0x00e7b529
00e7b519  e8a2875fff              CALL 0x00473cc0
00e7b51e  498903                  MOV qword ptr [R11],RAX
00e7b521  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7b525  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7b529  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7b52d  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e7b535  488b9c2450040000        MOV RBX,qword ptr [RSP + 0x450]
00e7b53d  4889d1                  MOV RCX,RDX
00e7b540  bf02000000              MOV EDI,0x2
00e7b545  4889fe                  MOV RSI,RDI
00e7b548  e85309eaff              CALL 0x00d1bea0
00e7b54d  b890010000              MOV EAX,0x190
00e7b552  bbe9030000              MOV EBX,0x3e9
00e7b557  488d0d67842900          LEA RCX,[0x11139c5]
00e7b55e  bf20000000              MOV EDI,0x20
00e7b563  4881c430040000          ADD RSP,0x430
00e7b56a  5d                      POP RBP
00e7b56b  c3                      RET
00e7b56c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7b571  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7b576  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7b57b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7b580  e85b685fff              CALL 0x00471de0
00e7b585  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7b58a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7b58f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e7b594  e927f2ffff              JMP 0x00e7a7c0
