// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelRoute
// function_id: FUNC-0xd23c00
// entry: 0xd23c00  body_end(excl): 0xd24b38
// instructions: 699

00d23c00  4c8da424c8f8ffff        LEA R12,[RSP + -0x738]
00d23c08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d23c0c  0f86fd0e0000            JBE 0x00d24b0f
00d23c12  55                      PUSH RBP
00d23c13  4889e5                  MOV RBP,RSP
00d23c16  4881ecb0070000          SUB RSP,0x7b0
00d23c1d  66440fd6bc24a8070000    MOVQ qword ptr [RSP + 0x7a8],XMM15
00d23c27  48898c24d0070000        MOV qword ptr [RSP + 0x7d0],RCX
00d23c2f  48899c24c8070000        MOV qword ptr [RSP + 0x7c8],RBX
00d23c37  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d23c3f  48c784247802000000000000  MOV qword ptr [RSP + 0x278],0x0
00d23c4b  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d23c54  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d23c60  488d0539eb3100          LEA RAX,[0x10427a0]
00d23c67  e814e76eff              CALL 0x00412380
00d23c6c  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d23c74  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d23c7c  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d23c84  e8d7feffff              CALL 0x00d23b60
00d23c89  4885c0                  TEST RAX,RAX
00d23c8c  0f85160e0000            JNZ 0x00d24aa8
00d23c92  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d23c9a  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d23ca2  e8396fffff              CALL 0x00d1abe0
00d23ca7  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00d23caf  48899c2470030000        MOV qword ptr [RSP + 0x370],RBX
00d23cb7  488d05a21f5401          LEA RAX,[0x2265c60]
00d23cbe  488d1dfb672100          LEA RBX,[0xf3a4c0]
00d23cc5  488d8c2468030000        LEA RCX,[RSP + 0x368]
00d23ccd  e84e9575ff              CALL 0x0047d220
00d23cd2  84c9                    TEST CL,CL
00d23cd4  7449                    JZ 0x00d23d1f
00d23cd6  4885c0                  TEST RAX,RAX
00d23cd9  7435                    JZ 0x00d23d10
00d23cdb  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d23ce2  7523                    JNZ 0x00d23d07
00d23ce4  488d15d5672100          LEA RDX,[0xf3a4c0]
00d23ceb  4839d0                  CMP RAX,RDX
00d23cee  7527                    JNZ 0x00d23d17
00d23cf0  488b13                  MOV RDX,qword ptr [RBX]
00d23cf3  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d23cf7  31c0                    XOR EAX,EAX
00d23cf9  4889d3                  MOV RBX,RDX
00d23cfc  0f1f4000                NOP dword ptr [RAX]
00d23d00  e8bb5c73ff              CALL 0x004599c0
00d23d05  eb1e                    JMP 0x00d23d25
00d23d07  488d15b2672100          LEA RDX,[0xf3a4c0]
00d23d0e  eb07                    JMP 0x00d23d17
00d23d10  488d15a9672100          LEA RDX,[0xf3a4c0]
00d23d17  31c9                    XOR ECX,ECX
00d23d19  31db                    XOR EBX,EBX
00d23d1b  31c0                    XOR EAX,EAX
00d23d1d  eb06                    JMP 0x00d23d25
00d23d1f  31c0                    XOR EAX,EAX
00d23d21  31c9                    XOR ECX,ECX
00d23d23  31db                    XOR EBX,EBX
00d23d25  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d23d2d  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d23d35  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d23d3d  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d23d45  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d23d4d  e88e6effff              CALL 0x00d1abe0
00d23d52  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d23d5a  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00d23d62  488d05171f5401          LEA RAX,[0x2265c80]
00d23d69  488d1d50672100          LEA RBX,[0xf3a4c0]
00d23d70  488d8c2458030000        LEA RCX,[RSP + 0x358]
00d23d78  e8a39475ff              CALL 0x0047d220
00d23d7d  0f1f00                  NOP dword ptr [RAX]
00d23d80  84c9                    TEST CL,CL
00d23d82  7433                    JZ 0x00d23db7
00d23d84  4885c0                  TEST RAX,RAX
00d23d87  7423                    JZ 0x00d23dac
00d23d89  81781043ddd699          CMP dword ptr [RAX + 0x10],0x99d6dd43
00d23d90  7511                    JNZ 0x00d23da3
00d23d92  488d0d67692100          LEA RCX,[0xf3a700]
00d23d99  4839c8                  CMP RAX,RCX
00d23d9c  7515                    JNZ 0x00d23db3
00d23d9e  488b03                  MOV RAX,qword ptr [RBX]
00d23da1  eb16                    JMP 0x00d23db9
00d23da3  488d0d56692100          LEA RCX,[0xf3a700]
00d23daa  eb07                    JMP 0x00d23db3
00d23dac  488d0d4d692100          LEA RCX,[0xf3a700]
00d23db3  31c0                    XOR EAX,EAX
00d23db5  eb02                    JMP 0x00d23db9
00d23db7  31c0                    XOR EAX,EAX
00d23db9  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d23dc1  488dbc24a8050000        LEA RDI,[RSP + 0x5a8]
00d23dc9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23dce  488d6c24f0              LEA RBP,[RSP + -0x10]
00d23dd3  e8200575ff              CALL 0x004742f8
00d23dd8  488b6d00                MOV RBP,qword ptr [RBP]
00d23ddc  0f1f4000                NOP dword ptr [RAX]
00d23de0  e87b33ffff              CALL 0x00d17160
00d23de5  488dbc24a8050000        LEA RDI,[RSP + 0x5a8]
00d23ded  4889e6                  MOV RSI,RSP
00d23df0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d23df9  0f1f8000000000          NOP dword ptr [RAX]
00d23e00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23e05  488d6c24f0              LEA RBP,[RSP + -0x10]
00d23e0a  e8710775ff              CALL 0x00474580
00d23e0f  488b6d00                MOV RBP,qword ptr [RBP]
00d23e13  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00d23e1b  488db424a8050000        LEA RSI,[RSP + 0x5a8]
00d23e23  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23e28  488d6c24f0              LEA RBP,[RSP + -0x10]
00d23e2d  e84e0775ff              CALL 0x00474580
00d23e32  488b6d00                MOV RBP,qword ptr [RBP]
00d23e36  4885c0                  TEST RAX,RAX
00d23e39  7407                    JZ 0x00d23e42
00d23e3b  be0a000000              MOV ESI,0xa
00d23e40  eb35                    JMP 0x00d23e77
00d23e42  488b9c24a0040000        MOV RBX,qword ptr [RSP + 0x4a0]
00d23e4a  488d05ef852600          LEA RAX,[0xf8c440]
00d23e51  488d0de9d63e00          LEA RCX,[0x1111541]
00d23e58  bf1e000000              MOV EDI,0x1e
00d23e5d  0f1f00                  NOP dword ptr [RAX]
00d23e60  e81b3c6fff              CALL 0x00417a80
00d23e65  488b10                  MOV RDX,qword ptr [RAX]
00d23e68  0fb6f3                  MOVZX ESI,BL
00d23e6b  4885f6                  TEST RSI,RSI
00d23e6e  be0a000000              MOV ESI,0xa
00d23e73  480f45f2                CMOVNZ RSI,RDX
00d23e77  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00d23e7f  90                      NOP
00d23e80  e87b447bff              CALL 0x004d8300
00d23e85  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00d23e8d  48899c2498030000        MOV qword ptr [RSP + 0x398],RBX
00d23e95  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00d23e9d  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00d23ea5  90                      NOP
00d23ea6  480fbae03f              BT RAX,0x3f
00d23eab  7317                    JNC 0x00d23ec4
00d23ead  48d1e0                  SHL RAX,0x1
00d23eb0  48c1e81f                SHR RAX,0x1f
00d23eb4  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d23ebe  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d23ec2  eb0a                    JMP 0x00d23ece
00d23ec4  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d23ece  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00d23ed6  4c29c3                  SUB RBX,R8
00d23ed9  49b800096e88f1ffffff    MOV R8,-0xe7791f700
00d23ee3  4e8d0c03                LEA R9,[RBX + R8*0x1]
00d23ee7  4c8b942430020000        MOV R10,qword ptr [RSP + 0x230]
00d23eef  4d39ca                  CMP R10,R9
00d23ef2  7c28                    JL 0x00d23f1c
00d23ef4  4c8b8c2488020000        MOV R9,qword ptr [RSP + 0x288]
00d23efc  0f1f4000                NOP dword ptr [RAX]
00d23f00  4d85c9                  TEST R9,R9
00d23f03  7417                    JZ 0x00d23f1c
00d23f05  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d23f0d  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d23f15  31d2                    XOR EDX,EDX
00d23f17  e906070000              JMP 0x00d24622
00d23f1c  0f1f4000                NOP dword ptr [RAX]
00d23f20  e87ba6ffff              CALL 0x00d1e5a0
00d23f25  4889d9                  MOV RCX,RBX
00d23f28  488d3d4e913e00          LEA RDI,[0x110d07d]
00d23f2f  be1b000000              MOV ESI,0x1b
00d23f34  4889c3                  MOV RBX,RAX
00d23f37  31c0                    XOR EAX,EAX
00d23f39  e8425573ff              CALL 0x00459480
00d23f3e  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00d23f46  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d23f4e  488d052e943d00          LEA RAX,[0x10fd383]
00d23f55  bb0f000000              MOV EBX,0xf
00d23f5a  e8c19dffff              CALL 0x00d1dd20
00d23f5f  488d1d5a4e5701          LEA RBX,[0x2298dc0]
00d23f66  4889c1                  MOV RCX,RAX
00d23f69  488d0540c8dd00          LEA RAX,[0x1b007b0]
00d23f70  e8ebaa81ff              CALL 0x0053ea60
00d23f75  48898c24a8070000        MOV qword ptr [RSP + 0x7a8],RCX
00d23f7d  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d23f85  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00d23f8d  488bbc2450020000        MOV RDI,qword ptr [RSP + 0x250]
00d23f95  488d35c8533c00          LEA RSI,[0x10e9364]
00d23f9c  41b803000000            MOV R8D,0x3
00d23fa2  e89942feff              CALL 0x00d08240
00d23fa7  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d23faf  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d23fb3  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d23fb7  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00d23fbf  90                      NOP
00d23fc0  90                      NOP
00d23fc1  bb0c000000              MOV EBX,0xc
00d23fc6  488d05d05b3d00          LEA RAX,[0x10f9b9d]
00d23fcd  e82ed3a1ff              CALL 0x00741300
00d23fd2  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d23fda  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d23fe2  488d0517982200          LEA RAX,[0xf4d800]
00d23fe9  e892e36eff              CALL 0x00412380
00d23fee  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d23ff6  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d23ffe  488d0d83a13d00          LEA RCX,[0x10fe188]
00d24005  488908                  MOV qword ptr [RAX],RCX
00d24008  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d24010  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d24018  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00d24020  488d0539493100          LEA RAX,[0x1038960]
00d24027  e8343e6fff              CALL 0x00417e60
00d2402c  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d24034  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2403c  833d9d55570100          CMP dword ptr [0x022995e0],0x0
00d24043  750a                    JNZ 0x00d2404f
00d24045  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d2404d  eb17                    JMP 0x00d24066
00d2404f  e86cfc74ff              CALL 0x00473cc0
00d24054  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d2405c  49890b                  MOV qword ptr [R11],RCX
00d2405f  488b10                  MOV RDX,qword ptr [RAX]
00d24062  49895308                MOV qword ptr [R11 + 0x8],RDX
00d24066  488908                  MOV qword ptr [RAX],RCX
00d24069  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d24071  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d24079  e8626bffff              CALL 0x00d1abe0
00d2407e  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d24086  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d2408e  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00d24096  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d2409a  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d2409e  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00d240a6  90                      NOP
00d240a7  488d055b7d3d00          LEA RAX,[0x10fbe09]
00d240ae  bb0e000000              MOV EBX,0xe
00d240b3  e848d2a1ff              CALL 0x00741300
00d240b8  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d240c0  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d240c8  488d0531972200          LEA RAX,[0xf4d800]
00d240cf  e8ace26eff              CALL 0x00412380
00d240d4  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d240dc  48894808                MOV qword ptr [RAX + 0x8],RCX
00d240e0  833df954570100          CMP dword ptr [0x022995e0],0x0
00d240e7  750a                    JNZ 0x00d240f3
00d240e9  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d240f1  eb10                    JMP 0x00d24103
00d240f3  e8a8fb74ff              CALL 0x00473ca0
00d240f8  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d24100  498913                  MOV qword ptr [R11],RDX
00d24103  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00d2410b  488910                  MOV qword ptr [RAX],RDX
00d2410e  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00d24116  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d2411e  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00d24126  488d0533483100          LEA RAX,[0x1038960]
00d2412d  e82e3d6fff              CALL 0x00417e60
00d24132  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2413a  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d24142  833d9754570100          CMP dword ptr [0x022995e0],0x0
00d24149  750a                    JNZ 0x00d24155
00d2414b  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d24153  eb17                    JMP 0x00d2416c
00d24155  e866fb74ff              CALL 0x00473cc0
00d2415a  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d24162  49890b                  MOV qword ptr [R11],RCX
00d24165  488b10                  MOV RDX,qword ptr [RAX]
00d24168  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2416c  488908                  MOV qword ptr [RAX],RCX
00d2416f  90                      NOP
00d24170  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00d24178  48c7417801000000        MOV qword ptr [RCX + 0x78],0x1
00d24180  488b1549e55101          MOV RDX,qword ptr [0x022426d0]
00d24187  488b1d4ae55101          MOV RBX,qword ptr [0x022426d8]
00d2418e  48895158                MOV qword ptr [RCX + 0x58],RDX
00d24192  833d4754570100          CMP dword ptr [0x022995e0],0x0
00d24199  7415                    JZ 0x00d241b0
00d2419b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d241a0  e81bfb74ff              CALL 0x00473cc0
00d241a5  49891b                  MOV qword ptr [R11],RBX
00d241a8  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00d241ac  49895308                MOV qword ptr [R11 + 0x8],RDX
00d241b0  48895960                MOV qword ptr [RCX + 0x60],RBX
00d241b4  48c784241803000000000000  MOV qword ptr [RSP + 0x318],0x0
00d241c0  488d05195e2b00          LEA RAX,[0xfd9fe0]
00d241c7  e8b4e16eff              CALL 0x00412380
00d241cc  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d241d4  488d0de5150000          LEA RCX,[0xd257c0]
00d241db  488908                  MOV qword ptr [RAX],RCX
00d241de  488d051bef2c00          LEA RAX,[0xff3100]
00d241e5  e896e16eff              CALL 0x00412380
00d241ea  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00d241f2  48894808                MOV qword ptr [RAX + 0x8],RCX
00d241f6  833de353570100          CMP dword ptr [0x022995e0],0x0
00d241fd  750a                    JNZ 0x00d24209
00d241ff  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00d24207  eb10                    JMP 0x00d24219
00d24209  e892fa74ff              CALL 0x00473ca0
00d2420e  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00d24216  498913                  MOV qword ptr [R11],RDX
00d24219  488910                  MOV qword ptr [RAX],RDX
00d2421c  48c740180f000000        MOV qword ptr [RAX + 0x18],0xf
00d24224  488d1558913d00          LEA RDX,[0x10fd383]
00d2422b  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2422f  833daa53570100          CMP dword ptr [0x022995e0],0x0
00d24236  750a                    JNZ 0x00d24242
00d24238  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d24240  eb18                    JMP 0x00d2425a
00d24242  e879fa74ff              CALL 0x00473cc0
00d24247  498903                  MOV qword ptr [R11],RAX
00d2424a  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d24252  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d24256  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2425a  48894208                MOV qword ptr [RDX + 0x8],RAX
00d2425e  4889942418030000        MOV qword ptr [RSP + 0x318],RDX
00d24266  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d2426e  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d24275  4c8d4301                LEA R8,[RBX + 0x1]
00d24279  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d24280  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d24287  4c39c1                  CMP RCX,R8
00d2428a  7327                    JNC 0x00d242b3
00d2428c  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d24294  4c89c3                  MOV RBX,R8
00d24297  bf01000000              MOV EDI,0x1
00d2429c  488d357d052600          LEA RSI,[0xf84820]
00d242a3  e8381473ff              CALL 0x004556e0
00d242a8  4989d8                  MOV R8,RBX
00d242ab  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d242b3  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d242bb  4c89842468020000        MOV qword ptr [RSP + 0x268],R8
00d242c3  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d242cb  4889da                  MOV RDX,RBX
00d242ce  4829cb                  SUB RBX,RCX
00d242d1  4929d0                  SUB R8,RDX
00d242d4  48c1e203                SHL RDX,0x3
00d242d8  48c1fb3f                SAR RBX,0x3f
00d242dc  4821da                  AND RDX,RBX
00d242df  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d242e3  488dbc2418030000        LEA RDI,[RSP + 0x318]
00d242eb  be01000000              MOV ESI,0x1
00d242f0  488d0529052600          LEA RAX,[0xf84820]
00d242f7  4c89c1                  MOV RCX,R8
00d242fa  e861496fff              CALL 0x00418c60
00d242ff  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d24307  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00d2430f  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d24316  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d2431e  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d24325  833db452570100          CMP dword ptr [0x022995e0],0x0
00d2432c  750a                    JNZ 0x00d24338
00d2432e  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d24336  eb1b                    JMP 0x00d24353
00d24338  e883f974ff              CALL 0x00473cc0
00d2433d  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d24345  49890b                  MOV qword ptr [R11],RCX
00d24348  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d2434f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d24353  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d2435a  e80162feff              CALL 0x00d0a560
00d2435f  90                      NOP
00d24360  4885ff                  TEST RDI,RDI
00d24363  0f84b2010000            JZ 0x00d2451b
00d24369  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00d24371  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d24379  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d24381  4889b424a0020000        MOV qword ptr [RSP + 0x2a0],RSI
00d24389  4889bc2440020000        MOV qword ptr [RSP + 0x240],RDI
00d24391  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d24395  4889f0                  MOV RAX,RSI
00d24398  ffd1                    CALL RCX
00d2439a  488d0de79a3d00          LEA RCX,[0x10fde88]
00d243a1  bf10000000              MOV EDI,0x10
00d243a6  e8550e7fff              CALL 0x00515200
00d243ab  4885c0                  TEST RAX,RAX
00d243ae  0f8db4000000            JGE 0x00d24468
00d243b4  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d243bc  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d243c0  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00d243c8  ffd1                    CALL RCX
00d243ca  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00d243d2  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d243da  488d053f7f2200          LEA RAX,[0xf4c320]
00d243e1  e89adf6eff              CALL 0x00412380
00d243e6  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d243ee  488d0dcb602100          LEA RCX,[0xf3a4c0]
00d243f5  488908                  MOV qword ptr [RAX],RCX
00d243f8  488d1581fedc00          LEA RDX,[0x1af4280]
00d243ff  48895008                MOV qword ptr [RAX + 0x8],RDX
00d24403  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d2440b  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d24413  e808b96eff              CALL 0x0040fd20
00d24418  488d0da1602100          LEA RCX,[0xf3a4c0]
00d2441f  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00d24427  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2442b  833dae51570100          CMP dword ptr [0x022995e0],0x0
00d24432  7410                    JZ 0x00d24444
00d24434  e887f874ff              CALL 0x00473cc0
00d24439  498903                  MOV qword ptr [R11],RAX
00d2443c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d24440  4d894308                MOV qword ptr [R11 + 0x8],R8
00d24444  48894218                MOV qword ptr [RDX + 0x18],RAX
00d24448  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d24450  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d24458  4889d1                  MOV RCX,RDX
00d2445b  bf02000000              MOV EDI,0x2
00d24460  4889fe                  MOV RSI,RDI
00d24463  e8387affff              CALL 0x00d1bea0
00d24468  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d24470  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d24478  e86367ffff              CALL 0x00d1abe0
00d2447d  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d24485  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d2448d  488d05cc175401          LEA RAX,[0x2265c60]
00d24494  488d1d25602100          LEA RBX,[0xf3a4c0]
00d2449b  488d8c2448030000        LEA RCX,[RSP + 0x348]
00d244a3  e8788d75ff              CALL 0x0047d220
00d244a8  84c9                    TEST CL,CL
00d244aa  7457                    JZ 0x00d24503
00d244ac  4885c0                  TEST RAX,RAX
00d244af  7431                    JZ 0x00d244e2
00d244b1  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d244b8  751f                    JNZ 0x00d244d9
00d244ba  488d15ff5f2100          LEA RDX,[0xf3a4c0]
00d244c1  4839d0                  CMP RAX,RDX
00d244c4  7523                    JNZ 0x00d244e9
00d244c6  488b13                  MOV RDX,qword ptr [RBX]
00d244c9  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d244cd  31c0                    XOR EAX,EAX
00d244cf  4889d3                  MOV RBX,RDX
00d244d2  e8e95473ff              CALL 0x004599c0
00d244d7  eb42                    JMP 0x00d2451b
00d244d9  488d15e05f2100          LEA RDX,[0xf3a4c0]
00d244e0  eb07                    JMP 0x00d244e9
00d244e2  488d15d75f2100          LEA RDX,[0xf3a4c0]
00d244e9  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d244f1  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d244f9  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d24501  eb18                    JMP 0x00d2451b
00d24503  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d2450b  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d24513  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d2451b  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d24523  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d2452b  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d24533  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d2453b  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d24543  e89866ffff              CALL 0x00d1abe0
00d24548  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d24550  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d24558  e8a33d7bff              CALL 0x004d8300
00d2455d  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d24565  48899c2480030000        MOV qword ptr [RSP + 0x380],RBX
00d2456d  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00d24575  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00d2457d  90                      NOP
00d2457e  480fbae13f              BT RCX,0x3f
00d24583  7315                    JNC 0x00d2459a
00d24585  48d1e1                  SHL RCX,0x1
00d24588  48c1e91f                SHR RCX,0x1f
00d2458c  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d24596  488d1c11                LEA RBX,[RCX + RDX*0x1]
00d2459a  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d245a2  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00d245aa  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d245b2  e869b76eff              CALL 0x0040fd20
00d245b7  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d245bf  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00d245c9  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d245d1  4801d1                  ADD RCX,RDX
00d245d4  4889c8                  MOV RAX,RCX
00d245d7  e8c4b66eff              CALL 0x0040fca0
00d245dc  488d1ddd5e2100          LEA RBX,[0xf3a4c0]
00d245e3  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00d245eb  488d3d0e612100          LEA RDI,[0xf3a700]
00d245f2  4889c6                  MOV RSI,RAX
00d245f5  488d0584165401          LEA RAX,[0x2265c80]
00d245fc  0f1f4000                NOP dword ptr [RAX]
00d24600  e8db8d75ff              CALL 0x0047d3e0
00d24605  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d2460d  4c8b8c2488020000        MOV R9,qword ptr [RSP + 0x288]
00d24615  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d2461d  ba01000000              MOV EDX,0x1
00d24622  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d2462a  4c898c2488020000        MOV qword ptr [RSP + 0x288],R9
00d24632  88942406020000          MOV byte ptr [RSP + 0x206],DL
00d24639  4889c3                  MOV RBX,RAX
00d2463c  488d3d9d1e1f00          LEA RDI,[0xf164e0]
00d24643  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d2464b  4c89c8                  MOV RAX,R9
00d2464e  e8ad6d7fff              CALL 0x0051b400
00d24653  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d2465b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d24660  4885c0                  TEST RAX,RAX
00d24663  7524                    JNZ 0x00d24689
00d24665  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d2466d  488b5620                MOV RDX,qword ptr [RSI + 0x20]
00d24671  4885d2                  TEST RDX,RDX
00d24674  7405                    JZ 0x00d2467b
00d24676  488b12                  MOV RDX,qword ptr [RDX]
00d24679  eb05                    JMP 0x00d24680
00d2467b  31d2                    XOR EDX,EDX
00d2467d  0f1f00                  NOP dword ptr [RAX]
00d24680  4885d2                  TEST RDX,RDX
00d24683  0f8587010000            JNZ 0x00d24810
00d24689  488d05907c2200          LEA RAX,[0xf4c320]
00d24690  e8ebdc6eff              CALL 0x00412380
00d24695  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00d2469d  488d0d1c5e2100          LEA RCX,[0xf3a4c0]
00d246a4  488908                  MOV qword ptr [RAX],RCX
00d246a7  488d15e2fbdc00          LEA RDX,[0x1af4290]
00d246ae  48895008                MOV qword ptr [RAX + 0x8],RDX
00d246b2  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d246ba  31c0                    XOR EAX,EAX
00d246bc  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d246c4  e8375173ff              CALL 0x00459800
00d246c9  e852b66eff              CALL 0x0040fd20
00d246ce  488d0deb5d2100          LEA RCX,[0xf3a4c0]
00d246d5  488b9424c8020000        MOV RDX,qword ptr [RSP + 0x2c8]
00d246dd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d246e1  833df84e570100          CMP dword ptr [0x022995e0],0x0
00d246e8  7410                    JZ 0x00d246fa
00d246ea  e8d1f574ff              CALL 0x00473cc0
00d246ef  498903                  MOV qword ptr [R11],RAX
00d246f2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d246f6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d246fa  48894218                MOV qword ptr [RDX + 0x18],RAX
00d246fe  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d24706  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d2470e  4889d1                  MOV RCX,RDX
00d24711  bf02000000              MOV EDI,0x2
00d24716  4889fe                  MOV RSI,RDI
00d24719  e88277ffff              CALL 0x00d1bea0
00d2471e  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d24726  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d2472e  e8ad64ffff              CALL 0x00d1abe0
00d24733  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d2473b  48899c2440030000        MOV qword ptr [RSP + 0x340],RBX
00d24743  488d0516155401          LEA RAX,[0x2265c60]
00d2474a  488d1d6f5d2100          LEA RBX,[0xf3a4c0]
00d24751  488d8c2438030000        LEA RCX,[RSP + 0x338]
00d24759  e8c28a75ff              CALL 0x0047d220
00d2475e  6690                    NOP
00d24760  84c9                    TEST CL,CL
00d24762  0f848e000000            JZ 0x00d247f6
00d24768  4885c0                  TEST RAX,RAX
00d2476b  7468                    JZ 0x00d247d5
00d2476d  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d24774  7556                    JNZ 0x00d247cc
00d24776  488d15435d2100          LEA RDX,[0xf3a4c0]
00d2477d  0f1f00                  NOP dword ptr [RAX]
00d24780  4839d0                  CMP RAX,RDX
00d24783  7557                    JNZ 0x00d247dc
00d24785  488b13                  MOV RDX,qword ptr [RBX]
00d24788  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d2478c  31c0                    XOR EAX,EAX
00d2478e  4889d3                  MOV RBX,RDX
00d24791  e82a5273ff              CALL 0x004599c0
00d24796  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d2479e  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d247a6  488d3d331d1f00          LEA RDI,[0xf164e0]
00d247ad  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d247b5  e8466c7fff              CALL 0x0051b400
00d247ba  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d247c2  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d247ca  eb54                    JMP 0x00d24820
00d247cc  488d15ed5c2100          LEA RDX,[0xf3a4c0]
00d247d3  eb07                    JMP 0x00d247dc
00d247d5  488d15e45c2100          LEA RDX,[0xf3a4c0]
00d247dc  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d247e4  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d247ec  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d247f4  eb2a                    JMP 0x00d24820
00d247f6  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d247fe  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d24806  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d2480e  eb10                    JMP 0x00d24820
00d24810  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d24818  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d24820  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d24828  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00d24830  4885c0                  TEST RAX,RAX
00d24833  0f8465010000            JZ 0x00d2499e
00d24839  488d05e07a2200          LEA RAX,[0xf4c320]
00d24840  e83bdb6eff              CALL 0x00412380
00d24845  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00d2484d  488d0d6c5c2100          LEA RCX,[0xf3a4c0]
00d24854  488908                  MOV qword ptr [RAX],RCX
00d24857  488d1542fadc00          LEA RDX,[0x1af42a0]
00d2485e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d24862  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d2486a  31c0                    XOR EAX,EAX
00d2486c  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d24874  e8874f73ff              CALL 0x00459800
00d24879  e8a2b46eff              CALL 0x0040fd20
00d2487e  488d0d3b5c2100          LEA RCX,[0xf3a4c0]
00d24885  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00d2488d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d24891  833d484d570100          CMP dword ptr [0x022995e0],0x0
00d24898  7410                    JZ 0x00d248aa
00d2489a  e821f474ff              CALL 0x00473cc0
00d2489f  498903                  MOV qword ptr [R11],RAX
00d248a2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d248a6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d248aa  48894218                MOV qword ptr [RDX + 0x18],RAX
00d248ae  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d248b6  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d248be  4889d1                  MOV RCX,RDX
00d248c1  bf02000000              MOV EDI,0x2
00d248c6  4889fe                  MOV RSI,RDI
00d248c9  e8d275ffff              CALL 0x00d1bea0
00d248ce  e84d39d3ff              CALL 0x00a58220
00d248d3  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d248db  488d059e122e00          LEA RAX,[0x1005b80]
00d248e2  e899da6eff              CALL 0x00412380
00d248e7  48c7400826000000        MOV qword ptr [RAX + 0x8],0x26
00d248ef  488d155c893f00          LEA RDX,[0x111d252]
00d248f6  488910                  MOV qword ptr [RAX],RDX
00d248f9  833de04c570100          CMP dword ptr [0x022995e0],0x0
00d24900  750a                    JNZ 0x00d2490c
00d24902  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00d2490a  eb10                    JMP 0x00d2491c
00d2490c  e88ff374ff              CALL 0x00473ca0
00d24911  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00d24919  498933                  MOV qword ptr [R11],RSI
00d2491c  48897010                MOV qword ptr [RAX + 0x10],RSI
00d24920  48c784247802000000000000  MOV qword ptr [RSP + 0x278],0x0
00d2492c  488d35ed1bdd00          LEA RSI,[0x1af6520]
00d24933  4889b42428030000        MOV qword ptr [RSP + 0x328],RSI
00d2493b  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d24943  48c7842408020000c1270000  MOV qword ptr [RSP + 0x208],0x27c1
00d2494f  0fb6b42406020000        MOVZX ESI,byte ptr [RSP + 0x206]
00d24957  40f6c601                TEST SIL,0x1
00d2495b  7418                    JZ 0x00d24975
00d2495d  83e6fe                  AND ESI,0xfffffffe
00d24960  4088b42407020000        MOV byte ptr [RSP + 0x207],SIL
00d24968  488b9424a8070000        MOV RDX,qword ptr [RSP + 0x7a8]
00d24970  488b02                  MOV RAX,qword ptr [RDX]
00d24973  ffd0                    CALL RAX
00d24975  488bbc2408020000        MOV RDI,qword ptr [RSP + 0x208]
00d2497d  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00d24985  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00d2498d  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00d24995  4881c4b0070000          ADD RSP,0x7b0
00d2499c  5d                      POP RBP
00d2499d  c3                      RET
00d2499e  488b9424c8070000        MOV RDX,qword ptr [RSP + 0x7c8]
00d249a6  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d249ad  488b8424d0070000        MOV RAX,qword ptr [RSP + 0x7d0]
00d249b5  488d1d27493d00          LEA RBX,[0x10f92e3]
00d249bc  b90b000000              MOV ECX,0xb
00d249c1  488d3d181b1f00          LEA RDI,[0xf164e0]
00d249c8  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d249d0  41ffd0                  CALL R8
00d249d3  488b8424c8070000        MOV RAX,qword ptr [RSP + 0x7c8]
00d249db  488b9c24d0070000        MOV RBX,qword ptr [RSP + 0x7d0]
00d249e3  e8f861ffff              CALL 0x00d1abe0
00d249e8  e833b36eff              CALL 0x0040fd20
00d249ed  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d249f5  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d249fd  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d24a05  31c0                    XOR EAX,EAX
00d24a07  e8f44d73ff              CALL 0x00459800
00d24a0c  e80fb36eff              CALL 0x0040fd20
00d24a11  488d1da85a2100          LEA RBX,[0xf3a4c0]
00d24a18  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00d24a20  4889df                  MOV RDI,RBX
00d24a23  4889c6                  MOV RSI,RAX
00d24a26  488d0533125401          LEA RAX,[0x2265c60]
00d24a2d  e8ae8975ff              CALL 0x0047d3e0
00d24a32  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d24a3a  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00d24a3e  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00d24a46  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d24a4f  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d24a5b  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00d24a63  f6c201                  TEST DL,0x1
00d24a66  7417                    JZ 0x00d24a7f
00d24a68  83e2fe                  AND EDX,0xfffffffe
00d24a6b  88942407020000          MOV byte ptr [RSP + 0x207],DL
00d24a72  488b9424a8070000        MOV RDX,qword ptr [RSP + 0x7a8]
00d24a7a  488b02                  MOV RAX,qword ptr [RDX]
00d24a7d  ffd0                    CALL RAX
00d24a7f  488bbc2408020000        MOV RDI,qword ptr [RSP + 0x208]
00d24a87  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00d24a8f  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00d24a97  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00d24a9f  4881c4b0070000          ADD RSP,0x7b0
00d24aa6  5d                      POP RBP
00d24aa7  c3                      RET
00d24aa8  488b5020                MOV RDX,qword ptr [RAX + 0x20]
00d24aac  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00d24ab4  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d24abd  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d24ac9  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00d24ad1  31db                    XOR EBX,EBX
00d24ad3  31c9                    XOR ECX,ECX
00d24ad5  31ff                    XOR EDI,EDI
00d24ad7  4881c4b0070000          ADD RSP,0x7b0
00d24ade  5d                      POP RBP
00d24adf  90                      NOP
00d24ae0  c3                      RET
00d24b0f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d24b14  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d24b19  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d24b1e  6690                    NOP
00d24b20  e8bbd274ff              CALL 0x00471de0
00d24b25  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d24b2a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d24b2f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d24b34  e9c7f0ffff              JMP 0x00d23c00
