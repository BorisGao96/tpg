// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimit
// function_id: FUNC-0xe45320
// entry: 0xe45320  body_end(excl): 0xe4666c
// instructions: 871

00e45320  4c8da424a8f6ffff        LEA R12,[RSP + -0x958]
00e45328  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4532c  0f8613130000            JBE 0x00e46645
00e45332  55                      PUSH RBP
00e45333  4889e5                  MOV RBP,RSP
00e45336  4881ecd0090000          SUB RSP,0x9d0
00e4533d  48899c24e8090000        MOV qword ptr [RSP + 0x9e8],RBX
00e45345  48898c24f0090000        MOV qword ptr [RSP + 0x9f0],RCX
00e4534d  48898424e0090000        MOV qword ptr [RSP + 0x9e0],RAX
00e45355  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e4535c  4889c8                  MOV RAX,RCX
00e4535f  90                      NOP
00e45360  ffd2                    CALL RDX
00e45362  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e45367  7508                    JNZ 0x00e45371
00e45369  31c0                    XOR EAX,EAX
00e4536b  31db                    XOR EBX,EBX
00e4536d  31c9                    XOR ECX,ECX
00e4536f  eb42                    JMP 0x00e453b3
00e45371  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45379  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e45380  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45388  ffd2                    CALL RDX
00e4538a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4538e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e45392  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00e4539a  488d05ff061600          LEA RAX,[0xfa5aa0]
00e453a1  e8daaa5cff              CALL 0x0040fe80
00e453a6  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e453ae  e86dc763ff              CALL 0x00481b20
00e453b3  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00e453bb  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e453c3  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e453cb  488d050e062800          LEA RAX,[0x10c59e0]
00e453d2  e8a9cf5cff              CALL 0x00412380
00e453d7  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e453df  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00e453e7  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e453ef  488d3d6a030d00          LEA RDI,[0xf15760]
00e453f6  4889c6                  MOV RSI,RAX
00e453f9  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e45401  e8fa5f6dff              CALL 0x0051b400
00e45406  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e4540e  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e45412  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00e45416  488b5120                MOV RDX,qword ptr [RCX + 0x20]
00e4541a  4889d1                  MOV RCX,RDX
00e4541d  0f1f00                  NOP dword ptr [RAX]
00e45420  e8bbf5ffff              CALL 0x00e449e0
00e45425  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e4542d  48895a18                MOV qword ptr [RDX + 0x18],RBX
00e45431  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e45435  833da441450100          CMP dword ptr [0x022995e0],0x0
00e4543c  7412                    JZ 0x00e45450
00e4543e  6690                    NOP
00e45440  e87be862ff              CALL 0x00473cc0
00e45445  498903                  MOV qword ptr [R11],RAX
00e45448  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e4544c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e45450  48894210                MOV qword ptr [RDX + 0x10],RAX
00e45454  488d0585052800          LEA RAX,[0x10c59e0]
00e4545b  4889d3                  MOV RBX,RDX
00e4545e  6690                    NOP
00e45460  e85ba65cff              CALL 0x0040fac0
00e45465  4889c3                  MOV RBX,RAX
00e45468  488d0571052800          LEA RAX,[0x10c59e0]
00e4546f  e8ecc76dff              CALL 0x00521c60
00e45474  4889d9                  MOV RCX,RBX
00e45477  4889c3                  MOV RBX,RAX
00e4547a  31c0                    XOR EAX,EAX
00e4547c  0f1f4000                NOP dword ptr [RAX]
00e45480  e87b4361ff              CALL 0x00459800
00e45485  e896a85cff              CALL 0x0040fd20
00e4548a  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45492  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45499  488d1d9f012b00          LEA RBX,[0x10f563f]
00e454a0  488d3d19500f00          LEA RDI,[0xf3a4c0]
00e454a7  4889c6                  MOV RSI,RAX
00e454aa  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e454b2  b908000000              MOV ECX,0x8
00e454b7  ffd2                    CALL RDX
00e454b9  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e454c1  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e454c8  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e454d0  ffd2                    CALL RDX
00e454d2  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e454da  488d05ff521c00          LEA RAX,[0x100a7e0]
00e454e1  e89ace5cff              CALL 0x00412380
00e454e6  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e454ee  48894808                MOV qword ptr [RAX + 0x8],RCX
00e454f2  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e454fa  48894810                MOV qword ptr [RAX + 0x10],RCX
00e454fe  833ddb40450100          CMP dword ptr [0x022995e0],0x0
00e45505  750a                    JNZ 0x00e45511
00e45507  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e4550f  eb10                    JMP 0x00e45521
00e45511  e88ae762ff              CALL 0x00473ca0
00e45516  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e4551e  498913                  MOV qword ptr [R11],RDX
00e45521  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e45529  488910                  MOV qword ptr [RAX],RDX
00e4552c  488d1d6d15cb00          LEA RBX,[0x1af6aa0]
00e45533  4889c1                  MOV RCX,RAX
00e45536  488d05630a1600          LEA RAX,[0xfa5fa0]
00e4553d  0f1f00                  NOP dword ptr [RAX]
00e45540  e83baa5cff              CALL 0x0040ff80
00e45545  4885c0                  TEST RAX,RAX
00e45548  7445                    JZ 0x00e4558f
00e4554a  440f11bc2490030000      MOVUPS xmmword ptr [RSP + 0x390],XMM15
00e45553  488d0d4615cb00          LEA RCX,[0x1af6aa0]
00e4555a  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e45562  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e4556a  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e45572  488d0567491c00          LEA RAX,[0x1009ee0]
00e45579  488d9c2490030000        LEA RBX,[RSP + 0x390]
00e45581  e83aa55cff              CALL 0x0040fac0
00e45586  488d0d0b5ecb00          LEA RCX,[0x1afb398]
00e4558d  eb43                    JMP 0x00e455d2
00e4558f  440f11bc2480030000      MOVUPS xmmword ptr [RSP + 0x380],XMM15
00e45598  488d0d0115cb00          LEA RCX,[0x1af6aa0]
00e4559f  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00e455a7  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e455af  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e455b7  488d05c2741b00          LEA RAX,[0xffca80]
00e455be  488d9c2480030000        LEA RBX,[RSP + 0x380]
00e455c6  e8f5a45cff              CALL 0x0040fac0
00e455cb  488d0dee5dcb00          LEA RCX,[0x1afb3c0]
00e455d2  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e455da  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e455de  833dfb3f450100          CMP dword ptr [0x022995e0],0x0
00e455e5  7410                    JZ 0x00e455f7
00e455e7  e8d4e662ff              CALL 0x00473cc0
00e455ec  498903                  MOV qword ptr [R11],RAX
00e455ef  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e455f3  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e455f7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e455fb  488d05de032800          LEA RAX,[0x10c59e0]
00e45602  e879cd5cff              CALL 0x00412380
00e45607  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e4560f  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45617  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4561e  488d1d3b010d00          LEA RBX,[0xf15760]
00e45625  4889c6                  MOV RSI,RAX
00e45628  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45630  4889f1                  MOV RCX,RSI
00e45633  ffd2                    CALL RDX
00e45635  4885c0                  TEST RAX,RAX
00e45638  0f841e010000            JZ 0x00e4575c
00e4563e  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e45642  4889d8                  MOV RAX,RBX
00e45645  ffd1                    CALL RCX
00e45647  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00e4564f  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00e45657  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e4565f  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e45666  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e4566e  ffd2                    CALL RDX
00e45670  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e45678  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e45680  488d05996c1000          LEA RAX,[0xf4c320]
00e45687  e8f4cc5cff              CALL 0x00412380
00e4568c  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e45694  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00e4569c  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00e456a4  e877a65cff              CALL 0x0040fd20
00e456a9  488d0d104e0f00          LEA RCX,[0xf3a4c0]
00e456b0  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e456b8  48890a                  MOV qword ptr [RDX],RCX
00e456bb  833d1e3f450100          CMP dword ptr [0x022995e0],0x0
00e456c2  7410                    JZ 0x00e456d4
00e456c4  e8f7e562ff              CALL 0x00473cc0
00e456c9  498903                  MOV qword ptr [R11],RAX
00e456cc  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e456d0  49897308                MOV qword ptr [R11 + 0x8],RSI
00e456d4  48894208                MOV qword ptr [RDX + 0x8],RAX
00e456d8  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e456e0  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00e456e8  e833a65cff              CALL 0x0040fd20
00e456ed  488d0dcc4d0f00          LEA RCX,[0xf3a4c0]
00e456f4  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e456fc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e45700  833dd93e450100          CMP dword ptr [0x022995e0],0x0
00e45707  7410                    JZ 0x00e45719
00e45709  e8b2e562ff              CALL 0x00473cc0
00e4570e  498903                  MOV qword ptr [R11],RAX
00e45711  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e45715  4d894308                MOV qword ptr [R11 + 0x8],R8
00e45719  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4571d  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e45725  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e4572d  4889d1                  MOV RCX,RDX
00e45730  bf02000000              MOV EDI,0x2
00e45735  4889fe                  MOV RSI,RDI
00e45738  e86367edff              CALL 0x00d1bea0
00e4573d  b890010000              MOV EAX,0x190
00e45742  bbe9030000              MOV EBX,0x3e9
00e45747  488d0d8e422d00          LEA RCX,[0x11199dc]
00e4574e  bf24000000              MOV EDI,0x24
00e45753  4881c4d0090000          ADD RSP,0x9d0
00e4575a  5d                      POP RBP
00e4575b  c3                      RET
00e4575c  488d057d022800          LEA RAX,[0x10c59e0]
00e45763  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00e4576b  e850a35cff              CALL 0x0040fac0
00e45770  4889c3                  MOV RBX,RAX
00e45773  488d0566022800          LEA RAX,[0x10c59e0]
00e4577a  e8e1c46dff              CALL 0x00521c60
00e4577f  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00e45787  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e4578f  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e45797  488b9424e8090000        MOV RDX,qword ptr [RSP + 0x9e8]
00e4579f  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e457a6  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e457ae  ffd6                    CALL RSI
00e457b0  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e457b8  488d0521501c00          LEA RAX,[0x100a7e0]
00e457bf  90                      NOP
00e457c0  e8bbcb5cff              CALL 0x00412380
00e457c5  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e457cd  48894808                MOV qword ptr [RAX + 0x8],RCX
00e457d1  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e457d9  48894810                MOV qword ptr [RAX + 0x10],RCX
00e457dd  833dfc3d450100          CMP dword ptr [0x022995e0],0x0
00e457e4  750a                    JNZ 0x00e457f0
00e457e6  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e457ee  eb10                    JMP 0x00e45800
00e457f0  e8abe462ff              CALL 0x00473ca0
00e457f5  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e457fd  498913                  MOV qword ptr [R11],RDX
00e45800  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e45808  488910                  MOV qword ptr [RAX],RDX
00e4580b  488d1d8e12cb00          LEA RBX,[0x1af6aa0]
00e45812  4889c1                  MOV RCX,RAX
00e45815  488d0584071600          LEA RAX,[0xfa5fa0]
00e4581c  0f1f4000                NOP dword ptr [RAX]
00e45820  e85ba75cff              CALL 0x0040ff80
00e45825  4885c0                  TEST RAX,RAX
00e45828  743c                    JZ 0x00e45866
00e4582a  488d0d6f12cb00          LEA RCX,[0x1af6aa0]
00e45831  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e45839  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e45841  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e45849  488d0590461c00          LEA RAX,[0x1009ee0]
00e45850  488d9c2490030000        LEA RBX,[RSP + 0x390]
00e45858  e863a25cff              CALL 0x0040fac0
00e4585d  488d0d345bcb00          LEA RCX,[0x1afb398]
00e45864  eb3a                    JMP 0x00e458a0
00e45866  488d0d3312cb00          LEA RCX,[0x1af6aa0]
00e4586d  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00e45875  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e4587d  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00e45885  488d05f4711b00          LEA RAX,[0xffca80]
00e4588c  488d9c2480030000        LEA RBX,[RSP + 0x380]
00e45894  e827a25cff              CALL 0x0040fac0
00e45899  488d0d205bcb00          LEA RCX,[0x1afb3c0]
00e458a0  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e458a8  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e458ac  833d2d3d450100          CMP dword ptr [0x022995e0],0x0
00e458b3  7410                    JZ 0x00e458c5
00e458b5  e806e462ff              CALL 0x00473cc0
00e458ba  498903                  MOV qword ptr [R11],RAX
00e458bd  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e458c1  49897308                MOV qword ptr [R11 + 0x8],RSI
00e458c5  48894248                MOV qword ptr [RDX + 0x48],RAX
00e458c9  488b9424e0090000        MOV RDX,qword ptr [RSP + 0x9e0]
00e458d1  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e458d5  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e458d9  488b7648                MOV RSI,qword ptr [RSI + 0x48]
00e458dd  488d1d7d642b00          LEA RBX,[0x10fbd61]
00e458e4  b90e000000              MOV ECX,0xe
00e458e9  ffd6                    CALL RSI
00e458eb  4883fb01                CMP RBX,0x1
00e458ef  7505                    JNZ 0x00e458f6
00e458f1  803831                  CMP byte ptr [RAX],0x31
00e458f4  741f                    JZ 0x00e45915
00e458f6  b893010000              MOV EAX,0x193
00e458fb  bbea030000              MOV EBX,0x3ea
00e45900  488d0dc2552b00          LEA RCX,[0x10faec9]
00e45907  bf0d000000              MOV EDI,0xd
00e4590c  4881c4d0090000          ADD RSP,0x9d0
00e45913  5d                      POP RBP
00e45914  c3                      RET
00e45915  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e4591d  488b01                  MOV RAX,qword ptr [RCX]
00e45920  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e45924  e8f7a35cff              CALL 0x0040fd20
00e45929  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45931  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45938  488d1d83952a00          LEA RBX,[0x10eeec2]
00e4593f  488d3d7a4b0f00          LEA RDI,[0xf3a4c0]
00e45946  4889c6                  MOV RSI,RAX
00e45949  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45951  b905000000              MOV ECX,0x5
00e45956  ffd2                    CALL RDX
00e45958  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e45960  488b8138010000          MOV RAX,qword ptr [RCX + 0x138]
00e45967  488b9940010000          MOV RBX,qword ptr [RCX + 0x140]
00e4596e  e8ada35cff              CALL 0x0040fd20
00e45973  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e4597b  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45982  488d1db73f2a00          LEA RBX,[0x10e9940]
00e45989  488d3d304b0f00          LEA RDI,[0xf3a4c0]
00e45990  4889c6                  MOV RSI,RAX
00e45993  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e4599b  b903000000              MOV ECX,0x3
00e459a0  ffd2                    CALL RDX
00e459a2  488b8c24e0090000        MOV RCX,qword ptr [RSP + 0x9e0]
00e459aa  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e459ae  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00e459b2  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e459ba  488d05dffa1500          LEA RAX,[0xfa54a0]
00e459c1  e8baa45cff              CALL 0x0040fe80
00e459c6  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e459ce  488bb940010000          MOV RDI,qword ptr [RCX + 0x140]
00e459d5  488b9138010000          MOV RDX,qword ptr [RCX + 0x138]
00e459dc  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e459e4  4889d1                  MOV RCX,RDX
00e459e7  e874e7ffff              CALL 0x00e44160
00e459ec  4889bc2468020000        MOV qword ptr [RSP + 0x268],RDI
00e459f4  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e459fc  4c89842490020000        MOV qword ptr [RSP + 0x290],R8
00e45a04  4889b42440030000        MOV qword ptr [RSP + 0x340],RSI
00e45a0c  e80fa35cff              CALL 0x0040fd20
00e45a11  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45a19  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45a20  488d1d193f2a00          LEA RBX,[0x10e9940]
00e45a27  488d3d924a0f00          LEA RDI,[0xf3a4c0]
00e45a2e  4889c6                  MOV RSI,RAX
00e45a31  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45a39  b903000000              MOV ECX,0x3
00e45a3e  6690                    NOP
00e45a40  ffd2                    CALL RDX
00e45a42  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00e45a4a  4885db                  TEST RBX,RBX
00e45a4d  743c                    JZ 0x00e45a8b
00e45a4f  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e45a57  e8c4a25cff              CALL 0x0040fd20
00e45a5c  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45a64  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45a6b  488d1de7422b00          LEA RBX,[0x10f9d59]
00e45a72  488d3d474a0f00          LEA RDI,[0xf3a4c0]
00e45a79  4889c6                  MOV RSI,RAX
00e45a7c  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45a84  b90c000000              MOV ECX,0xc
00e45a89  ffd2                    CALL RDX
00e45a8b  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00e45a93  4885db                  TEST RBX,RBX
00e45a96  743c                    JZ 0x00e45ad4
00e45a98  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e45aa0  e87ba25cff              CALL 0x0040fd20
00e45aa5  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45aad  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45ab4  488d1d8cfb2a00          LEA RBX,[0x10f5647]
00e45abb  488d3dfe490f00          LEA RDI,[0xf3a4c0]
00e45ac2  4889c6                  MOV RSI,RAX
00e45ac5  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45acd  b908000000              MOV ECX,0x8
00e45ad2  ffd2                    CALL RDX
00e45ad4  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e45adc  488b8148010000          MOV RAX,qword ptr [RCX + 0x148]
00e45ae3  488b9950010000          MOV RBX,qword ptr [RCX + 0x150]
00e45aea  e831a25cff              CALL 0x0040fd20
00e45aef  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45af7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e45afe  488d1d5af92a00          LEA RBX,[0x10f545f]
00e45b05  488d3db4490f00          LEA RDI,[0xf3a4c0]
00e45b0c  4889c6                  MOV RSI,RAX
00e45b0f  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45b17  b908000000              MOV ECX,0x8
00e45b1c  ffd2                    CALL RDX
00e45b1e  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e45b26  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e45b2e  e8ed4fedff              CALL 0x00d1ab20
00e45b33  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e45b3b  488b91e0000000          MOV RDX,qword ptr [RCX + 0xe0]
00e45b42  4885d2                  TEST RDX,RDX
00e45b45  7409                    JZ 0x00e45b50
00e45b47  4c8b02                  MOV R8,qword ptr [RDX]
00e45b4a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e45b4e  eb05                    JMP 0x00e45b55
00e45b50  31d2                    XOR EDX,EDX
00e45b52  4531c0                  XOR R8D,R8D
00e45b55  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e45b5d  4c89842400030000        MOV qword ptr [RSP + 0x300],R8
00e45b65  440f11bc2448050000      MOVUPS xmmword ptr [RSP + 0x548],XMM15
00e45b6e  488dbc2450050000        LEA RDI,[RSP + 0x550]
00e45b76  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e45b7f  90                      NOP
00e45b80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e45b85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e45b8a  e8f3e762ff              CALL 0x00474382
00e45b8f  488b6d00                MOV RBP,qword ptr [RBP]
00e45b93  4c8b8c24e0090000        MOV R9,qword ptr [RSP + 0x9e0]
00e45b9b  4d8b5118                MOV R10,qword ptr [R9 + 0x18]
00e45b9f  4d8b5920                MOV R11,qword ptr [R9 + 0x20]
00e45ba3  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e45ba7  488b8c24f0090000        MOV RCX,qword ptr [RSP + 0x9f0]
00e45baf  4889c7                  MOV RDI,RAX
00e45bb2  4889de                  MOV RSI,RBX
00e45bb5  4c89d8                  MOV RAX,R11
00e45bb8  488b9c24e8090000        MOV RBX,qword ptr [RSP + 0x9e8]
00e45bc0  41ffd2                  CALL R10
00e45bc3  488b1424                MOV RDX,qword ptr [RSP]
00e45bc7  4889942448050000        MOV qword ptr [RSP + 0x548],RDX
00e45bcf  488dbc2450050000        LEA RDI,[RSP + 0x550]
00e45bd7  488d742408              LEA RSI,[RSP + 0x8]
00e45bdc  0f1f4000                NOP dword ptr [RAX]
00e45be0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e45be5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e45bea  e8e1ea62ff              CALL 0x004746d0
00e45bef  488b6d00                MOV RBP,qword ptr [RBP]
00e45bf3  488b942448050000        MOV RDX,qword ptr [RSP + 0x548]
00e45bfb  48899424c0040000        MOV qword ptr [RSP + 0x4c0],RDX
00e45c03  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e45c0b  488db42450050000        LEA RSI,[RSP + 0x550]
00e45c13  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e45c1c  0f1f4000                NOP dword ptr [RAX]
00e45c20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e45c25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e45c2a  e8a1ea62ff              CALL 0x004746d0
00e45c2f  488b6d00                MOV RBP,qword ptr [RBP]
00e45c33  4885c0                  TEST RAX,RAX
00e45c36  0f85c6000000            JNZ 0x00e45d02
00e45c3c  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00e45c44  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e45c49  488d6c24f0              LEA RBP,[RSP + -0x10]
00e45c4e  e8a5e662ff              CALL 0x004742f8
00e45c53  488b6d00                MOV RBP,qword ptr [RBP]
00e45c57  e80415edff              CALL 0x00d17160
00e45c5c  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00e45c64  4889e6                  MOV RSI,RSP
00e45c67  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e45c6c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e45c71  e80ae962ff              CALL 0x00474580
00e45c76  488b6d00                MOV RBP,qword ptr [RBP]
00e45c7a  488dbc24d0050000        LEA RDI,[RSP + 0x5d0]
00e45c82  488db424d0070000        LEA RSI,[RSP + 0x7d0]
00e45c8a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e45c8f  488d6c24f0              LEA RBP,[RSP + -0x10]
00e45c94  e8e7e862ff              CALL 0x00474580
00e45c99  488b6d00                MOV RBP,qword ptr [RBP]
00e45c9d  0f1f00                  NOP dword ptr [RAX]
00e45ca0  4885c0                  TEST RAX,RAX
00e45ca3  7404                    JZ 0x00e45ca9
00e45ca5  31d2                    XOR EDX,EDX
00e45ca7  eb23                    JMP 0x00e45ccc
00e45ca9  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e45cb1  488d05e8671400          LEA RAX,[0xf8c4a0]
00e45cb8  488d0db0602b00          LEA RCX,[0x10fbd6f]
00e45cbf  bf0e000000              MOV EDI,0xe
00e45cc4  e8f7195dff              CALL 0x004176c0
00e45cc9  0fb610                  MOVZX EDX,byte ptr [RAX]
00e45ccc  88942407020000          MOV byte ptr [RSP + 0x207],DL
00e45cd3  488bb424f0040000        MOV RSI,qword ptr [RSP + 0x4f0]
00e45cdb  488bbc24f8040000        MOV RDI,qword ptr [RSP + 0x4f8]
00e45ce3  4889bc24b0020000        MOV qword ptr [RSP + 0x2b0],RDI
00e45ceb  4c8b842478030000        MOV R8,qword ptr [RSP + 0x378]
00e45cf3  31c0                    XOR EAX,EAX
00e45cf5  b9c0d40100              MOV ECX,0x1d4c0
00e45cfa  bb64000000              MOV EBX,0x64
00e45cff  90                      NOP
00e45d00  eb3f                    JMP 0x00e45d41
00e45d02  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e45d0a  488b1d87c64101          MOV RBX,qword ptr [0x02262398]
00e45d11  488d05a8951400          LEA RAX,[0xf8f2c0]
00e45d18  e823085dff              CALL 0x00416540
00e45d1d  488b08                  MOV RCX,qword ptr [RAX]
00e45d20  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e45d24  b8f4010000              MOV EAX,0x1f4
00e45d29  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e45d31  4881c4d0090000          ADD RSP,0x9d0
00e45d38  5d                      POP RBP
00e45d39  c3                      RET
00e45d3a  4883c620                ADD RSI,0x20
00e45d3e  48ffc0                  INC RAX
00e45d41  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00e45d49  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e45d51  4839f8                  CMP RAX,RDI
00e45d54  0f8dbe000000            JGE 0x00e45e18
00e45d5a  4c8b4e08                MOV R9,qword ptr [RSI + 0x8]
00e45d5e  4c8b5610                MOV R10,qword ptr [RSI + 0x10]
00e45d62  4c8b5e18                MOV R11,qword ptr [RSI + 0x18]
00e45d66  4d394808                CMP qword ptr [R8 + 0x8],R9
00e45d6a  75ce                    JNZ 0x00e45d3a
00e45d6c  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00e45d74  4889b42448030000        MOV qword ptr [RSP + 0x348],RSI
00e45d7c  4c899c24a0020000        MOV qword ptr [RSP + 0x2a0],R11
00e45d84  4c89942498020000        MOV qword ptr [RSP + 0x298],R10
00e45d8c  488b06                  MOV RAX,qword ptr [RSI]
00e45d8f  498b18                  MOV RBX,qword ptr [R8]
00e45d92  4c89c9                  MOV RCX,R9
00e45d95  e8e6195cff              CALL 0x00407780
00e45d9a  84c0                    TEST AL,AL
00e45d9c  743d                    JZ 0x00e45ddb
00e45d9e  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e45da6  0fb6942407020000        MOVZX EDX,byte ptr [RSP + 0x207]
00e45dae  488bb42448030000        MOV RSI,qword ptr [RSP + 0x348]
00e45db6  488bbc24b0020000        MOV RDI,qword ptr [RSP + 0x2b0]
00e45dbe  4c8b842478030000        MOV R8,qword ptr [RSP + 0x378]
00e45dc6  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e45dce  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00e45dd6  e95fffffff              JMP 0x00e45d3a
00e45ddb  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e45de3  0fb6942407020000        MOVZX EDX,byte ptr [RSP + 0x207]
00e45deb  488bb42448030000        MOV RSI,qword ptr [RSP + 0x348]
00e45df3  488bbc24b0020000        MOV RDI,qword ptr [RSP + 0x2b0]
00e45dfb  4c8b842478030000        MOV R8,qword ptr [RSP + 0x378]
00e45e03  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e45e0b  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e45e13  e922ffffff              JMP 0x00e45d3a
00e45e18  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e45e20  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e45e28  e8b350edff              CALL 0x00d1aee0
00e45e2d  bb0a000000              MOV EBX,0xa
00e45e32  e8297364ff              CALL 0x0048d160
00e45e37  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00e45e3f  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e45e47  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e45e4f  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e45e56  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e45e5e  6690                    NOP
00e45e60  ffd2                    CALL RDX
00e45e62  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00e45e66  488d1d766f2b00          LEA RBX,[0x10fcde3]
00e45e6d  b90f000000              MOV ECX,0xf
00e45e72  e8498d8fff              CALL 0x0073ebc0
00e45e77  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e45e7f  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00e45e87  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e45e8f  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e45e97  e8844cedff              CALL 0x00d1ab20
00e45e9c  440f11bc2420040000      MOVUPS xmmword ptr [RSP + 0x420],XMM15
00e45ea5  440f11bc2430040000      MOVUPS xmmword ptr [RSP + 0x430],XMM15
00e45eae  440f11bc2440040000      MOVUPS xmmword ptr [RSP + 0x440],XMM15
00e45eb7  440f11bc2450040000      MOVUPS xmmword ptr [RSP + 0x450],XMM15
00e45ec0  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e45ec8  488b11                  MOV RDX,qword ptr [RCX]
00e45ecb  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e45ecf  4889942420040000        MOV qword ptr [RSP + 0x420],RDX
00e45ed7  4889b42428040000        MOV qword ptr [RSP + 0x428],RSI
00e45edf  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00e45ee7  4889942430040000        MOV qword ptr [RSP + 0x430],RDX
00e45eef  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e45ef7  4889942438040000        MOV qword ptr [RSP + 0x438],RDX
00e45eff  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e45f07  4889942440040000        MOV qword ptr [RSP + 0x440],RDX
00e45f0f  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e45f17  4889b42448040000        MOV qword ptr [RSP + 0x448],RSI
00e45f1f  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00e45f27  48899c2458040000        MOV qword ptr [RSP + 0x458],RBX
00e45f2f  488bbc24e0090000        MOV RDI,qword ptr [RSP + 0x9e0]
00e45f37  4c8b87c8000000          MOV R8,qword ptr [RDI + 0xc8]
00e45f3e  488b87d0000000          MOV RAX,qword ptr [RDI + 0xd0]
00e45f45  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e45f49  0f10842420040000        MOVUPS XMM0,xmmword ptr [RSP + 0x420]
00e45f51  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00e45f55  0f10842430040000        MOVUPS XMM0,xmmword ptr [RSP + 0x430]
00e45f5d  0f11442410              MOVUPS xmmword ptr [RSP + 0x10],XMM0
00e45f62  0f10842440040000        MOVUPS XMM0,xmmword ptr [RSP + 0x440]
00e45f6a  0f11442420              MOVUPS xmmword ptr [RSP + 0x20],XMM0
00e45f6f  0f10842450040000        MOVUPS XMM0,xmmword ptr [RSP + 0x450]
00e45f77  0f11442430              MOVUPS xmmword ptr [RSP + 0x30],XMM0
00e45f7c  488b9c24e8090000        MOV RBX,qword ptr [RSP + 0x9e8]
00e45f84  488b8c24f0090000        MOV RCX,qword ptr [RSP + 0x9f0]
00e45f8c  41ffd0                  CALL R8
00e45f8f  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e45f97  48899c24f8030000        MOV qword ptr [RSP + 0x3f8],RBX
00e45f9f  48898c2400040000        MOV qword ptr [RSP + 0x400],RCX
00e45fa7  4889bc2408040000        MOV qword ptr [RSP + 0x408],RDI
00e45faf  4889b42410040000        MOV qword ptr [RSP + 0x410],RSI
00e45fb7  4c89842418040000        MOV qword ptr [RSP + 0x418],R8
00e45fbf  0f108424f0030000        MOVUPS XMM0,xmmword ptr [RSP + 0x3f0]
00e45fc7  0f118424c0030000        MOVUPS xmmword ptr [RSP + 0x3c0],XMM0
00e45fcf  0f10842400040000        MOVUPS XMM0,xmmword ptr [RSP + 0x400]
00e45fd7  0f118424d0030000        MOVUPS xmmword ptr [RSP + 0x3d0],XMM0
00e45fdf  0f10842410040000        MOVUPS XMM0,xmmword ptr [RSP + 0x410]
00e45fe7  0f118424e0030000        MOVUPS xmmword ptr [RSP + 0x3e0],XMM0
00e45fef  4d85c9                  TEST R9,R9
00e45ff2  744a                    JZ 0x00e4603e
00e45ff4  4531c9                  XOR R9D,R9D
00e45ff7  4531d2                  XOR R10D,R10D
00e45ffa  4531db                  XOR R11D,R11D
00e45ffd  31c9                    XOR ECX,ECX
00e45fff  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e46007  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00e4600f  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e46017  488bbc2450020000        MOV RDI,qword ptr [RSP + 0x250]
00e4601f  41bd1e000000            MOV R13D,0x1e
00e46025  41bc20000000            MOV R12D,0x20
00e4602b  4c8d3d8fad2c00          LEA R15,[0x1110dc1]
00e46032  488d152cd92c00          LEA RDX,[0x1113965]
00e46039  e905020000              JMP 0x00e46243
00e4603e  4883bc24e003000000      CMP qword ptr [RSP + 0x3e0],0x0
00e46047  754a                    JNZ 0x00e46093
00e46049  4531c9                  XOR R9D,R9D
00e4604c  4531d2                  XOR R10D,R10D
00e4604f  4531db                  XOR R11D,R11D
00e46052  31c9                    XOR ECX,ECX
00e46054  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e4605c  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00e46064  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e4606c  488bbc2450020000        MOV RDI,qword ptr [RSP + 0x250]
00e46074  41bd1e000000            MOV R13D,0x1e
00e4607a  41bc20000000            MOV R12D,0x20
00e46080  4c8d3d3aad2c00          LEA R15,[0x1110dc1]
00e46087  488d15d7d82c00          LEA RDX,[0x1113965]
00e4608e  e9b0010000              JMP 0x00e46243
00e46093  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e4609b  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e460a3  e8784dedff              CALL 0x00d1ae20
00e460a8  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00e460b0  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00e460b8  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e460c0  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e460c7  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e460cf  ffd2                    CALL RDX
00e460d1  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00e460d5  488d1d076d2b00          LEA RBX,[0x10fcde3]
00e460dc  b90f000000              MOV ECX,0xf
00e460e1  e8da8a8fff              CALL 0x0073ebc0
00e460e6  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00e460ee  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e460f6  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e460fe  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e46106  e8154aedff              CALL 0x00d1ab20
00e4610b  488dbc2460040000        LEA RDI,[RSP + 0x460]
00e46113  488d7fe0                LEA RDI,[RDI + -0x20]
00e46117  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e46120  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e46125  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4612a  e85ce262ff              CALL 0x0047438b
00e4612f  488b6d00                MOV RBP,qword ptr [RBP]
00e46133  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00e4613b  48898c2468040000        MOV qword ptr [RSP + 0x468],RCX
00e46143  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e4614b  48898c2460040000        MOV qword ptr [RSP + 0x460],RCX
00e46153  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e4615b  48898c2478040000        MOV qword ptr [RSP + 0x478],RCX
00e46163  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e4616b  48898c2470040000        MOV qword ptr [RSP + 0x470],RCX
00e46173  48c784248804000001000000  MOV qword ptr [RSP + 0x488],0x1
00e4617f  488d0d9a7cca00          LEA RCX,[0x1aede20]
00e46186  48898c2480040000        MOV qword ptr [RSP + 0x480],RCX
00e4618e  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e46196  4889942498040000        MOV qword ptr [RSP + 0x498],RDX
00e4619e  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e461a6  4889942490040000        MOV qword ptr [RSP + 0x490],RDX
00e461ae  48c78424a804000001000000  MOV qword ptr [RSP + 0x4a8],0x1
00e461ba  48898c24a0040000        MOV qword ptr [RSP + 0x4a0],RCX
00e461c2  48899c24b8040000        MOV qword ptr [RSP + 0x4b8],RBX
00e461ca  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e461d2  488d8424b8020000        LEA RAX,[RSP + 0x2b8]
00e461da  488d9c2460040000        LEA RBX,[RSP + 0x460]
00e461e2  b906000000              MOV ECX,0x6
00e461e7  4889cf                  MOV RDI,RCX
00e461ea  e8513061ff              CALL 0x00459240
00e461ef  488b8c24e0030000        MOV RCX,qword ptr [RSP + 0x3e0]
00e461f7  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e461fb  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e461ff  488b7910                MOV RDI,qword ptr [RCX + 0x10]
00e46203  4c8b4118                MOV R8,qword ptr [RCX + 0x18]
00e46207  4c8b4938                MOV R9,qword ptr [RCX + 0x38]
00e4620b  4c8b5130                MOV R10,qword ptr [RCX + 0x30]
00e4620f  4c8b5908                MOV R11,qword ptr [RCX + 0x8]
00e46213  488b09                  MOV RCX,qword ptr [RCX]
00e46216  4885d2                  TEST RDX,RDX
00e46219  41bc20000000            MOV R12D,0x20
00e4621f  4c0f45e2                CMOVNZ R12,RDX
00e46223  41bd1e000000            MOV R13D,0x1e
00e46229  4c0f45ea                CMOVNZ R13,RDX
00e4622d  488d1531d72c00          LEA RDX,[0x1113965]
00e46234  480f45d6                CMOVNZ RDX,RSI
00e46238  4c8d3d82ab2c00          LEA R15,[0x1110dc1]
00e4623f  4c0f45fe                CMOVNZ R15,RSI
00e46243  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e4624b  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e46253  4c89ac2448020000        MOV qword ptr [RSP + 0x248],R13
00e4625b  4c89bc2420030000        MOV qword ptr [RSP + 0x320],R15
00e46263  4c899c2460020000        MOV qword ptr [RSP + 0x260],R11
00e4626b  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e46273  4c89a42430020000        MOV qword ptr [RSP + 0x230],R12
00e4627b  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e46283  4c89842438020000        MOV qword ptr [RSP + 0x238],R8
00e4628b  4889bc2450020000        MOV qword ptr [RSP + 0x250],RDI
00e46293  4c89d0                  MOV RAX,R10
00e46296  4c89cb                  MOV RBX,R9
00e46299  e8829a5cff              CALL 0x0040fd20
00e4629e  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e462a6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e462ad  488d1d3e6b2b00          LEA RBX,[0x10fcdf2]
00e462b4  488d3d05420f00          LEA RDI,[0xf3a4c0]
00e462bb  4889c6                  MOV RSI,RAX
00e462be  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e462c6  b90f000000              MOV ECX,0xf
00e462cb  ffd2                    CALL RDX
00e462cd  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e462d5  488b9c2460020000        MOV RBX,qword ptr [RSP + 0x260]
00e462dd  0f1f00                  NOP dword ptr [RAX]
00e462e0  e83b9a5cff              CALL 0x0040fd20
00e462e5  488b8c24e8090000        MOV RCX,qword ptr [RSP + 0x9e8]
00e462ed  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e462f4  488d1d16a72b00          LEA RBX,[0x1100a11]
00e462fb  488d3dbe410f00          LEA RDI,[0xf3a4c0]
00e46302  4889c6                  MOV RSI,RAX
00e46305  488b8424f0090000        MOV RAX,qword ptr [RSP + 0x9f0]
00e4630d  b912000000              MOV ECX,0x12
00e46312  ffd2                    CALL RDX
00e46314  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e4631c  488b39                  MOV RDI,qword ptr [RCX]
00e4631f  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e46323  4c8b4110                MOV R8,qword ptr [RCX + 0x10]
00e46327  4c8b4918                MOV R9,qword ptr [RCX + 0x18]
00e4632b  4c8b5120                MOV R10,qword ptr [RCX + 0x20]
00e4632f  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e46333  4c8b5930                MOV R11,qword ptr [RCX + 0x30]
00e46337  4c8b6138                MOV R12,qword ptr [RCX + 0x38]
00e4633b  48891424                MOV qword ptr [RSP],RDX
00e4633f  4c895c2408              MOV qword ptr [RSP + 0x8],R11
00e46344  4c89642410              MOV qword ptr [RSP + 0x10],R12
00e46349  488b8424e0090000        MOV RAX,qword ptr [RSP + 0x9e0]
00e46351  488b9c24e8090000        MOV RBX,qword ptr [RSP + 0x9e8]
00e46359  488b8c24f0090000        MOV RCX,qword ptr [RSP + 0x9f0]
00e46361  e8fae00100              CALL 0x00e64460
00e46366  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e4636e  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e46376  4883790806              CMP qword ptr [RCX + 0x8],0x6
00e4637b  7c27                    JL 0x00e463a4
00e4637d  488b01                  MOV RAX,qword ptr [RCX]
00e46380  488d1d7fc12a00          LEA RBX,[0x10f2506]
00e46387  b906000000              MOV ECX,0x6
00e4638c  e8ef135cff              CALL 0x00407780
00e46391  84c0                    TEST AL,AL
00e46393  7407                    JZ 0x00e4639c
00e46395  ba01000000              MOV EDX,0x1
00e4639a  eb26                    JMP 0x00e463c2
00e4639c  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e463a4  488b01                  MOV RAX,qword ptr [RCX]
00e463a7  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e463ab  bf06000000              MOV EDI,0x6
00e463b0  488d0d55c12a00          LEA RCX,[0x10f250c]
00e463b7  e844ee6cff              CALL 0x00515200
00e463bc  4885c0                  TEST RAX,RAX
00e463bf  0f9dc2                  SETGE DL
00e463c2  84d2                    TEST DL,DL
00e463c4  740f                    JZ 0x00e463d5
00e463c6  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e463ce  b800040000              MOV EAX,0x400
00e463d3  eb48                    JMP 0x00e4641d
00e463d5  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e463dd  48837a0803              CMP qword ptr [RDX + 0x8],0x3
00e463e2  7d04                    JGE 0x00e463e8
00e463e4  31c0                    XOR EAX,EAX
00e463e6  eb35                    JMP 0x00e4641d
00e463e8  488b02                  MOV RAX,qword ptr [RDX]
00e463eb  488d1d51352a00          LEA RBX,[0x10e9943]
00e463f2  b903000000              MOV ECX,0x3
00e463f7  e884135cff              CALL 0x00407780
00e463fc  0f1f4000                NOP dword ptr [RAX]
00e46400  84c0                    TEST AL,AL
00e46402  740f                    JZ 0x00e46413
00e46404  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e4640c  b8a00f0000              MOV EAX,0xfa0
00e46411  eb0a                    JMP 0x00e4641d
00e46413  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e4641b  31c0                    XOR EAX,EAX
00e4641d  488b8aa0000000          MOV RCX,qword ptr [RDX + 0xa0]
00e46424  4885c9                  TEST RCX,RCX
00e46427  7403                    JZ 0x00e4642c
00e46429  488b01                  MOV RAX,qword ptr [RCX]
00e4642c  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e46434  488b8a88000000          MOV RCX,qword ptr [RDX + 0x88]
00e4643b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e46440  4885c9                  TEST RCX,RCX
00e46443  7405                    JZ 0x00e4644a
00e46445  488b09                  MOV RCX,qword ptr [RCX]
00e46448  eb05                    JMP 0x00e4644f
00e4644a  b901000000              MOV ECX,0x1
00e4644f  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e46457  488b8424e8090000        MOV RAX,qword ptr [RSP + 0x9e8]
00e4645f  488b9c24f0090000        MOV RBX,qword ptr [RSP + 0x9f0]
00e46467  e8f454edff              CALL 0x00d1b960
00e4646c  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e46474  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e4647c  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00e46484  480fafca                IMUL RCX,RDX
00e46488  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e46490  440f11bc24b0030000      MOVUPS xmmword ptr [RSP + 0x3b0],XMM15
00e46499  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e464a1  488b1a                  MOV RBX,qword ptr [RDX]
00e464a4  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e464a8  488d3d49aaca00          LEA RDI,[0x1af0ef8]
00e464af  4c8b842408030000        MOV R8,qword ptr [RSP + 0x308]
00e464b7  4c8b8c2428020000        MOV R9,qword ptr [RSP + 0x228]
00e464bf  4c8d15018a2a00          LEA R10,[0x10eeec7]
00e464c6  41bb05000000            MOV R11D,0x5
00e464cc  31c0                    XOR EAX,EAX
00e464ce  4889f1                  MOV RCX,RSI
00e464d1  be01000000              MOV ESI,0x1
00e464d6  e8053161ff              CALL 0x004595e0
00e464db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e464e0  e83b985cff              CALL 0x0040fd20
00e464e5  488d0dd43f0f00          LEA RCX,[0xf3a4c0]
00e464ec  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00e464f4  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e464fc  488d05e1902c00          LEA RAX,[0x110f5e4]
00e46503  bb1d000000              MOV EBX,0x1d
00e46508  bf01000000              MOV EDI,0x1
00e4650d  4889fe                  MOV RSI,RDI
00e46510  488d8c24b0030000        LEA RCX,[RSP + 0x3b0]
00e46518  e8a39c6bff              CALL 0x005001c0
00e4651d  440f11bc24a0030000      MOVUPS xmmword ptr [RSP + 0x3a0],XMM15
00e46526  e8f5975cff              CALL 0x0040fd20
00e4652b  488d0d8e3f0f00          LEA RCX,[0xf3a4c0]
00e46532  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e4653a  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00e46542  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e4654a  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e46552  4801d1                  ADD RCX,RDX
00e46555  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e4655d  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e46562  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4656b  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e46573  31db                    XOR EBX,EBX
00e46575  31ff                    XOR EDI,EDI
00e46577  488db424a0030000        LEA RSI,[RSP + 0x3a0]
00e4657f  41b801000000            MOV R8D,0x1
00e46585  4d89c1                  MOV R9,R8
00e46588  31c9                    XOR ECX,ECX
00e4658a  e831f3c8ff              CALL 0x00ad58c0
00e4658f  0fb68c2407020000        MOVZX ECX,byte ptr [RSP + 0x207]
00e46597  84c9                    TEST CL,CL
00e46599  7415                    JZ 0x00e465b0
00e4659b  b8c8000000              MOV EAX,0xc8
00e465a0  31db                    XOR EBX,EBX
00e465a2  31c9                    XOR ECX,ECX
00e465a4  4889df                  MOV RDI,RBX
00e465a7  4881c4d0090000          ADD RSP,0x9d0
00e465ae  5d                      POP RBP
00e465af  c3                      RET
00e465b0  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e465b8  4c8b02                  MOV R8,qword ptr [RDX]
00e465bb  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e465bf  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e465c7  48891424                MOV qword ptr [RSP],RDX
00e465cb  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e465d3  4889542408              MOV qword ptr [RSP + 0x8],RDX
00e465d8  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e465e0  4889542410              MOV qword ptr [RSP + 0x10],RDX
00e465e5  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e465ed  4889542418              MOV qword ptr [RSP + 0x18],RDX
00e465f2  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e465fa  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e465ff  488b8424e0090000        MOV RAX,qword ptr [RSP + 0x9e0]
00e46607  488b9c24e8090000        MOV RBX,qword ptr [RSP + 0x9e8]
00e4660f  488b8c24f0090000        MOV RCX,qword ptr [RSP + 0x9f0]
00e46617  488bbc2408030000        MOV RDI,qword ptr [RSP + 0x308]
00e4661f  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00e46627  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e4662f  4c8b9c2450020000        MOV R11,qword ptr [RSP + 0x250]
00e46637  e844000000              CALL 0x00e46680
00e4663c  4881c4d0090000          ADD RSP,0x9d0
00e46643  5d                      POP RBP
00e46644  c3                      RET
00e46645  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4664a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4664f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e46654  e887b762ff              CALL 0x00471de0
00e46659  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4665e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e46663  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e46668  e9b3ecffff              JMP 0x00e45320
