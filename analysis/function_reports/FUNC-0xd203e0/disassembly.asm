// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportUse
// function_id: FUNC-0xd203e0
// entry: 0xd203e0  body_end(excl): 0xd20f24
// instructions: 512

00d203e0  4c8da42430ffffff        LEA R12,[RSP + -0xd0]
00d203e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d203ec  0f86090b0000            JBE 0x00d20efb
00d203f2  55                      PUSH RBP
00d203f3  4889e5                  MOV RBP,RSP
00d203f6  4881ec48010000          SUB RSP,0x148
00d203fd  66440fd6bc2440010000    MOVQ qword ptr [RSP + 0x140],XMM15
00d20407  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00d2040f  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00d20417  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2041c  48c784242001000000000000  MOV qword ptr [RSP + 0x120],0x0
00d20428  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d20431  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d2043a  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d20443  488d0556f52e00          LEA RAX,[0x100f9a0]
00d2044a  e8311f6fff              CALL 0x00412380
00d2044f  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d20457  48c7400800000000        MOV qword ptr [RAX + 0x8],0x0
00d2045f  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00d20467  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00d2046f  e82c9cffff              CALL 0x00d1a0a0
00d20474  84c0                    TEST AL,AL
00d20476  0f85dc090000            JNZ 0x00d20e58
00d2047c  0f1f4000                NOP dword ptr [RAX]
00d20480  e81be1ffff              CALL 0x00d1e5a0
00d20485  4889d9                  MOV RCX,RBX
00d20488  488d3d9f603e00          LEA RDI,[0x110652e]
00d2048f  be16000000              MOV ESI,0x16
00d20494  4889c3                  MOV RBX,RAX
00d20497  31c0                    XOR EAX,EAX
00d20499  e8e28f73ff              CALL 0x00459480
00d2049e  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d204a6  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d204ab  488d056e803400          LEA RAX,[0x1068520]
00d204b2  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d204ba  e801f66eff              CALL 0x0040fac0
00d204bf  4889c3                  MOV RBX,RAX
00d204c2  488d0557803400          LEA RAX,[0x1068520]
00d204c9  e8921780ff              CALL 0x00521c60
00d204ce  4885ff                  TEST RDI,RDI
00d204d1  0f848a010000            JZ 0x00d20661
00d204d7  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d204df  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d204e4  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d204e8  4889f0                  MOV RAX,RSI
00d204eb  ffd1                    CALL RCX
00d204ed  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d204f5  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d204fa  488d057fef2200          LEA RAX,[0xf4f480]
00d20501  e87a1e6fff              CALL 0x00412380
00d20506  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d2050e  488d0dab9f2100          LEA RCX,[0xf3a4c0]
00d20515  488908                  MOV qword ptr [RAX],RCX
00d20518  488d15713cdd00          LEA RDX,[0x1af4190]
00d2051f  48895008                MOV qword ptr [RAX + 0x8],RDX
00d20523  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d20528  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d20530  e8ebf76eff              CALL 0x0040fd20
00d20535  488d0d849f2100          LEA RCX,[0xf3a4c0]
00d2053c  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d20544  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d20548  833d9190570100          CMP dword ptr [0x022995e0],0x0
00d2054f  7410                    JZ 0x00d20561
00d20551  e86a3775ff              CALL 0x00473cc0
00d20556  498903                  MOV qword ptr [R11],RAX
00d20559  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d2055d  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d20561  48894218                MOV qword ptr [RDX + 0x18],RAX
00d20565  488d05b47f3400          LEA RAX,[0x1068520]
00d2056c  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d20574  e847f56eff              CALL 0x0040fac0
00d20579  488d0da07f3400          LEA RCX,[0x1068520]
00d20580  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d20588  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d2058c  833d4d90570100          CMP dword ptr [0x022995e0],0x0
00d20593  7410                    JZ 0x00d205a5
00d20595  e8263775ff              CALL 0x00473cc0
00d2059a  498903                  MOV qword ptr [R11],RAX
00d2059d  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d205a1  4d894308                MOV qword ptr [R11 + 0x8],R8
00d205a5  48894228                MOV qword ptr [RDX + 0x28],RAX
00d205a9  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00d205b1  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00d205b9  4889d1                  MOV RCX,RDX
00d205bc  bf03000000              MOV EDI,0x3
00d205c1  4889fe                  MOV RSI,RDI
00d205c4  e8d7b8ffff              CALL 0x00d1bea0
00d205c9  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d205ce  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d205d6  488d0d42e23e00          LEA RCX,[0x110e81f]
00d205dd  bf1c000000              MOV EDI,0x1c
00d205e2  e8596cd3ff              CALL 0x00a57240
00d205e7  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d205ef  4c8b02                  MOV R8,qword ptr [RDX]
00d205f2  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d205f6  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d205fa  4c89842420010000        MOV qword ptr [RSP + 0x120],R8
00d20602  4c898c2428010000        MOV qword ptr [RSP + 0x128],R9
00d2060a  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d20612  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d2061a  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00d20622  48c7442438c8270000      MOV qword ptr [RSP + 0x38],0x27c8
00d2062b  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00d20633  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2063b  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20643  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d2064b  4889de                  MOV RSI,RBX
00d2064e  41b8c8270000            MOV R8D,0x27c8
00d20654  4889d3                  MOV RBX,RDX
00d20657  4881c448010000          ADD RSP,0x148
00d2065e  5d                      POP RBP
00d2065f  90                      NOP
00d20660  c3                      RET
00d20661  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d20666  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d2066b  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d20673  488d050bbc3d00          LEA RAX,[0x10fc285]
00d2067a  bb0e000000              MOV EBX,0xe
00d2067f  90                      NOP
00d20680  e89bd6ffff              CALL 0x00d1dd20
00d20685  488d1d34875701          LEA RBX,[0x2298dc0]
00d2068c  4889c1                  MOV RCX,RAX
00d2068f  488d051a01de00          LEA RAX,[0x1b007b0]
00d20696  e8c5e381ff              CALL 0x0053ea60
00d2069b  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d206a3  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d206a8  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d206b0  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d206b5  488d353b983c00          LEA RSI,[0x10e9ef7]
00d206bc  41b804000000            MOV R8D,0x4
00d206c2  e8797bfeff              CALL 0x00d08240
00d206c7  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d206cf  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d206d4  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d206d9  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d206e1  e8daf66eff              CALL 0x0040fdc0
00d206e6  488d1df38c2000          LEA RBX,[0xf293e0]
00d206ed  4889c1                  MOV RCX,RAX
00d206f0  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d206f8  e8837efeff              CALL 0x00d08580
00d206fd  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d20705  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d20709  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d2070d  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d20715  90                      NOP
00d20716  90                      NOP
00d20717  bb05000000              MOV EBX,0x5
00d2071c  488d05afeb3c00          LEA RAX,[0x10ef2d2]
00d20723  e8d80ba2ff              CALL 0x00741300
00d20728  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d20730  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d20735  488d05c4d02200          LEA RAX,[0xf4d800]
00d2073c  0f1f4000                NOP dword ptr [RAX]
00d20740  e83b1c6fff              CALL 0x00412380
00d20745  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d2074d  48c740081c000000        MOV qword ptr [RAX + 0x8],0x1c
00d20755  488d0da7e03e00          LEA RCX,[0x110e803]
00d2075c  488908                  MOV qword ptr [RAX],RCX
00d2075f  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d20767  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d2076f  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d20774  488d05e5813100          LEA RAX,[0x1038960]
00d2077b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d20780  e8db766fff              CALL 0x00417e60
00d20785  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2078d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d20795  833d448e570100          CMP dword ptr [0x022995e0],0x0
00d2079c  750a                    JNZ 0x00d207a8
00d2079e  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d207a6  eb17                    JMP 0x00d207bf
00d207a8  e8133575ff              CALL 0x00473cc0
00d207ad  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d207b5  49890b                  MOV qword ptr [R11],RCX
00d207b8  488b10                  MOV RDX,qword ptr [RAX]
00d207bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00d207bf  488908                  MOV qword ptr [RAX],RCX
00d207c2  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d207ca  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d207ce  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d207d2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d207da  90                      NOP
00d207db  90                      NOP
00d207dc  488d05ba933d00          LEA RAX,[0x10f9b9d]
00d207e3  bb0c000000              MOV EBX,0xc
00d207e8  e8130ba2ff              CALL 0x00741300
00d207ed  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d207f5  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d207fa  488d05ffcf2200          LEA RAX,[0xf4d800]
00d20801  e87a1b6fff              CALL 0x00412380
00d20806  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2080e  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d20816  488d0d6bd93d00          LEA RCX,[0x10fe188]
00d2081d  488908                  MOV qword ptr [RAX],RCX
00d20820  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d20828  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d20830  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d20835  488d0524813100          LEA RAX,[0x1038960]
00d2083c  0f1f4000                NOP dword ptr [RAX]
00d20840  e81b766fff              CALL 0x00417e60
00d20845  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2084d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d20855  833d848d570100          CMP dword ptr [0x022995e0],0x0
00d2085c  750a                    JNZ 0x00d20868
00d2085e  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d20866  eb17                    JMP 0x00d2087f
00d20868  e8533475ff              CALL 0x00473cc0
00d2086d  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d20875  49890b                  MOV qword ptr [R11],RCX
00d20878  488b10                  MOV RDX,qword ptr [RAX]
00d2087b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2087f  488908                  MOV qword ptr [RAX],RCX
00d20882  488b0d471e5201          MOV RCX,qword ptr [0x022426d0]
00d20889  488b15481e5201          MOV RDX,qword ptr [0x022426d8]
00d20890  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d20898  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d2089c  833d3d8d570100          CMP dword ptr [0x022995e0],0x0
00d208a3  7410                    JZ 0x00d208b5
00d208a5  e8163475ff              CALL 0x00473cc0
00d208aa  498913                  MOV qword ptr [R11],RDX
00d208ad  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d208b1  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d208b5  48895360                MOV qword ptr [RBX + 0x60],RDX
00d208b9  90                      NOP
00d208ba  48c7437801000000        MOV qword ptr [RBX + 0x78],0x1
00d208c2  48c78424b000000000000000  MOV qword ptr [RSP + 0xb0],0x0
00d208ce  488d050b972b00          LEA RAX,[0xfd9fe0]
00d208d5  e8a61a6fff              CALL 0x00412380
00d208da  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d208e2  488d0dd74e0000          LEA RCX,[0xd257c0]
00d208e9  488908                  MOV qword ptr [RAX],RCX
00d208ec  488d050d282d00          LEA RAX,[0xff3100]
00d208f3  e8881a6fff              CALL 0x00412380
00d208f8  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d208fd  48894808                MOV qword ptr [RAX + 0x8],RCX
00d20901  833dd88c570100          CMP dword ptr [0x022995e0],0x0
00d20908  750a                    JNZ 0x00d20914
00d2090a  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d20912  eb10                    JMP 0x00d20924
00d20914  e8873375ff              CALL 0x00473ca0
00d20919  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d20921  498913                  MOV qword ptr [R11],RDX
00d20924  488910                  MOV qword ptr [RAX],RDX
00d20927  48c740180e000000        MOV qword ptr [RAX + 0x18],0xe
00d2092f  488d154fb93d00          LEA RDX,[0x10fc285]
00d20936  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2093a  833d9f8c570100          CMP dword ptr [0x022995e0],0x0
00d20941  750a                    JNZ 0x00d2094d
00d20943  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2094b  eb18                    JMP 0x00d20965
00d2094d  e86e3375ff              CALL 0x00473cc0
00d20952  498903                  MOV qword ptr [R11],RAX
00d20955  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2095d  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d20961  4d894308                MOV qword ptr [R11 + 0x8],R8
00d20965  48894208                MOV qword ptr [RDX + 0x8],RAX
00d20969  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d20971  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d20979  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d20980  4c8d4301                LEA R8,[RBX + 0x1]
00d20984  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d2098b  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d20992  4c39c1                  CMP RCX,R8
00d20995  7321                    JNC 0x00d209b8
00d20997  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2099c  4c89c3                  MOV RBX,R8
00d2099f  bf01000000              MOV EDI,0x1
00d209a4  488d35753e2600          LEA RSI,[0xf84820]
00d209ab  e8304d73ff              CALL 0x004556e0
00d209b0  4989d8                  MOV R8,RBX
00d209b3  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d209b8  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d209c0  4c89442470              MOV qword ptr [RSP + 0x70],R8
00d209c5  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d209ca  4889da                  MOV RDX,RBX
00d209cd  4829cb                  SUB RBX,RCX
00d209d0  4929d0                  SUB R8,RDX
00d209d3  48c1e203                SHL RDX,0x3
00d209d7  48c1fb3f                SAR RBX,0x3f
00d209db  4821da                  AND RDX,RBX
00d209de  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d209e2  488dbc24b0000000        LEA RDI,[RSP + 0xb0]
00d209ea  be01000000              MOV ESI,0x1
00d209ef  488d052a3e2600          LEA RAX,[0xf84820]
00d209f6  4c89c1                  MOV RCX,R8
00d209f9  e862826fff              CALL 0x00418c60
00d209fe  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d20a03  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d20a0b  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d20a12  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d20a17  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d20a1e  833dbb8b570100          CMP dword ptr [0x022995e0],0x0
00d20a25  750a                    JNZ 0x00d20a31
00d20a27  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d20a2f  eb1b                    JMP 0x00d20a4c
00d20a31  e88a3275ff              CALL 0x00473cc0
00d20a36  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d20a3e  49890b                  MOV qword ptr [R11],RCX
00d20a41  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d20a48  49895308                MOV qword ptr [R11 + 0x8],RDX
00d20a4c  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d20a53  e8089bfeff              CALL 0x00d0a560
00d20a58  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d20a60  4885ff                  TEST RDI,RDI
00d20a63  0f84c9010000            JZ 0x00d20c32
00d20a69  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d20a6e  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d20a76  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d20a7a  4889f0                  MOV RAX,RSI
00d20a7d  ffd1                    CALL RCX
00d20a7f  488d0d02d43d00          LEA RCX,[0x10fde88]
00d20a86  bf10000000              MOV EDI,0x10
00d20a8b  e870477fff              CALL 0x00515200
00d20a90  4885c0                  TEST RAX,RAX
00d20a93  0f8def000000            JGE 0x00d20b88
00d20a99  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d20a9e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d20aa2  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d20aaa  ffd2                    CALL RDX
00d20aac  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d20ab4  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d20ab9  488d05c0e92200          LEA RAX,[0xf4f480]
00d20ac0  e8bb186fff              CALL 0x00412380
00d20ac5  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d20acd  488d0dec992100          LEA RCX,[0xf3a4c0]
00d20ad4  488908                  MOV qword ptr [RAX],RCX
00d20ad7  488d15c236dd00          LEA RDX,[0x1af41a0]
00d20ade  48895008                MOV qword ptr [RAX + 0x8],RDX
00d20ae2  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d20ae7  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d20aef  e82cf26eff              CALL 0x0040fd20
00d20af4  488d0dc5992100          LEA RCX,[0xf3a4c0]
00d20afb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d20b03  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d20b07  833dd28a570100          CMP dword ptr [0x022995e0],0x0
00d20b0e  7410                    JZ 0x00d20b20
00d20b10  e8ab3175ff              CALL 0x00473cc0
00d20b15  498903                  MOV qword ptr [R11],RAX
00d20b18  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d20b1c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d20b20  48894218                MOV qword ptr [RDX + 0x18],RAX
00d20b24  488d05f5793400          LEA RAX,[0x1068520]
00d20b2b  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d20b33  e888ef6eff              CALL 0x0040fac0
00d20b38  488d0de1793400          LEA RCX,[0x1068520]
00d20b3f  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d20b47  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d20b4b  833d8e8a570100          CMP dword ptr [0x022995e0],0x0
00d20b52  7410                    JZ 0x00d20b64
00d20b54  e8673175ff              CALL 0x00473cc0
00d20b59  498903                  MOV qword ptr [R11],RAX
00d20b5c  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d20b60  4d894308                MOV qword ptr [R11 + 0x8],R8
00d20b64  48894228                MOV qword ptr [RDX + 0x28],RAX
00d20b68  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00d20b70  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00d20b78  4889d1                  MOV RCX,RDX
00d20b7b  bf03000000              MOV EDI,0x3
00d20b80  4889fe                  MOV RSI,RDI
00d20b83  e818b3ffff              CALL 0x00d1bea0
00d20b88  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d20b8d  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d20b95  488d0dc9043e00          LEA RCX,[0x1101065]
00d20b9c  bf12000000              MOV EDI,0x12
00d20ba1  e89a66d3ff              CALL 0x00a57240
00d20ba6  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d20bae  488b32                  MOV RSI,qword ptr [RDX]
00d20bb1  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d20bb5  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d20bb9  4889b42420010000        MOV qword ptr [RSP + 0x120],RSI
00d20bc1  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00d20bc9  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d20bd1  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d20bd9  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00d20be1  48c7442438c9270000      MOV qword ptr [RSP + 0x38],0x27c9
00d20bea  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d20bef  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d20bf7  488b32                  MOV RSI,qword ptr [RDX]
00d20bfa  ffd6                    CALL RSI
00d20bfc  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d20c01  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00d20c09  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d20c11  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00d20c19  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20c21  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d20c29  4881c448010000          ADD RSP,0x148
00d20c30  5d                      POP RBP
00d20c31  c3                      RET
00d20c32  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d20c37  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d20c3c  488d3ddd5b1f00          LEA RDI,[0xf16820]
00d20c43  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d20c4b  e8b0a77fff              CALL 0x0051b400
00d20c50  4885c0                  TEST RAX,RAX
00d20c53  0f847a010000            JZ 0x00d20dd3
00d20c59  488d05c0b62200          LEA RAX,[0xf4c320]
00d20c60  e81b176fff              CALL 0x00412380
00d20c65  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d20c6d  488d0d4c982100          LEA RCX,[0xf3a4c0]
00d20c74  488908                  MOV qword ptr [RAX],RCX
00d20c77  488d153235dd00          LEA RDX,[0x1af41b0]
00d20c7e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d20c82  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d20c87  31c0                    XOR EAX,EAX
00d20c89  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d20c8e  e86d8b73ff              CALL 0x00459800
00d20c93  e888f06eff              CALL 0x0040fd20
00d20c98  488d0d21982100          LEA RCX,[0xf3a4c0]
00d20c9f  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d20ca7  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d20cab  833d2e89570100          CMP dword ptr [0x022995e0],0x0
00d20cb2  7410                    JZ 0x00d20cc4
00d20cb4  e8073075ff              CALL 0x00473cc0
00d20cb9  498903                  MOV qword ptr [R11],RAX
00d20cbc  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d20cc0  4d894308                MOV qword ptr [R11 + 0x8],R8
00d20cc4  48894218                MOV qword ptr [RDX + 0x18],RAX
00d20cc8  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00d20cd0  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00d20cd8  4889d1                  MOV RCX,RDX
00d20cdb  bf02000000              MOV EDI,0x2
00d20ce0  4889fe                  MOV RSI,RDI
00d20ce3  e8b8b1ffff              CALL 0x00d1bea0
00d20ce8  e83375d3ff              CALL 0x00a58220
00d20ced  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d20cf5  488d05844e2e00          LEA RAX,[0x1005b80]
00d20cfc  0f1f4000                NOP dword ptr [RAX]
00d20d00  e87b166fff              CALL 0x00412380
00d20d05  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d20d0d  488d1553503f00          LEA RDX,[0x1115d67]
00d20d14  488910                  MOV qword ptr [RAX],RDX
00d20d17  833dc288570100          CMP dword ptr [0x022995e0],0x0
00d20d1e  6690                    NOP
00d20d20  750a                    JNZ 0x00d20d2c
00d20d22  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d20d2a  eb10                    JMP 0x00d20d3c
00d20d2c  e86f2f75ff              CALL 0x00473ca0
00d20d31  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d20d39  49890b                  MOV qword ptr [R11],RCX
00d20d3c  48894810                MOV qword ptr [RAX + 0x10],RCX
00d20d40  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d20d48  488b19                  MOV RBX,qword ptr [RCX]
00d20d4b  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d20d4f  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00d20d53  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d20d5b  4889b42428010000        MOV qword ptr [RSP + 0x128],RSI
00d20d63  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d20d6b  488d0dae57dd00          LEA RCX,[0x1af6520]
00d20d72  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00d20d7a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d20d82  48c7442438ca270000      MOV qword ptr [RSP + 0x38],0x27ca
00d20d8b  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d20d90  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d20d98  488b02                  MOV RAX,qword ptr [RDX]
00d20d9b  ffd0                    CALL RAX
00d20d9d  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d20da2  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00d20daa  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00d20db2  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d20dba  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20dc2  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d20dca  4881c448010000          ADD RSP,0x148
00d20dd1  5d                      POP RBP
00d20dd2  c3                      RET
00d20dd3  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d20ddb  488b08                  MOV RCX,qword ptr [RAX]
00d20dde  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d20de2  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00d20de6  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d20dee  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00d20df6  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d20dfe  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d20e07  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d20e10  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d20e15  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d20e1d  488b02                  MOV RAX,qword ptr [RDX]
00d20e20  ffd0                    CALL RAX
00d20e22  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d20e27  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00d20e2f  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d20e37  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00d20e3f  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20e47  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d20e4f  4881c448010000          ADD RSP,0x148
00d20e56  5d                      POP RBP
00d20e57  c3                      RET
00d20e58  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d20e60  4c8b0a                  MOV R9,qword ptr [RDX]
00d20e63  4c8b5208                MOV R10,qword ptr [RDX + 0x8]
00d20e67  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d20e6b  4c898c2420010000        MOV qword ptr [RSP + 0x120],R9
00d20e73  4c89942428010000        MOV qword ptr [RSP + 0x128],R10
00d20e7b  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d20e83  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d20e8c  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d20e95  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d20e9d  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20ea5  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d20ead  31ff                    XOR EDI,EDI
00d20eaf  31f6                    XOR ESI,ESI
00d20eb1  4531c0                  XOR R8D,R8D
00d20eb4  4881c448010000          ADD RSP,0x148
00d20ebb  5d                      POP RBP
00d20ebc  c3                      RET
00d20efb  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d20f00  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d20f05  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d20f0a  e8d10e75ff              CALL 0x00471de0
00d20f0f  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d20f14  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d20f19  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d20f1e  6690                    NOP
00d20f20  e9bbf4ffff              JMP 0x00d203e0
