// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImages
// function_id: FUNC-0xe66200
// entry: 0xe66200  body_end(excl): 0xe67058
// instructions: 651

00e66200  4c8da42420fcffff        LEA R12,[RSP + -0x3e0]
00e66208  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6620c  0f861a0e0000            JBE 0x00e6702c
00e66212  55                      PUSH RBP
00e66213  4889e5                  MOV RBP,RSP
00e66216  4881ec58040000          SUB RSP,0x458
00e6621d  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e66225  48899c2470040000        MOV qword ptr [RSP + 0x470],RBX
00e6622d  48898c2478040000        MOV qword ptr [RSP + 0x478],RCX
00e66235  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6623c  4889c8                  MOV RAX,RCX
00e6623f  90                      NOP
00e66240  ffd2                    CALL RDX
00e66242  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e66247  7508                    JNZ 0x00e66251
00e66249  31c9                    XOR ECX,ECX
00e6624b  31db                    XOR EBX,EBX
00e6624d  31c0                    XOR EAX,EAX
00e6624f  eb42                    JMP 0x00e66293
00e66251  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e66259  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e66260  488b842478040000        MOV RAX,qword ptr [RSP + 0x478]
00e66268  ffd2                    CALL RDX
00e6626a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6626e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e66272  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e6627a  488d051ff81300          LEA RAX,[0xfa5aa0]
00e66281  e8fa9b5aff              CALL 0x0040fe80
00e66286  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e6628e  e88db861ff              CALL 0x00481b20
00e66293  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e6629b  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e662a3  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e662ab  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00e662b3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e662ba  488b842478040000        MOV RAX,qword ptr [RSP + 0x478]
00e662c2  ffd6                    CALL RSI
00e662c4  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e662cc  488d050d451a00          LEA RAX,[0x100a7e0]
00e662d3  e8a8c05aff              CALL 0x00412380
00e662d8  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e662e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e662e4  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e662ec  48895010                MOV qword ptr [RAX + 0x10],RDX
00e662f0  833de932430100          CMP dword ptr [0x022995e0],0x0
00e662f7  750a                    JNZ 0x00e66303
00e662f9  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00e66301  eb10                    JMP 0x00e66313
00e66303  e898d960ff              CALL 0x00473ca0
00e66308  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00e66310  498933                  MOV qword ptr [R11],RSI
00e66313  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e6631b  488930                  MOV qword ptr [RAX],RSI
00e6631e  488d1d7b07c900          LEA RBX,[0x1af6aa0]
00e66325  4889c1                  MOV RCX,RAX
00e66328  488d0571fc1300          LEA RAX,[0xfa5fa0]
00e6632f  e84c9c5aff              CALL 0x0040ff80
00e66334  4885c0                  TEST RAX,RAX
00e66337  7445                    JZ 0x00e6637e
00e66339  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e66342  488d0d5707c900          LEA RCX,[0x1af6aa0]
00e66349  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00e66351  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e66359  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00e66361  488d05783b1a00          LEA RAX,[0x1009ee0]
00e66368  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e66370  e84b975aff              CALL 0x0040fac0
00e66375  488d0d1c50c900          LEA RCX,[0x1afb398]
00e6637c  eb43                    JMP 0x00e663c1
00e6637e  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00e66387  488d0d1207c900          LEA RCX,[0x1af6aa0]
00e6638e  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e66396  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e6639e  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00e663a6  488d05d3661900          LEA RAX,[0xffca80]
00e663ad  488d9c24b8010000        LEA RBX,[RSP + 0x1b8]
00e663b5  e806975aff              CALL 0x0040fac0
00e663ba  488d0dff4fc900          LEA RCX,[0x1afb3c0]
00e663c1  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e663c9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e663cd  833d0c32430100          CMP dword ptr [0x022995e0],0x0
00e663d4  7410                    JZ 0x00e663e6
00e663d6  e8e5d860ff              CALL 0x00473cc0
00e663db  498903                  MOV qword ptr [R11],RAX
00e663de  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e663e2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e663e6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e663ea  488d05cf3e2400          LEA RAX,[0x10aa2c0]
00e663f1  e88abf5aff              CALL 0x00412380
00e663f6  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e663fe  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e66406  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6640d  488d1d4cfb0a00          LEA RBX,[0xf15f60]
00e66414  4889c6                  MOV RSI,RAX
00e66417  488b842478040000        MOV RAX,qword ptr [RSP + 0x478]
00e6641f  4889f1                  MOV RCX,RSI
00e66422  ffd2                    CALL RDX
00e66424  4885c0                  TEST RAX,RAX
00e66427  0f841e010000            JZ 0x00e6654b
00e6642d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e66431  4889d8                  MOV RAX,RBX
00e66434  ffd1                    CALL RCX
00e66436  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e6643e  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e66446  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e6644e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e66455  488b842478040000        MOV RAX,qword ptr [RSP + 0x478]
00e6645d  ffd2                    CALL RDX
00e6645f  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e66467  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e6646f  488d05aa5e0e00          LEA RAX,[0xf4c320]
00e66476  e805bf5aff              CALL 0x00412380
00e6647b  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e66483  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e6648b  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00e66493  e888985aff              CALL 0x0040fd20
00e66498  488d0d21400d00          LEA RCX,[0xf3a4c0]
00e6649f  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e664a7  48890a                  MOV qword ptr [RDX],RCX
00e664aa  833d2f31430100          CMP dword ptr [0x022995e0],0x0
00e664b1  7410                    JZ 0x00e664c3
00e664b3  e808d860ff              CALL 0x00473cc0
00e664b8  498903                  MOV qword ptr [R11],RAX
00e664bb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e664bf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e664c3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e664c7  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e664cf  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00e664d7  e844985aff              CALL 0x0040fd20
00e664dc  488d0ddd3f0d00          LEA RCX,[0xf3a4c0]
00e664e3  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e664eb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e664ef  833dea30430100          CMP dword ptr [0x022995e0],0x0
00e664f6  7410                    JZ 0x00e66508
00e664f8  e8c3d760ff              CALL 0x00473cc0
00e664fd  498903                  MOV qword ptr [R11],RAX
00e66500  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e66504  4d894308                MOV qword ptr [R11 + 0x8],R8
00e66508  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6650c  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e66514  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e6651c  4889d1                  MOV RCX,RDX
00e6651f  bf02000000              MOV EDI,0x2
00e66524  4889fe                  MOV RSI,RDI
00e66527  e87459ebff              CALL 0x00d1bea0
00e6652c  b890010000              MOV EAX,0x190
00e66531  bbe9030000              MOV EBX,0x3e9
00e66536  488d0d9f342b00          LEA RCX,[0x11199dc]
00e6653d  bf24000000              MOV EDI,0x24
00e66542  4881c458040000          ADD RSP,0x458
00e66549  5d                      POP RBP
00e6654a  c3                      RET
00e6654b  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e66553  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6655a  488b842478040000        MOV RAX,qword ptr [RSP + 0x478]
00e66562  ffd2                    CALL RDX
00e66564  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e6656c  488d056d421a00          LEA RAX,[0x100a7e0]
00e66573  e808be5aff              CALL 0x00412380
00e66578  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e66580  48894808                MOV qword ptr [RAX + 0x8],RCX
00e66584  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e6658c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e66590  833d4930430100          CMP dword ptr [0x022995e0],0x0
00e66597  750a                    JNZ 0x00e665a3
00e66599  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e665a1  eb10                    JMP 0x00e665b3
00e665a3  e8f8d660ff              CALL 0x00473ca0
00e665a8  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e665b0  498913                  MOV qword ptr [R11],RDX
00e665b3  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e665bb  488910                  MOV qword ptr [RAX],RDX
00e665be  488d1ddb04c900          LEA RBX,[0x1af6aa0]
00e665c5  4889c1                  MOV RCX,RAX
00e665c8  488d05d1f91300          LEA RAX,[0xfa5fa0]
00e665cf  e8ac995aff              CALL 0x0040ff80
00e665d4  4885c0                  TEST RAX,RAX
00e665d7  743c                    JZ 0x00e66615
00e665d9  488d0dc004c900          LEA RCX,[0x1af6aa0]
00e665e0  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00e665e8  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e665f0  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e665f8  488d05e1381a00          LEA RAX,[0x1009ee0]
00e665ff  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e66607  e8b4945aff              CALL 0x0040fac0
00e6660c  488d0d854dc900          LEA RCX,[0x1afb398]
00e66613  eb3a                    JMP 0x00e6664f
00e66615  488d0d8404c900          LEA RCX,[0x1af6aa0]
00e6661c  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e66624  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e6662c  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e66634  488d0545641900          LEA RAX,[0xffca80]
00e6663b  488d9c24b8010000        LEA RBX,[RSP + 0x1b8]
00e66643  e878945aff              CALL 0x0040fac0
00e66648  488d0d714dc900          LEA RCX,[0x1afb3c0]
00e6664f  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e66657  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6665b  833d7e2f430100          CMP dword ptr [0x022995e0],0x0
00e66662  7410                    JZ 0x00e66674
00e66664  e857d660ff              CALL 0x00473cc0
00e66669  498903                  MOV qword ptr [R11],RAX
00e6666c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e66670  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e66674  48894248                MOV qword ptr [RDX + 0x48],RAX
00e66678  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e66680  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e66688  e89344ebff              CALL 0x00d1ab20
00e6668d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e66695  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e6669d  440f11bc2440030000      MOVUPS xmmword ptr [RSP + 0x340],XMM15
00e666a6  488dbc2448030000        LEA RDI,[RSP + 0x348]
00e666ae  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e666b7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e666c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e666c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e666ca  e8b3dc60ff              CALL 0x00474382
00e666cf  488b6d00                MOV RBP,qword ptr [RBP]
00e666d3  488b8c2468040000        MOV RCX,qword ptr [RSP + 0x468]
00e666db  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e666df  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e666e3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e666e7  4889c7                  MOV RDI,RAX
00e666ea  4889f0                  MOV RAX,RSI
00e666ed  4889de                  MOV RSI,RBX
00e666f0  488b9c2470040000        MOV RBX,qword ptr [RSP + 0x470]
00e666f8  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e66700  ffd2                    CALL RDX
00e66702  488b1424                MOV RDX,qword ptr [RSP]
00e66706  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e6670e  488dbc2448030000        LEA RDI,[RSP + 0x348]
00e66716  488d742408              LEA RSI,[RSP + 0x8]
00e6671b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e66720  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e66725  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6672a  e8a1df60ff              CALL 0x004746d0
00e6672f  488b6d00                MOV RBP,qword ptr [RBP]
00e66733  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e6673b  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e66743  488dbc24c0020000        LEA RDI,[RSP + 0x2c0]
00e6674b  488db42448030000        LEA RSI,[RSP + 0x348]
00e66753  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6675c  0f1f4000                NOP dword ptr [RAX]
00e66760  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e66765  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6676a  e861df60ff              CALL 0x004746d0
00e6676f  488b6d00                MOV RBP,qword ptr [RBP]
00e66773  4885c0                  TEST RAX,RAX
00e66776  0f85a0000000            JNZ 0x00e6681c
00e6677c  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e66784  4883be8000000000        CMP qword ptr [RSI + 0x80],0x0
00e6678c  751f                    JNZ 0x00e667ad
00e6678e  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e66796  4c8b8424f0020000        MOV R8,qword ptr [RSP + 0x2f0]
00e6679e  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00e667a6  31c0                    XOR EAX,EAX
00e667a8  e95c070000              JMP 0x00e66f09
00e667ad  488d056c5b0e00          LEA RAX,[0xf4c320]
00e667b4  e8c7bb5aff              CALL 0x00412380
00e667b9  488d0d003d0d00          LEA RCX,[0xf3a4c0]
00e667c0  488908                  MOV qword ptr [RAX],RCX
00e667c3  488d1546b2c800          LEA RDX,[0x1af1a10]
00e667ca  48895008                MOV qword ptr [RAX + 0x8],RDX
00e667ce  48894810                MOV qword ptr [RAX + 0x10],RCX
00e667d2  488d0d27b3c800          LEA RCX,[0x1af1b00]
00e667d9  48894818                MOV qword ptr [RAX + 0x18],RCX
00e667dd  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e667e5  4889c1                  MOV RCX,RAX
00e667e8  bf02000000              MOV EDI,0x2
00e667ed  4889fe                  MOV RSI,RDI
00e667f0  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e667f8  e8a356ebff              CALL 0x00d1bea0
00e667fd  b890010000              MOV EAX,0x190
00e66802  bbe9030000              MOV EBX,0x3e9
00e66807  488d0dd5492a00          LEA RCX,[0x110b1e3]
00e6680e  bf1a000000              MOV EDI,0x1a
00e66813  4881c458040000          ADD RSP,0x458
00e6681a  5d                      POP RBP
00e6681b  c3                      RET
00e6681c  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e66824  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e6682c  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e66834  488b0575bb3f01          MOV RAX,qword ptr [0x022623b0]
00e6683b  f20f1005e5afc900        MOVSD XMM0,qword ptr [0x01b01828]
00e66843  488b1de6afc900          MOV RBX,qword ptr [0x01b01830]
00e6684a  488b0de7afc900          MOV RCX,qword ptr [0x01b01838]
00e66851  488b3de8afc900          MOV RDI,qword ptr [0x01b01840]
00e66858  488b35e9afc900          MOV RSI,qword ptr [0x01b01848]
00e6685f  4c8b05eaafc900          MOV R8,qword ptr [0x01b01850]
00e66866  4c8b0debafc900          MOV R9,qword ptr [0x01b01858]
00e6686d  4c8b15ecafc900          MOV R10,qword ptr [0x01b01860]
00e66874  e8c730e9ff              CALL 0x00cf9940
00e66879  488d05a0bd1d00          LEA RAX,[0x1042620]
00e66880  488d9c24b8020000        LEA RBX,[RSP + 0x2b8]
00e66888  e833925aff              CALL 0x0040fac0
00e6688d  4889c3                  MOV RBX,RAX
00e66890  488d0589bd1d00          LEA RAX,[0x1042620]
00e66897  e8c4b36bff              CALL 0x00521c60
00e6689c  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e668a4  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e668ac  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e668b4  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e668bc  0f1f4000                NOP dword ptr [RAX]
00e668c0  e89b50ebff              CALL 0x00d1b960
00e668c5  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e668cd  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00e668d5  488d7fe0                LEA RDI,[RDI + -0x20]
00e668d9  0f1f8000000000          NOP dword ptr [RAX]
00e668e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e668e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e668ea  e89cda60ff              CALL 0x0047438b
00e668ef  488b6d00                MOV RBP,qword ptr [RBP]
00e668f3  488d15c63b0d00          LEA RDX,[0xf3a4c0]
00e668fa  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e66902  4c8d1d57b0c800          LEA R11,[0x1af1960]
00e66909  4c899c2400020000        MOV qword ptr [RSP + 0x200],R11
00e66911  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00e66919  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e66921  31c0                    XOR EAX,EAX
00e66923  e8d82e5fff              CALL 0x00459800
00e66928  e8f3935aff              CALL 0x0040fd20
00e6692d  488d158c3b0d00          LEA RDX,[0xf3a4c0]
00e66934  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e6693c  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e66944  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e6694c  4c8d1d2db0c800          LEA R11,[0x1af1980]
00e66953  4c899c2420020000        MOV qword ptr [RSP + 0x220],R11
00e6695b  4c8b9c2400010000        MOV R11,qword ptr [RSP + 0x100]
00e66963  4d85db                  TEST R11,R11
00e66966  7406                    JZ 0x00e6696e
00e66968  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6696c  eb03                    JMP 0x00e66971
00e6696e  4c89d8                  MOV RAX,R11
00e66971  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e66979  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e66981  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e66989  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e66991  488d0df8afc800          LEA RCX,[0x1af1990]
00e66998  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e669a0  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e669a8  e8f3925aff              CALL 0x0040fca0
00e669ad  488d0d8c3c0d00          LEA RCX,[0xf3a640]
00e669b4  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e669bc  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e669c4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e669c9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e669d2  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e669da  bb02000000              MOV EBX,0x2
00e669df  31ff                    XOR EDI,EDI
00e669e1  488db424f8010000        LEA RSI,[RSP + 0x1f8]
00e669e9  41b806000000            MOV R8D,0x6
00e669ef  4d89c1                  MOV R9,R8
00e669f2  31c9                    XOR ECX,ECX
00e669f4  e8c7eec6ff              CALL 0x00ad58c0
00e669f9  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e66a01  488b06                  MOV RAX,qword ptr [RSI]
00e66a04  48890424                MOV qword ptr [RSP],RAX
00e66a08  488d4608                LEA RAX,[RSI + 0x8]
00e66a0c  488d7c2408              LEA RDI,[RSP + 0x8]
00e66a11  4889c6                  MOV RSI,RAX
00e66a14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e66a1d  0f1f00                  NOP dword ptr [RAX]
00e66a20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e66a25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e66a2a  e869dc60ff              CALL 0x00474698
00e66a2f  488b6d00                MOV RBP,qword ptr [RBP]
00e66a33  e828060000              CALL 0x00e67060
00e66a38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e66a40  84c0                    TEST AL,AL
00e66a42  0f8546040000            JNZ 0x00e66e8e
00e66a48  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e66a50  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00e66a54  4885d2                  TEST RDX,RDX
00e66a57  7405                    JZ 0x00e66a5e
00e66a59  488b12                  MOV RDX,qword ptr [RDX]
00e66a5c  eb05                    JMP 0x00e66a63
00e66a5e  ba01000000              MOV EDX,0x1
00e66a63  488b7158                MOV RSI,qword ptr [RCX + 0x58]
00e66a67  4885f6                  TEST RSI,RSI
00e66a6a  7405                    JZ 0x00e66a71
00e66a6c  488b36                  MOV RSI,qword ptr [RSI]
00e66a6f  eb05                    JMP 0x00e66a76
00e66a71  be00020000              MOV ESI,0x200
00e66a76  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00e66a7e  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e66a86  488b7950                MOV RDI,qword ptr [RCX + 0x50]
00e66a8a  4885ff                  TEST RDI,RDI
00e66a8d  7405                    JZ 0x00e66a94
00e66a8f  488b3f                  MOV RDI,qword ptr [RDI]
00e66a92  eb05                    JMP 0x00e66a99
00e66a94  bf00020000              MOV EDI,0x200
00e66a99  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e66aa1  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e66aa9  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e66ab1  e88a73ebff              CALL 0x00d1de40
00e66ab6  488dbc24c8030000        LEA RDI,[RSP + 0x3c8]
00e66abe  488d7fd0                LEA RDI,[RDI + -0x30]
00e66ac2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e66ac7  488d6c24f0              LEA RBP,[RSP + -0x10]
00e66acc  e8a8d860ff              CALL 0x00474379
00e66ad1  488b6d00                MOV RBP,qword ptr [RBP]
00e66ad5  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e66add  48898c24c8030000        MOV qword ptr [RSP + 0x3c8],RCX
00e66ae5  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e66aed  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e66af5  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e66afd  488b11                  MOV RDX,qword ptr [RCX]
00e66b00  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e66b04  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e66b0c  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e66b14  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e66b1c  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e66b24  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e66b2c  48898c2408040000        MOV qword ptr [RSP + 0x408],RCX
00e66b34  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e66b3c  48898c2400040000        MOV qword ptr [RSP + 0x400],RCX
00e66b44  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00e66b4c  48899c2438040000        MOV qword ptr [RSP + 0x438],RBX
00e66b54  488b8c2468040000        MOV RCX,qword ptr [RSP + 0x468]
00e66b5c  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e66b60  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e66b64  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e66b68  4889e7                  MOV RDI,RSP
00e66b6b  488db424c8030000        LEA RSI,[RSP + 0x3c8]
00e66b73  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e66b7c  0f1f4000                NOP dword ptr [RAX]
00e66b80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e66b85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e66b8a  e833db60ff              CALL 0x004746c2
00e66b8f  488b6d00                MOV RBP,qword ptr [RBP]
00e66b93  488b9c2470040000        MOV RBX,qword ptr [RSP + 0x470]
00e66b9b  4889ca                  MOV RDX,RCX
00e66b9e  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e66ba6  ffd2                    CALL RDX
00e66ba8  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e66bb0  48899c24e0010000        MOV qword ptr [RSP + 0x1e0],RBX
00e66bb8  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e66bc0  4889bc24f0010000        MOV qword ptr [RSP + 0x1f0],RDI
00e66bc8  4885f6                  TEST RSI,RSI
00e66bcb  0f85c4000000            JNZ 0x00e66c95
00e66bd1  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e66bd9  0f1f8000000000          NOP dword ptr [RAX]
00e66be0  4881fa98750000          CMP RDX,0x7598
00e66be7  747a                    JZ 0x00e66c63
00e66be9  4881fa97750000          CMP RDX,0x7597
00e66bf0  743f                    JZ 0x00e66c31
00e66bf2  4889f8                  MOV RAX,RDI
00e66bf5  e8a6905aff              CALL 0x0040fca0
00e66bfa  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e66c02  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e66c09  488d1d9cf02900          LEA RBX,[0x1105cac]
00e66c10  488d3d293a0d00          LEA RDI,[0xf3a640]
00e66c17  4889c6                  MOV RSI,RAX
00e66c1a  488b842478040000        MOV RAX,qword ptr [RSP + 0x478]
00e66c22  4889ca                  MOV RDX,RCX
00e66c25  b916000000              MOV ECX,0x16
00e66c2a  ffd2                    CALL RDX
00e66c2c  e948020000              JMP 0x00e66e79
00e66c31  488b1d60b73f01          MOV RBX,qword ptr [0x02262398]
00e66c38  488d0581861200          LEA RAX,[0xf8f2c0]
00e66c3f  b9ee030000              MOV ECX,0x3ee
00e66c44  e8f7f85aff              CALL 0x00416540
00e66c49  488b08                  MOV RCX,qword ptr [RAX]
00e66c4c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e66c50  b891010000              MOV EAX,0x191
00e66c55  bbee030000              MOV EBX,0x3ee
00e66c5a  4881c458040000          ADD RSP,0x458
00e66c61  5d                      POP RBP
00e66c62  c3                      RET
00e66c63  488b1d2eb73f01          MOV RBX,qword ptr [0x02262398]
00e66c6a  488d054f861200          LEA RAX,[0xf8f2c0]
00e66c71  b9ec030000              MOV ECX,0x3ec
00e66c76  e8c5f85aff              CALL 0x00416540
00e66c7b  488b08                  MOV RCX,qword ptr [RAX]
00e66c7e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e66c82  b891010000              MOV EAX,0x191
00e66c87  bbec030000              MOV EBX,0x3ec
00e66c8c  4881c458040000          ADD RSP,0x458
00e66c93  5d                      POP RBP
00e66c94  c3                      RET
00e66c95  4c89842468010000        MOV qword ptr [RSP + 0x168],R8
00e66c9d  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00e66ca5  4c898c24f8000000        MOV qword ptr [RSP + 0xf8],R9
00e66cad  488b05fcb63f01          MOV RAX,qword ptr [0x022623b0]
00e66cb4  f20f10052cacc900        MOVSD XMM0,qword ptr [0x01b018e8]
00e66cbc  488b1d2dacc900          MOV RBX,qword ptr [0x01b018f0]
00e66cc3  488b0d2eacc900          MOV RCX,qword ptr [0x01b018f8]
00e66cca  488b3d2facc900          MOV RDI,qword ptr [0x01b01900]
00e66cd1  488b3530acc900          MOV RSI,qword ptr [0x01b01908]
00e66cd8  4c8b0531acc900          MOV R8,qword ptr [0x01b01910]
00e66cdf  4c8b0d32acc900          MOV R9,qword ptr [0x01b01918]
00e66ce6  4c8b1533acc900          MOV R10,qword ptr [0x01b01920]
00e66ced  e84e2ce9ff              CALL 0x00cf9940
00e66cf2  488d05678a1a00          LEA RAX,[0x100f760]
00e66cf9  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00e66d01  e8ba8d5aff              CALL 0x0040fac0
00e66d06  4889c3                  MOV RBX,RAX
00e66d09  488d05508a1a00          LEA RAX,[0x100f760]
00e66d10  e84baf6bff              CALL 0x00521c60
00e66d15  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e66d1d  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e66d25  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e66d2d  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e66d35  e8264cebff              CALL 0x00d1b960
00e66d3a  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e66d42  488dbc2458020000        LEA RDI,[RSP + 0x258]
00e66d4a  488d7fe0                LEA RDI,[RDI + -0x20]
00e66d4e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e66d57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e66d60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e66d65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e66d6a  e81cd660ff              CALL 0x0047438b
00e66d6f  488b6d00                MOV RBP,qword ptr [RBP]
00e66d73  488d1546370d00          LEA RDX,[0xf3a4c0]
00e66d7a  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00e66d82  4c8d1d87adc800          LEA R11,[0x1af1b10]
00e66d89  4c899c2460020000        MOV qword ptr [RSP + 0x260],R11
00e66d91  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00e66d99  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e66da1  31c0                    XOR EAX,EAX
00e66da3  e8582a5fff              CALL 0x00459800
00e66da8  e8738f5aff              CALL 0x0040fd20
00e66dad  488d150c370d00          LEA RDX,[0xf3a4c0]
00e66db4  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e66dbc  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e66dc4  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e66dcc  4c8d1dadabc800          LEA R11,[0x1af1980]
00e66dd3  4c899c2480020000        MOV qword ptr [RSP + 0x280],R11
00e66ddb  4c8b9c2400010000        MOV R11,qword ptr [RSP + 0x100]
00e66de3  4d85db                  TEST R11,R11
00e66de6  7406                    JZ 0x00e66dee
00e66de8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e66dec  eb03                    JMP 0x00e66df1
00e66dee  4c89de                  MOV RSI,R11
00e66df1  4889b42488020000        MOV qword ptr [RSP + 0x288],RSI
00e66df9  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e66e01  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e66e09  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e66e11  488d0d78abc800          LEA RCX,[0x1af1990]
00e66e18  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e66e20  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e66e28  e8738e5aff              CALL 0x0040fca0
00e66e2d  488d0d0c380d00          LEA RCX,[0xf3a640]
00e66e34  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e66e3c  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e66e44  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e66e49  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e66e52  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e66e5a  bb02000000              MOV EBX,0x2
00e66e5f  31c9                    XOR ECX,ECX
00e66e61  31ff                    XOR EDI,EDI
00e66e63  488db42458020000        LEA RSI,[RSP + 0x258]
00e66e6b  41b806000000            MOV R8D,0x6
00e66e71  4d89c1                  MOV R9,R8
00e66e74  e847eac6ff              CALL 0x00ad58c0
00e66e79  b8c8000000              MOV EAX,0xc8
00e66e7e  31db                    XOR EBX,EBX
00e66e80  31c9                    XOR ECX,ECX
00e66e82  4889df                  MOV RDI,RBX
00e66e85  4881c458040000          ADD RSP,0x458
00e66e8c  5d                      POP RBP
00e66e8d  c3                      RET
00e66e8e  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e66e96  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e66e9e  488d059b590e00          LEA RAX,[0xf4c840]
00e66ea5  e8d6b45aff              CALL 0x00412380
00e66eaa  488d0d0f360d00          LEA RCX,[0xf3a4c0]
00e66eb1  488908                  MOV qword ptr [RAX],RCX
00e66eb4  488d0df5abc800          LEA RCX,[0x1af1ab0]
00e66ebb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e66ebf  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e66ec7  4889c1                  MOV RCX,RAX
00e66eca  bf01000000              MOV EDI,0x1
00e66ecf  4889fe                  MOV RSI,RDI
00e66ed2  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e66eda  e8c14febff              CALL 0x00d1bea0
00e66edf  b890010000              MOV EAX,0x190
00e66ee4  bbe9030000              MOV EBX,0x3e9
00e66ee9  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e66ef1  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00e66ef9  4881c458040000          ADD RSP,0x458
00e66f00  5d                      POP RBP
00e66f01  c3                      RET
00e66f02  4883c220                ADD RDX,0x20
00e66f06  48ffc0                  INC RAX
00e66f09  4c39c0                  CMP RAX,R8
00e66f0c  7d66                    JGE 0x00e66f74
00e66f0e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e66f12  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e66f16  75ea                    JNZ 0x00e66f02
00e66f18  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e66f20  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00e66f28  488b1a                  MOV RBX,qword ptr [RDX]
00e66f2b  488b06                  MOV RAX,qword ptr [RSI]
00e66f2e  e84d085aff              CALL 0x00407780
00e66f33  84c0                    TEST AL,AL
00e66f35  7522                    JNZ 0x00e66f59
00e66f37  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e66f3f  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e66f47  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e66f4f  4c8b842428010000        MOV R8,qword ptr [RSP + 0x128]
00e66f57  eba9                    JMP 0x00e66f02
00e66f59  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e66f61  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e66f69  4839d1                  CMP RCX,RDX
00e66f6c  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e66f74  0f8c7ffaffff            JL 0x00e669f9
00e66f7a  488d059f530e00          LEA RAX,[0xf4c320]
00e66f81  e8fab35aff              CALL 0x00412380
00e66f86  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e66f8e  488d0d2b350d00          LEA RCX,[0xf3a4c0]
00e66f95  488908                  MOV qword ptr [RAX],RCX
00e66f98  488d1591aac800          LEA RDX,[0x1af1a30]
00e66f9f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e66fa3  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e66fab  488b1a                  MOV RBX,qword ptr [RDX]
00e66fae  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e66fb2  4889d8                  MOV RAX,RBX
00e66fb5  4889d3                  MOV RBX,RDX
00e66fb8  e8638d5aff              CALL 0x0040fd20
00e66fbd  488d0dfc340d00          LEA RCX,[0xf3a4c0]
00e66fc4  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e66fcc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e66fd0  833d0926430100          CMP dword ptr [0x022995e0],0x0
00e66fd7  7410                    JZ 0x00e66fe9
00e66fd9  e8e2cc60ff              CALL 0x00473cc0
00e66fde  498903                  MOV qword ptr [R11],RAX
00e66fe1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e66fe5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e66fe9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e66fed  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e66ff5  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e66ffd  4889d1                  MOV RCX,RDX
00e67000  bf02000000              MOV EDI,0x2
00e67005  4889fe                  MOV RSI,RDI
00e67008  e8934eebff              CALL 0x00d1bea0
00e6700d  b890010000              MOV EAX,0x190
00e67012  bbe9030000              MOV EBX,0x3e9
00e67017  488d0da7c92a00          LEA RCX,[0x11139c5]
00e6701e  bf20000000              MOV EDI,0x20
00e67023  4881c458040000          ADD RSP,0x458
00e6702a  5d                      POP RBP
00e6702b  c3                      RET
00e6702c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e67031  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e67036  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6703b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e67040  e89bad60ff              CALL 0x00471de0
00e67045  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6704a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6704f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e67054  e9a7f1ffff              JMP 0x00e66200
