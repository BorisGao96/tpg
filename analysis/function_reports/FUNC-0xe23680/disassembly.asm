// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream
// function_id: FUNC-0xe23680
// entry: 0xe23680  body_end(excl): 0xe241ea
// instructions: 606

00e23680  4c8da42450feffff        LEA R12,[RSP + -0x1b0]
00e23688  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2368c  0f86130b0000            JBE 0x00e241a5
00e23692  55                      PUSH RBP
00e23693  4889e5                  MOV RBP,RSP
00e23696  4881ec28020000          SUB RSP,0x228
00e2369d  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e236a5  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e236ad  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e236b5  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e236bd  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e236c5  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e236cd  4889bc2450020000        MOV qword ptr [RSP + 0x250],RDI
00e236d5  488d0584b12500          LEA RAX,[0x107e860]
00e236dc  0f1f4000                NOP dword ptr [RAX]
00e236e0  e89bec5eff              CALL 0x00412380
00e236e5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e236ed  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e236f5  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e236fd  488d3d1c1f0f00          LEA RDI,[0xf15620]
00e23704  4889c6                  MOV RSI,RAX
00e23707  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e2370f  e8ec7c6fff              CALL 0x0051b400
00e23714  488d05a56d1100          LEA RAX,[0xf3a4c0]
00e2371b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e23720  e85bec5eff              CALL 0x00412380
00e23725  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e2372d  48c70000000000          MOV qword ptr [RAX],0x0
00e23734  488d05856d1100          LEA RAX,[0xf3a4c0]
00e2373b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e23740  e83bec5eff              CALL 0x00412380
00e23745  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e2374d  48c70000000000          MOV qword ptr [RAX],0x0
00e23754  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e2375c  488b11                  MOV RDX,qword ptr [RCX]
00e2375f  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e23763  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00e2376b  31f6                    XOR ESI,ESI
00e2376d  31ff                    XOR EDI,EDI
00e2376f  4531c0                  XOR R8D,R8D
00e23772  4531c9                  XOR R9D,R9D
00e23775  4531d2                  XOR R10D,R10D
00e23778  eb49                    JMP 0x00e237c3
00e2377a  498902                  MOV qword ptr [R10],RAX
00e2377d  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e23785  4981c390000000          ADD R11,0x90
00e2378c  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e23794  48ffc6                  INC RSI
00e23797  4c8ba42490000000        MOV R12,qword ptr [RSP + 0x90]
00e2379f  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e237a7  4c89da                  MOV RDX,R11
00e237aa  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e237af  4d89c8                  MOV R8,R9
00e237b2  4989d9                  MOV R9,RBX
00e237b5  4989c2                  MOV R10,RAX
00e237b8  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e237c0  4c89e3                  MOV RBX,R12
00e237c3  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00e237c8  4c899424a0000000        MOV qword ptr [RSP + 0xa0],R10
00e237d0  4c898424a8000000        MOV qword ptr [RSP + 0xa8],R8
00e237d8  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e237dd  0f1f00                  NOP dword ptr [RAX]
00e237e0  4839de                  CMP RSI,RBX
00e237e3  0f8d7c010000            JGE 0x00e23965
00e237e9  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00e237f1  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e237f9  4989fb                  MOV R11,RDI
00e237fc  488dbc2498010000        LEA RDI,[RSP + 0x198]
00e23804  4989f4                  MOV R12,RSI
00e23807  4889d6                  MOV RSI,RDX
00e2380a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e2380f  488d6c24f0              LEA RBP,[RSP + -0x10]
00e23814  e8a90e65ff              CALL 0x004746c2
00e23819  488b6d00                MOV RBP,qword ptr [RBP]
00e2381d  4c8bac24a8010000        MOV R13,qword ptr [RSP + 0x1a8]
00e23825  4d85ed                  TEST R13,R13
00e23828  747b                    JZ 0x00e238a5
00e2382a  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00e2382e  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e23836  4181ffb8cd7807          CMP R15D,0x778cdb8
00e2383d  7448                    JZ 0x00e23887
00e2383f  90                      NOP
00e23840  4181ff76de990d          CMP R15D,0xd99de76
00e23847  7535                    JNZ 0x00e2387e
00e23849  4c8d3d90671000          LEA R15,[0xf29fe0]
00e23850  4d39fd                  CMP R13,R15
00e23853  7557                    JNZ 0x00e238ac
00e23855  4c8b2e                  MOV R13,qword ptr [RSI]
00e23858  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00e2385c  4889b42480000000        MOV qword ptr [RSP + 0x80],RSI
00e23864  31ff                    XOR EDI,EDI
00e23866  31ff                    XOR EDI,EDI
00e23868  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00e2386d  31ff                    XOR EDI,EDI
00e2386f  4889bc24b0000000        MOV qword ptr [RSP + 0xb0],RDI
00e23877  31ff                    XOR EDI,EDI
00e23879  e9d0060000              JMP 0x00e23f4e
00e2387e  4c8d3d5b671000          LEA R15,[0xf29fe0]
00e23885  eb25                    JMP 0x00e238ac
00e23887  4c8d3d326c1100          LEA R15,[0xf3a4c0]
00e2388e  4d39fd                  CMP R13,R15
00e23891  7509                    JNZ 0x00e2389c
00e23893  4c8b6e08                MOV R13,qword ptr [RSI + 0x8]
00e23897  488b36                  MOV RSI,qword ptr [RSI]
00e2389a  eb15                    JMP 0x00e238b1
00e2389c  4c8d3d3d671000          LEA R15,[0xf29fe0]
00e238a3  eb07                    JMP 0x00e238ac
00e238a5  4c8d3d34671000          LEA R15,[0xf29fe0]
00e238ac  4531ed                  XOR R13D,R13D
00e238af  31f6                    XOR ESI,ESI
00e238b1  31c0                    XOR EAX,EAX
00e238b3  4c89c3                  MOV RBX,R8
00e238b6  4c89d9                  MOV RCX,R11
00e238b9  4889f7                  MOV RDI,RSI
00e238bc  4c89ee                  MOV RSI,R13
00e238bf  90                      NOP
00e238c0  e8bb5b63ff              CALL 0x00459480
00e238c5  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e238ca  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e238d2  488bbc24b8010000        MOV RDI,qword ptr [RSP + 0x1b8]
00e238da  488bb424c0010000        MOV RSI,qword ptr [RSP + 0x1c0]
00e238e2  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e238e7  31c0                    XOR EAX,EAX
00e238e9  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e238f1  e88a5b63ff              CALL 0x00459480
00e238f6  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e238fb  4c8b8424f0000000        MOV R8,qword ptr [RSP + 0xf0]
00e23903  49895008                MOV qword ptr [R8 + 0x8],RDX
00e23907  833dd25c470100          CMP dword ptr [0x022995e0],0x0
00e2390e  750a                    JNZ 0x00e2391a
00e23910  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00e23918  eb17                    JMP 0x00e23931
00e2391a  e8a10365ff              CALL 0x00473cc0
00e2391f  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00e23927  4d890b                  MOV qword ptr [R11],R9
00e2392a  4d8b10                  MOV R10,qword ptr [R8]
00e2392d  4d895308                MOV qword ptr [R11 + 0x8],R10
00e23931  4d8908                  MOV qword ptr [R8],R9
00e23934  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e2393c  49895a08                MOV qword ptr [R10 + 0x8],RBX
00e23940  833d995c470100          CMP dword ptr [0x022995e0],0x0
00e23947  0f842dfeffff            JZ 0x00e2377a
00e2394d  e86e0365ff              CALL 0x00473cc0
00e23952  498903                  MOV qword ptr [R11],RAX
00e23955  4d8b22                  MOV R12,qword ptr [R10]
00e23958  4d896308                MOV qword ptr [R11 + 0x8],R12
00e2395c  0f1f4000                NOP dword ptr [RAX]
00e23960  e915feffff              JMP 0x00e2377a
00e23965  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e2396e  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e23977  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e23980  488d05b96c1100          LEA RAX,[0xf3a640]
00e23987  e8f4e95eff              CALL 0x00412380
00e2398c  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e23994  b902000000              MOV ECX,0x2
00e23999  488d942408010000        LEA RDX,[RSP + 0x108]
00e239a1  bb02000000              MOV EBX,0x2
00e239a6  eb16                    JMP 0x00e239be
00e239a8  488974d0e8              MOV qword ptr [RAX + RDX*0x8 + -0x18],RSI
00e239ad  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e239b5  48ff06                  INC qword ptr [RSI]
00e239b8  4889c2                  MOV RDX,RAX
00e239bb  4889f0                  MOV RAX,RSI
00e239be  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e239c3  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00e239cb  48833802                CMP qword ptr [RAX],0x2
00e239cf  0f8db8010000            JGE 0x00e23b8d
00e239d5  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e239da  488d053f5b1000          LEA RAX,[0xf29520]
00e239e1  e89ae95eff              CALL 0x00412380
00e239e6  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e239ee  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e239f6  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e239fb  31c0                    XOR EAX,EAX
00e239fd  0f1f00                  NOP dword ptr [RAX]
00e23a00  e87b6063ff              CALL 0x00459a80
00e23a05  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e23a0d  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e23a11  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e23a15  833dc45b470100          CMP dword ptr [0x022995e0],0x0
00e23a1c  7411                    JZ 0x00e23a2f
00e23a1e  6690                    NOP
00e23a20  e89b0265ff              CALL 0x00473cc0
00e23a25  498903                  MOV qword ptr [R11],RAX
00e23a28  488b32                  MOV RSI,qword ptr [RDX]
00e23a2b  49897308                MOV qword ptr [R11 + 0x8],RSI
00e23a2f  488902                  MOV qword ptr [RDX],RAX
00e23a32  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e23a3a  48833e00                CMP qword ptr [RSI],0x0
00e23a3e  6690                    NOP
00e23a40  753f                    JNZ 0x00e23a81
00e23a42  31c0                    XOR EAX,EAX
00e23a44  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e23a4c  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e23a51  e82a6063ff              CALL 0x00459a80
00e23a56  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e23a5e  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e23a62  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e23a66  833d735b470100          CMP dword ptr [0x022995e0],0x0
00e23a6d  740f                    JZ 0x00e23a7e
00e23a6f  e84c0265ff              CALL 0x00473cc0
00e23a74  498903                  MOV qword ptr [R11],RAX
00e23a77  488b0a                  MOV RCX,qword ptr [RDX]
00e23a7a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e23a7e  488902                  MOV qword ptr [RDX],RAX
00e23a81  488d0598601e00          LEA RAX,[0x1009b20]
00e23a88  e8f3e85eff              CALL 0x00412380
00e23a8d  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e23a95  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e23a9d  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e23aa1  48b8073a6da0d3063a6d    MOV RAX,0x6d3a06d3a06d3a07
00e23aab  4889d6                  MOV RSI,RDX
00e23aae  48f7ea                  IMUL RDX
00e23ab1  48c1fa07                SAR RDX,0x7
00e23ab5  4869fa2c010000          IMUL RDI,RDX,0x12c
00e23abc  4c8d4201                LEA R8,[RDX + 0x1]
00e23ac0  4839fe                  CMP RSI,RDI
00e23ac3  490f45d0                CMOVNZ RDX,R8
00e23ac7  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e23acc  488d050de92100          LEA RAX,[0x10423e0]
00e23ad3  4889d3                  MOV RBX,RDX
00e23ad6  4889d1                  MOV RCX,RDX
00e23ad9  e8221b63ff              CALL 0x00455600
00e23ade  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e23ae6  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e23aeb  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e23af3  e868ca65ff              CALL 0x00480560
00e23af8  31c0                    XOR EAX,EAX
00e23afa  e9ba020000              JMP 0x00e23db9
00e23aff  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e23b07  e894cb65ff              CALL 0x004806a0
00e23b0c  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e23b11  48ffc3                  INC RBX
00e23b14  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e23b19  4839d9                  CMP RCX,RBX
00e23b1c  720a                    JC 0x00e23b28
00e23b1e  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e23b26  eb1d                    JMP 0x00e23b45
00e23b28  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e23b30  bf01000000              MOV EDI,0x1
00e23b35  488d3504901000          LEA RSI,[0xf2cb40]
00e23b3c  0f1f4000                NOP dword ptr [RAX]
00e23b40  e89b1b63ff              CALL 0x004556e0
00e23b45  488d145b                LEA RDX,[RBX + RBX*0x2]
00e23b49  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00e23b4e  488974d0f0              MOV qword ptr [RAX + RDX*0x8 + -0x10],RSI
00e23b53  488974d0f8              MOV qword ptr [RAX + RDX*0x8 + -0x8],RSI
00e23b58  833d815a470100          CMP dword ptr [0x022995e0],0x0
00e23b5f  90                      NOP
00e23b60  750d                    JNZ 0x00e23b6f
00e23b62  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e23b6a  e939feffff              JMP 0x00e239a8
00e23b6f  e84c0165ff              CALL 0x00473cc0
00e23b74  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e23b7c  498933                  MOV qword ptr [R11],RSI
00e23b7f  488b7cd0e8              MOV RDI,qword ptr [RAX + RDX*0x8 + -0x18]
00e23b84  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e23b88  e91bfeffff              JMP 0x00e239a8
00e23b8d  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e23b95  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e23b9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e23ba0  0f8496000000            JZ 0x00e23c3c
00e23ba6  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e23bae  488b01                  MOV RAX,qword ptr [RCX]
00e23bb1  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e23bb5  e866c15eff              CALL 0x0040fd20
00e23bba  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e23bc2  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e23bc7  0f86c5010000            JBE 0x00e23d92
00e23bcd  488b13                  MOV RDX,qword ptr [RBX]
00e23bd0  488d35e9681100          LEA RSI,[0xf3a4c0]
00e23bd7  48897210                MOV qword ptr [RDX + 0x10],RSI
00e23bdb  833dfe59470100          CMP dword ptr [0x022995e0],0x0
00e23be2  7410                    JZ 0x00e23bf4
00e23be4  e8d70065ff              CALL 0x00473cc0
00e23be9  498903                  MOV qword ptr [R11],RAX
00e23bec  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e23bf0  49897308                MOV qword ptr [R11 + 0x8],RSI
00e23bf4  48894218                MOV qword ptr [RDX + 0x18],RAX
00e23bf8  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e23bfd  0f1f00                  NOP dword ptr [RAX]
00e23c00  0f8682010000            JBE 0x00e23d88
00e23c06  488b0b                  MOV RCX,qword ptr [RBX]
00e23c09  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e23c11  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e23c15  488b12                  MOV RDX,qword ptr [RDX]
00e23c18  48897128                MOV qword ptr [RCX + 0x28],RSI
00e23c1c  833dbd59470100          CMP dword ptr [0x022995e0],0x0
00e23c23  7410                    JZ 0x00e23c35
00e23c25  e8960065ff              CALL 0x00473cc0
00e23c2a  498913                  MOV qword ptr [R11],RDX
00e23c2d  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e23c31  49897308                MOV qword ptr [R11 + 0x8],RSI
00e23c35  48895120                MOV qword ptr [RCX + 0x20],RDX
00e23c39  4889d9                  MOV RCX,RBX
00e23c3c  488d051dac2500          LEA RAX,[0x107e860]
00e23c43  4889cb                  MOV RBX,RCX
00e23c46  e875be5eff              CALL 0x0040fac0
00e23c4b  4889c3                  MOV RBX,RAX
00e23c4e  488d050bac2500          LEA RAX,[0x107e860]
00e23c55  e806e06fff              CALL 0x00521c60
00e23c5a  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e23c62  4885ff                  TEST RDI,RDI
00e23c65  488bb42458020000        MOV RSI,qword ptr [RSP + 0x258]
00e23c6d  480f45de                CMOVNZ RBX,RSI
00e23c71  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e23c79  480f45ce                CMOVNZ RCX,RSI
00e23c7d  488bb42450020000        MOV RSI,qword ptr [RSP + 0x250]
00e23c85  480f45c6                CMOVNZ RAX,RSI
00e23c89  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e23c8e  31ff                    XOR EDI,EDI
00e23c90  eb07                    JMP 0x00e23c99
00e23c92  498d5318                LEA RDX,[R11 + 0x18]
00e23c96  48ffc7                  INC RDI
00e23c99  4839fe                  CMP RSI,RDI
00e23c9c  7e0f                    JLE 0x00e23cad
00e23c9e  4989d3                  MOV R11,RDX
00e23ca1  4c8b22                  MOV R12,qword ptr [RDX]
00e23ca4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e23ca8  4531c0                  XOR R8D,R8D
00e23cab  eb2b                    JMP 0x00e23cd8
00e23cad  4889df                  MOV RDI,RBX
00e23cb0  4889ce                  MOV RSI,RCX
00e23cb3  4531c0                  XOR R8D,R8D
00e23cb6  4531c9                  XOR R9D,R9D
00e23cb9  4531d2                  XOR R10D,R10D
00e23cbc  31db                    XOR EBX,EBX
00e23cbe  4889c1                  MOV RCX,RAX
00e23cc1  89d8                    MOV EAX,EBX
00e23cc3  4881c428020000          ADD RSP,0x228
00e23cca  5d                      POP RBP
00e23ccb  c3                      RET
00e23ccc  4d8d6520                LEA R12,[R13 + 0x20]
00e23cd0  49ffc0                  INC R8
00e23cd3  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e23cd8  4939d0                  CMP R8,RDX
00e23cdb  7db5                    JGE 0x00e23c92
00e23cdd  4d89e5                  MOV R13,R12
00e23ce0  4d8b7c2408              MOV R15,qword ptr [R12 + 0x8]
00e23ce5  450fb60c24              MOVZX R9D,byte ptr [R12]
00e23cea  450fb6542401            MOVZX R10D,byte ptr [R12 + 0x1]
00e23cf0  498b742410              MOV RSI,qword ptr [R12 + 0x10]
00e23cf5  4d8b642418              MOV R12,qword ptr [R12 + 0x18]
00e23cfa  4d85ff                  TEST R15,R15
00e23cfd  755f                    JNZ 0x00e23d5e
00e23cff  90                      NOP
00e23d00  4584c9                  TEST R9B,R9B
00e23d03  752f                    JNZ 0x00e23d34
00e23d05  4584d2                  TEST R10B,R10B
00e23d08  74c2                    JZ 0x00e23ccc
00e23d0a  4889df                  MOV RDI,RBX
00e23d0d  4d89f8                  MOV R8,R15
00e23d10  4489d3                  MOV EBX,R10D
00e23d13  4d89e2                  MOV R10,R12
00e23d16  4889c2                  MOV RDX,RAX
00e23d19  4489c8                  MOV EAX,R9D
00e23d1c  4989cb                  MOV R11,RCX
00e23d1f  4889d1                  MOV RCX,RDX
00e23d22  4989f4                  MOV R12,RSI
00e23d25  4c89de                  MOV RSI,R11
00e23d28  4d89e1                  MOV R9,R12
00e23d2b  4881c428020000          ADD RSP,0x228
00e23d32  5d                      POP RBP
00e23d33  c3                      RET
00e23d34  4889df                  MOV RDI,RBX
00e23d37  4d89f8                  MOV R8,R15
00e23d3a  4489d3                  MOV EBX,R10D
00e23d3d  4d89e2                  MOV R10,R12
00e23d40  4889c2                  MOV RDX,RAX
00e23d43  4489c8                  MOV EAX,R9D
00e23d46  4989cb                  MOV R11,RCX
00e23d49  4889d1                  MOV RCX,RDX
00e23d4c  4989f4                  MOV R12,RSI
00e23d4f  4c89de                  MOV RSI,R11
00e23d52  4d89e1                  MOV R9,R12
00e23d55  4881c428020000          ADD RSP,0x228
00e23d5c  5d                      POP RBP
00e23d5d  c3                      RET
00e23d5e  4889df                  MOV RDI,RBX
00e23d61  4d89f8                  MOV R8,R15
00e23d64  4489d3                  MOV EBX,R10D
00e23d67  4d89e2                  MOV R10,R12
00e23d6a  4889c2                  MOV RDX,RAX
00e23d6d  4489c8                  MOV EAX,R9D
00e23d70  4989cb                  MOV R11,RCX
00e23d73  4889d1                  MOV RCX,RDX
00e23d76  4989f4                  MOV R12,RSI
00e23d79  4c89de                  MOV RSI,R11
00e23d7c  4d89e1                  MOV R9,R12
00e23d7f  4881c428020000          ADD RSP,0x228
00e23d86  5d                      POP RBP
00e23d87  c3                      RET
00e23d88  31c0                    XOR EAX,EAX
00e23d8a  4889c1                  MOV RCX,RAX
00e23d8d  e8ce0265ff              CALL 0x00474060
00e23d92  31c0                    XOR EAX,EAX
00e23d94  4889c1                  MOV RCX,RAX
00e23d97  e8c40265ff              CALL 0x00474060
00e23d9c  48895008                MOV qword ptr [RAX + 0x8],RDX
00e23da0  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e23da5  48894810                MOV qword ptr [RAX + 0x10],RCX
00e23da9  e8924762ff              CALL 0x00448540
00e23dae  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e23db3  48052c010000            ADD RAX,0x12c
00e23db9  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e23dc1  48394108                CMP qword ptr [RCX + 0x8],RAX
00e23dc5  0f8e34fdffff            JLE 0x00e23aff
00e23dcb  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e23dd0  488d05a9062600          LEA RAX,[0x1084480]
00e23dd7  e8a4e55eff              CALL 0x00412380
00e23ddc  488d0d7d040000          LEA RCX,[0xe24260]
00e23de3  488908                  MOV qword ptr [RAX],RCX
00e23de6  833df357470100          CMP dword ptr [0x022995e0],0x0
00e23ded  751a                    JNZ 0x00e23e09
00e23def  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e23df7  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e23dff  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e23e07  eb28                    JMP 0x00e23e31
00e23e09  e8d2fe64ff              CALL 0x00473ce0
00e23e0e  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e23e16  498913                  MOV qword ptr [R11],RDX
00e23e19  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e23e21  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e23e25  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e23e2d  49897310                MOV qword ptr [R11 + 0x10],RSI
00e23e31  48895008                MOV qword ptr [RAX + 0x8],RDX
00e23e35  48895810                MOV qword ptr [RAX + 0x10],RBX
00e23e39  48897018                MOV qword ptr [RAX + 0x18],RSI
00e23e3d  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00e23e45  48897820                MOV qword ptr [RAX + 0x20],RDI
00e23e49  833d9057470100          CMP dword ptr [0x022995e0],0x0
00e23e50  750e                    JNZ 0x00e23e60
00e23e52  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00e23e5a  eb14                    JMP 0x00e23e70
00e23e60  e83bfe64ff              CALL 0x00473ca0
00e23e65  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00e23e6d  4d8903                  MOV qword ptr [R11],R8
00e23e70  4c894028                MOV qword ptr [RAX + 0x28],R8
00e23e74  4c8b4c2460              MOV R9,qword ptr [RSP + 0x60]
00e23e79  4c894838                MOV qword ptr [RAX + 0x38],R9
00e23e7d  4c894840                MOV qword ptr [RAX + 0x40],R9
00e23e81  833d5857470100          CMP dword ptr [0x022995e0],0x0
00e23e88  7522                    JNZ 0x00e23eac
00e23e8a  4c8b9424c8000000        MOV R10,qword ptr [RSP + 0xc8]
00e23e92  4c8ba42400010000        MOV R12,qword ptr [RSP + 0x100]
00e23e9a  4c8bac24e0000000        MOV R13,qword ptr [RSP + 0xe0]
00e23ea2  4c8bbc24f0000000        MOV R15,qword ptr [RSP + 0xf0]
00e23eaa  eb34                    JMP 0x00e23ee0
00e23eac  e84ffe64ff              CALL 0x00473d00
00e23eb1  4c8b9424c8000000        MOV R10,qword ptr [RSP + 0xc8]
00e23eb9  4d8913                  MOV qword ptr [R11],R10
00e23ebc  4c8ba42400010000        MOV R12,qword ptr [RSP + 0x100]
00e23ec4  4d896308                MOV qword ptr [R11 + 0x8],R12
00e23ec8  4c8bac24e0000000        MOV R13,qword ptr [RSP + 0xe0]
00e23ed0  4d896b10                MOV qword ptr [R11 + 0x10],R13
00e23ed4  4c8bbc24f0000000        MOV R15,qword ptr [RSP + 0xf0]
00e23edc  4d897b18                MOV qword ptr [R11 + 0x18],R15
00e23ee0  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e23ee8  4c895030                MOV qword ptr [RAX + 0x30],R10
00e23eec  4c896048                MOV qword ptr [RAX + 0x48],R12
00e23ef0  4c896850                MOV qword ptr [RAX + 0x50],R13
00e23ef4  4c897858                MOV qword ptr [RAX + 0x58],R15
00e23ef8  488d05e1f31d00          LEA RAX,[0x10032e0]
00e23eff  90                      NOP
00e23f00  e87be45eff              CALL 0x00412380
00e23f05  488d0df4020000          LEA RCX,[0xe24200]
00e23f0c  488908                  MOV qword ptr [RAX],RCX
00e23f0f  833dca56470100          CMP dword ptr [0x022995e0],0x0
00e23f16  750d                    JNZ 0x00e23f25
00e23f18  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e23f20  e977feffff              JMP 0x00e23d9c
00e23f25  e876fd64ff              CALL 0x00473ca0
00e23f2a  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e23f32  498913                  MOV qword ptr [R11],RDX
00e23f35  e962feffff              JMP 0x00e23d9c
00e23f3a  4983c510                ADD R13,0x10
00e23f3e  48ffc7                  INC RDI
00e23f41  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e23f46  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e23f4e  4839f7                  CMP RDI,RSI
00e23f51  0f8d43010000            JGE 0x00e2409a
00e23f57  498b4d00                MOV RCX,qword ptr [R13]
00e23f5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e23f60  4885c9                  TEST RCX,RCX
00e23f63  0f8427010000            JZ 0x00e24090
00e23f69  48897c2478              MOV qword ptr [RSP + 0x78],RDI
00e23f6e  4c89ac24b8000000        MOV qword ptr [RSP + 0xb8],R13
00e23f76  448b7910                MOV R15D,dword ptr [RCX + 0x10]
00e23f7a  498b5d08                MOV RBX,qword ptr [R13 + 0x8]
00e23f7e  6690                    NOP
00e23f80  4181ffb8cd7807          CMP R15D,0x778cdb8
00e23f87  0f859a000000            JNZ 0x00e24027
00e23f8d  4c8d3d2c651100          LEA R15,[0xf3a4c0]
00e23f94  4c39f9                  CMP RCX,R15
00e23f97  0f8581000000            JNZ 0x00e2401e
00e23f9d  488b3b                  MOV RDI,qword ptr [RBX]
00e23fa0  488b7308                MOV RSI,qword ptr [RBX + 0x8]
00e23fa4  31c0                    XOR EAX,EAX
00e23fa6  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e23fae  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e23fb3  e8c85463ff              CALL 0x00459480
00e23fb8  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e23fc0  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e23fc8  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e23fcd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e23fd5  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e23fda  4c8b9424a0000000        MOV R10,qword ptr [RSP + 0xa0]
00e23fe2  4c8b5c2458              MOV R11,qword ptr [RSP + 0x58]
00e23fe7  4c8ba42488000000        MOV R12,qword ptr [RSP + 0x88]
00e23fef  4c8bac24b8000000        MOV R13,qword ptr [RSP + 0xb8]
00e23ff7  4c8d3de25f1000          LEA R15,[0xf29fe0]
00e23ffe  4889d9                  MOV RCX,RBX
00e24001  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e24009  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e24011  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e24019  e91cffffff              JMP 0x00e23f3a
00e2401e  4c8d3ddb871600          LEA R15,[0xf8c800]
00e24025  eb5a                    JMP 0x00e24081
00e24027  4181ffa495a138          CMP R15D,0x38a195a4
00e2402e  754a                    JNZ 0x00e2407a
00e24030  4c8d3dc9871600          LEA R15,[0xf8c800]
00e24037  4c39f9                  CMP RCX,R15
00e2403a  7545                    JNZ 0x00e24081
00e2403c  488dbc2438010000        LEA RDI,[RSP + 0x138]
00e24044  488d7fe0                LEA RDI,[RDI + -0x20]
00e24048  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e2404d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24052  e8340365ff              CALL 0x0047438b
00e24057  488b6d00                MOV RBP,qword ptr [RBP]
00e2405b  4c89f8                  MOV RAX,R15
00e2405e  488d8c2438010000        LEA RCX,[RSP + 0x138]
00e24066  e855015fff              CALL 0x004141c0
00e2406b  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e24070  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e24078  eb59                    JMP 0x00e240d3
00e2407a  4c8d3d7f871600          LEA R15,[0xf8c800]
00e24081  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e24089  4c8d3d505f1000          LEA R15,[0xf29fe0]
00e24090  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e24095  e9a0feffff              JMP 0x00e23f3a
00e2409a  4c8b6c2468              MOV R13,qword ptr [RSP + 0x68]
00e2409f  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00e240a7  e905f8ffff              JMP 0x00e238b1
00e240ac  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e240b1  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e240b9  488d842438010000        LEA RAX,[RSP + 0x138]
00e240c1  e89a035fff              CALL 0x00414460
00e240c6  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e240cb  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e240d3  4883bc243801000000      CMP qword ptr [RSP + 0x138],0x0
00e240dc  745e                    JZ 0x00e2413c
00e240de  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e240e6  4c8b02                  MOV R8,qword ptr [RDX]
00e240e9  4d85c0                  TEST R8,R8
00e240ec  7443                    JZ 0x00e24131
00e240ee  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e240f6  7527                    JNZ 0x00e2411f
00e240f8  4c8d0dc1631100          LEA R9,[0xf3a4c0]
00e240ff  90                      NOP
00e24100  4d39c8                  CMP R8,R9
00e24103  7521                    JNZ 0x00e24126
00e24105  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e24109  488b3a                  MOV RDI,qword ptr [RDX]
00e2410c  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e24110  4889cb                  MOV RBX,RCX
00e24113  4889c1                  MOV RCX,RAX
00e24116  31c0                    XOR EAX,EAX
00e24118  e8635363ff              CALL 0x00459480
00e2411d  eb8d                    JMP 0x00e240ac
00e2411f  4c8d0d9a631100          LEA R9,[0xf3a4c0]
00e24126  4889c3                  MOV RBX,RAX
00e24129  4889c8                  MOV RAX,RCX
00e2412c  e97bffffff              JMP 0x00e240ac
00e24131  4889c3                  MOV RBX,RAX
00e24134  4889c8                  MOV RAX,RCX
00e24137  e970ffffff              JMP 0x00e240ac
00e2413c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e24144  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e2414c  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e24154  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e24159  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e24161  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e24166  4c8b9424a0000000        MOV R10,qword ptr [RSP + 0xa0]
00e2416e  4c8b5c2458              MOV R11,qword ptr [RSP + 0x58]
00e24173  4c8ba42488000000        MOV R12,qword ptr [RSP + 0x88]
00e2417b  4c8bac24b8000000        MOV R13,qword ptr [RSP + 0xb8]
00e24183  4c8d3d565e1000          LEA R15,[0xf29fe0]
00e2418a  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e24192  4889c1                  MOV RCX,RAX
00e24195  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e2419d  0f1f00                  NOP dword ptr [RAX]
00e241a0  e995fdffff              JMP 0x00e23f3a
00e241a5  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e241aa  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e241af  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e241b4  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e241b9  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e241be  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e241c3  e818dc64ff              CALL 0x00471de0
00e241c8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e241cd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e241d2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e241d7  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e241dc  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e241e1  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e241e6  e995f4ffff              JMP 0x00e23680
