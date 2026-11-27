// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesStyleTransfer
// function_id: FUNC-0xe675e0
// entry: 0xe675e0  body_end(excl): 0xe68678
// instructions: 752

00e675e0  4c8da42410fbffff        LEA R12,[RSP + -0x4f0]
00e675e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e675ec  0f865a100000            JBE 0x00e6864c
00e675f2  55                      PUSH RBP
00e675f3  4889e5                  MOV RBP,RSP
00e675f6  4881ec68050000          SUB RSP,0x568
00e675fd  4889842478050000        MOV qword ptr [RSP + 0x578],RAX
00e67605  48899c2480050000        MOV qword ptr [RSP + 0x580],RBX
00e6760d  48898c2488050000        MOV qword ptr [RSP + 0x588],RCX
00e67615  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6761c  4889c8                  MOV RAX,RCX
00e6761f  90                      NOP
00e67620  ffd2                    CALL RDX
00e67622  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e67627  7508                    JNZ 0x00e67631
00e67629  31c9                    XOR ECX,ECX
00e6762b  31db                    XOR EBX,EBX
00e6762d  31c0                    XOR EAX,EAX
00e6762f  eb42                    JMP 0x00e67673
00e67631  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e67639  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e67640  488b842488050000        MOV RAX,qword ptr [RSP + 0x588]
00e67648  ffd2                    CALL RDX
00e6764a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6764e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e67652  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e6765a  488d053fe41300          LEA RAX,[0xfa5aa0]
00e67661  e81a885aff              CALL 0x0040fe80
00e67666  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e6766e  e8ada461ff              CALL 0x00481b20
00e67673  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e6767b  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e67683  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e6768b  488b942480050000        MOV RDX,qword ptr [RSP + 0x580]
00e67693  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6769a  488b842488050000        MOV RAX,qword ptr [RSP + 0x588]
00e676a2  ffd6                    CALL RSI
00e676a4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e676ac  488d052d311a00          LEA RAX,[0x100a7e0]
00e676b3  e8c8ac5aff              CALL 0x00412380
00e676b8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e676c0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e676c4  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e676cc  48895010                MOV qword ptr [RAX + 0x10],RDX
00e676d0  833d091f430100          CMP dword ptr [0x022995e0],0x0
00e676d7  750a                    JNZ 0x00e676e3
00e676d9  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e676e1  eb10                    JMP 0x00e676f3
00e676e3  e8b8c560ff              CALL 0x00473ca0
00e676e8  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e676f0  498933                  MOV qword ptr [R11],RSI
00e676f3  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e676fb  488930                  MOV qword ptr [RAX],RSI
00e676fe  488d1d9bf3c800          LEA RBX,[0x1af6aa0]
00e67705  4889c1                  MOV RCX,RAX
00e67708  488d0591e81300          LEA RAX,[0xfa5fa0]
00e6770f  e86c885aff              CALL 0x0040ff80
00e67714  4885c0                  TEST RAX,RAX
00e67717  7445                    JZ 0x00e6775e
00e67719  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e67722  488d0d77f3c800          LEA RCX,[0x1af6aa0]
00e67729  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e67731  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e67739  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e67741  488d0598271a00          LEA RAX,[0x1009ee0]
00e67748  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e67750  e86b835aff              CALL 0x0040fac0
00e67755  488d0d3c3cc900          LEA RCX,[0x1afb398]
00e6775c  eb43                    JMP 0x00e677a1
00e6775e  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e67767  488d0d32f3c800          LEA RCX,[0x1af6aa0]
00e6776e  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e67776  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6777e  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e67786  488d05f3521900          LEA RAX,[0xffca80]
00e6778d  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e67795  e826835aff              CALL 0x0040fac0
00e6779a  488d0d1f3cc900          LEA RCX,[0x1afb3c0]
00e677a1  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e677a9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e677ad  833d2c1e430100          CMP dword ptr [0x022995e0],0x0
00e677b4  7410                    JZ 0x00e677c6
00e677b6  e805c560ff              CALL 0x00473cc0
00e677bb  498903                  MOV qword ptr [R11],RAX
00e677be  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e677c2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e677c6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e677ca  488d052fcb2000          LEA RAX,[0x1074300]
00e677d1  e8aaab5aff              CALL 0x00412380
00e677d6  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e677de  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e677e6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e677ed  488d1d2ce70a00          LEA RBX,[0xf15f20]
00e677f4  4889c6                  MOV RSI,RAX
00e677f7  488b842488050000        MOV RAX,qword ptr [RSP + 0x588]
00e677ff  4889f1                  MOV RCX,RSI
00e67802  ffd2                    CALL RDX
00e67804  4885c0                  TEST RAX,RAX
00e67807  0f841e010000            JZ 0x00e6792b
00e6780d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e67811  4889d8                  MOV RAX,RBX
00e67814  ffd1                    CALL RCX
00e67816  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6781e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e67826  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e6782e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e67835  488b842488050000        MOV RAX,qword ptr [RSP + 0x588]
00e6783d  ffd2                    CALL RDX
00e6783f  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e67847  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6784f  488d05ca4a0e00          LEA RAX,[0xf4c320]
00e67856  e825ab5aff              CALL 0x00412380
00e6785b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e67863  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6786b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e67873  e8a8845aff              CALL 0x0040fd20
00e67878  488d0d412c0d00          LEA RCX,[0xf3a4c0]
00e6787f  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e67887  48890a                  MOV qword ptr [RDX],RCX
00e6788a  833d4f1d430100          CMP dword ptr [0x022995e0],0x0
00e67891  7410                    JZ 0x00e678a3
00e67893  e828c460ff              CALL 0x00473cc0
00e67898  498903                  MOV qword ptr [R11],RAX
00e6789b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6789f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e678a3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e678a7  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e678af  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e678b7  e864845aff              CALL 0x0040fd20
00e678bc  488d0dfd2b0d00          LEA RCX,[0xf3a4c0]
00e678c3  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e678cb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e678cf  833d0a1d430100          CMP dword ptr [0x022995e0],0x0
00e678d6  7410                    JZ 0x00e678e8
00e678d8  e8e3c360ff              CALL 0x00473cc0
00e678dd  498903                  MOV qword ptr [R11],RAX
00e678e0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e678e4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e678e8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e678ec  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e678f4  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e678fc  4889d1                  MOV RCX,RDX
00e678ff  bf02000000              MOV EDI,0x2
00e67904  4889fe                  MOV RSI,RDI
00e67907  e89445ebff              CALL 0x00d1bea0
00e6790c  b890010000              MOV EAX,0x190
00e67911  bbe9030000              MOV EBX,0x3e9
00e67916  488d0dbf202b00          LEA RCX,[0x11199dc]
00e6791d  bf24000000              MOV EDI,0x24
00e67922  4881c468050000          ADD RSP,0x568
00e67929  5d                      POP RBP
00e6792a  c3                      RET
00e6792b  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e67933  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6793a  488b842488050000        MOV RAX,qword ptr [RSP + 0x588]
00e67942  ffd2                    CALL RDX
00e67944  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6794c  488d058d2e1a00          LEA RAX,[0x100a7e0]
00e67953  e828aa5aff              CALL 0x00412380
00e67958  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e67960  48894808                MOV qword ptr [RAX + 0x8],RCX
00e67964  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6796c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e67970  833d691c430100          CMP dword ptr [0x022995e0],0x0
00e67977  750a                    JNZ 0x00e67983
00e67979  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e67981  eb10                    JMP 0x00e67993
00e67983  e818c360ff              CALL 0x00473ca0
00e67988  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e67990  498913                  MOV qword ptr [R11],RDX
00e67993  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e6799b  488910                  MOV qword ptr [RAX],RDX
00e6799e  488d1dfbf0c800          LEA RBX,[0x1af6aa0]
00e679a5  4889c1                  MOV RCX,RAX
00e679a8  488d05f1e51300          LEA RAX,[0xfa5fa0]
00e679af  e8cc855aff              CALL 0x0040ff80
00e679b4  4885c0                  TEST RAX,RAX
00e679b7  743c                    JZ 0x00e679f5
00e679b9  488d0de0f0c800          LEA RCX,[0x1af6aa0]
00e679c0  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e679c8  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e679d0  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e679d8  488d0501251a00          LEA RAX,[0x1009ee0]
00e679df  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e679e7  e8d4805aff              CALL 0x0040fac0
00e679ec  488d0da539c900          LEA RCX,[0x1afb398]
00e679f3  eb3a                    JMP 0x00e67a2f
00e679f5  488d0da4f0c800          LEA RCX,[0x1af6aa0]
00e679fc  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e67a04  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e67a0c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e67a14  488d0565501900          LEA RAX,[0xffca80]
00e67a1b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e67a23  e898805aff              CALL 0x0040fac0
00e67a28  488d0d9139c900          LEA RCX,[0x1afb3c0]
00e67a2f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e67a37  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e67a3b  833d9e1b430100          CMP dword ptr [0x022995e0],0x0
00e67a42  7410                    JZ 0x00e67a54
00e67a44  e877c260ff              CALL 0x00473cc0
00e67a49  498903                  MOV qword ptr [R11],RAX
00e67a4c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e67a50  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e67a54  48894248                MOV qword ptr [RDX + 0x48],RAX
00e67a58  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e67a60  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e67a68  e8b330ebff              CALL 0x00d1ab20
00e67a6d  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e67a75  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e67a7d  440f11bc24b8030000      MOVUPS xmmword ptr [RSP + 0x3b8],XMM15
00e67a86  488dbc24c0030000        LEA RDI,[RSP + 0x3c0]
00e67a8e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e67a97  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e67aa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e67aa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e67aaa  e8d3c860ff              CALL 0x00474382
00e67aaf  488b6d00                MOV RBP,qword ptr [RBP]
00e67ab3  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e67abb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e67abf  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e67ac3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e67ac7  4889c7                  MOV RDI,RAX
00e67aca  4889f0                  MOV RAX,RSI
00e67acd  4889de                  MOV RSI,RBX
00e67ad0  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e67ad8  488b8c2488050000        MOV RCX,qword ptr [RSP + 0x588]
00e67ae0  ffd2                    CALL RDX
00e67ae2  488b1424                MOV RDX,qword ptr [RSP]
00e67ae6  48899424b8030000        MOV qword ptr [RSP + 0x3b8],RDX
00e67aee  488dbc24c0030000        LEA RDI,[RSP + 0x3c0]
00e67af6  488d742408              LEA RSI,[RSP + 0x8]
00e67afb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e67b00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e67b05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e67b0a  e8c1cb60ff              CALL 0x004746d0
00e67b0f  488b6d00                MOV RBP,qword ptr [RBP]
00e67b13  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e67b1b  4889942430030000        MOV qword ptr [RSP + 0x330],RDX
00e67b23  488dbc2438030000        LEA RDI,[RSP + 0x338]
00e67b2b  488db424c0030000        LEA RSI,[RSP + 0x3c0]
00e67b33  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e67b3c  0f1f4000                NOP dword ptr [RAX]
00e67b40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e67b45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e67b4a  e881cb60ff              CALL 0x004746d0
00e67b4f  488b6d00                MOV RBP,qword ptr [RBP]
00e67b53  4885c0                  TEST RAX,RAX
00e67b56  0f859d000000            JNZ 0x00e67bf9
00e67b5c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e67b64  48837e3800              CMP qword ptr [RSI + 0x38],0x0
00e67b69  751f                    JNZ 0x00e67b8a
00e67b6b  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e67b73  4c8b842468030000        MOV R8,qword ptr [RSP + 0x368]
00e67b7b  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e67b83  31c0                    XOR EAX,EAX
00e67b85  e99f090000              JMP 0x00e68529
00e67b8a  488d058f470e00          LEA RAX,[0xf4c320]
00e67b91  e8eaa75aff              CALL 0x00412380
00e67b96  488d0d23290d00          LEA RCX,[0xf3a4c0]
00e67b9d  488908                  MOV qword ptr [RAX],RCX
00e67ba0  488d15699ec800          LEA RDX,[0x1af1a10]
00e67ba7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e67bab  48894810                MOV qword ptr [RAX + 0x10],RCX
00e67baf  488d0d4a9fc800          LEA RCX,[0x1af1b00]
00e67bb6  48894818                MOV qword ptr [RAX + 0x18],RCX
00e67bba  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e67bc2  4889c1                  MOV RCX,RAX
00e67bc5  bf02000000              MOV EDI,0x2
00e67bca  4889fe                  MOV RSI,RDI
00e67bcd  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e67bd5  e8c642ebff              CALL 0x00d1bea0
00e67bda  b890010000              MOV EAX,0x190
00e67bdf  bbe9030000              MOV EBX,0x3e9
00e67be4  488d0df8352a00          LEA RCX,[0x110b1e3]
00e67beb  bf1a000000              MOV EDI,0x1a
00e67bf0  4881c468050000          ADD RSP,0x568
00e67bf7  5d                      POP RBP
00e67bf8  c3                      RET
00e67bf9  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e67c01  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e67c09  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e67c11  488b0598a73f01          MOV RAX,qword ptr [0x022623b0]
00e67c18  f20f1005089cc900        MOVSD XMM0,qword ptr [0x01b01828]
00e67c20  488b1d099cc900          MOV RBX,qword ptr [0x01b01830]
00e67c27  488b0d0a9cc900          MOV RCX,qword ptr [0x01b01838]
00e67c2e  488b3d0b9cc900          MOV RDI,qword ptr [0x01b01840]
00e67c35  488b350c9cc900          MOV RSI,qword ptr [0x01b01848]
00e67c3c  4c8b050d9cc900          MOV R8,qword ptr [0x01b01850]
00e67c43  4c8b0d0e9cc900          MOV R9,qword ptr [0x01b01858]
00e67c4a  4c8b150f9cc900          MOV R10,qword ptr [0x01b01860]
00e67c51  e8ea1ce9ff              CALL 0x00cf9940
00e67c56  488d05c3a91d00          LEA RAX,[0x1042620]
00e67c5d  488d9c2430030000        LEA RBX,[RSP + 0x330]
00e67c65  e8567e5aff              CALL 0x0040fac0
00e67c6a  4889c3                  MOV RBX,RAX
00e67c6d  488d05aca91d00          LEA RAX,[0x1042620]
00e67c74  e8e79f6bff              CALL 0x00521c60
00e67c79  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e67c81  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e67c89  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e67c91  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e67c99  e8c23cebff              CALL 0x00d1b960
00e67c9e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e67ca6  488dbc2458020000        LEA RDI,[RSP + 0x258]
00e67cae  488d7fe0                LEA RDI,[RDI + -0x20]
00e67cb2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e67cbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e67cc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e67cc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e67cca  e8bcc660ff              CALL 0x0047438b
00e67ccf  488b6d00                MOV RBP,qword ptr [RBP]
00e67cd3  488d15e6270d00          LEA RDX,[0xf3a4c0]
00e67cda  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e67ce2  4c8d1d779cc800          LEA R11,[0x1af1960]
00e67ce9  4c899c2460020000        MOV qword ptr [RSP + 0x260],R11
00e67cf1  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e67cf9  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e67d01  31c0                    XOR EAX,EAX
00e67d03  e8f81a5fff              CALL 0x00459800
00e67d08  e813805aff              CALL 0x0040fd20
00e67d0d  488d15ac270d00          LEA RDX,[0xf3a4c0]
00e67d14  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e67d1c  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e67d24  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e67d2c  4c8d1d4d9cc800          LEA R11,[0x1af1980]
00e67d33  4c899c2480020000        MOV qword ptr [RSP + 0x280],R11
00e67d3b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e67d43  4d85db                  TEST R11,R11
00e67d46  7406                    JZ 0x00e67d4e
00e67d48  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e67d4c  eb03                    JMP 0x00e67d51
00e67d4e  4c89d8                  MOV RAX,R11
00e67d51  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e67d59  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e67d61  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e67d69  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e67d71  488d0d189cc800          LEA RCX,[0x1af1990]
00e67d78  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e67d80  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e67d88  e8137f5aff              CALL 0x0040fca0
00e67d8d  488d0dac280d00          LEA RCX,[0xf3a640]
00e67d94  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e67d9c  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e67da4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e67da9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e67db2  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e67dba  bb02000000              MOV EBX,0x2
00e67dbf  31ff                    XOR EDI,EDI
00e67dc1  488db42458020000        LEA RSI,[RSP + 0x258]
00e67dc9  41b806000000            MOV R8D,0x6
00e67dcf  4d89c1                  MOV R9,R8
00e67dd2  31c9                    XOR ECX,ECX
00e67dd4  e8e7dac6ff              CALL 0x00ad58c0
00e67dd9  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e67de1  488b06                  MOV RAX,qword ptr [RSI]
00e67de4  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e67dec  488d4608                LEA RAX,[RSI + 0x8]
00e67df0  488dbc24c0020000        LEA RDI,[RSP + 0x2c0]
00e67df8  4889c6                  MOV RSI,RAX
00e67dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e67e00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e67e05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e67e0a  e8cfc860ff              CALL 0x004746de
00e67e0f  488b6d00                MOV RBP,qword ptr [RBP]
00e67e13  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e67e1c  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e67e25  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e67e2e  440f11bc24d0040000      MOVUPS xmmword ptr [RSP + 0x4d0],XMM15
00e67e37  488dbc24d8040000        LEA RDI,[RSP + 0x4d8]
00e67e3f  488d7fd0                LEA RDI,[RDI + -0x30]
00e67e43  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e67e48  488d6c24f0              LEA RBP,[RSP + -0x10]
00e67e4d  e827c560ff              CALL 0x00474379
00e67e52  488b6d00                MOV RBP,qword ptr [RBP]
00e67e56  488d8424d0040000        LEA RAX,[RSP + 0x4d0]
00e67e5e  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e67e66  e895275fff              CALL 0x0045a600
00e67e6b  898424d4010000          MOV dword ptr [RSP + 0x1d4],EAX
00e67e72  488d0527461200          LEA RAX,[0xf8c4a0]
00e67e79  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67e81  488d0d31be2800          LEA RCX,[0x10f3cb9]
00e67e88  bf07000000              MOV EDI,0x7
00e67e8d  e8ceff5aff              CALL 0x00417e60
00e67e92  c60001                  MOV byte ptr [RAX],0x1
00e67e95  488d0504461200          LEA RAX,[0xf8c4a0]
00e67e9c  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67ea4  488d0dfc3e2900          LEA RCX,[0x10fbda7]
00e67eab  bf0e000000              MOV EDI,0xe
00e67eb0  e8abff5aff              CALL 0x00417e60
00e67eb5  c60001                  MOV byte ptr [RAX],0x1
00e67eb8  488d05e1451200          LEA RAX,[0xf8c4a0]
00e67ebf  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67ec7  488d0dfa622900          LEA RCX,[0x10fe1c8]
00e67ece  bf10000000              MOV EDI,0x10
00e67ed3  e888ff5aff              CALL 0x00417e60
00e67ed8  c60001                  MOV byte ptr [RAX],0x1
00e67edb  488d05be451200          LEA RAX,[0xf8c4a0]
00e67ee2  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67eea  488d0d26302900          LEA RCX,[0x10faf17]
00e67ef1  bf0d000000              MOV EDI,0xd
00e67ef6  e865ff5aff              CALL 0x00417e60
00e67efb  c60001                  MOV byte ptr [RAX],0x1
00e67efe  488d059b451200          LEA RAX,[0xf8c4a0]
00e67f05  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67f0d  488d0da13e2900          LEA RCX,[0x10fbdb5]
00e67f14  bf0e000000              MOV EDI,0xe
00e67f19  e842ff5aff              CALL 0x00417e60
00e67f1e  c60001                  MOV byte ptr [RAX],0x1
00e67f21  488d0578451200          LEA RAX,[0xf8c4a0]
00e67f28  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67f30  488d0d8c3e2900          LEA RCX,[0x10fbdc3]
00e67f37  bf0e000000              MOV EDI,0xe
00e67f3c  0f1f4000                NOP dword ptr [RAX]
00e67f40  e81bff5aff              CALL 0x00417e60
00e67f45  c60001                  MOV byte ptr [RAX],0x1
00e67f48  488d0551451200          LEA RAX,[0xf8c4a0]
00e67f4f  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67f57  488d0dc62f2900          LEA RCX,[0x10faf24]
00e67f5e  bf0d000000              MOV EDI,0xd
00e67f63  e8f8fe5aff              CALL 0x00417e60
00e67f68  c60001                  MOV byte ptr [RAX],0x1
00e67f6b  488d052e451200          LEA RAX,[0xf8c4a0]
00e67f72  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67f7a  488d0db02f2900          LEA RCX,[0x10faf31]
00e67f81  bf0d000000              MOV EDI,0xd
00e67f86  e8d5fe5aff              CALL 0x00417e60
00e67f8b  c60001                  MOV byte ptr [RAX],0x1
00e67f8e  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e67f96  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e67f9e  488d05fb441200          LEA RAX,[0xf8c4a0]
00e67fa5  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e67fad  e8cefa5aff              CALL 0x00417a80
00e67fb2  84db                    TEST BL,BL
00e67fb4  740c                    JZ 0x00e67fc2
00e67fb6  b800000000              MOV EAX,0x0
00e67fbb  b900000000              MOV ECX,0x0
00e67fc0  eb0c                    JMP 0x00e67fce
00e67fc2  b823000000              MOV EAX,0x23
00e67fc7  488d0dcc012b00          LEA RCX,[0x111819a]
00e67fce  0f84da040000            JZ 0x00e684ae
00e67fd4  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e67fdc  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e67fe4  e8575eebff              CALL 0x00d1de40
00e67fe9  488dbc2440040000        LEA RDI,[RSP + 0x440]
00e67ff1  488d7fd0                LEA RDI,[RDI + -0x30]
00e67ff5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e67ffe  6690                    NOP
00e68000  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e68005  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6800a  e86ac360ff              CALL 0x00474379
00e6800f  488b6d00                MOV RBP,qword ptr [RBP]
00e68013  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6801b  48898c2440040000        MOV qword ptr [RSP + 0x440],RCX
00e68023  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6802b  48898c2448040000        MOV qword ptr [RSP + 0x448],RCX
00e68033  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e6803b  488b11                  MOV RDX,qword ptr [RCX]
00e6803e  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e68042  4889942450040000        MOV qword ptr [RSP + 0x450],RDX
00e6804a  4889b42458040000        MOV qword ptr [RSP + 0x458],RSI
00e68052  48c784247004000001000000  MOV qword ptr [RSP + 0x470],0x1
00e6805e  48c784248004000000020000  MOV qword ptr [RSP + 0x480],0x200
00e6806a  48c784247804000000020000  MOV qword ptr [RSP + 0x478],0x200
00e68076  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e6807e  48899c24b0040000        MOV qword ptr [RSP + 0x4b0],RBX
00e68086  4883791807              CMP qword ptr [RCX + 0x18],0x7
00e6808b  7551                    JNZ 0x00e680de
00e6808d  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00e68091  813a64656661            CMP dword ptr [RDX],0x61666564
00e68097  7545                    JNZ 0x00e680de
00e68099  66817a04756c            CMP word ptr [RDX + 0x4],0x6c75
00e6809f  90                      NOP
00e680a0  753c                    JNZ 0x00e680de
00e680a2  807a0674                CMP byte ptr [RDX + 0x6],0x74
00e680a6  7536                    JNZ 0x00e680de
00e680a8  488d15670c2900          LEA RDX,[0x10f8d16]
00e680af  4889942450040000        MOV qword ptr [RSP + 0x450],RDX
00e680b7  48c78424580400000b000000  MOV qword ptr [RSP + 0x458],0xb
00e680c3  488d155aa42800          LEA RDX,[0x10f2524]
00e680ca  48899424a8040000        MOV qword ptr [RSP + 0x4a8],RDX
00e680d2  48c78424b004000006000000  MOV qword ptr [RSP + 0x4b0],0x6
00e680de  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e680e2  4883fa0b                CMP RDX,0xb
00e680e6  0f858a000000            JNZ 0x00e68176
00e680ec  4c8b01                  MOV R8,qword ptr [RCX]
00e680ef  49b933363043565f5330    MOV R9,0x30535f5643303633
00e680f9  4d3908                  CMP qword ptr [R8],R9
00e680fc  7522                    JNZ 0x00e68120
00e680fe  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e68105  750d                    JNZ 0x00e68114
00e68107  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e6810c  7471                    JZ 0x00e6817f
00e6810e  4883fa0b                CMP RDX,0xb
00e68112  eb10                    JMP 0x00e68124
00e68114  4883fa0b                CMP RDX,0xb
00e68118  eb0a                    JMP 0x00e68124
00e68120  4883fa0b                CMP RDX,0xb
00e68124  7550                    JNZ 0x00e68176
00e68126  49b933363043565f4330    MOV R9,0x30435f5643303633
00e68130  4d3908                  CMP qword ptr [R8],R9
00e68133  751c                    JNZ 0x00e68151
00e68135  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6813c  750d                    JNZ 0x00e6814b
00e6813e  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e68143  743a                    JZ 0x00e6817f
00e68145  4883fa0b                CMP RDX,0xb
00e68149  eb0a                    JMP 0x00e68155
00e6814b  4883fa0b                CMP RDX,0xb
00e6814f  eb04                    JMP 0x00e68155
00e68151  4883fa0b                CMP RDX,0xb
00e68155  751f                    JNZ 0x00e68176
00e68157  48ba33363043565f5730    MOV RDX,0x30575f5643303633
00e68161  493910                  CMP qword ptr [R8],RDX
00e68164  7510                    JNZ 0x00e68176
00e68166  66418178085f56          CMP word ptr [R8 + 0x8],0x565f
00e6816d  7507                    JNZ 0x00e68176
00e6816f  4180780a35              CMP byte ptr [R8 + 0xa],0x35
00e68174  7409                    JZ 0x00e6817f
00e68176  440f11bc24a8040000      MOVUPS xmmword ptr [RSP + 0x4a8],XMM15
00e6817f  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00e68187  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6818b  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e6818f  498b5038                MOV RDX,qword ptr [R8 + 0x38]
00e68193  4889e7                  MOV RDI,RSP
00e68196  488db42440040000        LEA RSI,[RSP + 0x440]
00e6819e  6690                    NOP
00e681a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e681a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e681aa  e813c560ff              CALL 0x004746c2
00e681af  488b6d00                MOV RBP,qword ptr [RBP]
00e681b3  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00e681bb  488b8c2488050000        MOV RCX,qword ptr [RSP + 0x588]
00e681c3  ffd2                    CALL RDX
00e681c5  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e681cd  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e681d5  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e681dd  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e681e5  4885f6                  TEST RSI,RSI
00e681e8  0f85cb000000            JNZ 0x00e682b9
00e681ee  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e681f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e681ff  90                      NOP
00e68200  4881fa98750000          CMP RDX,0x7598
00e68207  0f847a000000            JZ 0x00e68287
00e6820d  4881fa97750000          CMP RDX,0x7597
00e68214  743f                    JZ 0x00e68255
00e68216  4889f8                  MOV RAX,RDI
00e68219  e8827a5aff              CALL 0x0040fca0
00e6821e  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00e68226  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6822d  488d1d78da2900          LEA RBX,[0x1105cac]
00e68234  488d3d05240d00          LEA RDI,[0xf3a640]
00e6823b  4889c6                  MOV RSI,RAX
00e6823e  488b842488050000        MOV RAX,qword ptr [RSP + 0x588]
00e68246  4889ca                  MOV RDX,RCX
00e68249  b916000000              MOV ECX,0x16
00e6824e  ffd2                    CALL RDX
00e68250  e944020000              JMP 0x00e68499
00e68255  488b1d3ca13f01          MOV RBX,qword ptr [0x02262398]
00e6825c  488d055d701200          LEA RAX,[0xf8f2c0]
00e68263  b9ee030000              MOV ECX,0x3ee
00e68268  e8d3e25aff              CALL 0x00416540
00e6826d  488b08                  MOV RCX,qword ptr [RAX]
00e68270  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e68274  b891010000              MOV EAX,0x191
00e68279  bbee030000              MOV EBX,0x3ee
00e6827e  4881c468050000          ADD RSP,0x568
00e68285  5d                      POP RBP
00e68286  c3                      RET
00e68287  488b1d0aa13f01          MOV RBX,qword ptr [0x02262398]
00e6828e  488d052b701200          LEA RAX,[0xf8f2c0]
00e68295  b9ec030000              MOV ECX,0x3ec
00e6829a  e8a1e25aff              CALL 0x00416540
00e6829f  488b08                  MOV RCX,qword ptr [RAX]
00e682a2  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e682a6  b891010000              MOV EAX,0x191
00e682ab  bbec030000              MOV EBX,0x3ec
00e682b0  4881c468050000          ADD RSP,0x568
00e682b7  5d                      POP RBP
00e682b8  c3                      RET
00e682b9  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e682c1  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e682c9  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e682d1  488b05d8a03f01          MOV RAX,qword ptr [0x022623b0]
00e682d8  f20f10050896c900        MOVSD XMM0,qword ptr [0x01b018e8]
00e682e0  488b1d0996c900          MOV RBX,qword ptr [0x01b018f0]
00e682e7  488b0d0a96c900          MOV RCX,qword ptr [0x01b018f8]
00e682ee  488b3d0b96c900          MOV RDI,qword ptr [0x01b01900]
00e682f5  488b350c96c900          MOV RSI,qword ptr [0x01b01908]
00e682fc  4c8b050d96c900          MOV R8,qword ptr [0x01b01910]
00e68303  4c8b0d0e96c900          MOV R9,qword ptr [0x01b01918]
00e6830a  4c8b150f96c900          MOV R10,qword ptr [0x01b01920]
00e68311  e82a16e9ff              CALL 0x00cf9940
00e68316  488d0543741a00          LEA RAX,[0x100f760]
00e6831d  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e68325  e896775aff              CALL 0x0040fac0
00e6832a  4889c3                  MOV RBX,RAX
00e6832d  488d052c741a00          LEA RAX,[0x100f760]
00e68334  e827996bff              CALL 0x00521c60
00e68339  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e68341  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e68349  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e68351  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e68359  e80236ebff              CALL 0x00d1b960
00e6835e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e68366  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00e6836e  488d7fe0                LEA RDI,[RDI + -0x20]
00e68372  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6837b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e68380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e68385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6838a  e8fcbf60ff              CALL 0x0047438b
00e6838f  488b6d00                MOV RBP,qword ptr [RBP]
00e68393  488d1526210d00          LEA RDX,[0xf3a4c0]
00e6839a  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e683a2  4c8d1d6797c800          LEA R11,[0x1af1b10]
00e683a9  4c899c2400020000        MOV qword ptr [RSP + 0x200],R11
00e683b1  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e683b9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e683c1  31c0                    XOR EAX,EAX
00e683c3  e838145fff              CALL 0x00459800
00e683c8  e853795aff              CALL 0x0040fd20
00e683cd  488d15ec200d00          LEA RDX,[0xf3a4c0]
00e683d4  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e683dc  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e683e4  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e683ec  4c8d1d8d95c800          LEA R11,[0x1af1980]
00e683f3  4c899c2420020000        MOV qword ptr [RSP + 0x220],R11
00e683fb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e68403  4d85db                  TEST R11,R11
00e68406  7406                    JZ 0x00e6840e
00e68408  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6840c  eb03                    JMP 0x00e68411
00e6840e  4c89de                  MOV RSI,R11
00e68411  4889b42428020000        MOV qword ptr [RSP + 0x228],RSI
00e68419  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e68421  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e68429  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e68431  488d0d5895c800          LEA RCX,[0x1af1990]
00e68438  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e68440  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e68448  e853785aff              CALL 0x0040fca0
00e6844d  488d0dec210d00          LEA RCX,[0xf3a640]
00e68454  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e6845c  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e68464  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e68469  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e68472  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e6847a  bb02000000              MOV EBX,0x2
00e6847f  31c9                    XOR ECX,ECX
00e68481  31ff                    XOR EDI,EDI
00e68483  488db424f8010000        LEA RSI,[RSP + 0x1f8]
00e6848b  41b806000000            MOV R8D,0x6
00e68491  4d89c1                  MOV R9,R8
00e68494  e827d4c6ff              CALL 0x00ad58c0
00e68499  b8c8000000              MOV EAX,0xc8
00e6849e  31db                    XOR EBX,EBX
00e684a0  31c9                    XOR ECX,ECX
00e684a2  4889df                  MOV RDI,RBX
00e684a5  4881c468050000          ADD RSP,0x568
00e684ac  5d                      POP RBP
00e684ad  c3                      RET
00e684ae  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e684b6  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e684be  488d057b430e00          LEA RAX,[0xf4c840]
00e684c5  e8b69e5aff              CALL 0x00412380
00e684ca  488d0def1f0d00          LEA RCX,[0xf3a4c0]
00e684d1  488908                  MOV qword ptr [RAX],RCX
00e684d4  488d0dd595c800          LEA RCX,[0x1af1ab0]
00e684db  48894808                MOV qword ptr [RAX + 0x8],RCX
00e684df  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e684e7  4889c1                  MOV RCX,RAX
00e684ea  bf01000000              MOV EDI,0x1
00e684ef  4889fe                  MOV RSI,RDI
00e684f2  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e684fa  e8a139ebff              CALL 0x00d1bea0
00e684ff  b890010000              MOV EAX,0x190
00e68504  bbe9030000              MOV EBX,0x3e9
00e68509  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e68511  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e68519  4881c468050000          ADD RSP,0x568
00e68520  5d                      POP RBP
00e68521  c3                      RET
00e68522  4883c220                ADD RDX,0x20
00e68526  48ffc0                  INC RAX
00e68529  4c39c0                  CMP RAX,R8
00e6852c  7d66                    JGE 0x00e68594
00e6852e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e68532  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e68536  75ea                    JNZ 0x00e68522
00e68538  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e68540  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e68548  488b1a                  MOV RBX,qword ptr [RDX]
00e6854b  488b06                  MOV RAX,qword ptr [RSI]
00e6854e  e82df259ff              CALL 0x00407780
00e68553  84c0                    TEST AL,AL
00e68555  7522                    JNZ 0x00e68579
00e68557  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e6855f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e68567  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6856f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e68577  eba9                    JMP 0x00e68522
00e68579  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e68581  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e68589  4839d1                  CMP RCX,RDX
00e6858c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e68594  0f8c3ff8ffff            JL 0x00e67dd9
00e6859a  488d057f3d0e00          LEA RAX,[0xf4c320]
00e685a1  e8da9d5aff              CALL 0x00412380
00e685a6  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e685ae  488d0d0b1f0d00          LEA RCX,[0xf3a4c0]
00e685b5  488908                  MOV qword ptr [RAX],RCX
00e685b8  488d157194c800          LEA RDX,[0x1af1a30]
00e685bf  48895008                MOV qword ptr [RAX + 0x8],RDX
00e685c3  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e685cb  488b1a                  MOV RBX,qword ptr [RDX]
00e685ce  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e685d2  4889d8                  MOV RAX,RBX
00e685d5  4889d3                  MOV RBX,RDX
00e685d8  e843775aff              CALL 0x0040fd20
00e685dd  488d0ddc1e0d00          LEA RCX,[0xf3a4c0]
00e685e4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e685ec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e685f0  833de90f430100          CMP dword ptr [0x022995e0],0x0
00e685f7  7410                    JZ 0x00e68609
00e685f9  e8c2b660ff              CALL 0x00473cc0
00e685fe  498903                  MOV qword ptr [R11],RAX
00e68601  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e68605  4d894308                MOV qword ptr [R11 + 0x8],R8
00e68609  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6860d  488b842480050000        MOV RAX,qword ptr [RSP + 0x580]
00e68615  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00e6861d  4889d1                  MOV RCX,RDX
00e68620  bf02000000              MOV EDI,0x2
00e68625  4889fe                  MOV RSI,RDI
00e68628  e87338ebff              CALL 0x00d1bea0
00e6862d  b890010000              MOV EAX,0x190
00e68632  bbe9030000              MOV EBX,0x3e9
00e68637  488d0d87b32a00          LEA RCX,[0x11139c5]
00e6863e  bf20000000              MOV EDI,0x20
00e68643  4881c468050000          ADD RSP,0x568
00e6864a  5d                      POP RBP
00e6864b  c3                      RET
00e6864c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68651  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e68656  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6865b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e68660  e87b9760ff              CALL 0x00471de0
00e68665  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6866a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6866f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e68674  e967efffff              JMP 0x00e675e0
