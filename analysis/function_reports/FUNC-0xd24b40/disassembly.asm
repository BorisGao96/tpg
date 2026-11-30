// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportAgentBehavior
// function_id: FUNC-0xd24b40
// entry: 0xd24b40  body_end(excl): 0xd257b7
// instructions: 540

00d24b40  4c8da424c0fcffff        LEA R12,[RSP + -0x340]
00d24b48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d24b4c  0f860c0c0000            JBE 0x00d2575e
00d24b52  55                      PUSH RBP
00d24b53  4889e5                  MOV RBP,RSP
00d24b56  4881ecb8030000          SUB RSP,0x3b8
00d24b5d  66440fd6bc24b0030000    MOVQ qword ptr [RSP + 0x3b0],XMM15
00d24b67  4c898c2410040000        MOV qword ptr [RSP + 0x410],R9
00d24b6f  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00d24b77  48898c24f0030000        MOV qword ptr [RSP + 0x3f0],RCX
00d24b7f  48899c24e8030000        MOV qword ptr [RSP + 0x3e8],RBX
00d24b87  4c89942418040000        MOV qword ptr [RSP + 0x418],R10
00d24b8f  4c89842408040000        MOV qword ptr [RSP + 0x408],R8
00d24b97  4889b42400040000        MOV qword ptr [RSP + 0x400],RSI
00d24b9f  4889bc24f8030000        MOV qword ptr [RSP + 0x3f8],RDI
00d24ba7  c68424b700000000        MOV byte ptr [RSP + 0xb7],0x0
00d24baf  48c784240801000000000000  MOV qword ptr [RSP + 0x108],0x0
00d24bbb  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d24bc4  4889d8                  MOV RAX,RBX
00d24bc7  4889cb                  MOV RBX,RCX
00d24bca  e81160ffff              CALL 0x00d1abe0
00d24bcf  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00d24bd8  488dbc2430030000        LEA RDI,[RSP + 0x330]
00d24be0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d24be5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d24bea  e893f774ff              CALL 0x00474382
00d24bef  488b6d00                MOV RBP,qword ptr [RBP]
00d24bf3  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00d24bfb  4889c7                  MOV RDI,RAX
00d24bfe  4889de                  MOV RSI,RBX
00d24c01  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00d24c09  488b9c24e8030000        MOV RBX,qword ptr [RSP + 0x3e8]
00d24c11  e80a9bffff              CALL 0x00d1e720
00d24c16  488b0c24                MOV RCX,qword ptr [RSP]
00d24c1a  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00d24c22  488dbc2430030000        LEA RDI,[RSP + 0x330]
00d24c2a  488d742408              LEA RSI,[RSP + 0x8]
00d24c2f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d24c38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d24c40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d24c45  488d6c24f0              LEA RBP,[RSP + -0x10]
00d24c4a  e881fa74ff              CALL 0x004746d0
00d24c4f  488b6d00                MOV RBP,qword ptr [RBP]
00d24c53  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d24c5b  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00d24c63  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00d24c6b  488db42430030000        LEA RSI,[RSP + 0x330]
00d24c73  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d24c7c  0f1f4000                NOP dword ptr [RAX]
00d24c80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d24c85  488d6c24f0              LEA RBP,[RSP + -0x10]
00d24c8a  e841fa74ff              CALL 0x004746d0
00d24c8f  488b6d00                MOV RBP,qword ptr [RBP]
00d24c93  4885c0                  TEST RAX,RAX
00d24c96  7551                    JNZ 0x00d24ce9
00d24c98  488dbc24d0010000        LEA RDI,[RSP + 0x1d0]
00d24ca0  488db424c0020000        LEA RSI,[RSP + 0x2c0]
00d24ca8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d24cad  488d6c24f0              LEA RBP,[RSP + -0x10]
00d24cb2  e835fa74ff              CALL 0x004746ec
00d24cb7  488b6d00                MOV RBP,qword ptr [RBP]
00d24cbb  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00d24cc3  4885d2                  TEST RDX,RDX
00d24cc6  7417                    JZ 0x00d24cdf
00d24cc8  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00d24cd0  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d24cd8  31c0                    XOR EAX,EAX
00d24cda  e9fa090000              JMP 0x00d256d9
00d24cdf  b801000000              MOV EAX,0x1
00d24ce4  e9b7090000              JMP 0x00d256a0
00d24ce9  488b8424e8030000        MOV RAX,qword ptr [RSP + 0x3e8]
00d24cf1  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d24cf9  e8222dffff              CALL 0x00d17a20
00d24cfe  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d24d06  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d24d0e  488b8424e8030000        MOV RAX,qword ptr [RSP + 0x3e8]
00d24d16  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d24d1e  6690                    NOP
00d24d20  e8fb29ffff              CALL 0x00d17720
00d24d25  488dbc2430020000        LEA RDI,[RSP + 0x230]
00d24d2d  488d359c2fde00          LEA RSI,[0x1b07cd0]
00d24d34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d24d3d  0f1f00                  NOP dword ptr [RAX]
00d24d40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d24d45  488d6c24f0              LEA RBP,[RSP + -0x10]
00d24d4a  e88ff974ff              CALL 0x004746de
00d24d4f  488b6d00                MOV RBP,qword ptr [RBP]
00d24d53  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d24d5b  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00d24d63  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d24d6b  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00d24d73  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00d24d7b  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d24d83  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00d24d8b  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00d24d93  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00d24d9b  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00d24da3  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00d24dab  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d24db3  488b8c2400040000        MOV RCX,qword ptr [RSP + 0x400]
00d24dbb  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00d24dc3  488b8c2408040000        MOV RCX,qword ptr [RSP + 0x408]
00d24dcb  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00d24dd3  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00d24ddb  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d24de3  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00d24deb  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00d24df3  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00d24dfb  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00d24e03  488d0516363400          LEA RAX,[0x1068420]
00d24e0a  488d9c2430020000        LEA RBX,[RSP + 0x230]
00d24e12  e8a9ac6eff              CALL 0x0040fac0
00d24e17  4889c3                  MOV RBX,RAX
00d24e1a  488d05ff353400          LEA RAX,[0x1068420]
00d24e21  e83ace7fff              CALL 0x00521c60
00d24e26  4885ff                  TEST RDI,RDI
00d24e29  0f84fd000000            JZ 0x00d24f2c
00d24e2f  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00d24e37  4889bc24e8000000        MOV qword ptr [RSP + 0xe8],RDI
00d24e3f  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d24e43  4889f0                  MOV RAX,RSI
00d24e46  ffd1                    CALL RCX
00d24e48  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d24e50  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d24e58  488d05c1742200          LEA RAX,[0xf4c320]
00d24e5f  90                      NOP
00d24e60  e81bd56eff              CALL 0x00412380
00d24e65  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00d24e6d  488d0d4c562100          LEA RCX,[0xf3a4c0]
00d24e74  488908                  MOV qword ptr [RAX],RCX
00d24e77  488d1532f4dc00          LEA RDX,[0x1af42b0]
00d24e7e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d24e82  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d24e8a  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d24e92  e889ae6eff              CALL 0x0040fd20
00d24e97  488d0d22562100          LEA RCX,[0xf3a4c0]
00d24e9e  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00d24ea6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d24eaa  833d2f47570100          CMP dword ptr [0x022995e0],0x0
00d24eb1  7410                    JZ 0x00d24ec3
00d24eb3  e808ee74ff              CALL 0x00473cc0
00d24eb8  498903                  MOV qword ptr [R11],RAX
00d24ebb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d24ebf  4d894308                MOV qword ptr [R11 + 0x8],R8
00d24ec3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d24ec7  488b8424e8030000        MOV RAX,qword ptr [RSP + 0x3e8]
00d24ecf  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d24ed7  4889d1                  MOV RCX,RDX
00d24eda  bf02000000              MOV EDI,0x2
00d24edf  4889fe                  MOV RSI,RDI
00d24ee2  e8b96fffff              CALL 0x00d1bea0
00d24ee7  48c784240801000000000000  MOV qword ptr [RSP + 0x108],0x0
00d24ef3  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d24efb  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00d24f03  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00d24f0b  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00d24f13  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d24f1b  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d24f23  4881c4b8030000          ADD RSP,0x3b8
00d24f2a  5d                      POP RBP
00d24f2b  c3                      RET
00d24f2c  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d24f34  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00d24f3c  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00d24f44  e85796ffff              CALL 0x00d1e5a0
00d24f49  4889d9                  MOV RCX,RBX
00d24f4c  488d3d40393f00          LEA RDI,[0x1118893]
00d24f53  be23000000              MOV ESI,0x23
00d24f58  4889c3                  MOV RBX,RAX
00d24f5b  31c0                    XOR EAX,EAX
00d24f5d  0f1f00                  NOP dword ptr [RAX]
00d24f60  e81b4573ff              CALL 0x00459480
00d24f65  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d24f6d  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00d24f75  488d057f013e00          LEA RAX,[0x11050fb]
00d24f7c  bb15000000              MOV EBX,0x15
00d24f81  e89a8dffff              CALL 0x00d1dd20
00d24f86  488d1d333e5701          LEA RBX,[0x2298dc0]
00d24f8d  4889c1                  MOV RCX,RAX
00d24f90  488d0519b8dd00          LEA RAX,[0x1b007b0]
00d24f97  e8c49a81ff              CALL 0x0053ea60
00d24f9c  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00d24fa4  c68424b700000001        MOV byte ptr [RSP + 0xb7],0x1
00d24fac  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d24fb4  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00d24fbc  488d35344f3c00          LEA RSI,[0x10e9ef7]
00d24fc3  41b804000000            MOV R8D,0x4
00d24fc9  e87232feff              CALL 0x00d08240
00d24fce  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d24fd6  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d24fda  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d24fde  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d24fe6  90                      NOP
00d24fe7  90                      NOP
00d24fe8  bb0c000000              MOV EBX,0xc
00d24fed  488d05a94b3d00          LEA RAX,[0x10f9b9d]
00d24ff4  e807c3a1ff              CALL 0x00741300
00d24ff9  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d25001  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d25009  488d05f0872200          LEA RAX,[0xf4d800]
00d25010  e86bd36eff              CALL 0x00412380
00d25015  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d2501d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d25025  488d0d5c913d00          LEA RCX,[0x10fe188]
00d2502c  488908                  MOV qword ptr [RAX],RCX
00d2502f  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d25037  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d2503f  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00d25047  488d0512393100          LEA RAX,[0x1038960]
00d2504e  e80d2e6fff              CALL 0x00417e60
00d25053  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2505b  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d25063  833d7645570100          CMP dword ptr [0x022995e0],0x0
00d2506a  750a                    JNZ 0x00d25076
00d2506c  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d25074  eb17                    JMP 0x00d2508d
00d25076  e845ec74ff              CALL 0x00473cc0
00d2507b  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d25083  49890b                  MOV qword ptr [R11],RCX
00d25086  488b10                  MOV RDX,qword ptr [RAX]
00d25089  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2508d  488908                  MOV qword ptr [RAX],RCX
00d25090  488b8424e8030000        MOV RAX,qword ptr [RSP + 0x3e8]
00d25098  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d250a0  e83b5bffff              CALL 0x00d1abe0
00d250a5  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00d250ad  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d250b5  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d250bd  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d250c1  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d250c5  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d250cd  90                      NOP
00d250ce  488d05346d3d00          LEA RAX,[0x10fbe09]
00d250d5  bb0e000000              MOV EBX,0xe
00d250da  e821c2a1ff              CALL 0x00741300
00d250df  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d250e7  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d250ef  488d050a872200          LEA RAX,[0xf4d800]
00d250f6  e885d26eff              CALL 0x00412380
00d250fb  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d25103  48894808                MOV qword ptr [RAX + 0x8],RCX
00d25107  833dd244570100          CMP dword ptr [0x022995e0],0x0
00d2510e  750a                    JNZ 0x00d2511a
00d25110  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d25118  eb10                    JMP 0x00d2512a
00d2511a  e881eb74ff              CALL 0x00473ca0
00d2511f  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d25127  498913                  MOV qword ptr [R11],RDX
00d2512a  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00d25132  488910                  MOV qword ptr [RAX],RDX
00d25135  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00d2513d  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d25145  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00d2514d  488d050c383100          LEA RAX,[0x1038960]
00d25154  e8072d6fff              CALL 0x00417e60
00d25159  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d25161  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d25169  833d7044570100          CMP dword ptr [0x022995e0],0x0
00d25170  750e                    JNZ 0x00d25180
00d25172  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d2517a  eb1b                    JMP 0x00d25197
00d25180  e83beb74ff              CALL 0x00473cc0
00d25185  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d2518d  498913                  MOV qword ptr [R11],RDX
00d25190  488b30                  MOV RSI,qword ptr [RAX]
00d25193  49897308                MOV qword ptr [R11 + 0x8],RSI
00d25197  488910                  MOV qword ptr [RAX],RDX
00d2519a  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d251a2  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d251aa  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d251b2  e809ac6eff              CALL 0x0040fdc0
00d251b7  488d1d22422000          LEA RBX,[0xf293e0]
00d251be  4889c1                  MOV RCX,RAX
00d251c1  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d251c9  e8b233feff              CALL 0x00d08580
00d251ce  488b15fbd45101          MOV RDX,qword ptr [0x022426d0]
00d251d5  488b35fcd45101          MOV RSI,qword ptr [0x022426d8]
00d251dc  48895058                MOV qword ptr [RAX + 0x58],RDX
00d251e0  833df943570100          CMP dword ptr [0x022995e0],0x0
00d251e7  7410                    JZ 0x00d251f9
00d251e9  e8d2ea74ff              CALL 0x00473cc0
00d251ee  498933                  MOV qword ptr [R11],RSI
00d251f1  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d251f5  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d251f9  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d25201  48897060                MOV qword ptr [RAX + 0x60],RSI
00d25205  48c784246001000000000000  MOV qword ptr [RSP + 0x160],0x0
00d25211  488d05c84d2b00          LEA RAX,[0xfd9fe0]
00d25218  e863d16eff              CALL 0x00412380
00d2521d  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d25225  488d0d94050000          LEA RCX,[0xd257c0]
00d2522c  488908                  MOV qword ptr [RAX],RCX
00d2522f  488d05cade2c00          LEA RAX,[0xff3100]
00d25236  e845d16eff              CALL 0x00412380
00d2523b  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d25243  48894808                MOV qword ptr [RAX + 0x8],RCX
00d25247  833d9243570100          CMP dword ptr [0x022995e0],0x0
00d2524e  750a                    JNZ 0x00d2525a
00d25250  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00d25258  eb10                    JMP 0x00d2526a
00d2525a  e841ea74ff              CALL 0x00473ca0
00d2525f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00d25267  498913                  MOV qword ptr [R11],RDX
00d2526a  488910                  MOV qword ptr [RAX],RDX
00d2526d  48c7401815000000        MOV qword ptr [RAX + 0x18],0x15
00d25275  488d157ffe3d00          LEA RDX,[0x11050fb]
00d2527c  48895010                MOV qword ptr [RAX + 0x10],RDX
00d25280  833d5943570100          CMP dword ptr [0x022995e0],0x0
00d25287  750a                    JNZ 0x00d25293
00d25289  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00d25291  eb18                    JMP 0x00d252ab
00d25293  e828ea74ff              CALL 0x00473cc0
00d25298  498903                  MOV qword ptr [R11],RAX
00d2529b  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00d252a3  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d252a7  4d894308                MOV qword ptr [R11 + 0x8],R8
00d252ab  48894208                MOV qword ptr [RDX + 0x8],RAX
00d252af  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d252b7  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d252bf  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d252c6  4c8d4301                LEA R8,[RBX + 0x1]
00d252ca  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d252d1  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d252d8  4c39c1                  CMP RCX,R8
00d252db  7327                    JNC 0x00d25304
00d252dd  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d252e5  4c89c3                  MOV RBX,R8
00d252e8  bf01000000              MOV EDI,0x1
00d252ed  488d352cf52500          LEA RSI,[0xf84820]
00d252f4  e8e70373ff              CALL 0x004556e0
00d252f9  4989d8                  MOV R8,RBX
00d252fc  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d25304  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00d2530c  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00d25314  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00d2531c  4889da                  MOV RDX,RBX
00d2531f  4829cb                  SUB RBX,RCX
00d25322  4929d0                  SUB R8,RDX
00d25325  48c1e203                SHL RDX,0x3
00d25329  48c1fb3f                SAR RBX,0x3f
00d2532d  4821da                  AND RDX,RBX
00d25330  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d25334  488dbc2460010000        LEA RDI,[RSP + 0x160]
00d2533c  be01000000              MOV ESI,0x1
00d25341  488d05d8f42500          LEA RAX,[0xf84820]
00d25348  4c89c1                  MOV RCX,R8
00d2534b  e810396fff              CALL 0x00418c60
00d25350  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d25358  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00d25360  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d25367  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d2536f  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d25376  833d6342570100          CMP dword ptr [0x022995e0],0x0
00d2537d  750a                    JNZ 0x00d25389
00d2537f  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d25387  eb1b                    JMP 0x00d253a4
00d25389  e832e974ff              CALL 0x00473cc0
00d2538e  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d25396  49890b                  MOV qword ptr [R11],RCX
00d25399  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d253a0  49895308                MOV qword ptr [R11 + 0x8],RDX
00d253a4  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d253ab  e8b051feff              CALL 0x00d0a560
00d253b0  4885ff                  TEST RDI,RDI
00d253b3  0f8420010000            JZ 0x00d254d9
00d253b9  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00d253c1  4889bc24e8000000        MOV qword ptr [RSP + 0xe8],RDI
00d253c9  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d253cd  4889f0                  MOV RAX,RSI
00d253d0  ffd1                    CALL RCX
00d253d2  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d253da  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d253e2  488d05376f2200          LEA RAX,[0xf4c320]
00d253e9  e892cf6eff              CALL 0x00412380
00d253ee  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d253f6  488d0dc3502100          LEA RCX,[0xf3a4c0]
00d253fd  488908                  MOV qword ptr [RAX],RCX
00d25400  488d15b9eedc00          LEA RDX,[0x1af42c0]
00d25407  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2540b  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d25413  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d2541b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d25420  e8fba86eff              CALL 0x0040fd20
00d25425  488d0d94502100          LEA RCX,[0xf3a4c0]
00d2542c  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00d25434  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d25438  833da141570100          CMP dword ptr [0x022995e0],0x0
00d2543f  90                      NOP
00d25440  7410                    JZ 0x00d25452
00d25442  e879e874ff              CALL 0x00473cc0
00d25447  498903                  MOV qword ptr [R11],RAX
00d2544a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d2544e  4d894308                MOV qword ptr [R11 + 0x8],R8
00d25452  48894218                MOV qword ptr [RDX + 0x18],RAX
00d25456  488b8424e8030000        MOV RAX,qword ptr [RSP + 0x3e8]
00d2545e  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d25466  4889d1                  MOV RCX,RDX
00d25469  bf02000000              MOV EDI,0x2
00d2546e  4889fe                  MOV RSI,RDI
00d25471  e82a6affff              CALL 0x00d1bea0
00d25476  48c784240801000000000000  MOV qword ptr [RSP + 0x108],0x0
00d25482  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d2548a  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00d25492  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d2549a  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00d254a2  c68424b700000000        MOV byte ptr [RSP + 0xb7],0x0
00d254aa  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00d254b2  4c8b02                  MOV R8,qword ptr [RDX]
00d254b5  41ffd0                  CALL R8
00d254b8  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d254c0  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d254c8  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d254d0  4881c4b8030000          ADD RSP,0x3b8
00d254d7  5d                      POP RBP
00d254d8  c3                      RET
00d254d9  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d254e1  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00d254e9  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00d254f1  488d0568d03100          LEA RAX,[0x1042560]
00d254f8  e883ce6eff              CALL 0x00412380
00d254fd  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00d25505  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2550d  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d25515  488d3dc40d1f00          LEA RDI,[0xf162e0]
00d2551c  4889c6                  MOV RSI,RAX
00d2551f  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d25527  e8d45e7fff              CALL 0x0051b400
00d2552c  4885c0                  TEST RAX,RAX
00d2552f  0f841a010000            JZ 0x00d2564f
00d25535  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d2553d  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d25545  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d25549  4889d8                  MOV RAX,RBX
00d2554c  ffd1                    CALL RCX
00d2554e  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d25556  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d2555e  488d05bb6d2200          LEA RAX,[0xf4c320]
00d25565  e816ce6eff              CALL 0x00412380
00d2556a  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00d25572  488d0d474f2100          LEA RCX,[0xf3a4c0]
00d25579  488908                  MOV qword ptr [RAX],RCX
00d2557c  488d154deddc00          LEA RDX,[0x1af42d0]
00d25583  48895008                MOV qword ptr [RAX + 0x8],RDX
00d25587  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d2558f  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d25597  e884a76eff              CALL 0x0040fd20
00d2559c  488d0d1d4f2100          LEA RCX,[0xf3a4c0]
00d255a3  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00d255ab  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d255af  833d2a40570100          CMP dword ptr [0x022995e0],0x0
00d255b6  7410                    JZ 0x00d255c8
00d255b8  e803e774ff              CALL 0x00473cc0
00d255bd  498903                  MOV qword ptr [R11],RAX
00d255c0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d255c4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d255c8  48894218                MOV qword ptr [RDX + 0x18],RAX
00d255cc  488b8424e8030000        MOV RAX,qword ptr [RSP + 0x3e8]
00d255d4  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d255dc  4889d1                  MOV RCX,RDX
00d255df  bf02000000              MOV EDI,0x2
00d255e4  4889fe                  MOV RSI,RDI
00d255e7  e8b468ffff              CALL 0x00d1bea0
00d255ec  48c784240801000000000000  MOV qword ptr [RSP + 0x108],0x0
00d255f8  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d25600  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00d25608  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d25610  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00d25618  c68424b700000000        MOV byte ptr [RSP + 0xb7],0x0
00d25620  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00d25628  4c8b02                  MOV R8,qword ptr [RDX]
00d2562b  41ffd0                  CALL R8
00d2562e  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d25636  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2563e  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d25646  4881c4b8030000          ADD RSP,0x3b8
00d2564d  5d                      POP RBP
00d2564e  c3                      RET
00d2564f  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d25657  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d2565f  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d25668  c68424b700000000        MOV byte ptr [RSP + 0xb7],0x0
00d25670  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00d25678  488b02                  MOV RAX,qword ptr [RDX]
00d2567b  ffd0                    CALL RAX
00d2567d  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d25685  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2568d  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d25695  4881c4b8030000          ADD RSP,0x3b8
00d2569c  5d                      POP RBP
00d2569d  c3                      RET
00d256a0  84c0                    TEST AL,AL
00d256a2  0f8541f6ffff            JNZ 0x00d24ce9
00d256a8  48c784240801000000000000  MOV qword ptr [RSP + 0x108],0x0
00d256b4  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d256bd  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d256c5  31db                    XOR EBX,EBX
00d256c7  31c9                    XOR ECX,ECX
00d256c9  4881c4b8030000          ADD RSP,0x3b8
00d256d0  5d                      POP RBP
00d256d1  c3                      RET
00d256d2  4883c210                ADD RDX,0x10
00d256d6  48ffc0                  INC RAX
00d256d9  4839f0                  CMP RAX,RSI
00d256dc  7d53                    JGE 0x00d25731
00d256de  48837a080e              CMP qword ptr [RDX + 0x8],0xe
00d256e3  75ed                    JNZ 0x00d256d2
00d256e5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d256ed  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00d256f5  488b02                  MOV RAX,qword ptr [RDX]
00d256f8  488d1d946b3d00          LEA RBX,[0x10fc293]
00d256ff  b90e000000              MOV ECX,0xe
00d25704  e877206eff              CALL 0x00407780
00d25709  84c0                    TEST AL,AL
00d2570b  751a                    JNZ 0x00d25727
00d2570d  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d25715  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00d2571d  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00d25725  ebab                    JMP 0x00d256d2
00d25727  b801000000              MOV EAX,0x1
00d2572c  e96fffffff              JMP 0x00d256a0
00d25731  31c0                    XOR EAX,EAX
00d25733  e968ffffff              JMP 0x00d256a0
00d2575e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d25763  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d25768  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d2576d  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00d25772  4889742440              MOV qword ptr [RSP + 0x40],RSI
00d25777  4c89442448              MOV qword ptr [RSP + 0x48],R8
00d2577c  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00d25781  4c89542458              MOV qword ptr [RSP + 0x58],R10
00d25786  e855c674ff              CALL 0x00471de0
00d2578b  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d25790  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d25795  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d2579a  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d2579f  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d257a4  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d257a9  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00d257ae  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00d257b3  e988f3ffff              JMP 0x00d24b40
