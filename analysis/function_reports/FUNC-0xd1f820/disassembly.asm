// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).PreReportUse
// function_id: FUNC-0xd1f820
// entry: 0xd1f820  body_end(excl): 0xd203c4
// instructions: 523

00d1f820  4c8da42430ffffff        LEA R12,[RSP + -0xd0]
00d1f828  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1f82c  0f86570b0000            JBE 0x00d20389
00d1f832  55                      PUSH RBP
00d1f833  4889e5                  MOV RBP,RSP
00d1f836  4881ec48010000          SUB RSP,0x148
00d1f83d  66440fd6bc2440010000    MOVQ qword ptr [RSP + 0x140],XMM15
00d1f847  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00d1f84f  48899c24f0010000        MOV qword ptr [RSP + 0x1f0],RBX
00d1f857  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d1f85c  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d1f865  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d1f86e  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d1f877  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d1f880  488d05d9fe2e00          LEA RAX,[0x100f760]
00d1f887  e8f42a6fff              CALL 0x00412380
00d1f88c  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d1f894  48c7400800000000        MOV qword ptr [RAX + 0x8],0x0
00d1f89c  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d1f8a4  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d1f8ac  e8efa7ffff              CALL 0x00d1a0a0
00d1f8b1  84c0                    TEST AL,AL
00d1f8b3  0f85130a0000            JNZ 0x00d202cc
00d1f8b9  e8e2ecffff              CALL 0x00d1e5a0
00d1f8be  4889d9                  MOV RCX,RBX
00d1f8c1  488d3d55c13e00          LEA RDI,[0x110ba1d]
00d1f8c8  be1a000000              MOV ESI,0x1a
00d1f8cd  4889c3                  MOV RBX,RAX
00d1f8d0  31c0                    XOR EAX,EAX
00d1f8d2  e8a99b73ff              CALL 0x00459480
00d1f8d7  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d1f8df  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d1f8e4  488d0535e43700          LEA RAX,[0x109dd20]
00d1f8eb  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d1f8f3  e8c8016fff              CALL 0x0040fac0
00d1f8f8  4889c3                  MOV RBX,RAX
00d1f8fb  488d051ee43700          LEA RAX,[0x109dd20]
00d1f902  e8592380ff              CALL 0x00521c60
00d1f907  4885ff                  TEST RDI,RDI
00d1f90a  0f84a2010000            JZ 0x00d1fab2
00d1f910  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d1f915  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d1f91d  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d1f921  4889f0                  MOV RAX,RSI
00d1f924  ffd1                    CALL RCX
00d1f926  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d1f92e  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d1f933  488d0546fb2200          LEA RAX,[0xf4f480]
00d1f93a  e8412a6fff              CALL 0x00412380
00d1f93f  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d1f947  488d0d72ab2100          LEA RCX,[0xf3a4c0]
00d1f94e  488908                  MOV qword ptr [RAX],RCX
00d1f951  488d150848dd00          LEA RDX,[0x1af4160]
00d1f958  48895008                MOV qword ptr [RAX + 0x8],RDX
00d1f95c  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d1f961  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d1f969  e8b2036fff              CALL 0x0040fd20
00d1f96e  488d0d4bab2100          LEA RCX,[0xf3a4c0]
00d1f975  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d1f97d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d1f981  833d589c570100          CMP dword ptr [0x022995e0],0x0
00d1f988  7410                    JZ 0x00d1f99a
00d1f98a  e8314375ff              CALL 0x00473cc0
00d1f98f  498903                  MOV qword ptr [R11],RAX
00d1f992  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d1f996  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d1f99a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d1f99e  488d057be33700          LEA RAX,[0x109dd20]
00d1f9a5  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d1f9ad  e80e016fff              CALL 0x0040fac0
00d1f9b2  488d0d67e33700          LEA RCX,[0x109dd20]
00d1f9b9  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d1f9c1  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d1f9c5  833d149c570100          CMP dword ptr [0x022995e0],0x0
00d1f9cc  7410                    JZ 0x00d1f9de
00d1f9ce  e8ed4275ff              CALL 0x00473cc0
00d1f9d3  498903                  MOV qword ptr [R11],RAX
00d1f9d6  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d1f9da  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1f9de  48894228                MOV qword ptr [RDX + 0x28],RAX
00d1f9e2  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d1f9ea  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d1f9f2  4889d1                  MOV RCX,RDX
00d1f9f5  bf03000000              MOV EDI,0x3
00d1f9fa  4889fe                  MOV RSI,RDI
00d1f9fd  0f1f00                  NOP dword ptr [RAX]
00d1fa00  e89bc4ffff              CALL 0x00d1bea0
00d1fa05  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d1fa0a  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d1fa12  488d0d8c463f00          LEA RCX,[0x11140a5]
00d1fa19  bf20000000              MOV EDI,0x20
00d1fa1e  6690                    NOP
00d1fa20  e81b78d3ff              CALL 0x00a57240
00d1fa25  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d1fa2d  4c8b02                  MOV R8,qword ptr [RDX]
00d1fa30  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d1fa34  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00d1fa38  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d1fa3c  4c89842420010000        MOV qword ptr [RSP + 0x120],R8
00d1fa44  4c898c2428010000        MOV qword ptr [RSP + 0x128],R9
00d1fa4c  4c89942430010000        MOV qword ptr [RSP + 0x130],R10
00d1fa54  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d1fa5c  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d1fa64  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00d1fa6c  48c7442438c6270000      MOV qword ptr [RSP + 0x38],0x27c6
00d1fa75  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d1fa7d  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d1fa85  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d1fa8d  488bbc2438010000        MOV RDI,qword ptr [RSP + 0x138]
00d1fa95  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d1fa9d  4989d8                  MOV R8,RBX
00d1faa0  41b9c6270000            MOV R9D,0x27c6
00d1faa6  4889d3                  MOV RBX,RDX
00d1faa9  4881c448010000          ADD RSP,0x148
00d1fab0  5d                      POP RBP
00d1fab1  c3                      RET
00d1fab2  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d1fab7  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d1fabc  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d1fac4  488d0588153e00          LEA RAX,[0x1101053]
00d1facb  bb12000000              MOV EBX,0x12
00d1fad0  e84be2ffff              CALL 0x00d1dd20
00d1fad5  488d1de4925701          LEA RBX,[0x2298dc0]
00d1fadc  4889c1                  MOV RCX,RAX
00d1fadf  488d05ca0cde00          LEA RAX,[0x1b007b0]
00d1fae6  e875ef81ff              CALL 0x0053ea60
00d1faeb  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d1faf3  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d1faf8  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d1fb00  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d1fb05  488d35eba33c00          LEA RSI,[0x10e9ef7]
00d1fb0c  41b804000000            MOV R8D,0x4
00d1fb12  e82987feff              CALL 0x00d08240
00d1fb17  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d1fb1f  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d1fb24  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d1fb29  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d1fb31  e88a026fff              CALL 0x0040fdc0
00d1fb36  488d1da3982000          LEA RBX,[0xf293e0]
00d1fb3d  4889c1                  MOV RCX,RAX
00d1fb40  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d1fb48  e8338afeff              CALL 0x00d08580
00d1fb4d  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d1fb55  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1fb59  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d1fb5d  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d1fb65  90                      NOP
00d1fb66  90                      NOP
00d1fb67  bb05000000              MOV EBX,0x5
00d1fb6c  488d055ff73c00          LEA RAX,[0x10ef2d2]
00d1fb73  e88817a2ff              CALL 0x00741300
00d1fb78  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d1fb80  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d1fb85  488d0574dc2200          LEA RAX,[0xf4d800]
00d1fb8c  e8ef276fff              CALL 0x00412380
00d1fb91  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d1fb99  48c740081c000000        MOV qword ptr [RAX + 0x8],0x1c
00d1fba1  488d0d5bec3e00          LEA RCX,[0x110e803]
00d1fba8  488908                  MOV qword ptr [RAX],RCX
00d1fbab  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d1fbb3  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d1fbbb  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d1fbc0  488d05998d3100          LEA RAX,[0x1038960]
00d1fbc7  e894826fff              CALL 0x00417e60
00d1fbcc  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d1fbd4  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d1fbdc  833dfd99570100          CMP dword ptr [0x022995e0],0x0
00d1fbe3  750a                    JNZ 0x00d1fbef
00d1fbe5  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d1fbed  eb17                    JMP 0x00d1fc06
00d1fbef  e8cc4075ff              CALL 0x00473cc0
00d1fbf4  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d1fbfc  49890b                  MOV qword ptr [R11],RCX
00d1fbff  488b10                  MOV RDX,qword ptr [RAX]
00d1fc02  49895308                MOV qword ptr [R11 + 0x8],RDX
00d1fc06  488908                  MOV qword ptr [RAX],RCX
00d1fc09  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d1fc11  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d1fc15  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d1fc19  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d1fc21  90                      NOP
00d1fc22  90                      NOP
00d1fc23  488d05739f3d00          LEA RAX,[0x10f9b9d]
00d1fc2a  bb0c000000              MOV EBX,0xc
00d1fc2f  e8cc16a2ff              CALL 0x00741300
00d1fc34  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d1fc3c  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d1fc41  488d05b8db2200          LEA RAX,[0xf4d800]
00d1fc48  e833276fff              CALL 0x00412380
00d1fc4d  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d1fc55  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d1fc5d  488d0d24e53d00          LEA RCX,[0x10fe188]
00d1fc64  488908                  MOV qword ptr [RAX],RCX
00d1fc67  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d1fc6f  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d1fc77  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d1fc7c  488d05dd8c3100          LEA RAX,[0x1038960]
00d1fc83  e8d8816fff              CALL 0x00417e60
00d1fc88  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d1fc90  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d1fc98  833d4199570100          CMP dword ptr [0x022995e0],0x0
00d1fc9f  90                      NOP
00d1fca0  750a                    JNZ 0x00d1fcac
00d1fca2  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d1fcaa  eb17                    JMP 0x00d1fcc3
00d1fcac  e80f4075ff              CALL 0x00473cc0
00d1fcb1  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d1fcb9  49890b                  MOV qword ptr [R11],RCX
00d1fcbc  488b10                  MOV RDX,qword ptr [RAX]
00d1fcbf  49895308                MOV qword ptr [R11 + 0x8],RDX
00d1fcc3  488908                  MOV qword ptr [RAX],RCX
00d1fcc6  488b0d032a5201          MOV RCX,qword ptr [0x022426d0]
00d1fccd  488b15042a5201          MOV RDX,qword ptr [0x022426d8]
00d1fcd4  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d1fcdc  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d1fce0  833df998570100          CMP dword ptr [0x022995e0],0x0
00d1fce7  7410                    JZ 0x00d1fcf9
00d1fce9  e8d23f75ff              CALL 0x00473cc0
00d1fcee  498913                  MOV qword ptr [R11],RDX
00d1fcf1  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d1fcf5  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d1fcf9  48895360                MOV qword ptr [RBX + 0x60],RDX
00d1fcfd  48c78424b000000000000000  MOV qword ptr [RSP + 0xb0],0x0
00d1fd09  488d05d0a22b00          LEA RAX,[0xfd9fe0]
00d1fd10  e86b266fff              CALL 0x00412380
00d1fd15  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1fd1d  488d0d9c5a0000          LEA RCX,[0xd257c0]
00d1fd24  488908                  MOV qword ptr [RAX],RCX
00d1fd27  488d05d2332d00          LEA RAX,[0xff3100]
00d1fd2e  e84d266fff              CALL 0x00412380
00d1fd33  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d1fd38  48894808                MOV qword ptr [RAX + 0x8],RCX
00d1fd3c  833d9d98570100          CMP dword ptr [0x022995e0],0x0
00d1fd43  750a                    JNZ 0x00d1fd4f
00d1fd45  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d1fd4d  eb10                    JMP 0x00d1fd5f
00d1fd4f  e84c3f75ff              CALL 0x00473ca0
00d1fd54  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d1fd5c  498913                  MOV qword ptr [R11],RDX
00d1fd5f  488910                  MOV qword ptr [RAX],RDX
00d1fd62  48c7401812000000        MOV qword ptr [RAX + 0x18],0x12
00d1fd6a  488d15e2123e00          LEA RDX,[0x1101053]
00d1fd71  48895010                MOV qword ptr [RAX + 0x10],RDX
00d1fd75  833d6498570100          CMP dword ptr [0x022995e0],0x0
00d1fd7c  750a                    JNZ 0x00d1fd88
00d1fd7e  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d1fd86  eb18                    JMP 0x00d1fda0
00d1fd88  e8333f75ff              CALL 0x00473cc0
00d1fd8d  498903                  MOV qword ptr [R11],RAX
00d1fd90  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d1fd98  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d1fd9c  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1fda0  48894208                MOV qword ptr [RDX + 0x8],RAX
00d1fda4  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d1fdac  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d1fdb4  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d1fdbb  4c8d4301                LEA R8,[RBX + 0x1]
00d1fdbf  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d1fdc6  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d1fdcd  4c39c1                  CMP RCX,R8
00d1fdd0  7321                    JNC 0x00d1fdf3
00d1fdd2  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d1fdd7  4c89c3                  MOV RBX,R8
00d1fdda  bf01000000              MOV EDI,0x1
00d1fddf  488d353a4a2600          LEA RSI,[0xf84820]
00d1fde6  e8f55873ff              CALL 0x004556e0
00d1fdeb  4989d8                  MOV R8,RBX
00d1fdee  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d1fdf3  4c89442470              MOV qword ptr [RSP + 0x70],R8
00d1fdf8  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d1fdfd  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d1fe05  4889da                  MOV RDX,RBX
00d1fe08  4829cb                  SUB RBX,RCX
00d1fe0b  4929d0                  SUB R8,RDX
00d1fe0e  48c1e203                SHL RDX,0x3
00d1fe12  48c1fb3f                SAR RBX,0x3f
00d1fe16  4821da                  AND RDX,RBX
00d1fe19  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d1fe1d  488dbc24b0000000        LEA RDI,[RSP + 0xb0]
00d1fe25  be01000000              MOV ESI,0x1
00d1fe2a  488d05ef492600          LEA RAX,[0xf84820]
00d1fe31  4c89c1                  MOV RCX,R8
00d1fe34  e8278e6fff              CALL 0x00418c60
00d1fe39  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d1fe3e  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d1fe46  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d1fe4d  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d1fe52  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d1fe59  833d8097570100          CMP dword ptr [0x022995e0],0x0
00d1fe60  750a                    JNZ 0x00d1fe6c
00d1fe62  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d1fe6a  eb1b                    JMP 0x00d1fe87
00d1fe6c  e84f3e75ff              CALL 0x00473cc0
00d1fe71  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d1fe79  49890b                  MOV qword ptr [R11],RCX
00d1fe7c  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d1fe83  49895308                MOV qword ptr [R11 + 0x8],RDX
00d1fe87  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d1fe8e  e8cda6feff              CALL 0x00d0a560
00d1fe93  4885ff                  TEST RDI,RDI
00d1fe96  0f84e0010000            JZ 0x00d2007c
00d1fe9c  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d1fea1  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d1fea9  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d1fead  4889f0                  MOV RAX,RSI
00d1feb0  ffd1                    CALL RCX
00d1feb2  488d0dcfdf3d00          LEA RCX,[0x10fde88]
00d1feb9  bf10000000              MOV EDI,0x10
00d1febe  6690                    NOP
00d1fec0  e83b537fff              CALL 0x00515200
00d1fec5  4885c0                  TEST RAX,RAX
00d1fec8  0f8df0000000            JGE 0x00d1ffbe
00d1fece  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d1fed3  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d1fed7  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d1fedf  90                      NOP
00d1fee0  ffd2                    CALL RDX
00d1fee2  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d1feea  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d1feef  488d058af52200          LEA RAX,[0xf4f480]
00d1fef6  e885246fff              CALL 0x00412380
00d1fefb  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d1ff03  488d0db6a52100          LEA RCX,[0xf3a4c0]
00d1ff0a  488908                  MOV qword ptr [RAX],RCX
00d1ff0d  488d155c42dd00          LEA RDX,[0x1af4170]
00d1ff14  48895008                MOV qword ptr [RAX + 0x8],RDX
00d1ff18  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d1ff1d  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d1ff25  e8f6fd6eff              CALL 0x0040fd20
00d1ff2a  488d0d8fa52100          LEA RCX,[0xf3a4c0]
00d1ff31  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d1ff39  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d1ff3d  833d9c96570100          CMP dword ptr [0x022995e0],0x0
00d1ff44  7410                    JZ 0x00d1ff56
00d1ff46  e8753d75ff              CALL 0x00473cc0
00d1ff4b  498903                  MOV qword ptr [R11],RAX
00d1ff4e  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d1ff52  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d1ff56  48894218                MOV qword ptr [RDX + 0x18],RAX
00d1ff5a  488d05bfdd3700          LEA RAX,[0x109dd20]
00d1ff61  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d1ff69  e852fb6eff              CALL 0x0040fac0
00d1ff6e  488d0dabdd3700          LEA RCX,[0x109dd20]
00d1ff75  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d1ff7d  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d1ff81  833d5896570100          CMP dword ptr [0x022995e0],0x0
00d1ff88  7410                    JZ 0x00d1ff9a
00d1ff8a  e8313d75ff              CALL 0x00473cc0
00d1ff8f  498903                  MOV qword ptr [R11],RAX
00d1ff92  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d1ff96  4d894308                MOV qword ptr [R11 + 0x8],R8
00d1ff9a  48894228                MOV qword ptr [RDX + 0x28],RAX
00d1ff9e  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d1ffa6  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d1ffae  4889d1                  MOV RCX,RDX
00d1ffb1  bf03000000              MOV EDI,0x3
00d1ffb6  4889fe                  MOV RSI,RDI
00d1ffb9  e8e2beffff              CALL 0x00d1bea0
00d1ffbe  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d1ffc3  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d1ffcb  488d0d46653e00          LEA RCX,[0x1106518]
00d1ffd2  bf16000000              MOV EDI,0x16
00d1ffd7  e86472d3ff              CALL 0x00a57240
00d1ffdc  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d1ffe4  488b32                  MOV RSI,qword ptr [RDX]
00d1ffe7  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d1ffeb  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00d1ffef  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d1fff3  4889b42420010000        MOV qword ptr [RSP + 0x120],RSI
00d1fffb  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00d20003  4c898c2430010000        MOV qword ptr [RSP + 0x130],R9
00d2000b  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d20013  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d2001b  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00d20023  48c7442438c7270000      MOV qword ptr [RSP + 0x38],0x27c7
00d2002c  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d20031  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d20039  488b32                  MOV RSI,qword ptr [RDX]
00d2003c  ffd6                    CALL RSI
00d2003e  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d20043  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d2004b  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00d20053  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d2005b  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20063  488bbc2438010000        MOV RDI,qword ptr [RSP + 0x138]
00d2006b  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d20073  4881c448010000          ADD RSP,0x148
00d2007a  5d                      POP RBP
00d2007b  c3                      RET
00d2007c  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d20081  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d20086  488d3d13651f00          LEA RDI,[0xf165a0]
00d2008d  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d20095  e866b37fff              CALL 0x0051b400
00d2009a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d200a0  4885c0                  TEST RAX,RAX
00d200a3  0f848a010000            JZ 0x00d20233
00d200a9  488d0570c22200          LEA RAX,[0xf4c320]
00d200b0  e8cb226fff              CALL 0x00412380
00d200b5  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d200bd  488d0dfca32100          LEA RCX,[0xf3a4c0]
00d200c4  488908                  MOV qword ptr [RAX],RCX
00d200c7  488d15b240dd00          LEA RDX,[0x1af4180]
00d200ce  48895008                MOV qword ptr [RAX + 0x8],RDX
00d200d2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d200d7  31c0                    XOR EAX,EAX
00d200d9  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d200de  6690                    NOP
00d200e0  e81b9773ff              CALL 0x00459800
00d200e5  e836fc6eff              CALL 0x0040fd20
00d200ea  488d0dcfa32100          LEA RCX,[0xf3a4c0]
00d200f1  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d200f9  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d200fd  833ddc94570100          CMP dword ptr [0x022995e0],0x0
00d20104  7410                    JZ 0x00d20116
00d20106  e8b53b75ff              CALL 0x00473cc0
00d2010b  498903                  MOV qword ptr [R11],RAX
00d2010e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d20112  4d894308                MOV qword ptr [R11 + 0x8],R8
00d20116  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2011a  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d20122  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d2012a  4889d1                  MOV RCX,RDX
00d2012d  bf02000000              MOV EDI,0x2
00d20132  4889fe                  MOV RSI,RDI
00d20135  e866bdffff              CALL 0x00d1bea0
00d2013a  e8e180d3ff              CALL 0x00a58220
00d2013f  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d20147  488d05325a2e00          LEA RAX,[0x1005b80]
00d2014e  e82d226fff              CALL 0x00412380
00d20153  48c740081e000000        MOV qword ptr [RAX + 0x8],0x1e
00d2015b  488d15c1133f00          LEA RDX,[0x1111523]
00d20162  488910                  MOV qword ptr [RAX],RDX
00d20165  833d7494570100          CMP dword ptr [0x022995e0],0x0
00d2016c  750a                    JNZ 0x00d20178
00d2016e  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d20176  eb10                    JMP 0x00d20188
00d20178  e8233b75ff              CALL 0x00473ca0
00d2017d  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d20185  49890b                  MOV qword ptr [R11],RCX
00d20188  48894810                MOV qword ptr [RAX + 0x10],RCX
00d2018c  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d20194  488b19                  MOV RBX,qword ptr [RCX]
00d20197  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d2019b  488b7910                MOV RDI,qword ptr [RCX + 0x10]
00d2019f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d201a3  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d201ab  4889b42428010000        MOV qword ptr [RSP + 0x128],RSI
00d201b3  4889bc2430010000        MOV qword ptr [RSP + 0x130],RDI
00d201bb  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d201c3  488d0d5663dd00          LEA RCX,[0x1af6520]
00d201ca  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00d201d2  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d201da  48c7442438c5270000      MOV qword ptr [RSP + 0x38],0x27c5
00d201e3  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d201e8  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d201f0  488b02                  MOV RAX,qword ptr [RDX]
00d201f3  ffd0                    CALL RAX
00d201f5  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d201fa  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d20202  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d2020a  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00d20212  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d2021a  488bbc2438010000        MOV RDI,qword ptr [RSP + 0x138]
00d20222  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d2022a  4881c448010000          ADD RSP,0x148
00d20231  5d                      POP RBP
00d20232  c3                      RET
00d20233  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2023b  488b08                  MOV RCX,qword ptr [RAX]
00d2023e  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d20242  488b7010                MOV RSI,qword ptr [RAX + 0x10]
00d20246  488b4018                MOV RAX,qword ptr [RAX + 0x18]
00d2024a  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d20252  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00d2025a  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00d20262  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d2026a  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d20273  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d2027c  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d20281  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d20289  488b02                  MOV RAX,qword ptr [RDX]
00d2028c  ffd0                    CALL RAX
00d2028e  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d20293  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d2029b  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d202a3  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00d202ab  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d202b3  488bbc2438010000        MOV RDI,qword ptr [RSP + 0x138]
00d202bb  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d202c3  4881c448010000          ADD RSP,0x148
00d202ca  5d                      POP RBP
00d202cb  c3                      RET
00d202cc  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d202d4  4c8b12                  MOV R10,qword ptr [RDX]
00d202d7  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00d202db  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00d202df  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d202e3  4c89942420010000        MOV qword ptr [RSP + 0x120],R10
00d202eb  4c899c2428010000        MOV qword ptr [RSP + 0x128],R11
00d202f3  4c89a42430010000        MOV qword ptr [RSP + 0x130],R12
00d202fb  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d20303  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d2030c  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d20315  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d2031d  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d20325  488bbc2438010000        MOV RDI,qword ptr [RSP + 0x138]
00d2032d  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d20335  31f6                    XOR ESI,ESI
00d20337  4531c0                  XOR R8D,R8D
00d2033a  4531c9                  XOR R9D,R9D
00d2033d  4881c448010000          ADD RSP,0x148
00d20344  5d                      POP RBP
00d20345  c3                      RET
00d20389  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d20391  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00d20399  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d203a1  e83a1a75ff              CALL 0x00471de0
00d203a6  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d203ae  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d203b6  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d203be  6690                    NOP
00d203c0  e95bf4ffff              JMP 0x00d1f820
