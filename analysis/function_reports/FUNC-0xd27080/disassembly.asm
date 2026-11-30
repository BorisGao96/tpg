// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.(*repo).BatchInsert
// function_id: FUNC-0xd27080
// entry: 0xd27080  body_end(excl): 0xd27d64
// instructions: 586

00d27080  4c8da424a0feffff        LEA R12,[RSP + -0x160]
00d27088  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2708c  0f866f0c0000            JBE 0x00d27d01
00d27092  55                      PUSH RBP
00d27093  4889e5                  MOV RBP,RSP
00d27096  4881ecd8010000          SUB RSP,0x1d8
00d2709d  66440fd6bc24d0010000    MOVQ qword ptr [RSP + 0x1d0],XMM15
00d270a7  4c898c2430020000        MOV qword ptr [RSP + 0x230],R9
00d270af  4c89842428020000        MOV qword ptr [RSP + 0x228],R8
00d270b7  4889b42420020000        MOV qword ptr [RSP + 0x220],RSI
00d270bf  4889bc2418020000        MOV qword ptr [RSP + 0x218],RDI
00d270c7  4c899c2440020000        MOV qword ptr [RSP + 0x240],R11
00d270cf  4c89942438020000        MOV qword ptr [RSP + 0x238],R10
00d270d7  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00d270df  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d270e7  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d270ec  48c78424b801000000000000  MOV qword ptr [RSP + 0x1b8],0x0
00d270f8  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d27101  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00d2710a  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d27113  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d2711b  488b9c24f0010000        MOV RBX,qword ptr [RSP + 0x1f0]
00d27123  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d2712b  e8908c6eff              CALL 0x0040fdc0
00d27130  4889c3                  MOV RBX,RAX
00d27133  488d05e6072a00          LEA RAX,[0xfc7920]
00d2713a  e821ab7fff              CALL 0x00521c60
00d2713f  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d27144  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d2714c  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d27151  488d0548082a00          LEA RAX,[0xfc79a0]
00d27158  e823b26eff              CALL 0x00412380
00d2715d  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00d27165  48c70000000000          MOV qword ptr [RAX],0x0
00d2716c  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d27174  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d2717c  0f1f4000                NOP dword ptr [RAX]
00d27180  e8db38ffff              CALL 0x00d1aa60
00d27185  bb0a000000              MOV EBX,0xa
00d2718a  e8d15f76ff              CALL 0x0048d160
00d2718f  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d27197  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d2719c  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d271a4  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d271ac  e82f3dffff              CALL 0x00d1aee0
00d271b1  4885c0                  TEST RAX,RAX
00d271b4  750f                    JNZ 0x00d271c5
00d271b6  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d271bb  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d271c3  eb20                    JMP 0x00d271e5
00d271c5  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d271cd  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d271d5  e8063dffff              CALL 0x00d1aee0
00d271da  bb0a000000              MOV EBX,0xa
00d271df  90                      NOP
00d271e0  e87b5f76ff              CALL 0x0048d160
00d271e5  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d271ed  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d271f2  488b0d67bf5301          MOV RCX,qword ptr [0x02263160]
00d271f9  488b1568bf5301          MOV RDX,qword ptr [0x02263168]
00d27200  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d27204  4889d0                  MOV RAX,RDX
00d27207  ffd1                    CALL RCX
00d27209  84c0                    TEST AL,AL
00d2720b  750f                    JNZ 0x00d2721c
00d2720d  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d27212  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d2721a  eb29                    JMP 0x00d27245
00d2721c  488d8424e0000000        LEA RAX,[RSP + 0xe0]
00d27224  488d1d68333c00          LEA RBX,[0x10ea593]
00d2722b  b904000000              MOV ECX,0x4
00d27230  488bbc2430010000        MOV RDI,qword ptr [RSP + 0x130]
00d27238  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00d2723d  0f1f00                  NOP dword ptr [RAX]
00d27240  e83b2273ff              CALL 0x00459480
00d27245  b905000000              MOV ECX,0x5
00d2724a  4889c7                  MOV RDI,RAX
00d2724d  4889de                  MOV RSI,RBX
00d27250  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00d27258  488d1d87803c00          LEA RBX,[0x10ef2e6]
00d2725f  90                      NOP
00d27260  e81b2273ff              CALL 0x00459480
00d27265  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00d2726d  4883fe0a                CMP RSI,0xa
00d27271  7532                    JNZ 0x00d272a5
00d27273  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d2727d  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00d27285  483917                  CMP qword ptr [RDI],RDX
00d27288  752d                    JNZ 0x00d272b7
00d2728a  66817f086f6e            CMP word ptr [RDI + 0x8],0x6e6f
00d27290  7525                    JNZ 0x00d272b7
00d27292  bb20000000              MOV EBX,0x20
00d27297  488d05a7ce3e00          LEA RAX,[0x1114145]
00d2729e  6690                    NOP
00d272a0  e98e000000              JMP 0x00d27333
00d272a5  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d272af  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00d272b7  4883fe15                CMP RSI,0x15
00d272bb  7576                    JNZ 0x00d27333
00d272bd  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d272c2  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d272ca  4889f8                  MOV RAX,RDI
00d272cd  488d1d00d83d00          LEA RBX,[0x1104ad4]
00d272d4  b915000000              MOV ECX,0x15
00d272d9  e8a2046eff              CALL 0x00407780
00d272de  6690                    NOP
00d272e0  84c0                    TEST AL,AL
00d272e2  7428                    JZ 0x00d2730c
00d272e4  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d272ee  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00d272f6  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00d272fe  bb20000000              MOV EBX,0x20
00d27303  488d055bce3e00          LEA RAX,[0x1114165]
00d2730a  eb27                    JMP 0x00d27333
00d2730c  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d27316  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00d2731e  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00d27326  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d2732b  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d27333  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d27338  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d27340  4883fe05                CMP RSI,0x5
00d27344  750e                    JNZ 0x00d27354
00d27346  813f6170696b            CMP dword ptr [RDI],0x6b697061
00d2734c  7506                    JNZ 0x00d27354
00d2734e  807f0462                CMP byte ptr [RDI + 0x4],0x62
00d27352  7405                    JZ 0x00d27359
00d27354  4885f6                  TEST RSI,RSI
00d27357  7511                    JNZ 0x00d2736a
00d27359  b91a000000              MOV ECX,0x1a
00d2735e  488d1588473e00          LEA RDX,[0x110baed]
00d27365  e9a1000000              JMP 0x00d2740b
00d2736a  4883fe0a                CMP RSI,0xa
00d2736e  7510                    JNZ 0x00d27380
00d27370  483917                  CMP qword ptr [RDI],RDX
00d27373  750b                    JNZ 0x00d27380
00d27375  66817f086f6e            CMP word ptr [RDI + 0x8],0x6e6f
00d2737b  7447                    JZ 0x00d273c4
00d2737d  0f1f00                  NOP dword ptr [RAX]
00d27380  4883fe15                CMP RSI,0x15
00d27384  7404                    JZ 0x00d2738a
00d27386  31c9                    XOR ECX,ECX
00d27388  eb36                    JMP 0x00d273c0
00d2738a  4889f8                  MOV RAX,RDI
00d2738d  488d1d40d73d00          LEA RBX,[0x1104ad4]
00d27394  b915000000              MOV ECX,0x15
00d27399  e8e2036eff              CALL 0x00407780
00d2739e  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d273a3  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00d273ab  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00d273b3  89c1                    MOV ECX,EAX
00d273b5  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d273bd  0f1f00                  NOP dword ptr [RAX]
00d273c0  84c9                    TEST CL,CL
00d273c2  740e                    JZ 0x00d273d2
00d273c4  b91f000000              MOV ECX,0x1f
00d273c9  488d15c0b63e00          LEA RDX,[0x1112a90]
00d273d0  eb39                    JMP 0x00d2740b
00d273d2  488d8424a0000000        LEA RAX,[RSP + 0xa0]
00d273da  488d1dc7c73c00          LEA RBX,[0x10f3ba8]
00d273e1  b907000000              MOV ECX,0x7
00d273e6  4c8d05ec4e3d00          LEA R8,[0x10fc2d9]
00d273ed  41b90e000000            MOV R9D,0xe
00d273f3  e8282173ff              CALL 0x00459520
00d273f8  4889d9                  MOV RCX,RBX
00d273fb  4889c2                  MOV RDX,RAX
00d273fe  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d27406  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d2740b  31c0                    XOR EAX,EAX
00d2740d  4889d3                  MOV RBX,RDX
00d27410  488d3d4f824000          LEA RDI,[0x112f666]
00d27417  be3a000000              MOV ESI,0x3a
00d2741c  0f1f4000                NOP dword ptr [RAX]
00d27420  e85b2073ff              CALL 0x00459480
00d27425  90                      NOP
00d27426  488d0d04303d00          LEA RCX,[0x10fa431]
00d2742d  bf0c000000              MOV EDI,0xc
00d27432  488bb42418020000        MOV RSI,qword ptr [RSP + 0x218]
00d2743a  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00d27442  49c7c1ffffffff          MOV R9,-0x1
00d27449  e832d57eff              CALL 0x00514980
00d2744e  90                      NOP
00d2744f  488d0d09403d00          LEA RCX,[0x10fb45f]
00d27456  bf0d000000              MOV EDI,0xd
00d2745b  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00d27463  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00d2746b  49c7c1ffffffff          MOV R9,-0x1
00d27472  e809d57eff              CALL 0x00514980
00d27477  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d2747f  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d27487  488d0500dd3d00          LEA RAX,[0x110518e]
00d2748e  bb15000000              MOV EBX,0x15
00d27493  e848ebffff              CALL 0x00d25fe0
00d27498  488d1d21195701          LEA RBX,[0x2298dc0]
00d2749f  4889c1                  MOV RCX,RAX
00d274a2  488d050793dd00          LEA RAX,[0x1b007b0]
00d274a9  e8b27581ff              CALL 0x0053ea60
00d274ae  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00d274b6  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00d274bb  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d274c3  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d274cb  488d35252a3c00          LEA RSI,[0x10e9ef7]
00d274d2  41b804000000            MOV R8D,0x4
00d274d8  e8630dfeff              CALL 0x00d08240
00d274dd  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d274e5  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d274e9  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d274ed  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d274f5  90                      NOP
00d274f6  90                      NOP
00d274f7  bb0c000000              MOV EBX,0xc
00d274fc  488d059a263d00          LEA RAX,[0x10f9b9d]
00d27503  e8f89da1ff              CALL 0x00741300
00d27508  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d27510  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d27518  488d05e1622200          LEA RAX,[0xf4d800]
00d2751f  90                      NOP
00d27520  e85bae6eff              CALL 0x00412380
00d27525  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00d2752d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d27535  488d154c6c3d00          LEA RDX,[0x10fe188]
00d2753c  488910                  MOV qword ptr [RAX],RDX
00d2753f  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d27547  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d2754f  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d27557  488d0502143100          LEA RAX,[0x1038960]
00d2755e  6690                    NOP
00d27560  e8fb086fff              CALL 0x00417e60
00d27565  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2756d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d27575  833d6420570100          CMP dword ptr [0x022995e0],0x0
00d2757c  750a                    JNZ 0x00d27588
00d2757e  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d27586  eb17                    JMP 0x00d2759f
00d27588  e833c774ff              CALL 0x00473cc0
00d2758d  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d27595  498913                  MOV qword ptr [R11],RDX
00d27598  4c8b00                  MOV R8,qword ptr [RAX]
00d2759b  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2759f  488910                  MOV qword ptr [RAX],RDX
00d275a2  31c0                    XOR EAX,EAX
00d275a4  488d1d31c73c00          LEA RBX,[0x10f3cdc]
00d275ab  b907000000              MOV ECX,0x7
00d275b0  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d275b8  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d275bd  0f1f00                  NOP dword ptr [RAX]
00d275c0  e8bb1e73ff              CALL 0x00459480
00d275c5  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d275ca  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d275d2  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d275da  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d275de  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d275e2  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00d275ea  90                      NOP
00d275eb  488d05f2353d00          LEA RAX,[0x10fabe4]
00d275f2  bb0d000000              MOV EBX,0xd
00d275f7  e8049da1ff              CALL 0x00741300
00d275fc  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d27604  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d2760c  488d05ed612200          LEA RAX,[0xf4d800]
00d27613  e868ad6eff              CALL 0x00412380
00d27618  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d2761d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d27621  833db81f570100          CMP dword ptr [0x022995e0],0x0
00d27628  750a                    JNZ 0x00d27634
00d2762a  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d27632  eb10                    JMP 0x00d27644
00d27634  e867c674ff              CALL 0x00473ca0
00d27639  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d27641  498913                  MOV qword ptr [R11],RDX
00d27644  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00d2764c  488910                  MOV qword ptr [RAX],RDX
00d2764f  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00d27657  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d2765f  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d27667  488d05f2123100          LEA RAX,[0x1038960]
00d2766e  e8ed076fff              CALL 0x00417e60
00d27673  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2767b  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d27683  833d561f570100          CMP dword ptr [0x022995e0],0x0
00d2768a  750a                    JNZ 0x00d27696
00d2768c  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00d27694  eb17                    JMP 0x00d276ad
00d27696  e825c674ff              CALL 0x00473cc0
00d2769b  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00d276a3  498913                  MOV qword ptr [R11],RDX
00d276a6  488b30                  MOV RSI,qword ptr [RAX]
00d276a9  49897308                MOV qword ptr [R11 + 0x8],RSI
00d276ad  488910                  MOV qword ptr [RAX],RDX
00d276b0  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d276b8  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d276bd  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d276c2  e8f9866eff              CALL 0x0040fdc0
00d276c7  488d1d121d2000          LEA RBX,[0xf293e0]
00d276ce  4889c1                  MOV RCX,RAX
00d276d1  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d276d9  e8a20efeff              CALL 0x00d08580
00d276de  488b15ebaf5101          MOV RDX,qword ptr [0x022426d0]
00d276e5  488b35ecaf5101          MOV RSI,qword ptr [0x022426d8]
00d276ec  48895058                MOV qword ptr [RAX + 0x58],RDX
00d276f0  833de91e570100          CMP dword ptr [0x022995e0],0x0
00d276f7  7410                    JZ 0x00d27709
00d276f9  e8c2c574ff              CALL 0x00473cc0
00d276fe  498933                  MOV qword ptr [R11],RSI
00d27701  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d27705  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d27709  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d27711  48897060                MOV qword ptr [RAX + 0x60],RSI
00d27715  48c784245801000000000000  MOV qword ptr [RSP + 0x158],0x0
00d27721  488d05b8282b00          LEA RAX,[0xfd9fe0]
00d27728  e853ac6eff              CALL 0x00412380
00d2772d  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d27735  488d0d84e0ffff          LEA RCX,[0xd257c0]
00d2773c  488908                  MOV qword ptr [RAX],RCX
00d2773f  488d05bab92c00          LEA RAX,[0xff3100]
00d27746  e835ac6eff              CALL 0x00412380
00d2774b  48c7400813000000        MOV qword ptr [RAX + 0x8],0x13
00d27753  488d0d02b13d00          LEA RCX,[0x110285c]
00d2775a  488908                  MOV qword ptr [RAX],RCX
00d2775d  48c7401815000000        MOV qword ptr [RAX + 0x18],0x15
00d27765  488d0d22da3d00          LEA RCX,[0x110518e]
00d2776c  48894810                MOV qword ptr [RAX + 0x10],RCX
00d27770  833d691e570100          CMP dword ptr [0x022995e0],0x0
00d27777  750a                    JNZ 0x00d27783
00d27779  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00d27781  eb18                    JMP 0x00d2779b
00d27783  e838c574ff              CALL 0x00473cc0
00d27788  498903                  MOV qword ptr [R11],RAX
00d2778b  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00d27793  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d27797  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2779b  48894208                MOV qword ptr [RDX + 0x8],RAX
00d2779f  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00d277a7  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d277af  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d277b6  4c8d4301                LEA R8,[RBX + 0x1]
00d277ba  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d277c1  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d277c8  4c39c1                  CMP RCX,R8
00d277cb  7327                    JNC 0x00d277f4
00d277cd  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d277d5  4c89c3                  MOV RBX,R8
00d277d8  bf01000000              MOV EDI,0x1
00d277dd  488d353cd02500          LEA RSI,[0xf84820]
00d277e4  e8f7de72ff              CALL 0x004556e0
00d277e9  4989d8                  MOV R8,RBX
00d277ec  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d277f4  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d277fc  4c89842490000000        MOV qword ptr [RSP + 0x90],R8
00d27804  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00d2780c  4889da                  MOV RDX,RBX
00d2780f  4829cb                  SUB RBX,RCX
00d27812  4929d0                  SUB R8,RDX
00d27815  48c1e203                SHL RDX,0x3
00d27819  48c1fb3f                SAR RBX,0x3f
00d2781d  4821da                  AND RDX,RBX
00d27820  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d27824  488dbc2458010000        LEA RDI,[RSP + 0x158]
00d2782c  be01000000              MOV ESI,0x1
00d27831  488d05e8cf2500          LEA RAX,[0xf84820]
00d27838  4c89c1                  MOV RCX,R8
00d2783b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d27840  e81b146fff              CALL 0x00418c60
00d27845  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d2784d  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d27855  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d2785c  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d27864  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d2786b  833d6e1d570100          CMP dword ptr [0x022995e0],0x0
00d27872  750c                    JNZ 0x00d27880
00d27874  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2787c  eb1d                    JMP 0x00d2789b
00d27880  e83bc474ff              CALL 0x00473cc0
00d27885  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2788d  49890b                  MOV qword ptr [R11],RCX
00d27890  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d27897  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2789b  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d278a2  e8b92cfeff              CALL 0x00d0a560
00d278a7  4885ff                  TEST RDI,RDI
00d278aa  0f84b1010000            JZ 0x00d27a61
00d278b0  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00d278b8  4889b42450010000        MOV qword ptr [RSP + 0x150],RSI
00d278c0  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d278c4  4889f0                  MOV RAX,RSI
00d278c7  ffd1                    CALL RCX
00d278c9  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d278d1  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d278d9  488d05a07b2200          LEA RAX,[0xf4f480]
00d278e0  e89baa6eff              CALL 0x00412380
00d278e5  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00d278ed  488d0dcc2b2100          LEA RCX,[0xf3a4c0]
00d278f4  488908                  MOV qword ptr [RAX],RCX
00d278f7  488d1552cedc00          LEA RDX,[0x1af4750]
00d278fe  48895008                MOV qword ptr [RAX + 0x8],RDX
00d27902  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d2790a  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00d27912  e809846eff              CALL 0x0040fd20
00d27917  488d0da22b2100          LEA RCX,[0xf3a4c0]
00d2791e  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00d27926  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2792a  833daf1c570100          CMP dword ptr [0x022995e0],0x0
00d27931  7410                    JZ 0x00d27943
00d27933  e888c374ff              CALL 0x00473cc0
00d27938  498903                  MOV qword ptr [R11],RAX
00d2793b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d2793f  49897308                MOV qword ptr [R11 + 0x8],RSI
00d27943  48894218                MOV qword ptr [RDX + 0x18],RAX
00d27947  31c0                    XOR EAX,EAX
00d27949  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00d27951  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d27956  e8a51e73ff              CALL 0x00459800
00d2795b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d27960  e8bb836eff              CALL 0x0040fd20
00d27965  488d15542b2100          LEA RDX,[0xf3a4c0]
00d2796c  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00d27974  48895120                MOV qword ptr [RCX + 0x20],RDX
00d27978  833d611c570100          CMP dword ptr [0x022995e0],0x0
00d2797f  90                      NOP
00d27980  7410                    JZ 0x00d27992
00d27982  e839c374ff              CALL 0x00473cc0
00d27987  498903                  MOV qword ptr [R11],RAX
00d2798a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d2798e  49895308                MOV qword ptr [R11 + 0x8],RDX
00d27992  48894128                MOV qword ptr [RCX + 0x28],RAX
00d27996  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d2799e  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d279a6  bf03000000              MOV EDI,0x3
00d279ab  4889fe                  MOV RSI,RDI
00d279ae  e8ed44ffff              CALL 0x00d1bea0
00d279b3  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d279bb  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d279c3  488d0d81853e00          LEA RCX,[0x110ff4b]
00d279ca  bf1d000000              MOV EDI,0x1d
00d279cf  e86cf8d2ff              CALL 0x00a57240
00d279d4  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00d279dc  4c8b02                  MOV R8,qword ptr [RDX]
00d279df  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d279e3  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d279e7  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00d279ef  4c898c24c0010000        MOV qword ptr [RSP + 0x1c0],R9
00d279f7  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00d279ff  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d27a07  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00d27a0f  48c7442440a3270000      MOV qword ptr [RSP + 0x40],0x27a3
00d27a18  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d27a1d  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00d27a25  4c8b02                  MOV R8,qword ptr [RDX]
00d27a28  41ffd0                  CALL R8
00d27a2b  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d27a30  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d27a38  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d27a40  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00d27a48  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d27a50  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d27a58  4881c4d8010000          ADD RSP,0x1d8
00d27a5f  5d                      POP RBP
00d27a60  c3                      RET
00d27a61  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d27a69  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d27a6e  488d3debf21e00          LEA RDI,[0xf16d60]
00d27a75  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00d27a7d  0f1f00                  NOP dword ptr [RAX]
00d27a80  e87b397fff              CALL 0x0051b400
00d27a85  4885c0                  TEST RAX,RAX
00d27a88  0f84b3010000            JZ 0x00d27c41
00d27a8e  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00d27a96  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d27a9e  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d27aa2  4889d8                  MOV RAX,RBX
00d27aa5  ffd1                    CALL RCX
00d27aa7  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d27aaf  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00d27ab7  488d05c2792200          LEA RAX,[0xf4f480]
00d27abe  6690                    NOP
00d27ac0  e8bba86eff              CALL 0x00412380
00d27ac5  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d27acd  488d0dec292100          LEA RCX,[0xf3a4c0]
00d27ad4  488908                  MOV qword ptr [RAX],RCX
00d27ad7  488d1582ccdc00          LEA RDX,[0x1af4760]
00d27ade  48895008                MOV qword ptr [RAX + 0x8],RDX
00d27ae2  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d27aea  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00d27af2  e829826eff              CALL 0x0040fd20
00d27af7  488d0dc2292100          LEA RCX,[0xf3a4c0]
00d27afe  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d27b06  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d27b0a  833dcf1a570100          CMP dword ptr [0x022995e0],0x0
00d27b11  7410                    JZ 0x00d27b23
00d27b13  e8a8c174ff              CALL 0x00473cc0
00d27b18  498903                  MOV qword ptr [R11],RAX
00d27b1b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d27b1f  49897308                MOV qword ptr [R11 + 0x8],RSI
00d27b23  48894218                MOV qword ptr [RDX + 0x18],RAX
00d27b27  31c0                    XOR EAX,EAX
00d27b29  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d27b31  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d27b36  e8c51c73ff              CALL 0x00459800
00d27b3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d27b40  e8db816eff              CALL 0x0040fd20
00d27b45  488d1574292100          LEA RDX,[0xf3a4c0]
00d27b4c  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00d27b54  48895120                MOV qword ptr [RCX + 0x20],RDX
00d27b58  833d811a570100          CMP dword ptr [0x022995e0],0x0
00d27b5f  90                      NOP
00d27b60  7410                    JZ 0x00d27b72
00d27b62  e859c174ff              CALL 0x00473cc0
00d27b67  498903                  MOV qword ptr [R11],RAX
00d27b6a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d27b6e  49895308                MOV qword ptr [R11 + 0x8],RDX
00d27b72  48894128                MOV qword ptr [RCX + 0x28],RAX
00d27b76  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d27b7e  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d27b86  bf03000000              MOV EDI,0x3
00d27b8b  4889fe                  MOV RSI,RDI
00d27b8e  e80d43ffff              CALL 0x00d1bea0
00d27b93  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d27b9b  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d27ba3  488d0d56c93f00          LEA RCX,[0x1124500]
00d27baa  bf2c000000              MOV EDI,0x2c
00d27baf  e88cf6d2ff              CALL 0x00a57240
00d27bb4  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00d27bbc  4c8b02                  MOV R8,qword ptr [RDX]
00d27bbf  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d27bc3  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d27bc7  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00d27bcf  4c898c24c0010000        MOV qword ptr [RSP + 0x1c0],R9
00d27bd7  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00d27bdf  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d27be7  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00d27bef  48c7442440a4270000      MOV qword ptr [RSP + 0x40],0x27a4
00d27bf8  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d27bfd  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00d27c05  4c8b02                  MOV R8,qword ptr [RDX]
00d27c08  41ffd0                  CALL R8
00d27c0b  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d27c10  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d27c18  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d27c20  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00d27c28  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d27c30  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d27c38  4881c4d8010000          ADD RSP,0x1d8
00d27c3f  5d                      POP RBP
00d27c40  c3                      RET
00d27c41  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00d27c49  488b08                  MOV RCX,qword ptr [RAX]
00d27c4c  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d27c50  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00d27c54  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00d27c5c  48899c24c0010000        MOV qword ptr [RSP + 0x1c0],RBX
00d27c64  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d27c6c  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00d27c75  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d27c7e  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d27c83  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00d27c8b  488b02                  MOV RAX,qword ptr [RDX]
00d27c8e  ffd0                    CALL RAX
00d27c90  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d27c95  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d27c9d  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d27ca5  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00d27cad  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d27cb5  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d27cbd  4881c4d8010000          ADD RSP,0x1d8
00d27cc4  5d                      POP RBP
00d27cc5  c3                      RET
00d27d01  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d27d06  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d27d0b  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d27d10  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00d27d15  4889742440              MOV qword ptr [RSP + 0x40],RSI
00d27d1a  4c89442448              MOV qword ptr [RSP + 0x48],R8
00d27d1f  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00d27d24  4c89542458              MOV qword ptr [RSP + 0x58],R10
00d27d29  4c895c2460              MOV qword ptr [RSP + 0x60],R11
00d27d2e  e8ada074ff              CALL 0x00471de0
00d27d33  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d27d38  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d27d3d  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d27d42  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d27d47  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d27d4c  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d27d51  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00d27d56  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00d27d5b  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00d27d60  e91bf3ffff              JMP 0x00d27080
