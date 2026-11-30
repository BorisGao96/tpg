// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.trimHtml
// function_id: FUNC-0xe42b60
// entry: 0xe42b60  body_end(excl): 0xe43444
// instructions: 408

00e42b60  4c8da42438ffffff        LEA R12,[RSP + -0xc8]
00e42b68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e42b6c  0f8689080000            JBE 0x00e433fb
00e42b72  55                      PUSH RBP
00e42b73  4889e5                  MOV RBP,RSP
00e42b76  4881ec40010000          SUB RSP,0x140
00e42b7d  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e42b85  4889b42470010000        MOV qword ptr [RSP + 0x170],RSI
00e42b8d  66440fd6bc2438010000    MOVQ qword ptr [RSP + 0x138],XMM15
00e42b97  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e42b9f  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e42ba7  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e42bac  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e42bb5  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00e42bbe  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00e42bc7  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e42bd0  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e42bd9  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e42be1  4889bc2420010000        MOV qword ptr [RSP + 0x120],RDI
00e42be9  4889b42428010000        MOV qword ptr [RSP + 0x128],RSI
00e42bf1  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00e42bf9  488d05c0c21a00          LEA RAX,[0xfeeec0]
00e42c00  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e42c08  e8b3ce5cff              CALL 0x0040fac0
00e42c0d  4889c3                  MOV RBX,RAX
00e42c10  488d05a9c21a00          LEA RAX,[0xfeeec0]
00e42c17  e844f06dff              CALL 0x00521c60
00e42c1c  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e42c24  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e42c29  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e42c2e  e82df5ffff              CALL 0x00e42160
00e42c33  4889d9                  MOV RCX,RBX
00e42c36  488d3db8962b00          LEA RDI,[0x10fc2f5]
00e42c3d  be0e000000              MOV ESI,0xe
00e42c42  4889c3                  MOV RBX,RAX
00e42c45  31c0                    XOR EAX,EAX
00e42c47  e8346861ff              CALL 0x00459480
00e42c4c  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e42c54  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e42c59  488d0532d02b00          LEA RAX,[0x10ffc92]
00e42c60  bb11000000              MOV EBX,0x11
00e42c65  e8d6f3ffff              CALL 0x00e42040
00e42c6a  488d1d4f614501          LEA RBX,[0x2298dc0]
00e42c71  4889c1                  MOV RCX,RAX
00e42c74  488d0535dbcb00          LEA RAX,[0x1b007b0]
00e42c7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e42c80  e8dbbd6fff              CALL 0x0053ea60
00e42c85  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00e42c8d  c644243701              MOV byte ptr [RSP + 0x37],0x1
00e42c92  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e42c9a  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e42c9f  488d3551722a00          LEA RSI,[0x10e9ef7]
00e42ca6  41b804000000            MOV R8D,0x4
00e42cac  e88f55ecff              CALL 0x00d08240
00e42cb1  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e42cb9  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e42cbe  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e42cc3  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e42ccb  e8f0d05cff              CALL 0x0040fdc0
00e42cd0  488d1d09670e00          LEA RBX,[0xf293e0]
00e42cd7  4889c1                  MOV RCX,RAX
00e42cda  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e42ce2  e89958ecff              CALL 0x00d08580
00e42ce7  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e42cef  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e42cf3  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00e42cf7  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e42cff  90                      NOP
00e42d00  90                      NOP
00e42d01  bb0c000000              MOV EBX,0xc
00e42d06  488d05906e2b00          LEA RAX,[0x10f9b9d]
00e42d0d  e8eee58fff              CALL 0x00741300
00e42d12  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e42d17  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e42d1f  488d05daaa1000          LEA RAX,[0xf4d800]
00e42d26  e855f65cff              CALL 0x00412380
00e42d2b  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e42d33  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00e42d3b  488d0d46b42b00          LEA RCX,[0x10fe188]
00e42d42  488908                  MOV qword ptr [RAX],RCX
00e42d45  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e42d4d  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e42d55  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e42d5a  488d05ff5b1f00          LEA RAX,[0x1038960]
00e42d61  e8fa505dff              CALL 0x00417e60
00e42d66  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e42d6e  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e42d76  833d6368450100          CMP dword ptr [0x022995e0],0x0
00e42d7d  750a                    JNZ 0x00e42d89
00e42d7f  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e42d87  eb17                    JMP 0x00e42da0
00e42d89  e8320f63ff              CALL 0x00473cc0
00e42d8e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e42d96  49890b                  MOV qword ptr [R11],RCX
00e42d99  488b10                  MOV RDX,qword ptr [RAX]
00e42d9c  49895308                MOV qword ptr [R11 + 0x8],RDX
00e42da0  488908                  MOV qword ptr [RAX],RCX
00e42da3  90                      NOP
00e42da4  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e42dac  48c7417801000000        MOV qword ptr [RCX + 0x78],0x1
00e42db4  488b1515f93f01          MOV RDX,qword ptr [0x022426d0]
00e42dbb  488b1d16f93f01          MOV RBX,qword ptr [0x022426d8]
00e42dc2  48895158                MOV qword ptr [RCX + 0x58],RDX
00e42dc6  833d1368450100          CMP dword ptr [0x022995e0],0x0
00e42dcd  7410                    JZ 0x00e42ddf
00e42dcf  e8ec0e63ff              CALL 0x00473cc0
00e42dd4  49891b                  MOV qword ptr [R11],RBX
00e42dd7  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00e42ddb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e42ddf  48895960                MOV qword ptr [RCX + 0x60],RBX
00e42de3  48c78424b000000000000000  MOV qword ptr [RSP + 0xb0],0x0
00e42def  488d05ea711900          LEA RAX,[0xfd9fe0]
00e42df6  e885f55cff              CALL 0x00412380
00e42dfb  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e42e03  488d0db629eeff          LEA RCX,[0xd257c0]
00e42e0a  488908                  MOV qword ptr [RAX],RCX
00e42e0d  488d05ec021b00          LEA RAX,[0xff3100]
00e42e14  e867f55cff              CALL 0x00412380
00e42e19  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e42e1e  48894808                MOV qword ptr [RAX + 0x8],RCX
00e42e22  833db767450100          CMP dword ptr [0x022995e0],0x0
00e42e29  750a                    JNZ 0x00e42e35
00e42e2b  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e42e33  eb10                    JMP 0x00e42e45
00e42e35  e8660e63ff              CALL 0x00473ca0
00e42e3a  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e42e42  498913                  MOV qword ptr [R11],RDX
00e42e45  488910                  MOV qword ptr [RAX],RDX
00e42e48  48c7401811000000        MOV qword ptr [RAX + 0x18],0x11
00e42e50  4c8d053bce2b00          LEA R8,[0x10ffc92]
00e42e57  4c894010                MOV qword ptr [RAX + 0x10],R8
00e42e5b  833d7e67450100          CMP dword ptr [0x022995e0],0x0
00e42e62  750a                    JNZ 0x00e42e6e
00e42e64  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e42e6c  eb18                    JMP 0x00e42e86
00e42e6e  e84d0e63ff              CALL 0x00473cc0
00e42e73  498903                  MOV qword ptr [R11],RAX
00e42e76  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e42e7e  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e42e82  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e42e86  49894008                MOV qword ptr [R8 + 0x8],RAX
00e42e8a  4c898424b0000000        MOV qword ptr [RSP + 0xb0],R8
00e42e92  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e42e9a  498b9890000000          MOV RBX,qword ptr [R8 + 0x90]
00e42ea1  4c8d4b01                LEA R9,[RBX + 0x1]
00e42ea5  4d8b9098000000          MOV R10,qword ptr [R8 + 0x98]
00e42eac  498b8088000000          MOV RAX,qword ptr [R8 + 0x88]
00e42eb3  4d39ca                  CMP R10,R9
00e42eb6  7327                    JNC 0x00e42edf
00e42eb8  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e42ebd  4c89cb                  MOV RBX,R9
00e42ec0  4c89d1                  MOV RCX,R10
00e42ec3  bf01000000              MOV EDI,0x1
00e42ec8  488d3551191400          LEA RSI,[0xf84820]
00e42ecf  e80c2861ff              CALL 0x004556e0
00e42ed4  4989d9                  MOV R9,RBX
00e42ed7  4989ca                  MOV R10,RCX
00e42eda  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e42edf  4c894c2478              MOV qword ptr [RSP + 0x78],R9
00e42ee4  4c89542470              MOV qword ptr [RSP + 0x70],R10
00e42ee9  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e42ef1  4c89c9                  MOV RCX,R9
00e42ef4  4829d9                  SUB RCX,RBX
00e42ef7  4889da                  MOV RDX,RBX
00e42efa  4c29d3                  SUB RBX,R10
00e42efd  48c1e203                SHL RDX,0x3
00e42f01  48c1fb3f                SAR RBX,0x3f
00e42f05  4821da                  AND RDX,RBX
00e42f08  488d1c10                LEA RBX,[RAX + RDX*0x1]
00e42f0c  488dbc24b0000000        LEA RDI,[RSP + 0xb0]
00e42f14  be01000000              MOV ESI,0x1
00e42f19  488d0500191400          LEA RAX,[0xf84820]
00e42f20  e83b5d5dff              CALL 0x00418c60
00e42f25  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e42f2a  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e42f32  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00e42f39  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e42f3e  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00e42f45  833d9466450100          CMP dword ptr [0x022995e0],0x0
00e42f4c  750a                    JNZ 0x00e42f58
00e42f4e  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e42f56  eb1b                    JMP 0x00e42f73
00e42f58  e8630d63ff              CALL 0x00473cc0
00e42f5d  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e42f65  49890b                  MOV qword ptr [R11],RCX
00e42f68  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00e42f6f  49895308                MOV qword ptr [R11 + 0x8],RDX
00e42f73  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00e42f7a  e8e175ecff              CALL 0x00d0a560
00e42f7f  90                      NOP
00e42f80  4885ff                  TEST RDI,RDI
00e42f83  0f8471010000            JZ 0x00e430fa
00e42f89  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00e42f8e  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00e42f96  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e42f9a  4889f0                  MOV RAX,RSI
00e42f9d  ffd1                    CALL RCX
00e42f9f  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e42fa7  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e42fac  488d05cdc41000          LEA RAX,[0xf4f480]
00e42fb3  e8c8f35cff              CALL 0x00412380
00e42fb8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e42fc0  488d0df9740f00          LEA RCX,[0xf3a4c0]
00e42fc7  488908                  MOV qword ptr [RAX],RCX
00e42fca  488d15df17cb00          LEA RDX,[0x1af47b0]
00e42fd1  48895008                MOV qword ptr [RAX + 0x8],RDX
00e42fd5  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e42fda  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e42fe2  e839cd5cff              CALL 0x0040fd20
00e42fe7  488d0dd2740f00          LEA RCX,[0xf3a4c0]
00e42fee  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e42ff6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e42ffa  833ddf65450100          CMP dword ptr [0x022995e0],0x0
00e43001  7410                    JZ 0x00e43013
00e43003  e8b80c63ff              CALL 0x00473cc0
00e43008  498903                  MOV qword ptr [R11],RAX
00e4300b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e4300f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e43013  48894218                MOV qword ptr [RDX + 0x18],RAX
00e43017  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e4301f  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e43024  e8f7cc5cff              CALL 0x0040fd20
00e43029  488d0d90740f00          LEA RCX,[0xf3a4c0]
00e43030  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e43038  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e4303c  833d9d65450100          CMP dword ptr [0x022995e0],0x0
00e43043  7410                    JZ 0x00e43055
00e43045  e8760c63ff              CALL 0x00473cc0
00e4304a  498903                  MOV qword ptr [R11],RAX
00e4304d  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e43051  4d894308                MOV qword ptr [R11 + 0x8],R8
00e43055  48894228                MOV qword ptr [RDX + 0x28],RAX
00e43059  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e43061  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00e43069  4889d1                  MOV RCX,RDX
00e4306c  bf03000000              MOV EDI,0x3
00e43071  4889fe                  MOV RSI,RDI
00e43074  e8278eedff              CALL 0x00d1bea0
00e43079  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e4307e  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e43086  488d0ddbce2c00          LEA RCX,[0x110ff68]
00e4308d  bf1d000000              MOV EDI,0x1d
00e43092  e8a941c1ff              CALL 0x00a57240
00e43097  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e430a0  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e430a8  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e430b0  48c7442438a1270000      MOV qword ptr [RSP + 0x38],0x27a1
00e430b9  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e430be  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e430c6  4c8b02                  MOV R8,qword ptr [RDX]
00e430c9  41ffd0                  CALL R8
00e430cc  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00e430d1  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e430d9  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e430e1  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00e430e9  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e430f1  4881c440010000          ADD RSP,0x140
00e430f8  5d                      POP RBP
00e430f9  c3                      RET
00e430fa  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e430ff  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e43107  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4310c  488d058da01800          LEA RAX,[0xfcd1a0]
00e43113  e868f25cff              CALL 0x00412380
00e43118  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e43120  48c70000000000          MOV qword ptr [RAX],0x0
00e43127  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e4312c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e43131  488d3de8ac0d00          LEA RDI,[0xf1de20]
00e43138  4889c6                  MOV RSI,RAX
00e4313b  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e43143  e8b8826dff              CALL 0x0051b400
00e43148  4885c0                  TEST RAX,RAX
00e4314b  0f85f9000000            JNZ 0x00e4324a
00e43151  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e43159  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e4315d  0f1f00                  NOP dword ptr [RAX]
00e43160  4885db                  TEST RBX,RBX
00e43163  755c                    JNZ 0x00e431c1
00e43165  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4316e  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00e43177  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00e43180  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e43185  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e4318d  488b02                  MOV RAX,qword ptr [RDX]
00e43190  ffd0                    CALL RAX
00e43192  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00e43197  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4319f  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e431a7  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00e431af  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e431b7  4881c440010000          ADD RSP,0x140
00e431be  5d                      POP RBP
00e431bf  90                      NOP
00e431c0  c3                      RET
00e431c1  488b01                  MOV RAX,qword ptr [RCX]
00e431c4  e8f7030000              CALL 0x00e435c0
00e431c9  4889d9                  MOV RCX,RBX
00e431cc  4889c3                  MOV RBX,RAX
00e431cf  31c0                    XOR EAX,EAX
00e431d1  e8ea6761ff              CALL 0x004599c0
00e431d6  e885020000              CALL 0x00e43460
00e431db  4889d9                  MOV RCX,RBX
00e431de  4889c3                  MOV RBX,RAX
00e431e1  31c0                    XOR EAX,EAX
00e431e3  e8186661ff              CALL 0x00459800
00e431e8  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e431f0  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e431f8  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00e43201  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00e4320a  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e4320f  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e43217  488b0a                  MOV RCX,qword ptr [RDX]
00e4321a  ffd1                    CALL RCX
00e4321c  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00e43221  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e43229  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e43231  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e43239  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00e43241  4881c440010000          ADD RSP,0x140
00e43248  5d                      POP RBP
00e43249  c3                      RET
00e4324a  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e43252  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e43257  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4325b  4889d8                  MOV RAX,RBX
00e4325e  6690                    NOP
00e43260  ffd1                    CALL RCX
00e43262  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4326a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4326f  488d050ac21000          LEA RAX,[0xf4f480]
00e43276  e805f15cff              CALL 0x00412380
00e4327b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e43283  488d0d36720f00          LEA RCX,[0xf3a4c0]
00e4328a  488908                  MOV qword ptr [RAX],RCX
00e4328d  488d152c15cb00          LEA RDX,[0x1af47c0]
00e43294  48895008                MOV qword ptr [RAX + 0x8],RDX
00e43298  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4329d  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e432a5  e876ca5cff              CALL 0x0040fd20
00e432aa  488d0d0f720f00          LEA RCX,[0xf3a4c0]
00e432b1  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e432b9  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e432bd  833d1c63450100          CMP dword ptr [0x022995e0],0x0
00e432c4  7410                    JZ 0x00e432d6
00e432c6  e8f50963ff              CALL 0x00473cc0
00e432cb  498903                  MOV qword ptr [R11],RAX
00e432ce  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e432d2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e432d6  48894218                MOV qword ptr [RDX + 0x18],RAX
00e432da  31c0                    XOR EAX,EAX
00e432dc  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e432e4  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e432e9  e8126561ff              CALL 0x00459800
00e432ee  e82dca5cff              CALL 0x0040fd20
00e432f3  488d15c6710f00          LEA RDX,[0xf3a4c0]
00e432fa  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e43302  48895120                MOV qword ptr [RCX + 0x20],RDX
00e43306  833dd362450100          CMP dword ptr [0x022995e0],0x0
00e4330d  7410                    JZ 0x00e4331f
00e4330f  e8ac0963ff              CALL 0x00473cc0
00e43314  498903                  MOV qword ptr [R11],RAX
00e43317  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e4331b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4331f  48894128                MOV qword ptr [RCX + 0x28],RAX
00e43323  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e4332b  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00e43333  bf03000000              MOV EDI,0x3
00e43338  4889fe                  MOV RSI,RDI
00e4333b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e43340  e85b8bedff              CALL 0x00d1bea0
00e43345  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e4334a  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e43352  488d0d86ca2d00          LEA RCX,[0x111fddf]
00e43359  bf28000000              MOV EDI,0x28
00e4335e  6690                    NOP
00e43360  e8db3ec1ff              CALL 0x00a57240
00e43365  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4336e  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e43376  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e4337e  48c74424389b270000      MOV qword ptr [RSP + 0x38],0x279b
00e43387  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e4338c  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e43394  4c8b02                  MOV R8,qword ptr [RDX]
00e43397  41ffd0                  CALL R8
00e4339a  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00e4339f  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e433a7  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e433af  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00e433b7  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e433bf  4881c440010000          ADD RSP,0x140
00e433c6  5d                      POP RBP
00e433c7  c3                      RET
00e433fb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e43400  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e43405  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e4340a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e4340f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e43414  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e43419  e8c2e962ff              CALL 0x00471de0
00e4341e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e43423  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e43428  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e4342d  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e43432  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e43437  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e4343c  0f1f4000                NOP dword ptr [RAX]
00e43440  e91bf7ffff              JMP 0x00e42b60
