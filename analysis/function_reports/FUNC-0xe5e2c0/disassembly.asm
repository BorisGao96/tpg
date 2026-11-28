// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doModelRedirectForEvaluate
// function_id: FUNC-0xe5e2c0
// entry: 0xe5e2c0  body_end(excl): 0xe5e944
// instructions: 313

00e5e2c0  4c8da424e8f9ffff        LEA R12,[RSP + -0x618]
00e5e2c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5e2cc  0f8648060000            JBE 0x00e5e91a
00e5e2d2  55                      PUSH RBP
00e5e2d3  4889e5                  MOV RBP,RSP
00e5e2d6  4881ec90060000          SUB RSP,0x690
00e5e2dd  48899c24a8060000        MOV qword ptr [RSP + 0x6a8],RBX
00e5e2e5  48898c24b0060000        MOV qword ptr [RSP + 0x6b0],RCX
00e5e2ed  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00e5e2f5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e5e2fc  4889c8                  MOV RAX,RCX
00e5e2ff  90                      NOP
00e5e300  ffd2                    CALL RDX
00e5e302  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5e307  7508                    JNZ 0x00e5e311
00e5e309  31c9                    XOR ECX,ECX
00e5e30b  31db                    XOR EBX,EBX
00e5e30d  31c0                    XOR EAX,EAX
00e5e30f  eb42                    JMP 0x00e5e353
00e5e311  488b8c24a8060000        MOV RCX,qword ptr [RSP + 0x6a8]
00e5e319  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5e320  488b8424b0060000        MOV RAX,qword ptr [RSP + 0x6b0]
00e5e328  ffd2                    CALL RDX
00e5e32a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e5e32e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e5e332  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e5e33a  488d055f771400          LEA RAX,[0xfa5aa0]
00e5e341  e83a1b5bff              CALL 0x0040fe80
00e5e346  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00e5e34e  e8cd3762ff              CALL 0x00481b20
00e5e353  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e5e35b  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e5e363  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e5e36b  488b9424a8060000        MOV RDX,qword ptr [RSP + 0x6a8]
00e5e373  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e5e37a  488b8424b0060000        MOV RAX,qword ptr [RSP + 0x6b0]
00e5e382  ffd6                    CALL RSI
00e5e384  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e5e38c  488d054dc41a00          LEA RAX,[0x100a7e0]
00e5e393  e8e83f5bff              CALL 0x00412380
00e5e398  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5e3a0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5e3a4  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e5e3ac  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5e3b0  833d29b2430100          CMP dword ptr [0x022995e0],0x0
00e5e3b7  750a                    JNZ 0x00e5e3c3
00e5e3b9  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e5e3c1  eb10                    JMP 0x00e5e3d3
00e5e3c3  e8d85861ff              CALL 0x00473ca0
00e5e3c8  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e5e3d0  498913                  MOV qword ptr [R11],RDX
00e5e3d3  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e5e3db  488910                  MOV qword ptr [RAX],RDX
00e5e3de  488d1dbb86c900          LEA RBX,[0x1af6aa0]
00e5e3e5  4889c1                  MOV RCX,RAX
00e5e3e8  488d05b17b1400          LEA RAX,[0xfa5fa0]
00e5e3ef  e88c1b5bff              CALL 0x0040ff80
00e5e3f4  4885c0                  TEST RAX,RAX
00e5e3f7  7445                    JZ 0x00e5e43e
00e5e3f9  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00e5e402  488d0d9786c900          LEA RCX,[0x1af6aa0]
00e5e409  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e5e411  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e5e419  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e5e421  488d05b8ba1a00          LEA RAX,[0x1009ee0]
00e5e428  488d9c2480020000        LEA RBX,[RSP + 0x280]
00e5e430  e88b165bff              CALL 0x0040fac0
00e5e435  488d0d5ccfc900          LEA RCX,[0x1afb398]
00e5e43c  eb43                    JMP 0x00e5e481
00e5e43e  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e5e447  488d0d5286c900          LEA RCX,[0x1af6aa0]
00e5e44e  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e5e456  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e5e45e  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00e5e466  488d0513e61900          LEA RAX,[0xffca80]
00e5e46d  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e5e475  e846165bff              CALL 0x0040fac0
00e5e47a  488d0d3fcfc900          LEA RCX,[0x1afb3c0]
00e5e481  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e5e489  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5e48d  833d4cb1430100          CMP dword ptr [0x022995e0],0x0
00e5e494  7410                    JZ 0x00e5e4a6
00e5e496  e8255861ff              CALL 0x00473cc0
00e5e49b  498903                  MOV qword ptr [R11],RAX
00e5e49e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5e4a2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5e4a6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5e4aa  488d050f801f00          LEA RAX,[0x10564c0]
00e5e4b1  e8ca3e5bff              CALL 0x00412380
00e5e4b6  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e5e4be  488b8c24a8060000        MOV RCX,qword ptr [RSP + 0x6a8]
00e5e4c6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5e4cd  488d1dcc720b00          LEA RBX,[0xf157a0]
00e5e4d4  4889c6                  MOV RSI,RAX
00e5e4d7  488b8424b0060000        MOV RAX,qword ptr [RSP + 0x6b0]
00e5e4df  4889f1                  MOV RCX,RSI
00e5e4e2  ffd2                    CALL RDX
00e5e4e4  4885c0                  TEST RAX,RAX
00e5e4e7  0f850d030000            JNZ 0x00e5e7fa
00e5e4ed  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e5e4f5  48c742080a000000        MOV qword ptr [RDX + 0x8],0xa
00e5e4fd  833ddcb0430100          CMP dword ptr [0x022995e0],0x0
00e5e504  740b                    JZ 0x00e5e511
00e5e506  4c8b02                  MOV R8,qword ptr [RDX]
00e5e509  e8925761ff              CALL 0x00473ca0
00e5e50e  4d8903                  MOV qword ptr [R11],R8
00e5e511  488d3d38972900          LEA RDI,[0x10f7c50]
00e5e518  48893a                  MOV qword ptr [RDX],RDI
00e5e51b  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e5e523  488b9c24a8060000        MOV RBX,qword ptr [RSP + 0x6a8]
00e5e52b  488b8c24b0060000        MOV RCX,qword ptr [RSP + 0x6b0]
00e5e533  be0a000000              MOV ESI,0xa
00e5e538  e823040000              CALL 0x00e5e960
00e5e53d  0f1f00                  NOP dword ptr [RAX]
00e5e540  4885c9                  TEST RCX,RCX
00e5e543  0f8576020000            JNZ 0x00e5e7bf
00e5e549  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e5e551  48895908                MOV qword ptr [RCX + 0x8],RBX
00e5e555  833d84b0430100          CMP dword ptr [0x022995e0],0x0
00e5e55c  7411                    JZ 0x00e5e56f
00e5e55e  6690                    NOP
00e5e560  e85b5761ff              CALL 0x00473cc0
00e5e565  498903                  MOV qword ptr [R11],RAX
00e5e568  488b11                  MOV RDX,qword ptr [RCX]
00e5e56b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5e56f  488901                  MOV qword ptr [RCX],RAX
00e5e572  488dbc2490040000        LEA RDI,[RSP + 0x490]
00e5e57a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e5e580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5e585  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5e58a  e8695d61ff              CALL 0x004742f8
00e5e58f  488b6d00                MOV RBP,qword ptr [RBP]
00e5e593  e8c88bebff              CALL 0x00d17160
00e5e598  488dbc2490040000        LEA RDI,[RSP + 0x490]
00e5e5a0  4889e6                  MOV RSI,RSP
00e5e5a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5e5a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5e5ad  e8ce5f61ff              CALL 0x00474580
00e5e5b2  488b6d00                MOV RBP,qword ptr [RBP]
00e5e5b6  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e5e5be  488db42490040000        LEA RSI,[RSP + 0x490]
00e5e5c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5e5cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5e5d0  e8ab5f61ff              CALL 0x00474580
00e5e5d5  488b6d00                MOV RBP,qword ptr [RBP]
00e5e5d9  4885c0                  TEST RAX,RAX
00e5e5dc  740a                    JZ 0x00e5e5e8
00e5e5de  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00e5e5e6  eb5f                    JMP 0x00e5e647
00e5e5e8  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e5e5f0  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e5e5f8  488b0a                  MOV RCX,qword ptr [RDX]
00e5e5fb  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e5e5ff  488d055adc1200          LEA RAX,[0xf8c260]
00e5e606  e875945bff              CALL 0x00417a80
00e5e60b  84db                    TEST BL,BL
00e5e60d  7430                    JZ 0x00e5e63f
00e5e60f  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5e613  488b10                  MOV RDX,qword ptr [RAX]
00e5e616  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00e5e61e  48894b08                MOV qword ptr [RBX + 0x8],RCX
00e5e622  833db7af430100          CMP dword ptr [0x022995e0],0x0
00e5e629  740f                    JZ 0x00e5e63a
00e5e62b  e8905661ff              CALL 0x00473cc0
00e5e630  498913                  MOV qword ptr [R11],RDX
00e5e633  488b0b                  MOV RCX,qword ptr [RBX]
00e5e636  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5e63a  488913                  MOV qword ptr [RBX],RDX
00e5e63d  eb08                    JMP 0x00e5e647
00e5e63f  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00e5e647  488d05727e1f00          LEA RAX,[0x10564c0]
00e5e64e  e86d145bff              CALL 0x0040fac0
00e5e653  4889c3                  MOV RBX,RAX
00e5e656  488d05637e1f00          LEA RAX,[0x10564c0]
00e5e65d  0f1f00                  NOP dword ptr [RAX]
00e5e660  e8fb356cff              CALL 0x00521c60
00e5e665  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e5e66d  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e5e675  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e5e67d  488b9424a8060000        MOV RDX,qword ptr [RSP + 0x6a8]
00e5e685  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e5e68c  488b8424b0060000        MOV RAX,qword ptr [RSP + 0x6b0]
00e5e694  ffd2                    CALL RDX
00e5e696  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e5e69e  488d053bc11a00          LEA RAX,[0x100a7e0]
00e5e6a5  e8d63c5bff              CALL 0x00412380
00e5e6aa  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5e6b2  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5e6b6  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e5e6be  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5e6c2  833d17af430100          CMP dword ptr [0x022995e0],0x0
00e5e6c9  750a                    JNZ 0x00e5e6d5
00e5e6cb  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e5e6d3  eb10                    JMP 0x00e5e6e5
00e5e6d5  e8c65561ff              CALL 0x00473ca0
00e5e6da  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e5e6e2  498913                  MOV qword ptr [R11],RDX
00e5e6e5  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e5e6ed  488910                  MOV qword ptr [RAX],RDX
00e5e6f0  488d1da983c900          LEA RBX,[0x1af6aa0]
00e5e6f7  4889c1                  MOV RCX,RAX
00e5e6fa  488d059f781400          LEA RAX,[0xfa5fa0]
00e5e701  e87a185bff              CALL 0x0040ff80
00e5e706  4885c0                  TEST RAX,RAX
00e5e709  743c                    JZ 0x00e5e747
00e5e70b  488d0d8e83c900          LEA RCX,[0x1af6aa0]
00e5e712  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e5e71a  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e5e722  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e5e72a  488d05afb71a00          LEA RAX,[0x1009ee0]
00e5e731  488d9c2480020000        LEA RBX,[RSP + 0x280]
00e5e739  e882135bff              CALL 0x0040fac0
00e5e73e  488d0d53ccc900          LEA RCX,[0x1afb398]
00e5e745  eb3a                    JMP 0x00e5e781
00e5e747  488d0d5283c900          LEA RCX,[0x1af6aa0]
00e5e74e  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e5e756  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e5e75e  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e5e766  488d0513e31900          LEA RAX,[0xffca80]
00e5e76d  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e5e775  e846135bff              CALL 0x0040fac0
00e5e77a  488d0d3fccc900          LEA RCX,[0x1afb3c0]
00e5e781  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e5e789  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5e78d  833d4cae430100          CMP dword ptr [0x022995e0],0x0
00e5e794  7410                    JZ 0x00e5e7a6
00e5e796  e8255561ff              CALL 0x00473cc0
00e5e79b  498903                  MOV qword ptr [R11],RAX
00e5e79e  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e5e7a2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5e7a6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5e7aa  b8c8000000              MOV EAX,0xc8
00e5e7af  31db                    XOR EBX,EBX
00e5e7b1  31c9                    XOR ECX,ECX
00e5e7b3  4889df                  MOV RDI,RBX
00e5e7b6  4881c490060000          ADD RSP,0x690
00e5e7bd  5d                      POP RBP
00e5e7be  c3                      RET
00e5e7bf  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00e5e7c7  488b1dca3b4001          MOV RBX,qword ptr [0x02262398]
00e5e7ce  488d05eb0a1300          LEA RAX,[0xf8f2c0]
00e5e7d5  4889f1                  MOV RCX,RSI
00e5e7d8  e8637d5bff              CALL 0x00416540
00e5e7dd  488b08                  MOV RCX,qword ptr [RAX]
00e5e7e0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e5e7e4  b8f4010000              MOV EAX,0x1f4
00e5e7e9  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e5e7f1  4881c490060000          ADD RSP,0x690
00e5e7f8  5d                      POP RBP
00e5e7f9  c3                      RET
00e5e7fa  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5e7fe  4889d8                  MOV RAX,RBX
00e5e801  ffd1                    CALL RCX
00e5e803  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e5e80b  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00e5e813  488b8c24a8060000        MOV RCX,qword ptr [RSP + 0x6a8]
00e5e81b  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e5e822  488b8424b0060000        MOV RAX,qword ptr [RSP + 0x6b0]
00e5e82a  ffd2                    CALL RDX
00e5e82c  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e5e834  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e5e83c  488d05ddda0e00          LEA RAX,[0xf4c320]
00e5e843  e8383b5bff              CALL 0x00412380
00e5e848  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e5e850  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e5e858  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e5e860  e8bb145bff              CALL 0x0040fd20
00e5e865  488d0d54bc0d00          LEA RCX,[0xf3a4c0]
00e5e86c  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e5e874  48890a                  MOV qword ptr [RDX],RCX
00e5e877  833d62ad430100          CMP dword ptr [0x022995e0],0x0
00e5e87e  6690                    NOP
00e5e880  7410                    JZ 0x00e5e892
00e5e882  e8395461ff              CALL 0x00473cc0
00e5e887  498903                  MOV qword ptr [R11],RAX
00e5e88a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5e88e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5e892  48894208                MOV qword ptr [RDX + 0x8],RAX
00e5e896  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e5e89e  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e5e8a6  e875145bff              CALL 0x0040fd20
00e5e8ab  488d0d0ebc0d00          LEA RCX,[0xf3a4c0]
00e5e8b2  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e5e8ba  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e5e8be  833d1bad430100          CMP dword ptr [0x022995e0],0x0
00e5e8c5  7410                    JZ 0x00e5e8d7
00e5e8c7  e8f45361ff              CALL 0x00473cc0
00e5e8cc  498903                  MOV qword ptr [R11],RAX
00e5e8cf  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5e8d3  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5e8d7  48894218                MOV qword ptr [RDX + 0x18],RAX
00e5e8db  488b8424a8060000        MOV RAX,qword ptr [RSP + 0x6a8]
00e5e8e3  488b9c24b0060000        MOV RBX,qword ptr [RSP + 0x6b0]
00e5e8eb  4889d1                  MOV RCX,RDX
00e5e8ee  bf02000000              MOV EDI,0x2
00e5e8f3  4889fe                  MOV RSI,RDI
00e5e8f6  e8a5d5ebff              CALL 0x00d1bea0
00e5e8fb  b890010000              MOV EAX,0x190
00e5e900  bbe9030000              MOV EBX,0x3e9
00e5e905  488d0dd0b02b00          LEA RCX,[0x11199dc]
00e5e90c  bf24000000              MOV EDI,0x24
00e5e911  4881c490060000          ADD RSP,0x690
00e5e918  5d                      POP RBP
00e5e919  c3                      RET
00e5e91a  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5e91f  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5e924  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5e929  e8b23461ff              CALL 0x00471de0
00e5e92e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5e933  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5e938  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5e93d  0f1f00                  NOP dword ptr [RAX]
00e5e940  e97bf9ffff              JMP 0x00e5e2c0
