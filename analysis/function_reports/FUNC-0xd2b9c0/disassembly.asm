// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/llm_model_repo::app/internal/web/repository/api_repo/llm_model_repo.(*repo).GetResult
// function_id: FUNC-0xd2b9c0
// entry: 0xd2b9c0  body_end(excl): 0xd2c0d1
// instructions: 318

00d2b9c0  4c8da42458ffffff        LEA R12,[RSP + -0xa8]
00d2b9c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2b9cc  0f86af060000            JBE 0x00d2c081
00d2b9d2  55                      PUSH RBP
00d2b9d3  4889e5                  MOV RBP,RSP
00d2b9d6  4881ec20010000          SUB RSP,0x120
00d2b9dd  66440fd6bc2418010000    MOVQ qword ptr [RSP + 0x118],XMM15
00d2b9e7  4889b42450010000        MOV qword ptr [RSP + 0x150],RSI
00d2b9ef  4c89842458010000        MOV qword ptr [RSP + 0x158],R8
00d2b9f7  4889bc2448010000        MOV qword ptr [RSP + 0x148],RDI
00d2b9ff  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d2ba07  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00d2ba0f  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2ba14  48c784240001000000000000  MOV qword ptr [RSP + 0x100],0x0
00d2ba20  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d2ba29  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00d2ba32  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d2ba3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2ba40  4584c9                  TEST R9B,R9B
00d2ba43  750e                    JNZ 0x00d2ba53
00d2ba45  b835000000              MOV EAX,0x35
00d2ba4a  488d1597054000          LEA RDX,[0x112bfe8]
00d2ba51  eb11                    JMP 0x00d2ba64
00d2ba53  4889d8                  MOV RAX,RBX
00d2ba56  4889cb                  MOV RBX,RCX
00d2ba59  e8c2f0feff              CALL 0x00d1ab20
00d2ba5e  4889c2                  MOV RDX,RAX
00d2ba61  4889d8                  MOV RAX,RBX
00d2ba64  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d2ba69  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d2ba71  bb0d000000              MOV EBX,0xd
00d2ba76  488d05fcf93c00          LEA RAX,[0x10fb479]
00d2ba7d  0f1f00                  NOP dword ptr [RAX]
00d2ba80  e81bfeffff              CALL 0x00d2b8a0
00d2ba85  488d1d34d35601          LEA RBX,[0x2298dc0]
00d2ba8c  4889c1                  MOV RCX,RAX
00d2ba8f  488d051a4ddd00          LEA RAX,[0x1b007b0]
00d2ba96  e8c52f81ff              CALL 0x0053ea60
00d2ba9b  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d2baa3  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d2baa8  31c9                    XOR ECX,ECX
00d2baaa  31ff                    XOR EDI,EDI
00d2baac  488d3544e43b00          LEA RSI,[0x10e9ef7]
00d2bab3  41b804000000            MOV R8D,0x4
00d2bab9  e882c7fdff              CALL 0x00d08240
00d2babe  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d2bac6  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d2bace  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d2bad6  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d2bade  6690                    NOP
00d2bae0  e8db426eff              CALL 0x0040fdc0
00d2bae5  488d1df4d81f00          LEA RBX,[0xf293e0]
00d2baec  4889c1                  MOV RCX,RAX
00d2baef  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00d2baf7  e884cafdff              CALL 0x00d08580
00d2bafc  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d2bb01  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d2bb05  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d2bb09  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d2bb11  90                      NOP
00d2bb12  90                      NOP
00d2bb13  bb0c000000              MOV EBX,0xc
00d2bb18  488d057ee03c00          LEA RAX,[0x10f9b9d]
00d2bb1f  90                      NOP
00d2bb20  e8db57a1ff              CALL 0x00741300
00d2bb25  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2bb2d  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2bb32  488d05c71c2200          LEA RAX,[0xf4d800]
00d2bb39  e842686eff              CALL 0x00412380
00d2bb3e  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2bb46  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d2bb4e  488d0d33263d00          LEA RCX,[0x10fe188]
00d2bb55  488908                  MOV qword ptr [RAX],RCX
00d2bb58  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d2bb60  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d2bb68  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d2bb6d  488d05eccd3000          LEA RAX,[0x1038960]
00d2bb74  e8e7c26eff              CALL 0x00417e60
00d2bb79  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2bb81  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2bb89  833d50da560100          CMP dword ptr [0x022995e0],0x0
00d2bb90  750e                    JNZ 0x00d2bba0
00d2bb92  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2bb9a  eb1b                    JMP 0x00d2bbb7
00d2bba0  e81b8174ff              CALL 0x00473cc0
00d2bba5  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2bbad  498913                  MOV qword ptr [R11],RDX
00d2bbb0  4c8b00                  MOV R8,qword ptr [RAX]
00d2bbb3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2bbb7  488910                  MOV qword ptr [RAX],RDX
00d2bbba  31c0                    XOR EAX,EAX
00d2bbbc  488d1d19813c00          LEA RBX,[0x10f3cdc]
00d2bbc3  b907000000              MOV ECX,0x7
00d2bbc8  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d2bbd0  488b742448              MOV RSI,qword ptr [RSP + 0x48]
00d2bbd5  e8a6d872ff              CALL 0x00459480
00d2bbda  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d2bbdf  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d2bbe7  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d2bbec  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d2bbf0  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d2bbf4  4c89842498000000        MOV qword ptr [RSP + 0x98],R8
00d2bbfc  90                      NOP
00d2bbfd  488d05e0ef3c00          LEA RAX,[0x10fabe4]
00d2bc04  bb0d000000              MOV EBX,0xd
00d2bc09  e8f256a1ff              CALL 0x00741300
00d2bc0e  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2bc16  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2bc1b  488d05de1b2200          LEA RAX,[0xf4d800]
00d2bc22  e859676eff              CALL 0x00412380
00d2bc27  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d2bc2c  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2bc30  833da9d9560100          CMP dword ptr [0x022995e0],0x0
00d2bc37  750a                    JNZ 0x00d2bc43
00d2bc39  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d2bc41  eb10                    JMP 0x00d2bc53
00d2bc43  e8588074ff              CALL 0x00473ca0
00d2bc48  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d2bc50  498913                  MOV qword ptr [R11],RDX
00d2bc53  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2bc5b  488910                  MOV qword ptr [RAX],RDX
00d2bc5e  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d2bc66  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d2bc6e  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d2bc73  488d05e6cc3000          LEA RAX,[0x1038960]
00d2bc7a  e8e1c16eff              CALL 0x00417e60
00d2bc7f  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2bc87  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2bc8f  833d4ad9560100          CMP dword ptr [0x022995e0],0x0
00d2bc96  750a                    JNZ 0x00d2bca2
00d2bc98  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d2bca0  eb17                    JMP 0x00d2bcb9
00d2bca2  e8198074ff              CALL 0x00473cc0
00d2bca7  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d2bcaf  49890b                  MOV qword ptr [R11],RCX
00d2bcb2  488b10                  MOV RDX,qword ptr [RAX]
00d2bcb5  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2bcb9  488908                  MOV qword ptr [RAX],RCX
00d2bcbc  488b0d0d6a5101          MOV RCX,qword ptr [0x022426d0]
00d2bcc3  488b150e6a5101          MOV RDX,qword ptr [0x022426d8]
00d2bcca  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2bccf  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d2bcd3  833d06d9560100          CMP dword ptr [0x022995e0],0x0
00d2bcda  7414                    JZ 0x00d2bcf0
00d2bcdc  0f1f4000                NOP dword ptr [RAX]
00d2bce0  e8db7f74ff              CALL 0x00473cc0
00d2bce5  498913                  MOV qword ptr [R11],RDX
00d2bce8  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d2bcec  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2bcf0  48895360                MOV qword ptr [RBX + 0x60],RDX
00d2bcf4  48c78424b000000000000000  MOV qword ptr [RSP + 0xb0],0x0
00d2bd00  488d05d9e22a00          LEA RAX,[0xfd9fe0]
00d2bd07  e874666eff              CALL 0x00412380
00d2bd0c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d2bd14  488d0da59affff          LEA RCX,[0xd257c0]
00d2bd1b  488908                  MOV qword ptr [RAX],RCX
00d2bd1e  488d05db732c00          LEA RAX,[0xff3100]
00d2bd25  e856666eff              CALL 0x00412380
00d2bd2a  48c70000000000          MOV qword ptr [RAX],0x0
00d2bd31  48c740180d000000        MOV qword ptr [RAX + 0x18],0xd
00d2bd39  488d0d39f73c00          LEA RCX,[0x10fb479]
00d2bd40  48894810                MOV qword ptr [RAX + 0x10],RCX
00d2bd44  833d95d8560100          CMP dword ptr [0x022995e0],0x0
00d2bd4b  750a                    JNZ 0x00d2bd57
00d2bd4d  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d2bd55  eb18                    JMP 0x00d2bd6f
00d2bd57  e8647f74ff              CALL 0x00473cc0
00d2bd5c  498903                  MOV qword ptr [R11],RAX
00d2bd5f  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d2bd67  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d2bd6b  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2bd6f  48894208                MOV qword ptr [RDX + 0x8],RAX
00d2bd73  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d2bd7b  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d2bd80  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d2bd87  4c8d4301                LEA R8,[RBX + 0x1]
00d2bd8b  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d2bd92  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d2bd99  4c39c1                  CMP RCX,R8
00d2bd9c  7321                    JNC 0x00d2bdbf
00d2bd9e  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2bda3  4c89c3                  MOV RBX,R8
00d2bda6  bf01000000              MOV EDI,0x1
00d2bdab  488d356e8a2500          LEA RSI,[0xf84820]
00d2bdb2  e8299972ff              CALL 0x004556e0
00d2bdb7  4989d8                  MOV R8,RBX
00d2bdba  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d2bdbf  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d2bdc4  4c89442468              MOV qword ptr [RSP + 0x68],R8
00d2bdc9  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d2bdd1  4889da                  MOV RDX,RBX
00d2bdd4  4829cb                  SUB RBX,RCX
00d2bdd7  4929d0                  SUB R8,RDX
00d2bdda  48c1e203                SHL RDX,0x3
00d2bdde  48c1fb3f                SAR RBX,0x3f
00d2bde2  4821da                  AND RDX,RBX
00d2bde5  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d2bde9  488dbc24b0000000        LEA RDI,[RSP + 0xb0]
00d2bdf1  be01000000              MOV ESI,0x1
00d2bdf6  488d05238a2500          LEA RAX,[0xf84820]
00d2bdfd  4c89c1                  MOV RCX,R8
00d2be00  e85bce6eff              CALL 0x00418c60
00d2be05  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d2be0a  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d2be0f  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d2be16  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d2be1b  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d2be22  833db7d7560100          CMP dword ptr [0x022995e0],0x0
00d2be29  750a                    JNZ 0x00d2be35
00d2be2b  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d2be33  eb1b                    JMP 0x00d2be50
00d2be35  e8867e74ff              CALL 0x00473cc0
00d2be3a  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d2be42  49890b                  MOV qword ptr [R11],RCX
00d2be45  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d2be4c  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2be50  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d2be57  e804e7fdff              CALL 0x00d0a560
00d2be5c  0f1f4000                NOP dword ptr [RAX]
00d2be60  4885ff                  TEST RDI,RDI
00d2be63  0f846a010000            JZ 0x00d2bfd3
00d2be69  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d2be6e  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00d2be76  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2be7b  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d2be83  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d2be88  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d2be8c  4889f0                  MOV RAX,RSI
00d2be8f  ffd1                    CALL RCX
00d2be91  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2be99  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2be9e  488d057b042200          LEA RAX,[0xf4c320]
00d2bea5  e8d6646eff              CALL 0x00412380
00d2beaa  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d2beb2  488d0d07e62000          LEA RCX,[0xf3a4c0]
00d2beb9  488908                  MOV qword ptr [RAX],RCX
00d2bebc  488d15ed89dc00          LEA RDX,[0x1af48b0]
00d2bec3  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2bec7  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d2becc  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d2bed4  e8473e6eff              CALL 0x0040fd20
00d2bed9  488d0de0e52000          LEA RCX,[0xf3a4c0]
00d2bee0  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d2bee8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2beec  833dedd6560100          CMP dword ptr [0x022995e0],0x0
00d2bef3  7410                    JZ 0x00d2bf05
00d2bef5  e8c67d74ff              CALL 0x00473cc0
00d2befa  498903                  MOV qword ptr [R11],RAX
00d2befd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d2bf01  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2bf05  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2bf09  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d2bf11  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d2bf19  4889d1                  MOV RCX,RDX
00d2bf1c  bf02000000              MOV EDI,0x2
00d2bf21  4889fe                  MOV RSI,RDI
00d2bf24  e877fffeff              CALL 0x00d1bea0
00d2bf29  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d2bf2e  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d2bf36  488d0d663d3d00          LEA RCX,[0x10ffca3]
00d2bf3d  bf11000000              MOV EDI,0x11
00d2bf42  e8f9b2d2ff              CALL 0x00a57240
00d2bf47  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d2bf4f  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00d2bf57  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d2bf5c  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00d2bf64  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2bf69  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00d2bf71  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d2bf79  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00d2bf81  48c7442438a0270000      MOV qword ptr [RSP + 0x38],0x27a0
00d2bf8a  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2bf8f  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d2bf97  4c8b02                  MOV R8,qword ptr [RDX]
00d2bf9a  41ffd0                  CALL R8
00d2bf9d  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d2bfa2  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00d2bfaa  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00d2bfb2  488bb424f8000000        MOV RSI,qword ptr [RSP + 0xf8]
00d2bfba  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d2bfc2  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d2bfca  4881c420010000          ADD RSP,0x120
00d2bfd1  5d                      POP RBP
00d2bfd2  c3                      RET
00d2bfd3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d2bfdb  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00d2bfe3  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00d2bfeb  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00d2bff4  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d2bffd  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2c002  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d2c00a  488b02                  MOV RAX,qword ptr [RDX]
00d2c00d  ffd0                    CALL RAX
00d2c00f  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d2c014  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00d2c01c  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d2c024  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00d2c02c  488bb424f8000000        MOV RSI,qword ptr [RSP + 0xf8]
00d2c034  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d2c03c  4881c420010000          ADD RSP,0x120
00d2c043  5d                      POP RBP
00d2c044  c3                      RET
00d2c081  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2c086  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2c08b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2c090  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2c095  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d2c09a  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d2c09f  44884c2438              MOV byte ptr [RSP + 0x38],R9B
00d2c0a4  e8375d74ff              CALL 0x00471de0
00d2c0a9  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2c0ae  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2c0b3  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2c0b8  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2c0bd  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d2c0c2  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d2c0c7  440fb64c2438            MOVZX R9D,byte ptr [RSP + 0x38]
00d2c0cd  e9eef8ffff              JMP 0x00d2b9c0
