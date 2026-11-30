// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetPromptTemplate
// function_id: FUNC-0xd20f40
// entry: 0xd20f40  body_end(excl): 0xd22711
// instructions: 1037

00d20f40  4c8da42400fcffff        LEA R12,[RSP + -0x400]
00d20f48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d20f4c  0f8661170000            JBE 0x00d226b3
00d20f52  55                      PUSH RBP
00d20f53  4889e5                  MOV RBP,RSP
00d20f56  4881ec78040000          SUB RSP,0x478
00d20f5d  66440fd6bc2470040000    MOVQ qword ptr [RSP + 0x470],XMM15
00d20f67  4889b42480050000        MOV qword ptr [RSP + 0x580],RSI
00d20f6f  48898c2470050000        MOV qword ptr [RSP + 0x570],RCX
00d20f77  48899c2468050000        MOV qword ptr [RSP + 0x568],RBX
00d20f7f  4889bc2478050000        MOV qword ptr [RSP + 0x578],RDI
00d20f87  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d20f8c  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d20f98  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d20fa1  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d20faa  488dbc2488040000        LEA RDI,[RSP + 0x488]
00d20fb2  488d7fd0                LEA RDI,[RDI + -0x30]
00d20fb6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d20fbf  90                      NOP
00d20fc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d20fc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d20fca  e8c13375ff              CALL 0x00474390
00d20fcf  488b6d00                MOV RBP,qword ptr [RBP]
00d20fd3  440f11bc24d8040000      MOVUPS xmmword ptr [RSP + 0x4d8],XMM15
00d20fdc  440f11bc24e8040000      MOVUPS xmmword ptr [RSP + 0x4e8],XMM15
00d20fe5  440f11bc24f8040000      MOVUPS xmmword ptr [RSP + 0x4f8],XMM15
00d20fee  440f11bc2408050000      MOVUPS xmmword ptr [RSP + 0x508],XMM15
00d20ff7  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00d21000  440f11bc2420050000      MOVUPS xmmword ptr [RSP + 0x520],XMM15
00d21009  440f11bc2430050000      MOVUPS xmmword ptr [RSP + 0x530],XMM15
00d21012  48c784246001000000000000  MOV qword ptr [RSP + 0x160],0x0
00d2101e  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d21027  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d21030  440f11bc2450050000      MOVUPS xmmword ptr [RSP + 0x550],XMM15
00d21039  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d21042  4889d8                  MOV RAX,RBX
00d21045  4889cb                  MOV RBX,RCX
00d21048  e85390ffff              CALL 0x00d1a0a0
00d2104d  84c0                    TEST AL,AL
00d2104f  0f8509150000            JNZ 0x00d2255e
00d21055  e846d5ffff              CALL 0x00d1e5a0
00d2105a  4889d9                  MOV RCX,RBX
00d2105d  488d3d79933d00          LEA RDI,[0x10fa3dd]
00d21064  be0c000000              MOV ESI,0xc
00d21069  4889c3                  MOV RBX,RAX
00d2106c  31c0                    XOR EAX,EAX
00d2106e  e80d8473ff              CALL 0x00459480
00d21073  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d2107b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d21080  488d05bd543e00          LEA RAX,[0x1106544]
00d21087  bb16000000              MOV EBX,0x16
00d2108c  e88fccffff              CALL 0x00d1dd20
00d21091  488d1d287d5701          LEA RBX,[0x2298dc0]
00d21098  4889c1                  MOV RCX,RAX
00d2109b  488d050ef7dd00          LEA RAX,[0x1b007b0]
00d210a2  e8b9d981ff              CALL 0x0053ea60
00d210a7  48898c2470040000        MOV qword ptr [RSP + 0x470],RCX
00d210af  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d210b4  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d210bc  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d210c1  488d359c823c00          LEA RSI,[0x10e9364]
00d210c8  41b803000000            MOV R8D,0x3
00d210ce  e86d71feff              CALL 0x00d08240
00d210d3  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d210db  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d210df  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d210e3  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d210eb  90                      NOP
00d210ec  90                      NOP
00d210ed  bb0c000000              MOV EBX,0xc
00d210f2  488d05a48a3d00          LEA RAX,[0x10f9b9d]
00d210f9  e80202a2ff              CALL 0x00741300
00d210fe  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d21106  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d2110b  488d05eec62200          LEA RAX,[0xf4d800]
00d21112  e869126fff              CALL 0x00412380
00d21117  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d2111f  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d21127  488d0d5ad03d00          LEA RCX,[0x10fe188]
00d2112e  488908                  MOV qword ptr [RAX],RCX
00d21131  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d21139  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d21141  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d21146  488d0513783100          LEA RAX,[0x1038960]
00d2114d  e80e6d6fff              CALL 0x00417e60
00d21152  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2115a  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d21162  833d7784570100          CMP dword ptr [0x022995e0],0x0
00d21169  750a                    JNZ 0x00d21175
00d2116b  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d21173  eb17                    JMP 0x00d2118c
00d21175  e8462b75ff              CALL 0x00473cc0
00d2117a  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d21182  498913                  MOV qword ptr [R11],RDX
00d21185  488b30                  MOV RSI,qword ptr [RAX]
00d21188  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2118c  488910                  MOV qword ptr [RAX],RDX
00d2118f  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d21197  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d2119b  90                      NOP
00d2119c  488d05bdb32600          LEA RAX,[0xf8c560]
00d211a3  488d0da55e3d00          LEA RCX,[0x10f704f]
00d211aa  bf09000000              MOV EDI,0x9
00d211af  e8cc686fff              CALL 0x00417a80
00d211b4  84db                    TEST BL,BL
00d211b6  0f84e9000000            JZ 0x00d212a5
00d211bc  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d211c0  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d211c4  48ffc3                  INC RBX
00d211c7  488b00                  MOV RAX,qword ptr [RAX]
00d211ca  4839d9                  CMP RCX,RBX
00d211cd  7316                    JNC 0x00d211e5
00d211cf  bf01000000              MOV EDI,0x1
00d211d4  488d35e5922100          LEA RSI,[0xf3a4c0]
00d211db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d211e0  e8fb4473ff              CALL 0x004556e0
00d211e5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d211ea  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d211ef  488d53ff                LEA RDX,[RBX + -0x1]
00d211f3  48c1e204                SHL RDX,0x4
00d211f7  488bb42480050000        MOV RSI,qword ptr [RSP + 0x580]
00d211ff  4889741008              MOV qword ptr [RAX + RDX*0x1 + 0x8],RSI
00d21204  833dd583570100          CMP dword ptr [0x022995e0],0x0
00d2120b  750a                    JNZ 0x00d21217
00d2120d  4c8b842478050000        MOV R8,qword ptr [RSP + 0x578]
00d21215  eb18                    JMP 0x00d2122f
00d21217  e8a42a75ff              CALL 0x00473cc0
00d2121c  4c8b842478050000        MOV R8,qword ptr [RSP + 0x578]
00d21224  4d8903                  MOV qword ptr [R11],R8
00d21227  4c8b0c10                MOV R9,qword ptr [RAX + RDX*0x1]
00d2122b  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d2122f  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d21237  4c890410                MOV qword ptr [RAX + RDX*0x1],R8
00d2123b  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d21243  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d21247  488d0d015e3d00          LEA RCX,[0x10f704f]
00d2124e  bf09000000              MOV EDI,0x9
00d21253  488d0506b32600          LEA RAX,[0xf8c560]
00d2125a  e8016c6fff              CALL 0x00417e60
00d2125f  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d21264  48895008                MOV qword ptr [RAX + 0x8],RDX
00d21268  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d2126d  48895010                MOV qword ptr [RAX + 0x10],RDX
00d21271  833d6883570100          CMP dword ptr [0x022995e0],0x0
00d21278  750a                    JNZ 0x00d21284
00d2127a  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d21282  eb17                    JMP 0x00d2129b
00d21284  e8372a75ff              CALL 0x00473cc0
00d21289  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d21291  49890b                  MOV qword ptr [R11],RCX
00d21294  488b10                  MOV RDX,qword ptr [RAX]
00d21297  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2129b  488908                  MOV qword ptr [RAX],RCX
00d2129e  6690                    NOP
00d212a0  e9a7000000              JMP 0x00d2134c
00d212a5  488d0554c52200          LEA RAX,[0xf4d800]
00d212ac  e8cf106fff              CALL 0x00412380
00d212b1  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00d212b9  48894808                MOV qword ptr [RAX + 0x8],RCX
00d212bd  833d1c83570100          CMP dword ptr [0x022995e0],0x0
00d212c4  750a                    JNZ 0x00d212d0
00d212c6  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00d212ce  eb10                    JMP 0x00d212e0
00d212d0  e8cb2975ff              CALL 0x00473ca0
00d212d5  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00d212dd  498913                  MOV qword ptr [R11],RDX
00d212e0  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d212e8  488910                  MOV qword ptr [RAX],RDX
00d212eb  488bb42498000000        MOV RSI,qword ptr [RSP + 0x98]
00d212f3  488b5e18                MOV RBX,qword ptr [RSI + 0x18]
00d212f7  488d0d515d3d00          LEA RCX,[0x10f704f]
00d212fe  bf09000000              MOV EDI,0x9
00d21303  488d0556b22600          LEA RAX,[0xf8c560]
00d2130a  e8516b6fff              CALL 0x00417e60
00d2130f  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d21317  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2131f  833dba82570100          CMP dword ptr [0x022995e0],0x0
00d21326  750a                    JNZ 0x00d21332
00d21328  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d21330  eb17                    JMP 0x00d21349
00d21332  e8892975ff              CALL 0x00473cc0
00d21337  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d2133f  49890b                  MOV qword ptr [R11],RCX
00d21342  488b10                  MOV RDX,qword ptr [RAX]
00d21345  49895308                MOV qword ptr [R11 + 0x8],RDX
00d21349  488908                  MOV qword ptr [RAX],RCX
00d2134c  90                      NOP
00d2134d  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00d21355  48c7417801000000        MOV qword ptr [RCX + 0x78],0x1
00d2135d  488b156c135201          MOV RDX,qword ptr [0x022426d0]
00d21364  488b1d6d135201          MOV RBX,qword ptr [0x022426d8]
00d2136b  48895158                MOV qword ptr [RCX + 0x58],RDX
00d2136f  833d6a82570100          CMP dword ptr [0x022995e0],0x0
00d21376  7410                    JZ 0x00d21388
00d21378  e8432975ff              CALL 0x00473cc0
00d2137d  49891b                  MOV qword ptr [R11],RBX
00d21380  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00d21384  49895308                MOV qword ptr [R11 + 0x8],RDX
00d21388  48895960                MOV qword ptr [RCX + 0x60],RBX
00d2138c  48c78424a800000000000000  MOV qword ptr [RSP + 0xa8],0x0
00d21398  488d05418c2b00          LEA RAX,[0xfd9fe0]
00d2139f  90                      NOP
00d213a0  e8db0f6fff              CALL 0x00412380
00d213a5  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d213ad  488d0d0c440000          LEA RCX,[0xd257c0]
00d213b4  488908                  MOV qword ptr [RAX],RCX
00d213b7  488d05421d2d00          LEA RAX,[0xff3100]
00d213be  6690                    NOP
00d213c0  e8bb0f6fff              CALL 0x00412380
00d213c5  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d213ca  48894808                MOV qword ptr [RAX + 0x8],RCX
00d213ce  833d0b82570100          CMP dword ptr [0x022995e0],0x0
00d213d5  750b                    JNZ 0x00d213e2
00d213d7  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d213df  90                      NOP
00d213e0  eb10                    JMP 0x00d213f2
00d213e2  e8b92875ff              CALL 0x00473ca0
00d213e7  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d213ef  498913                  MOV qword ptr [R11],RDX
00d213f2  488910                  MOV qword ptr [RAX],RDX
00d213f5  48c7401816000000        MOV qword ptr [RAX + 0x18],0x16
00d213fd  488d1540513e00          LEA RDX,[0x1106544]
00d21404  48895010                MOV qword ptr [RAX + 0x10],RDX
00d21408  833dd181570100          CMP dword ptr [0x022995e0],0x0
00d2140f  750f                    JNZ 0x00d21420
00d21411  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d21419  eb1d                    JMP 0x00d21438
00d21420  e89b2875ff              CALL 0x00473cc0
00d21425  498903                  MOV qword ptr [R11],RAX
00d21428  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d21430  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d21434  4d894308                MOV qword ptr [R11 + 0x8],R8
00d21438  48894208                MOV qword ptr [RDX + 0x8],RAX
00d2143c  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d21444  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d2144c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d21453  4c8d4301                LEA R8,[RBX + 0x1]
00d21457  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d2145e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d21465  4c39c1                  CMP RCX,R8
00d21468  7323                    JNC 0x00d2148d
00d2146a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d2146f  4c89c3                  MOV RBX,R8
00d21472  bf01000000              MOV EDI,0x1
00d21477  488d35a2332600          LEA RSI,[0xf84820]
00d2147e  6690                    NOP
00d21480  e85b4273ff              CALL 0x004556e0
00d21485  4989d8                  MOV R8,RBX
00d21488  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2148d  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d21492  4c89442470              MOV qword ptr [RSP + 0x70],R8
00d21497  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d2149f  4889da                  MOV RDX,RBX
00d214a2  4829cb                  SUB RBX,RCX
00d214a5  4929d0                  SUB R8,RDX
00d214a8  48c1e203                SHL RDX,0x3
00d214ac  48c1fb3f                SAR RBX,0x3f
00d214b0  4821da                  AND RDX,RBX
00d214b3  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d214b7  488dbc24a8000000        LEA RDI,[RSP + 0xa8]
00d214bf  be01000000              MOV ESI,0x1
00d214c4  488d0555332600          LEA RAX,[0xf84820]
00d214cb  4c89c1                  MOV RCX,R8
00d214ce  e88d776fff              CALL 0x00418c60
00d214d3  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d214d8  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d214e0  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d214e7  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d214ec  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d214f3  833de680570100          CMP dword ptr [0x022995e0],0x0
00d214fa  750a                    JNZ 0x00d21506
00d214fc  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d21504  eb1b                    JMP 0x00d21521
00d21506  e8b52775ff              CALL 0x00473cc0
00d2150b  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d21513  49890b                  MOV qword ptr [R11],RCX
00d21516  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d2151d  49895308                MOV qword ptr [R11 + 0x8],RDX
00d21521  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d21528  e83390feff              CALL 0x00d0a560
00d2152d  4885ff                  TEST RDI,RDI
00d21530  0f8499010000            JZ 0x00d216cf
00d21536  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00d2153e  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d21543  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d21548  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d21550  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d21555  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d21559  4889f0                  MOV RAX,RSI
00d2155c  ffd1                    CALL RCX
00d2155e  488d0d23c93d00          LEA RCX,[0x10fde88]
00d21565  bf10000000              MOV EDI,0x10
00d2156a  e8913c7fff              CALL 0x00515200
00d2156f  4885c0                  TEST RAX,RAX
00d21572  0f8dad000000            JGE 0x00d21625
00d21578  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d2157d  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d21581  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d21589  ffd1                    CALL RCX
00d2158b  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d21593  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d21598  488d0581ad2200          LEA RAX,[0xf4c320]
00d2159f  90                      NOP
00d215a0  e8db0d6fff              CALL 0x00412380
00d215a5  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d215ad  488d0d0c8f2100          LEA RCX,[0xf3a4c0]
00d215b4  488908                  MOV qword ptr [RAX],RCX
00d215b7  488d15022cdd00          LEA RDX,[0x1af41c0]
00d215be  48895008                MOV qword ptr [RAX + 0x8],RDX
00d215c2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d215c7  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d215cf  e84ce76eff              CALL 0x0040fd20
00d215d4  488d0de58e2100          LEA RCX,[0xf3a4c0]
00d215db  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d215e3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d215e7  833df27f570100          CMP dword ptr [0x022995e0],0x0
00d215ee  7410                    JZ 0x00d21600
00d215f0  e8cb2675ff              CALL 0x00473cc0
00d215f5  498903                  MOV qword ptr [R11],RAX
00d215f8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d215fc  4d894308                MOV qword ptr [R11 + 0x8],R8
00d21600  48894218                MOV qword ptr [RDX + 0x18],RAX
00d21604  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d2160c  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d21614  4889d1                  MOV RCX,RDX
00d21617  bf02000000              MOV EDI,0x2
00d2161c  4889fe                  MOV RSI,RDI
00d2161f  90                      NOP
00d21620  e87ba8ffff              CALL 0x00d1bea0
00d21625  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00d2162d  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00d21635  488bb42480050000        MOV RSI,qword ptr [RSP + 0x580]
00d2163d  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00d21645  488d0554465401          LEA RAX,[0x2265ca0]
00d2164c  488d1d6d8e2100          LEA RBX,[0xf3a4c0]
00d21653  488d8c2450010000        LEA RCX,[RSP + 0x150]
00d2165b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d21660  e8bbbb75ff              CALL 0x0047d220
00d21665  84c9                    TEST CL,CL
00d21667  7454                    JZ 0x00d216bd
00d21669  4885c0                  TEST RAX,RAX
00d2166c  7434                    JZ 0x00d216a2
00d2166e  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d21675  7521                    JNZ 0x00d21698
00d21677  488d15428e2100          LEA RDX,[0xf3a4c0]
00d2167e  6690                    NOP
00d21680  4839d0                  CMP RAX,RDX
00d21683  7524                    JNZ 0x00d216a9
00d21685  488b13                  MOV RDX,qword ptr [RBX]
00d21688  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d2168c  31c0                    XOR EAX,EAX
00d2168e  4889d3                  MOV RBX,RDX
00d21691  e82a8373ff              CALL 0x004599c0
00d21696  eb37                    JMP 0x00d216cf
00d21698  488d15218e2100          LEA RDX,[0xf3a4c0]
00d2169f  90                      NOP
00d216a0  eb07                    JMP 0x00d216a9
00d216a2  488d15178e2100          LEA RDX,[0xf3a4c0]
00d216a9  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d216ae  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d216b3  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d216bb  eb12                    JMP 0x00d216cf
00d216bd  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d216c2  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d216c7  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d216cf  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d216d7  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d216dc  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d216e1  488d05f8e12e00          LEA RAX,[0x100f8e0]
00d216e8  e8930c6fff              CALL 0x00412380
00d216ed  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d216f5  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d216fa  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d216ff  488d3d5a501f00          LEA RDI,[0xf16760]
00d21706  4889c6                  MOV RSI,RAX
00d21709  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d21711  e8ea9c7fff              CALL 0x0051b400
00d21716  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d2171b  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d21723  4885c0                  TEST RAX,RAX
00d21726  7529                    JNZ 0x00d21751
00d21728  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d21730  488b32                  MOV RSI,qword ptr [RDX]
00d21733  4885f6                  TEST RSI,RSI
00d21736  7405                    JZ 0x00d2173d
00d21738  4885c0                  TEST RAX,RAX
00d2173b  eb0e                    JMP 0x00d2174b
00d2173d  48837a3000              CMP qword ptr [RDX + 0x30],0x0
00d21742  0f8556030000            JNZ 0x00d21a9e
00d21748  4885c0                  TEST RAX,RAX
00d2174b  0f84f4000000            JZ 0x00d21845
00d21751  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d21755  4889d8                  MOV RAX,RBX
00d21758  ffd1                    CALL RCX
00d2175a  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d21762  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d21767  488d0512dd2200          LEA RAX,[0xf4f480]
00d2176e  e80d0c6fff              CALL 0x00412380
00d21773  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d2177b  488d0d3e8d2100          LEA RCX,[0xf3a4c0]
00d21782  488908                  MOV qword ptr [RAX],RCX
00d21785  488d15442add00          LEA RDX,[0x1af41d0]
00d2178c  48895008                MOV qword ptr [RAX + 0x8],RDX
00d21790  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d21795  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d2179d  0f1f00                  NOP dword ptr [RAX]
00d217a0  e87be56eff              CALL 0x0040fd20
00d217a5  488d0d148d2100          LEA RCX,[0xf3a4c0]
00d217ac  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d217b4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d217b8  833d217e570100          CMP dword ptr [0x022995e0],0x0
00d217bf  90                      NOP
00d217c0  7410                    JZ 0x00d217d2
00d217c2  e8f92475ff              CALL 0x00473cc0
00d217c7  498903                  MOV qword ptr [R11],RAX
00d217ca  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d217ce  49897308                MOV qword ptr [R11 + 0x8],RSI
00d217d2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d217d6  31c0                    XOR EAX,EAX
00d217d8  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d217e0  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d217e5  e8168073ff              CALL 0x00459800
00d217ea  e831e56eff              CALL 0x0040fd20
00d217ef  488d15ca8c2100          LEA RDX,[0xf3a4c0]
00d217f6  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d217fe  48895120                MOV qword ptr [RCX + 0x20],RDX
00d21802  833dd77d570100          CMP dword ptr [0x022995e0],0x0
00d21809  7410                    JZ 0x00d2181b
00d2180b  e8b02475ff              CALL 0x00473cc0
00d21810  498903                  MOV qword ptr [R11],RAX
00d21813  4c8b4128                MOV R8,qword ptr [RCX + 0x28]
00d21817  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2181b  48894128                MOV qword ptr [RCX + 0x28],RAX
00d2181f  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d21827  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d2182f  bf03000000              MOV EDI,0x3
00d21834  4889fe                  MOV RSI,RDI
00d21837  e864a6ffff              CALL 0x00d1bea0
00d2183c  0f1f4000                NOP dword ptr [RAX]
00d21840  e96c010000              JMP 0x00d219b1
00d21845  4885f6                  TEST RSI,RSI
00d21848  0f85c2000000            JNZ 0x00d21910
00d2184e  48837a3000              CMP qword ptr [RDX + 0x30],0x0
00d21853  0f8558010000            JNZ 0x00d219b1
00d21859  488d05c0aa2200          LEA RAX,[0xf4c320]
00d21860  e81b0b6fff              CALL 0x00412380
00d21865  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2186d  488d0d4c8c2100          LEA RCX,[0xf3a4c0]
00d21874  488908                  MOV qword ptr [RAX],RCX
00d21877  488d157229dd00          LEA RDX,[0x1af41f0]
00d2187e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d21882  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2188a  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00d2188e  488b7230                MOV RSI,qword ptr [RDX + 0x30]
00d21892  488b7a38                MOV RDI,qword ptr [RDX + 0x38]
00d21896  4889d8                  MOV RAX,RBX
00d21899  4889f3                  MOV RBX,RSI
00d2189c  4889f9                  MOV RCX,RDI
00d2189f  90                      NOP
00d218a0  e81be56eff              CALL 0x0040fdc0
00d218a5  488d0d746d2000          LEA RCX,[0xf28620]
00d218ac  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d218b4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d218b8  833d217d570100          CMP dword ptr [0x022995e0],0x0
00d218bf  90                      NOP
00d218c0  7410                    JZ 0x00d218d2
00d218c2  e8f92375ff              CALL 0x00473cc0
00d218c7  498903                  MOV qword ptr [R11],RAX
00d218ca  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d218ce  4d894308                MOV qword ptr [R11 + 0x8],R8
00d218d2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d218d6  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d218de  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d218e6  4889d1                  MOV RCX,RDX
00d218e9  bf02000000              MOV EDI,0x2
00d218ee  4889fe                  MOV RSI,RDI
00d218f1  e8aaa5ffff              CALL 0x00d1bea0
00d218f6  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d218fb  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d21903  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d2190b  e9a1000000              JMP 0x00d219b1
00d21910  488d0509aa2200          LEA RAX,[0xf4c320]
00d21917  e8640a6fff              CALL 0x00412380
00d2191c  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d21924  488d0d958b2100          LEA RCX,[0xf3a4c0]
00d2192b  488908                  MOV qword ptr [RAX],RCX
00d2192e  488d15ab28dd00          LEA RDX,[0x1af41e0]
00d21935  48895008                MOV qword ptr [RAX + 0x8],RDX
00d21939  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d21941  488b1a                  MOV RBX,qword ptr [RDX]
00d21944  4889d8                  MOV RAX,RBX
00d21947  e854e36eff              CALL 0x0040fca0
00d2194c  488d0ded8c2100          LEA RCX,[0xf3a640]
00d21953  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2195b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2195f  833d7a7c570100          CMP dword ptr [0x022995e0],0x0
00d21966  7410                    JZ 0x00d21978
00d21968  e8532375ff              CALL 0x00473cc0
00d2196d  498903                  MOV qword ptr [R11],RAX
00d21970  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d21974  4d894308                MOV qword ptr [R11 + 0x8],R8
00d21978  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2197c  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d21984  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d2198c  4889d1                  MOV RCX,RDX
00d2198f  bf02000000              MOV EDI,0x2
00d21994  4889fe                  MOV RSI,RDI
00d21997  e804a5ffff              CALL 0x00d1bea0
00d2199c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d219a1  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d219a9  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d219b1  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00d219b9  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d219c1  488bb42480050000        MOV RSI,qword ptr [RSP + 0x580]
00d219c9  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00d219d1  488d05c8425401          LEA RAX,[0x2265ca0]
00d219d8  488d1de18a2100          LEA RBX,[0xf3a4c0]
00d219df  488d8c2440010000        LEA RCX,[RSP + 0x140]
00d219e7  e834b875ff              CALL 0x0047d220
00d219ec  84c9                    TEST CL,CL
00d219ee  0f848e000000            JZ 0x00d21a82
00d219f4  4885c0                  TEST RAX,RAX
00d219f7  7464                    JZ 0x00d21a5d
00d219f9  817810b8cd7807          CMP dword ptr [RAX + 0x10],0x778cdb8
00d21a00  7552                    JNZ 0x00d21a54
00d21a02  488d15b78a2100          LEA RDX,[0xf3a4c0]
00d21a09  4839d0                  CMP RAX,RDX
00d21a0c  7556                    JNZ 0x00d21a64
00d21a0e  488b13                  MOV RDX,qword ptr [RBX]
00d21a11  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d21a15  31c0                    XOR EAX,EAX
00d21a17  4889d3                  MOV RBX,RDX
00d21a1a  e8a17f73ff              CALL 0x004599c0
00d21a1f  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d21a27  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d21a2c  488d3d2d4d1f00          LEA RDI,[0xf16760]
00d21a33  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d21a3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d21a40  e8bb997fff              CALL 0x0051b400
00d21a45  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d21a4a  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d21a52  eb57                    JMP 0x00d21aab
00d21a54  488d15658a2100          LEA RDX,[0xf3a4c0]
00d21a5b  eb07                    JMP 0x00d21a64
00d21a5d  488d155c8a2100          LEA RDX,[0xf3a4c0]
00d21a64  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d21a69  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d21a71  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d21a76  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d21a7e  6690                    NOP
00d21a80  eb29                    JMP 0x00d21aab
00d21a82  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d21a87  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d21a8f  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d21a94  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d21a9c  eb0d                    JMP 0x00d21aab
00d21a9e  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d21aa3  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d21aab  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d21ab0  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d21ab8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d21ac0  4885c0                  TEST RAX,RAX
00d21ac3  0f85c7070000            JNZ 0x00d22290
00d21ac9  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d21ad1  48833e00                CMP qword ptr [RSI],0x0
00d21ad5  0f8526050000            JNZ 0x00d22001
00d21adb  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00d21ae0  0f859e020000            JNZ 0x00d21d84
00d21ae6  488d0533a82200          LEA RAX,[0xf4c320]
00d21aed  e88e086fff              CALL 0x00412380
00d21af2  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d21afa  488d0dbf892100          LEA RCX,[0xf3a4c0]
00d21b01  488908                  MOV qword ptr [RAX],RCX
00d21b04  488d0d1527dd00          LEA RCX,[0x1af4220]
00d21b0b  48894808                MOV qword ptr [RAX + 0x8],RCX
00d21b0f  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d21b17  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d21b1b  488b5930                MOV RBX,qword ptr [RCX + 0x30]
00d21b1f  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d21b23  4889d0                  MOV RAX,RDX
00d21b26  e895e26eff              CALL 0x0040fdc0
00d21b2b  488d0dee6a2000          LEA RCX,[0xf28620]
00d21b32  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d21b3a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d21b3e  833d9b7a570100          CMP dword ptr [0x022995e0],0x0
00d21b45  7410                    JZ 0x00d21b57
00d21b47  e8742175ff              CALL 0x00473cc0
00d21b4c  498903                  MOV qword ptr [R11],RAX
00d21b4f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d21b53  4d894308                MOV qword ptr [R11 + 0x8],R8
00d21b57  48894218                MOV qword ptr [RDX + 0x18],RAX
00d21b5b  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d21b63  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d21b6b  4889d1                  MOV RCX,RDX
00d21b6e  bf02000000              MOV EDI,0x2
00d21b73  4889fe                  MOV RSI,RDI
00d21b76  e825a3ffff              CALL 0x00d1bea0
00d21b7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d21b80  e89b66d3ff              CALL 0x00a58220
00d21b85  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d21b8d  488d05ec3f2e00          LEA RAX,[0x1005b80]
00d21b94  e8e7076fff              CALL 0x00412380
00d21b99  48c740082d000000        MOV qword ptr [RAX + 0x8],0x2d
00d21ba1  488d15323b4000          LEA RDX,[0x11256da]
00d21ba8  488910                  MOV qword ptr [RAX],RDX
00d21bab  833d2e7a570100          CMP dword ptr [0x022995e0],0x0
00d21bb2  750c                    JNZ 0x00d21bc0
00d21bb4  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d21bbc  eb12                    JMP 0x00d21bd0
00d21bc0  e8db2075ff              CALL 0x00473ca0
00d21bc5  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d21bcd  49890b                  MOV qword ptr [R11],RCX
00d21bd0  48894810                MOV qword ptr [RAX + 0x10],RCX
00d21bd4  488dbc2480030000        LEA RDI,[RSP + 0x380]
00d21bdc  488d7fd0                LEA RDI,[RDI + -0x30]
00d21be0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d21be5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d21bea  e8a12775ff              CALL 0x00474390
00d21bef  488b6d00                MOV RBP,qword ptr [RBP]
00d21bf3  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d21bfc  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00d21c05  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00d21c0e  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00d21c17  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00d21c20  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00d21c29  440f11bc24b0020000      MOVUPS xmmword ptr [RSP + 0x2b0],XMM15
00d21c32  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d21c3b  48c784248801000000000000  MOV qword ptr [RSP + 0x188],0x0
00d21c47  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d21c50  488dbc2488040000        LEA RDI,[RSP + 0x488]
00d21c58  488db42480030000        LEA RSI,[RSP + 0x380]
00d21c60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d21c65  488d6c24f0              LEA RBP,[RSP + -0x10]
00d21c6a  e88b2a75ff              CALL 0x004746fa
00d21c6f  488b6d00                MOV RBP,qword ptr [RBP]
00d21c73  0f108424c0010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1c0]
00d21c7b  0f118424d8040000        MOVUPS xmmword ptr [RSP + 0x4d8],XMM0
00d21c83  0f108424d0010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1d0]
00d21c8b  0f118424e8040000        MOVUPS xmmword ptr [RSP + 0x4e8],XMM0
00d21c93  0f108424e0010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1e0]
00d21c9b  0f118424f8040000        MOVUPS xmmword ptr [RSP + 0x4f8],XMM0
00d21ca3  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d21cab  48898c2408050000        MOV qword ptr [RSP + 0x508],RCX
00d21cb3  0f10842490020000        MOVUPS XMM0,xmmword ptr [RSP + 0x290]
00d21cbb  0f11842410050000        MOVUPS xmmword ptr [RSP + 0x510],XMM0
00d21cc3  0f108424a0020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2a0]
00d21ccb  0f11842420050000        MOVUPS xmmword ptr [RSP + 0x520],XMM0
00d21cd3  0f108424b0020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2b0]
00d21cdb  0f11842430050000        MOVUPS xmmword ptr [RSP + 0x530],XMM0
00d21ce3  488d0dd6705701          LEA RCX,[0x2298dc0]
00d21cea  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d21cf2  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d21cfb  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d21d04  488d0d1548dd00          LEA RCX,[0x1af6520]
00d21d0b  48898c2450050000        MOV qword ptr [RSP + 0x550],RCX
00d21d13  4889842458050000        MOV qword ptr [RSP + 0x558],RAX
00d21d1b  48c744244881270000      MOV qword ptr [RSP + 0x48],0x2781
00d21d24  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d21d29  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00d21d31  488b02                  MOV RAX,qword ptr [RDX]
00d21d34  ffd0                    CALL RAX
00d21d36  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d21d3b  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d21d43  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d21d4b  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00d21d53  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00d21d5b  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d21d63  4c8b8c2468010000        MOV R9,qword ptr [RSP + 0x168]
00d21d6b  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d21d73  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00d21d7b  4881c478040000          ADD RSP,0x478
00d21d82  5d                      POP RBP
00d21d83  c3                      RET
00d21d84  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00d21d8c  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00d21d94  e887df6eff              CALL 0x0040fd20
00d21d99  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d21da1  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d21da9  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d21dae  31c0                    XOR EAX,EAX
00d21db0  e84b7a73ff              CALL 0x00459800
00d21db5  e866df6eff              CALL 0x0040fd20
00d21dba  488d1dff862100          LEA RBX,[0xf3a4c0]
00d21dc1  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d21dc9  4889df                  MOV RDI,RBX
00d21dcc  4889c6                  MOV RSI,RAX
00d21dcf  488d05ca3e5401          LEA RAX,[0x2265ca0]
00d21dd6  e805b675ff              CALL 0x0047d3e0
00d21ddb  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d21de3  488b4e40                MOV RCX,qword ptr [RSI + 0x40]
00d21de7  488b5648                MOV RDX,qword ptr [RSI + 0x48]
00d21deb  488d7e50                LEA RDI,[RSI + 0x50]
00d21def  4889f8                  MOV RAX,RDI
00d21df2  488dbc2430030000        LEA RDI,[RSP + 0x330]
00d21dfa  4889f3                  MOV RBX,RSI
00d21dfd  4889c6                  MOV RSI,RAX
00d21e00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d21e05  488d6c24f0              LEA RBP,[RSP + -0x10]
00d21e0a  e8eb2875ff              CALL 0x004746fa
00d21e0f  488b6d00                MOV RBP,qword ptr [RBP]
00d21e13  0f1083a0000000          MOVUPS XMM0,xmmword ptr [RBX + 0xa0]
00d21e1a  0f11842490010000        MOVUPS xmmword ptr [RSP + 0x190],XMM0
00d21e22  0f1083b0000000          MOVUPS XMM0,xmmword ptr [RBX + 0xb0]
00d21e29  0f118424a0010000        MOVUPS xmmword ptr [RSP + 0x1a0],XMM0
00d21e31  0f1083c0000000          MOVUPS XMM0,xmmword ptr [RBX + 0xc0]
00d21e38  0f118424b0010000        MOVUPS xmmword ptr [RSP + 0x1b0],XMM0
00d21e40  488bb3e0000000          MOV RSI,qword ptr [RBX + 0xe0]
00d21e47  4889b42450020000        MOV qword ptr [RSP + 0x250],RSI
00d21e4f  0f1083e8000000          MOVUPS XMM0,xmmword ptr [RBX + 0xe8]
00d21e56  0f11842458020000        MOVUPS xmmword ptr [RSP + 0x258],XMM0
00d21e5e  0f1083f8000000          MOVUPS XMM0,xmmword ptr [RBX + 0xf8]
00d21e65  0f11842468020000        MOVUPS xmmword ptr [RSP + 0x268],XMM0
00d21e6d  0f108308010000          MOVUPS XMM0,xmmword ptr [RBX + 0x108]
00d21e74  0f11842478020000        MOVUPS xmmword ptr [RSP + 0x278],XMM0
00d21e7c  488b7328                MOV RSI,qword ptr [RBX + 0x28]
00d21e80  488b7b30                MOV RDI,qword ptr [RBX + 0x30]
00d21e84  4c8b4338                MOV R8,qword ptr [RBX + 0x38]
00d21e88  4c8b8b20010000          MOV R9,qword ptr [RBX + 0x120]
00d21e8f  4c8b9328010000          MOV R10,qword ptr [RBX + 0x128]
00d21e96  4c8b9b18010000          MOV R11,qword ptr [RBX + 0x118]
00d21e9d  4c8ba3d0000000          MOV R12,qword ptr [RBX + 0xd0]
00d21ea4  4c8babd8000000          MOV R13,qword ptr [RBX + 0xd8]
00d21eab  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00d21eb3  4889bc2480010000        MOV qword ptr [RSP + 0x180],RDI
00d21ebb  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00d21ec3  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d21ecb  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d21ed3  488dbc2488040000        LEA RDI,[RSP + 0x488]
00d21edb  488db42430030000        LEA RSI,[RSP + 0x330]
00d21ee3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d21ee8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d21eed  e8082875ff              CALL 0x004746fa
00d21ef2  488b6d00                MOV RBP,qword ptr [RBP]
00d21ef6  0f10842490010000        MOVUPS XMM0,xmmword ptr [RSP + 0x190]
00d21efe  0f118424d8040000        MOVUPS xmmword ptr [RSP + 0x4d8],XMM0
00d21f06  0f108424a0010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1a0]
00d21f0e  0f118424e8040000        MOVUPS xmmword ptr [RSP + 0x4e8],XMM0
00d21f16  0f108424b0010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1b0]
00d21f1e  0f118424f8040000        MOVUPS xmmword ptr [RSP + 0x4f8],XMM0
00d21f26  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00d21f2e  48898c2408050000        MOV qword ptr [RSP + 0x508],RCX
00d21f36  0f10842458020000        MOVUPS XMM0,xmmword ptr [RSP + 0x258]
00d21f3e  0f11842410050000        MOVUPS xmmword ptr [RSP + 0x510],XMM0
00d21f46  0f10842468020000        MOVUPS XMM0,xmmword ptr [RSP + 0x268]
00d21f4e  0f11842420050000        MOVUPS xmmword ptr [RSP + 0x520],XMM0
00d21f56  0f10842478020000        MOVUPS XMM0,xmmword ptr [RSP + 0x278]
00d21f5e  0f11842430050000        MOVUPS xmmword ptr [RSP + 0x530],XMM0
00d21f66  4c899c2460010000        MOV qword ptr [RSP + 0x160],R11
00d21f6e  4c898c2468010000        MOV qword ptr [RSP + 0x168],R9
00d21f76  4c89942470010000        MOV qword ptr [RSP + 0x170],R10
00d21f7e  4c89a42440050000        MOV qword ptr [RSP + 0x540],R12
00d21f86  4c89ac2448050000        MOV qword ptr [RSP + 0x548],R13
00d21f8e  440f11bc2450050000      MOVUPS xmmword ptr [RSP + 0x550],XMM15
00d21f97  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d21fa0  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d21fa5  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00d21fad  488b0a                  MOV RCX,qword ptr [RDX]
00d21fb0  ffd1                    CALL RCX
00d21fb2  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d21fb7  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00d21fbf  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d21fc7  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d21fcf  4c8b8c2468010000        MOV R9,qword ptr [RSP + 0x168]
00d21fd7  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00d21fdf  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d21fe7  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00d21fef  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d21ff7  4881c478040000          ADD RSP,0x478
00d21ffe  5d                      POP RBP
00d21fff  90                      NOP
00d22000  c3                      RET
00d22001  488d0518a32200          LEA RAX,[0xf4c320]
00d22008  e873036fff              CALL 0x00412380
00d2200d  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d22015  488d0da4842100          LEA RCX,[0xf3a4c0]
00d2201c  488908                  MOV qword ptr [RAX],RCX
00d2201f  488d0dea21dd00          LEA RCX,[0x1af4210]
00d22026  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2202a  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d22032  488b09                  MOV RCX,qword ptr [RCX]
00d22035  4889c8                  MOV RAX,RCX
00d22038  e863dc6eff              CALL 0x0040fca0
00d2203d  488d0dfc852100          LEA RCX,[0xf3a640]
00d22044  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d2204c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d22050  833d8975570100          CMP dword ptr [0x022995e0],0x0
00d22057  7410                    JZ 0x00d22069
00d22059  e8621c75ff              CALL 0x00473cc0
00d2205e  498903                  MOV qword ptr [R11],RAX
00d22061  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d22065  4d894308                MOV qword ptr [R11 + 0x8],R8
00d22069  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2206d  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d22075  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d2207d  4889d1                  MOV RCX,RDX
00d22080  bf02000000              MOV EDI,0x2
00d22085  4889fe                  MOV RSI,RDI
00d22088  e8139effff              CALL 0x00d1bea0
00d2208d  e88e61d3ff              CALL 0x00a58220
00d22092  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d2209a  488d05df3a2e00          LEA RAX,[0x1005b80]
00d220a1  e8da026fff              CALL 0x00412380
00d220a6  48c7400828000000        MOV qword ptr [RAX + 0x8],0x28
00d220ae  488d15dadc3f00          LEA RDX,[0x111fd8f]
00d220b5  488910                  MOV qword ptr [RAX],RDX
00d220b8  833d2175570100          CMP dword ptr [0x022995e0],0x0
00d220bf  90                      NOP
00d220c0  750a                    JNZ 0x00d220cc
00d220c2  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d220ca  eb10                    JMP 0x00d220dc
00d220cc  e8cf1b75ff              CALL 0x00473ca0
00d220d1  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d220d9  49890b                  MOV qword ptr [R11],RCX
00d220dc  48894810                MOV qword ptr [RAX + 0x10],RCX
00d220e0  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00d220e8  488d7fd0                LEA RDI,[RDI + -0x30]
00d220ec  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d220f1  488d6c24f0              LEA RBP,[RSP + -0x10]
00d220f6  e8952275ff              CALL 0x00474390
00d220fb  488b6d00                MOV RBP,qword ptr [RBP]
00d220ff  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d22108  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00d22111  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00d2211a  440f11bc24c0020000      MOVUPS xmmword ptr [RSP + 0x2c0],XMM15
00d22123  440f11bc24c8020000      MOVUPS xmmword ptr [RSP + 0x2c8],XMM15
00d2212c  440f11bc24d8020000      MOVUPS xmmword ptr [RSP + 0x2d8],XMM15
00d22135  440f11bc24e8020000      MOVUPS xmmword ptr [RSP + 0x2e8],XMM15
00d2213e  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d22147  48c784248801000000000000  MOV qword ptr [RSP + 0x188],0x0
00d22153  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d2215c  488dbc2488040000        LEA RDI,[RSP + 0x488]
00d22164  488db424d0030000        LEA RSI,[RSP + 0x3d0]
00d2216c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22171  488d6c24f0              LEA RBP,[RSP + -0x10]
00d22176  e87f2575ff              CALL 0x004746fa
00d2217b  488b6d00                MOV RBP,qword ptr [RBP]
00d2217f  0f108424f0010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1f0]
00d22187  0f118424d8040000        MOVUPS xmmword ptr [RSP + 0x4d8],XMM0
00d2218f  0f10842400020000        MOVUPS XMM0,xmmword ptr [RSP + 0x200]
00d22197  0f118424e8040000        MOVUPS xmmword ptr [RSP + 0x4e8],XMM0
00d2219f  0f10842410020000        MOVUPS XMM0,xmmword ptr [RSP + 0x210]
00d221a7  0f118424f8040000        MOVUPS xmmword ptr [RSP + 0x4f8],XMM0
00d221af  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00d221b7  48898c2408050000        MOV qword ptr [RSP + 0x508],RCX
00d221bf  0f108424c8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2c8]
00d221c7  0f11842410050000        MOVUPS xmmword ptr [RSP + 0x510],XMM0
00d221cf  0f108424d8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2d8]
00d221d7  0f11842420050000        MOVUPS xmmword ptr [RSP + 0x520],XMM0
00d221df  0f108424e8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2e8]
00d221e7  0f11842430050000        MOVUPS xmmword ptr [RSP + 0x530],XMM0
00d221ef  488d0dca6b5701          LEA RCX,[0x2298dc0]
00d221f6  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d221fe  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d22207  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d22210  488d0d0943dd00          LEA RCX,[0x1af6520]
00d22217  48898c2450050000        MOV qword ptr [RSP + 0x550],RCX
00d2221f  4889842458050000        MOV qword ptr [RSP + 0x558],RAX
00d22227  48c744244891270000      MOV qword ptr [RSP + 0x48],0x2791
00d22230  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d22235  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00d2223d  488b02                  MOV RAX,qword ptr [RDX]
00d22240  ffd0                    CALL RAX
00d22242  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d22247  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00d2224f  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d22257  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d2225f  4c8b8c2468010000        MOV R9,qword ptr [RSP + 0x168]
00d22267  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d2226f  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00d22277  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00d2227f  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d22287  4881c478040000          ADD RSP,0x478
00d2228e  5d                      POP RBP
00d2228f  c3                      RET
00d22290  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d22298  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d2229d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d222a1  4889d8                  MOV RAX,RBX
00d222a4  ffd1                    CALL RCX
00d222a6  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d222ae  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d222b3  488d05c6d12200          LEA RAX,[0xf4f480]
00d222ba  e8c1006fff              CALL 0x00412380
00d222bf  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d222c7  488d0df2812100          LEA RCX,[0xf3a4c0]
00d222ce  488908                  MOV qword ptr [RAX],RCX
00d222d1  488d15281fdd00          LEA RDX,[0x1af4200]
00d222d8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d222dc  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d222e1  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d222e9  e832da6eff              CALL 0x0040fd20
00d222ee  488d0dcb812100          LEA RCX,[0xf3a4c0]
00d222f5  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d222fd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d22301  833dd872570100          CMP dword ptr [0x022995e0],0x0
00d22308  7410                    JZ 0x00d2231a
00d2230a  e8b11975ff              CALL 0x00473cc0
00d2230f  498903                  MOV qword ptr [R11],RAX
00d22312  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d22316  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2231a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2231e  31c0                    XOR EAX,EAX
00d22320  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d22328  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2232d  e8ce7473ff              CALL 0x00459800
00d22332  e8e9d96eff              CALL 0x0040fd20
00d22337  488d1582812100          LEA RDX,[0xf3a4c0]
00d2233e  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d22346  48895120                MOV qword ptr [RCX + 0x20],RDX
00d2234a  833d8f72570100          CMP dword ptr [0x022995e0],0x0
00d22351  7410                    JZ 0x00d22363
00d22353  e8681975ff              CALL 0x00473cc0
00d22358  498903                  MOV qword ptr [R11],RAX
00d2235b  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d2235f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d22363  48894128                MOV qword ptr [RCX + 0x28],RAX
00d22367  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d2236f  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d22377  bf03000000              MOV EDI,0x3
00d2237c  4889fe                  MOV RSI,RDI
00d2237f  90                      NOP
00d22380  e81b9bffff              CALL 0x00d1bea0
00d22385  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d2238a  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d22392  488d0d14334000          LEA RCX,[0x11256ad]
00d22399  bf2d000000              MOV EDI,0x2d
00d2239e  6690                    NOP
00d223a0  e89b4ed3ff              CALL 0x00a57240
00d223a5  488dbc2420040000        LEA RDI,[RSP + 0x420]
00d223ad  488d7fd0                LEA RDI,[RDI + -0x30]
00d223b1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d223ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d223c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d223c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d223ca  e8c11f75ff              CALL 0x00474390
00d223cf  488b6d00                MOV RBP,qword ptr [RBP]
00d223d3  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00d223dc  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00d223e5  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00d223ee  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00d223f7  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00d22400  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00d22409  440f11bc2420030000      MOVUPS xmmword ptr [RSP + 0x320],XMM15
00d22412  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d2241b  48c784248801000000000000  MOV qword ptr [RSP + 0x188],0x0
00d22427  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d22430  488dbc2488040000        LEA RDI,[RSP + 0x488]
00d22438  488db42420040000        LEA RSI,[RSP + 0x420]
00d22440  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22445  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2244a  e8ab2275ff              CALL 0x004746fa
00d2244f  488b6d00                MOV RBP,qword ptr [RBP]
00d22453  0f10842420020000        MOVUPS XMM0,xmmword ptr [RSP + 0x220]
00d2245b  0f118424d8040000        MOVUPS xmmword ptr [RSP + 0x4d8],XMM0
00d22463  0f10842430020000        MOVUPS XMM0,xmmword ptr [RSP + 0x230]
00d2246b  0f118424e8040000        MOVUPS xmmword ptr [RSP + 0x4e8],XMM0
00d22473  0f10842440020000        MOVUPS XMM0,xmmword ptr [RSP + 0x240]
00d2247b  0f118424f8040000        MOVUPS xmmword ptr [RSP + 0x4f8],XMM0
00d22483  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d2248b  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00d22493  0f10842400030000        MOVUPS XMM0,xmmword ptr [RSP + 0x300]
00d2249b  0f11842410050000        MOVUPS xmmword ptr [RSP + 0x510],XMM0
00d224a3  0f10842410030000        MOVUPS XMM0,xmmword ptr [RSP + 0x310]
00d224ab  0f11842420050000        MOVUPS xmmword ptr [RSP + 0x520],XMM0
00d224b3  0f10842420030000        MOVUPS XMM0,xmmword ptr [RSP + 0x320]
00d224bb  0f11842430050000        MOVUPS xmmword ptr [RSP + 0x530],XMM0
00d224c3  488d15f6685701          LEA RDX,[0x2298dc0]
00d224ca  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d224d2  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d224db  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d224e4  4889842450050000        MOV qword ptr [RSP + 0x550],RAX
00d224ec  48899c2458050000        MOV qword ptr [RSP + 0x558],RBX
00d224f4  48c74424488e270000      MOV qword ptr [RSP + 0x48],0x278e
00d224fd  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d22502  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00d2250a  4c8b02                  MOV R8,qword ptr [RDX]
00d2250d  41ffd0                  CALL R8
00d22510  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d22515  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d2251d  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d22525  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00d2252d  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d22535  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00d2253d  4c8b8c2468010000        MOV R9,qword ptr [RSP + 0x168]
00d22545  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d2254d  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00d22555  4881c478040000          ADD RSP,0x478
00d2255c  5d                      POP RBP
00d2255d  c3                      RET
00d2255e  488d155b685701          LEA RDX,[0x2298dc0]
00d22565  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00d2256d  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d22576  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d2257f  488dbc2488040000        LEA RDI,[RSP + 0x488]
00d22587  488d7fd0                LEA RDI,[RDI + -0x30]
00d2258b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d22590  488d6c24f0              LEA RBP,[RSP + -0x10]
00d22595  e8f61d75ff              CALL 0x00474390
00d2259a  488b6d00                MOV RBP,qword ptr [RBP]
00d2259e  440f11bc24d8040000      MOVUPS xmmword ptr [RSP + 0x4d8],XMM15
00d225a7  440f11bc24e8040000      MOVUPS xmmword ptr [RSP + 0x4e8],XMM15
00d225b0  440f11bc24f8040000      MOVUPS xmmword ptr [RSP + 0x4f8],XMM15
00d225b9  440f11bc2408050000      MOVUPS xmmword ptr [RSP + 0x508],XMM15
00d225c2  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00d225cb  440f11bc2420050000      MOVUPS xmmword ptr [RSP + 0x520],XMM15
00d225d4  440f11bc2430050000      MOVUPS xmmword ptr [RSP + 0x530],XMM15
00d225dd  488d15dc675701          LEA RDX,[0x2298dc0]
00d225e4  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d225ec  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d225f5  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d225fe  440f11bc2450050000      MOVUPS xmmword ptr [RSP + 0x550],XMM15
00d22607  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d22610  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00d22618  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d22620  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d22628  4c8b8c2468010000        MOV R9,qword ptr [RSP + 0x168]
00d22630  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00d22638  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d22640  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d22648  4c8b942470010000        MOV R10,qword ptr [RSP + 0x170]
00d22650  4531db                  XOR R11D,R11D
00d22653  4881c478040000          ADD RSP,0x478
00d2265a  5d                      POP RBP
00d2265b  c3                      RET
00d226b3  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d226bb  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00d226c3  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00d226cb  4889bc24f8000000        MOV qword ptr [RSP + 0xf8],RDI
00d226d3  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d226db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d226e0  e8fbf674ff              CALL 0x00471de0
00d226e5  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d226ed  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d226f5  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d226fd  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00d22705  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00d2270d  e92ee8ffff              JMP 0x00d20f40
