// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesInPaint.func1
// function_id: FUNC-0xe502e0
// entry: 0xe502e0  body_end(excl): 0xe50b2a
// instructions: 384

00e502e0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e502e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e502ec  0f861b080000            JBE 0x00e50b0d
00e502f2  55                      PUSH RBP
00e502f3  4889e5                  MOV RBP,RSP
00e502f6  4881ec68010000          SUB RSP,0x168
00e502fd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e50305  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e5030d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e50314  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e50318  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e50320  4889d8                  MOV RAX,RBX
00e50323  ffd1                    CALL RCX
00e50325  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5032a  7508                    JNZ 0x00e50334
00e5032c  31c9                    XOR ECX,ECX
00e5032e  31db                    XOR EBX,EBX
00e50330  31c0                    XOR EAX,EAX
00e50332  eb42                    JMP 0x00e50376
00e50334  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5033c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e50343  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5034b  ffd2                    CALL RDX
00e5034d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e50351  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e50355  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5035d  488d053c571500          LEA RAX,[0xfa5aa0]
00e50364  e817fb5bff              CALL 0x0040fe80
00e50369  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e50371  e8aa1763ff              CALL 0x00481b20
00e50376  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e5037b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e50380  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e50388  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e50390  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e50397  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5039f  90                      NOP
00e503a0  ffd6                    CALL RSI
00e503a2  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e503aa  488d052fa41b00          LEA RAX,[0x100a7e0]
00e503b1  e8ca1f5cff              CALL 0x00412380
00e503b6  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e503bb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e503bf  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e503c4  48895010                MOV qword ptr [RAX + 0x10],RDX
00e503c8  833d1192440100          CMP dword ptr [0x022995e0],0x0
00e503cf  750f                    JNZ 0x00e503e0
00e503d1  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e503d9  eb15                    JMP 0x00e503f0
00e503e0  e8bb3862ff              CALL 0x00473ca0
00e503e5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e503ed  498933                  MOV qword ptr [R11],RSI
00e503f0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e503f8  488930                  MOV qword ptr [RAX],RSI
00e503fb  488d1d9e66ca00          LEA RBX,[0x1af6aa0]
00e50402  4889c1                  MOV RCX,RAX
00e50405  488d05945b1500          LEA RAX,[0xfa5fa0]
00e5040c  e86ffb5bff              CALL 0x0040ff80
00e50411  4885c0                  TEST RAX,RAX
00e50414  7445                    JZ 0x00e5045b
00e50416  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e5041f  488d0d7a66ca00          LEA RCX,[0x1af6aa0]
00e50426  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5042e  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e50436  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e5043e  488d059b9a1b00          LEA RAX,[0x1009ee0]
00e50445  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5044d  e86ef65bff              CALL 0x0040fac0
00e50452  488d0d3fafca00          LEA RCX,[0x1afb398]
00e50459  eb43                    JMP 0x00e5049e
00e5045b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e50464  488d0d3566ca00          LEA RCX,[0x1af6aa0]
00e5046b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e50473  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e5047b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e50483  488d05f6c51a00          LEA RAX,[0xffca80]
00e5048a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e50492  e829f65bff              CALL 0x0040fac0
00e50497  488d0d22afca00          LEA RCX,[0x1afb3c0]
00e5049e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e504a6  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e504aa  833d2f91440100          CMP dword ptr [0x022995e0],0x0
00e504b1  7410                    JZ 0x00e504c3
00e504b3  e8083862ff              CALL 0x00473cc0
00e504b8  498903                  MOV qword ptr [R11],RAX
00e504bb  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e504bf  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e504c3  48894248                MOV qword ptr [RDX + 0x48],RAX
00e504c7  488d05f28b2300          LEA RAX,[0x10890c0]
00e504ce  e8ad1e5cff              CALL 0x00412380
00e504d3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e504db  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e504e3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e504ea  488d1def570c00          LEA RBX,[0xf15ce0]
00e504f1  4889c6                  MOV RSI,RAX
00e504f4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e504fc  4889f1                  MOV RCX,RSI
00e504ff  90                      NOP
00e50500  ffd2                    CALL RDX
00e50502  4885c0                  TEST RAX,RAX
00e50505  0f84b9020000            JZ 0x00e507c4
00e5050b  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5050f  4889d8                  MOV RAX,RBX
00e50512  ffd1                    CALL RCX
00e50514  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5051c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e50524  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5052c  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e50533  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5053b  ffd2                    CALL RDX
00e5053d  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e50545  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e5054a  488d05cfbd0f00          LEA RAX,[0xf4c320]
00e50551  e82a1e5cff              CALL 0x00412380
00e50556  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e5055e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e50566  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e5056e  e8adf75bff              CALL 0x0040fd20
00e50573  488d0d469f0e00          LEA RCX,[0xf3a4c0]
00e5057a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e50582  48890a                  MOV qword ptr [RDX],RCX
00e50585  833d5490440100          CMP dword ptr [0x022995e0],0x0
00e5058c  7410                    JZ 0x00e5059e
00e5058e  e82d3762ff              CALL 0x00473cc0
00e50593  498903                  MOV qword ptr [R11],RAX
00e50596  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5059a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5059e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e505a2  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e505aa  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e505af  e86cf75bff              CALL 0x0040fd20
00e505b4  488d0d059f0e00          LEA RCX,[0xf3a4c0]
00e505bb  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e505c3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e505c7  833d1290440100          CMP dword ptr [0x022995e0],0x0
00e505ce  7410                    JZ 0x00e505e0
00e505d0  e8eb3662ff              CALL 0x00473cc0
00e505d5  498903                  MOV qword ptr [R11],RAX
00e505d8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e505dc  4d894308                MOV qword ptr [R11 + 0x8],R8
00e505e0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e505e4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e505ec  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e505f4  4889d1                  MOV RCX,RDX
00e505f7  bf02000000              MOV EDI,0x2
00e505fc  4889fe                  MOV RSI,RDI
00e505ff  90                      NOP
00e50600  e89bb8ecff              CALL 0x00d1bea0
00e50605  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e5060d  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e50614  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5061c  41ffd0                  CALL R8
00e5061f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e50623  4889d8                  MOV RAX,RBX
00e50626  ffd2                    CALL RDX
00e50628  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e50630  90                      NOP
00e50631  bb0c000000              MOV EBX,0xc
00e50636  488d0560952a00          LEA RAX,[0x10f9b9d]
00e5063d  0f1f00                  NOP dword ptr [RAX]
00e50640  e8bb0c8fff              CALL 0x00741300
00e50645  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5064d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e50655  488d05a4d10f00          LEA RAX,[0xf4d800]
00e5065c  0f1f4000                NOP dword ptr [RAX]
00e50660  e81b1d5cff              CALL 0x00412380
00e50665  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e5066d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e50675  488d15921c2c00          LEA RDX,[0x111230e]
00e5067c  488910                  MOV qword ptr [RAX],RDX
00e5067f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e50687  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5068f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e50697  488d05c2821e00          LEA RAX,[0x1038960]
00e5069e  6690                    NOP
00e506a0  e8bb775cff              CALL 0x00417e60
00e506a5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e506ad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e506b5  833d248f440100          CMP dword ptr [0x022995e0],0x0
00e506bc  750a                    JNZ 0x00e506c8
00e506be  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e506c6  eb17                    JMP 0x00e506df
00e506c8  e8f33562ff              CALL 0x00473cc0
00e506cd  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e506d5  49890b                  MOV qword ptr [R11],RCX
00e506d8  488b10                  MOV RDX,qword ptr [RAX]
00e506db  49895308                MOV qword ptr [R11 + 0x8],RDX
00e506df  488908                  MOV qword ptr [RAX],RCX
00e506e2  b8e9030000              MOV EAX,0x3e9
00e506e7  bb0a000000              MOV EBX,0xa
00e506ec  e86fca63ff              CALL 0x0048d160
00e506f1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e506f9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e506fe  488b0d931c4101          MOV RCX,qword ptr [0x02262398]
00e50705  488d05b4eb1300          LEA RAX,[0xf8f2c0]
00e5070c  4889cb                  MOV RBX,RCX
00e5070f  b9e9030000              MOV ECX,0x3e9
00e50714  e8275e5cff              CALL 0x00416540
00e50719  488b18                  MOV RBX,qword ptr [RAX]
00e5071c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e50720  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e50729  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e50732  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e5073a  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e50742  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e50747  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e5074f  31c0                    XOR EAX,EAX
00e50751  488d3dd8d4c900          LEA RDI,[0x1aedc30]
00e50758  be01000000              MOV ESI,0x1
00e5075d  4c8d0578922c00          LEA R8,[0x11199dc]
00e50764  41b924000000            MOV R9D,0x24
00e5076a  e8b18d60ff              CALL 0x00459520
00e5076f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e50777  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e5077f  488d051a6e1700          LEA RAX,[0xfc75a0]
00e50786  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e5078e  e82df35bff              CALL 0x0040fac0
00e50793  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5079b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5079f  bb90010000              MOV EBX,0x190
00e507a4  4889c7                  MOV RDI,RAX
00e507a7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e507af  4889ca                  MOV RDX,RCX
00e507b2  488d0de76d1700          LEA RCX,[0xfc75a0]
00e507b9  ffd2                    CALL RDX
00e507bb  4881c468010000          ADD RSP,0x168
00e507c2  5d                      POP RBP
00e507c3  c3                      RET
00e507c4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e507cc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e507d3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e507db  ffd2                    CALL RDX
00e507dd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e507e5  488d05f49f1b00          LEA RAX,[0x100a7e0]
00e507ec  e88f1b5cff              CALL 0x00412380
00e507f1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e507f6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e507fa  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e507ff  48894810                MOV qword ptr [RAX + 0x10],RCX
00e50803  833dd68d440100          CMP dword ptr [0x022995e0],0x0
00e5080a  750a                    JNZ 0x00e50816
00e5080c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e50814  eb10                    JMP 0x00e50826
00e50816  e8853462ff              CALL 0x00473ca0
00e5081b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e50823  498913                  MOV qword ptr [R11],RDX
00e50826  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e5082e  488910                  MOV qword ptr [RAX],RDX
00e50831  488d1d6862ca00          LEA RBX,[0x1af6aa0]
00e50838  4889c1                  MOV RCX,RAX
00e5083b  488d055e571500          LEA RAX,[0xfa5fa0]
00e50842  e839f75bff              CALL 0x0040ff80
00e50847  4885c0                  TEST RAX,RAX
00e5084a  743c                    JZ 0x00e50888
00e5084c  488d0d4d62ca00          LEA RCX,[0x1af6aa0]
00e50853  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e5085b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e50863  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e5086b  488d056e961b00          LEA RAX,[0x1009ee0]
00e50872  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5087a  e841f25bff              CALL 0x0040fac0
00e5087f  488d0d12abca00          LEA RCX,[0x1afb398]
00e50886  eb3a                    JMP 0x00e508c2
00e50888  488d0d1162ca00          LEA RCX,[0x1af6aa0]
00e5088f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e50897  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e5089f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e508a7  488d05d2c11a00          LEA RAX,[0xffca80]
00e508ae  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e508b6  e805f25bff              CALL 0x0040fac0
00e508bb  488d0dfeaaca00          LEA RCX,[0x1afb3c0]
00e508c2  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e508ca  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e508ce  833d0b8d440100          CMP dword ptr [0x022995e0],0x0
00e508d5  7410                    JZ 0x00e508e7
00e508d7  e8e43362ff              CALL 0x00473cc0
00e508dc  498903                  MOV qword ptr [R11],RAX
00e508df  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e508e3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e508e7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e508eb  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e508f4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e508fc  488b3a                  MOV RDI,qword ptr [RDX]
00e508ff  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e50903  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e5090b  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e50913  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e5091b  4c8d442460              LEA R8,[RSP + 0x60]
00e50920  e89b91ffff              CALL 0x00e49ac0
00e50925  483dc8000000            CMP RAX,0xc8
00e5092b  0f84d3010000            JZ 0x00e50b04
00e50931  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e50936  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e5093e  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e50943  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e50948  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e50950  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e50957  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5095f  90                      NOP
00e50960  ffd2                    CALL RDX
00e50962  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e50966  4889d8                  MOV RAX,RBX
00e50969  ffd1                    CALL RCX
00e5096b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e50973  90                      NOP
00e50974  bb0c000000              MOV EBX,0xc
00e50979  488d051d922a00          LEA RAX,[0x10f9b9d]
00e50980  e87b098fff              CALL 0x00741300
00e50985  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5098d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e50995  488d0564ce0f00          LEA RAX,[0xf4d800]
00e5099c  0f1f4000                NOP dword ptr [RAX]
00e509a0  e8db195cff              CALL 0x00412380
00e509a5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e509ad  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e509b5  488d0d52192c00          LEA RCX,[0x111230e]
00e509bc  488908                  MOV qword ptr [RAX],RCX
00e509bf  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e509c7  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e509cf  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e509d7  488d05827f1e00          LEA RAX,[0x1038960]
00e509de  6690                    NOP
00e509e0  e87b745cff              CALL 0x00417e60
00e509e5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e509ed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e509f5  833de48b440100          CMP dword ptr [0x022995e0],0x0
00e509fc  750a                    JNZ 0x00e50a08
00e509fe  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e50a06  eb17                    JMP 0x00e50a1f
00e50a08  e8b33262ff              CALL 0x00473cc0
00e50a0d  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e50a15  49890b                  MOV qword ptr [R11],RCX
00e50a18  488b10                  MOV RDX,qword ptr [RAX]
00e50a1b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e50a1f  488908                  MOV qword ptr [RAX],RCX
00e50a22  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e50a27  bb0a000000              MOV EBX,0xa
00e50a2c  e82fc763ff              CALL 0x0048d160
00e50a31  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e50a39  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e50a3e  488b0d53194101          MOV RCX,qword ptr [0x02262398]
00e50a45  488d0574e81300          LEA RAX,[0xf8f2c0]
00e50a4c  4889cb                  MOV RBX,RCX
00e50a4f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e50a54  e8e75a5cff              CALL 0x00416540
00e50a59  488b18                  MOV RBX,qword ptr [RAX]
00e50a5c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e50a60  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e50a69  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e50a72  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e50a7a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e50a82  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e50a87  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e50a8f  31c0                    XOR EAX,EAX
00e50a91  488d3d98d1c900          LEA RDI,[0x1aedc30]
00e50a98  be01000000              MOV ESI,0x1
00e50a9d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e50aa5  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e50aaa  e8718a60ff              CALL 0x00459520
00e50aaf  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e50ab7  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e50abf  488d05da6a1700          LEA RAX,[0xfc75a0]
00e50ac6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e50ace  e8edef5bff              CALL 0x0040fac0
00e50ad3  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e50adb  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e50adf  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e50ae4  4889c7                  MOV RDI,RAX
00e50ae7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e50aef  4889ca                  MOV RDX,RCX
00e50af2  488d0da76a1700          LEA RCX,[0xfc75a0]
00e50af9  ffd2                    CALL RDX
00e50afb  4881c468010000          ADD RSP,0x168
00e50b02  5d                      POP RBP
00e50b03  c3                      RET
00e50b04  4881c468010000          ADD RSP,0x168
00e50b0b  5d                      POP RBP
00e50b0c  c3                      RET
00e50b0d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e50b12  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e50b17  e8241262ff              CALL 0x00471d40
00e50b1c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e50b21  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e50b26  e9b5f7ffff              JMP 0x00e502e0
