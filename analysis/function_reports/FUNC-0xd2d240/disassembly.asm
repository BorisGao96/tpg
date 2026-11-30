// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1
// function_id: FUNC-0xd2d240
// entry: 0xd2d240  body_end(excl): 0xd2d8af
// instructions: 288

00d2d240  4c8da42408ffffff        LEA R12,[RSP + -0xf8]
00d2d248  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2d24c  0f8654060000            JBE 0x00d2d8a6
00d2d252  55                      PUSH RBP
00d2d253  4889e5                  MOV RBP,RSP
00d2d256  4881ec70010000          SUB RSP,0x170
00d2d25d  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d2d266  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2d26b  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d2d26f  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d2d273  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d2d277  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00d2d27f  488b7a30                MOV RDI,qword ptr [RDX + 0x30]
00d2d283  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00d2d28b  4c8b4220                MOV R8,qword ptr [RDX + 0x20]
00d2d28f  4c89442448              MOV qword ptr [RSP + 0x48],R8
00d2d294  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00d2d298  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00d2d2a0  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d2d2a9  31c0                    XOR EAX,EAX
00d2d2ab  e810c772ff              CALL 0x004599c0
00d2d2b0  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2d2b5  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d2d2ba  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d2d2c2  488d0517d52d00          LEA RAX,[0x100a7e0]
00d2d2c9  e8b2506eff              CALL 0x00412380
00d2d2ce  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d2d2d3  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2d2d7  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2d2dc  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2d2e0  833df9c2560100          CMP dword ptr [0x022995e0],0x0
00d2d2e7  750a                    JNZ 0x00d2d2f3
00d2d2e9  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2d2f1  eb10                    JMP 0x00d2d303
00d2d2f3  e8a86974ff              CALL 0x00473ca0
00d2d2f8  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2d300  498913                  MOV qword ptr [R11],RDX
00d2d303  488910                  MOV qword ptr [RAX],RDX
00d2d306  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2d30e  8402                    TEST byte ptr [RDX],AL
00d2d310  833dc9c2560100          CMP dword ptr [0x022995e0],0x0
00d2d317  7413                    JZ 0x00d2d32c
00d2d319  e8a26974ff              CALL 0x00473cc0
00d2d31e  498903                  MOV qword ptr [R11],RAX
00d2d321  4c8b8298000000          MOV R8,qword ptr [RDX + 0x98]
00d2d328  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2d32c  48898298000000          MOV qword ptr [RDX + 0x98],RAX
00d2d333  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d2d33c  4889d0                  MOV RAX,RDX
00d2d33f  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d2d344  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d2d34c  31ff                    XOR EDI,EDI
00d2d34e  31f6                    XOR ESI,ESI
00d2d350  e86b0a0000              CALL 0x00d2ddc0
00d2d355  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00d2d35d  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00d2d365  4885db                  TEST RBX,RBX
00d2d368  0f8510030000            JNZ 0x00d2d67e
00d2d36e  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d2d373  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d2d37b  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00d2d37f  90                      NOP
00d2d380  4885d2                  TEST RDX,RDX
00d2d383  0f85c8010000            JNZ 0x00d2d551
00d2d389  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d2d391  0f84d7010000            JZ 0x00d2d56e
00d2d397  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d2d39b  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d2d39f  8402                    TEST byte ptr [RDX],AL
00d2d3a1  48c784240801000000000000  MOV qword ptr [RSP + 0x108],0x0
00d2d3ad  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00d2d3b6  488d3563050000          LEA RSI,[0xd2d920]
00d2d3bd  4889b42408010000        MOV qword ptr [RSP + 0x108],RSI
00d2d3c5  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00d2d3cd  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d2d3d5  488d8c2408010000        LEA RCX,[RSP + 0x108]
00d2d3dd  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d2d3e5  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d2d3ea  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d2d3f3  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d2d3f7  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d2d3fb  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d2d403  488d0596862700          LEA RAX,[0xfa5aa0]
00d2d40a  e8712a6eff              CALL 0x0040fe80
00d2d40f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2d417  e8044775ff              CALL 0x00481b20
00d2d41c  4889bc24e0000000        MOV qword ptr [RSP + 0xe0],RDI
00d2d424  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00d2d42c  4885ff                  TEST RDI,RDI
00d2d42f  743b                    JZ 0x00d2d46c
00d2d431  4889bc24d0000000        MOV qword ptr [RSP + 0xd0],RDI
00d2d439  4889b424d8000000        MOV qword ptr [RSP + 0xd8],RSI
00d2d441  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2d446  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00d2d44e  488b02                  MOV RAX,qword ptr [RDX]
00d2d451  ffd0                    CALL RAX
00d2d453  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d2d45b  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d2d463  4881c470010000          ADD RSP,0x170
00d2d46a  5d                      POP RBP
00d2d46b  c3                      RET
00d2d46c  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d2d471  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d2d479  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d2d47e  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d2d482  e8d991a8ff              CALL 0x007b6660
00d2d487  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d2d490  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d2d499  e882286eff              CALL 0x0040fd20
00d2d49e  488d0d1bd02000          LEA RCX,[0xf3a4c0]
00d2d4a5  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d2d4ad  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d2d4b5  31c0                    XOR EAX,EAX
00d2d4b7  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d2d4bf  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d2d4c4  e837c372ff              CALL 0x00459800
00d2d4c9  e852286eff              CALL 0x0040fd20
00d2d4ce  488d0debcf2000          LEA RCX,[0xf3a4c0]
00d2d4d5  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d2d4dd  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d2d4e5  488d05e8973e00          LEA RAX,[0x1116cd4]
00d2d4ec  bb22000000              MOV EBX,0x22
00d2d4f1  488d8c2440010000        LEA RCX,[RSP + 0x140]
00d2d4f9  bf02000000              MOV EDI,0x2
00d2d4fe  4889fe                  MOV RSI,RDI
00d2d501  e8fafd7cff              CALL 0x004fd300
00d2d506  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2d50e  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00d2d516  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2d51e  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d2d526  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2d52b  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00d2d533  488b0a                  MOV RCX,qword ptr [RDX]
00d2d536  ffd1                    CALL RCX
00d2d538  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d2d540  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d2d548  4881c470010000          ADD RSP,0x170
00d2d54f  5d                      POP RBP
00d2d550  c3                      RET
00d2d551  488b32                  MOV RSI,qword ptr [RDX]
00d2d554  4889c3                  MOV RBX,RAX
00d2d557  4889c8                  MOV RAX,RCX
00d2d55a  ffd6                    CALL RSI
00d2d55c  0f1f4000                NOP dword ptr [RAX]
00d2d560  4885c0                  TEST RAX,RAX
00d2d563  0f85f4000000            JNZ 0x00d2d65d
00d2d569  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d2d56e  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d2d572  8401                    TEST byte ptr [RCX],AL
00d2d574  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00d2d578  48c78424f000000000000000  MOV qword ptr [RSP + 0xf0],0x0
00d2d584  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00d2d58d  488d352c030000          LEA RSI,[0xd2d8c0]
00d2d594  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00d2d59c  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00d2d5a4  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00d2d5ac  488d8c24f0000000        LEA RCX,[RSP + 0xf0]
00d2d5b4  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d2d5bc  c644243702              MOV byte ptr [RSP + 0x37],0x2
00d2d5c1  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d2d5c5  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d2d5c9  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d2d5d1  488d05c8842700          LEA RAX,[0xfa5aa0]
00d2d5d8  e8a3286eff              CALL 0x0040fe80
00d2d5dd  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d2d5e5  488b9180000000          MOV RDX,qword ptr [RCX + 0x80]
00d2d5ec  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2d5f4  4889d1                  MOV RCX,RDX
00d2d5f7  e8041c0000              CALL 0x00d2f200
00d2d5fc  4889c3                  MOV RBX,RAX
00d2d5ff  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d2d607  e874030000              CALL 0x00d2d980
00d2d60c  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d2d614  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d2d61c  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d2d621  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d2d625  4889c8                  MOV RAX,RCX
00d2d628  488d1da2c73c00          LEA RBX,[0x10f9dd1]
00d2d62f  b90c000000              MOV ECX,0xc
00d2d634  e88715a1ff              CALL 0x0073ebc0
00d2d639  4889d9                  MOV RCX,RBX
00d2d63c  4889c3                  MOV RBX,RAX
00d2d63f  31c0                    XOR EAX,EAX
00d2d641  e87ac372ff              CALL 0x004599c0
00d2d646  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d2d64e  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d2d653  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d2d658  e9f7000000              JMP 0x00d2d754
00d2d65d  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2d665  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d2d66d  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d2d675  4881c470010000          ADD RSP,0x170
00d2d67c  5d                      POP RBP
00d2d67d  c3                      RET
00d2d67e  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d2d686  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d2d68b  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d2d68f  4889c8                  MOV RAX,RCX
00d2d692  ffd2                    CALL RDX
00d2d694  488d0ded073d00          LEA RCX,[0x10fde88]
00d2d69b  bf10000000              MOV EDI,0x10
00d2d6a0  e85b7b7eff              CALL 0x00515200
00d2d6a5  4885c0                  TEST RAX,RAX
00d2d6a8  7c6b                    JL 0x00d2d715
00d2d6aa  488d056faa2900          LEA RAX,[0xfc8120]
00d2d6b1  e8ca4c6eff              CALL 0x00412380
00d2d6b6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d2d6bb  488908                  MOV qword ptr [RAX],RCX
00d2d6be  833d1bbf560100          CMP dword ptr [0x022995e0],0x0
00d2d6c5  750a                    JNZ 0x00d2d6d1
00d2d6c7  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d2d6cf  eb10                    JMP 0x00d2d6e1
00d2d6d1  e8ca6574ff              CALL 0x00473ca0
00d2d6d6  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d2d6de  49890b                  MOV qword ptr [R11],RCX
00d2d6e1  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2d6e5  488d0d54a0dc00          LEA RCX,[0x1af7740]
00d2d6ec  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d2d6f4  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2d6fc  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d2d704  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d2d70c  4881c470010000          ADD RSP,0x170
00d2d713  5d                      POP RBP
00d2d714  c3                      RET
00d2d715  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d2d71a  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d2d722  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2d72a  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d2d732  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d2d73a  4881c470010000          ADD RSP,0x170
00d2d741  5d                      POP RBP
00d2d742  c3                      RET
00d2d743  48897078                MOV qword ptr [RAX + 0x78],RSI
00d2d747  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d2d74f  488b0a                  MOV RCX,qword ptr [RDX]
00d2d752  ffd1                    CALL RCX
00d2d754  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d2d75d  48c78424c800000000000000  MOV qword ptr [RSP + 0xc8],0x0
00d2d769  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d2d772  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d2d77b  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d2d783  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d2d78b  4c8d8c24e0000000        LEA R9,[RSP + 0xe0]
00d2d793  4c898c2438010000        MOV qword ptr [RSP + 0x138],R9
00d2d79b  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00d2d7a3  4c898c2420010000        MOV qword ptr [RSP + 0x120],R9
00d2d7ab  4c8d9424c8000000        LEA R10,[RSP + 0xc8]
00d2d7b3  4c89942428010000        MOV qword ptr [RSP + 0x128],R10
00d2d7bb  488d842420010000        LEA RAX,[RSP + 0x120]
00d2d7c3  488d5c2470              LEA RBX,[RSP + 0x70]
00d2d7c8  31c9                    XOR ECX,ECX
00d2d7ca  31ff                    XOR EDI,EDI
00d2d7cc  be02000000              MOV ESI,0x2
00d2d7d1  41b801000000            MOV R8D,0x1
00d2d7d7  e8a42872ff              CALL 0x00450080
00d2d7dc  0f1f4000                NOP dword ptr [RAX]
00d2d7e0  4885c0                  TEST RAX,RAX
00d2d7e3  7558                    JNZ 0x00d2d83d
00d2d7e5  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00d2d7ed  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d2d7f2  48898880000000          MOV qword ptr [RAX + 0x80],RCX
00d2d7f9  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00d2d7fe  48899888000000          MOV qword ptr [RAX + 0x88],RBX
00d2d805  833dd4bd560100          CMP dword ptr [0x022995e0],0x0
00d2d80c  7512                    JNZ 0x00d2d820
00d2d80e  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d2d816  e928ffffff              JMP 0x00d2d743
00d2d820  e89b6474ff              CALL 0x00473cc0
00d2d825  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d2d82d  498933                  MOV qword ptr [R11],RSI
00d2d830  488b7878                MOV RDI,qword ptr [RAX + 0x78]
00d2d834  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d2d838  e906ffffff              JMP 0x00d2d743
00d2d83d  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d2d845  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d2d84d  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2d855  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00d2d85d  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d2d862  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d2d86a  488b02                  MOV RAX,qword ptr [RDX]
00d2d86d  ffd0                    CALL RAX
00d2d86f  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d2d877  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d2d87f  4881c470010000          ADD RSP,0x170
00d2d886  5d                      POP RBP
00d2d887  c3                      RET
00d2d8a6  e8954474ff              CALL 0x00471d40
00d2d8ab  e990f9ffff              JMP 0x00d2d240
