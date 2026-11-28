// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEval
// function_id: FUNC-0xdfc300
// entry: 0xdfc300  body_end(excl): 0xdfee44
// instructions: 2123

00dfc300  4c8da424a0fcffff        LEA R12,[RSP + -0x360]
00dfc308  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00dfc30c  0f86f32a0000            JBE 0x00dfee05
00dfc312  55                      PUSH RBP
00dfc313  4889e5                  MOV RBP,RSP
00dfc316  4881ecd8030000          SUB RSP,0x3d8
00dfc31d  48899c2430040000        MOV qword ptr [RSP + 0x430],RBX
00dfc325  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00dfc32d  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00dfc335  4889b42448040000        MOV qword ptr [RSP + 0x448],RSI
00dfc33d  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00dfc345  4889bc2440040000        MOV qword ptr [RSP + 0x440],RDI
00dfc34d  488d05ec2c1400          LEA RAX,[0xf3f040]
00dfc354  bb00100000              MOV EBX,0x1000
00dfc359  e8a2df60ff              CALL 0x0040a300
00dfc35e  488d05db2c1400          LEA RAX,[0xf3f040]
00dfc365  bb00100000              MOV EBX,0x1000
00dfc36a  e891df60ff              CALL 0x0040a300
00dfc36f  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00dfc377  bb00100000              MOV EBX,0x1000
00dfc37c  488d05bd2c1400          LEA RAX,[0xf3f040]
00dfc383  e878df60ff              CALL 0x0040a300
00dfc388  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00dfc390  31db                    XOR EBX,EBX
00dfc392  488d0567101400          LEA RAX,[0xf3d400]
00dfc399  e862df60ff              CALL 0x0040a300
00dfc39e  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00dfc3a6  31db                    XOR EBX,EBX
00dfc3a8  488d0551101400          LEA RAX,[0xf3d400]
00dfc3af  e84cdf60ff              CALL 0x0040a300
00dfc3b4  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00dfc3bc  488d051d4f2600          LEA RAX,[0x10612e0]
00dfc3c3  e8b85f61ff              CALL 0x00412380
00dfc3c8  488d0d912a0000          LEA RCX,[0xdfee60]
00dfc3cf  488908                  MOV qword ptr [RAX],RCX
00dfc3d2  833d07d2490100          CMP dword ptr [0x022995e0],0x0
00dfc3d9  750a                    JNZ 0x00dfc3e5
00dfc3db  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00dfc3e3  eb10                    JMP 0x00dfc3f5
00dfc3e5  e8b67867ff              CALL 0x00473ca0
00dfc3ea  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00dfc3f2  498913                  MOV qword ptr [R11],RDX
00dfc3f5  48895008                MOV qword ptr [RAX + 0x8],RDX
00dfc3f9  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00dfc401  48897010                MOV qword ptr [RAX + 0x10],RSI
00dfc405  833dd4d1490100          CMP dword ptr [0x022995e0],0x0
00dfc40c  7460                    JZ 0x00dfc46e
00dfc40e  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00dfc416  e8057967ff              CALL 0x00473d20
00dfc41b  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00dfc423  498913                  MOV qword ptr [R11],RDX
00dfc426  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00dfc42e  49897308                MOV qword ptr [R11 + 0x8],RSI
00dfc432  488b7860                MOV RDI,qword ptr [RAX + 0x60]
00dfc436  49897b10                MOV qword ptr [R11 + 0x10],RDI
00dfc43a  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00dfc442  49897b18                MOV qword ptr [R11 + 0x18],RDI
00dfc446  4c8b4068                MOV R8,qword ptr [RAX + 0x68]
00dfc44a  4d894320                MOV qword ptr [R11 + 0x20],R8
00dfc44e  488d5820                LEA RBX,[RAX + 0x20]
00dfc452  488d8c24e8030000        LEA RCX,[RSP + 0x3e8]
00dfc45a  488d055fa02500          LEA RAX,[0x10564c0]
00dfc461  e8bac661ff              CALL 0x00418b20
00dfc466  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00dfc46e  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfc476  48894818                MOV qword ptr [RAX + 0x18],RCX
00dfc47a  0f108424e8030000        MOVUPS XMM0,xmmword ptr [RSP + 0x3e8]
00dfc482  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00dfc486  0f108424f8030000        MOVUPS XMM0,xmmword ptr [RSP + 0x3f8]
00dfc48e  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00dfc492  0f10842408040000        MOVUPS XMM0,xmmword ptr [RSP + 0x408]
00dfc49a  0f114040                MOVUPS xmmword ptr [RAX + 0x40],XMM0
00dfc49e  0f10842418040000        MOVUPS XMM0,xmmword ptr [RSP + 0x418]
00dfc4a6  0f114050                MOVUPS xmmword ptr [RAX + 0x50],XMM0
00dfc4aa  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00dfc4b2  48895060                MOV qword ptr [RAX + 0x60],RDX
00dfc4b6  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00dfc4be  48895868                MOV qword ptr [RAX + 0x68],RBX
00dfc4c2  e879c064ff              CALL 0x00448540
00dfc4c7  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00dfc4d0  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00dfc4d9  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00dfc4e1  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00dfc4e9  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00dfc4f1  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00dfc4f9  488d842460020000        LEA RAX,[RSP + 0x260]
00dfc501  488d9c2438010000        LEA RBX,[RSP + 0x138]
00dfc509  31c9                    XOR ECX,ECX
00dfc50b  31ff                    XOR EDI,EDI
00dfc50d  be02000000              MOV ESI,0x2
00dfc512  41b801000000            MOV R8D,0x1
00dfc518  e8633b65ff              CALL 0x00450080
00dfc51d  48c784243002000000000000  MOV qword ptr [RSP + 0x230],0x0
00dfc529  4885c0                  TEST RAX,RAX
00dfc52c  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00dfc534  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00dfc53c  480f44c1                CMOVZ RAX,RCX
00dfc540  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00dfc548  31c9                    XOR ECX,ECX
00dfc54a  31d2                    XOR EDX,EDX
00dfc54c  31db                    XOR EBX,EBX
00dfc54e  31f6                    XOR ESI,ESI
00dfc550  488d7c2440              LEA RDI,[RSP + 0x40]
00dfc555  4531c0                  XOR R8D,R8D
00dfc558  4531c9                  XOR R9D,R9D
00dfc55b  4531d2                  XOR R10D,R10D
00dfc55e  6690                    NOP
00dfc560  eb2c                    JMP 0x00dfc58e
00dfc562  4889de                  MOV RSI,RBX
00dfc565  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00dfc56a  4c8b8c2478010000        MOV R9,qword ptr [RSP + 0x178]
00dfc572  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00dfc57a  4889cb                  MOV RBX,RCX
00dfc57d  4889d1                  MOV RCX,RDX
00dfc580  4889fa                  MOV RDX,RDI
00dfc583  4889c7                  MOV RDI,RAX
00dfc586  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00dfc58e  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00dfc596  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00dfc59e  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00dfc5a6  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00dfc5ab  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00dfc5b3  4c89442478              MOV qword ptr [RSP + 0x78],R8
00dfc5b8  4c898c2478010000        MOV qword ptr [RSP + 0x178],R9
00dfc5c0  4c899424e0000000        MOV qword ptr [RSP + 0xe0],R10
00dfc5c8  488d9c2430020000        LEA RBX,[RSP + 0x230]
00dfc5d0  e84bec60ff              CALL 0x0040b220
00dfc5d5  84c0                    TEST AL,AL
00dfc5d7  0f848b070000            JZ 0x00dfcd68
00dfc5dd  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00dfc5e5  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00dfc5ed  48c784243002000000000000  MOV qword ptr [RSP + 0x230],0x0
00dfc5f9  48837a5007              CMP qword ptr [RDX + 0x50],0x7
00dfc5fe  6690                    NOP
00dfc600  0f855c010000            JNZ 0x00dfc762
00dfc606  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00dfc60a  813e6d657373            CMP dword ptr [RSI],0x7373656d
00dfc610  0f8535010000            JNZ 0x00dfc74b
00dfc616  66817e046167            CMP word ptr [RSI + 0x4],0x6761
00dfc61c  0f1f4000                NOP dword ptr [RAX]
00dfc620  0f850e010000            JNZ 0x00dfc734
00dfc626  807e0665                CMP byte ptr [RSI + 0x6],0x65
00dfc62a  741a                    JZ 0x00dfc646
00dfc62c  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfc631  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00dfc639  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfc641  e931010000              JMP 0x00dfc777
00dfc646  488d0553b22900          LEA RAX,[0x10978a0]
00dfc64d  e82e5d61ff              CALL 0x00412380
00dfc652  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00dfc65a  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00dfc662  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00dfc666  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00dfc66a  488b7140                MOV RSI,qword ptr [RCX + 0x40]
00dfc66e  488d3d2b901100          LEA RDI,[0xf156a0]
00dfc675  4989c0                  MOV R8,RAX
00dfc678  4889d0                  MOV RAX,RDX
00dfc67b  4889f1                  MOV RCX,RSI
00dfc67e  4c89c6                  MOV RSI,R8
00dfc681  e87aed71ff              CALL 0x0051b400
00dfc686  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00dfc68e  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfc693  0f8494000000            JZ 0x00dfc72d
00dfc699  488b11                  MOV RDX,qword ptr [RCX]
00dfc69c  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfc6a0  4d85c0                  TEST R8,R8
00dfc6a3  7473                    JZ 0x00dfc718
00dfc6a5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfc6a9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfc6ad  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfc6b4  752a                    JNZ 0x00dfc6e0
00dfc6b6  4c8d0d03de1300          LEA R9,[0xf3a4c0]
00dfc6bd  0f1f00                  NOP dword ptr [RAX]
00dfc6c0  4d39c8                  CMP R8,R9
00dfc6c3  7509                    JNZ 0x00dfc6ce
00dfc6c5  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfc6c9  e9f7240000              JMP 0x00dfebc5
00dfc6ce  4c8d0d0bd91200          LEA R9,[0xf29fe0]
00dfc6d5  eb48                    JMP 0x00dfc71f
00dfc6e0  4181f976de990d          CMP R9D,0xd99de76
00dfc6e7  7526                    JNZ 0x00dfc70f
00dfc6e9  4c8d0df0d81200          LEA R9,[0xf29fe0]
00dfc6f0  4d39c8                  CMP R8,R9
00dfc6f3  752a                    JNZ 0x00dfc71f
00dfc6f5  4c8b02                  MOV R8,qword ptr [RDX]
00dfc6f8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfc6fc  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfc704  31c0                    XOR EAX,EAX
00dfc706  31db                    XOR EBX,EBX
00dfc708  31f6                    XOR ESI,ESI
00dfc70a  e9d1240000              JMP 0x00dfebe0
00dfc70f  4c8d0dcad81200          LEA R9,[0xf29fe0]
00dfc716  eb07                    JMP 0x00dfc71f
00dfc718  4c8d0dc1d81200          LEA R9,[0xf29fe0]
00dfc71f  4c8d0d9add1300          LEA R9,[0xf3a4c0]
00dfc726  31d2                    XOR EDX,EDX
00dfc728  e998240000              JMP 0x00dfebc5
00dfc72d  31c0                    XOR EAX,EAX
00dfc72f  e9b1210000              JMP 0x00dfe8e5
00dfc734  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfc739  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00dfc741  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfc749  eb2c                    JMP 0x00dfc777
00dfc74b  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfc750  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00dfc758  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfc760  eb15                    JMP 0x00dfc777
00dfc762  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfc767  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00dfc76f  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfc777  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00dfc77f  4889442478              MOV qword ptr [RSP + 0x78],RAX
00dfc784  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00dfc78c  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00dfc794  0fb612                  MOVZX EDX,byte ptr [RDX]
00dfc797  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfc79f  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfc7a7  89d1                    MOV ECX,EDX
00dfc7a9  e8928cffff              CALL 0x00df5440
00dfc7ae  84c0                    TEST AL,AL
00dfc7b0  0f84b2000000            JZ 0x00dfc868
00dfc7b6  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00dfc7bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfc7c0  4885f6                  TEST RSI,RSI
00dfc7c3  0f848d000000            JZ 0x00dfc856
00dfc7c9  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00dfc7d1  48837a5007              CMP qword ptr [RDX + 0x50],0x7
00dfc7d6  7531                    JNZ 0x00dfc809
00dfc7d8  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00dfc7dc  4181386d657373          CMP dword ptr [R8],0x7373656d
00dfc7e3  7524                    JNZ 0x00dfc809
00dfc7e5  66418178046167          CMP word ptr [R8 + 0x4],0x6761
00dfc7ec  751b                    JNZ 0x00dfc809
00dfc7ee  4180780665              CMP byte ptr [R8 + 0x6],0x65
00dfc7f3  7514                    JNZ 0x00dfc809
00dfc7f5  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00dfc7fd  0f1f00                  NOP dword ptr [RAX]
00dfc800  49f7c003000000          TEST R8,0x3
00dfc807  7574                    JNZ 0x00dfc87d
00dfc809  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00dfc811  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00dfc819  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfc821  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00dfc829  e8d28b0200              CALL 0x00e25400
00dfc82e  4885f6                  TEST RSI,RSI
00dfc831  0f8510090000            JNZ 0x00dfd147
00dfc837  84c0                    TEST AL,AL
00dfc839  0f8532050000            JNZ 0x00dfcd71
00dfc83f  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00dfc847  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00dfc84c  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00dfc854  eb27                    JMP 0x00dfc87d
00dfc856  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00dfc85e  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00dfc866  eb15                    JMP 0x00dfc87d
00dfc868  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00dfc870  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00dfc875  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00dfc87d  48837a5003              CMP qword ptr [RDX + 0x50],0x3
00dfc882  7517                    JNZ 0x00dfc89b
00dfc884  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00dfc888  66418139656e            CMP word ptr [R9],0x6e65
00dfc88e  750b                    JNZ 0x00dfc89b
00dfc890  4180790264              CMP byte ptr [R9 + 0x2],0x64
00dfc895  0f84550a0000            JZ 0x00dfd2f0
00dfc89b  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00dfc8a3  48ffc3                  INC RBX
00dfc8a6  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00dfc8ae  4839d9                  CMP RCX,RBX
00dfc8b1  720a                    JC 0x00dfc8bd
00dfc8b3  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00dfc8bb  eb2e                    JMP 0x00dfc8eb
00dfc8bd  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00dfc8c5  bf01000000              MOV EDI,0x1
00dfc8ca  488d350f4d1800          LEA RSI,[0xf815e0]
00dfc8d1  e80a8e65ff              CALL 0x004556e0
00dfc8d6  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00dfc8de  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00dfc8e3  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00dfc8eb  833deecc490100          CMP dword ptr [0x022995e0],0x0
00dfc8f2  7411                    JZ 0x00dfc905
00dfc8f4  e8c77367ff              CALL 0x00473cc0
00dfc8f9  498913                  MOV qword ptr [R11],RDX
00dfc8fc  488b7cd8f8              MOV RDI,qword ptr [RAX + RBX*0x8 + -0x8]
00dfc901  49897b08                MOV qword ptr [R11 + 0x8],RDI
00dfc905  488954d8f8              MOV qword ptr [RAX + RBX*0x8 + -0x8],RDX
00dfc90a  4883fb05                CMP RBX,0x5
00dfc90e  7f15                    JG 0x00dfc925
00dfc910  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00dfc915  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00dfc91d  0f1f00                  NOP dword ptr [RAX]
00dfc920  e93dfcffff              JMP 0x00dfc562
00dfc925  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00dfc92d  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00dfc935  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00dfc93d  488d055caf2900          LEA RAX,[0x10978a0]
00dfc944  e8375a61ff              CALL 0x00412380
00dfc949  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00dfc951  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00dfc959  488b11                  MOV RDX,qword ptr [RCX]
00dfc95c  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00dfc960  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00dfc964  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00dfc968  488d3d318d1100          LEA RDI,[0xf156a0]
00dfc96f  4989c0                  MOV R8,RAX
00dfc972  4889d8                  MOV RAX,RBX
00dfc975  4889f3                  MOV RBX,RSI
00dfc978  4889d1                  MOV RCX,RDX
00dfc97b  4c89c6                  MOV RSI,R8
00dfc97e  6690                    NOP
00dfc980  e87bea71ff              CALL 0x0051b400
00dfc985  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfc98d  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfc992  0f8495000000            JZ 0x00dfca2d
00dfc998  488b11                  MOV RDX,qword ptr [RCX]
00dfc99b  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfc99f  90                      NOP
00dfc9a0  4d85c0                  TEST R8,R8
00dfc9a3  7473                    JZ 0x00dfca18
00dfc9a5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfc9a9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfc9ad  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfc9b4  752a                    JNZ 0x00dfc9e0
00dfc9b6  4c8d0d03db1300          LEA R9,[0xf3a4c0]
00dfc9bd  0f1f00                  NOP dword ptr [RAX]
00dfc9c0  4d39c8                  CMP R8,R9
00dfc9c3  7509                    JNZ 0x00dfc9ce
00dfc9c5  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfc9c9  e9610f0000              JMP 0x00dfd92f
00dfc9ce  4c8d0d0bd61200          LEA R9,[0xf29fe0]
00dfc9d5  eb48                    JMP 0x00dfca1f
00dfc9e0  4181f976de990d          CMP R9D,0xd99de76
00dfc9e7  7526                    JNZ 0x00dfca0f
00dfc9e9  4c8d0df0d51200          LEA R9,[0xf29fe0]
00dfc9f0  4d39c8                  CMP R8,R9
00dfc9f3  752a                    JNZ 0x00dfca1f
00dfc9f5  4c8b02                  MOV R8,qword ptr [RDX]
00dfc9f8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfc9fc  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfca04  31c0                    XOR EAX,EAX
00dfca06  31db                    XOR EBX,EBX
00dfca08  31f6                    XOR ESI,ESI
00dfca0a  e9320f0000              JMP 0x00dfd941
00dfca0f  4c8d0dcad51200          LEA R9,[0xf29fe0]
00dfca16  eb07                    JMP 0x00dfca1f
00dfca18  4c8d0dc1d51200          LEA R9,[0xf29fe0]
00dfca1f  4c8d0d9ada1300          LEA R9,[0xf3a4c0]
00dfca26  31d2                    XOR EDX,EDX
00dfca28  e9020f0000              JMP 0x00dfd92f
00dfca2d  31c0                    XOR EAX,EAX
00dfca2f  84c0                    TEST AL,AL
00dfca31  0f849d000000            JZ 0x00dfcad4
00dfca37  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfca3c  0f1f4000                NOP dword ptr [RAX]
00dfca40  0f86df0e0000            JBE 0x00dfd925
00dfca46  488b11                  MOV RDX,qword ptr [RCX]
00dfca49  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfca4d  4d85c0                  TEST R8,R8
00dfca50  7471                    JZ 0x00dfcac3
00dfca52  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfca56  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfca5a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfca60  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfca67  7439                    JZ 0x00dfcaa2
00dfca69  4181f976de990d          CMP R9D,0xd99de76
00dfca70  7526                    JNZ 0x00dfca98
00dfca72  4c8d0d67d51200          LEA R9,[0xf29fe0]
00dfca79  4d39c8                  CMP R8,R9
00dfca7c  754c                    JNZ 0x00dfcaca
00dfca7e  4c8b02                  MOV R8,qword ptr [RDX]
00dfca81  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfca85  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfca8d  31c0                    XOR EAX,EAX
00dfca8f  31db                    XOR EBX,EBX
00dfca91  31f6                    XOR ESI,ESI
00dfca93  e9740c0000              JMP 0x00dfd70c
00dfca98  4c8d0d41d51200          LEA R9,[0xf29fe0]
00dfca9f  90                      NOP
00dfcaa0  eb28                    JMP 0x00dfcaca
00dfcaa2  4c8d0d17da1300          LEA R9,[0xf3a4c0]
00dfcaa9  4d39c8                  CMP R8,R9
00dfcaac  750c                    JNZ 0x00dfcaba
00dfcaae  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00dfcab2  488b12                  MOV RDX,qword ptr [RDX]
00dfcab5  e91c0c0000              JMP 0x00dfd6d6
00dfcaba  4c8d0d1fd51200          LEA R9,[0xf29fe0]
00dfcac1  eb07                    JMP 0x00dfcaca
00dfcac3  4c8d0d16d51200          LEA R9,[0xf29fe0]
00dfcaca  4531c0                  XOR R8D,R8D
00dfcacd  31d2                    XOR EDX,EDX
00dfcacf  e9020c0000              JMP 0x00dfd6d6
00dfcad4  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfcad9  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfcae1  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfcae6  0f86e00b0000            JBE 0x00dfd6cc
00dfcaec  4889442460              MOV qword ptr [RSP + 0x60],RAX
00dfcaf1  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00dfcaf9  4c8b01                  MOV R8,qword ptr [RCX]
00dfcafc  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00dfcb00  4d85c9                  TEST R9,R9
00dfcb03  7467                    JZ 0x00dfcb6c
00dfcb05  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00dfcb09  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00dfcb0d  4181fab8cd7807          CMP R10D,0x778cdb8
00dfcb14  7438                    JZ 0x00dfcb4e
00dfcb16  4181fa76de990d          CMP R10D,0xd99de76
00dfcb1d  7526                    JNZ 0x00dfcb45
00dfcb1f  4c8d15bad41200          LEA R10,[0xf29fe0]
00dfcb26  4d39d1                  CMP R9,R10
00dfcb29  7548                    JNZ 0x00dfcb73
00dfcb2b  4d8b08                  MOV R9,qword ptr [R8]
00dfcb2e  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00dfcb32  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00dfcb3a  31db                    XOR EBX,EBX
00dfcb3c  31f6                    XOR ESI,ESI
00dfcb3e  31ff                    XOR EDI,EDI
00dfcb40  e971090000              JMP 0x00dfd4b6
00dfcb45  4c8d1594d41200          LEA R10,[0xf29fe0]
00dfcb4c  eb25                    JMP 0x00dfcb73
00dfcb4e  488d1d6bd91300          LEA RBX,[0xf3a4c0]
00dfcb55  4939d9                  CMP R9,RBX
00dfcb58  7509                    JNZ 0x00dfcb63
00dfcb5a  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00dfcb5e  498b38                  MOV RDI,qword ptr [R8]
00dfcb61  eb14                    JMP 0x00dfcb77
00dfcb63  4c8d1576d41200          LEA R10,[0xf29fe0]
00dfcb6a  eb07                    JMP 0x00dfcb73
00dfcb6c  4c8d156dd41200          LEA R10,[0xf29fe0]
00dfcb73  31f6                    XOR ESI,ESI
00dfcb75  31ff                    XOR EDI,EDI
00dfcb77  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00dfcb7f  4889bc2488010000        MOV qword ptr [RSP + 0x188],RDI
00dfcb87  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00dfcb90  440f11bc24a8020000      MOVUPS xmmword ptr [RSP + 0x2a8],XMM15
00dfcb99  440f11bc24b8020000      MOVUPS xmmword ptr [RSP + 0x2b8],XMM15
00dfcba2  440f11bc24c8020000      MOVUPS xmmword ptr [RSP + 0x2c8],XMM15
00dfcbab  440f11bc24d8020000      MOVUPS xmmword ptr [RSP + 0x2d8],XMM15
00dfcbb4  488d05c5f41500          LEA RAX,[0xf5c080]
00dfcbbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfcbc0  e8bb5761ff              CALL 0x00412380
00dfcbc5  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00dfcbcd  48894808                MOV qword ptr [RAX + 0x8],RCX
00dfcbd1  833d08ca490100          CMP dword ptr [0x022995e0],0x0
00dfcbd8  750a                    JNZ 0x00dfcbe4
00dfcbda  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00dfcbe2  eb10                    JMP 0x00dfcbf4
00dfcbe4  e8b77067ff              CALL 0x00473ca0
00dfcbe9  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00dfcbf1  498913                  MOV qword ptr [R11],RDX
00dfcbf4  488910                  MOV qword ptr [RAX],RDX
00dfcbf7  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00dfcbff  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00dfcc04  0f869b080000            JBE 0x00dfd4a5
00dfcc0a  488b0a                  MOV RCX,qword ptr [RDX]
00dfcc0d  488b5168                MOV RDX,qword ptr [RCX + 0x68]
00dfcc11  488b4960                MOV RCX,qword ptr [RCX + 0x60]
00dfcc15  48895018                MOV qword ptr [RAX + 0x18],RDX
00dfcc19  833dc0c9490100          CMP dword ptr [0x022995e0],0x0
00dfcc20  7408                    JZ 0x00dfcc2a
00dfcc22  e8797067ff              CALL 0x00473ca0
00dfcc27  49890b                  MOV qword ptr [R11],RCX
00dfcc2a  48894810                MOV qword ptr [RAX + 0x10],RCX
00dfcc2e  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00dfcc36  48c78424b802000001000000  MOV qword ptr [RSP + 0x2b8],0x1
00dfcc42  48c78424c002000001000000  MOV qword ptr [RSP + 0x2c0],0x1
00dfcc4e  488d0dcd702f00          LEA RCX,[0x10f3d22]
00dfcc55  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00dfcc5d  48c78424d002000007000000  MOV qword ptr [RSP + 0x2d0],0x7
00dfcc69  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00dfcc71  48c78424e002000007000000  MOV qword ptr [RSP + 0x2e0],0x7
00dfcc7d  488d059c532400          LEA RAX,[0x1042020]
00dfcc84  488d9c24a0020000        LEA RBX,[RSP + 0x2a0]
00dfcc8c  e82f2e61ff              CALL 0x0040fac0
00dfcc91  4889c3                  MOV RBX,RAX
00dfcc94  488d0585532400          LEA RAX,[0x1042020]
00dfcc9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfcca0  e8bb4f72ff              CALL 0x00521c60
00dfcca5  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00dfccaa  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00dfccaf  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00dfccb7  488d0562932600          LEA RAX,[0x1066020]
00dfccbe  6690                    NOP
00dfccc0  e8bb5661ff              CALL 0x00412380
00dfccc5  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00dfccca  48894838                MOV qword ptr [RAX + 0x38],RCX
00dfccce  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00dfccd3  48894840                MOV qword ptr [RAX + 0x40],RCX
00dfccd7  833d02c9490100          CMP dword ptr [0x022995e0],0x0
00dfccde  6690                    NOP
00dfcce0  750a                    JNZ 0x00dfccec
00dfcce2  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00dfccea  eb10                    JMP 0x00dfccfc
00dfccec  e8af6f67ff              CALL 0x00473ca0
00dfccf1  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00dfccf9  498913                  MOV qword ptr [R11],RDX
00dfccfc  48895030                MOV qword ptr [RAX + 0x30],RDX
00dfcd00  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00dfcd08  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00dfcd0c  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00dfcd14  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00dfcd1c  4889c7                  MOV RDI,RAX
00dfcd1f  4889f0                  MOV RAX,RSI
00dfcd22  e8b941f3ff              CALL 0x00d30ee0
00dfcd27  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00dfcd2f  48ffc9                  DEC RCX
00dfcd32  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00dfcd3a  4883c008                ADD RAX,0x8
00dfcd3e  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00dfcd46  48ffcb                  DEC RBX
00dfcd49  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00dfcd4e  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00dfcd56  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00dfcd5b  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00dfcd63  e9faf7ffff              JMP 0x00dfc562
00dfcd68  4881c4d8030000          ADD RSP,0x3d8
00dfcd6f  5d                      POP RBP
00dfcd70  c3                      RET
00dfcd71  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfcd79  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfcd81  e83aa7f1ff              CALL 0x00d174c0
00dfcd86  84c0                    TEST AL,AL
00dfcd88  0f857e010000            JNZ 0x00dfcf0c
00dfcd8e  31c0                    XOR EAX,EAX
00dfcd90  bb0a000000              MOV EBX,0xa
00dfcd95  e8c60369ff              CALL 0x0048d160
00dfcd9a  e8812f61ff              CALL 0x0040fd20
00dfcd9f  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfcda7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfcdae  488d1d43322f00          LEA RBX,[0x10efff8]
00dfcdb5  488d3d04d71300          LEA RDI,[0xf3a4c0]
00dfcdbc  4889c6                  MOV RSI,RAX
00dfcdbf  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfcdc7  b906000000              MOV ECX,0x6
00dfcdcc  ffd2                    CALL RDX
00dfcdce  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00dfcdd6  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dfcddb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfcde0  e83b2f61ff              CALL 0x0040fd20
00dfcde5  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfcded  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfcdf4  488d1dd6202f00          LEA RBX,[0x10eeed1]
00dfcdfb  488d3dbed61300          LEA RDI,[0xf3a4c0]
00dfce02  4889c6                  MOV RSI,RAX
00dfce05  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfce0d  b905000000              MOV ECX,0x5
00dfce12  ffd2                    CALL RDX
00dfce14  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00dfce1c  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00dfce21  e8fa2e61ff              CALL 0x0040fd20
00dfce26  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfce2e  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfce35  488d1d0b9b2f00          LEA RBX,[0x10f6947]
00dfce3c  488d3d7dd61300          LEA RDI,[0xf3a4c0]
00dfce43  4889c6                  MOV RSI,RAX
00dfce46  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfce4e  b909000000              MOV ECX,0x9
00dfce53  ffd2                    CALL RDX
00dfce55  488bbc24e8030000        MOV RDI,qword ptr [RSP + 0x3e8]
00dfce5d  488bb424f0030000        MOV RSI,qword ptr [RSP + 0x3f0]
00dfce65  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00dfce6d  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00dfce75  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfce7d  4c8b842478010000        MOV R8,qword ptr [RSP + 0x178]
00dfce85  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00dfce8a  e8f1850200              CALL 0x00e25480
00dfce8f  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfce97  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfce9f  90                      NOP
00dfcea0  e8bbeaf1ff              CALL 0x00d1b960
00dfcea5  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfcead  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00dfceb5  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfcebd  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00dfcec5  e8b6c40100              CALL 0x00e19380
00dfceca  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00dfced3  e8482e61ff              CALL 0x0040fd20
00dfced8  488d0de1d51300          LEA RCX,[0xf3a4c0]
00dfcedf  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00dfcee7  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00dfceef  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfcef7  488d9c2450020000        LEA RBX,[RSP + 0x250]
00dfceff  bf01000000              MOV EDI,0x1
00dfcf04  4889f9                  MOV RCX,RDI
00dfcf07  e8347acdff              CALL 0x00ad4940
00dfcf0c  e82fa7f4ff              CALL 0x00d47640
00dfcf11  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00dfcf19  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00dfcf21  440f11bc2430030000      MOVUPS xmmword ptr [RSP + 0x330],XMM15
00dfcf2a  440f11bc2438030000      MOVUPS xmmword ptr [RSP + 0x338],XMM15
00dfcf33  440f11bc2448030000      MOVUPS xmmword ptr [RSP + 0x348],XMM15
00dfcf3c  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00dfcf45  440f11bc2468030000      MOVUPS xmmword ptr [RSP + 0x368],XMM15
00dfcf4e  488d052bf11500          LEA RAX,[0xf5c080]
00dfcf55  e8265461ff              CALL 0x00412380
00dfcf5a  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00dfcf62  48894808                MOV qword ptr [RAX + 0x8],RCX
00dfcf66  833d73c6490100          CMP dword ptr [0x022995e0],0x0
00dfcf6d  750a                    JNZ 0x00dfcf79
00dfcf6f  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00dfcf77  eb10                    JMP 0x00dfcf89
00dfcf79  e8226d67ff              CALL 0x00473ca0
00dfcf7e  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00dfcf86  498913                  MOV qword ptr [R11],RDX
00dfcf89  488910                  MOV qword ptr [RAX],RDX
00dfcf8c  48c740180e000000        MOV qword ptr [RAX + 0x18],0xe
00dfcf94  488d0df0ed2f00          LEA RCX,[0x10fbd8b]
00dfcf9b  48894810                MOV qword ptr [RAX + 0x10],RCX
00dfcf9f  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00dfcfa7  48c784244803000001000000  MOV qword ptr [RSP + 0x348],0x1
00dfcfb3  48c784245003000001000000  MOV qword ptr [RSP + 0x350],0x1
00dfcfbf  488d0d5c6d2f00          LEA RCX,[0x10f3d22]
00dfcfc6  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00dfcfce  48c784246003000007000000  MOV qword ptr [RSP + 0x360],0x7
00dfcfda  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00dfcfe2  48c784247003000007000000  MOV qword ptr [RSP + 0x370],0x7
00dfcfee  488d052b502400          LEA RAX,[0x1042020]
00dfcff5  488d9c2430030000        LEA RBX,[RSP + 0x330]
00dfcffd  0f1f00                  NOP dword ptr [RAX]
00dfd000  e8bb2a61ff              CALL 0x0040fac0
00dfd005  4889c3                  MOV RBX,RAX
00dfd008  488d0511502400          LEA RAX,[0x1042020]
00dfd00f  e84c4c72ff              CALL 0x00521c60
00dfd014  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00dfd019  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00dfd01e  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00dfd026  488d05f38f2600          LEA RAX,[0x1066020]
00dfd02d  e84e5361ff              CALL 0x00412380
00dfd032  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00dfd037  48894838                MOV qword ptr [RAX + 0x38],RCX
00dfd03b  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00dfd040  48894840                MOV qword ptr [RAX + 0x40],RCX
00dfd044  833d95c5490100          CMP dword ptr [0x022995e0],0x0
00dfd04b  750a                    JNZ 0x00dfd057
00dfd04d  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00dfd055  eb10                    JMP 0x00dfd067
00dfd057  e8446c67ff              CALL 0x00473ca0
00dfd05c  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00dfd064  498913                  MOV qword ptr [R11],RDX
00dfd067  48895030                MOV qword ptr [RAX + 0x30],RDX
00dfd06b  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00dfd073  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00dfd077  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00dfd07f  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00dfd087  4889c7                  MOV RDI,RAX
00dfd08a  4889d0                  MOV RAX,RDX
00dfd08d  e84e3ef3ff              CALL 0x00d30ee0
00dfd092  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfd09a  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfd0a2  e8b9e8f1ff              CALL 0x00d1b960
00dfd0a7  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfd0af  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00dfd0b8  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00dfd0c1  488d15f8d31300          LEA RDX,[0xf3a4c0]
00dfd0c8  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00dfd0d0  488d35796dcf00          LEA RSI,[0x1af3e50]
00dfd0d7  4889b42488020000        MOV qword ptr [RSP + 0x288],RSI
00dfd0df  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00dfd0e7  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfd0ec  488bbc2480010000        MOV RDI,qword ptr [RSP + 0x180]
00dfd0f4  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00dfd0fc  31c0                    XOR EAX,EAX
00dfd0fe  6690                    NOP
00dfd100  e87bc365ff              CALL 0x00459480
00dfd105  e8162c61ff              CALL 0x0040fd20
00dfd10a  488d15afd31300          LEA RDX,[0xf3a4c0]
00dfd111  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00dfd119  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00dfd121  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfd129  488d9c2480020000        LEA RBX,[RSP + 0x280]
00dfd131  b902000000              MOV ECX,0x2
00dfd136  4889cf                  MOV RDI,RCX
00dfd139  e80278cdff              CALL 0x00ad4940
00dfd13e  4881c4d8030000          ADD RSP,0x3d8
00dfd145  5d                      POP RBP
00dfd146  c3                      RET
00dfd147  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00dfd14f  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfd157  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfd15f  90                      NOP
00dfd160  e85ba3f1ff              CALL 0x00d174c0
00dfd165  84c0                    TEST AL,AL
00dfd167  0f857a010000            JNZ 0x00dfd2e7
00dfd16d  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00dfd175  bb0a000000              MOV EBX,0xa
00dfd17a  e8e1ff68ff              CALL 0x0048d160
00dfd17f  90                      NOP
00dfd180  e89b2b61ff              CALL 0x0040fd20
00dfd185  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd18d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd194  488d1d5d2e2f00          LEA RBX,[0x10efff8]
00dfd19b  488d3d1ed31300          LEA RDI,[0xf3a4c0]
00dfd1a2  4889c6                  MOV RSI,RAX
00dfd1a5  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd1ad  b906000000              MOV ECX,0x6
00dfd1b2  ffd2                    CALL RDX
00dfd1b4  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd1bc  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd1c3  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd1cb  488d1d17982f00          LEA RBX,[0x10f69e9]
00dfd1d2  488d3d67d41300          LEA RDI,[0xf3a640]
00dfd1d9  488d35683fcf00          LEA RSI,[0x1af1148]
00dfd1e0  b909000000              MOV ECX,0x9
00dfd1e5  ffd2                    CALL RDX
00dfd1e7  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00dfd1ef  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dfd1f4  e8272b61ff              CALL 0x0040fd20
00dfd1f9  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd201  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd208  488d1dc21c2f00          LEA RBX,[0x10eeed1]
00dfd20f  488d3daad21300          LEA RDI,[0xf3a4c0]
00dfd216  4889c6                  MOV RSI,RAX
00dfd219  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd221  b905000000              MOV ECX,0x5
00dfd226  ffd2                    CALL RDX
00dfd228  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00dfd230  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00dfd235  e8e62a61ff              CALL 0x0040fd20
00dfd23a  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd242  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd249  488d1df7962f00          LEA RBX,[0x10f6947]
00dfd250  488d3d69d21300          LEA RDI,[0xf3a4c0]
00dfd257  4889c6                  MOV RSI,RAX
00dfd25a  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd262  b909000000              MOV ECX,0x9
00dfd267  ffd2                    CALL RDX
00dfd269  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfd271  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfd279  e8e2e6f1ff              CALL 0x00d1b960
00dfd27e  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfd286  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00dfd28e  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfd296  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00dfd29e  6690                    NOP
00dfd2a0  e8dbc00100              CALL 0x00e19380
00dfd2a5  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00dfd2ae  e86d2a61ff              CALL 0x0040fd20
00dfd2b3  488d0d06d21300          LEA RCX,[0xf3a4c0]
00dfd2ba  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00dfd2c2  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00dfd2ca  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfd2d2  488d9c2450020000        LEA RBX,[RSP + 0x250]
00dfd2da  b901000000              MOV ECX,0x1
00dfd2df  4889cf                  MOV RDI,RCX
00dfd2e2  e85976cdff              CALL 0x00ad4940
00dfd2e7  4881c4d8030000          ADD RSP,0x3d8
00dfd2ee  5d                      POP RBP
00dfd2ef  c3                      RET
00dfd2f0  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfd2f8  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfd300  e8bba1f1ff              CALL 0x00d174c0
00dfd305  84c0                    TEST AL,AL
00dfd307  0f857f010000            JNZ 0x00dfd48c
00dfd30d  31c0                    XOR EAX,EAX
00dfd30f  bb0a000000              MOV EBX,0xa
00dfd314  e847fe68ff              CALL 0x0048d160
00dfd319  e8022a61ff              CALL 0x0040fd20
00dfd31e  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd326  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd32d  488d1dc42c2f00          LEA RBX,[0x10efff8]
00dfd334  488d3d85d11300          LEA RDI,[0xf3a4c0]
00dfd33b  4889c6                  MOV RSI,RAX
00dfd33e  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd346  b906000000              MOV ECX,0x6
00dfd34b  ffd2                    CALL RDX
00dfd34d  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00dfd355  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dfd35a  e8c12961ff              CALL 0x0040fd20
00dfd35f  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd367  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd36e  488d1d5c1b2f00          LEA RBX,[0x10eeed1]
00dfd375  488d3d44d11300          LEA RDI,[0xf3a4c0]
00dfd37c  4889c6                  MOV RSI,RAX
00dfd37f  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd387  b905000000              MOV ECX,0x5
00dfd38c  ffd2                    CALL RDX
00dfd38e  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00dfd396  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00dfd39b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfd3a0  e87b2961ff              CALL 0x0040fd20
00dfd3a5  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00dfd3ad  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfd3b4  488d1d8c952f00          LEA RBX,[0x10f6947]
00dfd3bb  488d3dfed01300          LEA RDI,[0xf3a4c0]
00dfd3c2  4889c6                  MOV RSI,RAX
00dfd3c5  488b842438040000        MOV RAX,qword ptr [RSP + 0x438]
00dfd3cd  b909000000              MOV ECX,0x9
00dfd3d2  ffd2                    CALL RDX
00dfd3d4  488bbc24e8030000        MOV RDI,qword ptr [RSP + 0x3e8]
00dfd3dc  488bb424f0030000        MOV RSI,qword ptr [RSP + 0x3f0]
00dfd3e4  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00dfd3ec  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00dfd3f4  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfd3fc  4c8b842478010000        MOV R8,qword ptr [RSP + 0x178]
00dfd404  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00dfd409  e872800200              CALL 0x00e25480
00dfd40e  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfd416  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfd41e  6690                    NOP
00dfd420  e83be5f1ff              CALL 0x00d1b960
00dfd425  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfd42d  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00dfd435  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00dfd43d  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00dfd445  e836bf0100              CALL 0x00e19380
00dfd44a  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00dfd453  e8c82861ff              CALL 0x0040fd20
00dfd458  488d0d61d01300          LEA RCX,[0xf3a4c0]
00dfd45f  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00dfd467  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00dfd46f  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfd477  488d9c2450020000        LEA RBX,[RSP + 0x250]
00dfd47f  bf01000000              MOV EDI,0x1
00dfd484  4889f9                  MOV RCX,RDI
00dfd487  e8b474cdff              CALL 0x00ad4940
00dfd48c  31c0                    XOR EAX,EAX
00dfd48e  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfd493  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfd49b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfd4a0  e903070000              JMP 0x00dfdba8
00dfd4a5  31c0                    XOR EAX,EAX
00dfd4a7  4889c1                  MOV RCX,RAX
00dfd4aa  e8b16b67ff              CALL 0x00474060
00dfd4af  4983c110                ADD R9,0x10
00dfd4b3  48ffc3                  INC RBX
00dfd4b6  4c39c3                  CMP RBX,R8
00dfd4b9  0f8db8f6ffff            JGE 0x00dfcb77
00dfd4bf  4d8b19                  MOV R11,qword ptr [R9]
00dfd4c2  4d85db                  TEST R11,R11
00dfd4c5  0f841a010000            JZ 0x00dfd5e5
00dfd4cb  4c898c2400020000        MOV qword ptr [RSP + 0x200],R9
00dfd4d3  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00dfd4db  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00dfd4df  4d8b6908                MOV R13,qword ptr [R9 + 0x8]
00dfd4e3  4181fcb8cd7807          CMP R12D,0x778cdb8
00dfd4ea  7579                    JNZ 0x00dfd565
00dfd4ec  4c8d25cdcf1300          LEA R12,[0xf3a4c0]
00dfd4f3  4d39e3                  CMP R11,R12
00dfd4f6  7561                    JNZ 0x00dfd559
00dfd4f8  498b5500                MOV RDX,qword ptr [R13]
00dfd4fc  4d8b4508                MOV R8,qword ptr [R13 + 0x8]
00dfd500  31c0                    XOR EAX,EAX
00dfd502  4889fb                  MOV RBX,RDI
00dfd505  4889f1                  MOV RCX,RSI
00dfd508  4889d7                  MOV RDI,RDX
00dfd50b  4c89c6                  MOV RSI,R8
00dfd50e  e86dbf65ff              CALL 0x00459480
00dfd513  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfd51b  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfd523  4c8b842430010000        MOV R8,qword ptr [RSP + 0x130]
00dfd52b  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00dfd533  4c8d15a6ca1200          LEA R10,[0xf29fe0]
00dfd53a  4c8d25bff21800          LEA R12,[0xf8c800]
00dfd541  4889de                  MOV RSI,RBX
00dfd544  4889c7                  MOV RDI,RAX
00dfd547  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfd54c  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00dfd554  e956ffffff              JMP 0x00dfd4af
00dfd559  4c8d25a0f21800          LEA R12,[0xf8c800]
00dfd560  e94affffff              JMP 0x00dfd4af
00dfd565  4181fca495a138          CMP R12D,0x38a195a4
00dfd56c  756a                    JNZ 0x00dfd5d8
00dfd56e  4c8d258bf21800          LEA R12,[0xf8c800]
00dfd575  4d39e3                  CMP R11,R12
00dfd578  0f8531ffffff            JNZ 0x00dfd4af
00dfd57e  4889b42410010000        MOV qword ptr [RSP + 0x110],RSI
00dfd586  4889bc24f8010000        MOV qword ptr [RSP + 0x1f8],RDI
00dfd58e  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfd596  488d7fe0                LEA RDI,[RDI + -0x20]
00dfd59a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfd5a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfd5a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfd5aa  e8dc6d67ff              CALL 0x0047438b
00dfd5af  488b6d00                MOV RBP,qword ptr [RBP]
00dfd5b3  4c89e0                  MOV RAX,R12
00dfd5b6  4c89eb                  MOV RBX,R13
00dfd5b9  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfd5c1  e8fa6b61ff              CALL 0x004141c0
00dfd5c6  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfd5ce  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00dfd5d6  eb46                    JMP 0x00dfd61e
00dfd5d8  4c8d2521f21800          LEA R12,[0xf8c800]
00dfd5df  90                      NOP
00dfd5e0  e9cafeffff              JMP 0x00dfd4af
00dfd5e5  4c8d2514f21800          LEA R12,[0xf8c800]
00dfd5ec  e9befeffff              JMP 0x00dfd4af
00dfd5f1  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00dfd5f9  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00dfd601  488d842478030000        LEA RAX,[RSP + 0x378]
00dfd609  e8526e61ff              CALL 0x00414460
00dfd60e  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00dfd616  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00dfd61e  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfd627  745d                    JZ 0x00dfd686
00dfd629  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfd631  4c8b02                  MOV R8,qword ptr [RDX]
00dfd634  4d85c0                  TEST R8,R8
00dfd637  7442                    JZ 0x00dfd67b
00dfd639  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfd641  7526                    JNZ 0x00dfd669
00dfd643  4c8d0d76ce1300          LEA R9,[0xf3a4c0]
00dfd64a  4d39c8                  CMP R8,R9
00dfd64d  7521                    JNZ 0x00dfd670
00dfd64f  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfd653  488b3a                  MOV RDI,qword ptr [RDX]
00dfd656  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfd65a  4889cb                  MOV RBX,RCX
00dfd65d  4889c1                  MOV RCX,RAX
00dfd660  31c0                    XOR EAX,EAX
00dfd662  e819be65ff              CALL 0x00459480
00dfd667  eb88                    JMP 0x00dfd5f1
00dfd669  4c8d0d50ce1300          LEA R9,[0xf3a4c0]
00dfd670  4889c3                  MOV RBX,RAX
00dfd673  4889c8                  MOV RAX,RCX
00dfd676  e976ffffff              JMP 0x00dfd5f1
00dfd67b  4889c3                  MOV RBX,RAX
00dfd67e  4889c8                  MOV RAX,RCX
00dfd681  e96bffffff              JMP 0x00dfd5f1
00dfd686  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfd68e  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00dfd696  4c8b842430010000        MOV R8,qword ptr [RSP + 0x130]
00dfd69e  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00dfd6a6  4c8d1533c91200          LEA R10,[0xf29fe0]
00dfd6ad  4c8d254cf11800          LEA R12,[0xf8c800]
00dfd6b4  4889c6                  MOV RSI,RAX
00dfd6b7  4889cf                  MOV RDI,RCX
00dfd6ba  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfd6bf  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfd6c7  e9e3fdffff              JMP 0x00dfd4af
00dfd6cc  31c0                    XOR EAX,EAX
00dfd6ce  4889c1                  MOV RCX,RAX
00dfd6d1  e88a6967ff              CALL 0x00474060
00dfd6d6  31c0                    XOR EAX,EAX
00dfd6d8  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00dfd6e0  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfd6e5  4889d7                  MOV RDI,RDX
00dfd6e8  4c89c6                  MOV RSI,R8
00dfd6eb  e890bd65ff              CALL 0x00459480
00dfd6f0  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfd6f8  4889c2                  MOV RDX,RAX
00dfd6fb  4889d8                  MOV RAX,RBX
00dfd6fe  6690                    NOP
00dfd700  e9dcf3ffff              JMP 0x00dfcae1
00dfd705  4983c010                ADD R8,0x10
00dfd709  48ffc0                  INC RAX
00dfd70c  4839d0                  CMP RAX,RDX
00dfd70f  0f8d21010000            JGE 0x00dfd836
00dfd715  4d8b10                  MOV R10,qword ptr [R8]
00dfd718  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dfd720  4d85d2                  TEST R10,R10
00dfd723  0f8401010000            JZ 0x00dfd82a
00dfd729  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfd731  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfd739  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfd73d  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfd741  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfd748  7567                    JNZ 0x00dfd7b1
00dfd74a  4c8d1d6fcd1300          LEA R11,[0xf3a4c0]
00dfd751  4d39da                  CMP R10,R11
00dfd754  754f                    JNZ 0x00dfd7a5
00dfd756  498b3c24                MOV RDI,qword ptr [R12]
00dfd75a  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfd75f  31c0                    XOR EAX,EAX
00dfd761  4889d9                  MOV RCX,RBX
00dfd764  4889f3                  MOV RBX,RSI
00dfd767  4889d6                  MOV RSI,RDX
00dfd76a  e811bd65ff              CALL 0x00459480
00dfd76f  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfd777  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfd77f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfd787  4c8d0d52c81200          LEA R9,[0xf29fe0]
00dfd78e  4c8d1d6bf01800          LEA R11,[0xf8c800]
00dfd795  4889c6                  MOV RSI,RAX
00dfd798  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfd7a0  e960ffffff              JMP 0x00dfd705
00dfd7a5  4c8d1d54f01800          LEA R11,[0xf8c800]
00dfd7ac  e954ffffff              JMP 0x00dfd705
00dfd7b1  4181fba495a138          CMP R11D,0x38a195a4
00dfd7b8  7564                    JNZ 0x00dfd81e
00dfd7ba  4c8d1d3ff01800          LEA R11,[0xf8c800]
00dfd7c1  4d39da                  CMP R10,R11
00dfd7c4  0f853bffffff            JNZ 0x00dfd705
00dfd7ca  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00dfd7d2  4889b42490010000        MOV qword ptr [RSP + 0x190],RSI
00dfd7da  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfd7e2  488d7fe0                LEA RDI,[RDI + -0x20]
00dfd7e6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfd7eb  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfd7f0  e8966b67ff              CALL 0x0047438b
00dfd7f5  488b6d00                MOV RBP,qword ptr [RBP]
00dfd7f9  4c89d8                  MOV RAX,R11
00dfd7fc  4c89e3                  MOV RBX,R12
00dfd7ff  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfd807  e8b46961ff              CALL 0x004141c0
00dfd80c  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00dfd814  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00dfd81c  eb57                    JMP 0x00dfd875
00dfd81e  4c8d1ddbef1800          LEA R11,[0xf8c800]
00dfd825  e9dbfeffff              JMP 0x00dfd705
00dfd82a  4c8d1dcfef1800          LEA R11,[0xf8c800]
00dfd831  e9cffeffff              JMP 0x00dfd705
00dfd836  4989d8                  MOV R8,RBX
00dfd839  4889f2                  MOV RDX,RSI
00dfd83c  0f1f4000                NOP dword ptr [RAX]
00dfd840  e991feffff              JMP 0x00dfd6d6
00dfd845  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfd84d  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfd855  488d842478030000        LEA RAX,[RSP + 0x378]
00dfd85d  0f1f00                  NOP dword ptr [RAX]
00dfd860  e8fb6b61ff              CALL 0x00414460
00dfd865  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfd86d  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfd875  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfd87e  6690                    NOP
00dfd880  7465                    JZ 0x00dfd8e7
00dfd882  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfd88a  4c8b02                  MOV R8,qword ptr [RDX]
00dfd88d  4d85c0                  TEST R8,R8
00dfd890  744a                    JZ 0x00dfd8dc
00dfd892  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfd89a  752e                    JNZ 0x00dfd8ca
00dfd89c  4c8d0d1dcc1300          LEA R9,[0xf3a4c0]
00dfd8a3  4d39c8                  CMP R8,R9
00dfd8a6  7529                    JNZ 0x00dfd8d1
00dfd8a8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfd8ac  488b3a                  MOV RDI,qword ptr [RDX]
00dfd8af  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfd8b3  4889cb                  MOV RBX,RCX
00dfd8b6  4889c1                  MOV RCX,RAX
00dfd8b9  31c0                    XOR EAX,EAX
00dfd8bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfd8c0  e8bbbb65ff              CALL 0x00459480
00dfd8c5  e97bffffff              JMP 0x00dfd845
00dfd8ca  4c8d0defcb1300          LEA R9,[0xf3a4c0]
00dfd8d1  4889c3                  MOV RBX,RAX
00dfd8d4  4889c8                  MOV RAX,RCX
00dfd8d7  e969ffffff              JMP 0x00dfd845
00dfd8dc  4889c3                  MOV RBX,RAX
00dfd8df  4889c8                  MOV RAX,RCX
00dfd8e2  e95effffff              JMP 0x00dfd845
00dfd8e7  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfd8ef  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfd8f7  4c8d0de2c61200          LEA R9,[0xf29fe0]
00dfd8fe  4c8d1dfbee1800          LEA R11,[0xf8c800]
00dfd905  4889c3                  MOV RBX,RAX
00dfd908  4889ce                  MOV RSI,RCX
00dfd90b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfd913  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfd91b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfd920  e9e0fdffff              JMP 0x00dfd705
00dfd925  31c0                    XOR EAX,EAX
00dfd927  4889c1                  MOV RCX,RAX
00dfd92a  e8316767ff              CALL 0x00474060
00dfd92f  4885d2                  TEST RDX,RDX
00dfd932  0f95c0                  SETNZ AL
00dfd935  e9f5f0ffff              JMP 0x00dfca2f
00dfd93a  4983c010                ADD R8,0x10
00dfd93e  48ffc0                  INC RAX
00dfd941  4839d0                  CMP RAX,RDX
00dfd944  0f8d27010000            JGE 0x00dfda71
00dfd94a  4d8b10                  MOV R10,qword ptr [R8]
00dfd94d  4d85d2                  TEST R10,R10
00dfd950  0f840f010000            JZ 0x00dfda65
00dfd956  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfd95e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfd966  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfd96a  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfd96e  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfd975  756e                    JNZ 0x00dfd9e5
00dfd977  4c8d1d42cb1300          LEA R11,[0xf3a4c0]
00dfd97e  6690                    NOP
00dfd980  4d39da                  CMP R10,R11
00dfd983  754f                    JNZ 0x00dfd9d4
00dfd985  498b3c24                MOV RDI,qword ptr [R12]
00dfd989  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfd98e  31c0                    XOR EAX,EAX
00dfd990  4889d9                  MOV RCX,RBX
00dfd993  4889f3                  MOV RBX,RSI
00dfd996  4889d6                  MOV RSI,RDX
00dfd999  e8e2ba65ff              CALL 0x00459480
00dfd99e  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfd9a6  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfd9ae  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfd9b6  4c8d0d23c61200          LEA R9,[0xf29fe0]
00dfd9bd  4c8d1d3cee1800          LEA R11,[0xf8c800]
00dfd9c4  4889c6                  MOV RSI,RAX
00dfd9c7  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfd9cf  e966ffffff              JMP 0x00dfd93a
00dfd9d4  4c8d1d25ee1800          LEA R11,[0xf8c800]
00dfd9db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfd9e0  e955ffffff              JMP 0x00dfd93a
00dfd9e5  4181fba495a138          CMP R11D,0x38a195a4
00dfd9ec  756a                    JNZ 0x00dfda58
00dfd9ee  4c8d1d0bee1800          LEA R11,[0xf8c800]
00dfd9f5  4d39da                  CMP R10,R11
00dfd9f8  0f853cffffff            JNZ 0x00dfd93a
00dfd9fe  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00dfda06  4889b42498010000        MOV qword ptr [RSP + 0x198],RSI
00dfda0e  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfda16  488d7fe0                LEA RDI,[RDI + -0x20]
00dfda1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfda20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfda25  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfda2a  e85c6967ff              CALL 0x0047438b
00dfda2f  488b6d00                MOV RBP,qword ptr [RBP]
00dfda33  4c89d8                  MOV RAX,R11
00dfda36  4c89e3                  MOV RBX,R12
00dfda39  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfda41  e87a6761ff              CALL 0x004141c0
00dfda46  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00dfda4e  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00dfda56  eb5d                    JMP 0x00dfdab5
00dfda58  4c8d1da1ed1800          LEA R11,[0xf8c800]
00dfda5f  90                      NOP
00dfda60  e9d5feffff              JMP 0x00dfd93a
00dfda65  4c8d1d94ed1800          LEA R11,[0xf8c800]
00dfda6c  e9c9feffff              JMP 0x00dfd93a
00dfda71  4c8d0d48ca1300          LEA R9,[0xf3a4c0]
00dfda78  4889da                  MOV RDX,RBX
00dfda7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfda80  e9aafeffff              JMP 0x00dfd92f
00dfda85  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfda8d  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfda95  488d842478030000        LEA RAX,[RSP + 0x378]
00dfda9d  0f1f00                  NOP dword ptr [RAX]
00dfdaa0  e8bb6961ff              CALL 0x00414460
00dfdaa5  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfdaad  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfdab5  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfdabe  6690                    NOP
00dfdac0  7465                    JZ 0x00dfdb27
00dfdac2  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfdaca  4c8b02                  MOV R8,qword ptr [RDX]
00dfdacd  4d85c0                  TEST R8,R8
00dfdad0  744a                    JZ 0x00dfdb1c
00dfdad2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfdada  752e                    JNZ 0x00dfdb0a
00dfdadc  4c8d0dddc91300          LEA R9,[0xf3a4c0]
00dfdae3  4d39c8                  CMP R8,R9
00dfdae6  7529                    JNZ 0x00dfdb11
00dfdae8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfdaec  488b3a                  MOV RDI,qword ptr [RDX]
00dfdaef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfdaf3  4889cb                  MOV RBX,RCX
00dfdaf6  4889c1                  MOV RCX,RAX
00dfdaf9  31c0                    XOR EAX,EAX
00dfdafb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfdb00  e87bb965ff              CALL 0x00459480
00dfdb05  e97bffffff              JMP 0x00dfda85
00dfdb0a  4c8d0dafc91300          LEA R9,[0xf3a4c0]
00dfdb11  4889c3                  MOV RBX,RAX
00dfdb14  4889c8                  MOV RAX,RCX
00dfdb17  e969ffffff              JMP 0x00dfda85
00dfdb1c  4889c3                  MOV RBX,RAX
00dfdb1f  4889c8                  MOV RAX,RCX
00dfdb22  e95effffff              JMP 0x00dfda85
00dfdb27  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfdb2f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfdb37  4c8d0da2c41200          LEA R9,[0xf29fe0]
00dfdb3e  4c8d1dbbec1800          LEA R11,[0xf8c800]
00dfdb45  4889c3                  MOV RBX,RAX
00dfdb48  4889ce                  MOV RSI,RCX
00dfdb4b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfdb53  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfdb5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfdb60  e9d5fdffff              JMP 0x00dfd93a
00dfdb65  48895030                MOV qword ptr [RAX + 0x30],RDX
00dfdb69  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00dfdb71  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00dfdb75  488b9c2440040000        MOV RBX,qword ptr [RSP + 0x440]
00dfdb7d  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00dfdb85  4889c7                  MOV RDI,RAX
00dfdb88  4889f0                  MOV RAX,RSI
00dfdb8b  e85033f3ff              CALL 0x00d30ee0
00dfdb90  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00dfdb98  48ffc0                  INC RAX
00dfdb9b  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfdba0  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfdba8  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00dfdbad  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00dfdbb5  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00dfdbbd  0f1f00                  NOP dword ptr [RAX]
00dfdbc0  4839d8                  CMP RAX,RBX
00dfdbc3  0f8d9f050000            JGE 0x00dfe168
00dfdbc9  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00dfdbd1  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00dfdbd9  488b14c1                MOV RDX,qword ptr [RCX + RAX*0x8]
00dfdbdd  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00dfdbe5  488d05b49c2900          LEA RAX,[0x10978a0]
00dfdbec  e88f4761ff              CALL 0x00412380
00dfdbf1  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00dfdbf9  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00dfdc01  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00dfdc05  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00dfdc09  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00dfdc0d  488d3d8c7a1100          LEA RDI,[0xf156a0]
00dfdc14  4889c6                  MOV RSI,RAX
00dfdc17  4889d0                  MOV RAX,RDX
00dfdc1a  e8e1d771ff              CALL 0x0051b400
00dfdc1f  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfdc27  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfdc2c  0f848b000000            JZ 0x00dfdcbd
00dfdc32  488b11                  MOV RDX,qword ptr [RCX]
00dfdc35  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfdc39  4d85c0                  TEST R8,R8
00dfdc3c  746a                    JZ 0x00dfdca8
00dfdc3e  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfdc42  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfdc46  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfdc4d  751f                    JNZ 0x00dfdc6e
00dfdc4f  4c8d0d6ac81300          LEA R9,[0xf3a4c0]
00dfdc56  4d39c8                  CMP R8,R9
00dfdc59  750a                    JNZ 0x00dfdc65
00dfdc5b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfdc5f  90                      NOP
00dfdc60  e94a0a0000              JMP 0x00dfe6af
00dfdc65  4c8d0d74c31200          LEA R9,[0xf29fe0]
00dfdc6c  eb41                    JMP 0x00dfdcaf
00dfdc6e  4181f976de990d          CMP R9D,0xd99de76
00dfdc75  7528                    JNZ 0x00dfdc9f
00dfdc77  4c8d0d62c31200          LEA R9,[0xf29fe0]
00dfdc7e  6690                    NOP
00dfdc80  4d39c8                  CMP R8,R9
00dfdc83  752a                    JNZ 0x00dfdcaf
00dfdc85  4c8b02                  MOV R8,qword ptr [RDX]
00dfdc88  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfdc8c  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfdc94  31c0                    XOR EAX,EAX
00dfdc96  31db                    XOR EBX,EBX
00dfdc98  31f6                    XOR ESI,ESI
00dfdc9a  e9220a0000              JMP 0x00dfe6c1
00dfdc9f  4c8d0d3ac31200          LEA R9,[0xf29fe0]
00dfdca6  eb07                    JMP 0x00dfdcaf
00dfdca8  4c8d0d31c31200          LEA R9,[0xf29fe0]
00dfdcaf  4c8d0d0ac81300          LEA R9,[0xf3a4c0]
00dfdcb6  31d2                    XOR EDX,EDX
00dfdcb8  e9f2090000              JMP 0x00dfe6af
00dfdcbd  31c0                    XOR EAX,EAX
00dfdcbf  90                      NOP
00dfdcc0  84c0                    TEST AL,AL
00dfdcc2  0f8497000000            JZ 0x00dfdd5f
00dfdcc8  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfdccd  0f86d2090000            JBE 0x00dfe6a5
00dfdcd3  488b11                  MOV RDX,qword ptr [RCX]
00dfdcd6  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfdcda  4d85c0                  TEST R8,R8
00dfdcdd  746f                    JZ 0x00dfdd4e
00dfdcdf  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfdce3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfdce7  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfdcee  7438                    JZ 0x00dfdd28
00dfdcf0  4181f976de990d          CMP R9D,0xd99de76
00dfdcf7  7526                    JNZ 0x00dfdd1f
00dfdcf9  4c8d0de0c21200          LEA R9,[0xf29fe0]
00dfdd00  4d39c8                  CMP R8,R9
00dfdd03  7550                    JNZ 0x00dfdd55
00dfdd05  4c8b02                  MOV R8,qword ptr [RDX]
00dfdd08  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfdd0c  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfdd14  31c0                    XOR EAX,EAX
00dfdd16  31db                    XOR EBX,EBX
00dfdd18  31f6                    XOR ESI,ESI
00dfdd1a  e96e070000              JMP 0x00dfe48d
00dfdd1f  4c8d0dbac21200          LEA R9,[0xf29fe0]
00dfdd26  eb2d                    JMP 0x00dfdd55
00dfdd28  4c8d0d91c71300          LEA R9,[0xf3a4c0]
00dfdd2f  4d39c8                  CMP R8,R9
00dfdd32  7511                    JNZ 0x00dfdd45
00dfdd34  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00dfdd38  488b12                  MOV RDX,qword ptr [RDX]
00dfdd3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfdd40  e914070000              JMP 0x00dfe459
00dfdd45  4c8d0d94c21200          LEA R9,[0xf29fe0]
00dfdd4c  eb07                    JMP 0x00dfdd55
00dfdd4e  4c8d0d8bc21200          LEA R9,[0xf29fe0]
00dfdd55  4531c0                  XOR R8D,R8D
00dfdd58  31d2                    XOR EDX,EDX
00dfdd5a  e9fa060000              JMP 0x00dfe459
00dfdd5f  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfdd64  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfdd6c  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfdd71  0f86d8060000            JBE 0x00dfe44f
00dfdd77  4889442460              MOV qword ptr [RSP + 0x60],RAX
00dfdd7c  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00dfdd84  4c8b01                  MOV R8,qword ptr [RCX]
00dfdd87  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfdd8f  4d8d51ff                LEA R10,[R9 + -0x1]
00dfdd93  4d8b5860                MOV R11,qword ptr [R8 + 0x60]
00dfdd97  4d8b4068                MOV R8,qword ptr [R8 + 0x68]
00dfdd9b  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfdda3  4d39d4                  CMP R12,R10
00dfdda6  0f859d010000            JNZ 0x00dfdf49
00dfddac  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfddb4  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfddbc  0f1f4000                NOP dword ptr [RAX]
00dfddc0  e85bc7f1ff              CALL 0x00d1a520
00dfddc5  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00dfddcd  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfddd5  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfdddd  0f1f00                  NOP dword ptr [RAX]
00dfdde0  e8fbcaf1ff              CALL 0x00d1a8e0
00dfdde5  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dfdded  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfddf5  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfddfd  0f1f00                  NOP dword ptr [RAX]
00dfde00  e81bc7f1ff              CALL 0x00d1a520
00dfde05  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00dfde0d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfde15  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfde1d  0f1f00                  NOP dword ptr [RAX]
00dfde20  e8bbcaf1ff              CALL 0x00d1a8e0
00dfde25  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfde2d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfde35  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfde3d  0f1f00                  NOP dword ptr [RAX]
00dfde40  e89bc7f1ff              CALL 0x00d1a5e0
00dfde45  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00dfde4d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfde55  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfde5d  0f1f00                  NOP dword ptr [RAX]
00dfde60  e8bbc6f1ff              CALL 0x00d1a520
00dfde65  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00dfde6d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfde75  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfde7d  0f1f00                  NOP dword ptr [RAX]
00dfde80  e85bc7f1ff              CALL 0x00d1a5e0
00dfde85  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00dfde8d  488d054c852500          LEA RAX,[0x10563e0]
00dfde94  e8e74461ff              CALL 0x00412380
00dfde99  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00dfdea1  48894808                MOV qword ptr [RAX + 0x8],RCX
00dfdea5  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00dfdead  488908                  MOV qword ptr [RAX],RCX
00dfdeb0  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00dfdeb8  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00dfdec0  4801d1                  ADD RCX,RDX
00dfdec3  48894810                MOV qword ptr [RAX + 0x10],RCX
00dfdec7  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfdecf  48894818                MOV qword ptr [RAX + 0x18],RCX
00dfded3  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00dfdedb  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00dfdee3  4829d1                  SUB RCX,RDX
00dfdee6  48894820                MOV qword ptr [RAX + 0x20],RCX
00dfdeea  833defb6490100          CMP dword ptr [0x022995e0],0x0
00dfdef1  750d                    JNZ 0x00dfdf00
00dfdef3  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00dfdefb  eb1b                    JMP 0x00dfdf18
00dfdf00  e8bb5d67ff              CALL 0x00473cc0
00dfdf05  498903                  MOV qword ptr [R11],RAX
00dfdf08  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00dfdf10  4c8b4250                MOV R8,qword ptr [RDX + 0x50]
00dfdf14  4d894308                MOV qword ptr [R11 + 0x8],R8
00dfdf18  48894250                MOV qword ptr [RDX + 0x50],RAX
00dfdf1c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfdf21  4889d1                  MOV RCX,RDX
00dfdf24  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfdf2c  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfdf34  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfdf3c  4c8d1dacca2e00          LEA R11,[0x10ea9ef]
00dfdf43  41b804000000            MOV R8D,0x4
00dfdf49  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfdf4e  0f86f1040000            JBE 0x00dfe445
00dfdf54  4c899c24c8010000        MOV qword ptr [RSP + 0x1c8],R11
00dfdf5c  4c898424d0000000        MOV qword ptr [RSP + 0xd0],R8
00dfdf64  4c8b11                  MOV R10,qword ptr [RCX]
00dfdf67  4d8b6a10                MOV R13,qword ptr [R10 + 0x10]
00dfdf6b  4d85ed                  TEST R13,R13
00dfdf6e  7472                    JZ 0x00dfdfe2
00dfdf70  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00dfdf74  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00dfdf78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dfdf80  4181ffb8cd7807          CMP R15D,0x778cdb8
00dfdf87  7439                    JZ 0x00dfdfc2
00dfdf89  4181ff76de990d          CMP R15D,0xd99de76
00dfdf90  7526                    JNZ 0x00dfdfb8
00dfdf92  4c8d3d47c01200          LEA R15,[0xf29fe0]
00dfdf99  4d39fd                  CMP R13,R15
00dfdf9c  754b                    JNZ 0x00dfdfe9
00dfdf9e  4d8b2a                  MOV R13,qword ptr [R10]
00dfdfa1  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00dfdfa5  4c89942430010000        MOV qword ptr [RSP + 0x130],R10
00dfdfad  31c9                    XOR ECX,ECX
00dfdfaf  31db                    XOR EBX,EBX
00dfdfb1  31f6                    XOR ESI,ESI
00dfdfb3  e95d020000              JMP 0x00dfe215
00dfdfb8  4c8d3d21c01200          LEA R15,[0xf29fe0]
00dfdfbf  90                      NOP
00dfdfc0  eb27                    JMP 0x00dfdfe9
00dfdfc2  488d0df7c41300          LEA RCX,[0xf3a4c0]
00dfdfc9  4939cd                  CMP R13,RCX
00dfdfcc  7509                    JNZ 0x00dfdfd7
00dfdfce  498b5a08                MOV RBX,qword ptr [R10 + 0x8]
00dfdfd2  498b32                  MOV RSI,qword ptr [R10]
00dfdfd5  eb16                    JMP 0x00dfdfed
00dfdfd7  4c8d3d02c01200          LEA R15,[0xf29fe0]
00dfdfde  6690                    NOP
00dfdfe0  eb07                    JMP 0x00dfdfe9
00dfdfe2  4c8d3df7bf1200          LEA R15,[0xf29fe0]
00dfdfe9  31db                    XOR EBX,EBX
00dfdfeb  31f6                    XOR ESI,ESI
00dfdfed  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00dfdff5  4889b424a0010000        MOV qword ptr [RSP + 0x1a0],RSI
00dfdffd  440f11bc24e8020000      MOVUPS xmmword ptr [RSP + 0x2e8],XMM15
00dfe006  440f11bc24f0020000      MOVUPS xmmword ptr [RSP + 0x2f0],XMM15
00dfe00f  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00dfe018  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00dfe021  440f11bc2420030000      MOVUPS xmmword ptr [RSP + 0x320],XMM15
00dfe02a  488d054fe01500          LEA RAX,[0xf5c080]
00dfe031  e84a4361ff              CALL 0x00412380
00dfe036  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00dfe03e  48894808                MOV qword ptr [RAX + 0x8],RCX
00dfe042  833d97b5490100          CMP dword ptr [0x022995e0],0x0
00dfe049  750a                    JNZ 0x00dfe055
00dfe04b  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00dfe053  eb10                    JMP 0x00dfe065
00dfe055  e8465c67ff              CALL 0x00473ca0
00dfe05a  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00dfe062  49890b                  MOV qword ptr [R11],RCX
00dfe065  488908                  MOV qword ptr [RAX],RCX
00dfe068  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00dfe070  48894818                MOV qword ptr [RAX + 0x18],RCX
00dfe074  833d65b5490100          CMP dword ptr [0x022995e0],0x0
00dfe07b  750a                    JNZ 0x00dfe087
00dfe07d  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00dfe085  eb10                    JMP 0x00dfe097
00dfe087  e8145c67ff              CALL 0x00473ca0
00dfe08c  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00dfe094  49890b                  MOV qword ptr [R11],RCX
00dfe097  48894810                MOV qword ptr [RAX + 0x10],RCX
00dfe09b  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00dfe0a3  48c784240003000001000000  MOV qword ptr [RSP + 0x300],0x1
00dfe0af  48c784240803000001000000  MOV qword ptr [RSP + 0x308],0x1
00dfe0bb  488d0d605c2f00          LEA RCX,[0x10f3d22]
00dfe0c2  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00dfe0ca  48c784241803000007000000  MOV qword ptr [RSP + 0x318],0x7
00dfe0d6  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00dfe0de  48c784242803000007000000  MOV qword ptr [RSP + 0x328],0x7
00dfe0ea  488d052f3f2400          LEA RAX,[0x1042020]
00dfe0f1  488d9c24e8020000        LEA RBX,[RSP + 0x2e8]
00dfe0f9  e8c21961ff              CALL 0x0040fac0
00dfe0fe  4889c3                  MOV RBX,RAX
00dfe101  488d05183f2400          LEA RAX,[0x1042020]
00dfe108  e8533b72ff              CALL 0x00521c60
00dfe10d  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00dfe112  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00dfe117  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00dfe11f  488d05fa7e2600          LEA RAX,[0x1066020]
00dfe126  e8554261ff              CALL 0x00412380
00dfe12b  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00dfe130  48894838                MOV qword ptr [RAX + 0x38],RCX
00dfe134  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00dfe139  48894840                MOV qword ptr [RAX + 0x40],RCX
00dfe13d  833d9cb4490100          CMP dword ptr [0x022995e0],0x0
00dfe144  750d                    JNZ 0x00dfe153
00dfe146  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfe14e  e912faffff              JMP 0x00dfdb65
00dfe153  e8485b67ff              CALL 0x00473ca0
00dfe158  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfe160  498913                  MOV qword ptr [R11],RDX
00dfe163  e9fdf9ffff              JMP 0x00dfdb65
00dfe168  b800e1f505              MOV EAX,0x5f5e100
00dfe16d  e8ce2767ff              CALL 0x00470940
00dfe172  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00dfe17a  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00dfe182  e8d9d7f1ff              CALL 0x00d1b960
00dfe187  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfe18f  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00dfe198  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00dfe1a1  488d0d18c31300          LEA RCX,[0xf3a4c0]
00dfe1a8  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00dfe1b0  488d15995ccf00          LEA RDX,[0x1af3e50]
00dfe1b7  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00dfe1bf  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00dfe1c4  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00dfe1cc  e84f1b61ff              CALL 0x0040fd20
00dfe1d1  488d0de8c21300          LEA RCX,[0xf3a4c0]
00dfe1d8  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00dfe1e0  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00dfe1e8  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfe1f0  488d9c2480020000        LEA RBX,[RSP + 0x280]
00dfe1f8  b902000000              MOV ECX,0x2
00dfe1fd  4889cf                  MOV RDI,RCX
00dfe200  e83b67cdff              CALL 0x00ad4940
00dfe205  4881c4d8030000          ADD RSP,0x3d8
00dfe20c  5d                      POP RBP
00dfe20d  c3                      RET
00dfe20e  4983c510                ADD R13,0x10
00dfe212  48ffc1                  INC RCX
00dfe215  4c39d1                  CMP RCX,R10
00dfe218  0f8dcffdffff            JGE 0x00dfdfed
00dfe21e  498b7d00                MOV RDI,qword ptr [R13]
00dfe222  4885ff                  TEST RDI,RDI
00dfe225  74e7                    JZ 0x00dfe20e
00dfe227  4c89ac2400020000        MOV qword ptr [RSP + 0x200],R13
00dfe22f  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00dfe237  448b7f10                MOV R15D,dword ptr [RDI + 0x10]
00dfe23b  4d8b4d08                MOV R9,qword ptr [R13 + 0x8]
00dfe23f  90                      NOP
00dfe240  4181ffb8cd7807          CMP R15D,0x778cdb8
00dfe247  0f8581000000            JNZ 0x00dfe2ce
00dfe24d  4c8d3d6cc21300          LEA R15,[0xf3a4c0]
00dfe254  4c39ff                  CMP RDI,R15
00dfe257  756c                    JNZ 0x00dfe2c5
00dfe259  498b39                  MOV RDI,qword ptr [R9]
00dfe25c  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00dfe260  31c0                    XOR EAX,EAX
00dfe262  4889d9                  MOV RCX,RBX
00dfe265  4889f3                  MOV RBX,RSI
00dfe268  4889d6                  MOV RSI,RDX
00dfe26b  e810b265ff              CALL 0x00459480
00dfe270  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00dfe278  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfe280  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00dfe288  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfe290  4c8b942430010000        MOV R10,qword ptr [RSP + 0x130]
00dfe298  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00dfe2a0  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfe2a8  4c8bac2400020000        MOV R13,qword ptr [RSP + 0x200]
00dfe2b0  4c8d3d29bd1200          LEA R15,[0xf29fe0]
00dfe2b7  4889c6                  MOV RSI,RAX
00dfe2ba  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfe2bf  90                      NOP
00dfe2c0  e949ffffff              JMP 0x00dfe20e
00dfe2c5  4c8d3d34e51800          LEA R15,[0xf8c800]
00dfe2cc  eb72                    JMP 0x00dfe340
00dfe2ce  4181ffa495a138          CMP R15D,0x38a195a4
00dfe2d5  7562                    JNZ 0x00dfe339
00dfe2d7  4c8d3d22e51800          LEA R15,[0xf8c800]
00dfe2de  6690                    NOP
00dfe2e0  4c39ff                  CMP RDI,R15
00dfe2e3  755b                    JNZ 0x00dfe340
00dfe2e5  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00dfe2ed  4889b424e8010000        MOV qword ptr [RSP + 0x1e8],RSI
00dfe2f5  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfe2fd  488d7fe0                LEA RDI,[RDI + -0x20]
00dfe301  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfe306  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfe30b  e87b6067ff              CALL 0x0047438b
00dfe310  488b6d00                MOV RBP,qword ptr [RBP]
00dfe314  4c89f8                  MOV RAX,R15
00dfe317  4c89cb                  MOV RBX,R9
00dfe31a  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfe322  e8995e61ff              CALL 0x004141c0
00dfe327  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00dfe32f  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00dfe337  eb48                    JMP 0x00dfe381
00dfe339  4c8d3dc0e41800          LEA R15,[0xf8c800]
00dfe340  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfe348  4c8d3d91bc1200          LEA R15,[0xf29fe0]
00dfe34f  e9bafeffff              JMP 0x00dfe20e
00dfe354  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00dfe35c  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00dfe364  488d842478030000        LEA RAX,[RSP + 0x378]
00dfe36c  e8ef6061ff              CALL 0x00414460
00dfe371  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dfe379  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00dfe381  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfe38a  745d                    JZ 0x00dfe3e9
00dfe38c  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfe394  4c8b02                  MOV R8,qword ptr [RDX]
00dfe397  4d85c0                  TEST R8,R8
00dfe39a  7442                    JZ 0x00dfe3de
00dfe39c  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfe3a4  7526                    JNZ 0x00dfe3cc
00dfe3a6  4c8d0d13c11300          LEA R9,[0xf3a4c0]
00dfe3ad  4d39c8                  CMP R8,R9
00dfe3b0  7521                    JNZ 0x00dfe3d3
00dfe3b2  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfe3b6  488b3a                  MOV RDI,qword ptr [RDX]
00dfe3b9  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfe3bd  4889cb                  MOV RBX,RCX
00dfe3c0  4889c1                  MOV RCX,RAX
00dfe3c3  31c0                    XOR EAX,EAX
00dfe3c5  e8b6b065ff              CALL 0x00459480
00dfe3ca  eb88                    JMP 0x00dfe354
00dfe3cc  4c8d0dedc01300          LEA R9,[0xf3a4c0]
00dfe3d3  4889c3                  MOV RBX,RAX
00dfe3d6  4889c8                  MOV RAX,RCX
00dfe3d9  e976ffffff              JMP 0x00dfe354
00dfe3de  4889c3                  MOV RBX,RAX
00dfe3e1  4889c8                  MOV RAX,RCX
00dfe3e4  e96bffffff              JMP 0x00dfe354
00dfe3e9  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfe3f1  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00dfe3f9  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfe401  4c8b942430010000        MOV R10,qword ptr [RSP + 0x130]
00dfe409  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00dfe411  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfe419  4c8bac2400020000        MOV R13,qword ptr [RSP + 0x200]
00dfe421  4c8d3db8bb1200          LEA R15,[0xf29fe0]
00dfe428  4889c3                  MOV RBX,RAX
00dfe42b  4889ce                  MOV RSI,RCX
00dfe42e  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfe433  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00dfe43b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe440  e9c9fdffff              JMP 0x00dfe20e
00dfe445  31c0                    XOR EAX,EAX
00dfe447  4889c1                  MOV RCX,RAX
00dfe44a  e8115c67ff              CALL 0x00474060
00dfe44f  31c0                    XOR EAX,EAX
00dfe451  4889c1                  MOV RCX,RAX
00dfe454  e8075c67ff              CALL 0x00474060
00dfe459  31c0                    XOR EAX,EAX
00dfe45b  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00dfe463  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfe468  4889d7                  MOV RDI,RDX
00dfe46b  4c89c6                  MOV RSI,R8
00dfe46e  e80db065ff              CALL 0x00459480
00dfe473  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfe47b  4889c2                  MOV RDX,RAX
00dfe47e  4889d8                  MOV RAX,RBX
00dfe481  e9e6f8ffff              JMP 0x00dfdd6c
00dfe486  4983c010                ADD R8,0x10
00dfe48a  48ffc0                  INC RAX
00dfe48d  4839d0                  CMP RAX,RDX
00dfe490  0f8d20010000            JGE 0x00dfe5b6
00dfe496  4d8b10                  MOV R10,qword ptr [R8]
00dfe499  0f1f8000000000          NOP dword ptr [RAX]
00dfe4a0  4d85d2                  TEST R10,R10
00dfe4a3  0f8401010000            JZ 0x00dfe5aa
00dfe4a9  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfe4b1  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dfe4b9  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfe4bd  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfe4c1  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfe4c8  7567                    JNZ 0x00dfe531
00dfe4ca  4c8d1defbf1300          LEA R11,[0xf3a4c0]
00dfe4d1  4d39da                  CMP R10,R11
00dfe4d4  754f                    JNZ 0x00dfe525
00dfe4d6  498b3c24                MOV RDI,qword ptr [R12]
00dfe4da  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfe4df  31c0                    XOR EAX,EAX
00dfe4e1  4889d9                  MOV RCX,RBX
00dfe4e4  4889f3                  MOV RBX,RSI
00dfe4e7  4889d6                  MOV RSI,RDX
00dfe4ea  e891af65ff              CALL 0x00459480
00dfe4ef  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfe4f7  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfe4ff  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfe507  4c8d0dd2ba1200          LEA R9,[0xf29fe0]
00dfe50e  4c8d1debe21800          LEA R11,[0xf8c800]
00dfe515  4889c6                  MOV RSI,RAX
00dfe518  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfe520  e961ffffff              JMP 0x00dfe486
00dfe525  4c8d1dd4e21800          LEA R11,[0xf8c800]
00dfe52c  e955ffffff              JMP 0x00dfe486
00dfe531  4181fba495a138          CMP R11D,0x38a195a4
00dfe538  7564                    JNZ 0x00dfe59e
00dfe53a  4c8d1dbfe21800          LEA R11,[0xf8c800]
00dfe541  4d39da                  CMP R10,R11
00dfe544  0f853cffffff            JNZ 0x00dfe486
00dfe54a  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00dfe552  4889b424a8010000        MOV qword ptr [RSP + 0x1a8],RSI
00dfe55a  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfe562  488d7fe0                LEA RDI,[RDI + -0x20]
00dfe566  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfe56b  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfe570  e8165e67ff              CALL 0x0047438b
00dfe575  488b6d00                MOV RBP,qword ptr [RBP]
00dfe579  4c89d8                  MOV RAX,R11
00dfe57c  4c89e3                  MOV RBX,R12
00dfe57f  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfe587  e8345c61ff              CALL 0x004141c0
00dfe58c  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00dfe594  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00dfe59c  eb57                    JMP 0x00dfe5f5
00dfe59e  4c8d1d5be21800          LEA R11,[0xf8c800]
00dfe5a5  e9dcfeffff              JMP 0x00dfe486
00dfe5aa  4c8d1d4fe21800          LEA R11,[0xf8c800]
00dfe5b1  e9d0feffff              JMP 0x00dfe486
00dfe5b6  4989d8                  MOV R8,RBX
00dfe5b9  4889f2                  MOV RDX,RSI
00dfe5bc  0f1f4000                NOP dword ptr [RAX]
00dfe5c0  e994feffff              JMP 0x00dfe459
00dfe5c5  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00dfe5cd  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00dfe5d5  488d842478030000        LEA RAX,[RSP + 0x378]
00dfe5dd  0f1f00                  NOP dword ptr [RAX]
00dfe5e0  e87b5e61ff              CALL 0x00414460
00dfe5e5  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00dfe5ed  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00dfe5f5  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfe5fe  6690                    NOP
00dfe600  7465                    JZ 0x00dfe667
00dfe602  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfe60a  4c8b02                  MOV R8,qword ptr [RDX]
00dfe60d  4d85c0                  TEST R8,R8
00dfe610  744a                    JZ 0x00dfe65c
00dfe612  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfe61a  752e                    JNZ 0x00dfe64a
00dfe61c  4c8d0d9dbe1300          LEA R9,[0xf3a4c0]
00dfe623  4d39c8                  CMP R8,R9
00dfe626  7529                    JNZ 0x00dfe651
00dfe628  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfe62c  488b3a                  MOV RDI,qword ptr [RDX]
00dfe62f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfe633  4889cb                  MOV RBX,RCX
00dfe636  4889c1                  MOV RCX,RAX
00dfe639  31c0                    XOR EAX,EAX
00dfe63b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe640  e83bae65ff              CALL 0x00459480
00dfe645  e97bffffff              JMP 0x00dfe5c5
00dfe64a  4c8d0d6fbe1300          LEA R9,[0xf3a4c0]
00dfe651  4889c3                  MOV RBX,RAX
00dfe654  4889c8                  MOV RAX,RCX
00dfe657  e969ffffff              JMP 0x00dfe5c5
00dfe65c  4889c3                  MOV RBX,RAX
00dfe65f  4889c8                  MOV RAX,RCX
00dfe662  e95effffff              JMP 0x00dfe5c5
00dfe667  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfe66f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfe677  4c8d0d62b91200          LEA R9,[0xf29fe0]
00dfe67e  4c8d1d7be11800          LEA R11,[0xf8c800]
00dfe685  4889c3                  MOV RBX,RAX
00dfe688  4889ce                  MOV RSI,RCX
00dfe68b  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfe693  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfe69b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe6a0  e9e1fdffff              JMP 0x00dfe486
00dfe6a5  31c0                    XOR EAX,EAX
00dfe6a7  4889c1                  MOV RCX,RAX
00dfe6aa  e8b15967ff              CALL 0x00474060
00dfe6af  4885d2                  TEST RDX,RDX
00dfe6b2  0f95c0                  SETNZ AL
00dfe6b5  e906f6ffff              JMP 0x00dfdcc0
00dfe6ba  4983c010                ADD R8,0x10
00dfe6be  48ffc0                  INC RAX
00dfe6c1  4839d0                  CMP RAX,RDX
00dfe6c4  0f8d27010000            JGE 0x00dfe7f1
00dfe6ca  4d8b10                  MOV R10,qword ptr [R8]
00dfe6cd  4d85d2                  TEST R10,R10
00dfe6d0  0f840f010000            JZ 0x00dfe7e5
00dfe6d6  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfe6de  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dfe6e6  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfe6ea  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfe6ee  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfe6f5  756e                    JNZ 0x00dfe765
00dfe6f7  4c8d1dc2bd1300          LEA R11,[0xf3a4c0]
00dfe6fe  6690                    NOP
00dfe700  4d39da                  CMP R10,R11
00dfe703  754f                    JNZ 0x00dfe754
00dfe705  498b3c24                MOV RDI,qword ptr [R12]
00dfe709  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfe70e  31c0                    XOR EAX,EAX
00dfe710  4889d9                  MOV RCX,RBX
00dfe713  4889f3                  MOV RBX,RSI
00dfe716  4889d6                  MOV RSI,RDX
00dfe719  e862ad65ff              CALL 0x00459480
00dfe71e  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfe726  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfe72e  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfe736  4c8d0da3b81200          LEA R9,[0xf29fe0]
00dfe73d  4c8d1dbce01800          LEA R11,[0xf8c800]
00dfe744  4889c6                  MOV RSI,RAX
00dfe747  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfe74f  e966ffffff              JMP 0x00dfe6ba
00dfe754  4c8d1da5e01800          LEA R11,[0xf8c800]
00dfe75b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe760  e955ffffff              JMP 0x00dfe6ba
00dfe765  4181fba495a138          CMP R11D,0x38a195a4
00dfe76c  756a                    JNZ 0x00dfe7d8
00dfe76e  4c8d1d8be01800          LEA R11,[0xf8c800]
00dfe775  4d39da                  CMP R10,R11
00dfe778  0f853cffffff            JNZ 0x00dfe6ba
00dfe77e  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00dfe786  4889b424b0010000        MOV qword ptr [RSP + 0x1b0],RSI
00dfe78e  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfe796  488d7fe0                LEA RDI,[RDI + -0x20]
00dfe79a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfe7a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfe7a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfe7aa  e8dc5b67ff              CALL 0x0047438b
00dfe7af  488b6d00                MOV RBP,qword ptr [RBP]
00dfe7b3  4c89d8                  MOV RAX,R11
00dfe7b6  4c89e3                  MOV RBX,R12
00dfe7b9  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfe7c1  e8fa5961ff              CALL 0x004141c0
00dfe7c6  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00dfe7ce  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00dfe7d6  eb5d                    JMP 0x00dfe835
00dfe7d8  4c8d1d21e01800          LEA R11,[0xf8c800]
00dfe7df  90                      NOP
00dfe7e0  e9d5feffff              JMP 0x00dfe6ba
00dfe7e5  4c8d1d14e01800          LEA R11,[0xf8c800]
00dfe7ec  e9c9feffff              JMP 0x00dfe6ba
00dfe7f1  4c8d0dc8bc1300          LEA R9,[0xf3a4c0]
00dfe7f8  4889da                  MOV RDX,RBX
00dfe7fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe800  e9aafeffff              JMP 0x00dfe6af
00dfe805  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00dfe80d  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00dfe815  488d842478030000        LEA RAX,[RSP + 0x378]
00dfe81d  0f1f00                  NOP dword ptr [RAX]
00dfe820  e83b5c61ff              CALL 0x00414460
00dfe825  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00dfe82d  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00dfe835  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfe83e  6690                    NOP
00dfe840  7465                    JZ 0x00dfe8a7
00dfe842  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfe84a  4c8b02                  MOV R8,qword ptr [RDX]
00dfe84d  4d85c0                  TEST R8,R8
00dfe850  744a                    JZ 0x00dfe89c
00dfe852  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfe85a  752e                    JNZ 0x00dfe88a
00dfe85c  4c8d0d5dbc1300          LEA R9,[0xf3a4c0]
00dfe863  4d39c8                  CMP R8,R9
00dfe866  7529                    JNZ 0x00dfe891
00dfe868  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfe86c  488b3a                  MOV RDI,qword ptr [RDX]
00dfe86f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfe873  4889cb                  MOV RBX,RCX
00dfe876  4889c1                  MOV RCX,RAX
00dfe879  31c0                    XOR EAX,EAX
00dfe87b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe880  e8fbab65ff              CALL 0x00459480
00dfe885  e97bffffff              JMP 0x00dfe805
00dfe88a  4c8d0d2fbc1300          LEA R9,[0xf3a4c0]
00dfe891  4889c3                  MOV RBX,RAX
00dfe894  4889c8                  MOV RAX,RCX
00dfe897  e969ffffff              JMP 0x00dfe805
00dfe89c  4889c3                  MOV RBX,RAX
00dfe89f  4889c8                  MOV RAX,RCX
00dfe8a2  e95effffff              JMP 0x00dfe805
00dfe8a7  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfe8af  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfe8b7  4c8d0d22b71200          LEA R9,[0xf29fe0]
00dfe8be  4c8d1d3bdf1800          LEA R11,[0xf8c800]
00dfe8c5  4889c3                  MOV RBX,RAX
00dfe8c8  4889ce                  MOV RSI,RCX
00dfe8cb  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfe8d3  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfe8db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfe8e0  e9d5fdffff              JMP 0x00dfe6ba
00dfe8e5  84c0                    TEST AL,AL
00dfe8e7  0f848c000000            JZ 0x00dfe979
00dfe8ed  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfe8f2  0f86c0020000            JBE 0x00dfebb8
00dfe8f8  488b11                  MOV RDX,qword ptr [RCX]
00dfe8fb  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfe8ff  90                      NOP
00dfe900  4d85c0                  TEST R8,R8
00dfe903  7466                    JZ 0x00dfe96b
00dfe905  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfe909  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfe90d  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfe914  7435                    JZ 0x00dfe94b
00dfe916  4181f976de990d          CMP R9D,0xd99de76
00dfe91d  7523                    JNZ 0x00dfe942
00dfe91f  4c8d0dbab61200          LEA R9,[0xf29fe0]
00dfe926  4d39c8                  CMP R8,R9
00dfe929  7547                    JNZ 0x00dfe972
00dfe92b  4c8b02                  MOV R8,qword ptr [RDX]
00dfe92e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfe932  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfe93a  31c0                    XOR EAX,EAX
00dfe93c  31c9                    XOR ECX,ECX
00dfe93e  31db                    XOR EBX,EBX
00dfe940  eb7e                    JMP 0x00dfe9c0
00dfe942  4c8d0d97b61200          LEA R9,[0xf29fe0]
00dfe949  eb27                    JMP 0x00dfe972
00dfe94b  4c8d0d6ebb1300          LEA R9,[0xf3a4c0]
00dfe952  4d39c8                  CMP R8,R9
00dfe955  750b                    JNZ 0x00dfe962
00dfe957  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00dfe95b  488b12                  MOV RDX,qword ptr [RDX]
00dfe95e  6690                    NOP
00dfe960  eb34                    JMP 0x00dfe996
00dfe962  4c8d0d77b61200          LEA R9,[0xf29fe0]
00dfe969  eb07                    JMP 0x00dfe972
00dfe96b  4c8d0d6eb61200          LEA R9,[0xf29fe0]
00dfe972  4531c0                  XOR R8D,R8D
00dfe975  31d2                    XOR EDX,EDX
00dfe977  eb1d                    JMP 0x00dfe996
00dfe979  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfe97e  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00dfe986  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfe98e  48ffc3                  INC RBX
00dfe991  e9e1ddffff              JMP 0x00dfc777
00dfe996  31c0                    XOR EAX,EAX
00dfe998  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00dfe9a0  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dfe9a5  4889d7                  MOV RDI,RDX
00dfe9a8  4c89c6                  MOV RSI,R8
00dfe9ab  e8d0aa65ff              CALL 0x00459480
00dfe9b0  4889c1                  MOV RCX,RAX
00dfe9b3  4889d8                  MOV RAX,RBX
00dfe9b6  ebce                    JMP 0x00dfe986
00dfe9b8  4983c010                ADD R8,0x10
00dfe9bc  48ffc0                  INC RAX
00dfe9bf  90                      NOP
00dfe9c0  4839d0                  CMP RAX,RDX
00dfe9c3  0f8d0e010000            JGE 0x00dfead7
00dfe9c9  4d8b10                  MOV R10,qword ptr [R8]
00dfe9cc  4d85d2                  TEST R10,R10
00dfe9cf  0f84f6000000            JZ 0x00dfeacb
00dfe9d5  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfe9dd  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfe9e5  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfe9e9  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfe9ed  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfe9f4  755c                    JNZ 0x00dfea52
00dfe9f6  4c8d1dc3ba1300          LEA R11,[0xf3a4c0]
00dfe9fd  0f1f00                  NOP dword ptr [RAX]
00dfea00  4d39da                  CMP R10,R11
00dfea03  7541                    JNZ 0x00dfea46
00dfea05  498b3c24                MOV RDI,qword ptr [R12]
00dfea09  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00dfea0e  31c0                    XOR EAX,EAX
00dfea10  e86baa65ff              CALL 0x00459480
00dfea15  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfea1d  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfea25  4c8d0db4b51200          LEA R9,[0xf29fe0]
00dfea2c  4c8d1dcddd1800          LEA R11,[0xf8c800]
00dfea33  4889d9                  MOV RCX,RBX
00dfea36  4889c3                  MOV RBX,RAX
00dfea39  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfea41  e972ffffff              JMP 0x00dfe9b8
00dfea46  4c8d1db3dd1800          LEA R11,[0xf8c800]
00dfea4d  e966ffffff              JMP 0x00dfe9b8
00dfea52  4181fba495a138          CMP R11D,0x38a195a4
00dfea59  7564                    JNZ 0x00dfeabf
00dfea5b  4c8d1d9edd1800          LEA R11,[0xf8c800]
00dfea62  4d39da                  CMP R10,R11
00dfea65  0f854dffffff            JNZ 0x00dfe9b8
00dfea6b  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00dfea73  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00dfea7b  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfea83  488d7fe0                LEA RDI,[RDI + -0x20]
00dfea87  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfea8c  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfea91  e8f55867ff              CALL 0x0047438b
00dfea96  488b6d00                MOV RBP,qword ptr [RBP]
00dfea9a  4c89d8                  MOV RAX,R11
00dfea9d  4c89e3                  MOV RBX,R12
00dfeaa0  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfeaa8  e8135761ff              CALL 0x004141c0
00dfeaad  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00dfeab5  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00dfeabd  eb56                    JMP 0x00dfeb15
00dfeabf  4c8d1d3add1800          LEA R11,[0xf8c800]
00dfeac6  e9edfeffff              JMP 0x00dfe9b8
00dfeacb  4c8d1d2edd1800          LEA R11,[0xf8c800]
00dfead2  e9e1feffff              JMP 0x00dfe9b8
00dfead7  4989c8                  MOV R8,RCX
00dfeada  4889da                  MOV RDX,RBX
00dfeadd  0f1f00                  NOP dword ptr [RAX]
00dfeae0  e9b1feffff              JMP 0x00dfe996
00dfeae5  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfeaed  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfeaf5  488d842478030000        LEA RAX,[RSP + 0x378]
00dfeafd  0f1f00                  NOP dword ptr [RAX]
00dfeb00  e85b5961ff              CALL 0x00414460
00dfeb05  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfeb0d  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfeb15  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfeb1e  6690                    NOP
00dfeb20  7465                    JZ 0x00dfeb87
00dfeb22  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfeb2a  4c8b02                  MOV R8,qword ptr [RDX]
00dfeb2d  4d85c0                  TEST R8,R8
00dfeb30  744a                    JZ 0x00dfeb7c
00dfeb32  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfeb3a  752e                    JNZ 0x00dfeb6a
00dfeb3c  4c8d0d7db91300          LEA R9,[0xf3a4c0]
00dfeb43  4d39c8                  CMP R8,R9
00dfeb46  7529                    JNZ 0x00dfeb71
00dfeb48  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfeb4c  488b3a                  MOV RDI,qword ptr [RDX]
00dfeb4f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfeb53  4889cb                  MOV RBX,RCX
00dfeb56  4889c1                  MOV RCX,RAX
00dfeb59  31c0                    XOR EAX,EAX
00dfeb5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfeb60  e81ba965ff              CALL 0x00459480
00dfeb65  e97bffffff              JMP 0x00dfeae5
00dfeb6a  4c8d0d4fb91300          LEA R9,[0xf3a4c0]
00dfeb71  4889c3                  MOV RBX,RAX
00dfeb74  4889c8                  MOV RAX,RCX
00dfeb77  e969ffffff              JMP 0x00dfeae5
00dfeb7c  4889c3                  MOV RBX,RAX
00dfeb7f  4889c8                  MOV RAX,RCX
00dfeb82  e95effffff              JMP 0x00dfeae5
00dfeb87  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfeb8f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfeb97  4c8d0d42b41200          LEA R9,[0xf29fe0]
00dfeb9e  4c8d1d5bdc1800          LEA R11,[0xf8c800]
00dfeba5  4889cb                  MOV RBX,RCX
00dfeba8  4889c1                  MOV RCX,RAX
00dfebab  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfebb3  e900feffff              JMP 0x00dfe9b8
00dfebb8  31c0                    XOR EAX,EAX
00dfebba  4889c1                  MOV RCX,RAX
00dfebbd  0f1f00                  NOP dword ptr [RAX]
00dfebc0  e89b5467ff              CALL 0x00474060
00dfebc5  4885d2                  TEST RDX,RDX
00dfebc8  0f95c0                  SETNZ AL
00dfebcb  e915fdffff              JMP 0x00dfe8e5
00dfebd0  4983c010                ADD R8,0x10
00dfebd4  48ffc0                  INC RAX
00dfebd7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dfebe0  4839d0                  CMP RAX,RDX
00dfebe3  0f8d28010000            JGE 0x00dfed11
00dfebe9  4d8b10                  MOV R10,qword ptr [R8]
00dfebec  4d85d2                  TEST R10,R10
00dfebef  0f8410010000            JZ 0x00dfed05
00dfebf5  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfebfd  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfec05  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfec09  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfec0d  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfec14  756f                    JNZ 0x00dfec85
00dfec16  4c8d1da3b81300          LEA R11,[0xf3a4c0]
00dfec1d  0f1f00                  NOP dword ptr [RAX]
00dfec20  4d39da                  CMP R10,R11
00dfec23  754f                    JNZ 0x00dfec74
00dfec25  498b3c24                MOV RDI,qword ptr [R12]
00dfec29  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfec2e  31c0                    XOR EAX,EAX
00dfec30  4889d9                  MOV RCX,RBX
00dfec33  4889f3                  MOV RBX,RSI
00dfec36  4889d6                  MOV RSI,RDX
00dfec39  e842a865ff              CALL 0x00459480
00dfec3e  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00dfec46  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfec4e  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfec56  4c8d0d83b31200          LEA R9,[0xf29fe0]
00dfec5d  4c8d1d9cdb1800          LEA R11,[0xf8c800]
00dfec64  4889c6                  MOV RSI,RAX
00dfec67  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfec6f  e95cffffff              JMP 0x00dfebd0
00dfec74  4c8d1d85db1800          LEA R11,[0xf8c800]
00dfec7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfec80  e94bffffff              JMP 0x00dfebd0
00dfec85  4181fba495a138          CMP R11D,0x38a195a4
00dfec8c  756a                    JNZ 0x00dfecf8
00dfec8e  4c8d1d6bdb1800          LEA R11,[0xf8c800]
00dfec95  4d39da                  CMP R10,R11
00dfec98  0f8532ffffff            JNZ 0x00dfebd0
00dfec9e  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00dfeca6  4889b424c0010000        MOV qword ptr [RSP + 0x1c0],RSI
00dfecae  488dbc2478030000        LEA RDI,[RSP + 0x378]
00dfecb6  488d7fe0                LEA RDI,[RDI + -0x20]
00dfecba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfecc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfecc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfecca  e8bc5667ff              CALL 0x0047438b
00dfeccf  488b6d00                MOV RBP,qword ptr [RBP]
00dfecd3  4c89d8                  MOV RAX,R11
00dfecd6  4c89e3                  MOV RBX,R12
00dfecd9  488d8c2478030000        LEA RCX,[RSP + 0x378]
00dfece1  e8da5461ff              CALL 0x004141c0
00dfece6  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00dfecee  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00dfecf6  eb5d                    JMP 0x00dfed55
00dfecf8  4c8d1d01db1800          LEA R11,[0xf8c800]
00dfecff  90                      NOP
00dfed00  e9cbfeffff              JMP 0x00dfebd0
00dfed05  4c8d1df4da1800          LEA R11,[0xf8c800]
00dfed0c  e9bffeffff              JMP 0x00dfebd0
00dfed11  4c8d0da8b71300          LEA R9,[0xf3a4c0]
00dfed18  4889da                  MOV RDX,RBX
00dfed1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfed20  e9a0feffff              JMP 0x00dfebc5
00dfed25  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfed2d  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfed35  488d842478030000        LEA RAX,[RSP + 0x378]
00dfed3d  0f1f00                  NOP dword ptr [RAX]
00dfed40  e81b5761ff              CALL 0x00414460
00dfed45  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfed4d  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfed55  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00dfed5e  6690                    NOP
00dfed60  7465                    JZ 0x00dfedc7
00dfed62  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00dfed6a  4c8b02                  MOV R8,qword ptr [RDX]
00dfed6d  4d85c0                  TEST R8,R8
00dfed70  744a                    JZ 0x00dfedbc
00dfed72  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfed7a  752e                    JNZ 0x00dfedaa
00dfed7c  4c8d0d3db71300          LEA R9,[0xf3a4c0]
00dfed83  4d39c8                  CMP R8,R9
00dfed86  7529                    JNZ 0x00dfedb1
00dfed88  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfed8c  488b3a                  MOV RDI,qword ptr [RDX]
00dfed8f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfed93  4889cb                  MOV RBX,RCX
00dfed96  4889c1                  MOV RCX,RAX
00dfed99  31c0                    XOR EAX,EAX
00dfed9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfeda0  e8dba665ff              CALL 0x00459480
00dfeda5  e97bffffff              JMP 0x00dfed25
00dfedaa  4c8d0d0fb71300          LEA R9,[0xf3a4c0]
00dfedb1  4889c3                  MOV RBX,RAX
00dfedb4  4889c8                  MOV RAX,RCX
00dfedb7  e969ffffff              JMP 0x00dfed25
00dfedbc  4889c3                  MOV RBX,RAX
00dfedbf  4889c8                  MOV RAX,RCX
00dfedc2  e95effffff              JMP 0x00dfed25
00dfedc7  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfedcf  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfedd7  4c8d0d02b21200          LEA R9,[0xf29fe0]
00dfedde  4c8d1d1bda1800          LEA R11,[0xf8c800]
00dfede5  4889c3                  MOV RBX,RAX
00dfede8  4889ce                  MOV RSI,RCX
00dfedeb  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfedf3  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00dfedfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfee00  e9cbfdffff              JMP 0x00dfebd0
00dfee05  4889442448              MOV qword ptr [RSP + 0x48],RAX
00dfee0a  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00dfee0f  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00dfee14  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00dfee19  4889742468              MOV qword ptr [RSP + 0x68],RSI
00dfee1e  6690                    NOP
00dfee20  e8bb2f67ff              CALL 0x00471de0
00dfee25  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00dfee2a  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00dfee2f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00dfee34  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00dfee39  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00dfee3e  6690                    NOP
00dfee40  e9bbd4ffff              JMP 0x00dfc300
