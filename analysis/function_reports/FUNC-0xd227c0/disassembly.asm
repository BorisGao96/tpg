// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelConfig
// function_id: FUNC-0xd227c0
// entry: 0xd227c0  body_end(excl): 0xd23b57
// instructions: 899

00d227c0  4c8da42408f5ffff        LEA R12,[RSP + -0xaf8]
00d227c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d227cc  0f862c130000            JBE 0x00d23afe
00d227d2  55                      PUSH RBP
00d227d3  4889e5                  MOV RBP,RSP
00d227d6  4881ec700b0000          SUB RSP,0xb70
00d227dd  66440fd6bc24680b0000    MOVQ qword ptr [RSP + 0xb68],XMM15
00d227e7  4889b424e00c0000        MOV qword ptr [RSP + 0xce0],RSI
00d227ef  4889bc24d80c0000        MOV qword ptr [RSP + 0xcd8],RDI
00d227f7  48898c24d00c0000        MOV qword ptr [RSP + 0xcd0],RCX
00d227ff  48899c24c80c0000        MOV qword ptr [RSP + 0xcc8],RBX
00d22807  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d2280f  488dbc24800b0000        LEA RDI,[RSP + 0xb80]
00d22817  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d22820  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22825  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2282a  e80e1b75ff              CALL 0x0047433d
00d2282f  488b6d00                MOV RBP,qword ptr [RBP]
00d22833  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d2283c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d22848  488d0591fe3100          LEA RAX,[0x10426e0]
00d2284f  e82cfb6eff              CALL 0x00412380
00d22854  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d2285c  488dbc2428060000        LEA RDI,[RSP + 0x628]
00d22864  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22869  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2286e  e8ca1a75ff              CALL 0x0047433d
00d22873  488b6d00                MOV RBP,qword ptr [RBP]
00d22877  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d2287f  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d22887  e894feffff              CALL 0x00d22720
00d2288c  4885c0                  TEST RAX,RAX
00d2288f  741f                    JZ 0x00d228b0
00d22891  488b5020                MOV RDX,qword ptr [RAX + 0x20]
00d22895  4c8b4028                MOV R8,qword ptr [RAX + 0x28]
00d22899  4c89842470020000        MOV qword ptr [RSP + 0x270],R8
00d228a1  4c8b8c24e00c0000        MOV R9,qword ptr [RSP + 0xce0]
00d228a9  31c0                    XOR EAX,EAX
00d228ab  e95b100000              JMP 0x00d2390b
00d228b0  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d228b8  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d228c0  e81b83ffff              CALL 0x00d1abe0
00d228c5  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00d228cd  48899c2470030000        MOV qword ptr [RSP + 0x370],RBX
00d228d5  488d0544335401          LEA RAX,[0x2265c20]
00d228dc  488d1ddd7b2100          LEA RBX,[0xf3a4c0]
00d228e3  488d8c2468030000        LEA RCX,[RSP + 0x368]
00d228eb  e830a975ff              CALL 0x0047d220
00d228f0  84c9                    TEST CL,CL
00d228f2  7446                    JZ 0x00d2293a
00d228f4  4885c0                  TEST RAX,RAX
00d228f7  7432                    JZ 0x00d2292b
00d228f9  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d22900  7520                    JNZ 0x00d22922
00d22902  488d15b77b2100          LEA RDX,[0xf3a4c0]
00d22909  4839d0                  CMP RAX,RDX
00d2290c  7524                    JNZ 0x00d22932
00d2290e  488b13                  MOV RDX,qword ptr [RBX]
00d22911  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d22915  31c0                    XOR EAX,EAX
00d22917  4889d3                  MOV RBX,RDX
00d2291a  e8a17073ff              CALL 0x004599c0
00d2291f  90                      NOP
00d22920  eb1e                    JMP 0x00d22940
00d22922  488d15977b2100          LEA RDX,[0xf3a4c0]
00d22929  eb07                    JMP 0x00d22932
00d2292b  488d158e7b2100          LEA RDX,[0xf3a4c0]
00d22932  31c9                    XOR ECX,ECX
00d22934  31db                    XOR EBX,EBX
00d22936  31c0                    XOR EAX,EAX
00d22938  eb06                    JMP 0x00d22940
00d2293a  31c0                    XOR EAX,EAX
00d2293c  31c9                    XOR ECX,ECX
00d2293e  31db                    XOR EBX,EBX
00d22940  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d22948  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d22950  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d22958  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d22960  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d22968  e87382ffff              CALL 0x00d1abe0
00d2296d  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d22975  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00d2297d  488d05bc325401          LEA RAX,[0x2265c40]
00d22984  488d1d357b2100          LEA RBX,[0xf3a4c0]
00d2298b  488d8c2458030000        LEA RCX,[RSP + 0x358]
00d22993  e888a875ff              CALL 0x0047d220
00d22998  84c9                    TEST CL,CL
00d2299a  7437                    JZ 0x00d229d3
00d2299c  0f1f4000                NOP dword ptr [RAX]
00d229a0  4885c0                  TEST RAX,RAX
00d229a3  7423                    JZ 0x00d229c8
00d229a5  81781043ddd699          CMP dword ptr [RAX + 0x10],0x99d6dd43
00d229ac  7511                    JNZ 0x00d229bf
00d229ae  488d0d4b7d2100          LEA RCX,[0xf3a700]
00d229b5  4839c8                  CMP RAX,RCX
00d229b8  7515                    JNZ 0x00d229cf
00d229ba  488b03                  MOV RAX,qword ptr [RBX]
00d229bd  eb16                    JMP 0x00d229d5
00d229bf  488d0d3a7d2100          LEA RCX,[0xf3a700]
00d229c6  eb07                    JMP 0x00d229cf
00d229c8  488d0d317d2100          LEA RCX,[0xf3a700]
00d229cf  31c0                    XOR EAX,EAX
00d229d1  eb02                    JMP 0x00d229d5
00d229d3  31c0                    XOR EAX,EAX
00d229d5  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d229dd  488dbc2468090000        LEA RDI,[RSP + 0x968]
00d229e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d229ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00d229ef  e8041975ff              CALL 0x004742f8
00d229f4  488b6d00                MOV RBP,qword ptr [RBP]
00d229f8  e86347ffff              CALL 0x00d17160
00d229fd  488dbc2468090000        LEA RDI,[RSP + 0x968]
00d22a05  4889e6                  MOV RSI,RSP
00d22a08  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22a0d  488d6c24f0              LEA RBP,[RSP + -0x10]
00d22a12  e8691b75ff              CALL 0x00474580
00d22a17  488b6d00                MOV RBP,qword ptr [RBP]
00d22a1b  488dbc2468070000        LEA RDI,[RSP + 0x768]
00d22a23  488db42468090000        LEA RSI,[RSP + 0x968]
00d22a2b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22a30  488d6c24f0              LEA RBP,[RSP + -0x10]
00d22a35  e8461b75ff              CALL 0x00474580
00d22a3a  488b6d00                MOV RBP,qword ptr [RBP]
00d22a3e  6690                    NOP
00d22a40  4885c0                  TEST RAX,RAX
00d22a43  7407                    JZ 0x00d22a4c
00d22a45  be0a000000              MOV ESI,0xa
00d22a4a  eb32                    JMP 0x00d22a7e
00d22a4c  488b9c2460080000        MOV RBX,qword ptr [RSP + 0x860]
00d22a54  488d05e5992600          LEA RAX,[0xf8c440]
00d22a5b  488d0dd1ff3e00          LEA RCX,[0x1112a33]
00d22a62  bf1f000000              MOV EDI,0x1f
00d22a67  e814506fff              CALL 0x00417a80
00d22a6c  488b10                  MOV RDX,qword ptr [RAX]
00d22a6f  0fb6f3                  MOVZX ESI,BL
00d22a72  4885f6                  TEST RSI,RSI
00d22a75  be0a000000              MOV ESI,0xa
00d22a7a  480f45f2                CMOVNZ RSI,RDX
00d22a7e  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00d22a86  e875587bff              CALL 0x004d8300
00d22a8b  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00d22a93  48899c2498030000        MOV qword ptr [RSP + 0x398],RBX
00d22a9b  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00d22aa3  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00d22aab  90                      NOP
00d22aac  480fbae03f              BT RAX,0x3f
00d22ab1  7317                    JNC 0x00d22aca
00d22ab3  48d1e0                  SHL RAX,0x1
00d22ab6  48c1e81f                SHR RAX,0x1f
00d22aba  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d22ac4  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d22ac8  eb0a                    JMP 0x00d22ad4
00d22aca  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d22ad4  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00d22adc  4c29c3                  SUB RBX,R8
00d22adf  49b800096e88f1ffffff    MOV R8,-0xe7791f700
00d22ae9  4e8d0c03                LEA R9,[RBX + R8*0x1]
00d22aed  4c8b942430020000        MOV R10,qword ptr [RSP + 0x230]
00d22af5  4d39ca                  CMP R10,R9
00d22af8  7c24                    JL 0x00d22b1e
00d22afa  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00d22b02  4d85c9                  TEST R9,R9
00d22b05  7417                    JZ 0x00d22b1e
00d22b07  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d22b0f  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d22b17  31d2                    XOR EDX,EDX
00d22b19  e904070000              JMP 0x00d23222
00d22b1e  6690                    NOP
00d22b20  e87bbaffff              CALL 0x00d1e5a0
00d22b25  4889d9                  MOV RCX,RBX
00d22b28  488d3d28bd3e00          LEA RDI,[0x110e857]
00d22b2f  be1c000000              MOV ESI,0x1c
00d22b34  4889c3                  MOV RBX,RAX
00d22b37  31c0                    XOR EAX,EAX
00d22b39  e8426973ff              CALL 0x00459480
00d22b3e  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d22b46  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00d22b4e  488d05d3bc3d00          LEA RAX,[0x10fe828]
00d22b55  bb10000000              MOV EBX,0x10
00d22b5a  e8c1b1ffff              CALL 0x00d1dd20
00d22b5f  488d1d5a625701          LEA RBX,[0x2298dc0]
00d22b66  4889c1                  MOV RCX,RAX
00d22b69  488d0540dcdd00          LEA RAX,[0x1b007b0]
00d22b70  e8ebbe81ff              CALL 0x0053ea60
00d22b75  48898c24680b0000        MOV qword ptr [RSP + 0xb68],RCX
00d22b7d  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d22b85  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00d22b8d  488bbc2450020000        MOV RDI,qword ptr [RSP + 0x250]
00d22b95  488d35c8673c00          LEA RSI,[0x10e9364]
00d22b9c  41b803000000            MOV R8D,0x3
00d22ba2  e89956feff              CALL 0x00d08240
00d22ba7  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00d22baf  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d22bb3  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d22bb7  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00d22bbf  90                      NOP
00d22bc0  90                      NOP
00d22bc1  bb0c000000              MOV EBX,0xc
00d22bc6  488d05d06f3d00          LEA RAX,[0x10f9b9d]
00d22bcd  e82ee7a1ff              CALL 0x00741300
00d22bd2  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d22bda  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d22be2  488d0517ac2200          LEA RAX,[0xf4d800]
00d22be9  e892f76eff              CALL 0x00412380
00d22bee  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d22bf6  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d22bfe  488d0d83b53d00          LEA RCX,[0x10fe188]
00d22c05  488908                  MOV qword ptr [RAX],RCX
00d22c08  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00d22c10  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d22c18  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00d22c20  488d05395d3100          LEA RAX,[0x1038960]
00d22c27  e834526fff              CALL 0x00417e60
00d22c2c  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d22c34  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d22c3c  833d9d69570100          CMP dword ptr [0x022995e0],0x0
00d22c43  750a                    JNZ 0x00d22c4f
00d22c45  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d22c4d  eb17                    JMP 0x00d22c66
00d22c4f  e86c1075ff              CALL 0x00473cc0
00d22c54  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d22c5c  49890b                  MOV qword ptr [R11],RCX
00d22c5f  488b10                  MOV RDX,qword ptr [RAX]
00d22c62  49895308                MOV qword ptr [R11 + 0x8],RDX
00d22c66  488908                  MOV qword ptr [RAX],RCX
00d22c69  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d22c71  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d22c79  e8627fffff              CALL 0x00d1abe0
00d22c7e  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d22c86  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d22c8e  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00d22c96  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d22c9a  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d22c9e  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d22ca6  90                      NOP
00d22ca7  488d055b913d00          LEA RAX,[0x10fbe09]
00d22cae  bb0e000000              MOV EBX,0xe
00d22cb3  e848e6a1ff              CALL 0x00741300
00d22cb8  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d22cc0  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d22cc8  488d0531ab2200          LEA RAX,[0xf4d800]
00d22ccf  e8acf66eff              CALL 0x00412380
00d22cd4  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d22cdc  48894808                MOV qword ptr [RAX + 0x8],RCX
00d22ce0  833df968570100          CMP dword ptr [0x022995e0],0x0
00d22ce7  750a                    JNZ 0x00d22cf3
00d22ce9  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d22cf1  eb10                    JMP 0x00d22d03
00d22cf3  e8a80f75ff              CALL 0x00473ca0
00d22cf8  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d22d00  498913                  MOV qword ptr [R11],RDX
00d22d03  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00d22d0b  488910                  MOV qword ptr [RAX],RDX
00d22d0e  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d22d16  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d22d1e  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00d22d26  488d05335c3100          LEA RAX,[0x1038960]
00d22d2d  e82e516fff              CALL 0x00417e60
00d22d32  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d22d3a  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d22d42  833d9768570100          CMP dword ptr [0x022995e0],0x0
00d22d49  750a                    JNZ 0x00d22d55
00d22d4b  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d22d53  eb17                    JMP 0x00d22d6c
00d22d55  e8660f75ff              CALL 0x00473cc0
00d22d5a  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d22d62  49890b                  MOV qword ptr [R11],RCX
00d22d65  488b10                  MOV RDX,qword ptr [RAX]
00d22d68  49895308                MOV qword ptr [R11 + 0x8],RDX
00d22d6c  488908                  MOV qword ptr [RAX],RCX
00d22d6f  90                      NOP
00d22d70  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00d22d78  48c7417801000000        MOV qword ptr [RCX + 0x78],0x1
00d22d80  488b1549f95101          MOV RDX,qword ptr [0x022426d0]
00d22d87  488b1d4af95101          MOV RBX,qword ptr [0x022426d8]
00d22d8e  48895158                MOV qword ptr [RCX + 0x58],RDX
00d22d92  833d4768570100          CMP dword ptr [0x022995e0],0x0
00d22d99  7415                    JZ 0x00d22db0
00d22d9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d22da0  e81b0f75ff              CALL 0x00473cc0
00d22da5  49891b                  MOV qword ptr [R11],RBX
00d22da8  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00d22dac  49895308                MOV qword ptr [R11 + 0x8],RDX
00d22db0  48895960                MOV qword ptr [RCX + 0x60],RBX
00d22db4  48c784241803000000000000  MOV qword ptr [RSP + 0x318],0x0
00d22dc0  488d0519722b00          LEA RAX,[0xfd9fe0]
00d22dc7  e8b4f56eff              CALL 0x00412380
00d22dcc  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d22dd4  488d0de5290000          LEA RCX,[0xd257c0]
00d22ddb  488908                  MOV qword ptr [RAX],RCX
00d22dde  488d051b032d00          LEA RAX,[0xff3100]
00d22de5  e896f56eff              CALL 0x00412380
00d22dea  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00d22df2  48894808                MOV qword ptr [RAX + 0x8],RCX
00d22df6  833de367570100          CMP dword ptr [0x022995e0],0x0
00d22dfd  750a                    JNZ 0x00d22e09
00d22dff  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d22e07  eb10                    JMP 0x00d22e19
00d22e09  e8920e75ff              CALL 0x00473ca0
00d22e0e  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d22e16  498913                  MOV qword ptr [R11],RDX
00d22e19  488910                  MOV qword ptr [RAX],RDX
00d22e1c  48c7401810000000        MOV qword ptr [RAX + 0x18],0x10
00d22e24  488d15fdb93d00          LEA RDX,[0x10fe828]
00d22e2b  48895010                MOV qword ptr [RAX + 0x10],RDX
00d22e2f  833daa67570100          CMP dword ptr [0x022995e0],0x0
00d22e36  750a                    JNZ 0x00d22e42
00d22e38  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d22e40  eb18                    JMP 0x00d22e5a
00d22e42  e8790e75ff              CALL 0x00473cc0
00d22e47  498903                  MOV qword ptr [R11],RAX
00d22e4a  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d22e52  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d22e56  4d894308                MOV qword ptr [R11 + 0x8],R8
00d22e5a  48894208                MOV qword ptr [RDX + 0x8],RAX
00d22e5e  4889942418030000        MOV qword ptr [RSP + 0x318],RDX
00d22e66  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00d22e6e  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d22e75  4c8d4301                LEA R8,[RBX + 0x1]
00d22e79  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d22e80  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d22e87  4c39c1                  CMP RCX,R8
00d22e8a  7327                    JNC 0x00d22eb3
00d22e8c  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d22e94  4c89c3                  MOV RBX,R8
00d22e97  bf01000000              MOV EDI,0x1
00d22e9c  488d357d192600          LEA RSI,[0xf84820]
00d22ea3  e8382873ff              CALL 0x004556e0
00d22ea8  4989d8                  MOV R8,RBX
00d22eab  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d22eb3  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d22ebb  4c89842468020000        MOV qword ptr [RSP + 0x268],R8
00d22ec3  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d22ecb  4889da                  MOV RDX,RBX
00d22ece  4829cb                  SUB RBX,RCX
00d22ed1  4929d0                  SUB R8,RDX
00d22ed4  48c1e203                SHL RDX,0x3
00d22ed8  48c1fb3f                SAR RBX,0x3f
00d22edc  4821da                  AND RDX,RBX
00d22edf  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d22ee3  488dbc2418030000        LEA RDI,[RSP + 0x318]
00d22eeb  be01000000              MOV ESI,0x1
00d22ef0  488d0529192600          LEA RAX,[0xf84820]
00d22ef7  4c89c1                  MOV RCX,R8
00d22efa  e8615d6fff              CALL 0x00418c60
00d22eff  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d22f07  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00d22f0f  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d22f16  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d22f1e  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d22f25  833db466570100          CMP dword ptr [0x022995e0],0x0
00d22f2c  750a                    JNZ 0x00d22f38
00d22f2e  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d22f36  eb1b                    JMP 0x00d22f53
00d22f38  e8830d75ff              CALL 0x00473cc0
00d22f3d  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d22f45  49890b                  MOV qword ptr [R11],RCX
00d22f48  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d22f4f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d22f53  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d22f5a  e80176feff              CALL 0x00d0a560
00d22f5f  90                      NOP
00d22f60  4885ff                  TEST RDI,RDI
00d22f63  0f84b2010000            JZ 0x00d2311b
00d22f69  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00d22f71  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d22f79  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d22f81  4889b42498020000        MOV qword ptr [RSP + 0x298],RSI
00d22f89  4889bc2440020000        MOV qword ptr [RSP + 0x240],RDI
00d22f91  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d22f95  4889f0                  MOV RAX,RSI
00d22f98  ffd1                    CALL RCX
00d22f9a  488d0de7ae3d00          LEA RCX,[0x10fde88]
00d22fa1  bf10000000              MOV EDI,0x10
00d22fa6  e855227fff              CALL 0x00515200
00d22fab  4885c0                  TEST RAX,RAX
00d22fae  0f8db4000000            JGE 0x00d23068
00d22fb4  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d22fbc  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d22fc0  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00d22fc8  ffd1                    CALL RCX
00d22fca  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00d22fd2  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d22fda  488d053f932200          LEA RAX,[0xf4c320]
00d22fe1  e89af36eff              CALL 0x00412380
00d22fe6  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d22fee  488d0dcb742100          LEA RCX,[0xf3a4c0]
00d22ff5  488908                  MOV qword ptr [RAX],RCX
00d22ff8  488d154112dd00          LEA RDX,[0x1af4240]
00d22fff  48895008                MOV qword ptr [RAX + 0x8],RDX
00d23003  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d2300b  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00d23013  e808cd6eff              CALL 0x0040fd20
00d23018  488d0da1742100          LEA RCX,[0xf3a4c0]
00d2301f  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00d23027  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2302b  833dae65570100          CMP dword ptr [0x022995e0],0x0
00d23032  7410                    JZ 0x00d23044
00d23034  e8870c75ff              CALL 0x00473cc0
00d23039  498903                  MOV qword ptr [R11],RAX
00d2303c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d23040  4d894308                MOV qword ptr [R11 + 0x8],R8
00d23044  48894218                MOV qword ptr [RDX + 0x18],RAX
00d23048  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d23050  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d23058  4889d1                  MOV RCX,RDX
00d2305b  bf02000000              MOV EDI,0x2
00d23060  4889fe                  MOV RSI,RDI
00d23063  e8388effff              CALL 0x00d1bea0
00d23068  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d23070  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d23078  e8637bffff              CALL 0x00d1abe0
00d2307d  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d23085  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d2308d  488d058c2b5401          LEA RAX,[0x2265c20]
00d23094  488d1d25742100          LEA RBX,[0xf3a4c0]
00d2309b  488d8c2448030000        LEA RCX,[RSP + 0x348]
00d230a3  e878a175ff              CALL 0x0047d220
00d230a8  84c9                    TEST CL,CL
00d230aa  7457                    JZ 0x00d23103
00d230ac  4885c0                  TEST RAX,RAX
00d230af  7431                    JZ 0x00d230e2
00d230b1  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d230b8  751f                    JNZ 0x00d230d9
00d230ba  488d15ff732100          LEA RDX,[0xf3a4c0]
00d230c1  4839d0                  CMP RAX,RDX
00d230c4  7523                    JNZ 0x00d230e9
00d230c6  488b13                  MOV RDX,qword ptr [RBX]
00d230c9  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d230cd  31c0                    XOR EAX,EAX
00d230cf  4889d3                  MOV RBX,RDX
00d230d2  e8e96873ff              CALL 0x004599c0
00d230d7  eb42                    JMP 0x00d2311b
00d230d9  488d15e0732100          LEA RDX,[0xf3a4c0]
00d230e0  eb07                    JMP 0x00d230e9
00d230e2  488d15d7732100          LEA RDX,[0xf3a4c0]
00d230e9  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d230f1  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d230f9  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d23101  eb18                    JMP 0x00d2311b
00d23103  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d2310b  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d23113  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d2311b  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d23123  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d2312b  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d23133  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d2313b  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d23143  e8987affff              CALL 0x00d1abe0
00d23148  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d23150  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d23158  e8a3517bff              CALL 0x004d8300
00d2315d  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d23165  48899c2480030000        MOV qword ptr [RSP + 0x380],RBX
00d2316d  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00d23175  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00d2317d  90                      NOP
00d2317e  480fbae13f              BT RCX,0x3f
00d23183  7315                    JNC 0x00d2319a
00d23185  48d1e1                  SHL RCX,0x1
00d23188  48c1e91f                SHR RCX,0x1f
00d2318c  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d23196  488d1c11                LEA RBX,[RCX + RDX*0x1]
00d2319a  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d231a2  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00d231aa  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d231b2  e869cb6eff              CALL 0x0040fd20
00d231b7  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d231bf  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00d231c9  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d231d1  4801d1                  ADD RCX,RDX
00d231d4  4889c8                  MOV RAX,RCX
00d231d7  e8c4ca6eff              CALL 0x0040fca0
00d231dc  488d1ddd722100          LEA RBX,[0xf3a4c0]
00d231e3  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00d231eb  488d3d0e752100          LEA RDI,[0xf3a700]
00d231f2  4889c6                  MOV RSI,RAX
00d231f5  488d05442a5401          LEA RAX,[0x2265c40]
00d231fc  0f1f4000                NOP dword ptr [RAX]
00d23200  e8dba175ff              CALL 0x0047d3e0
00d23205  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d2320d  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00d23215  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d2321d  ba01000000              MOV EDX,0x1
00d23222  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d2322a  4c898c2480020000        MOV qword ptr [RSP + 0x280],R9
00d23232  88942406020000          MOV byte ptr [RSP + 0x206],DL
00d23239  4889c3                  MOV RBX,RAX
00d2323c  488d3d5d321f00          LEA RDI,[0xf164a0]
00d23243  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d2324b  4c89c8                  MOV RAX,R9
00d2324e  e8ad817fff              CALL 0x0051b400
00d23253  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d2325b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d23260  4885c0                  TEST RAX,RAX
00d23263  7513                    JNZ 0x00d23278
00d23265  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d2326d  48837e2800              CMP qword ptr [RSI + 0x28],0x0
00d23272  0f8587010000            JNZ 0x00d233ff
00d23278  488d05a1902200          LEA RAX,[0xf4c320]
00d2327f  90                      NOP
00d23280  e8fbf06eff              CALL 0x00412380
00d23285  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00d2328d  488d0d2c722100          LEA RCX,[0xf3a4c0]
00d23294  488908                  MOV qword ptr [RAX],RCX
00d23297  488d15b20fdd00          LEA RDX,[0x1af4250]
00d2329e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d232a2  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00d232aa  31c0                    XOR EAX,EAX
00d232ac  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d232b4  e8476573ff              CALL 0x00459800
00d232b9  e862ca6eff              CALL 0x0040fd20
00d232be  488d0dfb712100          LEA RCX,[0xf3a4c0]
00d232c5  488b9424c8020000        MOV RDX,qword ptr [RSP + 0x2c8]
00d232cd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d232d1  833d0863570100          CMP dword ptr [0x022995e0],0x0
00d232d8  7410                    JZ 0x00d232ea
00d232da  e8e10975ff              CALL 0x00473cc0
00d232df  498903                  MOV qword ptr [R11],RAX
00d232e2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d232e6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d232ea  48894218                MOV qword ptr [RDX + 0x18],RAX
00d232ee  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d232f6  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d232fe  4889d1                  MOV RCX,RDX
00d23301  bf02000000              MOV EDI,0x2
00d23306  4889fe                  MOV RSI,RDI
00d23309  e8928bffff              CALL 0x00d1bea0
00d2330e  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d23316  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d2331e  6690                    NOP
00d23320  e8bb78ffff              CALL 0x00d1abe0
00d23325  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d2332d  48899c2440030000        MOV qword ptr [RSP + 0x340],RBX
00d23335  488d05e4285401          LEA RAX,[0x2265c20]
00d2333c  488d1d7d712100          LEA RBX,[0xf3a4c0]
00d23343  488d8c2438030000        LEA RCX,[RSP + 0x338]
00d2334b  e8d09e75ff              CALL 0x0047d220
00d23350  84c9                    TEST CL,CL
00d23352  0f848d000000            JZ 0x00d233e5
00d23358  4885c0                  TEST RAX,RAX
00d2335b  7467                    JZ 0x00d233c4
00d2335d  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d23364  7555                    JNZ 0x00d233bb
00d23366  488d1553712100          LEA RDX,[0xf3a4c0]
00d2336d  4839d0                  CMP RAX,RDX
00d23370  7559                    JNZ 0x00d233cb
00d23372  488b13                  MOV RDX,qword ptr [RBX]
00d23375  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d23379  31c0                    XOR EAX,EAX
00d2337b  4889d3                  MOV RBX,RDX
00d2337e  6690                    NOP
00d23380  e83b6673ff              CALL 0x004599c0
00d23385  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d2338d  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d23395  488d3d04311f00          LEA RDI,[0xf164a0]
00d2339c  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d233a4  e857807fff              CALL 0x0051b400
00d233a9  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d233b1  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d233b9  eb54                    JMP 0x00d2340f
00d233bb  488d15fe702100          LEA RDX,[0xf3a4c0]
00d233c2  eb07                    JMP 0x00d233cb
00d233c4  488d15f5702100          LEA RDX,[0xf3a4c0]
00d233cb  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d233d3  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d233db  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d233e3  eb2a                    JMP 0x00d2340f
00d233e5  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d233ed  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d233f5  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d233fd  eb10                    JMP 0x00d2340f
00d233ff  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d23407  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d2340f  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00d23417  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00d2341f  90                      NOP
00d23420  4885c0                  TEST RAX,RAX
00d23423  0f85bc000000            JNZ 0x00d234e5
00d23429  488b9424c80c0000        MOV RDX,qword ptr [RSP + 0xcc8]
00d23431  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d23438  488b8424d00c0000        MOV RAX,qword ptr [RSP + 0xcd0]
00d23440  488d1dfa6e3d00          LEA RBX,[0x10fa341]
00d23447  b90c000000              MOV ECX,0xc
00d2344c  488d3d4d301f00          LEA RDI,[0xf164a0]
00d23453  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00d2345b  41ffd0                  CALL R8
00d2345e  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d23466  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d2346e  e86d77ffff              CALL 0x00d1abe0
00d23473  e8a8c86eff              CALL 0x0040fd20
00d23478  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d23480  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00d23488  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d23490  31c0                    XOR EAX,EAX
00d23492  e8696373ff              CALL 0x00459800
00d23497  e884c86eff              CALL 0x0040fd20
00d2349c  488d1d1d702100          LEA RBX,[0xf3a4c0]
00d234a3  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00d234ab  4889df                  MOV RDI,RBX
00d234ae  4889c6                  MOV RSI,RAX
00d234b1  488d0568275401          LEA RAX,[0x2265c20]
00d234b8  e8239f75ff              CALL 0x0047d3e0
00d234bd  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d234c5  4c8b4220                MOV R8,qword ptr [RDX + 0x20]
00d234c9  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00d234cd  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00d234d5  4c8b8c24e00c0000        MOV R9,qword ptr [RSP + 0xce0]
00d234dd  31c0                    XOR EAX,EAX
00d234df  90                      NOP
00d234e0  e986010000              JMP 0x00d2366b
00d234e5  488d05348e2200          LEA RAX,[0xf4c320]
00d234ec  e88fee6eff              CALL 0x00412380
00d234f1  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00d234f9  488d0dc06f2100          LEA RCX,[0xf3a4c0]
00d23500  488908                  MOV qword ptr [RAX],RCX
00d23503  488d15560ddd00          LEA RDX,[0x1af4260]
00d2350a  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2350e  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00d23516  31c0                    XOR EAX,EAX
00d23518  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d23520  e8db6273ff              CALL 0x00459800
00d23525  e8f6c76eff              CALL 0x0040fd20
00d2352a  488d0d8f6f2100          LEA RCX,[0xf3a4c0]
00d23531  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00d23539  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2353d  833d9c60570100          CMP dword ptr [0x022995e0],0x0
00d23544  7410                    JZ 0x00d23556
00d23546  e8750775ff              CALL 0x00473cc0
00d2354b  498903                  MOV qword ptr [R11],RAX
00d2354e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d23552  4d894308                MOV qword ptr [R11 + 0x8],R8
00d23556  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2355a  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d23562  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d2356a  4889d1                  MOV RCX,RDX
00d2356d  bf02000000              MOV EDI,0x2
00d23572  4889fe                  MOV RSI,RDI
00d23575  e82689ffff              CALL 0x00d1bea0
00d2357a  e8a14cd3ff              CALL 0x00a58220
00d2357f  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d23587  488d05f2252e00          LEA RAX,[0x1005b80]
00d2358e  e8eded6eff              CALL 0x00412380
00d23593  48c7400827000000        MOV qword ptr [RAX + 0x8],0x27
00d2359b  488d15c6b33f00          LEA RDX,[0x111e968]
00d235a2  488910                  MOV qword ptr [RAX],RDX
00d235a5  833d3460570100          CMP dword ptr [0x022995e0],0x0
00d235ac  750a                    JNZ 0x00d235b8
00d235ae  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00d235b6  eb10                    JMP 0x00d235c8
00d235b8  e8e30675ff              CALL 0x00473ca0
00d235bd  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00d235c5  4d8903                  MOV qword ptr [R11],R8
00d235c8  4c894010                MOV qword ptr [RAX + 0x10],R8
00d235cc  488dbc24800b0000        LEA RDI,[RSP + 0xb80]
00d235d4  488db42428060000        LEA RSI,[RSP + 0x628]
00d235dc  0f1f4000                NOP dword ptr [RAX]
00d235e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d235e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d235ea  e8391075ff              CALL 0x00474628
00d235ef  488b6d00                MOV RBP,qword ptr [RBP]
00d235f3  4c8d05262fdd00          LEA R8,[0x1af6520]
00d235fa  4c89842428030000        MOV qword ptr [RSP + 0x328],R8
00d23602  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d2360a  48c7842408020000c0270000  MOV qword ptr [RSP + 0x208],0x27c0
00d23616  440fb6842406020000      MOVZX R8D,byte ptr [RSP + 0x206]
00d2361f  90                      NOP
00d23620  41f6c001                TEST R8B,0x1
00d23624  7419                    JZ 0x00d2363f
00d23626  4183e0fe                AND R8D,0xfffffffe
00d2362a  4488842407020000        MOV byte ptr [RSP + 0x207],R8B
00d23632  488b9424680b0000        MOV RDX,qword ptr [RSP + 0xb68]
00d2363a  488b02                  MOV RAX,qword ptr [RDX]
00d2363d  ffd0                    CALL RAX
00d2363f  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d23647  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d2364f  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d23657  4881c4700b0000          ADD RSP,0xb70
00d2365e  5d                      POP RBP
00d2365f  90                      NOP
00d23660  c3                      RET
00d23661  4981c040010000          ADD R8,0x140
00d23668  48ffc0                  INC RAX
00d2366b  4839d0                  CMP RAX,RDX
00d2366e  0f8d00010000            JGE 0x00d23774
00d23674  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00d2367c  4c89c6                  MOV RSI,R8
00d2367f  90                      NOP
00d23680  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23685  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2368a  e8990f75ff              CALL 0x00474628
00d2368f  488b6d00                MOV RBP,qword ptr [RBP]
00d23693  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d2369b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d236a0  4939c9                  CMP R9,RCX
00d236a3  75bc                    JNZ 0x00d23661
00d236a5  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00d236ad  4c898424d0020000        MOV qword ptr [RSP + 0x2d0],R8
00d236b5  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00d236bd  488b9c24d80c0000        MOV RBX,qword ptr [RSP + 0xcd8]
00d236c5  e8b6406eff              CALL 0x00407780
00d236ca  84c0                    TEST AL,AL
00d236cc  7525                    JNZ 0x00d236f3
00d236ce  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00d236d6  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d236de  4c8b8424d0020000        MOV R8,qword ptr [RSP + 0x2d0]
00d236e6  4c8b8c24e00c0000        MOV R9,qword ptr [RSP + 0xce0]
00d236ee  e96effffff              JMP 0x00d23661
00d236f3  488dbc24800b0000        LEA RDI,[RSP + 0xb80]
00d236fb  488db424a8030000        LEA RSI,[RSP + 0x3a8]
00d23703  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23708  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2370d  e8160f75ff              CALL 0x00474628
00d23712  488b6d00                MOV RBP,qword ptr [RBP]
00d23716  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d2371f  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d2372b  440fb6842406020000      MOVZX R8D,byte ptr [RSP + 0x206]
00d23734  41f6c001                TEST R8B,0x1
00d23738  7419                    JZ 0x00d23753
00d2373a  4183e0fe                AND R8D,0xfffffffe
00d2373e  4488842407020000        MOV byte ptr [RSP + 0x207],R8B
00d23746  488b9424680b0000        MOV RDX,qword ptr [RSP + 0xb68]
00d2374e  488b02                  MOV RAX,qword ptr [RDX]
00d23751  ffd0                    CALL RAX
00d23753  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d2375b  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d23763  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d2376b  4881c4700b0000          ADD RSP,0xb70
00d23772  5d                      POP RBP
00d23773  c3                      RET
00d23774  488d05a58b2200          LEA RAX,[0xf4c320]
00d2377b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d23780  e8fbeb6eff              CALL 0x00412380
00d23785  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d2378d  488d0d2c6d2100          LEA RCX,[0xf3a4c0]
00d23794  488908                  MOV qword ptr [RAX],RCX
00d23797  488d15d20add00          LEA RDX,[0x1af4270]
00d2379e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d237a2  488b9c24e00c0000        MOV RBX,qword ptr [RSP + 0xce0]
00d237aa  488b8424d80c0000        MOV RAX,qword ptr [RSP + 0xcd8]
00d237b2  e869c56eff              CALL 0x0040fd20
00d237b7  488d0d026d2100          LEA RCX,[0xf3a4c0]
00d237be  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00d237c6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d237ca  833d0f5e570100          CMP dword ptr [0x022995e0],0x0
00d237d1  7410                    JZ 0x00d237e3
00d237d3  e8e80475ff              CALL 0x00473cc0
00d237d8  498903                  MOV qword ptr [R11],RAX
00d237db  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d237df  4d894308                MOV qword ptr [R11 + 0x8],R8
00d237e3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d237e7  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d237ef  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d237f7  4889d1                  MOV RCX,RDX
00d237fa  bf02000000              MOV EDI,0x2
00d237ff  4889fe                  MOV RSI,RDI
00d23802  e89986ffff              CALL 0x00d1bea0
00d23807  e8144ad3ff              CALL 0x00a58220
00d2380c  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d23814  488d0565232e00          LEA RAX,[0x1005b80]
00d2381b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d23820  e85beb6eff              CALL 0x00412380
00d23825  48c7400825000000        MOV qword ptr [RAX + 0x8],0x25
00d2382d  488d158b813f00          LEA RDX,[0x111b9bf]
00d23834  488910                  MOV qword ptr [RAX],RDX
00d23837  833da25d570100          CMP dword ptr [0x022995e0],0x0
00d2383e  6690                    NOP
00d23840  750a                    JNZ 0x00d2384c
00d23842  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00d2384a  eb10                    JMP 0x00d2385c
00d2384c  e84f0475ff              CALL 0x00473ca0
00d23851  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00d23859  4d8903                  MOV qword ptr [R11],R8
00d2385c  4c894010                MOV qword ptr [RAX + 0x10],R8
00d23860  488dbc24800b0000        LEA RDI,[RSP + 0xb80]
00d23868  488db42428060000        LEA RSI,[RSP + 0x628]
00d23870  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d23879  0f1f8000000000          NOP dword ptr [RAX]
00d23880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23885  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2388a  e8990d75ff              CALL 0x00474628
00d2388f  488b6d00                MOV RBP,qword ptr [RBP]
00d23893  4c8d05862cdd00          LEA R8,[0x1af6520]
00d2389a  4c89842428030000        MOV qword ptr [RSP + 0x328],R8
00d238a2  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d238aa  48c7842408020000c0270000  MOV qword ptr [RSP + 0x208],0x27c0
00d238b6  440fb6842406020000      MOVZX R8D,byte ptr [RSP + 0x206]
00d238bf  90                      NOP
00d238c0  41f6c001                TEST R8B,0x1
00d238c4  7419                    JZ 0x00d238df
00d238c6  4183e0fe                AND R8D,0xfffffffe
00d238ca  4488842407020000        MOV byte ptr [RSP + 0x207],R8B
00d238d2  488b9424680b0000        MOV RDX,qword ptr [RSP + 0xb68]
00d238da  488b02                  MOV RAX,qword ptr [RDX]
00d238dd  ffd0                    CALL RAX
00d238df  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d238e7  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d238ef  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d238f7  4881c4700b0000          ADD RSP,0xb70
00d238fe  5d                      POP RBP
00d238ff  90                      NOP
00d23900  c3                      RET
00d23901  4881c240010000          ADD RDX,0x140
00d23908  48ffc0                  INC RAX
00d2390b  4c39c0                  CMP RAX,R8
00d2390e  0f8dc6000000            JGE 0x00d239da
00d23914  488dbc24e8040000        LEA RDI,[RSP + 0x4e8]
00d2391c  4889d6                  MOV RSI,RDX
00d2391f  90                      NOP
00d23920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23925  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2392a  e8f90c75ff              CALL 0x00474628
00d2392f  488b6d00                MOV RBP,qword ptr [RBP]
00d23933  488b8c24f0040000        MOV RCX,qword ptr [RSP + 0x4f0]
00d2393b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d23940  4939c9                  CMP R9,RCX
00d23943  75bc                    JNZ 0x00d23901
00d23945  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00d2394d  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00d23955  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00d2395d  488b9c24d80c0000        MOV RBX,qword ptr [RSP + 0xcd8]
00d23965  e8163e6eff              CALL 0x00407780
00d2396a  84c0                    TEST AL,AL
00d2396c  7525                    JNZ 0x00d23993
00d2396e  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00d23976  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d2397e  4c8b842470020000        MOV R8,qword ptr [RSP + 0x270]
00d23986  4c8b8c24e00c0000        MOV R9,qword ptr [RSP + 0xce0]
00d2398e  e96effffff              JMP 0x00d23901
00d23993  488dbc24800b0000        LEA RDI,[RSP + 0xb80]
00d2399b  488db424e8040000        LEA RSI,[RSP + 0x4e8]
00d239a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d239a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d239ad  e8760c75ff              CALL 0x00474628
00d239b2  488b6d00                MOV RBP,qword ptr [RBP]
00d239b6  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d239bf  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d239cb  31c0                    XOR EAX,EAX
00d239cd  31db                    XOR EBX,EBX
00d239cf  31c9                    XOR ECX,ECX
00d239d1  4881c4700b0000          ADD RSP,0xb70
00d239d8  5d                      POP RBP
00d239d9  c3                      RET
00d239da  488d055f8e2200          LEA RAX,[0xf4c840]
00d239e1  e89ae96eff              CALL 0x00412380
00d239e6  488d0dd36a2100          LEA RCX,[0xf3a4c0]
00d239ed  488908                  MOV qword ptr [RAX],RCX
00d239f0  488d0d3908dd00          LEA RCX,[0x1af4230]
00d239f7  48894808                MOV qword ptr [RAX + 0x8],RCX
00d239fb  488b9c24d00c0000        MOV RBX,qword ptr [RSP + 0xcd0]
00d23a03  4889c1                  MOV RCX,RAX
00d23a06  bf01000000              MOV EDI,0x1
00d23a0b  4889fe                  MOV RSI,RDI
00d23a0e  488b8424c80c0000        MOV RAX,qword ptr [RSP + 0xcc8]
00d23a16  e88584ffff              CALL 0x00d1bea0
00d23a1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d23a20  e8fb47d3ff              CALL 0x00a58220
00d23a25  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d23a2d  488d054c212e00          LEA RAX,[0x1005b80]
00d23a34  e847e96eff              CALL 0x00412380
00d23a39  48c7400825000000        MOV qword ptr [RAX + 0x8],0x25
00d23a41  488d0d777f3f00          LEA RCX,[0x111b9bf]
00d23a48  488908                  MOV qword ptr [RAX],RCX
00d23a4b  833d8e5b570100          CMP dword ptr [0x022995e0],0x0
00d23a52  750c                    JNZ 0x00d23a60
00d23a54  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00d23a5c  eb12                    JMP 0x00d23a70
00d23a60  e83b0275ff              CALL 0x00473ca0
00d23a65  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00d23a6d  498913                  MOV qword ptr [R11],RDX
00d23a70  48895010                MOV qword ptr [RAX + 0x10],RDX
00d23a74  488dbc24800b0000        LEA RDI,[RSP + 0xb80]
00d23a7c  488db42428060000        LEA RSI,[RSP + 0x628]
00d23a84  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d23a89  488d6c24f0              LEA RBP,[RSP + -0x10]
00d23a8e  e8950b75ff              CALL 0x00474628
00d23a93  488b6d00                MOV RBP,qword ptr [RBP]
00d23a97  488d15822add00          LEA RDX,[0x1af6520]
00d23a9e  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00d23aa6  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d23aae  48c7842408020000c0270000  MOV qword ptr [RSP + 0x208],0x27c0
00d23aba  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d23ac2  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d23aca  b9c0270000              MOV ECX,0x27c0
00d23acf  4881c4700b0000          ADD RSP,0xb70
00d23ad6  5d                      POP RBP
00d23ad7  c3                      RET
00d23afe  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d23b06  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00d23b0e  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d23b16  4889bc2460010000        MOV qword ptr [RSP + 0x160],RDI
00d23b1e  4889b42468010000        MOV qword ptr [RSP + 0x168],RSI
00d23b26  e8b5e274ff              CALL 0x00471de0
00d23b2b  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d23b33  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d23b3b  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d23b43  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d23b4b  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d23b53  e968ecffff              JMP 0x00d227c0
