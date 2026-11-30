// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult
// function_id: FUNC-0xd4f680
// entry: 0xd4f680  body_end(excl): 0xd50b89
// instructions: 866

00d4f680  4c8da42458f4ffff        LEA R12,[RSP + -0xba8]
00d4f688  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4f68c  0f8694140000            JBE 0x00d50b26
00d4f692  55                      PUSH RBP
00d4f693  4889e5                  MOV RBP,RSP
00d4f696  4881ec200c0000          SUB RSP,0xc20
00d4f69d  48899c24400c0000        MOV qword ptr [RSP + 0xc40],RBX
00d4f6a5  66440fd6bc24180c0000    MOVQ qword ptr [RSP + 0xc18],XMM15
00d4f6af  48898424380c0000        MOV qword ptr [RSP + 0xc38],RAX
00d4f6b7  4c898424600c0000        MOV qword ptr [RSP + 0xc60],R8
00d4f6bf  4c898c24680c0000        MOV qword ptr [RSP + 0xc68],R9
00d4f6c7  4c899c24780c0000        MOV qword ptr [RSP + 0xc78],R11
00d4f6cf  4c899424700c0000        MOV qword ptr [RSP + 0xc70],R10
00d4f6d7  4889b424580c0000        MOV qword ptr [RSP + 0xc58],RSI
00d4f6df  4889bc24500c0000        MOV qword ptr [RSP + 0xc50],RDI
00d4f6e7  48898c24480c0000        MOV qword ptr [RSP + 0xc48],RCX
00d4f6ef  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00d4f6f7  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4f6ff  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00d4f708  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d4f714  488d05057f2900          LEA RAX,[0xfe7620]
00d4f71b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4f720  e85b2c6cff              CALL 0x00412380
00d4f725  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00d4f72d  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4f735  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4f73d  0f1f00                  NOP dword ptr [RAX]
00d4f740  e81bc2fcff              CALL 0x00d1b960
00d4f745  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00d4f74d  440f11bc24d8030000      MOVUPS xmmword ptr [RSP + 0x3d8],XMM15
00d4f756  440f11bc24e8030000      MOVUPS xmmword ptr [RSP + 0x3e8],XMM15
00d4f75f  488d0d5aad1e00          LEA RCX,[0xf3a4c0]
00d4f766  48898c24d8030000        MOV qword ptr [RSP + 0x3d8],RCX
00d4f76e  488d158b4bda00          LEA RDX,[0x1af4300]
00d4f775  48899424e0030000        MOV qword ptr [RSP + 0x3e0],RDX
00d4f77d  488b9c24600c0000        MOV RBX,qword ptr [RSP + 0xc60]
00d4f785  31c0                    XOR EAX,EAX
00d4f787  488b8c24680c0000        MOV RCX,qword ptr [RSP + 0xc68]
00d4f78f  e86ca070ff              CALL 0x00459800
00d4f794  e887056cff              CALL 0x0040fd20
00d4f799  488d0d20ad1e00          LEA RCX,[0xf3a4c0]
00d4f7a0  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00d4f7a8  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00d4f7b0  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00d4f7b8  488d9c24d8030000        LEA RBX,[RSP + 0x3d8]
00d4f7c0  bf02000000              MOV EDI,0x2
00d4f7c5  4889f9                  MOV RCX,RDI
00d4f7c8  e87351d8ff              CALL 0x00ad4940
00d4f7cd  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4f7d5  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4f7dd  488d0d93633a00          LEA RCX,[0x10f5b77]
00d4f7e4  bf08000000              MOV EDI,0x8
00d4f7e9  488bb424500c0000        MOV RSI,qword ptr [RSP + 0xc50]
00d4f7f1  4c8b8424580c0000        MOV R8,qword ptr [RSP + 0xc58]
00d4f7f9  e882fbffff              CALL 0x00d4f380
00d4f7fe  6690                    NOP
00d4f800  4885db                  TEST RBX,RBX
00d4f803  0f85d8000000            JNZ 0x00d4f8e1
00d4f809  488d0530d01f00          LEA RAX,[0xf4c840]
00d4f810  e86b2b6cff              CALL 0x00412380
00d4f815  488d0da4ac1e00          LEA RCX,[0xf3a4c0]
00d4f81c  488908                  MOV qword ptr [RAX],RCX
00d4f81f  488d0dea4ada00          LEA RCX,[0x1af4310]
00d4f826  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4f82a  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4f832  4889c1                  MOV RCX,RAX
00d4f835  bf01000000              MOV EDI,0x1
00d4f83a  4889fe                  MOV RSI,RDI
00d4f83d  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4f845  e856c6fcff              CALL 0x00d1bea0
00d4f84a  e8d189d0ff              CALL 0x00a58220
00d4f84f  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d4f857  488d0522632b00          LEA RAX,[0x1005b80]
00d4f85e  6690                    NOP
00d4f860  e81b2b6cff              CALL 0x00412380
00d4f865  48c7400823000000        MOV qword ptr [RAX + 0x8],0x23
00d4f86d  488d0d42903c00          LEA RCX,[0x11188b6]
00d4f874  488908                  MOV qword ptr [RAX],RCX
00d4f877  833d629d540100          CMP dword ptr [0x022995e0],0x0
00d4f87e  6690                    NOP
00d4f880  750a                    JNZ 0x00d4f88c
00d4f882  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00d4f88a  eb10                    JMP 0x00d4f89c
00d4f88c  e80f4472ff              CALL 0x00473ca0
00d4f891  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00d4f899  498913                  MOV qword ptr [R11],RDX
00d4f89c  48895010                MOV qword ptr [RAX + 0x10],RDX
00d4f8a0  488d15796cda00          LEA RDX,[0x1af6520]
00d4f8a7  4889942470030000        MOV qword ptr [RSP + 0x370],RDX
00d4f8af  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d4f8b7  48c78424080200009c270000  MOV qword ptr [RSP + 0x208],0x279c
00d4f8c3  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00d4f8cb  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00d4f8d3  b99c270000              MOV ECX,0x279c
00d4f8d8  4881c4200c0000          ADD RSP,0xc20
00d4f8df  5d                      POP RBP
00d4f8e0  c3                      RET
00d4f8e1  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00d4f8e9  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d4f8f1  4889bc2420020000        MOV qword ptr [RSP + 0x220],RDI
00d4f8f9  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00d4f901  4889d9                  MOV RCX,RBX
00d4f904  488d3d65493a00          LEA RDI,[0x10f4270]
00d4f90b  be07000000              MOV ESI,0x7
00d4f910  4c8b8424500c0000        MOV R8,qword ptr [RSP + 0xc50]
00d4f918  4c8b8c24580c0000        MOV R9,qword ptr [RSP + 0xc58]
00d4f920  4889c3                  MOV RBX,RAX
00d4f923  31c0                    XOR EAX,EAX
00d4f925  e8f69b70ff              CALL 0x00459520
00d4f92a  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00d4f932  4885f6                  TEST RSI,RSI
00d4f935  743c                    JZ 0x00d4f973
00d4f937  31c0                    XOR EAX,EAX
00d4f939  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00d4f941  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00d4f949  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00d4f951  4c8d0518493a00          LEA R8,[0x10f4270]
00d4f958  41b907000000            MOV R9D,0x7
00d4f95e  4c8b9424500c0000        MOV R10,qword ptr [RSP + 0xc50]
00d4f966  4c8b9c24580c0000        MOV R11,qword ptr [RSP + 0xc58]
00d4f96e  e86d9c70ff              CALL 0x004595e0
00d4f973  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4f97b  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d4f983  e898036cff              CALL 0x0040fd20
00d4f988  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00d4f990  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d4f997  488d1d93483a00          LEA RBX,[0x10f4231]
00d4f99e  488d3d1bab1e00          LEA RDI,[0xf3a4c0]
00d4f9a5  4889c6                  MOV RSI,RAX
00d4f9a8  488b8424480c0000        MOV RAX,qword ptr [RSP + 0xc48]
00d4f9b0  b907000000              MOV ECX,0x7
00d4f9b5  ffd2                    CALL RDX
00d4f9b7  488dbc24d8060000        LEA RDI,[RSP + 0x6d8]
00d4f9bf  90                      NOP
00d4f9c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f9c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f9ca  e86e4972ff              CALL 0x0047433d
00d4f9cf  488b6d00                MOV RBP,qword ptr [RBP]
00d4f9d3  488b8c24380c0000        MOV RCX,qword ptr [RSP + 0xc38]
00d4f9db  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d4f9df  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00d4f9e3  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00d4f9e7  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00d4f9ef  488bbc24500c0000        MOV RDI,qword ptr [RSP + 0xc50]
00d4f9f7  488bb424580c0000        MOV RSI,qword ptr [RSP + 0xc58]
00d4f9ff  4889ca                  MOV RDX,RCX
00d4fa02  488b8c24480c0000        MOV RCX,qword ptr [RSP + 0xc48]
00d4fa0a  ffd2                    CALL RDX
00d4fa0c  488dbc24d8060000        LEA RDI,[RSP + 0x6d8]
00d4fa14  4889e6                  MOV RSI,RSP
00d4fa17  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4fa20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4fa25  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4fa2a  e8f94b72ff              CALL 0x00474628
00d4fa2f  488b6d00                MOV RBP,qword ptr [RBP]
00d4fa33  488dbc2498050000        LEA RDI,[RSP + 0x598]
00d4fa3b  488db424d8060000        LEA RSI,[RSP + 0x6d8]
00d4fa43  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4fa48  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4fa4d  e8d64b72ff              CALL 0x00474628
00d4fa52  488b6d00                MOV RBP,qword ptr [RBP]
00d4fa56  4885c0                  TEST RAX,RAX
00d4fa59  0f8575100000            JNZ 0x00d50ad4
00d4fa5f  488b9424b0050000        MOV RDX,qword ptr [RSP + 0x5b0]
00d4fa67  4c8b9424a8050000        MOV R10,qword ptr [RSP + 0x5a8]
00d4fa6f  4885d2                  TEST RDX,RDX
00d4fa72  4c8b8424580c0000        MOV R8,qword ptr [RSP + 0xc58]
00d4fa7a  4c89c7                  MOV RDI,R8
00d4fa7d  4c0f45c2                CMOVNZ R8,RDX
00d4fa81  4c89842440020000        MOV qword ptr [RSP + 0x240],R8
00d4fa89  488bb424500c0000        MOV RSI,qword ptr [RSP + 0xc50]
00d4fa91  4889f1                  MOV RCX,RSI
00d4fa94  490f45f2                CMOVNZ RSI,R10
00d4fa98  4889b424d8020000        MOV qword ptr [RSP + 0x2d8],RSI
00d4faa0  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00d4faa8  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4fab0  49c7c1ffffffff          MOV R9,-0x1
00d4fab7  e8c44e7cff              CALL 0x00514980
00d4fabc  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d4fac4  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4facc  488d0da4473a00          LEA RCX,[0x10f4277]
00d4fad3  bf07000000              MOV EDI,0x7
00d4fad8  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d4fae0  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d4fae8  e813577cff              CALL 0x00515200
00d4faed  4885c0                  TEST RAX,RAX
00d4faf0  7d15                    JGE 0x00d4fb07
00d4faf2  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4fafa  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00d4fb02  e99e000000              JMP 0x00d4fba5
00d4fb07  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d4fb0f  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4fb17  488d0d42e1d900          LEA RCX,[0x1aedc60]
00d4fb1e  bf01000000              MOV EDI,0x1
00d4fb23  e8d8567cff              CALL 0x00515200
00d4fb28  4885c0                  TEST RAX,RAX
00d4fb2b  7d12                    JGE 0x00d4fb3f
00d4fb2d  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4fb35  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00d4fb3d  eb66                    JMP 0x00d4fba5
00d4fb3f  90                      NOP
00d4fb40  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d4fb48  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4fb50  488d0d09e1d900          LEA RCX,[0x1aedc60]
00d4fb57  bf01000000              MOV EDI,0x1
00d4fb5c  488d359513da00          LEA RSI,[0x1af0ef8]
00d4fb63  4989f8                  MOV R8,RDI
00d4fb66  49c7c1ffffffff          MOV R9,-0x1
00d4fb6d  e80e4e7cff              CALL 0x00514980
00d4fb72  90                      NOP
00d4fb73  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00d4fb7b  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00d4fb83  4889c6                  MOV RSI,RAX
00d4fb86  4989d8                  MOV R8,RBX
00d4fb89  49c7c1ffffffff          MOV R9,-0x1
00d4fb90  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00d4fb98  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4fba0  e8db4d7cff              CALL 0x00514980
00d4fba5  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4fbad  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d4fbb5  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4fbbd  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4fbc5  e896bdfcff              CALL 0x00d1b960
00d4fbca  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00d4fbd2  440f11bc24d8030000      MOVUPS xmmword ptr [RSP + 0x3d8],XMM15
00d4fbdb  440f11bc24e8030000      MOVUPS xmmword ptr [RSP + 0x3e8],XMM15
00d4fbe4  488d0dd5a81e00          LEA RCX,[0xf3a4c0]
00d4fbeb  48898c24d8030000        MOV qword ptr [RSP + 0x3d8],RCX
00d4fbf3  488d152647da00          LEA RDX,[0x1af4320]
00d4fbfa  48899424e0030000        MOV qword ptr [RSP + 0x3e0],RDX
00d4fc02  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4fc0a  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00d4fc12  e809016cff              CALL 0x0040fd20
00d4fc17  488d0da2a81e00          LEA RCX,[0xf3a4c0]
00d4fc1e  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00d4fc26  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00d4fc2e  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00d4fc36  488d9c24d8030000        LEA RBX,[RSP + 0x3d8]
00d4fc3e  bf02000000              MOV EDI,0x2
00d4fc43  4889f9                  MOV RCX,RDI
00d4fc46  e8f54cd8ff              CALL 0x00ad4940
00d4fc4b  488b8424500c0000        MOV RAX,qword ptr [RSP + 0xc50]
00d4fc53  488b9c24580c0000        MOV RBX,qword ptr [RSP + 0xc58]
00d4fc5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4fc60  e8bb006cff              CALL 0x0040fd20
00d4fc65  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00d4fc6d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d4fc74  488d1da7853a00          LEA RBX,[0x10f8222]
00d4fc7b  488d3d3ea81e00          LEA RDI,[0xf3a4c0]
00d4fc82  4889c6                  MOV RSI,RAX
00d4fc85  488b8424480c0000        MOV RAX,qword ptr [RSP + 0xc48]
00d4fc8d  b90a000000              MOV ECX,0xa
00d4fc92  ffd2                    CALL RDX
00d4fc94  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d4fc9c  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4fca4  e877006cff              CALL 0x0040fd20
00d4fca9  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00d4fcb1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d4fcb8  488d1d2f963a00          LEA RBX,[0x10f92ee]
00d4fcbf  488d3dfaa71e00          LEA RDI,[0xf3a4c0]
00d4fcc6  4889c6                  MOV RSI,RAX
00d4fcc9  488b8424480c0000        MOV RAX,qword ptr [RSP + 0xc48]
00d4fcd1  b90b000000              MOV ECX,0xb
00d4fcd6  ffd2                    CALL RDX
00d4fcd8  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4fce0  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4fce8  e833b4fcff              CALL 0x00d1b120
00d4fced  488b0dbc265101          MOV RCX,qword ptr [0x022623b0]
00d4fcf4  0f10054522db00          MOVUPS XMM0,xmmword ptr [0x01b01f40]
00d4fcfb  0f118424c8040000        MOVUPS xmmword ptr [RSP + 0x4c8],XMM0
00d4fd03  0f10054622db00          MOVUPS XMM0,xmmword ptr [0x01b01f50]
00d4fd0a  0f118424d8040000        MOVUPS xmmword ptr [RSP + 0x4d8],XMM0
00d4fd12  0f10054722db00          MOVUPS XMM0,xmmword ptr [0x01b01f60]
00d4fd19  0f118424e8040000        MOVUPS xmmword ptr [RSP + 0x4e8],XMM0
00d4fd21  0f10054822db00          MOVUPS XMM0,xmmword ptr [0x01b01f70]
00d4fd28  0f118424f8040000        MOVUPS xmmword ptr [RSP + 0x4f8],XMM0
00d4fd30  488b9424500c0000        MOV RDX,qword ptr [RSP + 0xc50]
00d4fd38  48899424d0040000        MOV qword ptr [RSP + 0x4d0],RDX
00d4fd40  488bb424580c0000        MOV RSI,qword ptr [RSP + 0xc58]
00d4fd48  4889b424d8040000        MOV qword ptr [RSP + 0x4d8],RSI
00d4fd50  48898424f0040000        MOV qword ptr [RSP + 0x4f0],RAX
00d4fd58  48899c24f8040000        MOV qword ptr [RSP + 0x4f8],RBX
00d4fd60  48c784240005000001000000  MOV qword ptr [RSP + 0x500],0x1
00d4fd6c  f20f108424c8040000      MOVSD XMM0,qword ptr [RSP + 0x4c8]
00d4fd75  488bbc24d0040000        MOV RDI,qword ptr [RSP + 0x4d0]
00d4fd7d  4c8b8424e0040000        MOV R8,qword ptr [RSP + 0x4e0]
00d4fd85  4c8b8c24e8040000        MOV R9,qword ptr [RSP + 0x4e8]
00d4fd8d  41ba01000000            MOV R10D,0x1
00d4fd93  4989c3                  MOV R11,RAX
00d4fd96  4889c8                  MOV RAX,RCX
00d4fd99  4989dc                  MOV R12,RBX
00d4fd9c  4889fb                  MOV RBX,RDI
00d4fd9f  4889f1                  MOV RCX,RSI
00d4fda2  4c89c7                  MOV RDI,R8
00d4fda5  4c89ce                  MOV RSI,R9
00d4fda8  4d89d8                  MOV R8,R11
00d4fdab  4d89e1                  MOV R9,R12
00d4fdae  e88d9bfaff              CALL 0x00cf9940
00d4fdb3  90                      NOP
00d4fdb4  440f11bc2420040000      MOVUPS xmmword ptr [RSP + 0x420],XMM15
00d4fdbd  440f11bc2428040000      MOVUPS xmmword ptr [RSP + 0x428],XMM15
00d4fdc6  440f11bc2438040000      MOVUPS xmmword ptr [RSP + 0x438],XMM15
00d4fdcf  488d0daa1e0000          LEA RCX,[0xd51c80]
00d4fdd6  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00d4fdde  48c78424300400000c000000  MOV qword ptr [RSP + 0x430],0xc
00d4fdea  488d0dac9d3a00          LEA RCX,[0x10f9b9d]
00d4fdf1  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00d4fdf9  48c784244004000010000000  MOV qword ptr [RSP + 0x440],0x10
00d4fe05  488d0d7ce33a00          LEA RCX,[0x10fe188]
00d4fe0c  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00d4fe14  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4fe1c  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4fe24  e8f778fcff              CALL 0x00d17720
00d4fe29  440f11bc24f8030000      MOVUPS xmmword ptr [RSP + 0x3f8],XMM15
00d4fe32  440f11bc2400040000      MOVUPS xmmword ptr [RSP + 0x400],XMM15
00d4fe3b  440f11bc2410040000      MOVUPS xmmword ptr [RSP + 0x410],XMM15
00d4fe44  488d0db51d0000          LEA RCX,[0xd51c00]
00d4fe4b  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00d4fe53  48c784240804000003000000  MOV qword ptr [RSP + 0x408],0x3
00d4fe5f  488d0d819c3900          LEA RCX,[0x10e9ae7]
00d4fe66  48898c2400040000        MOV qword ptr [RSP + 0x400],RCX
00d4fe6e  48899c2418040000        MOV qword ptr [RSP + 0x418],RBX
00d4fe76  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00d4fe7e  90                      NOP
00d4fe7f  488d055aa92b00          LEA RAX,[0x100a7e0]
00d4fe86  e8f5246cff              CALL 0x00412380
00d4fe8b  488b8c24680c0000        MOV RCX,qword ptr [RSP + 0xc68]
00d4fe93  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4fe97  488b9424700c0000        MOV RDX,qword ptr [RSP + 0xc70]
00d4fe9f  48895010                MOV qword ptr [RAX + 0x10],RDX
00d4fea3  833d3697540100          CMP dword ptr [0x022995e0],0x0
00d4feaa  750a                    JNZ 0x00d4feb6
00d4feac  488b9424600c0000        MOV RDX,qword ptr [RSP + 0xc60]
00d4feb4  eb10                    JMP 0x00d4fec6
00d4feb6  e8e53d72ff              CALL 0x00473ca0
00d4febb  488b9424600c0000        MOV RDX,qword ptr [RSP + 0xc60]
00d4fec3  498913                  MOV qword ptr [R11],RDX
00d4fec6  488910                  MOV qword ptr [RAX],RDX
00d4fec9  90                      NOP
00d4feca  440f11bc2480030000      MOVUPS xmmword ptr [RSP + 0x380],XMM15
00d4fed3  4c8d05c61c0000          LEA R8,[0xd51ba0]
00d4feda  4c89842480030000        MOV qword ptr [RSP + 0x380],R8
00d4fee2  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00d4feea  440f11bc24b8030000      MOVUPS xmmword ptr [RSP + 0x3b8],XMM15
00d4fef3  440f11bc24c8030000      MOVUPS xmmword ptr [RSP + 0x3c8],XMM15
00d4fefc  4c8d05450bc700          LEA R8,[0x19c0a48]
00d4ff03  4c898424b8030000        MOV qword ptr [RSP + 0x3b8],R8
00d4ff0b  4c8d842420040000        LEA R8,[RSP + 0x420]
00d4ff13  4c898424c0030000        MOV qword ptr [RSP + 0x3c0],R8
00d4ff1b  4c8d8424f8030000        LEA R8,[RSP + 0x3f8]
00d4ff23  4c898424c8030000        MOV qword ptr [RSP + 0x3c8],R8
00d4ff2b  4c8d842480030000        LEA R8,[RSP + 0x380]
00d4ff33  4c898424d0030000        MOV qword ptr [RSP + 0x3d0],R8
00d4ff3b  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00d4ff43  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4ff4b  488d8c24b8030000        LEA RCX,[RSP + 0x3b8]
00d4ff53  bf04000000              MOV EDI,0x4
00d4ff58  4889fe                  MOV RSI,RDI
00d4ff5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4ff60  e83bd0fdff              CALL 0x00d2cfa0
00d4ff65  488d1574c5da00          LEA RDX,[0x1afc4e0]
00d4ff6c  48895018                MOV qword ptr [RAX + 0x18],RDX
00d4ff70  833d6996540100          CMP dword ptr [0x022995e0],0x0
00d4ff77  740f                    JZ 0x00d4ff88
00d4ff79  488b4820                MOV RCX,qword ptr [RAX + 0x20]
00d4ff7d  0f1f00                  NOP dword ptr [RAX]
00d4ff80  e81b3d72ff              CALL 0x00473ca0
00d4ff85  49890b                  MOV qword ptr [R11],RCX
00d4ff88  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d4ff90  488d0d298e5401          LEA RCX,[0x2298dc0]
00d4ff97  48894820                MOV qword ptr [RAX + 0x20],RCX
00d4ff9b  c684240502000001        MOV byte ptr [RSP + 0x205],0x1
00d4ffa3  e8588378ff              CALL 0x004d8300
00d4ffa8  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00d4ffb0  48899c24a8030000        MOV qword ptr [RSP + 0x3a8],RBX
00d4ffb8  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00d4ffc0  e83b8378ff              CALL 0x004d8300
00d4ffc5  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d4ffcd  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00d4ffd5  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00d4ffdd  c684240602000000        MOV byte ptr [RSP + 0x206],0x0
00d4ffe5  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4ffed  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d4fff5  e8e687fcff              CALL 0x00d187e0
00d4fffa  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d50002  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d5000a  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d50012  e80977fcff              CALL 0x00d17720
00d50017  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d5001f  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d50027  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d5002f  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d50037  e824adfcff              CALL 0x00d1ad60
00d5003c  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00d50044  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00d5004c  48c784242802000000000000  MOV qword ptr [RSP + 0x228],0x0
00d50058  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d50060  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d50068  e8b3a4fcff              CALL 0x00d1a520
00d5006d  488b0d3c235101          MOV RCX,qword ptr [0x022623b0]
00d50074  0f57c0                  XORPS XMM0,XMM0
00d50077  f2480f2ac0              CVTSI2SD XMM0,RAX
00d5007c  0f100d3d1edb00          MOVUPS XMM1,xmmword ptr [0x01b01ec0]
00d50083  0f118c2488040000        MOVUPS xmmword ptr [RSP + 0x488],XMM1
00d5008b  0f100d3e1edb00          MOVUPS XMM1,xmmword ptr [0x01b01ed0]
00d50092  0f118c2498040000        MOVUPS xmmword ptr [RSP + 0x498],XMM1
00d5009a  0f100d3f1edb00          MOVUPS XMM1,xmmword ptr [0x01b01ee0]
00d500a1  0f118c24a8040000        MOVUPS xmmword ptr [RSP + 0x4a8],XMM1
00d500a9  0f100d401edb00          MOVUPS XMM1,xmmword ptr [0x01b01ef0]
00d500b0  0f118c24b8040000        MOVUPS xmmword ptr [RSP + 0x4b8],XMM1
00d500b8  f20f11842488040000      MOVSD qword ptr [RSP + 0x488],XMM0
00d500c1  488b8424500c0000        MOV RAX,qword ptr [RSP + 0xc50]
00d500c9  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d500d1  488b9424580c0000        MOV RDX,qword ptr [RSP + 0xc58]
00d500d9  4889942498040000        MOV qword ptr [RSP + 0x498],RDX
00d500e1  4c8b842400030000        MOV R8,qword ptr [RSP + 0x300]
00d500e9  4c898424b0040000        MOV qword ptr [RSP + 0x4b0],R8
00d500f1  4c8b8c2460020000        MOV R9,qword ptr [RSP + 0x260]
00d500f9  4c898c24b8040000        MOV qword ptr [RSP + 0x4b8],R9
00d50101  48c78424c004000001000000  MOV qword ptr [RSP + 0x4c0],0x1
00d5010d  f20f10842488040000      MOVSD XMM0,qword ptr [RSP + 0x488]
00d50116  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d5011e  488bbc24a0040000        MOV RDI,qword ptr [RSP + 0x4a0]
00d50126  488bb424a8040000        MOV RSI,qword ptr [RSP + 0x4a8]
00d5012e  41ba01000000            MOV R10D,0x1
00d50134  4889c8                  MOV RAX,RCX
00d50137  4889d1                  MOV RCX,RDX
00d5013a  e80198faff              CALL 0x00cf9940
00d5013f  488dbc24180a0000        LEA RDI,[RSP + 0xa18]
00d50147  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d5014c  488d6c24f0              LEA RBP,[RSP + -0x10]
00d50151  e8a24172ff              CALL 0x004742f8
00d50156  488b6d00                MOV RBP,qword ptr [RBP]
00d5015a  e80170fcff              CALL 0x00d17160
00d5015f  488dbc24180a0000        LEA RDI,[RSP + 0xa18]
00d50167  4889e6                  MOV RSI,RSP
00d5016a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d5016f  488d6c24f0              LEA RBP,[RSP + -0x10]
00d50174  e8074472ff              CALL 0x00474580
00d50179  488b6d00                MOV RBP,qword ptr [RBP]
00d5017d  488dbc2418080000        LEA RDI,[RSP + 0x818]
00d50185  488db424180a0000        LEA RSI,[RSP + 0xa18]
00d5018d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d50196  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d5019f  90                      NOP
00d501a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d501a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d501aa  e8d14372ff              CALL 0x00474580
00d501af  488b6d00                MOV RBP,qword ptr [RBP]
00d501b3  4885c0                  TEST RAX,RAX
00d501b6  7407                    JZ 0x00d501bf
00d501b8  ba58020000              MOV EDX,0x258
00d501bd  eb32                    JMP 0x00d501f1
00d501bf  488b9c2410090000        MOV RBX,qword ptr [RSP + 0x910]
00d501c7  488d0572c22300          LEA RAX,[0xf8c440]
00d501ce  488d0d58793b00          LEA RCX,[0x1107b2d]
00d501d5  bf17000000              MOV EDI,0x17
00d501da  e8a1786cff              CALL 0x00417a80
00d501df  90                      NOP
00d501e0  84db                    TEST BL,BL
00d501e2  7408                    JZ 0x00d501ec
00d501e4  488b10                  MOV RDX,qword ptr [RAX]
00d501e7  4885d2                  TEST RDX,RDX
00d501ea  7f05                    JG 0x00d501f1
00d501ec  ba58020000              MOV EDX,0x258
00d501f1  4869ca00ca9a3b          IMUL RCX,RDX,0x3b9aca00
00d501f8  488d05b105db00          LEA RAX,[0x1b007b0]
00d501ff  488d1dba8b5401          LEA RBX,[0x2298dc0]
00d50206  e855e87eff              CALL 0x0053ea60
00d5020b  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d50213  48899c24f0020000        MOV qword ptr [RSP + 0x2f0],RBX
00d5021b  48898c24180c0000        MOV qword ptr [RSP + 0xc18],RCX
00d50223  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d5022b  488dbc2408050000        LEA RDI,[RSP + 0x508]
00d50233  488d7fd0                LEA RDI,[RDI + -0x30]
00d50237  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d50240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d50245  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5024a  e82a4172ff              CALL 0x00474379
00d5024f  488b6d00                MOV RBP,qword ptr [RBP]
00d50253  488d1546090000          LEA RDX,[0xd50ba0]
00d5025a  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00d50262  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00d5026a  4889942410050000        MOV qword ptr [RSP + 0x510],RDX
00d50272  488bb424480c0000        MOV RSI,qword ptr [RSP + 0xc48]
00d5027a  4889b42418050000        MOV qword ptr [RSP + 0x518],RSI
00d50282  488bbc24580c0000        MOV RDI,qword ptr [RSP + 0xc58]
00d5028a  4889bc2428050000        MOV qword ptr [RSP + 0x528],RDI
00d50292  4c8b8424500c0000        MOV R8,qword ptr [RSP + 0xc50]
00d5029a  4c89842420050000        MOV qword ptr [RSP + 0x520],R8
00d502a2  4c8d8c2406020000        LEA R9,[RSP + 0x206]
00d502aa  4c898c2430050000        MOV qword ptr [RSP + 0x530],R9
00d502b2  4c8d8c2405020000        LEA R9,[RSP + 0x205]
00d502ba  4c898c2438050000        MOV qword ptr [RSP + 0x538],R9
00d502c2  4c8d8c24a0030000        LEA R9,[RSP + 0x3a0]
00d502ca  4c898c2440050000        MOV qword ptr [RSP + 0x540],R9
00d502d2  4c8b8c2460020000        MOV R9,qword ptr [RSP + 0x260]
00d502da  4c898c2450050000        MOV qword ptr [RSP + 0x550],R9
00d502e2  4c8b8c2400030000        MOV R9,qword ptr [RSP + 0x300]
00d502ea  4c898c2448050000        MOV qword ptr [RSP + 0x548],R9
00d502f2  4c8d8c2428020000        LEA R9,[RSP + 0x228]
00d502fa  4c898c2458050000        MOV qword ptr [RSP + 0x558],R9
00d50302  4c8b8c2458020000        MOV R9,qword ptr [RSP + 0x258]
00d5030a  4c898c2460050000        MOV qword ptr [RSP + 0x560],R9
00d50312  4c8b8c2418020000        MOV R9,qword ptr [RSP + 0x218]
00d5031a  4c898c2470050000        MOV qword ptr [RSP + 0x570],R9
00d50322  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00d5032a  4c898c2468050000        MOV qword ptr [RSP + 0x568],R9
00d50332  4c8d8c2498050000        LEA R9,[RSP + 0x598]
00d5033a  4c898c2478050000        MOV qword ptr [RSP + 0x578],R9
00d50342  4c8b8c2468030000        MOV R9,qword ptr [RSP + 0x368]
00d5034a  4c898c2480050000        MOV qword ptr [RSP + 0x580],R9
00d50352  4c8b8c24780c0000        MOV R9,qword ptr [RSP + 0xc78]
00d5035a  4c898c2488050000        MOV qword ptr [RSP + 0x588],R9
00d50362  4c8b8c24300c0000        MOV R9,qword ptr [RSP + 0xc30]
00d5036a  4c898c2490050000        MOV qword ptr [RSP + 0x590],R9
00d50372  488b8c24680c0000        MOV RCX,qword ptr [RSP + 0xc68]
00d5037a  488d842490020000        LEA RAX,[RSP + 0x290]
00d50382  488b9c24600c0000        MOV RBX,qword ptr [RSP + 0xc60]
00d5038a  e8719470ff              CALL 0x00459800
00d5038f  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d50397  4889c7                  MOV RDI,RAX
00d5039a  4889de                  MOV RSI,RBX
00d5039d  4c8d842408050000        LEA R8,[RSP + 0x508]
00d503a5  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00d503ad  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d503b5  e886cdfdff              CALL 0x00d2d140
00d503ba  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d503c2  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00d503ca  e8317f78ff              CALL 0x004d8300
00d503cf  488bbc2488020000        MOV RDI,qword ptr [RSP + 0x288]
00d503d7  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d503df  4c8b842440030000        MOV R8,qword ptr [RSP + 0x340]
00d503e7  e8547878ff              CALL 0x004d7c40
00d503ec  4889c2                  MOV RDX,RAX
00d503ef  48c1f83f                SAR RAX,0x3f
00d503f3  4889c1                  MOV RCX,RAX
00d503f6  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d50400  48f7ea                  IMUL RDX
00d50403  48c1fa12                SAR RDX,0x12
00d50407  4829ca                  SUB RDX,RCX
00d5040a  4889d0                  MOV RAX,RDX
00d5040d  e88ef86bff              CALL 0x0040fca0
00d50412  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00d5041a  488bb270010000          MOV RSI,qword ptr [RDX + 0x170]
00d50421  488d1de67d3a00          LEA RBX,[0x10f820e]
00d50428  b90a000000              MOV ECX,0xa
00d5042d  488d3dcca21e00          LEA RDI,[0xf3a700]
00d50434  4989c0                  MOV R8,RAX
00d50437  488b8424480c0000        MOV RAX,qword ptr [RSP + 0xc48]
00d5043f  4989f1                  MOV R9,RSI
00d50442  4c89c6                  MOV RSI,R8
00d50445  41ffd1                  CALL R9
00d50448  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00d50450  e84bf86bff              CALL 0x0040fca0
00d50455  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00d5045d  488bb270010000          MOV RSI,qword ptr [RDX + 0x170]
00d50464  488d1dfa223b00          LEA RBX,[0x1102765]
00d5046b  b913000000              MOV ECX,0x13
00d50470  488d3d89a21e00          LEA RDI,[0xf3a700]
00d50477  4989c0                  MOV R8,RAX
00d5047a  488b8424480c0000        MOV RAX,qword ptr [RSP + 0xc48]
00d50482  4989f1                  MOV R9,RSI
00d50485  4c89c6                  MOV RSI,R8
00d50488  41ffd1                  CALL R9
00d5048b  80bc240502000000        CMP byte ptr [RSP + 0x205],0x0
00d50493  0f84c0000000            JZ 0x00d50559
00d50499  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d504a1  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d504a9  e81270fcff              CALL 0x00d174c0
00d504ae  84c0                    TEST AL,AL
00d504b0  0f85a3000000            JNZ 0x00d50559
00d504b6  488b05f31e5101          MOV RAX,qword ptr [0x022623b0]
00d504bd  90                      NOP
00d504be  440f11bc2448040000      MOVUPS xmmword ptr [RSP + 0x448],XMM15
00d504c7  440f11bc2458040000      MOVUPS xmmword ptr [RSP + 0x458],XMM15
00d504d0  440f11bc2468040000      MOVUPS xmmword ptr [RSP + 0x468],XMM15
00d504d9  440f11bc2478040000      MOVUPS xmmword ptr [RSP + 0x478],XMM15
00d504e2  f20f100d8e09da00        MOVSD XMM1,qword ptr [0x01af0e78]
00d504ea  f20f118c2448040000      MOVSD qword ptr [RSP + 0x448],XMM1
00d504f3  488b9c24500c0000        MOV RBX,qword ptr [RSP + 0xc50]
00d504fb  48899c2450040000        MOV qword ptr [RSP + 0x450],RBX
00d50503  488b8c24580c0000        MOV RCX,qword ptr [RSP + 0xc58]
00d5050b  48898c2458040000        MOV qword ptr [RSP + 0x458],RCX
00d50513  488d3d1eaf3a00          LEA RDI,[0x10fb438]
00d5051a  4889bc2460040000        MOV qword ptr [RSP + 0x460],RDI
00d50522  48c78424680400000d000000  MOV qword ptr [RSP + 0x468],0xd
00d5052e  f20f10842448040000      MOVSD XMM0,qword ptr [RSP + 0x448]
00d50537  4c8b842470040000        MOV R8,qword ptr [RSP + 0x470]
00d5053f  4c8b8c2478040000        MOV R9,qword ptr [RSP + 0x478]
00d50547  4c8b942480040000        MOV R10,qword ptr [RSP + 0x480]
00d5054f  be0d000000              MOV ESI,0xd
00d50554  e8e793faff              CALL 0x00cf9940
00d50559  488d0580b81f00          LEA RAX,[0xf4bde0]
00d50560  e81b1e6cff              CALL 0x00412380
00d50565  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d5056d  66c700656e              MOV word ptr [RAX],0x6e65
00d50572  c6400264                MOV byte ptr [RAX + 0x2],0x64
00d50576  488d0503202000          LEA RAX,[0xf52580]
00d5057d  0f1f00                  NOP dword ptr [RAX]
00d50580  e8fb1d6cff              CALL 0x00412380
00d50585  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00d5058d  66c7006f6b              MOV word ptr [RAX],0x6b6f
00d50592  488d05875a3100          LEA RAX,[0x1066020]
00d50599  e8e21d6cff              CALL 0x00412380
00d5059e  48c7405003000000        MOV qword ptr [RAX + 0x50],0x3
00d505a6  48c7405803000000        MOV qword ptr [RAX + 0x58],0x3
00d505ae  833d2b90540100          CMP dword ptr [0x022995e0],0x0
00d505b5  750b                    JNZ 0x00d505c2
00d505b7  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00d505bf  90                      NOP
00d505c0  eb10                    JMP 0x00d505d2
00d505c2  e8d93672ff              CALL 0x00473ca0
00d505c7  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00d505cf  49890b                  MOV qword ptr [R11],RCX
00d505d2  48894848                MOV qword ptr [RAX + 0x48],RCX
00d505d6  48c7403802000000        MOV qword ptr [RAX + 0x38],0x2
00d505de  48c7404002000000        MOV qword ptr [RAX + 0x40],0x2
00d505e6  833df38f540100          CMP dword ptr [0x022995e0],0x0
00d505ed  750a                    JNZ 0x00d505f9
00d505ef  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d505f7  eb10                    JMP 0x00d50609
00d505f9  e8a23672ff              CALL 0x00473ca0
00d505fe  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d50606  49890b                  MOV qword ptr [R11],RCX
00d50609  48894830                MOV qword ptr [RAX + 0x30],RCX
00d5060d  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00d50615  488b8424300c0000        MOV RAX,qword ptr [RSP + 0xc30]
00d5061d  488d9c2460030000        LEA RBX,[RSP + 0x360]
00d50625  e8b69e6bff              CALL 0x0040a4e0
00d5062a  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00d50632  4885c9                  TEST RCX,RCX
00d50635  0f844e040000            JZ 0x00d50a89
00d5063b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d5063f  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d50647  ffd2                    CALL RDX
00d50649  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d50651  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d50659  b8ad010000              MOV EAX,0x1ad
00d5065e  6690                    NOP
00d50660  e8fb5fa6ff              CALL 0x007b6660
00d50665  4889c1                  MOV RCX,RAX
00d50668  4889df                  MOV RDI,RBX
00d5066b  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d50673  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d5067b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d50680  e87b4b7cff              CALL 0x00515200
00d50685  4885c0                  TEST RAX,RAX
00d50688  0f8c30020000            JL 0x00d508be
00d5068e  440f11bc2490030000      MOVUPS xmmword ptr [RSP + 0x390],XMM15
00d50697  488b8424500c0000        MOV RAX,qword ptr [RSP + 0xc50]
00d5069f  488b9c24580c0000        MOV RBX,qword ptr [RSP + 0xc58]
00d506a7  e874f66bff              CALL 0x0040fd20
00d506ac  488d0d0d9e1e00          LEA RCX,[0xf3a4c0]
00d506b3  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00d506bb  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00d506c3  488d059d8c3a00          LEA RAX,[0x10f9367]
00d506ca  bb0b000000              MOV EBX,0xb
00d506cf  bf01000000              MOV EDI,0x1
00d506d4  4889fe                  MOV RSI,RDI
00d506d7  488d8c2490030000        LEA RCX,[RSP + 0x390]
00d506df  90                      NOP
00d506e0  e8dbfa7aff              CALL 0x005001c0
00d506e5  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d506ed  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d506f5  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00d506fd  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d50701  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d50709  ffd2                    CALL RDX
00d5070b  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d50713  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d5071b  488d05febb1f00          LEA RAX,[0xf4c320]
00d50722  e8591c6cff              CALL 0x00412380
00d50727  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d5072f  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d50737  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00d5073f  90                      NOP
00d50740  e8dbf56bff              CALL 0x0040fd20
00d50745  488d0d749d1e00          LEA RCX,[0xf3a4c0]
00d5074c  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00d50754  48890a                  MOV qword ptr [RDX],RCX
00d50757  833d828e540100          CMP dword ptr [0x022995e0],0x0
00d5075e  6690                    NOP
00d50760  7410                    JZ 0x00d50772
00d50762  e8593572ff              CALL 0x00473cc0
00d50767  498903                  MOV qword ptr [R11],RAX
00d5076a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d5076e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d50772  48894208                MOV qword ptr [RDX + 0x8],RAX
00d50776  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00d5077e  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d50786  e895f56bff              CALL 0x0040fd20
00d5078b  488d0d2e9d1e00          LEA RCX,[0xf3a4c0]
00d50792  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00d5079a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d5079e  833d3b8e540100          CMP dword ptr [0x022995e0],0x0
00d507a5  7410                    JZ 0x00d507b7
00d507a7  e8143572ff              CALL 0x00473cc0
00d507ac  498903                  MOV qword ptr [R11],RAX
00d507af  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d507b3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d507b7  48894218                MOV qword ptr [RDX + 0x18],RAX
00d507bb  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d507c3  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d507cb  4889d1                  MOV RCX,RDX
00d507ce  bf02000000              MOV EDI,0x2
00d507d3  4889fe                  MOV RSI,RDI
00d507d6  e8c5b6fcff              CALL 0x00d1bea0
00d507db  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d507e3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d507e7  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d507ef  ffd2                    CALL RDX
00d507f1  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00d507f9  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d50801  e81a7ad0ff              CALL 0x00a58220
00d50806  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d5080e  488d056b532b00          LEA RAX,[0x1005b80]
00d50815  e8661b6cff              CALL 0x00412380
00d5081a  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00d50822  48895008                MOV qword ptr [RAX + 0x8],RDX
00d50826  833db38d540100          CMP dword ptr [0x022995e0],0x0
00d5082d  7513                    JNZ 0x00d50842
00d5082f  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00d50837  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d5083f  90                      NOP
00d50840  eb1c                    JMP 0x00d5085e
00d50842  e8793472ff              CALL 0x00473cc0
00d50847  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00d5084f  49890b                  MOV qword ptr [R11],RCX
00d50852  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d5085a  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d5085e  488908                  MOV qword ptr [RAX],RCX
00d50861  48895810                MOV qword ptr [RAX + 0x10],RBX
00d50865  488d0db45cda00          LEA RCX,[0x1af6520]
00d5086c  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00d50874  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d5087c  48c78424080200009f270000  MOV qword ptr [RSP + 0x208],0x279f
00d50888  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d50890  488b9424180c0000        MOV RDX,qword ptr [RSP + 0xc18]
00d50898  488b02                  MOV RAX,qword ptr [RDX]
00d5089b  ffd0                    CALL RAX
00d5089d  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d508a5  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00d508ad  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00d508b5  4881c4200c0000          ADD RSP,0xc20
00d508bc  5d                      POP RBP
00d508bd  c3                      RET
00d508be  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00d508c6  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d508ca  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d508d2  ffd2                    CALL RDX
00d508d4  488d0dadd53a00          LEA RCX,[0x10fde88]
00d508db  bf10000000              MOV EDI,0x10
00d508e0  e81b497cff              CALL 0x00515200
00d508e5  4885c0                  TEST RAX,RAX
00d508e8  0f8db9000000            JGE 0x00d509a7
00d508ee  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00d508f6  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d508fa  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d50902  ffd2                    CALL RDX
00d50904  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d5090c  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d50914  488d0505ba1f00          LEA RAX,[0xf4c320]
00d5091b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d50920  e85b1a6cff              CALL 0x00412380
00d50925  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d5092d  488d0d8c9b1e00          LEA RCX,[0xf3a4c0]
00d50934  488908                  MOV qword ptr [RAX],RCX
00d50937  488d15f239da00          LEA RDX,[0x1af4330]
00d5093e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d50942  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d5094a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00d50952  e8c9f36bff              CALL 0x0040fd20
00d50957  488d0d629b1e00          LEA RCX,[0xf3a4c0]
00d5095e  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d50966  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d5096a  833d6f8c540100          CMP dword ptr [0x022995e0],0x0
00d50971  7410                    JZ 0x00d50983
00d50973  e8483372ff              CALL 0x00473cc0
00d50978  498903                  MOV qword ptr [R11],RAX
00d5097b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d5097f  4d894308                MOV qword ptr [R11 + 0x8],R8
00d50983  48894218                MOV qword ptr [RDX + 0x18],RAX
00d50987  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d5098f  488b9c24480c0000        MOV RBX,qword ptr [RSP + 0xc48]
00d50997  4889d1                  MOV RCX,RDX
00d5099a  bf02000000              MOV EDI,0x2
00d5099f  4889fe                  MOV RSI,RDI
00d509a2  e8f9b4fcff              CALL 0x00d1bea0
00d509a7  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00d509af  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d509b3  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d509bb  ffd1                    CALL RCX
00d509bd  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00d509c5  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00d509cd  e84e78d0ff              CALL 0x00a58220
00d509d2  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d509da  488d059f512b00          LEA RAX,[0x1005b80]
00d509e1  e89a196cff              CALL 0x00412380
00d509e6  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d509ee  48894808                MOV qword ptr [RAX + 0x8],RCX
00d509f2  833de78b540100          CMP dword ptr [0x022995e0],0x0
00d509f9  7512                    JNZ 0x00d50a0d
00d509fb  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00d50a03  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d50a0b  eb1c                    JMP 0x00d50a29
00d50a0d  e8ae3272ff              CALL 0x00473cc0
00d50a12  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00d50a1a  49890b                  MOV qword ptr [R11],RCX
00d50a1d  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d50a25  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d50a29  488908                  MOV qword ptr [RAX],RCX
00d50a2c  48895810                MOV qword ptr [RAX + 0x10],RBX
00d50a30  488d0de95ada00          LEA RCX,[0x1af6520]
00d50a37  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00d50a3f  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d50a47  48c78424080200009d270000  MOV qword ptr [RSP + 0x208],0x279d
00d50a53  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d50a5b  488b9424180c0000        MOV RDX,qword ptr [RSP + 0xc18]
00d50a63  488b02                  MOV RAX,qword ptr [RDX]
00d50a66  ffd0                    CALL RAX
00d50a68  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d50a70  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00d50a78  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00d50a80  4881c4200c0000          ADD RSP,0xc20
00d50a87  5d                      POP RBP
00d50a88  c3                      RET
00d50a89  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00d50a92  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d50a9e  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d50aa6  488b9424180c0000        MOV RDX,qword ptr [RSP + 0xc18]
00d50aae  488b02                  MOV RAX,qword ptr [RDX]
00d50ab1  ffd0                    CALL RAX
00d50ab3  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d50abb  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00d50ac3  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00d50acb  4881c4200c0000          ADD RSP,0xc20
00d50ad2  5d                      POP RBP
00d50ad3  c3                      RET
00d50ad4  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00d50adc  48899c2478030000        MOV qword ptr [RSP + 0x378],RBX
00d50ae4  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00d50aec  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00d50af4  4881c4200c0000          ADD RSP,0xc20
00d50afb  5d                      POP RBP
00d50afc  c3                      RET
00d50b26  4889442410              MOV qword ptr [RSP + 0x10],RAX
00d50b2b  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00d50b30  48894c2420              MOV qword ptr [RSP + 0x20],RCX
00d50b35  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00d50b3a  4889742430              MOV qword ptr [RSP + 0x30],RSI
00d50b3f  4c89442438              MOV qword ptr [RSP + 0x38],R8
00d50b44  4c894c2440              MOV qword ptr [RSP + 0x40],R9
00d50b49  4c89542448              MOV qword ptr [RSP + 0x48],R10
00d50b4e  4c895c2450              MOV qword ptr [RSP + 0x50],R11
00d50b53  e8881272ff              CALL 0x00471de0
00d50b58  488b442410              MOV RAX,qword ptr [RSP + 0x10]
00d50b5d  488b5c2418              MOV RBX,qword ptr [RSP + 0x18]
00d50b62  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d50b67  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00d50b6c  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d50b71  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d50b76  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00d50b7b  4c8b542448              MOV R10,qword ptr [RSP + 0x48]
00d50b80  4c8b5c2450              MOV R11,qword ptr [RSP + 0x50]
00d50b85  e9f6eaffff              JMP 0x00d4f680
