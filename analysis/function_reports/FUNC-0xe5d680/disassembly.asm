// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doModelRedirect
// function_id: FUNC-0xe5d680
// entry: 0xe5d680  body_end(excl): 0xe5df58
// instructions: 426

00e5d680  4c8da424b0f9ffff        LEA R12,[RSP + -0x650]
00e5d688  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5d68c  0f869f080000            JBE 0x00e5df31
00e5d692  55                      PUSH RBP
00e5d693  4889e5                  MOV RBP,RSP
00e5d696  4881ecc8060000          SUB RSP,0x6c8
00e5d69d  48899c24e0060000        MOV qword ptr [RSP + 0x6e0],RBX
00e5d6a5  48898c24e8060000        MOV qword ptr [RSP + 0x6e8],RCX
00e5d6ad  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e5d6b5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e5d6bc  4889c8                  MOV RAX,RCX
00e5d6bf  90                      NOP
00e5d6c0  ffd2                    CALL RDX
00e5d6c2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5d6c7  7508                    JNZ 0x00e5d6d1
00e5d6c9  31c9                    XOR ECX,ECX
00e5d6cb  31db                    XOR EBX,EBX
00e5d6cd  31c0                    XOR EAX,EAX
00e5d6cf  eb42                    JMP 0x00e5d713
00e5d6d1  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e5d6d9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5d6e0  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5d6e8  ffd2                    CALL RDX
00e5d6ea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e5d6ee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e5d6f2  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e5d6fa  488d059f831400          LEA RAX,[0xfa5aa0]
00e5d701  e87a275bff              CALL 0x0040fe80
00e5d706  488b9c2460020000        MOV RBX,qword ptr [RSP + 0x260]
00e5d70e  e80d4462ff              CALL 0x00481b20
00e5d713  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e5d71b  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e5d723  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e5d72b  488b9424e0060000        MOV RDX,qword ptr [RSP + 0x6e0]
00e5d733  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e5d73a  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5d742  ffd6                    CALL RSI
00e5d744  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e5d74c  488d058dd01a00          LEA RAX,[0x100a7e0]
00e5d753  e8284c5bff              CALL 0x00412380
00e5d758  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5d760  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5d764  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e5d76c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e5d770  833d69be430100          CMP dword ptr [0x022995e0],0x0
00e5d777  750a                    JNZ 0x00e5d783
00e5d779  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e5d781  eb10                    JMP 0x00e5d793
00e5d783  e8186561ff              CALL 0x00473ca0
00e5d788  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e5d790  498933                  MOV qword ptr [R11],RSI
00e5d793  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e5d79b  488930                  MOV qword ptr [RAX],RSI
00e5d79e  488d1dfb92c900          LEA RBX,[0x1af6aa0]
00e5d7a5  4889c1                  MOV RCX,RAX
00e5d7a8  488d05f1871400          LEA RAX,[0xfa5fa0]
00e5d7af  e8cc275bff              CALL 0x0040ff80
00e5d7b4  4885c0                  TEST RAX,RAX
00e5d7b7  7445                    JZ 0x00e5d7fe
00e5d7b9  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00e5d7c2  488d0dd792c900          LEA RCX,[0x1af6aa0]
00e5d7c9  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e5d7d1  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e5d7d9  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e5d7e1  488d05f8c61a00          LEA RAX,[0x1009ee0]
00e5d7e8  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e5d7f0  e8cb225bff              CALL 0x0040fac0
00e5d7f5  488d0d9cdbc900          LEA RCX,[0x1afb398]
00e5d7fc  eb43                    JMP 0x00e5d841
00e5d7fe  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e5d807  488d0d9292c900          LEA RCX,[0x1af6aa0]
00e5d80e  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e5d816  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e5d81e  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00e5d826  488d0553f21900          LEA RAX,[0xffca80]
00e5d82d  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e5d835  e886225bff              CALL 0x0040fac0
00e5d83a  488d0d7fdbc900          LEA RCX,[0x1afb3c0]
00e5d841  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e5d849  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5d84d  833d8cbd430100          CMP dword ptr [0x022995e0],0x0
00e5d854  7410                    JZ 0x00e5d866
00e5d856  e8656461ff              CALL 0x00473cc0
00e5d85b  498903                  MOV qword ptr [R11],RAX
00e5d85e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5d862  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5d866  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5d86a  488d056f812600          LEA RAX,[0x10c59e0]
00e5d871  e80a4b5bff              CALL 0x00412380
00e5d876  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e5d87e  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e5d886  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5d88d  488d1dcc7e0b00          LEA RBX,[0xf15760]
00e5d894  4889c6                  MOV RSI,RAX
00e5d897  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5d89f  4889f1                  MOV RCX,RSI
00e5d8a2  ffd2                    CALL RDX
00e5d8a4  4885c0                  TEST RAX,RAX
00e5d8a7  0f85b9010000            JNZ 0x00e5da66
00e5d8ad  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e5d8b5  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5d8bc  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5d8c4  ffd2                    CALL RDX
00e5d8c6  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e5d8ce  488d050bcf1a00          LEA RAX,[0x100a7e0]
00e5d8d5  e8a64a5bff              CALL 0x00412380
00e5d8da  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5d8e2  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5d8e6  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e5d8ee  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5d8f2  833de7bc430100          CMP dword ptr [0x022995e0],0x0
00e5d8f9  750a                    JNZ 0x00e5d905
00e5d8fb  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e5d903  eb10                    JMP 0x00e5d915
00e5d905  e8966361ff              CALL 0x00473ca0
00e5d90a  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e5d912  498913                  MOV qword ptr [R11],RDX
00e5d915  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e5d91d  488910                  MOV qword ptr [RAX],RDX
00e5d920  488d1d7991c900          LEA RBX,[0x1af6aa0]
00e5d927  4889c1                  MOV RCX,RAX
00e5d92a  488d056f861400          LEA RAX,[0xfa5fa0]
00e5d931  e84a265bff              CALL 0x0040ff80
00e5d936  4885c0                  TEST RAX,RAX
00e5d939  743c                    JZ 0x00e5d977
00e5d93b  488d0d5e91c900          LEA RCX,[0x1af6aa0]
00e5d942  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e5d94a  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e5d952  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e5d95a  488d057fc51a00          LEA RAX,[0x1009ee0]
00e5d961  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e5d969  e852215bff              CALL 0x0040fac0
00e5d96e  488d0d23dac900          LEA RCX,[0x1afb398]
00e5d975  eb3a                    JMP 0x00e5d9b1
00e5d977  488d0d2291c900          LEA RCX,[0x1af6aa0]
00e5d97e  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e5d986  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e5d98e  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00e5d996  488d05e3f01900          LEA RAX,[0xffca80]
00e5d99d  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e5d9a5  e816215bff              CALL 0x0040fac0
00e5d9aa  488d0d0fdac900          LEA RCX,[0x1afb3c0]
00e5d9b1  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e5d9b9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5d9bd  833d1cbc430100          CMP dword ptr [0x022995e0],0x0
00e5d9c4  7410                    JZ 0x00e5d9d6
00e5d9c6  e8f56261ff              CALL 0x00473cc0
00e5d9cb  498903                  MOV qword ptr [R11],RAX
00e5d9ce  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5d9d2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5d9d6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5d9da  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e5d9e2  488b01                  MOV RAX,qword ptr [RCX]
00e5d9e5  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e5d9e9  e832235bff              CALL 0x0040fd20
00e5d9ee  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e5d9f6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5d9fd  488d1df9d42900          LEA RBX,[0x10faefd]
00e5da04  488d3db5ca0d00          LEA RDI,[0xf3a4c0]
00e5da0b  4889c6                  MOV RSI,RAX
00e5da0e  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5da16  b90d000000              MOV ECX,0xd
00e5da1b  ffd2                    CALL RDX
00e5da1d  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e5da25  488379080a              CMP qword ptr [RCX + 0x8],0xa
00e5da2a  0f8554010000            JNZ 0x00e5db84
00e5da30  488b11                  MOV RDX,qword ptr [RCX]
00e5da33  49b83336306770742d70    MOV R8,0x702d747067303633
00e5da3d  0f1f00                  NOP dword ptr [RAX]
00e5da40  4c3902                  CMP qword ptr [RDX],R8
00e5da43  0f853b010000            JNZ 0x00e5db84
00e5da49  66817a08726f            CMP word ptr [RDX + 0x8],0x6f72
00e5da4f  0f852f010000            JNZ 0x00e5db84
00e5da55  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00e5da59  4c8b4158                MOV R8,qword ptr [RCX + 0x58]
00e5da5d  31c0                    XOR EAX,EAX
00e5da5f  31db                    XOR EBX,EBX
00e5da61  e9fb030000              JMP 0x00e5de61
00e5da66  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5da6a  4889d8                  MOV RAX,RBX
00e5da6d  ffd1                    CALL RCX
00e5da6f  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e5da77  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00e5da7f  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e5da87  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e5da8e  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5da96  ffd2                    CALL RDX
00e5da98  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e5daa0  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e5daa8  488d0571e80e00          LEA RAX,[0xf4c320]
00e5daaf  e8cc485bff              CALL 0x00412380
00e5dab4  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00e5dabc  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e5dac4  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00e5dacc  e84f225bff              CALL 0x0040fd20
00e5dad1  488d0de8c90d00          LEA RCX,[0xf3a4c0]
00e5dad8  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e5dae0  48890a                  MOV qword ptr [RDX],RCX
00e5dae3  833df6ba430100          CMP dword ptr [0x022995e0],0x0
00e5daea  7410                    JZ 0x00e5dafc
00e5daec  e8cf6161ff              CALL 0x00473cc0
00e5daf1  498903                  MOV qword ptr [R11],RAX
00e5daf4  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5daf8  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5dafc  48894208                MOV qword ptr [RDX + 0x8],RAX
00e5db00  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e5db08  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e5db10  e80b225bff              CALL 0x0040fd20
00e5db15  488d0da4c90d00          LEA RCX,[0xf3a4c0]
00e5db1c  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e5db24  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e5db28  833db1ba430100          CMP dword ptr [0x022995e0],0x0
00e5db2f  7410                    JZ 0x00e5db41
00e5db31  e88a6161ff              CALL 0x00473cc0
00e5db36  498903                  MOV qword ptr [R11],RAX
00e5db39  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5db3d  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5db41  48894218                MOV qword ptr [RDX + 0x18],RAX
00e5db45  488b8424e0060000        MOV RAX,qword ptr [RSP + 0x6e0]
00e5db4d  488b9c24e8060000        MOV RBX,qword ptr [RSP + 0x6e8]
00e5db55  4889d1                  MOV RCX,RDX
00e5db58  bf02000000              MOV EDI,0x2
00e5db5d  4889fe                  MOV RSI,RDI
00e5db60  e83be3ebff              CALL 0x00d1bea0
00e5db65  b890010000              MOV EAX,0x190
00e5db6a  bbe9030000              MOV EBX,0x3e9
00e5db6f  488d0d66be2b00          LEA RCX,[0x11199dc]
00e5db76  bf24000000              MOV EDI,0x24
00e5db7b  4881c4c8060000          ADD RSP,0x6c8
00e5db82  5d                      POP RBP
00e5db83  c3                      RET
00e5db84  488b39                  MOV RDI,qword ptr [RCX]
00e5db87  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e5db8b  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e5db93  488b9c24e0060000        MOV RBX,qword ptr [RSP + 0x6e0]
00e5db9b  488b8c24e8060000        MOV RCX,qword ptr [RSP + 0x6e8]
00e5dba3  e8b80d0000              CALL 0x00e5e960
00e5dba8  4885c9                  TEST RCX,RCX
00e5dbab  0f856e020000            JNZ 0x00e5de1f
00e5dbb1  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e5dbb9  48895908                MOV qword ptr [RCX + 0x8],RBX
00e5dbbd  833d1cba430100          CMP dword ptr [0x022995e0],0x0
00e5dbc4  740f                    JZ 0x00e5dbd5
00e5dbc6  e8f56061ff              CALL 0x00473cc0
00e5dbcb  498903                  MOV qword ptr [R11],RAX
00e5dbce  488b11                  MOV RDX,qword ptr [RCX]
00e5dbd1  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5dbd5  488901                  MOV qword ptr [RCX],RAX
00e5dbd8  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e5dbe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5dbe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5dbea  e8096761ff              CALL 0x004742f8
00e5dbef  488b6d00                MOV RBP,qword ptr [RBP]
00e5dbf3  e86895ebff              CALL 0x00d17160
00e5dbf8  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e5dc00  4889e6                  MOV RSI,RSP
00e5dc03  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5dc08  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5dc0d  e86e6961ff              CALL 0x00474580
00e5dc12  488b6d00                MOV RBP,qword ptr [RBP]
00e5dc16  488dbc24c8020000        LEA RDI,[RSP + 0x2c8]
00e5dc1e  488db424c8040000        LEA RSI,[RSP + 0x4c8]
00e5dc26  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5dc2b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5dc30  e84b6961ff              CALL 0x00474580
00e5dc35  488b6d00                MOV RBP,qword ptr [RBP]
00e5dc39  4885c0                  TEST RAX,RAX
00e5dc3c  740a                    JZ 0x00e5dc48
00e5dc3e  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e5dc46  eb5f                    JMP 0x00e5dca7
00e5dc48  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00e5dc50  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e5dc58  488b0a                  MOV RCX,qword ptr [RDX]
00e5dc5b  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e5dc5f  488d05fae51200          LEA RAX,[0xf8c260]
00e5dc66  e8159e5bff              CALL 0x00417a80
00e5dc6b  84db                    TEST BL,BL
00e5dc6d  7430                    JZ 0x00e5dc9f
00e5dc6f  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5dc73  488b10                  MOV RDX,qword ptr [RAX]
00e5dc76  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e5dc7e  48894b08                MOV qword ptr [RBX + 0x8],RCX
00e5dc82  833d57b9430100          CMP dword ptr [0x022995e0],0x0
00e5dc89  740f                    JZ 0x00e5dc9a
00e5dc8b  e8306061ff              CALL 0x00473cc0
00e5dc90  498913                  MOV qword ptr [R11],RDX
00e5dc93  488b0b                  MOV RCX,qword ptr [RBX]
00e5dc96  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5dc9a  488913                  MOV qword ptr [RBX],RDX
00e5dc9d  eb08                    JMP 0x00e5dca7
00e5dc9f  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e5dca7  488d05327d2600          LEA RAX,[0x10c59e0]
00e5dcae  e80d1e5bff              CALL 0x0040fac0
00e5dcb3  4889c3                  MOV RBX,RAX
00e5dcb6  488d05237d2600          LEA RAX,[0x10c59e0]
00e5dcbd  0f1f00                  NOP dword ptr [RAX]
00e5dcc0  e89b3f6cff              CALL 0x00521c60
00e5dcc5  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e5dccd  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e5dcd5  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e5dcdd  488b9424e0060000        MOV RDX,qword ptr [RSP + 0x6e0]
00e5dce5  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e5dcec  488b8424e8060000        MOV RAX,qword ptr [RSP + 0x6e8]
00e5dcf4  ffd2                    CALL RDX
00e5dcf6  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e5dcfe  488d05dbca1a00          LEA RAX,[0x100a7e0]
00e5dd05  e876465bff              CALL 0x00412380
00e5dd0a  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5dd12  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5dd16  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e5dd1e  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5dd22  833db7b8430100          CMP dword ptr [0x022995e0],0x0
00e5dd29  750a                    JNZ 0x00e5dd35
00e5dd2b  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e5dd33  eb10                    JMP 0x00e5dd45
00e5dd35  e8665f61ff              CALL 0x00473ca0
00e5dd3a  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e5dd42  498913                  MOV qword ptr [R11],RDX
00e5dd45  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e5dd4d  488910                  MOV qword ptr [RAX],RDX
00e5dd50  488d1d498dc900          LEA RBX,[0x1af6aa0]
00e5dd57  4889c1                  MOV RCX,RAX
00e5dd5a  488d053f821400          LEA RAX,[0xfa5fa0]
00e5dd61  e81a225bff              CALL 0x0040ff80
00e5dd66  4885c0                  TEST RAX,RAX
00e5dd69  743c                    JZ 0x00e5dda7
00e5dd6b  488d0d2e8dc900          LEA RCX,[0x1af6aa0]
00e5dd72  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e5dd7a  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e5dd82  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e5dd8a  488d054fc11a00          LEA RAX,[0x1009ee0]
00e5dd91  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e5dd99  e8221d5bff              CALL 0x0040fac0
00e5dd9e  488d0df3d5c900          LEA RCX,[0x1afb398]
00e5dda5  eb3a                    JMP 0x00e5dde1
00e5dda7  488d0df28cc900          LEA RCX,[0x1af6aa0]
00e5ddae  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e5ddb6  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e5ddbe  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e5ddc6  488d05b3ec1900          LEA RAX,[0xffca80]
00e5ddcd  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e5ddd5  e8e61c5bff              CALL 0x0040fac0
00e5ddda  488d0ddfd5c900          LEA RCX,[0x1afb3c0]
00e5dde1  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e5dde9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5dded  833decb7430100          CMP dword ptr [0x022995e0],0x0
00e5ddf4  7410                    JZ 0x00e5de06
00e5ddf6  e8c55e61ff              CALL 0x00473cc0
00e5ddfb  498903                  MOV qword ptr [R11],RAX
00e5ddfe  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e5de02  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5de06  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5de0a  b8c8000000              MOV EAX,0xc8
00e5de0f  31db                    XOR EBX,EBX
00e5de11  31c9                    XOR ECX,ECX
00e5de13  4889df                  MOV RDI,RBX
00e5de16  4881c4c8060000          ADD RSP,0x6c8
00e5de1d  5d                      POP RBP
00e5de1e  c3                      RET
00e5de1f  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00e5de27  488b1d6a454001          MOV RBX,qword ptr [0x02262398]
00e5de2e  488d058b141300          LEA RAX,[0xf8f2c0]
00e5de35  4889f1                  MOV RCX,RSI
00e5de38  e803875bff              CALL 0x00416540
00e5de3d  488b08                  MOV RCX,qword ptr [RAX]
00e5de40  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e5de44  b8f4010000              MOV EAX,0x1f4
00e5de49  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e5de51  4881c4c8060000          ADD RSP,0x6c8
00e5de58  5d                      POP RBP
00e5de59  c3                      RET
00e5de5a  4883c230                ADD RDX,0x30
00e5de5e  48ffc0                  INC RAX
00e5de61  4c39c0                  CMP RAX,R8
00e5de64  7d5a                    JGE 0x00e5dec0
00e5de66  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00e5de69  0f11842498020000        MOVUPS xmmword ptr [RSP + 0x298],XMM0
00e5de71  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00e5de75  0f118424a8020000        MOVUPS xmmword ptr [RSP + 0x2a8],XMM0
00e5de7d  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00e5de81  0f118424b8020000        MOVUPS xmmword ptr [RSP + 0x2b8],XMM0
00e5de89  4883bc24a002000008      CMP qword ptr [RSP + 0x2a0],0x8
00e5de92  751e                    JNZ 0x00e5deb2
00e5de94  4c8b8c2498020000        MOV R9,qword ptr [RSP + 0x298]
00e5de9c  49ba66756e6374696f6e    MOV R10,0x6e6f6974636e7566
00e5dea6  4d3911                  CMP qword ptr [R9],R10
00e5dea9  75af                    JNZ 0x00e5de5a
00e5deab  bb01000000              MOV EBX,0x1
00e5deb0  eba8                    JMP 0x00e5de5a
00e5deb2  49ba66756e6374696f6e    MOV R10,0x6e6f6974636e7566
00e5debc  eb9c                    JMP 0x00e5de5a
00e5dec0  84db                    TEST BL,BL
00e5dec2  0f84bcfcffff            JZ 0x00e5db84
00e5dec8  488b5168                MOV RDX,qword ptr [RCX + 0x68]
00e5decc  4885d2                  TEST RDX,RDX
00e5decf  7435                    JZ 0x00e5df06
00e5ded1  7433                    JZ 0x00e5df06
00e5ded3  817a10b8cd7807          CMP dword ptr [RDX + 0x10],0x778cdb8
00e5deda  752a                    JNZ 0x00e5df06
00e5dedc  4c8d05ddc50d00          LEA R8,[0xf3a4c0]
00e5dee3  4c39c2                  CMP RDX,R8
00e5dee6  751e                    JNZ 0x00e5df06
00e5dee8  488b5170                MOV RDX,qword ptr [RCX + 0x70]
00e5deec  48837a0804              CMP qword ptr [RDX + 0x8],0x4
00e5def1  7513                    JNZ 0x00e5df06
00e5def3  488b12                  MOV RDX,qword ptr [RDX]
00e5def6  813a6e6f6e65            CMP dword ptr [RDX],0x656e6f6e
00e5defc  0f1f4000                NOP dword ptr [RAX]
00e5df00  0f847efcffff            JZ 0x00e5db84
00e5df06  48c7410816000000        MOV qword ptr [RCX + 0x8],0x16
00e5df0e  833dcbb6430100          CMP dword ptr [0x022995e0],0x0
00e5df15  740b                    JZ 0x00e5df22
00e5df17  488b11                  MOV RDX,qword ptr [RCX]
00e5df1a  e8815d61ff              CALL 0x00473ca0
00e5df1f  498913                  MOV qword ptr [R11],RDX
00e5df22  488d156d7d2a00          LEA RDX,[0x1105c96]
00e5df29  488911                  MOV qword ptr [RCX],RDX
00e5df2c  e953fcffff              JMP 0x00e5db84
00e5df31  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5df36  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5df3b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5df40  e89b3e61ff              CALL 0x00471de0
00e5df45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5df4a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5df4f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5df54  e927f7ffff              JMP 0x00e5d680
