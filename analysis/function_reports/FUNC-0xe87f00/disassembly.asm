// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser
// function_id: FUNC-0xe87f00
// entry: 0xe87f00  body_end(excl): 0xe890d7
// instructions: 859

00e87f00  4c8da42458f4ffff        LEA R12,[RSP + -0xba8]
00e87f08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e87f0c  0f868c110000            JBE 0x00e8909e
00e87f12  55                      PUSH RBP
00e87f13  4889e5                  MOV RBP,RSP
00e87f16  4881ec200c0000          SUB RSP,0xc20
00e87f1d  48899c24e80e0000        MOV qword ptr [RSP + 0xee8],RBX
00e87f25  48898c24f00e0000        MOV qword ptr [RSP + 0xef0],RCX
00e87f2d  440f11bc24880d0000      MOVUPS xmmword ptr [RSP + 0xd88],XMM15
00e87f36  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e87f3e  488d7fd0                LEA RDI,[RDI + -0x30]
00e87f42  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87f47  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87f4c  e8e3c35eff              CALL 0x00474334
00e87f51  488b6d00                MOV RBP,qword ptr [RBP]
00e87f55  488b9424880c0000        MOV RDX,qword ptr [RSP + 0xc88]
00e87f5d  0f1f00                  NOP dword ptr [RAX]
00e87f60  4885d2                  TEST RDX,RDX
00e87f63  7415                    JZ 0x00e87f7a
00e87f65  4c8b8424800c0000        MOV R8,qword ptr [RSP + 0xc80]
00e87f6d  31f6                    XOR ESI,ESI
00e87f6f  31ff                    XOR EDI,EDI
00e87f71  49c7c1ffffffff          MOV R9,-0x1
00e87f78  eb56                    JMP 0x00e87fd0
00e87f7a  488b9424300c0000        MOV RDX,qword ptr [RSP + 0xc30]
00e87f82  48899424880d0000        MOV qword ptr [RSP + 0xd88],RDX
00e87f8a  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e87f92  488db424380c0000        LEA RSI,[RSP + 0xc38]
00e87f9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e87fa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87fa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e87faa  e86bc65eff              CALL 0x0047461a
00e87faf  488b6d00                MOV RBP,qword ptr [RBP]
00e87fb3  31c0                    XOR EAX,EAX
00e87fb5  31db                    XOR EBX,EBX
00e87fb7  31c9                    XOR ECX,ECX
00e87fb9  4881c4200c0000          ADD RSP,0xc20
00e87fc0  5d                      POP RBP
00e87fc1  c3                      RET
00e87fc2  4983c030                ADD R8,0x30
00e87fc6  4d8d5101                LEA R10,[R9 + 0x1]
00e87fca  4989f1                  MOV R9,RSI
00e87fcd  4c89d6                  MOV RSI,R10
00e87fd0  4839d6                  CMP RSI,RDX
00e87fd3  0f8d8f000000            JGE 0x00e88068
00e87fd9  410f1000                MOVUPS XMM0,xmmword ptr [R8]
00e87fdd  0f11842420030000        MOVUPS xmmword ptr [RSP + 0x320],XMM0
00e87fe5  410f104010              MOVUPS XMM0,xmmword ptr [R8 + 0x10]
00e87fea  0f11842430030000        MOVUPS xmmword ptr [RSP + 0x330],XMM0
00e87ff2  410f104020              MOVUPS XMM0,xmmword ptr [R8 + 0x20]
00e87ff7  0f11842440030000        MOVUPS xmmword ptr [RSP + 0x340],XMM0
00e87fff  4883bc242803000007      CMP qword ptr [RSP + 0x328],0x7
00e88008  7550                    JNZ 0x00e8805a
00e8800a  4c8b942420030000        MOV R10,qword ptr [RSP + 0x320]
00e88012  41813a62726f77          CMP dword ptr [R10],0x776f7262
00e88019  7531                    JNZ 0x00e8804c
00e8801b  6641817a047365          CMP word ptr [R10 + 0x4],0x6573
00e88022  751a                    JNZ 0x00e8803e
00e88024  41807a0672              CMP byte ptr [R10 + 0x6],0x72
00e88029  7508                    JNZ 0x00e88033
00e8802b  48ffc7                  INC RDI
00e8802e  4989f1                  MOV R9,RSI
00e88031  eb8f                    JMP 0x00e87fc2
00e88033  4d89ca                  MOV R10,R9
00e88036  4989f1                  MOV R9,RSI
00e88039  4c89d6                  MOV RSI,R10
00e8803c  eb84                    JMP 0x00e87fc2
00e8803e  4d89ca                  MOV R10,R9
00e88041  4989f1                  MOV R9,RSI
00e88044  4c89d6                  MOV RSI,R10
00e88047  e976ffffff              JMP 0x00e87fc2
00e8804c  4d89ca                  MOV R10,R9
00e8804f  4989f1                  MOV R9,RSI
00e88052  4c89d6                  MOV RSI,R10
00e88055  e968ffffff              JMP 0x00e87fc2
00e8805a  4d89ca                  MOV R10,R9
00e8805d  4989f1                  MOV R9,RSI
00e88060  4c89d6                  MOV RSI,R10
00e88063  e95affffff              JMP 0x00e87fc2
00e88068  4885ff                  TEST RDI,RDI
00e8806b  0f84da040000            JZ 0x00e8854b
00e88071  4883ff01                CMP RDI,0x1
00e88075  0f8f07040000            JG 0x00e88482
00e8807b  488b9424880c0000        MOV RDX,qword ptr [RSP + 0xc88]
00e88083  4939d1                  CMP R9,RDX
00e88086  0f8306100000            JNC 0x00e89092
00e8808c  488b9424800c0000        MOV RDX,qword ptr [RSP + 0xc80]
00e88094  4f8d0449                LEA R8,[R9 + R9*0x2]
00e88098  49c1e004                SHL R8,0x4
00e8809c  4a8b540228              MOV RDX,qword ptr [RDX + R8*0x1 + 0x28]
00e880a1  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e880a5  4d85c0                  TEST R8,R8
00e880a8  0f8490030000            JZ 0x00e8843e
00e880ae  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e880b6  4c89842410020000        MOV qword ptr [RSP + 0x210],R8
00e880be  48898c24f00e0000        MOV qword ptr [RSP + 0xef0],RCX
00e880c6  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e880ce  48898424e00e0000        MOV qword ptr [RSP + 0xee0],RAX
00e880d6  488d05431a1800          LEA RAX,[0x1009b20]
00e880dd  0f1f00                  NOP dword ptr [RAX]
00e880e0  e89ba258ff              CALL 0x00412380
00e880e5  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e880ed  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00e880f5  e866845fff              CALL 0x00480560
00e880fa  488d053f250b00          LEA RAX,[0xf3a640]
00e88101  e87aa258ff              CALL 0x00412380
00e88106  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e8810e  48c700f4010000          MOV qword ptr [RAX],0x1f4
00e88115  4883bc24380c000006      CMP qword ptr [RSP + 0xc38],0x6
00e8811e  6690                    NOP
00e88120  7c24                    JL 0x00e88146
00e88122  488b8424300c0000        MOV RAX,qword ptr [RSP + 0xc30]
00e8812a  488d1dd5a32600          LEA RBX,[0x10f2506]
00e88131  b906000000              MOV ECX,0x6
00e88136  e845f657ff              CALL 0x00407780
00e8813b  84c0                    TEST AL,AL
00e8813d  7407                    JZ 0x00e88146
00e8813f  ba01000000              MOV EDX,0x1
00e88144  eb27                    JMP 0x00e8816d
00e88146  488b8424300c0000        MOV RAX,qword ptr [RSP + 0xc30]
00e8814e  488b9c24380c0000        MOV RBX,qword ptr [RSP + 0xc38]
00e88156  488d0dafa32600          LEA RCX,[0x10f250c]
00e8815d  bf06000000              MOV EDI,0x6
00e88162  e899d068ff              CALL 0x00515200
00e88167  4885c0                  TEST RAX,RAX
00e8816a  0f9dc2                  SETGE DL
00e8816d  84d2                    TEST DL,DL
00e8816f  0f841d010000            JZ 0x00e88292
00e88175  488bbc24300c0000        MOV RDI,qword ptr [RSP + 0xc30]
00e8817d  488bb424380c0000        MOV RSI,qword ptr [RSP + 0xc38]
00e88185  488b8424e00e0000        MOV RAX,qword ptr [RSP + 0xee0]
00e8818d  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e88195  488b8c24f00e0000        MOV RCX,qword ptr [RSP + 0xef0]
00e8819d  0f1f00                  NOP dword ptr [RAX]
00e881a0  e8bb67fdff              CALL 0x00e5e960
00e881a5  488dbc24e0060000        LEA RDI,[RSP + 0x6e0]
00e881ad  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e881b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e881bf  90                      NOP
00e881c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e881c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e881ca  e86ec15eff              CALL 0x0047433d
00e881cf  488b6d00                MOV RBP,qword ptr [RBP]
00e881d3  488b9424e00e0000        MOV RDX,qword ptr [RSP + 0xee0]
00e881db  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e881df  4c8b4a20                MOV R9,qword ptr [RDX + 0x20]
00e881e3  4d8b4020                MOV R8,qword ptr [R8 + 0x20]
00e881e7  488b8c24f00e0000        MOV RCX,qword ptr [RSP + 0xef0]
00e881ef  4889c7                  MOV RDI,RAX
00e881f2  4889de                  MOV RSI,RBX
00e881f5  4c89c8                  MOV RAX,R9
00e881f8  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e88200  41ffd0                  CALL R8
00e88203  488dbc24e0060000        LEA RDI,[RSP + 0x6e0]
00e8820b  4889e6                  MOV RSI,RSP
00e8820e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e88217  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e88220  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88225  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8822a  e8f9c35eff              CALL 0x00474628
00e8822f  488b6d00                MOV RBP,qword ptr [RBP]
00e88233  488dbc24a0050000        LEA RDI,[RSP + 0x5a0]
00e8823b  488db424e0060000        LEA RSI,[RSP + 0x6e0]
00e88243  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88248  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8824d  e8d6c35eff              CALL 0x00474628
00e88252  488b6d00                MOV RBP,qword ptr [RBP]
00e88256  488b942480060000        MOV RDX,qword ptr [RSP + 0x680]
00e8825e  6690                    NOP
00e88260  4885d2                  TEST RDX,RDX
00e88263  7e20                    JLE 0x00e88285
00e88265  4889d6                  MOV RSI,RDX
00e88268  48c1ea3f                SHR RDX,0x3f
00e8826c  4801f2                  ADD RDX,RSI
00e8826f  48d1fa                  SAR RDX,0x1
00e88272  488bb424f8020000        MOV RSI,qword ptr [RSP + 0x2f8]
00e8827a  488916                  MOV qword ptr [RSI],RDX
00e8827d  0f1f00                  NOP dword ptr [RAX]
00e88280  e97c010000              JMP 0x00e88401
00e88285  488bb424f8020000        MOV RSI,qword ptr [RSP + 0x2f8]
00e8828d  e96f010000              JMP 0x00e88401
00e88292  440f11bc2450030000      MOVUPS xmmword ptr [RSP + 0x350],XMM15
00e8829b  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e882a4  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00e882ad  488dbc24d0040000        LEA RDI,[RSP + 0x4d0]
00e882b5  488d7fd0                LEA RDI,[RDI + -0x30]
00e882b9  0f1f8000000000          NOP dword ptr [RAX]
00e882c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e882c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e882ca  e893c05eff              CALL 0x00474362
00e882cf  488b6d00                MOV RBP,qword ptr [RBP]
00e882d3  488d8424d0040000        LEA RAX,[RSP + 0x4d0]
00e882db  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e882e3  e818235dff              CALL 0x0045a600
00e882e8  8984245c030000          MOV dword ptr [RSP + 0x35c],EAX
00e882ef  488dbc24200a0000        LEA RDI,[RSP + 0xa20]
00e882f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e88300  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88305  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8830a  e8e9bf5eff              CALL 0x004742f8
00e8830f  488b6d00                MOV RBP,qword ptr [RBP]
00e88313  e848eee8ff              CALL 0x00d17160
00e88318  488dbc24200a0000        LEA RDI,[RSP + 0xa20]
00e88320  4889e6                  MOV RSI,RSP
00e88323  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88328  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8832d  e84ec25eff              CALL 0x00474580
00e88332  488b6d00                MOV RBP,qword ptr [RBP]
00e88336  488dbc2420080000        LEA RDI,[RSP + 0x820]
00e8833e  488db424200a0000        LEA RSI,[RSP + 0xa20]
00e88346  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8834b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e88350  e82bc25eff              CALL 0x00474580
00e88355  488b6d00                MOV RBP,qword ptr [RBP]
00e88359  4885c0                  TEST RAX,RAX
00e8835c  740a                    JZ 0x00e88368
00e8835e  488d942450030000        LEA RDX,[RSP + 0x350]
00e88366  eb23                    JMP 0x00e8838b
00e88368  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00e88370  488d0589411000          LEA RAX,[0xf8c500]
00e88377  488d0d582b2700          LEA RCX,[0x10faed6]
00e8837e  bf0d000000              MOV EDI,0xd
00e88383  e838f358ff              CALL 0x004176c0
00e88388  488b10                  MOV RDX,qword ptr [RAX]
00e8838b  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e88393  488b8c24300c0000        MOV RCX,qword ptr [RSP + 0xc30]
00e8839b  488bbc24380c0000        MOV RDI,qword ptr [RSP + 0xc38]
00e883a3  488d0596401000          LEA RAX,[0xf8c440]
00e883aa  4889d3                  MOV RBX,RDX
00e883ad  e80ef358ff              CALL 0x004176c0
00e883b2  48833800                CMP qword ptr [RAX],0x0
00e883b6  7f0a                    JG 0x00e883c2
00e883b8  488bb424f8020000        MOV RSI,qword ptr [RSP + 0x2f8]
00e883c0  eb3f                    JMP 0x00e88401
00e883c2  488b8c24300c0000        MOV RCX,qword ptr [RSP + 0xc30]
00e883ca  488bbc24380c0000        MOV RDI,qword ptr [RSP + 0xc38]
00e883d2  488d0567401000          LEA RAX,[0xf8c440]
00e883d9  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00e883e1  e8daf258ff              CALL 0x004176c0
00e883e6  488b10                  MOV RDX,qword ptr [RAX]
00e883e9  4889d6                  MOV RSI,RDX
00e883ec  48c1ea3f                SHR RDX,0x3f
00e883f0  4801f2                  ADD RDX,RSI
00e883f3  48d1fa                  SAR RDX,0x1
00e883f6  488bb424f8020000        MOV RSI,qword ptr [RSP + 0x2f8]
00e883fe  488916                  MOV qword ptr [RSI],RDX
00e88401  488d05b8200b00          LEA RAX,[0xf3a4c0]
00e88408  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00e88410  4889d9                  MOV RCX,RBX
00e88413  e8e8d15cff              CALL 0x00455600
00e88418  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e88420  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e88428  488b32                  MOV RSI,qword ptr [RDX]
00e8842b  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8842f  4889bc2468020000        MOV qword ptr [RSP + 0x268],RDI
00e88437  31c9                    XOR ECX,ECX
00e88439  e987010000              JMP 0x00e885c5
00e8843e  488b9424300c0000        MOV RDX,qword ptr [RSP + 0xc30]
00e88446  48899424880d0000        MOV qword ptr [RSP + 0xd88],RDX
00e8844e  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e88456  488db424380c0000        LEA RSI,[RSP + 0xc38]
00e8845e  6690                    NOP
00e88460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88465  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8846a  e8abc15eff              CALL 0x0047461a
00e8846f  488b6d00                MOV RBP,qword ptr [RBP]
00e88473  31c0                    XOR EAX,EAX
00e88475  31db                    XOR EBX,EBX
00e88477  31c9                    XOR ECX,ECX
00e88479  4881c4200c0000          ADD RSP,0xc20
00e88480  5d                      POP RBP
00e88481  c3                      RET
00e88482  488b1d0f9f3d01          MOV RBX,qword ptr [0x02262398]
00e88489  488d05306e1000          LEA RAX,[0xf8f2c0]
00e88490  b97c270000              MOV ECX,0x277c
00e88495  e8a6e058ff              CALL 0x00416540
00e8849a  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8849e  4889942400020000        MOV qword ptr [RSP + 0x200],RDX
00e884a6  488b30                  MOV RSI,qword ptr [RAX]
00e884a9  4889b42470020000        MOV qword ptr [RSP + 0x270],RSI
00e884b1  488d0568951300          LEA RAX,[0xfc1a20]
00e884b8  e8c39e58ff              CALL 0x00412380
00e884bd  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00e884c5  48895008                MOV qword ptr [RAX + 0x8],RDX
00e884c9  833d1011410100          CMP dword ptr [0x022995e0],0x0
00e884d0  750e                    JNZ 0x00e884e0
00e884d2  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e884da  eb14                    JMP 0x00e884f0
00e884e0  e8bbb75eff              CALL 0x00473ca0
00e884e5  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e884ed  498913                  MOV qword ptr [R11],RDX
00e884f0  488910                  MOV qword ptr [RAX],RDX
00e884f3  488b9424300c0000        MOV RDX,qword ptr [RSP + 0xc30]
00e884fb  48899424880d0000        MOV qword ptr [RSP + 0xd88],RDX
00e88503  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e8850b  488db424380c0000        LEA RSI,[RSP + 0xc38]
00e88513  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8851c  0f1f4000                NOP dword ptr [RAX]
00e88520  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88525  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8852a  e8ebc05eff              CALL 0x0047461a
00e8852f  488b6d00                MOV RBP,qword ptr [RBP]
00e88533  4889c3                  MOV RBX,RAX
00e88536  b97c270000              MOV ECX,0x277c
00e8853b  488d05fedfc600          LEA RAX,[0x1af6540]
00e88542  4881c4200c0000          ADD RSP,0xc20
00e88549  5d                      POP RBP
00e8854a  c3                      RET
00e8854b  488b9424300c0000        MOV RDX,qword ptr [RSP + 0xc30]
00e88553  48899424880d0000        MOV qword ptr [RSP + 0xd88],RDX
00e8855b  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e88563  488db424380c0000        LEA RSI,[RSP + 0xc38]
00e8856b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88570  488d6c24f0              LEA RBP,[RSP + -0x10]
00e88575  e8a0c05eff              CALL 0x0047461a
00e8857a  488b6d00                MOV RBP,qword ptr [RBP]
00e8857e  31c0                    XOR EAX,EAX
00e88580  31db                    XOR EBX,EBX
00e88582  31c9                    XOR ECX,ECX
00e88584  4881c4200c0000          ADD RSP,0xc20
00e8858b  5d                      POP RBP
00e8858c  c3                      RET
00e8858d  48895818                MOV qword ptr [RAX + 0x18],RBX
00e88591  e8aaff5bff              CALL 0x00448540
00e88596  488bb424d8020000        MOV RSI,qword ptr [RSP + 0x2d8]
00e8859e  4883c610                ADD RSI,0x10
00e885a2  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e885aa  48ffc1                  INC RCX
00e885ad  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00e885b5  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e885bd  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00e885c5  4839f9                  CMP RCX,RDI
00e885c8  0f8d8f010000            JGE 0x00e8875d
00e885ce  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00e885d6  4889b424d8020000        MOV qword ptr [RSP + 0x2d8],RSI
00e885de  488b0e                  MOV RCX,qword ptr [RSI]
00e885e1  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e885e9  488b5608                MOV RDX,qword ptr [RSI + 0x8]
00e885ed  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e885f5  488d0524891e00          LEA RAX,[0x1070f20]
00e885fc  0f1f4000                NOP dword ptr [RAX]
00e88600  e87b9d58ff              CALL 0x00412380
00e88605  488d0d340b0000          LEA RCX,[0xe89140]
00e8860c  488908                  MOV qword ptr [RAX],RCX
00e8860f  833dca0f410100          CMP dword ptr [0x022995e0],0x0
00e88616  750a                    JNZ 0x00e88622
00e88618  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e88620  eb10                    JMP 0x00e88632
00e88622  e879b65eff              CALL 0x00473ca0
00e88627  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e8862f  498913                  MOV qword ptr [R11],RDX
00e88632  48895008                MOV qword ptr [RAX + 0x8],RDX
00e88636  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00e8863e  48895818                MOV qword ptr [RAX + 0x18],RBX
00e88642  48895820                MOV qword ptr [RAX + 0x20],RBX
00e88646  833d930f410100          CMP dword ptr [0x022995e0],0x0
00e8864d  7513                    JNZ 0x00e88662
00e8864f  488bb424e0020000        MOV RSI,qword ptr [RSP + 0x2e0]
00e88657  488bbc24e00e0000        MOV RDI,qword ptr [RSP + 0xee0]
00e8865f  90                      NOP
00e88660  eb1c                    JMP 0x00e8867e
00e88662  e859b65eff              CALL 0x00473cc0
00e88667  488bb424e0020000        MOV RSI,qword ptr [RSP + 0x2e0]
00e8866f  498933                  MOV qword ptr [R11],RSI
00e88672  488bbc24e00e0000        MOV RDI,qword ptr [RSP + 0xee0]
00e8867a  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e8867e  48897010                MOV qword ptr [RAX + 0x10],RSI
00e88682  48897828                MOV qword ptr [RAX + 0x28],RDI
00e88686  4c8b8424e8020000        MOV R8,qword ptr [RSP + 0x2e8]
00e8868e  4c894030                MOV qword ptr [RAX + 0x30],R8
00e88692  833d470f410100          CMP dword ptr [0x022995e0],0x0
00e88699  7512                    JNZ 0x00e886ad
00e8869b  4c8b8c24f00e0000        MOV R9,qword ptr [RSP + 0xef0]
00e886a3  4c8b9424f8020000        MOV R10,qword ptr [RSP + 0x2f8]
00e886ab  eb1c                    JMP 0x00e886c9
00e886ad  e80eb65eff              CALL 0x00473cc0
00e886b2  4c8b8c24f00e0000        MOV R9,qword ptr [RSP + 0xef0]
00e886ba  4d890b                  MOV qword ptr [R11],R9
00e886bd  4c8b9424f8020000        MOV R10,qword ptr [RSP + 0x2f8]
00e886c5  4d895308                MOV qword ptr [R11 + 0x8],R10
00e886c9  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e886d1  4c894838                MOV qword ptr [RAX + 0x38],R9
00e886d5  4c895040                MOV qword ptr [RAX + 0x40],R10
00e886d9  48895848                MOV qword ptr [RAX + 0x48],RBX
00e886dd  488d05dce41900          LEA RAX,[0x1026bc0]
00e886e4  e8979c58ff              CALL 0x00412380
00e886e9  488d0df0090000          LEA RCX,[0xe890e0]
00e886f0  488908                  MOV qword ptr [RAX],RCX
00e886f3  833de60e410100          CMP dword ptr [0x022995e0],0x0
00e886fa  750a                    JNZ 0x00e88706
00e886fc  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e88704  eb10                    JMP 0x00e88716
00e88706  e895b55eff              CALL 0x00473ca0
00e8870b  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e88713  498913                  MOV qword ptr [R11],RDX
00e88716  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8871a  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e88722  48895010                MOV qword ptr [RAX + 0x10],RDX
00e88726  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e8872e  48895820                MOV qword ptr [RAX + 0x20],RBX
00e88732  833da70e410100          CMP dword ptr [0x022995e0],0x0
00e88739  750d                    JNZ 0x00e88748
00e8873b  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00e88743  e945feffff              JMP 0x00e8858d
00e88748  e853b55eff              CALL 0x00473ca0
00e8874d  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00e88755  49891b                  MOV qword ptr [R11],RBX
00e88758  e930feffff              JMP 0x00e8858d
00e8875d  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00e88765  e8367f5fff              CALL 0x004806a0
00e8876a  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e88772  31c0                    XOR EAX,EAX
00e88774  31d2                    XOR EDX,EDX
00e88776  31db                    XOR EBX,EBX
00e88778  e983010000              JMP 0x00e88900
00e8877d  4c89942448020000        MOV qword ptr [RSP + 0x248],R10
00e88785  4889bc24a8020000        MOV qword ptr [RSP + 0x2a8],RDI
00e8878d  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e88795  488b11                  MOV RDX,qword ptr [RCX]
00e88798  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e887a0  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e887a4  4889b42408020000        MOV qword ptr [RSP + 0x208],RSI
00e887ac  48ffc0                  INC RAX
00e887af  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e887b7  bb0a000000              MOV EBX,0xa
00e887bc  0f1f4000                NOP dword ptr [RAX]
00e887c0  e89b4960ff              CALL 0x0048d160
00e887c5  488dbc2450040000        LEA RDI,[RSP + 0x450]
00e887cd  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e887d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e887df  90                      NOP
00e887e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e887e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e887ea  e893bb5eff              CALL 0x00474382
00e887ef  488b6d00                MOV RBP,qword ptr [RBP]
00e887f3  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e887fb  48898c2458040000        MOV qword ptr [RSP + 0x458],RCX
00e88803  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e8880b  48898c2450040000        MOV qword ptr [RSP + 0x450],RCX
00e88813  48c784246804000001000000  MOV qword ptr [RSP + 0x468],0x1
00e8881f  488d0d4254c600          LEA RCX,[0x1aedc68]
00e88826  48898c2460040000        MOV qword ptr [RSP + 0x460],RCX
00e8882e  48899c2478040000        MOV qword ptr [RSP + 0x478],RBX
00e88836  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e8883e  48c784248804000001000000  MOV qword ptr [RSP + 0x488],0x1
00e8884a  488d0dc753c600          LEA RCX,[0x1aedc18]
00e88851  48898c2480040000        MOV qword ptr [RSP + 0x480],RCX
00e88859  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e88861  48898c2498040000        MOV qword ptr [RSP + 0x498],RCX
00e88869  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e88871  48898c2490040000        MOV qword ptr [RSP + 0x490],RCX
00e88879  48c78424a804000005000000  MOV qword ptr [RSP + 0x4a8],0x5
00e88885  488d0d68662600          LEA RCX,[0x10eeef4]
00e8888c  48898c24a0040000        MOV qword ptr [RSP + 0x4a0],RCX
00e88894  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e8889c  48898c24b8040000        MOV qword ptr [RSP + 0x4b8],RCX
00e888a4  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e888ac  48898c24b0040000        MOV qword ptr [RSP + 0x4b0],RCX
00e888b4  48c78424c804000002000000  MOV qword ptr [RSP + 0x4c8],0x2
00e888c0  488d0da7072600          LEA RCX,[0x10e906e]
00e888c7  48898c24c0040000        MOV qword ptr [RSP + 0x4c0],RCX
00e888cf  31c0                    XOR EAX,EAX
00e888d1  488d9c2450040000        LEA RBX,[RSP + 0x450]
00e888d9  b908000000              MOV ECX,0x8
00e888de  4889cf                  MOV RDI,RCX
00e888e1  e85a095dff              CALL 0x00459240
00e888e6  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e888ee  4883c110                ADD RCX,0x10
00e888f2  4889da                  MOV RDX,RBX
00e888f5  4889c3                  MOV RBX,RAX
00e888f8  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e88900  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00e88908  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e88910  4c8b842410020000        MOV R8,qword ptr [RSP + 0x210]
00e88918  4c39c0                  CMP RAX,R8
00e8891b  7d32                    JGE 0x00e8894f
00e8891d  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e88925  48394608                CMP qword ptr [RSI + 0x8],RAX
00e88929  7e1a                    JLE 0x00e88945
00e8892b  488b3e                  MOV RDI,qword ptr [RSI]
00e8892e  4989c1                  MOV R9,RAX
00e88931  49c1e104                SHL R9,0x4
00e88935  4e8b540f08              MOV R10,qword ptr [RDI + R9*0x1 + 0x8]
00e8893a  4a8b3c0f                MOV RDI,qword ptr [RDI + R9*0x1]
00e8893e  6690                    NOP
00e88940  e938feffff              JMP 0x00e8877d
00e88945  4531d2                  XOR R10D,R10D
00e88948  31ff                    XOR EDI,EDI
00e8894a  e92efeffff              JMP 0x00e8877d
00e8894f  4885d2                  TEST RDX,RDX
00e88952  0f8482030000            JZ 0x00e88cda
00e88958  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e88960  488d35a9e3c700          LEA RSI,[0x1b06d10]
00e88967  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8896c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e88971  e868bd5eff              CALL 0x004746de
00e88976  488b6d00                MOV RBP,qword ptr [RBP]
00e8897a  e881f964ff              CALL 0x004d8300
00e8897f  90                      NOP
00e88980  e83be164ff              CALL 0x004d6ac0
00e88985  488d8880510100          LEA RCX,[RAX + 0x15180]
00e8898c  48d1e9                  SHR RCX,0x1
00e8898f  4889c2                  MOV RDX,RAX
00e88992  48b8645578a799bcebdd    MOV RAX,-0x221443665887aa9c
00e8899c  4889d3                  MOV RBX,RDX
00e8899f  48f7e1                  MUL RCX
00e889a2  48c1ea12                SHR RDX,0x12
00e889a6  4869c2803a0900          IMUL RAX,RDX,0x93a80
00e889ad  4829c3                  SUB RBX,RAX
00e889b0  488d8380510100          LEA RAX,[RBX + 0x15180]
00e889b7  4889c1                  MOV RCX,RAX
00e889ba  48b8b74a897206452ec2    MOV RAX,-0x3dd1baf98d76b549
00e889c4  48f7e9                  IMUL RCX
00e889c7  488d0413                LEA RAX,[RBX + RDX*0x1]
00e889cb  488d8080510100          LEA RAX,[RAX + 0x15180]
00e889d2  48c1f810                SAR RAX,0x10
00e889d6  48c1f93f                SAR RCX,0x3f
00e889da  4829c8                  SUB RAX,RCX
00e889dd  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e889e5  e816f964ff              CALL 0x004d8300
00e889ea  488d3db9c02700          LEA RDI,[0x1104aaa]
00e889f1  be15000000              MOV ESI,0x15
00e889f6  e8655f64ff              CALL 0x004ce960
00e889fb  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e88a03  4883f907                CMP RCX,0x7
00e88a07  0f8378060000            JNC 0x00e89085
00e88a0d  48c1e104                SHL RCX,0x4
00e88a11  4c8b840ce0030000        MOV R8,qword ptr [RSP + RCX*0x1 + 0x3e0]
00e88a19  4c8b8c0ce8030000        MOV R9,qword ptr [RSP + RCX*0x1 + 0x3e8]
00e88a21  4889d9                  MOV RCX,RBX
00e88a24  488d3d360f2600          LEA RDI,[0x10e9961]
00e88a2b  be03000000              MOV ESI,0x3
00e88a30  4889c3                  MOV RBX,RAX
00e88a33  31c0                    XOR EAX,EAX
00e88a35  e8e60a5dff              CALL 0x00459520
00e88a3a  4883bc24480c000000      CMP qword ptr [RSP + 0xc48],0x0
00e88a43  0f84a7000000            JZ 0x00e88af0
00e88a49  488b9424400c0000        MOV RDX,qword ptr [RSP + 0xc40]
00e88a51  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e88a56  0f8594000000            JNZ 0x00e88af0
00e88a5c  4c8b02                  MOV R8,qword ptr [RDX]
00e88a5f  41813873797374          CMP dword ptr [R8],0x74737973
00e88a66  0f8584000000            JNZ 0x00e88af0
00e88a6c  6641817804656d          CMP word ptr [R8 + 0x4],0x6d65
00e88a73  757b                    JNZ 0x00e88af0
00e88a75  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e88a79  4d85c0                  TEST R8,R8
00e88a7c  7469                    JZ 0x00e88ae7
00e88a7e  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e88a82  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e88a86  4181f9b8cd7807          CMP R9D,0x778cdb8
00e88a8d  7440                    JZ 0x00e88acf
00e88a8f  4181f976de990d          CMP R9D,0xd99de76
00e88a96  754f                    JNZ 0x00e88ae7
00e88a98  4c8d0d41150a00          LEA R9,[0xf29fe0]
00e88a9f  90                      NOP
00e88aa0  4d39c8                  CMP R8,R9
00e88aa3  7542                    JNZ 0x00e88ae7
00e88aa5  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e88aad  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e88ab5  4c8b02                  MOV R8,qword ptr [RDX]
00e88ab8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e88abc  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e88ac4  31c9                    XOR ECX,ECX
00e88ac6  31f6                    XOR ESI,ESI
00e88ac8  31ff                    XOR EDI,EDI
00e88aca  e99f030000              JMP 0x00e88e6e
00e88acf  488d0dea190b00          LEA RCX,[0xf3a4c0]
00e88ad6  4939c8                  CMP R8,RCX
00e88ad9  750c                    JNZ 0x00e88ae7
00e88adb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e88adf  488b12                  MOV RDX,qword ptr [RDX]
00e88ae2  e97d020000              JMP 0x00e88d64
00e88ae7  31f6                    XOR ESI,ESI
00e88ae9  31d2                    XOR EDX,EDX
00e88aeb  e974020000              JMP 0x00e88d64
00e88af0  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00e88af9  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e88b02  e8197258ff              CALL 0x0040fd20
00e88b07  488d0db2190b00          LEA RCX,[0xf3a4c0]
00e88b0e  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e88b16  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e88b1e  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00e88b26  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00e88b2e  e8ed7158ff              CALL 0x0040fd20
00e88b33  488d0d86190b00          LEA RCX,[0xf3a4c0]
00e88b3a  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e88b42  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e88b4a  488d0582f02a00          LEA RAX,[0x1137bd3]
00e88b51  bb55000000              MOV EBX,0x55
00e88b56  bf02000000              MOV EDI,0x2
00e88b5b  4889fe                  MOV RSI,RDI
00e88b5e  488d8c2400030000        LEA RCX,[RSP + 0x300]
00e88b66  e8557667ff              CALL 0x005001c0
00e88b6b  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e88b73  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00e88b7b  b901000000              MOV ECX,0x1
00e88b80  488d0599f51d00          LEA RAX,[0x1068120]
00e88b87  4889cb                  MOV RBX,RCX
00e88b8a  e871ca5cff              CALL 0x00455600
00e88b8f  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e88b97  833d420a410100          CMP dword ptr [0x022995e0],0x0
00e88b9e  6690                    NOP
00e88ba0  740b                    JZ 0x00e88bad
00e88ba2  488b08                  MOV RCX,qword ptr [RAX]
00e88ba5  e8f6b05eff              CALL 0x00473ca0
00e88baa  49890b                  MOV qword ptr [R11],RCX
00e88bad  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e88bb5  488d0d56992600          LEA RCX,[0x10f2512]
00e88bbc  488908                  MOV qword ptr [RAX],RCX
00e88bbf  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e88bc7  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00e88bcf  e84c7158ff              CALL 0x0040fd20
00e88bd4  488d0de5180b00          LEA RCX,[0xf3a4c0]
00e88bdb  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00e88be3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e88be7  833df209410100          CMP dword ptr [0x022995e0],0x0
00e88bee  7410                    JZ 0x00e88c00
00e88bf0  e8cbb05eff              CALL 0x00473cc0
00e88bf5  498903                  MOV qword ptr [R11],RAX
00e88bf8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e88bfc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e88c00  48894218                MOV qword ptr [RDX + 0x18],RAX
00e88c04  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00e88c0c  4c8d4301                LEA R8,[RBX + 0x1]
00e88c10  488bbc24400c0000        MOV RDI,qword ptr [RSP + 0xc40]
00e88c18  4983f801                CMP R8,0x1
00e88c1c  7707                    JA 0x00e88c25
00e88c1e  b901000000              MOV ECX,0x1
00e88c23  eb40                    JMP 0x00e88c65
00e88c25  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e88c2d  4889bc24c8020000        MOV qword ptr [RSP + 0x2c8],RDI
00e88c35  4889d0                  MOV RAX,RDX
00e88c38  b901000000              MOV ECX,0x1
00e88c3d  4889df                  MOV RDI,RBX
00e88c40  488d35d9f41d00          LEA RSI,[0x1068120]
00e88c47  4c89c3                  MOV RBX,R8
00e88c4a  e891ca5cff              CALL 0x004556e0
00e88c4f  488bbc24c8020000        MOV RDI,qword ptr [RSP + 0x2c8]
00e88c57  4989d8                  MOV R8,RBX
00e88c5a  4889c2                  MOV RDX,RAX
00e88c5d  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00e88c65  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e88c6d  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e88c75  48899424c0020000        MOV qword ptr [RSP + 0x2c0],RDX
00e88c7d  4d8d48ff                LEA R9,[R8 + -0x1]
00e88c81  4c8d51ff                LEA R10,[RCX + -0x1]
00e88c85  49f7da                  NEG R10
00e88c88  49c1fa3f                SAR R10,0x3f
00e88c8c  4183e270                AND R10D,0x70
00e88c90  4901d2                  ADD R10,RDX
00e88c93  488d0586f41d00          LEA RAX,[0x1068120]
00e88c9a  4889de                  MOV RSI,RBX
00e88c9d  4c89d3                  MOV RBX,R10
00e88ca0  4c89c9                  MOV RCX,R9
00e88ca3  e8b8ff58ff              CALL 0x00418c60
00e88ca8  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00e88cb0  48899424400c0000        MOV qword ptr [RSP + 0xc40],RDX
00e88cb8  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e88cc0  48899424480c0000        MOV qword ptr [RSP + 0xc48],RDX
00e88cc8  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e88cd0  48899424500c0000        MOV qword ptr [RSP + 0xc50],RDX
00e88cd8  eb48                    JMP 0x00e88d22
00e88cda  488b9424300c0000        MOV RDX,qword ptr [RSP + 0xc30]
00e88ce2  48899424880d0000        MOV qword ptr [RSP + 0xd88],RDX
00e88cea  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e88cf2  488db424380c0000        LEA RSI,[RSP + 0xc38]
00e88cfa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e88d00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88d05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e88d0a  e80bb95eff              CALL 0x0047461a
00e88d0f  488b6d00                MOV RBP,qword ptr [RBP]
00e88d13  31c0                    XOR EAX,EAX
00e88d15  31db                    XOR EBX,EBX
00e88d17  31c9                    XOR ECX,ECX
00e88d19  4881c4200c0000          ADD RSP,0xc20
00e88d20  5d                      POP RBP
00e88d21  c3                      RET
00e88d22  488b9424300c0000        MOV RDX,qword ptr [RSP + 0xc30]
00e88d2a  48899424880d0000        MOV qword ptr [RSP + 0xd88],RDX
00e88d32  488dbc24900d0000        LEA RDI,[RSP + 0xd90]
00e88d3a  488db424380c0000        LEA RSI,[RSP + 0xc38]
00e88d42  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88d47  488d6c24f0              LEA RBP,[RSP + -0x10]
00e88d4c  e8c9b85eff              CALL 0x0047461a
00e88d51  488b6d00                MOV RBP,qword ptr [RBP]
00e88d55  31c0                    XOR EAX,EAX
00e88d57  31db                    XOR EBX,EBX
00e88d59  31c9                    XOR ECX,ECX
00e88d5b  4881c4200c0000          ADD RSP,0xc20
00e88d62  5d                      POP RBP
00e88d63  c3                      RET
00e88d64  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00e88d6c  48899424a0020000        MOV qword ptr [RSP + 0x2a0],RDX
00e88d74  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00e88d7d  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e88d86  e8956f58ff              CALL 0x0040fd20
00e88d8b  488d0d2e170b00          LEA RCX,[0xf3a4c0]
00e88d92  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e88d9a  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e88da2  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00e88daa  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00e88db2  e8696f58ff              CALL 0x0040fd20
00e88db7  488d0d02170b00          LEA RCX,[0xf3a4c0]
00e88dbe  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e88dc6  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e88dce  488d05feed2a00          LEA RAX,[0x1137bd3]
00e88dd5  bb55000000              MOV EBX,0x55
00e88dda  bf02000000              MOV EDI,0x2
00e88ddf  4889fe                  MOV RSI,RDI
00e88de2  488d8c2400030000        LEA RCX,[RSP + 0x300]
00e88dea  e8d17367ff              CALL 0x005001c0
00e88def  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e88df7  488d3dfa4ac600          LEA RDI,[0x1aed8f8]
00e88dfe  be01000000              MOV ESI,0x1
00e88e03  4989c0                  MOV R8,RAX
00e88e06  4989d9                  MOV R9,RBX
00e88e09  31c0                    XOR EAX,EAX
00e88e0b  488b9c24a0020000        MOV RBX,qword ptr [RSP + 0x2a0]
00e88e13  e808075dff              CALL 0x00459520
00e88e18  e8036f58ff              CALL 0x0040fd20
00e88e1d  4883bc24480c000000      CMP qword ptr [RSP + 0xc48],0x0
00e88e26  7635                    JBE 0x00e88e5d
00e88e28  488b9424400c0000        MOV RDX,qword ptr [RSP + 0xc40]
00e88e30  4c8d0589160b00          LEA R8,[0xf3a4c0]
00e88e37  4c894210                MOV qword ptr [RDX + 0x10],R8
00e88e3b  833d9e07410100          CMP dword ptr [0x022995e0],0x0
00e88e42  7410                    JZ 0x00e88e54
00e88e44  e877ae5eff              CALL 0x00473cc0
00e88e49  498903                  MOV qword ptr [R11],RAX
00e88e4c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e88e50  4d894308                MOV qword ptr [R11 + 0x8],R8
00e88e54  48894218                MOV qword ptr [RDX + 0x18],RAX
00e88e58  e9c5feffff              JMP 0x00e88d22
00e88e5d  31c0                    XOR EAX,EAX
00e88e5f  4889c1                  MOV RCX,RAX
00e88e62  e8f9b15eff              CALL 0x00474060
00e88e67  4983c010                ADD R8,0x10
00e88e6b  48ffc1                  INC RCX
00e88e6e  4839d1                  CMP RCX,RDX
00e88e71  0f8d24010000            JGE 0x00e88f9b
00e88e77  4d8b08                  MOV R9,qword ptr [R8]
00e88e7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e88e80  4d85c9                  TEST R9,R9
00e88e83  0f8406010000            JZ 0x00e88f8f
00e88e89  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e88e91  4c898424e0020000        MOV qword ptr [RSP + 0x2e0],R8
00e88e99  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e88e9d  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e88ea1  4181fab8cd7807          CMP R10D,0x778cdb8
00e88ea8  756c                    JNZ 0x00e88f16
00e88eaa  4c8d150f160b00          LEA R10,[0xf3a4c0]
00e88eb1  4d39d1                  CMP R9,R10
00e88eb4  7554                    JNZ 0x00e88f0a
00e88eb6  498b13                  MOV RDX,qword ptr [R11]
00e88eb9  4d8b4308                MOV R8,qword ptr [R11 + 0x8]
00e88ebd  31c0                    XOR EAX,EAX
00e88ebf  4889fb                  MOV RBX,RDI
00e88ec2  4889f1                  MOV RCX,RSI
00e88ec5  4889d7                  MOV RDI,RDX
00e88ec8  4c89c6                  MOV RSI,R8
00e88ecb  e8b0055dff              CALL 0x00459480
00e88ed0  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e88ed8  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e88ee0  4c8b8424e0020000        MOV R8,qword ptr [RSP + 0x2e0]
00e88ee8  4c8d1511391000          LEA R10,[0xf8c800]
00e88eef  4889de                  MOV RSI,RBX
00e88ef2  4889c7                  MOV RDI,RAX
00e88ef5  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e88efd  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e88f05  e95dffffff              JMP 0x00e88e67
00e88f0a  4c8d15ef381000          LEA R10,[0xf8c800]
00e88f11  e951ffffff              JMP 0x00e88e67
00e88f16  4181faa495a138          CMP R10D,0x38a195a4
00e88f1d  7564                    JNZ 0x00e88f83
00e88f1f  4c8d15da381000          LEA R10,[0xf8c800]
00e88f26  4d39d1                  CMP R9,R10
00e88f29  0f8538ffffff            JNZ 0x00e88e67
00e88f2f  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00e88f37  4889bc24a0020000        MOV qword ptr [RSP + 0x2a0],RDI
00e88f3f  488dbc2480030000        LEA RDI,[RSP + 0x380]
00e88f47  488d7fe0                LEA RDI,[RDI + -0x20]
00e88f4b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e88f50  488d6c24f0              LEA RBP,[RSP + -0x10]
00e88f55  e831b45eff              CALL 0x0047438b
00e88f5a  488b6d00                MOV RBP,qword ptr [RBP]
00e88f5e  4c89d0                  MOV RAX,R10
00e88f61  4c89db                  MOV RBX,R11
00e88f64  488d8c2480030000        LEA RCX,[RSP + 0x380]
00e88f6c  e84fb258ff              CALL 0x004141c0
00e88f71  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e88f79  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e88f81  eb52                    JMP 0x00e88fd5
00e88f83  4c8d1576381000          LEA R10,[0xf8c800]
00e88f8a  e9d8feffff              JMP 0x00e88e67
00e88f8f  4c8d156a381000          LEA R10,[0xf8c800]
00e88f96  e9ccfeffff              JMP 0x00e88e67
00e88f9b  4889fa                  MOV RDX,RDI
00e88f9e  6690                    NOP
00e88fa0  e9bffdffff              JMP 0x00e88d64
00e88fa5  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e88fad  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00e88fb5  488d842480030000        LEA RAX,[RSP + 0x380]
00e88fbd  0f1f00                  NOP dword ptr [RAX]
00e88fc0  e89bb458ff              CALL 0x00414460
00e88fc5  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e88fcd  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e88fd5  4883bc248003000000      CMP qword ptr [RSP + 0x380],0x0
00e88fde  6690                    NOP
00e88fe0  7465                    JZ 0x00e89047
00e88fe2  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e88fea  4c8b02                  MOV R8,qword ptr [RDX]
00e88fed  4d85c0                  TEST R8,R8
00e88ff0  744a                    JZ 0x00e8903c
00e88ff2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e88ffa  752e                    JNZ 0x00e8902a
00e88ffc  4c8d0dbd140b00          LEA R9,[0xf3a4c0]
00e89003  4d39c8                  CMP R8,R9
00e89006  7529                    JNZ 0x00e89031
00e89008  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8900c  488b3a                  MOV RDI,qword ptr [RDX]
00e8900f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e89013  4889cb                  MOV RBX,RCX
00e89016  4889c1                  MOV RCX,RAX
00e89019  31c0                    XOR EAX,EAX
00e8901b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e89020  e85b045dff              CALL 0x00459480
00e89025  e97bffffff              JMP 0x00e88fa5
00e8902a  4c8d0d8f140b00          LEA R9,[0xf3a4c0]
00e89031  4889c3                  MOV RBX,RAX
00e89034  4889c8                  MOV RAX,RCX
00e89037  e969ffffff              JMP 0x00e88fa5
00e8903c  4889c3                  MOV RBX,RAX
00e8903f  4889c8                  MOV RAX,RCX
00e89042  e95effffff              JMP 0x00e88fa5
00e89047  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e8904f  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e89057  4c8b8424e0020000        MOV R8,qword ptr [RSP + 0x2e0]
00e8905f  4c8d159a371000          LEA R10,[0xf8c800]
00e89066  4889c6                  MOV RSI,RAX
00e89069  4889cf                  MOV RDI,RCX
00e8906c  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e89074  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e8907c  0f1f4000                NOP dword ptr [RAX]
00e89080  e9e2fdffff              JMP 0x00e88e67
00e89085  4889c8                  MOV RAX,RCX
00e89088  b907000000              MOV ECX,0x7
00e8908d  e8ceaf5eff              CALL 0x00474060
00e89092  4c89c8                  MOV RAX,R9
00e89095  4889d1                  MOV RCX,RDX
00e89098  e8c3af5eff              CALL 0x00474060
00e8909e  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e890a6  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e890ae  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e890b6  e8258d5eff              CALL 0x00471de0
00e890bb  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e890c3  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e890cb  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e890d3  e928eeffff              JMP 0x00e87f00
