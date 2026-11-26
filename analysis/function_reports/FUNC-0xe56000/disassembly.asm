// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesAutoRmWatermark.func1
// function_id: FUNC-0xe56000
// entry: 0xe56000  body_end(excl): 0xe5684a
// instructions: 384

00e56000  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e56008  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5600c  0f861b080000            JBE 0x00e5682d
00e56012  55                      PUSH RBP
00e56013  4889e5                  MOV RBP,RSP
00e56016  4881ec68010000          SUB RSP,0x168
00e5601d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e56025  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e5602d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e56034  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e56038  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e56040  4889d8                  MOV RAX,RBX
00e56043  ffd1                    CALL RCX
00e56045  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5604a  7508                    JNZ 0x00e56054
00e5604c  31c9                    XOR ECX,ECX
00e5604e  31db                    XOR EBX,EBX
00e56050  31c0                    XOR EAX,EAX
00e56052  eb42                    JMP 0x00e56096
00e56054  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5605c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e56063  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5606b  ffd2                    CALL RDX
00e5606d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e56071  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e56075  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5607d  488d051cfa1400          LEA RAX,[0xfa5aa0]
00e56084  e8f79d5bff              CALL 0x0040fe80
00e56089  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e56091  e88aba62ff              CALL 0x00481b20
00e56096  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e5609b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e560a0  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e560a8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e560b0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e560b7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e560bf  90                      NOP
00e560c0  ffd6                    CALL RSI
00e560c2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e560ca  488d050f471b00          LEA RAX,[0x100a7e0]
00e560d1  e8aac25bff              CALL 0x00412380
00e560d6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e560db  48894808                MOV qword ptr [RAX + 0x8],RCX
00e560df  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e560e4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e560e8  833df134440100          CMP dword ptr [0x022995e0],0x0
00e560ef  750f                    JNZ 0x00e56100
00e560f1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e560f9  eb15                    JMP 0x00e56110
00e56100  e89bdb61ff              CALL 0x00473ca0
00e56105  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e5610d  498933                  MOV qword ptr [R11],RSI
00e56110  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e56118  488930                  MOV qword ptr [RAX],RSI
00e5611b  488d1d7e09ca00          LEA RBX,[0x1af6aa0]
00e56122  4889c1                  MOV RCX,RAX
00e56125  488d0574fe1400          LEA RAX,[0xfa5fa0]
00e5612c  e84f9e5bff              CALL 0x0040ff80
00e56131  4885c0                  TEST RAX,RAX
00e56134  7445                    JZ 0x00e5617b
00e56136  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e5613f  488d0d5a09ca00          LEA RCX,[0x1af6aa0]
00e56146  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5614e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e56156  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e5615e  488d057b3d1b00          LEA RAX,[0x1009ee0]
00e56165  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5616d  e84e995bff              CALL 0x0040fac0
00e56172  488d0d1f52ca00          LEA RCX,[0x1afb398]
00e56179  eb43                    JMP 0x00e561be
00e5617b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e56184  488d0d1509ca00          LEA RCX,[0x1af6aa0]
00e5618b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e56193  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e5619b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e561a3  488d05d6681a00          LEA RAX,[0xffca80]
00e561aa  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e561b2  e809995bff              CALL 0x0040fac0
00e561b7  488d0d0252ca00          LEA RCX,[0x1afb3c0]
00e561be  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e561c6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e561ca  833d0f34440100          CMP dword ptr [0x022995e0],0x0
00e561d1  7410                    JZ 0x00e561e3
00e561d3  e8e8da61ff              CALL 0x00473cc0
00e561d8  498903                  MOV qword ptr [R11],RAX
00e561db  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e561df  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e561e3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e561e7  488d0592872200          LEA RAX,[0x107e980]
00e561ee  e88dc15bff              CALL 0x00412380
00e561f3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e561fb  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56203  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5620a  488d1dcff80b00          LEA RBX,[0xf15ae0]
00e56211  4889c6                  MOV RSI,RAX
00e56214  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5621c  4889f1                  MOV RCX,RSI
00e5621f  90                      NOP
00e56220  ffd2                    CALL RDX
00e56222  4885c0                  TEST RAX,RAX
00e56225  0f84b9020000            JZ 0x00e564e4
00e5622b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5622f  4889d8                  MOV RAX,RBX
00e56232  ffd1                    CALL RCX
00e56234  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5623c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e56244  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5624c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e56253  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5625b  ffd2                    CALL RDX
00e5625d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e56265  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e5626a  488d05af600f00          LEA RAX,[0xf4c320]
00e56271  e80ac15bff              CALL 0x00412380
00e56276  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e5627e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e56286  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e5628e  e88d9a5bff              CALL 0x0040fd20
00e56293  488d0d26420e00          LEA RCX,[0xf3a4c0]
00e5629a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e562a2  48890a                  MOV qword ptr [RDX],RCX
00e562a5  833d3433440100          CMP dword ptr [0x022995e0],0x0
00e562ac  7410                    JZ 0x00e562be
00e562ae  e80dda61ff              CALL 0x00473cc0
00e562b3  498903                  MOV qword ptr [R11],RAX
00e562b6  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e562ba  49897308                MOV qword ptr [R11 + 0x8],RSI
00e562be  48894208                MOV qword ptr [RDX + 0x8],RAX
00e562c2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e562ca  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e562cf  e84c9a5bff              CALL 0x0040fd20
00e562d4  488d0de5410e00          LEA RCX,[0xf3a4c0]
00e562db  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e562e3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e562e7  833df232440100          CMP dword ptr [0x022995e0],0x0
00e562ee  7410                    JZ 0x00e56300
00e562f0  e8cbd961ff              CALL 0x00473cc0
00e562f5  498903                  MOV qword ptr [R11],RAX
00e562f8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e562fc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e56300  48894218                MOV qword ptr [RDX + 0x18],RAX
00e56304  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e5630c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e56314  4889d1                  MOV RCX,RDX
00e56317  bf02000000              MOV EDI,0x2
00e5631c  4889fe                  MOV RSI,RDI
00e5631f  90                      NOP
00e56320  e87b5becff              CALL 0x00d1bea0
00e56325  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e5632d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e56334  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5633c  41ffd0                  CALL R8
00e5633f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e56343  4889d8                  MOV RAX,RBX
00e56346  ffd2                    CALL RDX
00e56348  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e56350  90                      NOP
00e56351  bb0c000000              MOV EBX,0xc
00e56356  488d0540382a00          LEA RAX,[0x10f9b9d]
00e5635d  0f1f00                  NOP dword ptr [RAX]
00e56360  e89baf8eff              CALL 0x00741300
00e56365  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5636d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e56375  488d0584740f00          LEA RAX,[0xf4d800]
00e5637c  0f1f4000                NOP dword ptr [RAX]
00e56380  e8fbbf5bff              CALL 0x00412380
00e56385  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e5638d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e56395  488d1572bf2b00          LEA RDX,[0x111230e]
00e5639c  488910                  MOV qword ptr [RAX],RDX
00e5639f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e563a7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e563af  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e563b7  488d05a2251e00          LEA RAX,[0x1038960]
00e563be  6690                    NOP
00e563c0  e89b1a5cff              CALL 0x00417e60
00e563c5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e563cd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e563d5  833d0432440100          CMP dword ptr [0x022995e0],0x0
00e563dc  750a                    JNZ 0x00e563e8
00e563de  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e563e6  eb17                    JMP 0x00e563ff
00e563e8  e8d3d861ff              CALL 0x00473cc0
00e563ed  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e563f5  49890b                  MOV qword ptr [R11],RCX
00e563f8  488b10                  MOV RDX,qword ptr [RAX]
00e563fb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e563ff  488908                  MOV qword ptr [RAX],RCX
00e56402  b8e9030000              MOV EAX,0x3e9
00e56407  bb0a000000              MOV EBX,0xa
00e5640c  e84f6d63ff              CALL 0x0048d160
00e56411  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e56419  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5641e  488b0d73bf4001          MOV RCX,qword ptr [0x02262398]
00e56425  488d05948e1300          LEA RAX,[0xf8f2c0]
00e5642c  4889cb                  MOV RBX,RCX
00e5642f  b9e9030000              MOV ECX,0x3e9
00e56434  e807015cff              CALL 0x00416540
00e56439  488b18                  MOV RBX,qword ptr [RAX]
00e5643c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e56440  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e56449  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e56452  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e5645a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e56462  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e56467  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e5646f  31c0                    XOR EAX,EAX
00e56471  488d3db877c900          LEA RDI,[0x1aedc30]
00e56478  be01000000              MOV ESI,0x1
00e5647d  4c8d0558352c00          LEA R8,[0x11199dc]
00e56484  41b924000000            MOV R9D,0x24
00e5648a  e8913060ff              CALL 0x00459520
00e5648f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e56497  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e5649f  488d05fa101700          LEA RAX,[0xfc75a0]
00e564a6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e564ae  e80d965bff              CALL 0x0040fac0
00e564b3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e564bb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e564bf  bb90010000              MOV EBX,0x190
00e564c4  4889c7                  MOV RDI,RAX
00e564c7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e564cf  4889ca                  MOV RDX,RCX
00e564d2  488d0dc7101700          LEA RCX,[0xfc75a0]
00e564d9  ffd2                    CALL RDX
00e564db  4881c468010000          ADD RSP,0x168
00e564e2  5d                      POP RBP
00e564e3  c3                      RET
00e564e4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e564ec  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e564f3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e564fb  ffd2                    CALL RDX
00e564fd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e56505  488d05d4421b00          LEA RAX,[0x100a7e0]
00e5650c  e86fbe5bff              CALL 0x00412380
00e56511  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e56516  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5651a  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e5651f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e56523  833db630440100          CMP dword ptr [0x022995e0],0x0
00e5652a  750a                    JNZ 0x00e56536
00e5652c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e56534  eb10                    JMP 0x00e56546
00e56536  e865d761ff              CALL 0x00473ca0
00e5653b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e56543  498913                  MOV qword ptr [R11],RDX
00e56546  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e5654e  488910                  MOV qword ptr [RAX],RDX
00e56551  488d1d4805ca00          LEA RBX,[0x1af6aa0]
00e56558  4889c1                  MOV RCX,RAX
00e5655b  488d053efa1400          LEA RAX,[0xfa5fa0]
00e56562  e8199a5bff              CALL 0x0040ff80
00e56567  4885c0                  TEST RAX,RAX
00e5656a  743c                    JZ 0x00e565a8
00e5656c  488d0d2d05ca00          LEA RCX,[0x1af6aa0]
00e56573  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5657b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e56583  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e5658b  488d054e391b00          LEA RAX,[0x1009ee0]
00e56592  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5659a  e821955bff              CALL 0x0040fac0
00e5659f  488d0df24dca00          LEA RCX,[0x1afb398]
00e565a6  eb3a                    JMP 0x00e565e2
00e565a8  488d0df104ca00          LEA RCX,[0x1af6aa0]
00e565af  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e565b7  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e565bf  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e565c7  488d05b2641a00          LEA RAX,[0xffca80]
00e565ce  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e565d6  e8e5945bff              CALL 0x0040fac0
00e565db  488d0dde4dca00          LEA RCX,[0x1afb3c0]
00e565e2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e565ea  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e565ee  833deb2f440100          CMP dword ptr [0x022995e0],0x0
00e565f5  7410                    JZ 0x00e56607
00e565f7  e8c4d661ff              CALL 0x00473cc0
00e565fc  498903                  MOV qword ptr [R11],RAX
00e565ff  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e56603  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e56607  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5660b  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e56614  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e5661c  488b3a                  MOV RDI,qword ptr [RDX]
00e5661f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e56623  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e5662b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e56633  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e5663b  4c8d442460              LEA R8,[RSP + 0x60]
00e56640  e87b34ffff              CALL 0x00e49ac0
00e56645  483dc8000000            CMP RAX,0xc8
00e5664b  0f84d3010000            JZ 0x00e56824
00e56651  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e56656  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e5665e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e56663  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e56668  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e56670  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e56677  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5667f  90                      NOP
00e56680  ffd2                    CALL RDX
00e56682  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e56686  4889d8                  MOV RAX,RBX
00e56689  ffd1                    CALL RCX
00e5668b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e56693  90                      NOP
00e56694  bb0c000000              MOV EBX,0xc
00e56699  488d05fd342a00          LEA RAX,[0x10f9b9d]
00e566a0  e85bac8eff              CALL 0x00741300
00e566a5  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e566ad  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e566b5  488d0544710f00          LEA RAX,[0xf4d800]
00e566bc  0f1f4000                NOP dword ptr [RAX]
00e566c0  e8bbbc5bff              CALL 0x00412380
00e566c5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e566cd  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e566d5  488d0d32bc2b00          LEA RCX,[0x111230e]
00e566dc  488908                  MOV qword ptr [RAX],RCX
00e566df  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e566e7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e566ef  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e566f7  488d0562221e00          LEA RAX,[0x1038960]
00e566fe  6690                    NOP
00e56700  e85b175cff              CALL 0x00417e60
00e56705  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5670d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e56715  833dc42e440100          CMP dword ptr [0x022995e0],0x0
00e5671c  750a                    JNZ 0x00e56728
00e5671e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e56726  eb17                    JMP 0x00e5673f
00e56728  e893d561ff              CALL 0x00473cc0
00e5672d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e56735  49890b                  MOV qword ptr [R11],RCX
00e56738  488b10                  MOV RDX,qword ptr [RAX]
00e5673b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5673f  488908                  MOV qword ptr [RAX],RCX
00e56742  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e56747  bb0a000000              MOV EBX,0xa
00e5674c  e80f6a63ff              CALL 0x0048d160
00e56751  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e56759  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5675e  488b0d33bc4001          MOV RCX,qword ptr [0x02262398]
00e56765  488d05548b1300          LEA RAX,[0xf8f2c0]
00e5676c  4889cb                  MOV RBX,RCX
00e5676f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e56774  e8c7fd5bff              CALL 0x00416540
00e56779  488b18                  MOV RBX,qword ptr [RAX]
00e5677c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e56780  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e56789  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e56792  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5679a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e567a2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e567a7  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e567af  31c0                    XOR EAX,EAX
00e567b1  488d3d7874c900          LEA RDI,[0x1aedc30]
00e567b8  be01000000              MOV ESI,0x1
00e567bd  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e567c5  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e567ca  e8512d60ff              CALL 0x00459520
00e567cf  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e567d7  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e567df  488d05ba0d1700          LEA RAX,[0xfc75a0]
00e567e6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e567ee  e8cd925bff              CALL 0x0040fac0
00e567f3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e567fb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e567ff  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e56804  4889c7                  MOV RDI,RAX
00e56807  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5680f  4889ca                  MOV RDX,RCX
00e56812  488d0d870d1700          LEA RCX,[0xfc75a0]
00e56819  ffd2                    CALL RDX
00e5681b  4881c468010000          ADD RSP,0x168
00e56822  5d                      POP RBP
00e56823  c3                      RET
00e56824  4881c468010000          ADD RSP,0x168
00e5682b  5d                      POP RBP
00e5682c  c3                      RET
00e5682d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e56832  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e56837  e804b561ff              CALL 0x00471d40
00e5683c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e56841  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e56846  e9b5f7ffff              JMP 0x00e56000
