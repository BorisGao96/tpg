// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).WhitelistForEvaluate.func1
// function_id: FUNC-0xe9f820
// entry: 0xe9f820  body_end(excl): 0xea02d3
// instructions: 492

00e9f820  4c8da42468fcffff        LEA R12,[RSP + -0x398]
00e9f828  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9f82c  0f867f0a0000            JBE 0x00ea02b1
00e9f832  55                      PUSH RBP
00e9f833  4889e5                  MOV RBP,RSP
00e9f836  4881ec10040000          SUB RSP,0x410
00e9f83d  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00e9f845  48899c2428040000        MOV qword ptr [RSP + 0x428],RBX
00e9f84d  488b88b0000000          MOV RCX,qword ptr [RAX + 0xb0]
00e9f854  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9f858  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00e9f860  4889d8                  MOV RAX,RBX
00e9f863  ffd1                    CALL RCX
00e9f865  488d1d78b32500          LEA RBX,[0x10fabe4]
00e9f86c  b90d000000              MOV ECX,0xd
00e9f871  e84af389ff              CALL 0x0073ebc0
00e9f876  4883fb07                CMP RBX,0x7
00e9f87a  7d06                    JGE 0x00e9f882
00e9f87c  31c9                    XOR ECX,ECX
00e9f87e  6690                    NOP
00e9f880  eb35                    JMP 0x00e9f8b7
00e9f882  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e9f88a  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e9f892  488d1d43442500          LEA RBX,[0x10f3cdc]
00e9f899  b907000000              MOV ECX,0x7
00e9f89e  6690                    NOP
00e9f8a0  e8db7e56ff              CALL 0x00407780
00e9f8a5  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9f8ad  89c1                    MOV ECX,EAX
00e9f8af  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e9f8b7  84c9                    TEST CL,CL
00e9f8b9  7423                    JZ 0x00e9f8de
00e9f8bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9f8c0  4883fb07                CMP RBX,0x7
00e9f8c4  0f82d9090000            JC 0x00ea02a3
00e9f8ca  4883c3f9                ADD RBX,-0x7
00e9f8ce  4889d9                  MOV RCX,RBX
00e9f8d1  48f7d9                  NEG RCX
00e9f8d4  48c1f93f                SAR RCX,0x3f
00e9f8d8  83e107                  AND ECX,0x7
00e9f8db  4801c8                  ADD RAX,RCX
00e9f8de  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e9f8e6  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e9f8ee  e82d0457ff              CALL 0x0040fd20
00e9f8f3  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f8fb  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e9f902  488d1dda432500          LEA RBX,[0x10f3ce3]
00e9f909  488d3db0ab0900          LEA RDI,[0xf3a4c0]
00e9f910  4889c6                  MOV RSI,RAX
00e9f913  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f91b  b907000000              MOV ECX,0x7
00e9f920  ffd2                    CALL RDX
00e9f922  440f11bc2488030000      MOVUPS xmmword ptr [RSP + 0x388],XMM15
00e9f92b  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e9f933  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9f93c  0f1f4000                NOP dword ptr [RAX]
00e9f940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9f945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9f94a  e8334a5dff              CALL 0x00474382
00e9f94f  488b6d00                MOV RBP,qword ptr [RBP]
00e9f953  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e9f95b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e9f95f  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e9f963  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e9f967  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00e9f96f  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00e9f977  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00e9f97f  4889ca                  MOV RDX,RCX
00e9f982  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e9f98a  ffd2                    CALL RDX
00e9f98c  488b1424                MOV RDX,qword ptr [RSP]
00e9f990  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e9f998  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e9f9a0  488d742408              LEA RSI,[RSP + 0x8]
00e9f9a5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9f9aa  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9f9af  e81c4d5dff              CALL 0x004746d0
00e9f9b4  488b6d00                MOV RBP,qword ptr [RBP]
00e9f9b8  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e9f9c0  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e9f9c8  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e9f9d0  488db42490030000        LEA RSI,[RSP + 0x390]
00e9f9d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e9f9e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9f9e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9f9ea  e8e14c5dff              CALL 0x004746d0
00e9f9ef  488b6d00                MOV RBP,qword ptr [RBP]
00e9f9f3  4885c0                  TEST RAX,RAX
00e9f9f6  0f8515070000            JNZ 0x00ea0111
00e9f9fc  4883bc240003000000      CMP qword ptr [RSP + 0x300],0x0
00e9fa05  0f84fd060000            JZ 0x00ea0108
00e9fa0b  488d050ec90a00          LEA RAX,[0xf4c320]
00e9fa12  e8692957ff              CALL 0x00412380
00e9fa17  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e9fa1f  488d0d9aaa0900          LEA RCX,[0xf3a4c0]
00e9fa26  488908                  MOV qword ptr [RAX],RCX
00e9fa29  488d0d2022c500          LEA RCX,[0x1af1c50]
00e9fa30  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9fa34  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e9fa3c  4889c8                  MOV RAX,RCX
00e9fa3f  90                      NOP
00e9fa40  e85b0257ff              CALL 0x0040fca0
00e9fa45  488d0df4ab0900          LEA RCX,[0xf3a640]
00e9fa4c  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e9fa54  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9fa58  833d819b3f0100          CMP dword ptr [0x022995e0],0x0
00e9fa5f  90                      NOP
00e9fa60  7410                    JZ 0x00e9fa72
00e9fa62  e859425dff              CALL 0x00473cc0
00e9fa67  498903                  MOV qword ptr [R11],RAX
00e9fa6a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9fa6e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9fa72  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9fa76  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9fa7e  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9fa86  4889d1                  MOV RCX,RDX
00e9fa89  bf02000000              MOV EDI,0x2
00e9fa8e  4889fe                  MOV RSI,RDI
00e9fa91  e80ac4e7ff              CALL 0x00d1bea0
00e9fa96  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e9fa9e  6690                    NOP
00e9faa0  4881fa95750000          CMP RDX,0x7595
00e9faa7  0f84d4040000            JZ 0x00e9ff81
00e9faad  4881fa97750000          CMP RDX,0x7597
00e9fab4  0f842e030000            JZ 0x00e9fde8
00e9faba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e9fac0  4881fa98750000          CMP RDX,0x7598
00e9fac7  0f8594010000            JNZ 0x00e9fc61
00e9facd  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9fad5  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9fadc  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9fae4  ffd2                    CALL RDX
00e9fae6  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9faea  4889d8                  MOV RAX,RBX
00e9faed  ffd1                    CALL RCX
00e9faef  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e9faf7  90                      NOP
00e9faf8  bb0c000000              MOV EBX,0xc
00e9fafd  488d0599a02500          LEA RAX,[0x10f9b9d]
00e9fb04  e8f7178aff              CALL 0x00741300
00e9fb09  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9fb11  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e9fb19  488d05e0dc0a00          LEA RAX,[0xf4d800]
00e9fb20  e85b2857ff              CALL 0x00412380
00e9fb25  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e9fb2d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9fb35  488d0dd2272700          LEA RCX,[0x111230e]
00e9fb3c  488908                  MOV qword ptr [RAX],RCX
00e9fb3f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e9fb47  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e9fb4f  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e9fb57  488d05028e1900          LEA RAX,[0x1038960]
00e9fb5e  6690                    NOP
00e9fb60  e8fb8257ff              CALL 0x00417e60
00e9fb65  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9fb6d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9fb75  833d649a3f0100          CMP dword ptr [0x022995e0],0x0
00e9fb7c  750a                    JNZ 0x00e9fb88
00e9fb7e  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e9fb86  eb17                    JMP 0x00e9fb9f
00e9fb88  e833415dff              CALL 0x00473cc0
00e9fb8d  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e9fb95  498913                  MOV qword ptr [R11],RDX
00e9fb98  488b30                  MOV RSI,qword ptr [RAX]
00e9fb9b  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9fb9f  488910                  MOV qword ptr [RAX],RDX
00e9fba2  488b1def273c01          MOV RBX,qword ptr [0x02262398]
00e9fba9  488d0510f70e00          LEA RAX,[0xf8f2c0]
00e9fbb0  b9ec030000              MOV ECX,0x3ec
00e9fbb5  e8866957ff              CALL 0x00416540
00e9fbba  488b10                  MOV RDX,qword ptr [RAX]
00e9fbbd  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e9fbc1  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e9fbca  488dbc24a8010000        LEA RDI,[RSP + 0x1a8]
00e9fbd2  488d7fd0                LEA RDI,[RDI + -0x30]
00e9fbd6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9fbdf  90                      NOP
00e9fbe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9fbe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9fbea  e8a1475dff              CALL 0x00474390
00e9fbef  488b6d00                MOV RBP,qword ptr [RBP]
00e9fbf3  488d3d06292500          LEA RDI,[0x10f2500]
00e9fbfa  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00e9fc02  48c78424e001000006000000  MOV qword ptr [RSP + 0x1e0],0x6
00e9fc0e  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e9fc16  4889b424f0010000        MOV qword ptr [RSP + 0x1f0],RSI
00e9fc1e  488d051b651b00          LEA RAX,[0x1056140]
00e9fc25  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e9fc2d  e88efe56ff              CALL 0x0040fac0
00e9fc32  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e9fc3a  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e9fc3e  bbc8000000              MOV EBX,0xc8
00e9fc43  488d0df6641b00          LEA RCX,[0x1056140]
00e9fc4a  4889c7                  MOV RDI,RAX
00e9fc4d  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9fc55  ffd2                    CALL RDX
00e9fc57  4881c410040000          ADD RSP,0x410
00e9fc5e  5d                      POP RBP
00e9fc5f  90                      NOP
00e9fc60  c3                      RET
00e9fc61  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9fc69  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9fc70  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9fc78  ffd2                    CALL RDX
00e9fc7a  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9fc7e  4889d8                  MOV RAX,RBX
00e9fc81  ffd1                    CALL RCX
00e9fc83  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9fc8b  90                      NOP
00e9fc8c  bb0c000000              MOV EBX,0xc
00e9fc91  488d05059f2500          LEA RAX,[0x10f9b9d]
00e9fc98  e863168aff              CALL 0x00741300
00e9fc9d  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9fca5  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e9fcad  488d054cdb0a00          LEA RAX,[0xf4d800]
00e9fcb4  e8c72657ff              CALL 0x00412380
00e9fcb9  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e9fcc1  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9fcc9  488d0d3e262700          LEA RCX,[0x111230e]
00e9fcd0  488908                  MOV qword ptr [RAX],RCX
00e9fcd3  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e9fcdb  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e9fce3  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e9fceb  488d056e8c1900          LEA RAX,[0x1038960]
00e9fcf2  e8698157ff              CALL 0x00417e60
00e9fcf7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9fcff  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9fd07  833dd2983f0100          CMP dword ptr [0x022995e0],0x0
00e9fd0e  750a                    JNZ 0x00e9fd1a
00e9fd10  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e9fd18  eb17                    JMP 0x00e9fd31
00e9fd1a  e8a13f5dff              CALL 0x00473cc0
00e9fd1f  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e9fd27  498913                  MOV qword ptr [R11],RDX
00e9fd2a  488b30                  MOV RSI,qword ptr [RAX]
00e9fd2d  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9fd31  488910                  MOV qword ptr [RAX],RDX
00e9fd34  488b1d5d263c01          MOV RBX,qword ptr [0x02262398]
00e9fd3b  488d057ef50e00          LEA RAX,[0xf8f2c0]
00e9fd42  b9ea030000              MOV ECX,0x3ea
00e9fd47  e8f46757ff              CALL 0x00416540
00e9fd4c  488b10                  MOV RDX,qword ptr [RAX]
00e9fd4f  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e9fd53  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e9fd5c  488dbc2450010000        LEA RDI,[RSP + 0x150]
00e9fd64  488d7fd0                LEA RDI,[RDI + -0x30]
00e9fd68  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9fd6d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9fd72  e819465dff              CALL 0x00474390
00e9fd77  488b6d00                MOV RBP,qword ptr [RBP]
00e9fd7b  488d3d7e272500          LEA RDI,[0x10f2500]
00e9fd82  4889bc2480010000        MOV qword ptr [RSP + 0x180],RDI
00e9fd8a  48c784248801000006000000  MOV qword ptr [RSP + 0x188],0x6
00e9fd96  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e9fd9e  4889b42498010000        MOV qword ptr [RSP + 0x198],RSI
00e9fda6  488d0593631b00          LEA RAX,[0x1056140]
00e9fdad  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e9fdb5  e806fd56ff              CALL 0x0040fac0
00e9fdba  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e9fdc2  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e9fdc6  bbc8000000              MOV EBX,0xc8
00e9fdcb  488d0d6e631b00          LEA RCX,[0x1056140]
00e9fdd2  4889c7                  MOV RDI,RAX
00e9fdd5  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9fddd  ffd2                    CALL RDX
00e9fddf  4881c410040000          ADD RSP,0x410
00e9fde6  5d                      POP RBP
00e9fde7  c3                      RET
00e9fde8  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9fdf0  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9fdf7  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9fdff  90                      NOP
00e9fe00  ffd2                    CALL RDX
00e9fe02  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9fe06  4889d8                  MOV RAX,RBX
00e9fe09  ffd1                    CALL RCX
00e9fe0b  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e9fe13  90                      NOP
00e9fe14  bb0c000000              MOV EBX,0xc
00e9fe19  488d057d9d2500          LEA RAX,[0x10f9b9d]
00e9fe20  e8db148aff              CALL 0x00741300
00e9fe25  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9fe2d  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e9fe35  488d05c4d90a00          LEA RAX,[0xf4d800]
00e9fe3c  0f1f4000                NOP dword ptr [RAX]
00e9fe40  e83b2557ff              CALL 0x00412380
00e9fe45  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e9fe4d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9fe55  488d0db2242700          LEA RCX,[0x111230e]
00e9fe5c  488908                  MOV qword ptr [RAX],RCX
00e9fe5f  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e9fe67  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e9fe6f  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e9fe77  488d05e28a1900          LEA RAX,[0x1038960]
00e9fe7e  6690                    NOP
00e9fe80  e8db7f57ff              CALL 0x00417e60
00e9fe85  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9fe8d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9fe95  833d44973f0100          CMP dword ptr [0x022995e0],0x0
00e9fe9c  750a                    JNZ 0x00e9fea8
00e9fe9e  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9fea6  eb17                    JMP 0x00e9febf
00e9fea8  e8133e5dff              CALL 0x00473cc0
00e9fead  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9feb5  498913                  MOV qword ptr [R11],RDX
00e9feb8  488b30                  MOV RSI,qword ptr [RAX]
00e9febb  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9febf  488910                  MOV qword ptr [RAX],RDX
00e9fec2  488b1dcf243c01          MOV RBX,qword ptr [0x02262398]
00e9fec9  488d05f0f30e00          LEA RAX,[0xf8f2c0]
00e9fed0  b9ee030000              MOV ECX,0x3ee
00e9fed5  e8666657ff              CALL 0x00416540
00e9feda  488b10                  MOV RDX,qword ptr [RAX]
00e9fedd  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e9fee1  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e9feea  488dbc2400020000        LEA RDI,[RSP + 0x200]
00e9fef2  488d7fd0                LEA RDI,[RDI + -0x30]
00e9fef6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9feff  90                      NOP
00e9ff00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9ff05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9ff0a  e881445dff              CALL 0x00474390
00e9ff0f  488b6d00                MOV RBP,qword ptr [RBP]
00e9ff13  488d3de6252500          LEA RDI,[0x10f2500]
00e9ff1a  4889bc2430020000        MOV qword ptr [RSP + 0x230],RDI
00e9ff22  48c784243802000006000000  MOV qword ptr [RSP + 0x238],0x6
00e9ff2e  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e9ff36  4889b42448020000        MOV qword ptr [RSP + 0x248],RSI
00e9ff3e  488d05fb611b00          LEA RAX,[0x1056140]
00e9ff45  488d9c24f8010000        LEA RBX,[RSP + 0x1f8]
00e9ff4d  e86efb56ff              CALL 0x0040fac0
00e9ff52  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e9ff5a  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e9ff5e  bbc8000000              MOV EBX,0xc8
00e9ff63  488d0dd6611b00          LEA RCX,[0x1056140]
00e9ff6a  4889c7                  MOV RDI,RAX
00e9ff6d  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9ff75  ffd2                    CALL RDX
00e9ff77  4881c410040000          ADD RSP,0x410
00e9ff7e  5d                      POP RBP
00e9ff7f  90                      NOP
00e9ff80  c3                      RET
00e9ff81  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9ff89  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9ff90  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9ff98  ffd2                    CALL RDX
00e9ff9a  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9ff9e  4889d8                  MOV RAX,RBX
00e9ffa1  ffd1                    CALL RCX
00e9ffa3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e9ffab  90                      NOP
00e9ffac  bb0c000000              MOV EBX,0xc
00e9ffb1  488d05e59b2500          LEA RAX,[0x10f9b9d]
00e9ffb8  e843138aff              CALL 0x00741300
00e9ffbd  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9ffc5  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e9ffcd  488d052cd80a00          LEA RAX,[0xf4d800]
00e9ffd4  e8a72357ff              CALL 0x00412380
00e9ffd9  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e9ffe1  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9ffe9  488d0d1e232700          LEA RCX,[0x111230e]
00e9fff0  488908                  MOV qword ptr [RAX],RCX
00e9fff3  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e9fffb  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00ea0003  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00ea000b  488d054e891900          LEA RAX,[0x1038960]
00ea0012  e8497e57ff              CALL 0x00417e60
00ea0017  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00ea001f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00ea0027  833db2953f0100          CMP dword ptr [0x022995e0],0x0
00ea002e  750a                    JNZ 0x00ea003a
00ea0030  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00ea0038  eb17                    JMP 0x00ea0051
00ea003a  e8813c5dff              CALL 0x00473cc0
00ea003f  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00ea0047  498913                  MOV qword ptr [R11],RDX
00ea004a  488b30                  MOV RSI,qword ptr [RAX]
00ea004d  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea0051  488910                  MOV qword ptr [RAX],RDX
00ea0054  488b1d3d233c01          MOV RBX,qword ptr [0x02262398]
00ea005b  488d055ef20e00          LEA RAX,[0xf8f2c0]
00ea0062  b9ea030000              MOV ECX,0x3ea
00ea0067  e8d46457ff              CALL 0x00416540
00ea006c  488b10                  MOV RDX,qword ptr [RAX]
00ea006f  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00ea0073  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00ea007c  488dbc2458020000        LEA RDI,[RSP + 0x258]
00ea0084  488d7fd0                LEA RDI,[RDI + -0x30]
00ea0088  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea008d  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea0092  e8f9425dff              CALL 0x00474390
00ea0097  488b6d00                MOV RBP,qword ptr [RBP]
00ea009b  488d3d5e242500          LEA RDI,[0x10f2500]
00ea00a2  4889bc2488020000        MOV qword ptr [RSP + 0x288],RDI
00ea00aa  48c784249002000006000000  MOV qword ptr [RSP + 0x290],0x6
00ea00b6  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00ea00be  4889b424a0020000        MOV qword ptr [RSP + 0x2a0],RSI
00ea00c6  488d0573601b00          LEA RAX,[0x1056140]
00ea00cd  488d9c2450020000        LEA RBX,[RSP + 0x250]
00ea00d5  e8e6f956ff              CALL 0x0040fac0
00ea00da  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00ea00e2  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00ea00e6  bbc8000000              MOV EBX,0xc8
00ea00eb  488d0d4e601b00          LEA RCX,[0x1056140]
00ea00f2  4889c7                  MOV RDI,RAX
00ea00f5  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00ea00fd  ffd2                    CALL RDX
00ea00ff  4881c410040000          ADD RSP,0x410
00ea0106  5d                      POP RBP
00ea0107  c3                      RET
00ea0108  4881c410040000          ADD RSP,0x410
00ea010f  5d                      POP RBP
00ea0110  c3                      RET
00ea0111  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00ea0119  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00ea0121  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00ea0128  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00ea0130  ffd2                    CALL RDX
00ea0132  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00ea0136  4889d8                  MOV RAX,RBX
00ea0139  ffd1                    CALL RCX
00ea013b  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00ea0143  90                      NOP
00ea0144  bb0c000000              MOV EBX,0xc
00ea0149  488d054d9a2500          LEA RAX,[0x10f9b9d]
00ea0150  e8ab118aff              CALL 0x00741300
00ea0155  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00ea015d  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00ea0165  488d0594d60a00          LEA RAX,[0xf4d800]
00ea016c  e80f2257ff              CALL 0x00412380
00ea0171  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00ea0179  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00ea0181  488d0d86212700          LEA RCX,[0x111230e]
00ea0188  488908                  MOV qword ptr [RAX],RCX
00ea018b  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00ea0193  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00ea019b  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00ea01a3  488d05b6871900          LEA RAX,[0x1038960]
00ea01aa  e8b17c57ff              CALL 0x00417e60
00ea01af  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00ea01b7  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00ea01bf  833d1a943f0100          CMP dword ptr [0x022995e0],0x0
00ea01c6  750a                    JNZ 0x00ea01d2
00ea01c8  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00ea01d0  eb17                    JMP 0x00ea01e9
00ea01d2  e8e93a5dff              CALL 0x00473cc0
00ea01d7  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00ea01df  498913                  MOV qword ptr [R11],RDX
00ea01e2  488b30                  MOV RSI,qword ptr [RAX]
00ea01e5  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea01e9  488910                  MOV qword ptr [RAX],RDX
00ea01ec  488b1da5213c01          MOV RBX,qword ptr [0x02262398]
00ea01f3  488d05c6f00e00          LEA RAX,[0xf8f2c0]
00ea01fa  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00ea0202  e8396357ff              CALL 0x00416540
00ea0207  488b10                  MOV RDX,qword ptr [RAX]
00ea020a  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00ea020e  440f11bc24a8020000      MOVUPS xmmword ptr [RSP + 0x2a8],XMM15
00ea0217  488dbc24b0020000        LEA RDI,[RSP + 0x2b0]
00ea021f  488d7fd0                LEA RDI,[RDI + -0x30]
00ea0223  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea0228  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea022d  e85e415dff              CALL 0x00474390
00ea0232  488b6d00                MOV RBP,qword ptr [RBP]
00ea0236  488d3dc3222500          LEA RDI,[0x10f2500]
00ea023d  4889bc24e0020000        MOV qword ptr [RSP + 0x2e0],RDI
00ea0245  48c78424e802000006000000  MOV qword ptr [RSP + 0x2e8],0x6
00ea0251  48899424f0020000        MOV qword ptr [RSP + 0x2f0],RDX
00ea0259  4889b424f8020000        MOV qword ptr [RSP + 0x2f8],RSI
00ea0261  488d05d85e1b00          LEA RAX,[0x1056140]
00ea0268  488d9c24a8020000        LEA RBX,[RSP + 0x2a8]
00ea0270  e84bf856ff              CALL 0x0040fac0
00ea0275  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00ea027d  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00ea0281  bbc8000000              MOV EBX,0xc8
00ea0286  488d0db35e1b00          LEA RCX,[0x1056140]
00ea028d  4889c7                  MOV RDI,RAX
00ea0290  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00ea0298  ffd2                    CALL RDX
00ea029a  4881c410040000          ADD RSP,0x410
00ea02a1  5d                      POP RBP
00ea02a2  c3                      RET
00ea02a3  b807000000              MOV EAX,0x7
00ea02a8  4889d9                  MOV RCX,RBX
00ea02ab  e8703e5dff              CALL 0x00474120
00ea02b1  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea02b6  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea02bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea02c0  e87b1a5dff              CALL 0x00471d40
00ea02c5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea02ca  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea02cf  e94cf5ffff              JMP 0x00e9f820
