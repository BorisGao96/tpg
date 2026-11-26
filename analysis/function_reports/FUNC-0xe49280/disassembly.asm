// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImages.func1
// function_id: FUNC-0xe49280
// entry: 0xe49280  body_end(excl): 0xe49aa4
// instructions: 379

00e49280  4c8da42418ffffff        LEA R12,[RSP + -0xe8]
00e49288  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4928c  0f86f3070000            JBE 0x00e49a85
00e49292  55                      PUSH RBP
00e49293  4889e5                  MOV RBP,RSP
00e49296  4881ec60010000          SUB RSP,0x160
00e4929d  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e492a5  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e492ad  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e492b4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e492b8  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e492c0  4889d8                  MOV RAX,RBX
00e492c3  ffd1                    CALL RCX
00e492c5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e492ca  7508                    JNZ 0x00e492d4
00e492cc  31c9                    XOR ECX,ECX
00e492ce  31db                    XOR EBX,EBX
00e492d0  31c0                    XOR EAX,EAX
00e492d2  eb42                    JMP 0x00e49316
00e492d4  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e492dc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e492e3  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e492eb  ffd2                    CALL RDX
00e492ed  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e492f1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e492f5  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e492fd  488d059cc71500          LEA RAX,[0xfa5aa0]
00e49304  e8776b5cff              CALL 0x0040fe80
00e49309  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e49311  e80a8863ff              CALL 0x00481b20
00e49316  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e4931b  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e49320  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e49328  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e49330  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e49337  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4933f  90                      NOP
00e49340  ffd6                    CALL RSI
00e49342  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4934a  488d058f141c00          LEA RAX,[0x100a7e0]
00e49351  e82a905cff              CALL 0x00412380
00e49356  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e4935b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4935f  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e49364  48895010                MOV qword ptr [RAX + 0x10],RDX
00e49368  833d7102450100          CMP dword ptr [0x022995e0],0x0
00e4936f  750f                    JNZ 0x00e49380
00e49371  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e49379  eb15                    JMP 0x00e49390
00e49380  e81ba962ff              CALL 0x00473ca0
00e49385  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e4938d  498933                  MOV qword ptr [R11],RSI
00e49390  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e49398  488930                  MOV qword ptr [RAX],RSI
00e4939b  488d1dfed6ca00          LEA RBX,[0x1af6aa0]
00e493a2  4889c1                  MOV RCX,RAX
00e493a5  488d05f4cb1500          LEA RAX,[0xfa5fa0]
00e493ac  e8cf6b5cff              CALL 0x0040ff80
00e493b1  4885c0                  TEST RAX,RAX
00e493b4  7445                    JZ 0x00e493fb
00e493b6  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e493bf  488d0ddad6ca00          LEA RCX,[0x1af6aa0]
00e493c6  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e493ce  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e493d6  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00e493de  488d05fb0a1c00          LEA RAX,[0x1009ee0]
00e493e5  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e493ed  e8ce665cff              CALL 0x0040fac0
00e493f2  488d0d9f1fcb00          LEA RCX,[0x1afb398]
00e493f9  eb43                    JMP 0x00e4943e
00e493fb  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e49404  488d0d95d6ca00          LEA RCX,[0x1af6aa0]
00e4940b  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e49413  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e4941b  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e49423  488d0556361b00          LEA RAX,[0xffca80]
00e4942a  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e49432  e889665cff              CALL 0x0040fac0
00e49437  488d0d821fcb00          LEA RCX,[0x1afb3c0]
00e4943e  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e49446  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4944a  833d8f01450100          CMP dword ptr [0x022995e0],0x0
00e49451  7410                    JZ 0x00e49463
00e49453  e868a862ff              CALL 0x00473cc0
00e49458  498903                  MOV qword ptr [R11],RAX
00e4945b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4945f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e49463  48894248                MOV qword ptr [RDX + 0x48],RAX
00e49467  488d05520e2600          LEA RAX,[0x10aa2c0]
00e4946e  e80d8f5cff              CALL 0x00412380
00e49473  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4947b  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e49483  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4948a  488d1dcfca0c00          LEA RBX,[0xf15f60]
00e49491  4889c6                  MOV RSI,RAX
00e49494  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4949c  4889f1                  MOV RCX,RSI
00e4949f  90                      NOP
00e494a0  ffd2                    CALL RDX
00e494a2  4885c0                  TEST RAX,RAX
00e494a5  0f84a5020000            JZ 0x00e49750
00e494ab  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e494af  4889d8                  MOV RAX,RBX
00e494b2  ffd1                    CALL RCX
00e494b4  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e494bc  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e494c1  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e494c9  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e494d0  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e494d8  ffd2                    CALL RDX
00e494da  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e494e2  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e494e7  488d05322e1000          LEA RAX,[0xf4c320]
00e494ee  e88d8e5cff              CALL 0x00412380
00e494f3  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e494fb  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e49500  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e49508  e813685cff              CALL 0x0040fd20
00e4950d  488d0dac0f0f00          LEA RCX,[0xf3a4c0]
00e49514  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e4951c  48890a                  MOV qword ptr [RDX],RCX
00e4951f  833dba00450100          CMP dword ptr [0x022995e0],0x0
00e49526  7410                    JZ 0x00e49538
00e49528  e893a762ff              CALL 0x00473cc0
00e4952d  498903                  MOV qword ptr [R11],RAX
00e49530  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e49534  49897308                MOV qword ptr [R11 + 0x8],RSI
00e49538  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4953c  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e49544  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e49549  e8d2675cff              CALL 0x0040fd20
00e4954e  488d0d6b0f0f00          LEA RCX,[0xf3a4c0]
00e49555  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e4955d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e49561  833d7800450100          CMP dword ptr [0x022995e0],0x0
00e49568  7410                    JZ 0x00e4957a
00e4956a  e851a762ff              CALL 0x00473cc0
00e4956f  498903                  MOV qword ptr [R11],RAX
00e49572  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e49576  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4957a  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4957e  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e49586  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4958e  4889d1                  MOV RCX,RDX
00e49591  bf02000000              MOV EDI,0x2
00e49596  4889fe                  MOV RSI,RDI
00e49599  e80229edff              CALL 0x00d1bea0
00e4959e  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e495a6  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e495ad  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e495b5  41ffd0                  CALL R8
00e495b8  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e495bc  4889d8                  MOV RAX,RBX
00e495bf  90                      NOP
00e495c0  ffd2                    CALL RDX
00e495c2  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e495ca  90                      NOP
00e495cb  bb0c000000              MOV EBX,0xc
00e495d0  488d05c6052b00          LEA RAX,[0x10f9b9d]
00e495d7  e8247d8fff              CALL 0x00741300
00e495dc  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e495e4  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e495e9  488d0510421000          LEA RAX,[0xf4d800]
00e495f0  e88b8d5cff              CALL 0x00412380
00e495f5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e495fd  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e49605  488d15028d2c00          LEA RDX,[0x111230e]
00e4960c  488910                  MOV qword ptr [RAX],RDX
00e4960f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e49617  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e4961f  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e49624  488d0535f31e00          LEA RAX,[0x1038960]
00e4962b  e830e85cff              CALL 0x00417e60
00e49630  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e49638  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e49640  833d99ff440100          CMP dword ptr [0x022995e0],0x0
00e49647  750a                    JNZ 0x00e49653
00e49649  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e49651  eb17                    JMP 0x00e4966a
00e49653  e868a662ff              CALL 0x00473cc0
00e49658  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e49660  49890b                  MOV qword ptr [R11],RCX
00e49663  488b10                  MOV RDX,qword ptr [RAX]
00e49666  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4966a  488908                  MOV qword ptr [RAX],RCX
00e4966d  b8e9030000              MOV EAX,0x3e9
00e49672  bb0a000000              MOV EBX,0xa
00e49677  e8e43a64ff              CALL 0x0048d160
00e4967c  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e49684  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e49689  488b0d088d4101          MOV RCX,qword ptr [0x02262398]
00e49690  488d05295c1400          LEA RAX,[0xf8f2c0]
00e49697  4889cb                  MOV RBX,RCX
00e4969a  b9e9030000              MOV ECX,0x3e9
00e4969f  90                      NOP
00e496a0  e89bce5cff              CALL 0x00416540
00e496a5  488b18                  MOV RBX,qword ptr [RAX]
00e496a8  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e496ac  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00e496b5  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e496be  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e496c6  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00e496ce  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e496d3  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e496db  31c0                    XOR EAX,EAX
00e496dd  488d3d4c45ca00          LEA RDI,[0x1aedc30]
00e496e4  be01000000              MOV ESI,0x1
00e496e9  4c8d05ec022d00          LEA R8,[0x11199dc]
00e496f0  41b924000000            MOV R9D,0x24
00e496f6  e825fe60ff              CALL 0x00459520
00e496fb  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e49703  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e4970b  488d058ede1700          LEA RAX,[0xfc75a0]
00e49712  488d9c2440010000        LEA RBX,[RSP + 0x140]
00e4971a  e8a1635cff              CALL 0x0040fac0
00e4971f  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e49727  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4972b  bb90010000              MOV EBX,0x190
00e49730  4889c7                  MOV RDI,RAX
00e49733  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4973b  4889ca                  MOV RDX,RCX
00e4973e  488d0d5bde1700          LEA RCX,[0xfc75a0]
00e49745  ffd2                    CALL RDX
00e49747  4881c460010000          ADD RSP,0x160
00e4974e  5d                      POP RBP
00e4974f  c3                      RET
00e49750  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e49758  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4975f  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e49767  ffd2                    CALL RDX
00e49769  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e49771  488d0568101c00          LEA RAX,[0x100a7e0]
00e49778  e8038c5cff              CALL 0x00412380
00e4977d  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e49782  48894808                MOV qword ptr [RAX + 0x8],RCX
00e49786  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4978b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4978f  833d4afe440100          CMP dword ptr [0x022995e0],0x0
00e49796  750a                    JNZ 0x00e497a2
00e49798  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e497a0  eb10                    JMP 0x00e497b2
00e497a2  e8f9a462ff              CALL 0x00473ca0
00e497a7  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e497af  498913                  MOV qword ptr [R11],RDX
00e497b2  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e497ba  488910                  MOV qword ptr [RAX],RDX
00e497bd  488d1ddcd2ca00          LEA RBX,[0x1af6aa0]
00e497c4  4889c1                  MOV RCX,RAX
00e497c7  488d05d2c71500          LEA RAX,[0xfa5fa0]
00e497ce  e8ad675cff              CALL 0x0040ff80
00e497d3  4885c0                  TEST RAX,RAX
00e497d6  743c                    JZ 0x00e49814
00e497d8  488d0dc1d2ca00          LEA RCX,[0x1af6aa0]
00e497df  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e497e7  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e497ef  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e497f7  488d05e2061c00          LEA RAX,[0x1009ee0]
00e497fe  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e49806  e8b5625cff              CALL 0x0040fac0
00e4980b  488d0d861bcb00          LEA RCX,[0x1afb398]
00e49812  eb3a                    JMP 0x00e4984e
00e49814  488d0d85d2ca00          LEA RCX,[0x1af6aa0]
00e4981b  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e49823  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e4982b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e49833  488d0546321b00          LEA RAX,[0xffca80]
00e4983a  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e49842  e879625cff              CALL 0x0040fac0
00e49847  488d0d721bcb00          LEA RCX,[0x1afb3c0]
00e4984e  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e49856  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4985a  833d7ffd440100          CMP dword ptr [0x022995e0],0x0
00e49861  7410                    JZ 0x00e49873
00e49863  e858a462ff              CALL 0x00473cc0
00e49868  498903                  MOV qword ptr [R11],RAX
00e4986b  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4986f  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e49873  48894248                MOV qword ptr [RDX + 0x48],RAX
00e49877  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e4987f  488b3a                  MOV RDI,qword ptr [RDX]
00e49882  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e49886  4c8b4260                MOV R8,qword ptr [RDX + 0x60]
00e4988a  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e49892  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e4989a  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e498a2  e819020000              CALL 0x00e49ac0
00e498a7  483dc8000000            CMP RAX,0xc8
00e498ad  0f84c9010000            JZ 0x00e49a7c
00e498b3  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e498b8  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e498c0  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e498c5  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e498ca  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e498d2  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e498d9  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e498e1  ffd2                    CALL RDX
00e498e3  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e498e7  4889d8                  MOV RAX,RBX
00e498ea  ffd1                    CALL RCX
00e498ec  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e498f4  90                      NOP
00e498f5  bb0c000000              MOV EBX,0xc
00e498fa  488d059c022b00          LEA RAX,[0x10f9b9d]
00e49901  e8fa798fff              CALL 0x00741300
00e49906  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4990e  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e49913  488d05e63e1000          LEA RAX,[0xf4d800]
00e4991a  e8618a5cff              CALL 0x00412380
00e4991f  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e49927  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4992f  488d0dd8892c00          LEA RCX,[0x111230e]
00e49936  488908                  MOV qword ptr [RAX],RCX
00e49939  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e49941  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e49949  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e4994e  488d050bf01e00          LEA RAX,[0x1038960]
00e49955  e806e55cff              CALL 0x00417e60
00e4995a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e49962  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4996a  833d6ffc440100          CMP dword ptr [0x022995e0],0x0
00e49971  750d                    JNZ 0x00e49980
00e49973  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e4997b  eb1a                    JMP 0x00e49997
00e49980  e83ba362ff              CALL 0x00473cc0
00e49985  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e4998d  49890b                  MOV qword ptr [R11],RCX
00e49990  488b10                  MOV RDX,qword ptr [RAX]
00e49993  49895308                MOV qword ptr [R11 + 0x8],RDX
00e49997  488908                  MOV qword ptr [RAX],RCX
00e4999a  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4999f  bb0a000000              MOV EBX,0xa
00e499a4  e8b73764ff              CALL 0x0048d160
00e499a9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e499b1  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e499b6  488b0ddb894101          MOV RCX,qword ptr [0x02262398]
00e499bd  488d05fc581400          LEA RAX,[0xf8f2c0]
00e499c4  4889cb                  MOV RBX,RCX
00e499c7  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e499cc  e86fcb5cff              CALL 0x00416540
00e499d1  488b18                  MOV RBX,qword ptr [RAX]
00e499d4  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e499d8  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e499e1  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00e499ea  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e499f2  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e499fa  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e499ff  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e49a07  31c0                    XOR EAX,EAX
00e49a09  488d3d2042ca00          LEA RDI,[0x1aedc30]
00e49a10  be01000000              MOV ESI,0x1
00e49a15  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00e49a1d  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e49a22  e8f9fa60ff              CALL 0x00459520
00e49a27  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e49a2f  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e49a37  488d0562db1700          LEA RAX,[0xfc75a0]
00e49a3e  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e49a46  e875605cff              CALL 0x0040fac0
00e49a4b  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e49a53  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e49a57  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e49a5c  4889c7                  MOV RDI,RAX
00e49a5f  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e49a67  4889ca                  MOV RDX,RCX
00e49a6a  488d0d2fdb1700          LEA RCX,[0xfc75a0]
00e49a71  ffd2                    CALL RDX
00e49a73  4881c460010000          ADD RSP,0x160
00e49a7a  5d                      POP RBP
00e49a7b  c3                      RET
00e49a7c  4881c460010000          ADD RSP,0x160
00e49a83  5d                      POP RBP
00e49a84  c3                      RET
00e49a85  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e49a8a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e49a8f  e8ac8262ff              CALL 0x00471d40
00e49a94  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e49a99  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e49a9e  6690                    NOP
00e49aa0  e9dbf7ffff              JMP 0x00e49280
