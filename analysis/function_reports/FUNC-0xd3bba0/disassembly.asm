// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetImagesGenerationsResult
// function_id: FUNC-0xd3bba0
// entry: 0xd3bba0  body_end(excl): 0xd3c858
// instructions: 536

00d3bba0  4c8da424f0f8ffff        LEA R12,[RSP + -0x710]
00d3bba8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3bbac  0f864d0c0000            JBE 0x00d3c7ff
00d3bbb2  55                      PUSH RBP
00d3bbb3  4889e5                  MOV RBP,RSP
00d3bbb6  4881ec88070000          SUB RSP,0x788
00d3bbbd  66440fd6bc2480070000    MOVQ qword ptr [RSP + 0x780],XMM15
00d3bbc7  4c898424c0070000        MOV qword ptr [RSP + 0x7c0],R8
00d3bbcf  4c899424d0070000        MOV qword ptr [RSP + 0x7d0],R10
00d3bbd7  4c898c24c8070000        MOV qword ptr [RSP + 0x7c8],R9
00d3bbdf  4889bc24b0070000        MOV qword ptr [RSP + 0x7b0],RDI
00d3bbe7  4889b424b8070000        MOV qword ptr [RSP + 0x7b8],RSI
00d3bbef  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d3bbf7  48898c24a8070000        MOV qword ptr [RSP + 0x7a8],RCX
00d3bbff  48899c24a0070000        MOV qword ptr [RSP + 0x7a0],RBX
00d3bc07  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d3bc0f  48c784241803000000000000  MOV qword ptr [RSP + 0x318],0x0
00d3bc1b  440f11bc2420030000      MOVUPS xmmword ptr [RSP + 0x320],XMM15
00d3bc24  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00d3bc2d  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d3bc39  4889d8                  MOV RAX,RBX
00d3bc3c  4889cb                  MOV RBX,RCX
00d3bc3f  90                      NOP
00d3bc40  e81bfdfdff              CALL 0x00d1b960
00d3bc45  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d3bc4d  440f11bc2430030000      MOVUPS xmmword ptr [RSP + 0x330],XMM15
00d3bc56  440f11bc2440030000      MOVUPS xmmword ptr [RSP + 0x340],XMM15
00d3bc5f  488d0d5ae81f00          LEA RCX,[0xf3a4c0]
00d3bc66  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00d3bc6e  488d150b9adb00          LEA RDX,[0x1af5680]
00d3bc75  4889942438030000        MOV qword ptr [RSP + 0x338],RDX
00d3bc7d  488b9c24c0070000        MOV RBX,qword ptr [RSP + 0x7c0]
00d3bc85  31c0                    XOR EAX,EAX
00d3bc87  488b8c24c8070000        MOV RCX,qword ptr [RSP + 0x7c8]
00d3bc8f  e86cdb71ff              CALL 0x00459800
00d3bc94  e887406dff              CALL 0x0040fd20
00d3bc99  488d0d20e81f00          LEA RCX,[0xf3a4c0]
00d3bca0  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00d3bca8  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d3bcb0  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d3bcb8  488d9c2430030000        LEA RBX,[RSP + 0x330]
00d3bcc0  bf02000000              MOV EDI,0x2
00d3bcc5  4889f9                  MOV RCX,RDI
00d3bcc8  e8738cd9ff              CALL 0x00ad4940
00d3bccd  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00d3bcd5  488b9c24a0070000        MOV RBX,qword ptr [RSP + 0x7a0]
00d3bcdd  488b8c24a8070000        MOV RCX,qword ptr [RSP + 0x7a8]
00d3bce5  488bbc24b0070000        MOV RDI,qword ptr [RSP + 0x7b0]
00d3bced  488bb424b8070000        MOV RSI,qword ptr [RSP + 0x7b8]
00d3bcf5  4531c0                  XOR R8D,R8D
00d3bcf8  e883b1ffff              CALL 0x00d36e80
00d3bcfd  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d3bd05  4889bc2430020000        MOV qword ptr [RSP + 0x230],RDI
00d3bd0d  4889b42480020000        MOV qword ptr [RSP + 0x280],RSI
00d3bd15  4c89842428020000        MOV qword ptr [RSP + 0x228],R8
00d3bd1d  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00d3bd25  488b9c24a0070000        MOV RBX,qword ptr [RSP + 0x7a0]
00d3bd2d  4c8b8c24b8070000        MOV R9,qword ptr [RSP + 0x7b8]
00d3bd35  488b8c24a8070000        MOV RCX,qword ptr [RSP + 0x7a8]
00d3bd3d  488d3df9e93b00          LEA RDI,[0x10fa73d]
00d3bd44  be0c000000              MOV ESI,0xc
00d3bd49  4c8b8424b0070000        MOV R8,qword ptr [RSP + 0x7b0]
00d3bd51  e8ea81ffff              CALL 0x00d33f40
00d3bd56  4889d9                  MOV RCX,RBX
00d3bd59  488d3df6ac3c00          LEA RDI,[0x1106a56]
00d3bd60  be16000000              MOV ESI,0x16
00d3bd65  4889c3                  MOV RBX,RAX
00d3bd68  31c0                    XOR EAX,EAX
00d3bd6a  e811d771ff              CALL 0x00459480
00d3bd6f  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00d3bd77  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00d3bd7f  488b8424a0070000        MOV RAX,qword ptr [RSP + 0x7a0]
00d3bd87  488b9c24a8070000        MOV RBX,qword ptr [RSP + 0x7a8]
00d3bd8f  e8ccfbfdff              CALL 0x00d1b960
00d3bd94  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d3bd9c  440f11bc2450030000      MOVUPS xmmword ptr [RSP + 0x350],XMM15
00d3bda5  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00d3bdae  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00d3bdb7  488d0d02e71f00          LEA RCX,[0xf3a4c0]
00d3bdbe  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00d3bdc6  488d15c398db00          LEA RDX,[0x1af5690]
00d3bdcd  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00d3bdd5  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00d3bddd  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00d3bde5  e8363f6dff              CALL 0x0040fd20
00d3bdea  488d0dcfe61f00          LEA RCX,[0xf3a4c0]
00d3bdf1  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00d3bdf9  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00d3be01  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00d3be09  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00d3be11  e80a3f6dff              CALL 0x0040fd20
00d3be16  488d0da3e61f00          LEA RCX,[0xf3a4c0]
00d3be1d  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00d3be25  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d3be2d  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d3be35  488d9c2450030000        LEA RBX,[RSP + 0x350]
00d3be3d  bf03000000              MOV EDI,0x3
00d3be42  4889f9                  MOV RCX,RDI
00d3be45  e8f68ad9ff              CALL 0x00ad4940
00d3be4a  488dbc2480050000        LEA RDI,[RSP + 0x580]
00d3be52  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3be5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3be60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3be65  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3be6a  e8898473ff              CALL 0x004742f8
00d3be6f  488b6d00                MOV RBP,qword ptr [RBP]
00d3be73  e8e8b2fdff              CALL 0x00d17160
00d3be78  488dbc2480050000        LEA RDI,[RSP + 0x580]
00d3be80  4889e6                  MOV RSI,RSP
00d3be83  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3be88  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3be8d  e8ee8673ff              CALL 0x00474580
00d3be92  488b6d00                MOV RBP,qword ptr [RBP]
00d3be96  488dbc2480030000        LEA RDI,[RSP + 0x380]
00d3be9e  488db42480050000        LEA RSI,[RSP + 0x580]
00d3bea6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3beab  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3beb0  e8cb8673ff              CALL 0x00474580
00d3beb5  488b6d00                MOV RBP,qword ptr [RBP]
00d3beb9  4885c0                  TEST RAX,RAX
00d3bebc  7407                    JZ 0x00d3bec5
00d3bebe  ba58020000              MOV EDX,0x258
00d3bec3  eb31                    JMP 0x00d3bef6
00d3bec5  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d3becd  488d056c052500          LEA RAX,[0xf8c440]
00d3bed4  488d0d68313e00          LEA RCX,[0x111f043]
00d3bedb  bf27000000              MOV EDI,0x27
00d3bee0  e89bbb6dff              CALL 0x00417a80
00d3bee5  84db                    TEST BL,BL
00d3bee7  7408                    JZ 0x00d3bef1
00d3bee9  488b10                  MOV RDX,qword ptr [RAX]
00d3beec  4885d2                  TEST RDX,RDX
00d3beef  7f05                    JG 0x00d3bef6
00d3bef1  ba58020000              MOV EDX,0x258
00d3bef6  4869ca00ca9a3b          IMUL RCX,RDX,0x3b9aca00
00d3befd  488d05ac48dc00          LEA RAX,[0x1b007b0]
00d3bf04  488d1db5ce5501          LEA RBX,[0x2298dc0]
00d3bf0b  e8502b80ff              CALL 0x0053ea60
00d3bf10  48898c2480070000        MOV qword ptr [RSP + 0x780],RCX
00d3bf18  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d3bf20  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00d3bf28  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00d3bf30  488d35c0df3a00          LEA RSI,[0x10e9ef7]
00d3bf37  41b804000000            MOV R8D,0x4
00d3bf3d  0f1f00                  NOP dword ptr [RAX]
00d3bf40  e8fbc2fcff              CALL 0x00d08240
00d3bf45  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00d3bf4d  488b9c24c8070000        MOV RBX,qword ptr [RSP + 0x7c8]
00d3bf55  488b8c24d0070000        MOV RCX,qword ptr [RSP + 0x7d0]
00d3bf5d  488b8424c0070000        MOV RAX,qword ptr [RSP + 0x7c0]
00d3bf65  e8563e6dff              CALL 0x0040fdc0
00d3bf6a  488d1d6fd41e00          LEA RBX,[0xf293e0]
00d3bf71  4889c1                  MOV RCX,RAX
00d3bf74  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d3bf7c  0f1f4000                NOP dword ptr [RAX]
00d3bf80  e8fbc5fcff              CALL 0x00d08580
00d3bf85  488b15ac6b5201          MOV RDX,qword ptr [0x02262b38]
00d3bf8c  488d356db2db00          LEA RSI,[0x1af7200]
00d3bf93  48897058                MOV qword ptr [RAX + 0x58],RSI
00d3bf97  833d42d6550100          CMP dword ptr [0x022995e0],0x0
00d3bf9e  6690                    NOP
00d3bfa0  7410                    JZ 0x00d3bfb2
00d3bfa2  e8197d73ff              CALL 0x00473cc0
00d3bfa7  498913                  MOV qword ptr [R11],RDX
00d3bfaa  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d3bfae  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d3bfb2  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d3bfba  48895060                MOV qword ptr [RAX + 0x60],RDX
00d3bfbe  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3bfc2  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d3bfc6  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d3bfce  90                      NOP
00d3bfcf  90                      NOP
00d3bfd0  bb0c000000              MOV EBX,0xc
00d3bfd5  488d05c1db3b00          LEA RAX,[0x10f9b9d]
00d3bfdc  0f1f4000                NOP dword ptr [RAX]
00d3bfe0  e81b53a0ff              CALL 0x00741300
00d3bfe5  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d3bfed  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d3bff5  488d0504182100          LEA RAX,[0xf4d800]
00d3bffc  0f1f4000                NOP dword ptr [RAX]
00d3c000  e87b636dff              CALL 0x00412380
00d3c005  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d3c00d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d3c015  488d0d6c213c00          LEA RCX,[0x10fe188]
00d3c01c  488908                  MOV qword ptr [RAX],RCX
00d3c01f  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d3c027  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00d3c02f  488bbc2448020000        MOV RDI,qword ptr [RSP + 0x248]
00d3c037  488d0522c92f00          LEA RAX,[0x1038960]
00d3c03e  6690                    NOP
00d3c040  e81bbe6dff              CALL 0x00417e60
00d3c045  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d3c04d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d3c055  833d84d5550100          CMP dword ptr [0x022995e0],0x0
00d3c05c  750a                    JNZ 0x00d3c068
00d3c05e  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d3c066  eb17                    JMP 0x00d3c07f
00d3c068  e8537c73ff              CALL 0x00473cc0
00d3c06d  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d3c075  498913                  MOV qword ptr [R11],RDX
00d3c078  4c8b00                  MOV R8,qword ptr [RAX]
00d3c07b  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3c07f  488910                  MOV qword ptr [RAX],RDX
00d3c082  31c0                    XOR EAX,EAX
00d3c084  488d1d517c3b00          LEA RBX,[0x10f3cdc]
00d3c08b  b907000000              MOV ECX,0x7
00d3c090  488bbc2480020000        MOV RDI,qword ptr [RSP + 0x280]
00d3c098  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00d3c0a0  e8dbd371ff              CALL 0x00459480
00d3c0a5  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d3c0ad  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d3c0b5  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00d3c0bd  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d3c0c1  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d3c0c5  4c89842468020000        MOV qword ptr [RSP + 0x268],R8
00d3c0cd  90                      NOP
00d3c0ce  488d050feb3b00          LEA RAX,[0x10fabe4]
00d3c0d5  bb0d000000              MOV EBX,0xd
00d3c0da  e82152a0ff              CALL 0x00741300
00d3c0df  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d3c0e7  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d3c0ef  488d050a172100          LEA RAX,[0xf4d800]
00d3c0f6  e885626dff              CALL 0x00412380
00d3c0fb  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d3c103  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3c107  833dd2d4550100          CMP dword ptr [0x022995e0],0x0
00d3c10e  750a                    JNZ 0x00d3c11a
00d3c110  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00d3c118  eb10                    JMP 0x00d3c12a
00d3c11a  e8817b73ff              CALL 0x00473ca0
00d3c11f  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00d3c127  498913                  MOV qword ptr [R11],RDX
00d3c12a  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00d3c132  488910                  MOV qword ptr [RAX],RDX
00d3c135  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d3c13d  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00d3c145  488bbc2448020000        MOV RDI,qword ptr [RSP + 0x248]
00d3c14d  488d050cc82f00          LEA RAX,[0x1038960]
00d3c154  e807bd6dff              CALL 0x00417e60
00d3c159  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d3c161  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d3c169  833d70d4550100          CMP dword ptr [0x022995e0],0x0
00d3c170  750e                    JNZ 0x00d3c180
00d3c172  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00d3c17a  eb1b                    JMP 0x00d3c197
00d3c180  e83b7b73ff              CALL 0x00473cc0
00d3c185  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00d3c18d  49890b                  MOV qword ptr [R11],RCX
00d3c190  488b10                  MOV RDX,qword ptr [RAX]
00d3c193  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3c197  488908                  MOV qword ptr [RAX],RCX
00d3c19a  48c784249802000000000000  MOV qword ptr [RSP + 0x298],0x0
00d3c1a6  488d0533de2900          LEA RAX,[0xfd9fe0]
00d3c1ad  e8ce616dff              CALL 0x00412380
00d3c1b2  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00d3c1ba  488d0dff95feff          LEA RCX,[0xd257c0]
00d3c1c1  488908                  MOV qword ptr [RAX],RCX
00d3c1c4  488d05356f2b00          LEA RAX,[0xff3100]
00d3c1cb  e8b0616dff              CALL 0x00412380
00d3c1d0  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d3c1d8  48894808                MOV qword ptr [RAX + 0x8],RCX
00d3c1dc  833dfdd3550100          CMP dword ptr [0x022995e0],0x0
00d3c1e3  750a                    JNZ 0x00d3c1ef
00d3c1e5  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00d3c1ed  eb10                    JMP 0x00d3c1ff
00d3c1ef  e8ac7a73ff              CALL 0x00473ca0
00d3c1f4  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00d3c1fc  498913                  MOV qword ptr [R11],RDX
00d3c1ff  488910                  MOV qword ptr [RAX],RDX
00d3c202  48c7401819000000        MOV qword ptr [RAX + 0x18],0x19
00d3c20a  488d157fe73c00          LEA RDX,[0x110a990]
00d3c211  48895010                MOV qword ptr [RAX + 0x10],RDX
00d3c215  833dc4d3550100          CMP dword ptr [0x022995e0],0x0
00d3c21c  750a                    JNZ 0x00d3c228
00d3c21e  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00d3c226  eb18                    JMP 0x00d3c240
00d3c228  e8937a73ff              CALL 0x00473cc0
00d3c22d  498903                  MOV qword ptr [R11],RAX
00d3c230  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00d3c238  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d3c23c  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3c240  48894208                MOV qword ptr [RDX + 0x8],RAX
00d3c244  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00d3c24c  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00d3c254  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d3c25b  4c8d4301                LEA R8,[RBX + 0x1]
00d3c25f  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d3c266  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d3c26d  4c39c1                  CMP RCX,R8
00d3c270  7327                    JNC 0x00d3c299
00d3c272  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d3c27a  4c89c3                  MOV RBX,R8
00d3c27d  bf01000000              MOV EDI,0x1
00d3c282  488d3597852400          LEA RSI,[0xf84820]
00d3c289  e8529471ff              CALL 0x004556e0
00d3c28e  4989d8                  MOV R8,RBX
00d3c291  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00d3c299  4c89842448020000        MOV qword ptr [RSP + 0x248],R8
00d3c2a1  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d3c2a9  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00d3c2b1  4889da                  MOV RDX,RBX
00d3c2b4  4829cb                  SUB RBX,RCX
00d3c2b7  4929d0                  SUB R8,RDX
00d3c2ba  48c1e203                SHL RDX,0x3
00d3c2be  48c1fb3f                SAR RBX,0x3f
00d3c2c2  4821da                  AND RDX,RBX
00d3c2c5  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d3c2c9  488dbc2498020000        LEA RDI,[RSP + 0x298]
00d3c2d1  be01000000              MOV ESI,0x1
00d3c2d6  488d0543852400          LEA RAX,[0xf84820]
00d3c2dd  4c89c1                  MOV RCX,R8
00d3c2e0  e87bc96dff              CALL 0x00418c60
00d3c2e5  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d3c2ed  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00d3c2f5  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d3c2fc  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00d3c304  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d3c30b  833dced2550100          CMP dword ptr [0x022995e0],0x0
00d3c312  750c                    JNZ 0x00d3c320
00d3c314  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00d3c31c  eb1d                    JMP 0x00d3c33b
00d3c320  e89b7973ff              CALL 0x00473cc0
00d3c325  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00d3c32d  49890b                  MOV qword ptr [R11],RCX
00d3c330  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d3c337  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3c33b  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d3c342  e819e2fcff              CALL 0x00d0a560
00d3c347  4885ff                  TEST RDI,RDI
00d3c34a  0f84f6030000            JZ 0x00d3c746
00d3c350  4889bc2420020000        MOV qword ptr [RSP + 0x220],RDI
00d3c358  4889b42478020000        MOV qword ptr [RSP + 0x278],RSI
00d3c360  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3c364  4889f0                  MOV RAX,RSI
00d3c367  ffd1                    CALL RCX
00d3c369  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00d3c371  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d3c379  b8ad010000              MOV EAX,0x1ad
00d3c37e  6690                    NOP
00d3c380  e8dba2a7ff              CALL 0x007b6660
00d3c385  4889c1                  MOV RCX,RAX
00d3c388  4889df                  MOV RDI,RBX
00d3c38b  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00d3c393  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d3c39b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3c3a0  e85b8e7dff              CALL 0x00515200
00d3c3a5  4885c0                  TEST RAX,RAX
00d3c3a8  0f8c3e020000            JL 0x00d3c5ec
00d3c3ae  440f11bc2408030000      MOVUPS xmmword ptr [RSP + 0x308],XMM15
00d3c3b7  488b8424b0070000        MOV RAX,qword ptr [RSP + 0x7b0]
00d3c3bf  488b9c24b8070000        MOV RBX,qword ptr [RSP + 0x7b8]
00d3c3c7  e854396dff              CALL 0x0040fd20
00d3c3cc  488d0dede01f00          LEA RCX,[0xf3a4c0]
00d3c3d3  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00d3c3db  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d3c3e3  488d057dcf3b00          LEA RAX,[0x10f9367]
00d3c3ea  bb0b000000              MOV EBX,0xb
00d3c3ef  bf01000000              MOV EDI,0x1
00d3c3f4  4889fe                  MOV RSI,RDI
00d3c3f7  488d8c2408030000        LEA RCX,[RSP + 0x308]
00d3c3ff  90                      NOP
00d3c400  e8bb3d7cff              CALL 0x005001c0
00d3c405  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d3c40d  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d3c415  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d3c41d  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d3c421  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00d3c429  ffd2                    CALL RDX
00d3c42b  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d3c433  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d3c43b  488d05defe2000          LEA RAX,[0xf4c320]
00d3c442  e8395f6dff              CALL 0x00412380
00d3c447  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d3c44f  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00d3c457  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d3c45f  90                      NOP
00d3c460  e8bb386dff              CALL 0x0040fd20
00d3c465  488d0d54e01f00          LEA RCX,[0xf3a4c0]
00d3c46c  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d3c474  48890a                  MOV qword ptr [RDX],RCX
00d3c477  833d62d1550100          CMP dword ptr [0x022995e0],0x0
00d3c47e  6690                    NOP
00d3c480  7410                    JZ 0x00d3c492
00d3c482  e8397873ff              CALL 0x00473cc0
00d3c487  498903                  MOV qword ptr [R11],RAX
00d3c48a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d3c48e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d3c492  48894208                MOV qword ptr [RDX + 0x8],RAX
00d3c496  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d3c49e  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d3c4a6  e875386dff              CALL 0x0040fd20
00d3c4ab  488d0d0ee01f00          LEA RCX,[0xf3a4c0]
00d3c4b2  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d3c4ba  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3c4be  833d1bd1550100          CMP dword ptr [0x022995e0],0x0
00d3c4c5  7410                    JZ 0x00d3c4d7
00d3c4c7  e8f47773ff              CALL 0x00473cc0
00d3c4cc  498903                  MOV qword ptr [R11],RAX
00d3c4cf  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3c4d3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3c4d7  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3c4db  488b8424a0070000        MOV RAX,qword ptr [RSP + 0x7a0]
00d3c4e3  488b9c24a8070000        MOV RBX,qword ptr [RSP + 0x7a8]
00d3c4eb  4889d1                  MOV RCX,RDX
00d3c4ee  bf02000000              MOV EDI,0x2
00d3c4f3  4889fe                  MOV RSI,RDI
00d3c4f6  e8a5f9fdff              CALL 0x00d1bea0
00d3c4fb  440f11bc2408030000      MOVUPS xmmword ptr [RSP + 0x308],XMM15
00d3c504  488b8424b0070000        MOV RAX,qword ptr [RSP + 0x7b0]
00d3c50c  488b9c24b8070000        MOV RBX,qword ptr [RSP + 0x7b8]
00d3c514  e807386dff              CALL 0x0040fd20
00d3c519  488d15a0df1f00          LEA RDX,[0xf3a4c0]
00d3c520  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00d3c528  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d3c530  488d0530ce3b00          LEA RAX,[0x10f9367]
00d3c537  bb0b000000              MOV EBX,0xb
00d3c53c  488d8c2408030000        LEA RCX,[RSP + 0x308]
00d3c544  bf01000000              MOV EDI,0x1
00d3c549  4889fe                  MOV RSI,RDI
00d3c54c  e86f3c7cff              CALL 0x005001c0
00d3c551  4889c1                  MOV RCX,RAX
00d3c554  4889df                  MOV RDI,RBX
00d3c557  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3c55f  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3c567  e8d4acd1ff              CALL 0x00a57240
00d3c56c  440f11bc2418030000      MOVUPS xmmword ptr [RSP + 0x318],XMM15
00d3c575  48c784242803000000000000  MOV qword ptr [RSP + 0x328],0x0
00d3c581  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d3c589  48899c2400030000        MOV qword ptr [RSP + 0x300],RBX
00d3c591  48c7842408020000cd290000  MOV qword ptr [RSP + 0x208],0x29cd
00d3c59d  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d3c5a5  488b942480070000        MOV RDX,qword ptr [RSP + 0x780]
00d3c5ad  4c8b02                  MOV R8,qword ptr [RDX]
00d3c5b0  41ffd0                  CALL R8
00d3c5b3  4c8b842408020000        MOV R8,qword ptr [RSP + 0x208]
00d3c5bb  488bbc24f8020000        MOV RDI,qword ptr [RSP + 0x2f8]
00d3c5c3  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00d3c5cb  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00d3c5d3  488bb42400030000        MOV RSI,qword ptr [RSP + 0x300]
00d3c5db  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d3c5e3  4881c488070000          ADD RSP,0x788
00d3c5ea  5d                      POP RBP
00d3c5eb  c3                      RET
00d3c5ec  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d3c5f4  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d3c5f8  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00d3c600  ffd2                    CALL RDX
00d3c602  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d3c60a  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d3c612  488d0507fd2000          LEA RAX,[0xf4c320]
00d3c619  e8625d6dff              CALL 0x00412380
00d3c61e  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00d3c626  488d0d93de1f00          LEA RCX,[0xf3a4c0]
00d3c62d  488908                  MOV qword ptr [RAX],RCX
00d3c630  488d156990db00          LEA RDX,[0x1af56a0]
00d3c637  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3c63b  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00d3c643  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d3c64b  e8d0366dff              CALL 0x0040fd20
00d3c650  488d0d69de1f00          LEA RCX,[0xf3a4c0]
00d3c657  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00d3c65f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3c663  833d76cf550100          CMP dword ptr [0x022995e0],0x0
00d3c66a  7410                    JZ 0x00d3c67c
00d3c66c  e84f7673ff              CALL 0x00473cc0
00d3c671  498903                  MOV qword ptr [R11],RAX
00d3c674  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3c678  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3c67c  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3c680  488b8424a0070000        MOV RAX,qword ptr [RSP + 0x7a0]
00d3c688  488b9c24a8070000        MOV RBX,qword ptr [RSP + 0x7a8]
00d3c690  4889d1                  MOV RCX,RDX
00d3c693  bf02000000              MOV EDI,0x2
00d3c698  4889fe                  MOV RSI,RDI
00d3c69b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3c6a0  e8fbf7fdff              CALL 0x00d1bea0
00d3c6a5  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d3c6ad  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3c6b5  488d0d67c83d00          LEA RCX,[0x1118f23]
00d3c6bc  bf23000000              MOV EDI,0x23
00d3c6c1  e87aabd1ff              CALL 0x00a57240
00d3c6c6  440f11bc2418030000      MOVUPS xmmword ptr [RSP + 0x318],XMM15
00d3c6cf  48c784242803000000000000  MOV qword ptr [RSP + 0x328],0x0
00d3c6db  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d3c6e3  48899c2400030000        MOV qword ptr [RSP + 0x300],RBX
00d3c6eb  48c7842408020000ce290000  MOV qword ptr [RSP + 0x208],0x29ce
00d3c6f7  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d3c6ff  488b942480070000        MOV RDX,qword ptr [RSP + 0x780]
00d3c707  4c8b02                  MOV R8,qword ptr [RDX]
00d3c70a  41ffd0                  CALL R8
00d3c70d  4c8b842408020000        MOV R8,qword ptr [RSP + 0x208]
00d3c715  488bbc24f8020000        MOV RDI,qword ptr [RSP + 0x2f8]
00d3c71d  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00d3c725  488bb42400030000        MOV RSI,qword ptr [RSP + 0x300]
00d3c72d  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d3c735  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00d3c73d  4881c488070000          ADD RSP,0x788
00d3c744  5d                      POP RBP
00d3c745  c3                      RET
00d3c746  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d3c74e  48899c2420030000        MOV qword ptr [RSP + 0x320],RBX
00d3c756  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00d3c75e  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00d3c767  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d3c773  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d3c77b  488b942480070000        MOV RDX,qword ptr [RSP + 0x780]
00d3c783  488b02                  MOV RAX,qword ptr [RDX]
00d3c786  ffd0                    CALL RAX
00d3c788  4c8b842408020000        MOV R8,qword ptr [RSP + 0x208]
00d3c790  488bbc24f8020000        MOV RDI,qword ptr [RSP + 0x2f8]
00d3c798  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00d3c7a0  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00d3c7a8  488bb42400030000        MOV RSI,qword ptr [RSP + 0x300]
00d3c7b0  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d3c7b8  4881c488070000          ADD RSP,0x788
00d3c7bf  5d                      POP RBP
00d3c7c0  c3                      RET
00d3c7ff  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3c804  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3c809  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3c80e  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3c813  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3c818  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d3c81d  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d3c822  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d3c827  e8b45573ff              CALL 0x00471de0
00d3c82c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3c831  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3c836  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3c83b  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3c840  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3c845  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d3c84a  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d3c84f  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d3c854  e947f3ffff              JMP 0x00d3bba0
