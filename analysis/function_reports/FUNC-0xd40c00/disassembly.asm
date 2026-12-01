// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_tokenize_repo::app/internal/web/repository/api_repo/openai_tokenize_repo.(*repo).GetResult
// function_id: FUNC-0xd40c00
// entry: 0xd40c00  body_end(excl): 0xd41751
// instructions: 500

00d40c00  4c8da424e0feffff        LEA R12,[RSP + -0x120]
00d40c08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d40c0c  0f86e30a0000            JBE 0x00d416f5
00d40c12  55                      PUSH RBP
00d40c13  4889e5                  MOV RBP,RSP
00d40c16  4881ec98010000          SUB RSP,0x198
00d40c1d  66440fd6bc2490010000    MOVQ qword ptr [RSP + 0x190],XMM15
00d40c27  4889b424e8010000        MOV qword ptr [RSP + 0x1e8],RSI
00d40c2f  4889bc24e0010000        MOV qword ptr [RSP + 0x1e0],RDI
00d40c37  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00d40c3f  48899c24d0010000        MOV qword ptr [RSP + 0x1d0],RBX
00d40c47  4c89942400020000        MOV qword ptr [RSP + 0x200],R10
00d40c4f  4c898c24f8010000        MOV qword ptr [RSP + 0x1f8],R9
00d40c57  4c898424f0010000        MOV qword ptr [RSP + 0x1f0],R8
00d40c5f  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d40c64  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d40c6d  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d40c76  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d40c7f  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00d40c87  4883fa08                CMP RDX,0x8
00d40c8b  0f85b9000000            JNZ 0x00d40d4a
00d40c91  49bb6d65737361676573    MOV R11,0x736567617373656d
00d40c9b  4c8ba424b8010000        MOV R12,qword ptr [RSP + 0x1b8]
00d40ca3  4d391c24                CMP qword ptr [R12],R11
00d40ca7  0f859d000000            JNZ 0x00d40d4a
00d40cad  4889d8                  MOV RAX,RBX
00d40cb0  4889cb                  MOV RBX,RCX
00d40cb3  e8a8acfdff              CALL 0x00d1b960
00d40cb8  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d40cc0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d40cc9  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d40cd2  488d0de7971f00          LEA RCX,[0xf3a4c0]
00d40cd9  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d40ce1  488d15f83bdb00          LEA RDX,[0x1af48e0]
00d40ce8  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d40cf0  488b9c24f0010000        MOV RBX,qword ptr [RSP + 0x1f0]
00d40cf8  31c0                    XOR EAX,EAX
00d40cfa  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d40d02  e8f98a71ff              CALL 0x00459800
00d40d07  e814f06cff              CALL 0x0040fd20
00d40d0c  488d0dad971f00          LEA RCX,[0xf3a4c0]
00d40d13  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d40d1b  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d40d23  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d40d2b  488d9c2428010000        LEA RBX,[RSP + 0x128]
00d40d33  bf02000000              MOV EDI,0x2
00d40d38  4889f9                  MOV RCX,RDI
00d40d3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d40d40  e8fb3bd9ff              CALL 0x00ad4940
00d40d45  e98f000000              JMP 0x00d40dd9
00d40d4a  4889d8                  MOV RAX,RBX
00d40d4d  4889cb                  MOV RBX,RCX
00d40d50  e80bacfdff              CALL 0x00d1b960
00d40d55  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d40d5d  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d40d66  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d40d6f  488d0d4a971f00          LEA RCX,[0xf3a4c0]
00d40d76  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d40d7e  488d155b3bdb00          LEA RDX,[0x1af48e0]
00d40d85  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d40d8d  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d40d95  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d40d9d  0f1f00                  NOP dword ptr [RAX]
00d40da0  e87bef6cff              CALL 0x0040fd20
00d40da5  488d0d14971f00          LEA RCX,[0xf3a4c0]
00d40dac  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d40db4  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d40dbc  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d40dc4  488d9c2428010000        LEA RBX,[RSP + 0x128]
00d40dcc  bf02000000              MOV EDI,0x2
00d40dd1  4889f9                  MOV RCX,RDI
00d40dd4  e8673bd9ff              CALL 0x00ad4940
00d40dd9  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00d40de1  4883fa03                CMP RDX,0x3
00d40de5  7c34                    JL 0x00d40e1b
00d40de7  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00d40def  488d1d4d8b3a00          LEA RBX,[0x10e9943]
00d40df6  b903000000              MOV ECX,0x3
00d40dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d40e00  e87b696cff              CALL 0x00407780
00d40e05  84c0                    TEST AL,AL
00d40e07  7412                    JZ 0x00d40e1b
00d40e09  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d40e11  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00d40e19  eb0c                    JMP 0x00d40e27
00d40e1b  b80d000000              MOV EAX,0xd
00d40e20  488d0de3a03b00          LEA RCX,[0x10faf0a]
00d40e27  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00d40e2f  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d40e37  e884fcffff              CALL 0x00d40ac0
00d40e3c  4885db                  TEST RBX,RBX
00d40e3f  b919000000              MOV ECX,0x19
00d40e44  480f44d9                CMOVZ RBX,RCX
00d40e48  488d0d78963c00          LEA RCX,[0x110a4c7]
00d40e4f  480f44c1                CMOVZ RAX,RCX
00d40e53  4889d9                  MOV RCX,RBX
00d40e56  488d3d5f1b3b00          LEA RDI,[0x10f29bc]
00d40e5d  be06000000              MOV ESI,0x6
00d40e62  4889c3                  MOV RBX,RAX
00d40e65  31c0                    XOR EAX,EAX
00d40e67  e8148671ff              CALL 0x00459480
00d40e6c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d40e74  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d40e79  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d40e82  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d40e8b  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d40e94  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d40e9d  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d40ea6  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d40eae  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00d40eb6  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00d40ebe  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00d40ec6  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00d40ece  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00d40ed6  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d40ede  4889b42488010000        MOV qword ptr [RSP + 0x188],RSI
00d40ee6  4883fa08                CMP RDX,0x8
00d40eea  7541                    JNZ 0x00d40f2d
00d40eec  48ba6d65737361676573    MOV RDX,0x736567617373656d
00d40ef6  483911                  CMP qword ptr [RCX],RDX
00d40ef9  7532                    JNZ 0x00d40f2d
00d40efb  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00d40f03  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00d40f0b  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d40f13  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d40f1b  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d40f23  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d40f2b  eb20                    JMP 0x00d40f4d
00d40f2d  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d40f35  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d40f3d  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00d40f45  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d40f4d  488d050c463000          LEA RAX,[0x1045560]
00d40f54  488d9c2448010000        LEA RBX,[RSP + 0x148]
00d40f5c  0f1f4000                NOP dword ptr [RAX]
00d40f60  e85beb6cff              CALL 0x0040fac0
00d40f65  4889c3                  MOV RBX,RAX
00d40f68  488d05f1453000          LEA RAX,[0x1045560]
00d40f6f  e8ec0c7eff              CALL 0x00521c60
00d40f74  4885ff                  TEST RDI,RDI
00d40f77  0f841a010000            JZ 0x00d41097
00d40f7d  4889b424a0000000        MOV qword ptr [RSP + 0xa0],RSI
00d40f85  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d40f8a  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d40f8e  4889f0                  MOV RAX,RSI
00d40f91  ffd1                    CALL RCX
00d40f93  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d40f9b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d40fa3  488d0576b32000          LEA RAX,[0xf4c320]
00d40faa  e8d1136dff              CALL 0x00412380
00d40faf  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d40fb7  488d0d02951f00          LEA RCX,[0xf3a4c0]
00d40fbe  488908                  MOV qword ptr [RAX],RCX
00d40fc1  488d152839db00          LEA RDX,[0x1af48f0]
00d40fc8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d40fcc  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d40fd4  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d40fdc  0f1f4000                NOP dword ptr [RAX]
00d40fe0  e83bed6cff              CALL 0x0040fd20
00d40fe5  488d0dd4941f00          LEA RCX,[0xf3a4c0]
00d40fec  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d40ff4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d40ff8  833de185550100          CMP dword ptr [0x022995e0],0x0
00d40fff  90                      NOP
00d41000  7410                    JZ 0x00d41012
00d41002  e8b92c73ff              CALL 0x00473cc0
00d41007  498903                  MOV qword ptr [R11],RAX
00d4100a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d4100e  4d894308                MOV qword ptr [R11 + 0x8],R8
00d41012  48894218                MOV qword ptr [RDX + 0x18],RAX
00d41016  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d4101e  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d41026  4889d1                  MOV RCX,RDX
00d41029  bf02000000              MOV EDI,0x2
00d4102e  4889fe                  MOV RSI,RDI
00d41031  e86aaefdff              CALL 0x00d1bea0
00d41036  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d4103b  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d41043  488d0dc6c23d00          LEA RCX,[0x111d310]
00d4104a  bf26000000              MOV EDI,0x26
00d4104f  e8ec61d1ff              CALL 0x00a57240
00d41054  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d4105d  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d41065  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d4106d  48c7442438ba270000      MOV qword ptr [RSP + 0x38],0x27ba
00d41076  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d4107b  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d41083  4889d9                  MOV RCX,RBX
00d41086  bfba270000              MOV EDI,0x27ba
00d4108b  4889d3                  MOV RBX,RDX
00d4108e  4881c498010000          ADD RSP,0x198
00d41095  5d                      POP RBP
00d41096  c3                      RET
00d41097  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d4109c  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d410a1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d410a9  488d0569c33b00          LEA RAX,[0x10fd419]
00d410b0  bb0f000000              MOV EBX,0xf
00d410b5  e826faffff              CALL 0x00d40ae0
00d410ba  488d1dff7c5501          LEA RBX,[0x2298dc0]
00d410c1  4889c1                  MOV RCX,RAX
00d410c4  488d05e5f6db00          LEA RAX,[0x1b007b0]
00d410cb  e890d97fff              CALL 0x0053ea60
00d410d0  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00d410d8  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d410dd  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d410e5  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d410ea  488d35068e3a00          LEA RSI,[0x10e9ef7]
00d410f1  41b804000000            MOV R8D,0x4
00d410f7  e84471fcff              CALL 0x00d08240
00d410fc  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d41104  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d41108  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d4110c  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d41114  90                      NOP
00d41115  90                      NOP
00d41116  bb0c000000              MOV EBX,0xc
00d4111b  488d057b8a3b00          LEA RAX,[0x10f9b9d]
00d41122  e8d901a0ff              CALL 0x00741300
00d41127  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d4112f  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d41137  488d05c2c62000          LEA RAX,[0xf4d800]
00d4113e  6690                    NOP
00d41140  e83b126dff              CALL 0x00412380
00d41145  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4114d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d41155  488d0d2cd03b00          LEA RCX,[0x10fe188]
00d4115c  488908                  MOV qword ptr [RAX],RCX
00d4115f  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d41167  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d4116f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d41177  488d05e2772f00          LEA RAX,[0x1038960]
00d4117e  6690                    NOP
00d41180  e8db6c6dff              CALL 0x00417e60
00d41185  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4118d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d41195  833d4484550100          CMP dword ptr [0x022995e0],0x0
00d4119c  750a                    JNZ 0x00d411a8
00d4119e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d411a6  eb17                    JMP 0x00d411bf
00d411a8  e8132b73ff              CALL 0x00473cc0
00d411ad  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d411b5  498913                  MOV qword ptr [R11],RDX
00d411b8  488b30                  MOV RSI,qword ptr [RAX]
00d411bb  49897308                MOV qword ptr [R11 + 0x8],RSI
00d411bf  488910                  MOV qword ptr [RAX],RDX
00d411c2  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d411ca  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d411cf  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d411d4  e8e7eb6cff              CALL 0x0040fdc0
00d411d9  488d1d00821e00          LEA RBX,[0xf293e0]
00d411e0  4889c1                  MOV RCX,RAX
00d411e3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d411eb  e89073fcff              CALL 0x00d08580
00d411f0  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d411f8  48c78424c000000000000000  MOV qword ptr [RSP + 0xc0],0x0
00d41204  488d05d58d2900          LEA RAX,[0xfd9fe0]
00d4120b  e870116dff              CALL 0x00412380
00d41210  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d41218  488d15a145feff          LEA RDX,[0xd257c0]
00d4121f  488910                  MOV qword ptr [RAX],RDX
00d41222  488d05d71e2b00          LEA RAX,[0xff3100]
00d41229  e852116dff              CALL 0x00412380
00d4122e  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d41233  48895008                MOV qword ptr [RAX + 0x8],RDX
00d41237  833da283550100          CMP dword ptr [0x022995e0],0x0
00d4123e  6690                    NOP
00d41240  750a                    JNZ 0x00d4124c
00d41242  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d4124a  eb10                    JMP 0x00d4125c
00d4124c  e84f2a73ff              CALL 0x00473ca0
00d41251  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d41259  498913                  MOV qword ptr [R11],RDX
00d4125c  488910                  MOV qword ptr [RAX],RDX
00d4125f  48c740180f000000        MOV qword ptr [RAX + 0x18],0xf
00d41267  488d15abc13b00          LEA RDX,[0x10fd419]
00d4126e  48895010                MOV qword ptr [RAX + 0x10],RDX
00d41272  833d6783550100          CMP dword ptr [0x022995e0],0x0
00d41279  750a                    JNZ 0x00d41285
00d4127b  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d41283  eb18                    JMP 0x00d4129d
00d41285  e8362a73ff              CALL 0x00473cc0
00d4128a  498903                  MOV qword ptr [R11],RAX
00d4128d  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d41295  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d41299  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4129d  48894208                MOV qword ptr [RDX + 0x8],RAX
00d412a1  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00d412a9  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d412b1  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d412b8  4c8d4301                LEA R8,[RBX + 0x1]
00d412bc  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d412c3  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d412ca  4c39c1                  CMP RCX,R8
00d412cd  7327                    JNC 0x00d412f6
00d412cf  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d412d7  4c89c3                  MOV RBX,R8
00d412da  bf01000000              MOV EDI,0x1
00d412df  488d353a352400          LEA RSI,[0xf84820]
00d412e6  e8f54371ff              CALL 0x004556e0
00d412eb  4989d8                  MOV R8,RBX
00d412ee  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d412f6  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d412fe  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d41303  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4130b  4889da                  MOV RDX,RBX
00d4130e  4829cb                  SUB RBX,RCX
00d41311  4929d0                  SUB R8,RDX
00d41314  48c1e203                SHL RDX,0x3
00d41318  48c1fb3f                SAR RBX,0x3f
00d4131c  4821da                  AND RDX,RBX
00d4131f  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d41323  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00d4132b  be01000000              MOV ESI,0x1
00d41330  488d05e9342400          LEA RAX,[0xf84820]
00d41337  4c89c1                  MOV RCX,R8
00d4133a  e821796dff              CALL 0x00418c60
00d4133f  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d41344  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d4134c  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d41353  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4135b  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d41362  833d7782550100          CMP dword ptr [0x022995e0],0x0
00d41369  750a                    JNZ 0x00d41375
00d4136b  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d41373  eb1b                    JMP 0x00d41390
00d41375  e8462973ff              CALL 0x00473cc0
00d4137a  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d41382  49890b                  MOV qword ptr [R11],RCX
00d41385  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d4138c  49895308                MOV qword ptr [R11 + 0x8],RDX
00d41390  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d41397  e8c491fcff              CALL 0x00d0a560
00d4139c  0f1f4000                NOP dword ptr [RAX]
00d413a0  4885ff                  TEST RDI,RDI
00d413a3  0f842a010000            JZ 0x00d414d3
00d413a9  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d413ae  4889b424a0000000        MOV qword ptr [RSP + 0xa0],RSI
00d413b6  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d413ba  4889f0                  MOV RAX,RSI
00d413bd  ffd1                    CALL RCX
00d413bf  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d413c7  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d413cf  488d054aaf2000          LEA RAX,[0xf4c320]
00d413d6  e8a50f6dff              CALL 0x00412380
00d413db  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d413e3  488d0dd6901f00          LEA RCX,[0xf3a4c0]
00d413ea  488908                  MOV qword ptr [RAX],RCX
00d413ed  488d150c35db00          LEA RDX,[0x1af4900]
00d413f4  48895008                MOV qword ptr [RAX + 0x8],RDX
00d413f8  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d41400  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d41408  e813e96cff              CALL 0x0040fd20
00d4140d  488d0dac901f00          LEA RCX,[0xf3a4c0]
00d41414  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d4141c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d41420  833db981550100          CMP dword ptr [0x022995e0],0x0
00d41427  7410                    JZ 0x00d41439
00d41429  e8922873ff              CALL 0x00473cc0
00d4142e  498903                  MOV qword ptr [R11],RAX
00d41431  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d41435  4d894308                MOV qword ptr [R11 + 0x8],R8
00d41439  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4143d  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d41445  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d4144d  4889d1                  MOV RCX,RDX
00d41450  bf02000000              MOV EDI,0x2
00d41455  4889fe                  MOV RSI,RDI
00d41458  e843aafdff              CALL 0x00d1bea0
00d4145d  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d41462  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d4146a  488d0d72d43c00          LEA RCX,[0x110e8e3]
00d41471  bf1c000000              MOV EDI,0x1c
00d41476  e8c55dd1ff              CALL 0x00a57240
00d4147b  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d41484  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d4148c  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d41494  48c7442438bb270000      MOV qword ptr [RSP + 0x38],0x27bb
00d4149d  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d414a2  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d414aa  4c8b02                  MOV R8,qword ptr [RDX]
00d414ad  41ffd0                  CALL R8
00d414b0  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d414b5  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d414ba  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d414c2  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d414ca  4881c498010000          ADD RSP,0x198
00d414d1  5d                      POP RBP
00d414d2  c3                      RET
00d414d3  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d414d8  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d414e0  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d414e5  488d0594232b00          LEA RAX,[0xff3880]
00d414ec  e88f0e6dff              CALL 0x00412380
00d414f1  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d414f9  48c70000000000          MOV qword ptr [RAX],0x0
00d41500  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d41505  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d4150a  488d3d4fca1d00          LEA RDI,[0xf1df60]
00d41511  4889c6                  MOV RSI,RAX
00d41514  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d4151c  0f1f4000                NOP dword ptr [RAX]
00d41520  e8db9e7dff              CALL 0x0051b400
00d41525  4885c0                  TEST RAX,RAX
00d41528  0f8447010000            JZ 0x00d41675
00d4152e  488d05ebad2000          LEA RAX,[0xf4c320]
00d41535  e8460e6dff              CALL 0x00412380
00d4153a  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d41542  488d0d778f1f00          LEA RCX,[0xf3a4c0]
00d41549  488908                  MOV qword ptr [RAX],RCX
00d4154c  488d15bd33db00          LEA RDX,[0x1af4910]
00d41553  48895008                MOV qword ptr [RAX + 0x8],RDX
00d41557  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d4155f  31c0                    XOR EAX,EAX
00d41561  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d41566  e8958271ff              CALL 0x00459800
00d4156b  e8b0e76cff              CALL 0x0040fd20
00d41570  488d0d498f1f00          LEA RCX,[0xf3a4c0]
00d41577  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4157f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d41583  833d5680550100          CMP dword ptr [0x022995e0],0x0
00d4158a  7410                    JZ 0x00d4159c
00d4158c  e82f2773ff              CALL 0x00473cc0
00d41591  498903                  MOV qword ptr [R11],RAX
00d41594  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d41598  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4159c  48894218                MOV qword ptr [RDX + 0x18],RAX
00d415a0  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d415a8  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d415b0  4889d1                  MOV RCX,RDX
00d415b3  bf02000000              MOV EDI,0x2
00d415b8  4889fe                  MOV RSI,RDI
00d415bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d415c0  e8dba8fdff              CALL 0x00d1bea0
00d415c5  e8566cd1ff              CALL 0x00a58220
00d415ca  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d415d2  488d05a7452c00          LEA RAX,[0x1005b80]
00d415d9  e8a20d6dff              CALL 0x00412380
00d415de  48c7400826000000        MOV qword ptr [RAX + 0x8],0x26
00d415e6  488d1549bd3d00          LEA RDX,[0x111d336]
00d415ed  488910                  MOV qword ptr [RAX],RDX
00d415f0  833de97f550100          CMP dword ptr [0x022995e0],0x0
00d415f7  750a                    JNZ 0x00d41603
00d415f9  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d41601  eb10                    JMP 0x00d41613
00d41603  e8982673ff              CALL 0x00473ca0
00d41608  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d41610  49890b                  MOV qword ptr [R11],RCX
00d41613  48894810                MOV qword ptr [RAX + 0x10],RCX
00d41617  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d41620  488d0df94edb00          LEA RCX,[0x1af6520]
00d41627  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d4162f  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d41637  48c7442438bc270000      MOV qword ptr [RSP + 0x38],0x27bc
00d41640  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d41645  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d4164d  488b02                  MOV RAX,qword ptr [RDX]
00d41650  ffd0                    CALL RAX
00d41652  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d41657  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d4165c  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d41664  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d4166c  4881c498010000          ADD RSP,0x198
00d41673  5d                      POP RBP
00d41674  c3                      RET
00d41675  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d4167d  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00d41681  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d41686  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4168f  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d41698  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4169d  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d416a5  488b02                  MOV RAX,qword ptr [RDX]
00d416a8  ffd0                    CALL RAX
00d416aa  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d416af  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d416b4  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d416bc  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d416c4  4881c498010000          ADD RSP,0x198
00d416cb  5d                      POP RBP
00d416cc  c3                      RET
00d416f5  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d416fa  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d416ff  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00d41704  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00d41709  4889742448              MOV qword ptr [RSP + 0x48],RSI
00d4170e  4c89442450              MOV qword ptr [RSP + 0x50],R8
00d41713  4c894c2458              MOV qword ptr [RSP + 0x58],R9
00d41718  4c89542460              MOV qword ptr [RSP + 0x60],R10
00d4171d  0f1f00                  NOP dword ptr [RAX]
00d41720  e8bb0673ff              CALL 0x00471de0
00d41725  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d4172a  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d4172f  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d41734  488b7c2440              MOV RDI,qword ptr [RSP + 0x40]
00d41739  488b742448              MOV RSI,qword ptr [RSP + 0x48]
00d4173e  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d41743  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00d41748  4c8b542460              MOV R10,qword ptr [RSP + 0x60]
00d4174d  e9aef4ffff              JMP 0x00d40c00
