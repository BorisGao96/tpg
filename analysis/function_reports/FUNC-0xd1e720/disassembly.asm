// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetKeyInfo
// function_id: FUNC-0xd1e720
// entry: 0xd1e720  body_end(excl): 0xd1f811
// instructions: 780

00d1e720  4c8da424b8f8ffff        LEA R12,[RSP + -0x748]
00d1e728  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1e72c  0f8681100000            JBE 0x00d1f7b3
00d1e732  55                      PUSH RBP
00d1e733  4889e5                  MOV RBP,RSP
00d1e736  4881ecc0070000          SUB RSP,0x7c0
00d1e73d  66440fd6bc24b8070000    MOVQ qword ptr [RSP + 0x7b8],XMM15
00d1e747  48898c2468080000        MOV qword ptr [RSP + 0x868],RCX
00d1e74f  48899c2460080000        MOV qword ptr [RSP + 0x860],RBX
00d1e757  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d1e75f  440f11bc24d0070000      MOVUPS xmmword ptr [RSP + 0x7d0],XMM15
00d1e768  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d1e770  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1e779  0f1f8000000000          NOP dword ptr [RAX]
00d1e780  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e785  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e78a  e8f35b75ff              CALL 0x00474382
00d1e78f  488b6d00                MOV RBP,qword ptr [RBP]
00d1e793  440f11bc2438030000      MOVUPS xmmword ptr [RSP + 0x338],XMM15
00d1e79c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d1e7a8  4889d8                  MOV RAX,RBX
00d1e7ab  4889cb                  MOV RBX,RCX
00d1e7ae  e82dc4ffff              CALL 0x00d1abe0
00d1e7b3  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d1e7bb  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d1e7c3  488d05563e3200          LEA RAX,[0x1042620]
00d1e7ca  e8b13b6fff              CALL 0x00412380
00d1e7cf  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d1e7d7  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1e7df  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1e7e7  e894feffff              CALL 0x00d1e680
00d1e7ec  4885c0                  TEST RAX,RAX
00d1e7ef  7466                    JZ 0x00d1e857
00d1e7f1  48833800                CMP qword ptr [RAX],0x0
00d1e7f5  7560                    JNZ 0x00d1e857
00d1e7f7  488b10                  MOV RDX,qword ptr [RAX]
00d1e7fa  48899424d0070000        MOV qword ptr [RSP + 0x7d0],RDX
00d1e802  488d7008                LEA RSI,[RAX + 0x8]
00d1e806  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d1e80e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1e817  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1e820  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e825  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e82a  e8a15e75ff              CALL 0x004746d0
00d1e82f  488b6d00                MOV RBP,qword ptr [RBP]
00d1e833  440f11bc2438030000      MOVUPS xmmword ptr [RSP + 0x338],XMM15
00d1e83c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d1e848  31c0                    XOR EAX,EAX
00d1e84a  31db                    XOR EBX,EBX
00d1e84c  31c9                    XOR ECX,ECX
00d1e84e  4881c4c0070000          ADD RSP,0x7c0
00d1e855  5d                      POP RBP
00d1e856  c3                      RET
00d1e857  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d1e85f  4889942478030000        MOV qword ptr [RSP + 0x378],RDX
00d1e867  488bb42478020000        MOV RSI,qword ptr [RSP + 0x278]
00d1e86f  4889b42480030000        MOV qword ptr [RSP + 0x380],RSI
00d1e877  488d0562735401          LEA RAX,[0x2265be0]
00d1e87e  488d1d3bbc2100          LEA RBX,[0xf3a4c0]
00d1e885  488d8c2478030000        LEA RCX,[RSP + 0x378]
00d1e88d  e88ee975ff              CALL 0x0047d220
00d1e892  84c9                    TEST CL,CL
00d1e894  7449                    JZ 0x00d1e8df
00d1e896  4885c0                  TEST RAX,RAX
00d1e899  7435                    JZ 0x00d1e8d0
00d1e89b  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d1e8a2  7523                    JNZ 0x00d1e8c7
00d1e8a4  488d1515bc2100          LEA RDX,[0xf3a4c0]
00d1e8ab  4839d0                  CMP RAX,RDX
00d1e8ae  7527                    JNZ 0x00d1e8d7
00d1e8b0  488b13                  MOV RDX,qword ptr [RBX]
00d1e8b3  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d1e8b7  31c0                    XOR EAX,EAX
00d1e8b9  4889d3                  MOV RBX,RDX
00d1e8bc  0f1f4000                NOP dword ptr [RAX]
00d1e8c0  e8fbb073ff              CALL 0x004599c0
00d1e8c5  eb1e                    JMP 0x00d1e8e5
00d1e8c7  488d15f2bb2100          LEA RDX,[0xf3a4c0]
00d1e8ce  eb07                    JMP 0x00d1e8d7
00d1e8d0  488d15e9bb2100          LEA RDX,[0xf3a4c0]
00d1e8d7  31c9                    XOR ECX,ECX
00d1e8d9  31db                    XOR EBX,EBX
00d1e8db  31c0                    XOR EAX,EAX
00d1e8dd  eb06                    JMP 0x00d1e8e5
00d1e8df  31c0                    XOR EAX,EAX
00d1e8e1  31c9                    XOR ECX,ECX
00d1e8e3  31db                    XOR EBX,EBX
00d1e8e5  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d1e8ed  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d1e8f5  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d1e8fd  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d1e905  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00d1e90d  488bb42478020000        MOV RSI,qword ptr [RSP + 0x278]
00d1e915  4889b42470030000        MOV qword ptr [RSP + 0x370],RSI
00d1e91d  488d05dc725401          LEA RAX,[0x2265c00]
00d1e924  488d1d95bb2100          LEA RBX,[0xf3a4c0]
00d1e92b  488d8c2468030000        LEA RCX,[RSP + 0x368]
00d1e933  e8e8e875ff              CALL 0x0047d220
00d1e938  84c9                    TEST CL,CL
00d1e93a  7437                    JZ 0x00d1e973
00d1e93c  0f1f4000                NOP dword ptr [RAX]
00d1e940  4885c0                  TEST RAX,RAX
00d1e943  7423                    JZ 0x00d1e968
00d1e945  81781043ddd699          CMP dword ptr [RAX + 0x10],0x99d6dd43
00d1e94c  7511                    JNZ 0x00d1e95f
00d1e94e  488d0dabbd2100          LEA RCX,[0xf3a700]
00d1e955  4839c8                  CMP RAX,RCX
00d1e958  7515                    JNZ 0x00d1e96f
00d1e95a  488b03                  MOV RAX,qword ptr [RBX]
00d1e95d  eb16                    JMP 0x00d1e975
00d1e95f  488d0d9abd2100          LEA RCX,[0xf3a700]
00d1e966  eb07                    JMP 0x00d1e96f
00d1e968  488d0d91bd2100          LEA RCX,[0xf3a700]
00d1e96f  31c0                    XOR EAX,EAX
00d1e971  eb02                    JMP 0x00d1e975
00d1e973  31c0                    XOR EAX,EAX
00d1e975  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d1e97d  488dbc24b8050000        LEA RDI,[RSP + 0x5b8]
00d1e985  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e98a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e98f  e8645975ff              CALL 0x004742f8
00d1e994  488b6d00                MOV RBP,qword ptr [RBP]
00d1e998  e8c387ffff              CALL 0x00d17160
00d1e99d  488dbc24b8050000        LEA RDI,[RSP + 0x5b8]
00d1e9a5  4889e6                  MOV RSI,RSP
00d1e9a8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e9ad  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e9b2  e8c95b75ff              CALL 0x00474580
00d1e9b7  488b6d00                MOV RBP,qword ptr [RBP]
00d1e9bb  488dbc24b8030000        LEA RDI,[RSP + 0x3b8]
00d1e9c3  488db424b8050000        LEA RSI,[RSP + 0x5b8]
00d1e9cb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e9d0  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e9d5  e8a65b75ff              CALL 0x00474580
00d1e9da  488b6d00                MOV RBP,qword ptr [RBP]
00d1e9de  6690                    NOP
00d1e9e0  4885c0                  TEST RAX,RAX
00d1e9e3  7407                    JZ 0x00d1e9ec
00d1e9e5  be0a000000              MOV ESI,0xa
00d1e9ea  eb32                    JMP 0x00d1ea1e
00d1e9ec  488b9c24b0040000        MOV RBX,qword ptr [RSP + 0x4b0]
00d1e9f4  488d0545da2600          LEA RAX,[0xf8c440]
00d1e9fb  488d0d45e63e00          LEA RCX,[0x110d047]
00d1ea02  bf1b000000              MOV EDI,0x1b
00d1ea07  e874906fff              CALL 0x00417a80
00d1ea0c  488b10                  MOV RDX,qword ptr [RAX]
00d1ea0f  0fb6f3                  MOVZX ESI,BL
00d1ea12  4885f6                  TEST RSI,RSI
00d1ea15  be0a000000              MOV ESI,0xa
00d1ea1a  480f45f2                CMOVNZ RSI,RDX
00d1ea1e  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00d1ea26  e8d5987bff              CALL 0x004d8300
00d1ea2b  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00d1ea33  48899c24a8030000        MOV qword ptr [RSP + 0x3a8],RBX
00d1ea3b  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00d1ea43  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00d1ea4b  90                      NOP
00d1ea4c  480fbae03f              BT RAX,0x3f
00d1ea51  7317                    JNC 0x00d1ea6a
00d1ea53  48d1e0                  SHL RAX,0x1
00d1ea56  48c1e81f                SHR RAX,0x1f
00d1ea5a  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d1ea64  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d1ea68  eb0a                    JMP 0x00d1ea74
00d1ea6a  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d1ea74  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00d1ea7c  4c29c3                  SUB RBX,R8
00d1ea7f  49b800096e88f1ffffff    MOV R8,-0xe7791f700
00d1ea89  4e8d0c03                LEA R9,[RBX + R8*0x1]
00d1ea8d  4c8b942430020000        MOV R10,qword ptr [RSP + 0x230]
00d1ea95  4d39ca                  CMP R10,R9
00d1ea98  7c24                    JL 0x00d1eabe
00d1ea9a  4c8b8c2488020000        MOV R9,qword ptr [RSP + 0x288]
00d1eaa2  4d85c9                  TEST R9,R9
00d1eaa5  7417                    JZ 0x00d1eabe
00d1eaa7  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d1eaaf  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d1eab7  31d2                    XOR EDX,EDX
00d1eab9  e94e070000              JMP 0x00d1f20c
00d1eabe  6690                    NOP
00d1eac0  e8dbfaffff              CALL 0x00d1e5a0
00d1eac5  4889d9                  MOV RCX,RBX
00d1eac8  488d3d5a133f00          LEA RDI,[0x110fe29]
00d1eacf  be1d000000              MOV ESI,0x1d
00d1ead4  4889c3                  MOV RBX,RAX
00d1ead7  31c0                    XOR EAX,EAX
00d1ead9  e8a2a973ff              CALL 0x00459480
00d1eade  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d1eae6  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00d1eaee  488d05dcb83d00          LEA RAX,[0x10fa3d1]
00d1eaf5  bb0c000000              MOV EBX,0xc
00d1eafa  e821f2ffff              CALL 0x00d1dd20
00d1eaff  488d1dbaa25701          LEA RBX,[0x2298dc0]
00d1eb06  4889c1                  MOV RCX,RAX
00d1eb09  488d05a01cde00          LEA RAX,[0x1b007b0]
00d1eb10  e84bff81ff              CALL 0x0053ea60
00d1eb15  48898c24b8070000        MOV qword ptr [RSP + 0x7b8],RCX
00d1eb1d  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d1eb25  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00d1eb2d  488bbc2450020000        MOV RDI,qword ptr [RSP + 0x250]
00d1eb35  488d3528a83c00          LEA RSI,[0x10e9364]
00d1eb3c  41b803000000            MOV R8D,0x3
00d1eb42  e8f996feff              CALL 0x00d08240
00d1eb47  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d1eb4f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1eb53  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d1eb57  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00d1eb5f  90                      NOP
00d1eb60  90                      NOP
00d1eb61  bb0c000000              MOV EBX,0xc
00d1eb66  488d0530b03d00          LEA RAX,[0x10f9b9d]
00d1eb6d  e88e27a2ff              CALL 0x00741300
00d1eb72  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d1eb7a  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d1eb82  488d0577ec2200          LEA RAX,[0xf4d800]
00d1eb89  e8f2376fff              CALL 0x00412380
00d1eb8e  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d1eb96  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d1eb9e  488d0de3f53d00          LEA RCX,[0x10fe188]
00d1eba5  488908                  MOV qword ptr [RAX],RCX
00d1eba8  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d1ebb0  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00d1ebb8  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00d1ebc0  488d05999d3100          LEA RAX,[0x1038960]
00d1ebc7  e894926fff              CALL 0x00417e60
00d1ebcc  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d1ebd4  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d1ebdc  833dfda9570100          CMP dword ptr [0x022995e0],0x0
00d1ebe3  750a                    JNZ 0x00d1ebef
00d1ebe5  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d1ebed  eb17                    JMP 0x00d1ec06
00d1ebef  e8cc5075ff              CALL 0x00473cc0
00d1ebf4  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d1ebfc  49890b                  MOV qword ptr [R11],RCX
00d1ebff  488b10                  MOV RDX,qword ptr [RAX]
00d1ec02  49895308                MOV qword ptr [R11 + 0x8],RDX
00d1ec06  488908                  MOV qword ptr [RAX],RCX
00d1ec09  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1ec11  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1ec19  e8c2bfffff              CALL 0x00d1abe0
00d1ec1e  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d1ec26  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d1ec2e  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00d1ec36  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d1ec3a  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d1ec3e  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00d1ec46  90                      NOP
00d1ec47  488d05bbd13d00          LEA RAX,[0x10fbe09]
00d1ec4e  bb0e000000              MOV EBX,0xe
00d1ec53  e8a826a2ff              CALL 0x00741300
00d1ec58  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d1ec60  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d1ec68  488d0591eb2200          LEA RAX,[0xf4d800]
00d1ec6f  e80c376fff              CALL 0x00412380
00d1ec74  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d1ec7c  48894808                MOV qword ptr [RAX + 0x8],RCX
00d1ec80  833d59a9570100          CMP dword ptr [0x022995e0],0x0
00d1ec87  750a                    JNZ 0x00d1ec93
00d1ec89  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d1ec91  eb10                    JMP 0x00d1eca3
00d1ec93  e8085075ff              CALL 0x00473ca0
00d1ec98  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d1eca0  498913                  MOV qword ptr [R11],RDX
00d1eca3  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d1ecab  488910                  MOV qword ptr [RAX],RDX
00d1ecae  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00d1ecb6  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00d1ecbe  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00d1ecc6  488d05939c3100          LEA RAX,[0x1038960]
00d1eccd  e88e916fff              CALL 0x00417e60
00d1ecd2  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d1ecda  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d1ece2  833df7a8570100          CMP dword ptr [0x022995e0],0x0
00d1ece9  750a                    JNZ 0x00d1ecf5
00d1eceb  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d1ecf3  eb17                    JMP 0x00d1ed0c
00d1ecf5  e8c64f75ff              CALL 0x00473cc0
00d1ecfa  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d1ed02  49890b                  MOV qword ptr [R11],RCX
00d1ed05  488b10                  MOV RDX,qword ptr [RAX]
00d1ed08  49895308                MOV qword ptr [R11 + 0x8],RDX
00d1ed0c  488908                  MOV qword ptr [RAX],RCX
00d1ed0f  488b0dba395201          MOV RCX,qword ptr [0x022426d0]
00d1ed16  488b15bb395201          MOV RDX,qword ptr [0x022426d8]
00d1ed1d  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00d1ed25  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d1ed29  833db0a8570100          CMP dword ptr [0x022995e0],0x0
00d1ed30  7410                    JZ 0x00d1ed42
00d1ed32  e8894f75ff              CALL 0x00473cc0
00d1ed37  498913                  MOV qword ptr [R11],RDX
00d1ed3a  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d1ed3e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d1ed42  48895360                MOV qword ptr [RBX + 0x60],RDX
00d1ed46  90                      NOP
00d1ed47  48c7437801000000        MOV qword ptr [RBX + 0x78],0x1
00d1ed4f  48c784242803000000000000  MOV qword ptr [RSP + 0x328],0x0
00d1ed5b  488d057eb22b00          LEA RAX,[0xfd9fe0]
00d1ed62  e819366fff              CALL 0x00412380
00d1ed67  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00d1ed6f  488d0d4a6a0000          LEA RCX,[0xd257c0]
00d1ed76  488908                  MOV qword ptr [RAX],RCX
00d1ed79  488d0580432d00          LEA RAX,[0xff3100]
00d1ed80  e8fb356fff              CALL 0x00412380
00d1ed85  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00d1ed8d  48894808                MOV qword ptr [RAX + 0x8],RCX
00d1ed91  833d48a8570100          CMP dword ptr [0x022995e0],0x0
00d1ed98  750a                    JNZ 0x00d1eda4
00d1ed9a  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00d1eda2  eb10                    JMP 0x00d1edb4
00d1eda4  e8f74e75ff              CALL 0x00473ca0
00d1eda9  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00d1edb1  498913                  MOV qword ptr [R11],RDX
00d1edb4  488910                  MOV qword ptr [RAX],RDX
00d1edb7  48c740180c000000        MOV qword ptr [RAX + 0x18],0xc
00d1edbf  488d150bb63d00          LEA RDX,[0x10fa3d1]
00d1edc6  48895010                MOV qword ptr [RAX + 0x10],RDX
00d1edca  833d0fa8570100          CMP dword ptr [0x022995e0],0x0
00d1edd1  750d                    JNZ 0x00d1ede0
00d1edd3  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00d1eddb  eb1b                    JMP 0x00d1edf8
00d1ede0  e8db4e75ff              CALL 0x00473cc0
00d1ede5  498903                  MOV qword ptr [R11],RAX
00d1ede8  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00d1edf0  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d1edf4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1edf8  48894208                MOV qword ptr [RDX + 0x8],RAX
00d1edfc  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00d1ee04  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d1ee0c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d1ee13  4c8d4301                LEA R8,[RBX + 0x1]
00d1ee17  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d1ee1e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d1ee25  4c39c1                  CMP RCX,R8
00d1ee28  7327                    JNC 0x00d1ee51
00d1ee2a  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d1ee32  4c89c3                  MOV RBX,R8
00d1ee35  bf01000000              MOV EDI,0x1
00d1ee3a  488d35df592600          LEA RSI,[0xf84820]
00d1ee41  e89a6873ff              CALL 0x004556e0
00d1ee46  4989d8                  MOV R8,RBX
00d1ee49  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d1ee51  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d1ee59  4c89842468020000        MOV qword ptr [RSP + 0x268],R8
00d1ee61  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d1ee69  4889da                  MOV RDX,RBX
00d1ee6c  4829cb                  SUB RBX,RCX
00d1ee6f  4929d0                  SUB R8,RDX
00d1ee72  48c1e203                SHL RDX,0x3
00d1ee76  48c1fb3f                SAR RBX,0x3f
00d1ee7a  4821da                  AND RDX,RBX
00d1ee7d  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d1ee81  488dbc2428030000        LEA RDI,[RSP + 0x328]
00d1ee89  be01000000              MOV ESI,0x1
00d1ee8e  488d058b592600          LEA RAX,[0xf84820]
00d1ee95  4c89c1                  MOV RCX,R8
00d1ee98  e8c39d6fff              CALL 0x00418c60
00d1ee9d  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d1eea5  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00d1eead  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d1eeb4  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d1eebc  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d1eec3  833d16a7570100          CMP dword ptr [0x022995e0],0x0
00d1eeca  750a                    JNZ 0x00d1eed6
00d1eecc  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00d1eed4  eb1b                    JMP 0x00d1eef1
00d1eed6  e8e54d75ff              CALL 0x00473cc0
00d1eedb  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00d1eee3  49890b                  MOV qword ptr [R11],RCX
00d1eee6  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d1eeed  49895308                MOV qword ptr [R11 + 0x8],RDX
00d1eef1  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d1eef8  e863b6feff              CALL 0x00d0a560
00d1eefd  0f1f00                  NOP dword ptr [RAX]
00d1ef00  4885ff                  TEST RDI,RDI
00d1ef03  0f8420020000            JZ 0x00d1f129
00d1ef09  4889b424a0020000        MOV qword ptr [RSP + 0x2a0],RSI
00d1ef11  4889bc2440020000        MOV qword ptr [RSP + 0x240],RDI
00d1ef19  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00d1ef21  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d1ef29  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d1ef31  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d1ef35  4889f0                  MOV RAX,RSI
00d1ef38  ffd1                    CALL RCX
00d1ef3a  488d0d47ef3d00          LEA RCX,[0x10fde88]
00d1ef41  bf10000000              MOV EDI,0x10
00d1ef46  e8b5627fff              CALL 0x00515200
00d1ef4b  4885c0                  TEST RAX,RAX
00d1ef4e  0f8d22010000            JGE 0x00d1f076
00d1ef54  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d1ef5c  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d1ef60  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00d1ef68  ffd1                    CALL RCX
00d1ef6a  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d1ef72  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d1ef7a  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1ef82  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1ef8a  e851bcffff              CALL 0x00d1abe0
00d1ef8f  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d1ef97  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d1ef9f  488d05da042300          LEA RAX,[0xf4f480]
00d1efa6  e8d5336fff              CALL 0x00412380
00d1efab  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00d1efb3  488d0d06b52100          LEA RCX,[0xf3a4c0]
00d1efba  488908                  MOV qword ptr [RAX],RCX
00d1efbd  488d155c51dd00          LEA RDX,[0x1af4120]
00d1efc4  48895008                MOV qword ptr [RAX + 0x8],RDX
00d1efc8  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d1efd0  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00d1efd8  e8430d6fff              CALL 0x0040fd20
00d1efdd  488d0ddcb42100          LEA RCX,[0xf3a4c0]
00d1efe4  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00d1efec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d1eff0  833de9a5570100          CMP dword ptr [0x022995e0],0x0
00d1eff7  7410                    JZ 0x00d1f009
00d1eff9  e8c24c75ff              CALL 0x00473cc0
00d1effe  498903                  MOV qword ptr [R11],RAX
00d1f001  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d1f005  49897308                MOV qword ptr [R11 + 0x8],RSI
00d1f009  48894218                MOV qword ptr [RDX + 0x18],RAX
00d1f00d  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d1f015  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d1f01d  0f1f00                  NOP dword ptr [RAX]
00d1f020  e8fb0c6fff              CALL 0x0040fd20
00d1f025  488d0d94b42100          LEA RCX,[0xf3a4c0]
00d1f02c  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00d1f034  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d1f038  833da1a5570100          CMP dword ptr [0x022995e0],0x0
00d1f03f  90                      NOP
00d1f040  7410                    JZ 0x00d1f052
00d1f042  e8794c75ff              CALL 0x00473cc0
00d1f047  498903                  MOV qword ptr [R11],RAX
00d1f04a  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d1f04e  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1f052  48894228                MOV qword ptr [RDX + 0x28],RAX
00d1f056  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f05e  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f066  4889d1                  MOV RCX,RDX
00d1f069  bf03000000              MOV EDI,0x3
00d1f06e  4889fe                  MOV RSI,RDI
00d1f071  e82aceffff              CALL 0x00d1bea0
00d1f076  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f07e  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f086  e855bbffff              CALL 0x00d1abe0
00d1f08b  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d1f093  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00d1f09b  488d053e6b5401          LEA RAX,[0x2265be0]
00d1f0a2  488d1d17b42100          LEA RBX,[0xf3a4c0]
00d1f0a9  488d8c2458030000        LEA RCX,[RSP + 0x358]
00d1f0b1  e86ae175ff              CALL 0x0047d220
00d1f0b6  84c9                    TEST CL,CL
00d1f0b8  7457                    JZ 0x00d1f111
00d1f0ba  4885c0                  TEST RAX,RAX
00d1f0bd  7431                    JZ 0x00d1f0f0
00d1f0bf  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d1f0c6  751f                    JNZ 0x00d1f0e7
00d1f0c8  488d15f1b32100          LEA RDX,[0xf3a4c0]
00d1f0cf  4839d0                  CMP RAX,RDX
00d1f0d2  7523                    JNZ 0x00d1f0f7
00d1f0d4  488b13                  MOV RDX,qword ptr [RBX]
00d1f0d7  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d1f0db  31c0                    XOR EAX,EAX
00d1f0dd  4889d3                  MOV RBX,RDX
00d1f0e0  e8dba873ff              CALL 0x004599c0
00d1f0e5  eb42                    JMP 0x00d1f129
00d1f0e7  488d15d2b32100          LEA RDX,[0xf3a4c0]
00d1f0ee  eb07                    JMP 0x00d1f0f7
00d1f0f0  488d15c9b32100          LEA RDX,[0xf3a4c0]
00d1f0f7  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d1f0ff  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d1f107  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00d1f10f  eb18                    JMP 0x00d1f129
00d1f111  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d1f119  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d1f121  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00d1f129  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d1f131  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d1f139  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d1f141  e8ba917bff              CALL 0x004d8300
00d1f146  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00d1f14e  48899c2490030000        MOV qword ptr [RSP + 0x390],RBX
00d1f156  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00d1f15e  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00d1f166  90                      NOP
00d1f167  480fbae03f              BT RAX,0x3f
00d1f16c  7315                    JNC 0x00d1f183
00d1f16e  48d1e0                  SHL RAX,0x1
00d1f171  48c1e81f                SHR RAX,0x1f
00d1f175  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00d1f17f  488d1c01                LEA RBX,[RCX + RAX*0x1]
00d1f183  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d1f18b  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00d1f193  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d1f19b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1f1a0  e87b0b6fff              CALL 0x0040fd20
00d1f1a5  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d1f1ad  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00d1f1b7  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d1f1bf  4801d1                  ADD RCX,RDX
00d1f1c2  4889c8                  MOV RAX,RCX
00d1f1c5  e8d60a6fff              CALL 0x0040fca0
00d1f1ca  488d1defb22100          LEA RBX,[0xf3a4c0]
00d1f1d1  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00d1f1d9  488d3d20b52100          LEA RDI,[0xf3a700]
00d1f1e0  4889c6                  MOV RSI,RAX
00d1f1e3  488d05166a5401          LEA RAX,[0x2265c00]
00d1f1ea  e8f1e175ff              CALL 0x0047d3e0
00d1f1ef  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d1f1f7  4c8b8c2488020000        MOV R9,qword ptr [RSP + 0x288]
00d1f1ff  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d1f207  ba01000000              MOV EDX,0x1
00d1f20c  4c898c2488020000        MOV qword ptr [RSP + 0x288],R9
00d1f214  88942406020000          MOV byte ptr [RSP + 0x206],DL
00d1f21b  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d1f223  4889c3                  MOV RBX,RAX
00d1f226  488d3d73711f00          LEA RDI,[0xf163a0]
00d1f22d  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f235  4c89c8                  MOV RAX,R9
00d1f238  e8c3c17fff              CALL 0x0051b400
00d1f23d  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d1f245  4885c0                  TEST RAX,RAX
00d1f248  751f                    JNZ 0x00d1f269
00d1f24a  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f252  488b16                  MOV RDX,qword ptr [RSI]
00d1f255  4885d2                  TEST RDX,RDX
00d1f258  0f843f020000            JZ 0x00d1f49d
00d1f25e  6690                    NOP
00d1f260  4885c0                  TEST RAX,RAX
00d1f263  0f849c000000            JZ 0x00d1f305
00d1f269  488d05b0d02200          LEA RAX,[0xf4c320]
00d1f270  e80b316fff              CALL 0x00412380
00d1f275  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d1f27d  488d0d3cb22100          LEA RCX,[0xf3a4c0]
00d1f284  488908                  MOV qword ptr [RAX],RCX
00d1f287  488d15a24edd00          LEA RDX,[0x1af4130]
00d1f28e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d1f292  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d1f29a  31c0                    XOR EAX,EAX
00d1f29c  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f2a4  e857a573ff              CALL 0x00459800
00d1f2a9  e8720a6fff              CALL 0x0040fd20
00d1f2ae  488d0d0bb22100          LEA RCX,[0xf3a4c0]
00d1f2b5  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d1f2bd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d1f2c1  833d18a3570100          CMP dword ptr [0x022995e0],0x0
00d1f2c8  7410                    JZ 0x00d1f2da
00d1f2ca  e8f14975ff              CALL 0x00473cc0
00d1f2cf  498903                  MOV qword ptr [R11],RAX
00d1f2d2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d1f2d6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1f2da  48894218                MOV qword ptr [RDX + 0x18],RAX
00d1f2de  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f2e6  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f2ee  4889d1                  MOV RCX,RDX
00d1f2f1  bf02000000              MOV EDI,0x2
00d1f2f6  4889fe                  MOV RSI,RDI
00d1f2f9  e8a2cbffff              CALL 0x00d1bea0
00d1f2fe  6690                    NOP
00d1f300  e9a5000000              JMP 0x00d1f3aa
00d1f305  4885d2                  TEST RDX,RDX
00d1f308  0f849c000000            JZ 0x00d1f3aa
00d1f30e  488d050bd02200          LEA RAX,[0xf4c320]
00d1f315  e866306fff              CALL 0x00412380
00d1f31a  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00d1f322  488d0d97b12100          LEA RCX,[0xf3a4c0]
00d1f329  488908                  MOV qword ptr [RAX],RCX
00d1f32c  488d150d4edd00          LEA RDX,[0x1af4140]
00d1f333  48895008                MOV qword ptr [RAX + 0x8],RDX
00d1f337  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00d1f33f  488b1a                  MOV RBX,qword ptr [RDX]
00d1f342  4889d8                  MOV RAX,RBX
00d1f345  e856096fff              CALL 0x0040fca0
00d1f34a  488d0defb22100          LEA RCX,[0xf3a640]
00d1f351  488b9424c8020000        MOV RDX,qword ptr [RSP + 0x2c8]
00d1f359  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d1f35d  833d7ca2570100          CMP dword ptr [0x022995e0],0x0
00d1f364  7410                    JZ 0x00d1f376
00d1f366  e8554975ff              CALL 0x00473cc0
00d1f36b  498903                  MOV qword ptr [R11],RAX
00d1f36e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d1f372  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1f376  48894218                MOV qword ptr [RDX + 0x18],RAX
00d1f37a  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f382  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f38a  4889d1                  MOV RCX,RDX
00d1f38d  bf02000000              MOV EDI,0x2
00d1f392  4889fe                  MOV RSI,RDI
00d1f395  e806cbffff              CALL 0x00d1bea0
00d1f39a  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d1f3a2  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f3aa  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f3b2  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f3ba  e821b8ffff              CALL 0x00d1abe0
00d1f3bf  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d1f3c7  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d1f3cf  488d050a685401          LEA RAX,[0x2265be0]
00d1f3d6  488d1de3b02100          LEA RBX,[0xf3a4c0]
00d1f3dd  488d8c2448030000        LEA RCX,[RSP + 0x348]
00d1f3e5  e836de75ff              CALL 0x0047d220
00d1f3ea  84c9                    TEST CL,CL
00d1f3ec  0f8491000000            JZ 0x00d1f483
00d1f3f2  4885c0                  TEST RAX,RAX
00d1f3f5  746b                    JZ 0x00d1f462
00d1f3f7  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d1f3fe  6690                    NOP
00d1f400  7555                    JNZ 0x00d1f457
00d1f402  488d15b7b02100          LEA RDX,[0xf3a4c0]
00d1f409  4839d0                  CMP RAX,RDX
00d1f40c  755b                    JNZ 0x00d1f469
00d1f40e  488b13                  MOV RDX,qword ptr [RBX]
00d1f411  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d1f415  31c0                    XOR EAX,EAX
00d1f417  4889d3                  MOV RBX,RDX
00d1f41a  e8a1a573ff              CALL 0x004599c0
00d1f41f  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d1f427  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d1f42f  488d3d6a6f1f00          LEA RDI,[0xf163a0]
00d1f436  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f43e  6690                    NOP
00d1f440  e8bbbf7fff              CALL 0x0051b400
00d1f445  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f44d  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d1f455  eb56                    JMP 0x00d1f4ad
00d1f457  488d1562b02100          LEA RDX,[0xf3a4c0]
00d1f45e  6690                    NOP
00d1f460  eb07                    JMP 0x00d1f469
00d1f462  488d1557b02100          LEA RDX,[0xf3a4c0]
00d1f469  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d1f471  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f479  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d1f481  eb2a                    JMP 0x00d1f4ad
00d1f483  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d1f48b  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f493  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d1f49b  eb10                    JMP 0x00d1f4ad
00d1f49d  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f4a5  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d1f4ad  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00d1f4b5  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d1f4bd  0f1f00                  NOP dword ptr [RAX]
00d1f4c0  4885c0                  TEST RAX,RAX
00d1f4c3  0f8498010000            JZ 0x00d1f661
00d1f4c9  488d0550ce2200          LEA RAX,[0xf4c320]
00d1f4d0  e8ab2e6fff              CALL 0x00412380
00d1f4d5  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00d1f4dd  488d0ddcaf2100          LEA RCX,[0xf3a4c0]
00d1f4e4  488908                  MOV qword ptr [RAX],RCX
00d1f4e7  488d15624cdd00          LEA RDX,[0x1af4150]
00d1f4ee  48895008                MOV qword ptr [RAX + 0x8],RDX
00d1f4f2  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d1f4fa  31c0                    XOR EAX,EAX
00d1f4fc  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f504  e8f7a273ff              CALL 0x00459800
00d1f509  e812086fff              CALL 0x0040fd20
00d1f50e  488d0dabaf2100          LEA RCX,[0xf3a4c0]
00d1f515  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00d1f51d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d1f521  833db8a0570100          CMP dword ptr [0x022995e0],0x0
00d1f528  7410                    JZ 0x00d1f53a
00d1f52a  e8914775ff              CALL 0x00473cc0
00d1f52f  498903                  MOV qword ptr [R11],RAX
00d1f532  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d1f536  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1f53a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d1f53e  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f546  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f54e  4889d1                  MOV RCX,RDX
00d1f551  bf02000000              MOV EDI,0x2
00d1f556  4889fe                  MOV RSI,RDI
00d1f559  e842c9ffff              CALL 0x00d1bea0
00d1f55e  6690                    NOP
00d1f560  e8bb8cd3ff              CALL 0x00a58220
00d1f565  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d1f56d  488d050c662e00          LEA RAX,[0x1005b80]
00d1f574  e8072e6fff              CALL 0x00412380
00d1f579  48c7400823000000        MOV qword ptr [RAX + 0x8],0x23
00d1f581  488d15a2923f00          LEA RDX,[0x111882a]
00d1f588  488910                  MOV qword ptr [RAX],RDX
00d1f58b  833d4ea0570100          CMP dword ptr [0x022995e0],0x0
00d1f592  750c                    JNZ 0x00d1f5a0
00d1f594  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00d1f59c  eb12                    JMP 0x00d1f5b0
00d1f5a0  e8fb4675ff              CALL 0x00473ca0
00d1f5a5  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00d1f5ad  4d8903                  MOV qword ptr [R11],R8
00d1f5b0  4c894010                MOV qword ptr [RAX + 0x10],R8
00d1f5b4  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f5bc  4c8b06                  MOV R8,qword ptr [RSI]
00d1f5bf  4883c608                ADD RSI,0x8
00d1f5c3  4c898424d0070000        MOV qword ptr [RSP + 0x7d0],R8
00d1f5cb  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d1f5d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1f5dc  0f1f4000                NOP dword ptr [RAX]
00d1f5e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1f5e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1f5ea  e8e15075ff              CALL 0x004746d0
00d1f5ef  488b6d00                MOV RBP,qword ptr [RBP]
00d1f5f3  4c8d05266fdd00          LEA R8,[0x1af6520]
00d1f5fa  4c89842438030000        MOV qword ptr [RSP + 0x338],R8
00d1f602  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d1f60a  48c7842408020000c5270000  MOV qword ptr [RSP + 0x208],0x27c5
00d1f616  440fb6842406020000      MOVZX R8D,byte ptr [RSP + 0x206]
00d1f61f  90                      NOP
00d1f620  41f6c001                TEST R8B,0x1
00d1f624  7419                    JZ 0x00d1f63f
00d1f626  4183e0fe                AND R8D,0xfffffffe
00d1f62a  4488842407020000        MOV byte ptr [RSP + 0x207],R8B
00d1f632  488b9424b8070000        MOV RDX,qword ptr [RSP + 0x7b8]
00d1f63a  488b02                  MOV RAX,qword ptr [RDX]
00d1f63d  ffd0                    CALL RAX
00d1f63f  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d1f647  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00d1f64f  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00d1f657  4881c4c0070000          ADD RSP,0x7c0
00d1f65e  5d                      POP RBP
00d1f65f  90                      NOP
00d1f660  c3                      RET
00d1f661  488b942460080000        MOV RDX,qword ptr [RSP + 0x860]
00d1f669  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d1f670  488b842468080000        MOV RAX,qword ptr [RSP + 0x868]
00d1f678  488d1da0643d00          LEA RBX,[0x10f5b1f]
00d1f67f  b908000000              MOV ECX,0x8
00d1f684  488d3d156d1f00          LEA RDI,[0xf163a0]
00d1f68b  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f693  41ffd0                  CALL R8
00d1f696  488b842460080000        MOV RAX,qword ptr [RSP + 0x860]
00d1f69e  488b9c2468080000        MOV RBX,qword ptr [RSP + 0x868]
00d1f6a6  e835b5ffff              CALL 0x00d1abe0
00d1f6ab  e870066fff              CALL 0x0040fd20
00d1f6b0  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d1f6b8  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d1f6c0  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d1f6c8  31c0                    XOR EAX,EAX
00d1f6ca  e831a173ff              CALL 0x00459800
00d1f6cf  e84c066fff              CALL 0x0040fd20
00d1f6d4  488d1de5ad2100          LEA RBX,[0xf3a4c0]
00d1f6db  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00d1f6e3  4889df                  MOV RDI,RBX
00d1f6e6  4889c6                  MOV RSI,RAX
00d1f6e9  488d05f0645401          LEA RAX,[0x2265be0]
00d1f6f0  e8ebdc75ff              CALL 0x0047d3e0
00d1f6f5  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d1f6fd  488b16                  MOV RDX,qword ptr [RSI]
00d1f700  48899424d0070000        MOV qword ptr [RSP + 0x7d0],RDX
00d1f708  4883c608                ADD RSI,0x8
00d1f70c  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d1f714  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1f71d  0f1f00                  NOP dword ptr [RAX]
00d1f720  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1f725  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1f72a  e8a14f75ff              CALL 0x004746d0
00d1f72f  488b6d00                MOV RBP,qword ptr [RBP]
00d1f733  440f11bc2438030000      MOVUPS xmmword ptr [RSP + 0x338],XMM15
00d1f73c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d1f748  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00d1f750  f6c201                  TEST DL,0x1
00d1f753  7417                    JZ 0x00d1f76c
00d1f755  83e2fe                  AND EDX,0xfffffffe
00d1f758  88942407020000          MOV byte ptr [RSP + 0x207],DL
00d1f75f  488b9424b8070000        MOV RDX,qword ptr [RSP + 0x7b8]
00d1f767  488b02                  MOV RAX,qword ptr [RDX]
00d1f76a  ffd0                    CALL RAX
00d1f76c  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d1f774  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00d1f77c  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00d1f784  4881c4c0070000          ADD RSP,0x7c0
00d1f78b  5d                      POP RBP
00d1f78c  c3                      RET
00d1f7b3  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d1f7bb  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d1f7c3  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d1f7cb  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00d1f7d3  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d1f7db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1f7e0  e8fb2575ff              CALL 0x00471de0
00d1f7e5  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d1f7ed  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d1f7f5  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d1f7fd  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00d1f805  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00d1f80d  e90eefffff              JMP 0x00d1e720
