// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetModerationResult
// function_id: FUNC-0xd540e0
// entry: 0xd540e0  body_end(excl): 0xd547e6
// instructions: 318

00d540e0  4c8da42458ffffff        LEA R12,[RSP + -0xa8]
00d540e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d540ec  0f869b060000            JBE 0x00d5478d
00d540f2  55                      PUSH RBP
00d540f3  4889e5                  MOV RBP,RSP
00d540f6  4881ec20010000          SUB RSP,0x120
00d540fd  4c89842458010000        MOV qword ptr [RSP + 0x158],R8
00d54105  4c898c2460010000        MOV qword ptr [RSP + 0x160],R9
00d5410d  4c89942468010000        MOV qword ptr [RSP + 0x168],R10
00d54115  4889b42450010000        MOV qword ptr [RSP + 0x150],RSI
00d5411d  4889bc2448010000        MOV qword ptr [RSP + 0x148],RDI
00d54125  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d5412d  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00d54135  4889d8                  MOV RAX,RBX
00d54138  4889cb                  MOV RBX,RCX
00d5413b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d54140  e81b78fcff              CALL 0x00d1b960
00d54145  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d5414d  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00d54156  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d5415f  488d0d5a631e00          LEA RCX,[0xf3a4c0]
00d54166  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00d5416e  488d15fb01da00          LEA RDX,[0x1af4370]
00d54175  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00d5417d  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00d54185  31c0                    XOR EAX,EAX
00d54187  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00d5418f  e86c5670ff              CALL 0x00459800
00d54194  e887bb6bff              CALL 0x0040fd20
00d54199  488d0d20631e00          LEA RCX,[0xf3a4c0]
00d541a0  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00d541a8  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d541b0  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d541b8  488d9c2400010000        LEA RBX,[RSP + 0x100]
00d541c0  bf02000000              MOV EDI,0x2
00d541c5  4889f9                  MOV RCX,RDI
00d541c8  e87307d8ff              CALL 0x00ad4940
00d541cd  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d541d5  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d541dd  488d0d93193a00          LEA RCX,[0x10f5b77]
00d541e4  bf08000000              MOV EDI,0x8
00d541e9  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00d541f1  4c8b842450010000        MOV R8,qword ptr [RSP + 0x150]
00d541f9  e882b1ffff              CALL 0x00d4f380
00d541fe  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d54206  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d5420b  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d54210  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d54218  be0b000000              MOV ESI,0xb
00d5421d  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00d54225  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00d5422d  4889c2                  MOV RDX,RAX
00d54230  31c0                    XOR EAX,EAX
00d54232  4989da                  MOV R10,RBX
00d54235  4889d3                  MOV RBX,RDX
00d54238  4c89d1                  MOV RCX,R10
00d5423b  488d3d30513a00          LEA RDI,[0x10f9372]
00d54242  e8d95270ff              CALL 0x00459520
00d54247  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d5424c  4885f6                  TEST RSI,RSI
00d5424f  7439                    JZ 0x00d5428a
00d54251  31c0                    XOR EAX,EAX
00d54253  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d5425b  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d54260  488bbc24a0000000        MOV RDI,qword ptr [RSP + 0xa0]
00d54268  4c8d0501003a00          LEA R8,[0x10f4270]
00d5426f  41b907000000            MOV R9D,0x7
00d54275  4c8b942448010000        MOV R10,qword ptr [RSP + 0x148]
00d5427d  4c8b9c2450010000        MOV R11,qword ptr [RSP + 0x150]
00d54285  e8565370ff              CALL 0x004595e0
00d5428a  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d5428f  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d54297  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d5429f  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d542a7  e874ba6bff              CALL 0x0040fd20
00d542ac  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d542b4  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d542bb  488d1d603f3a00          LEA RBX,[0x10f8222]
00d542c2  488d3df7611e00          LEA RDI,[0xf3a4c0]
00d542c9  4889c6                  MOV RSI,RAX
00d542cc  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d542d4  b90a000000              MOV ECX,0xa
00d542d9  ffd2                    CALL RDX
00d542db  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d542e3  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d542eb  e87076fcff              CALL 0x00d1b960
00d542f0  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d542f8  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00d54301  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d5430a  488d0daf611e00          LEA RCX,[0xf3a4c0]
00d54311  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00d54319  488d156000da00          LEA RDX,[0x1af4380]
00d54320  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00d54328  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d5432d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d54335  e8e6b96bff              CALL 0x0040fd20
00d5433a  488d0d7f611e00          LEA RCX,[0xf3a4c0]
00d54341  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00d54349  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d54351  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d54359  488d9c2400010000        LEA RBX,[RSP + 0x100]
00d54361  bf02000000              MOV EDI,0x2
00d54366  4889f9                  MOV RCX,RDI
00d54369  e8d205d8ff              CALL 0x00ad4940
00d5436e  90                      NOP
00d5436f  90                      NOP
00d54370  488d0539c4da00          LEA RAX,[0x1b007b0]
00d54377  488d1d424a5401          LEA RBX,[0x2298dc0]
00d5437e  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d54386  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d5438b  488d35655b3900          LEA RSI,[0x10e9ef7]
00d54392  41b804000000            MOV R8D,0x4
00d54398  e8a33efbff              CALL 0x00d08240
00d5439d  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d543a5  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d543ad  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00d543b5  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00d543bd  0f1f00                  NOP dword ptr [RAX]
00d543c0  e8fbb96bff              CALL 0x0040fdc0
00d543c5  488d1d14501d00          LEA RBX,[0xf293e0]
00d543cc  4889c1                  MOV RCX,RAX
00d543cf  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d543d7  e8a441fbff              CALL 0x00d08580
00d543dc  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d543e4  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d543e8  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d543ec  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d543f4  90                      NOP
00d543f5  90                      NOP
00d543f6  bb0c000000              MOV EBX,0xc
00d543fb  488d059b573a00          LEA RAX,[0x10f9b9d]
00d54402  e8f9ce9eff              CALL 0x00741300
00d54407  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d5440f  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d54417  488d05e2931f00          LEA RAX,[0xf4d800]
00d5441e  6690                    NOP
00d54420  e85bdf6bff              CALL 0x00412380
00d54425  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d5442d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d54435  488d0d4c9d3a00          LEA RCX,[0x10fe188]
00d5443c  488908                  MOV qword ptr [RAX],RCX
00d5443f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d54447  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d5444f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d54457  488d0502452e00          LEA RAX,[0x1038960]
00d5445e  6690                    NOP
00d54460  e8fb396cff              CALL 0x00417e60
00d54465  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d5446d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d54475  833d6451540100          CMP dword ptr [0x022995e0],0x0
00d5447c  750a                    JNZ 0x00d54488
00d5447e  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d54486  eb17                    JMP 0x00d5449f
00d54488  e833f871ff              CALL 0x00473cc0
00d5448d  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d54495  49890b                  MOV qword ptr [R11],RCX
00d54498  488b10                  MOV RDX,qword ptr [RAX]
00d5449b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d5449f  488908                  MOV qword ptr [RAX],RCX
00d544a2  90                      NOP
00d544a3  48b900c817a804000000    MOV RCX,0x4a817c800
00d544ad  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d544b5  48894a38                MOV qword ptr [RDX + 0x38],RCX
00d544b9  48b90008d6e829000000    MOV RCX,0x29e8d60800
00d544c3  48894a40                MOV qword ptr [RDX + 0x40],RCX
00d544c7  48c78424d800000000000000  MOV qword ptr [RSP + 0xd8],0x0
00d544d3  488d05065b2800          LEA RAX,[0xfd9fe0]
00d544da  e8a1de6bff              CALL 0x00412380
00d544df  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d544e7  488d0dd212fdff          LEA RCX,[0xd257c0]
00d544ee  488908                  MOV qword ptr [RAX],RCX
00d544f1  488d0508ec2900          LEA RAX,[0xff3100]
00d544f8  e883de6bff              CALL 0x00412380
00d544fd  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d54502  48894808                MOV qword ptr [RAX + 0x8],RCX
00d54506  833dd350540100          CMP dword ptr [0x022995e0],0x0
00d5450d  750a                    JNZ 0x00d54519
00d5450f  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d54517  eb10                    JMP 0x00d54529
00d54519  e882f771ff              CALL 0x00473ca0
00d5451e  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d54526  498913                  MOV qword ptr [R11],RDX
00d54529  488910                  MOV qword ptr [RAX],RDX
00d5452c  48c740181c000000        MOV qword ptr [RAX + 0x18],0x1c
00d54534  488d1538a33b00          LEA RDX,[0x110e873]
00d5453b  48895010                MOV qword ptr [RAX + 0x10],RDX
00d5453f  833d9a50540100          CMP dword ptr [0x022995e0],0x0
00d54546  750a                    JNZ 0x00d54552
00d54548  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d54550  eb18                    JMP 0x00d5456a
00d54552  e869f771ff              CALL 0x00473cc0
00d54557  498903                  MOV qword ptr [R11],RAX
00d5455a  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d54562  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d54566  4d894308                MOV qword ptr [R11 + 0x8],R8
00d5456a  48894208                MOV qword ptr [RDX + 0x8],RAX
00d5456e  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00d54576  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d5457e  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d54585  4c8d4301                LEA R8,[RBX + 0x1]
00d54589  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d54590  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d54597  4c39c1                  CMP RCX,R8
00d5459a  7327                    JNC 0x00d545c3
00d5459c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d545a4  4c89c3                  MOV RBX,R8
00d545a7  bf01000000              MOV EDI,0x1
00d545ac  488d356d022300          LEA RSI,[0xf84820]
00d545b3  e8281170ff              CALL 0x004556e0
00d545b8  4989d8                  MOV R8,RBX
00d545bb  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d545c3  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d545cb  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d545d0  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d545d8  4889da                  MOV RDX,RBX
00d545db  4829cb                  SUB RBX,RCX
00d545de  4929d0                  SUB R8,RDX
00d545e1  48c1e203                SHL RDX,0x3
00d545e5  48c1fb3f                SAR RBX,0x3f
00d545e9  4821da                  AND RDX,RBX
00d545ec  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d545f0  488dbc24d8000000        LEA RDI,[RSP + 0xd8]
00d545f8  be01000000              MOV ESI,0x1
00d545fd  488d051c022300          LEA RAX,[0xf84820]
00d54604  4c89c1                  MOV RCX,R8
00d54607  e854466cff              CALL 0x00418c60
00d5460c  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d54611  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d54619  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d54620  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d54628  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d5462f  833daa4f540100          CMP dword ptr [0x022995e0],0x0
00d54636  750a                    JNZ 0x00d54642
00d54638  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d54640  eb1b                    JMP 0x00d5465d
00d54642  e879f671ff              CALL 0x00473cc0
00d54647  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d5464f  49890b                  MOV qword ptr [R11],RCX
00d54652  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d54659  49895308                MOV qword ptr [R11 + 0x8],RDX
00d5465d  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d54664  e8f75efbff              CALL 0x00d0a560
00d54669  4885ff                  TEST RDI,RDI
00d5466c  0f840b010000            JZ 0x00d5477d
00d54672  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d54677  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d5467c  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d54684  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d54689  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d54691  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d54695  4889f0                  MOV RAX,RSI
00d54698  ffd1                    CALL RCX
00d5469a  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d546a2  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d546aa  488d056f7c1f00          LEA RAX,[0xf4c320]
00d546b1  e8cadc6bff              CALL 0x00412380
00d546b6  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d546be  488d0dfb5d1e00          LEA RCX,[0xf3a4c0]
00d546c5  488908                  MOV qword ptr [RAX],RCX
00d546c8  488d15c1fcd900          LEA RDX,[0x1af4390]
00d546cf  48895008                MOV qword ptr [RAX + 0x8],RDX
00d546d3  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d546db  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00d546e3  e838b66bff              CALL 0x0040fd20
00d546e8  488d0dd15d1e00          LEA RCX,[0xf3a4c0]
00d546ef  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d546f7  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d546fb  833dde4e540100          CMP dword ptr [0x022995e0],0x0
00d54702  7410                    JZ 0x00d54714
00d54704  e8b7f571ff              CALL 0x00473cc0
00d54709  498903                  MOV qword ptr [R11],RAX
00d5470c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d54710  4d894308                MOV qword ptr [R11 + 0x8],R8
00d54714  48894218                MOV qword ptr [RDX + 0x18],RAX
00d54718  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d54720  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d54728  4889d1                  MOV RCX,RDX
00d5472b  bf02000000              MOV EDI,0x2
00d54730  4889fe                  MOV RSI,RDI
00d54733  e86877fcff              CALL 0x00d1bea0
00d54738  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d5473d  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d54745  488d0d51b73b00          LEA RCX,[0x110fe9d]
00d5474c  bf1d000000              MOV EDI,0x1d
00d54751  e8ea2ad0ff              CALL 0x00a57240
00d54756  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d5475b  4889c7                  MOV RDI,RAX
00d5475e  4889de                  MOV RSI,RBX
00d54761  41b8b2270000            MOV R8D,0x27b2
00d54767  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d5476f  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d54774  4881c420010000          ADD RSP,0x120
00d5477b  5d                      POP RBP
00d5477c  c3                      RET
00d5477d  31ff                    XOR EDI,EDI
00d5477f  31f6                    XOR ESI,ESI
00d54781  4531c0                  XOR R8D,R8D
00d54784  4881c420010000          ADD RSP,0x120
00d5478b  5d                      POP RBP
00d5478c  c3                      RET
00d5478d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d54792  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d54797  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d5479c  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d547a1  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d547a6  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d547ab  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d547b0  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d547b5  e826d671ff              CALL 0x00471de0
00d547ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d547bf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d547c4  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d547c9  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d547ce  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d547d3  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d547d8  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d547dd  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d547e2  e9f9f8ffff              JMP 0x00d540e0
