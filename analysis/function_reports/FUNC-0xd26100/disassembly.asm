// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.(*repo).Search
// function_id: FUNC-0xd26100
// entry: 0xd26100  body_end(excl): 0xd27075
// instructions: 682

00d26100  4c8da424f8fdffff        LEA R12,[RSP + -0x208]
00d26108  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2610c  0f860a0f0000            JBE 0x00d2701c
00d26112  55                      PUSH RBP
00d26113  4889e5                  MOV RBP,RSP
00d26116  4881ec80020000          SUB RSP,0x280
00d2611d  66440fd6bc2478020000    MOVQ qword ptr [RSP + 0x278],XMM15
00d26127  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00d2612f  4889b42440030000        MOV qword ptr [RSP + 0x340],RSI
00d26137  4889bc2438030000        MOV qword ptr [RSP + 0x338],RDI
00d2613f  48899c2428030000        MOV qword ptr [RSP + 0x328],RBX
00d26147  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d2614c  48c784241002000000000000  MOV qword ptr [RSP + 0x210],0x0
00d26158  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00d26161  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00d2616a  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d26173  488d05a6ca3100          LEA RAX,[0x1042c20]
00d2617a  488d9c2490020000        LEA RBX,[RSP + 0x290]
00d26182  e839996eff              CALL 0x0040fac0
00d26187  4889c3                  MOV RBX,RAX
00d2618a  488d058fca3100          LEA RAX,[0x1042c20]
00d26191  e8caba7fff              CALL 0x00521c60
00d26196  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d2619e  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d261a6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d261ae  488d05eb182a00          LEA RAX,[0xfc7aa0]
00d261b5  e8c6c16eff              CALL 0x00412380
00d261ba  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00d261c2  48c70000000000          MOV qword ptr [RAX],0x0
00d261c9  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d261d1  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d261d9  e88248ffff              CALL 0x00d1aa60
00d261de  bb0a000000              MOV EBX,0xa
00d261e3  e8786f76ff              CALL 0x0048d160
00d261e8  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d261f0  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d261f5  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d261fd  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d26205  e8d64cffff              CALL 0x00d1aee0
00d2620a  4885c0                  TEST RAX,RAX
00d2620d  750f                    JNZ 0x00d2621e
00d2620f  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d26214  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d2621c  eb1f                    JMP 0x00d2623d
00d2621e  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d26226  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d2622e  e8ad4cffff              CALL 0x00d1aee0
00d26233  bb0a000000              MOV EBX,0xa
00d26238  e8236f76ff              CALL 0x0048d160
00d2623d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d26245  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00d2624d  488b0d0ccf5301          MOV RCX,qword ptr [0x02263160]
00d26254  488b150dcf5301          MOV RDX,qword ptr [0x02263168]
00d2625b  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d2625f  4889d0                  MOV RAX,RDX
00d26262  ffd1                    CALL RCX
00d26264  84c0                    TEST AL,AL
00d26266  7512                    JNZ 0x00d2627a
00d26268  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d26270  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d26278  eb37                    JMP 0x00d262b1
00d2627a  488d842410010000        LEA RAX,[RSP + 0x110]
00d26282  488d1d0a433c00          LEA RBX,[0x10ea593]
00d26289  b904000000              MOV ECX,0x4
00d2628e  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d26296  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d2629e  6690                    NOP
00d262a0  e8db3173ff              CALL 0x00459480
00d262a5  b80a000000              MOV EAX,0xa
00d262aa  488d0ddf1f3d00          LEA RCX,[0x10f8290]
00d262b1  488d1d2e903c00          LEA RBX,[0x10ef2e6]
00d262b8  4889cf                  MOV RDI,RCX
00d262bb  4889c6                  MOV RSI,RAX
00d262be  488d8424f0000000        LEA RAX,[RSP + 0xf0]
00d262c6  b905000000              MOV ECX,0x5
00d262cb  e8b03173ff              CALL 0x00459480
00d262d0  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d262d8  4883fe0a                CMP RSI,0xa
00d262dc  7530                    JNZ 0x00d2630e
00d262de  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d262e8  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d262f0  483917                  CMP qword ptr [RDI],RDX
00d262f3  752b                    JNZ 0x00d26320
00d262f5  66817f086f6e            CMP word ptr [RDI + 0x8],0x6e6f
00d262fb  7523                    JNZ 0x00d26320
00d262fd  bb20000000              MOV EBX,0x20
00d26302  488d053cde3e00          LEA RAX,[0x1114145]
00d26309  e98c000000              JMP 0x00d2639a
00d2630e  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d26318  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d26320  4883fe15                CMP RSI,0x15
00d26324  7574                    JNZ 0x00d2639a
00d26326  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d2632b  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d26333  4889f8                  MOV RAX,RDI
00d26336  488d1d97e73d00          LEA RBX,[0x1104ad4]
00d2633d  b915000000              MOV ECX,0x15
00d26342  e839146eff              CALL 0x00407780
00d26347  84c0                    TEST AL,AL
00d26349  7428                    JZ 0x00d26373
00d2634b  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d26355  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d2635d  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d26365  bb20000000              MOV EBX,0x20
00d2636a  488d05f4dd3e00          LEA RAX,[0x1114165]
00d26371  eb27                    JMP 0x00d2639a
00d26373  48ba6d6f646572617469    MOV RDX,0x6974617265646f6d
00d2637d  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d26385  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d2638d  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d26392  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00d2639a  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d2639f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d263a7  4883fe05                CMP RSI,0x5
00d263ab  7513                    JNZ 0x00d263c0
00d263ad  813f6170696b            CMP dword ptr [RDI],0x6b697061
00d263b3  750b                    JNZ 0x00d263c0
00d263b5  807f0462                CMP byte ptr [RDI + 0x4],0x62
00d263b9  740a                    JZ 0x00d263c5
00d263bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d263c0  4885f6                  TEST RSI,RSI
00d263c3  7511                    JNZ 0x00d263d6
00d263c5  b91a000000              MOV ECX,0x1a
00d263ca  488d151c573e00          LEA RDX,[0x110baed]
00d263d1  e9b2000000              JMP 0x00d26488
00d263d6  4883fe0a                CMP RSI,0xa
00d263da  7511                    JNZ 0x00d263ed
00d263dc  0f1f4000                NOP dword ptr [RAX]
00d263e0  483917                  CMP qword ptr [RDI],RDX
00d263e3  7508                    JNZ 0x00d263ed
00d263e5  66817f086f6e            CMP word ptr [RDI + 0x8],0x6e6f
00d263eb  7441                    JZ 0x00d2642e
00d263ed  4883fe15                CMP RSI,0x15
00d263f1  7404                    JZ 0x00d263f7
00d263f3  31c9                    XOR ECX,ECX
00d263f5  eb33                    JMP 0x00d2642a
00d263f7  4889f8                  MOV RAX,RDI
00d263fa  488d1dd3e63d00          LEA RBX,[0x1104ad4]
00d26401  b915000000              MOV ECX,0x15
00d26406  e875136eff              CALL 0x00407780
00d2640b  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d26410  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d26418  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d26420  89c1                    MOV ECX,EAX
00d26422  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00d2642a  84c9                    TEST CL,CL
00d2642c  740e                    JZ 0x00d2643c
00d2642e  b91f000000              MOV ECX,0x1f
00d26433  488d1556c63e00          LEA RDX,[0x1112a90]
00d2643a  eb4c                    JMP 0x00d26488
00d2643c  488d8424d0000000        LEA RAX,[RSP + 0xd0]
00d26444  488d1d5dd73c00          LEA RBX,[0x10f3ba8]
00d2644b  b907000000              MOV ECX,0x7
00d26450  4c8d05825e3d00          LEA R8,[0x10fc2d9]
00d26457  41b90e000000            MOV R9D,0xe
00d2645d  0f1f00                  NOP dword ptr [RAX]
00d26460  e8bb3073ff              CALL 0x00459520
00d26465  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d2646d  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d26475  4889d9                  MOV RCX,RBX
00d26478  4889c2                  MOV RDX,RAX
00d2647b  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00d26483  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d26488  31c0                    XOR EAX,EAX
00d2648a  4889d3                  MOV RBX,RDX
00d2648d  488d3dc8c33d00          LEA RDI,[0x110285c]
00d26494  be13000000              MOV ESI,0x13
00d26499  e8e22f73ff              CALL 0x00459480
00d2649e  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d264a6  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d264ab  b90f000000              MOV ECX,0xf
00d264b0  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d264b8  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d264c0  488d8424b0000000        LEA RAX,[RSP + 0xb0]
00d264c8  488d1d1d6f3d00          LEA RBX,[0x10fd3ec]
00d264cf  e8ac2f73ff              CALL 0x00459480
00d264d4  e807fbffff              CALL 0x00d25fe0
00d264d9  488d1de0285701          LEA RBX,[0x2298dc0]
00d264e0  4889c1                  MOV RCX,RAX
00d264e3  488d05c6a2dd00          LEA RAX,[0x1b007b0]
00d264ea  e8718581ff              CALL 0x0053ea60
00d264ef  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00d264f7  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00d264fc  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00d26504  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d26509  488d35e7393c00          LEA RSI,[0x10e9ef7]
00d26510  41b804000000            MOV R8D,0x4
00d26516  e8251dfeff              CALL 0x00d08240
00d2651b  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d26523  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d26527  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d2652b  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00d26533  90                      NOP
00d26534  90                      NOP
00d26535  bb0c000000              MOV EBX,0xc
00d2653a  488d055c363d00          LEA RAX,[0x10f9b9d]
00d26541  e8baada1ff              CALL 0x00741300
00d26546  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d2654e  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d26556  488d05a3722200          LEA RAX,[0xf4d800]
00d2655d  0f1f00                  NOP dword ptr [RAX]
00d26560  e81bbe6eff              CALL 0x00412380
00d26565  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d2656d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d26575  488d150c7c3d00          LEA RDX,[0x10fe188]
00d2657c  488910                  MOV qword ptr [RAX],RDX
00d2657f  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00d26587  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00d2658f  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00d26597  488d05c2233100          LEA RAX,[0x1038960]
00d2659e  6690                    NOP
00d265a0  e8bb186fff              CALL 0x00417e60
00d265a5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d265ad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d265b5  833d2430570100          CMP dword ptr [0x022995e0],0x0
00d265bc  750a                    JNZ 0x00d265c8
00d265be  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00d265c6  eb17                    JMP 0x00d265df
00d265c8  e8f3d674ff              CALL 0x00473cc0
00d265cd  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00d265d5  498913                  MOV qword ptr [R11],RDX
00d265d8  4c8b00                  MOV R8,qword ptr [RAX]
00d265db  4d894308                MOV qword ptr [R11 + 0x8],R8
00d265df  488910                  MOV qword ptr [RAX],RDX
00d265e2  31c0                    XOR EAX,EAX
00d265e4  488d1df1d63c00          LEA RBX,[0x10f3cdc]
00d265eb  b907000000              MOV ECX,0x7
00d265f0  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00d265f8  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d265fd  0f1f00                  NOP dword ptr [RAX]
00d26600  e87b2e73ff              CALL 0x00459480
00d26605  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d2660a  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d26612  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00d2661a  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d2661e  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d26622  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00d2662a  90                      NOP
00d2662b  488d05b2453d00          LEA RAX,[0x10fabe4]
00d26632  bb0d000000              MOV EBX,0xd
00d26637  e8c4aca1ff              CALL 0x00741300
00d2663c  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d26644  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d2664c  488d05ad712200          LEA RAX,[0xf4d800]
00d26653  e828bd6eff              CALL 0x00412380
00d26658  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2665d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d26661  833d782f570100          CMP dword ptr [0x022995e0],0x0
00d26668  750a                    JNZ 0x00d26674
00d2666a  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d26672  eb10                    JMP 0x00d26684
00d26674  e827d674ff              CALL 0x00473ca0
00d26679  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00d26681  498913                  MOV qword ptr [R11],RDX
00d26684  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00d2668c  488910                  MOV qword ptr [RAX],RDX
00d2668f  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00d26697  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00d2669f  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00d266a7  488d05b2223100          LEA RAX,[0x1038960]
00d266ae  e8ad176fff              CALL 0x00417e60
00d266b3  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d266bb  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d266c3  833d162f570100          CMP dword ptr [0x022995e0],0x0
00d266ca  750a                    JNZ 0x00d266d6
00d266cc  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00d266d4  eb17                    JMP 0x00d266ed
00d266d6  e8e5d574ff              CALL 0x00473cc0
00d266db  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00d266e3  49890b                  MOV qword ptr [R11],RCX
00d266e6  488b10                  MOV RDX,qword ptr [RAX]
00d266e9  49895308                MOV qword ptr [R11 + 0x8],RDX
00d266ed  488908                  MOV qword ptr [RAX],RCX
00d266f0  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d266f8  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d26700  e81b10ffff              CALL 0x00d17720
00d26705  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2670a  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d26712  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d2671a  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d2671e  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d26722  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d2672a  90                      NOP
00d2672b  488d054b363d00          LEA RAX,[0x10f9d7d]
00d26732  bb0c000000              MOV EBX,0xc
00d26737  e8c4aba1ff              CALL 0x00741300
00d2673c  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d26744  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d2674c  488d05ad702200          LEA RAX,[0xf4d800]
00d26753  e828bc6eff              CALL 0x00412380
00d26758  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2675d  48894808                MOV qword ptr [RAX + 0x8],RCX
00d26761  833d782e570100          CMP dword ptr [0x022995e0],0x0
00d26768  750a                    JNZ 0x00d26774
00d2676a  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d26772  eb10                    JMP 0x00d26784
00d26774  e827d574ff              CALL 0x00473ca0
00d26779  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d26781  498913                  MOV qword ptr [R11],RDX
00d26784  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00d2678c  488910                  MOV qword ptr [RAX],RDX
00d2678f  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d26797  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00d2679f  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00d267a7  488d05b2213100          LEA RAX,[0x1038960]
00d267ae  e8ad166fff              CALL 0x00417e60
00d267b3  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d267bb  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d267c3  833d162e570100          CMP dword ptr [0x022995e0],0x0
00d267ca  750a                    JNZ 0x00d267d6
00d267cc  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00d267d4  eb17                    JMP 0x00d267ed
00d267d6  e8e5d474ff              CALL 0x00473cc0
00d267db  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00d267e3  498913                  MOV qword ptr [R11],RDX
00d267e6  488b30                  MOV RSI,qword ptr [RAX]
00d267e9  49897308                MOV qword ptr [R11 + 0x8],RSI
00d267ed  488910                  MOV qword ptr [RAX],RDX
00d267f0  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d267f8  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d26800  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00d26808  e8b3956eff              CALL 0x0040fdc0
00d2680d  488d1dcc2b2000          LEA RBX,[0xf293e0]
00d26814  4889c1                  MOV RCX,RAX
00d26817  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d2681f  90                      NOP
00d26820  e85b1dfeff              CALL 0x00d08580
00d26825  90                      NOP
00d26826  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00d2682e  488b159bbe5101          MOV RDX,qword ptr [0x022426d0]
00d26835  488b359cbe5101          MOV RSI,qword ptr [0x022426d8]
00d2683c  48895058                MOV qword ptr [RAX + 0x58],RDX
00d26840  833d992d570100          CMP dword ptr [0x022995e0],0x0
00d26847  7410                    JZ 0x00d26859
00d26849  e872d474ff              CALL 0x00473cc0
00d2684e  498933                  MOV qword ptr [R11],RSI
00d26851  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d26855  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d26859  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d26861  48897060                MOV qword ptr [RAX + 0x60],RSI
00d26865  48c78424f001000000000000  MOV qword ptr [RSP + 0x1f0],0x0
00d26871  488d0568372b00          LEA RAX,[0xfd9fe0]
00d26878  e803bb6eff              CALL 0x00412380
00d2687d  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d26885  488d0d34efffff          LEA RCX,[0xd257c0]
00d2688c  488908                  MOV qword ptr [RAX],RCX
00d2688f  488d056ac82c00          LEA RAX,[0xff3100]
00d26896  e8e5ba6eff              CALL 0x00412380
00d2689b  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00d268a3  48c7400813000000        MOV qword ptr [RAX + 0x8],0x13
00d268ab  488d0daabf3d00          LEA RCX,[0x110285c]
00d268b2  488908                  MOV qword ptr [RAX],RCX
00d268b5  488d1d306b3d00          LEA RBX,[0x10fd3ec]
00d268bc  b90f000000              MOV ECX,0xf
00d268c1  488bbc2438030000        MOV RDI,qword ptr [RSP + 0x338]
00d268c9  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00d268d1  31c0                    XOR EAX,EAX
00d268d3  e8a82b73ff              CALL 0x00459480
00d268d8  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00d268e0  48895918                MOV qword ptr [RCX + 0x18],RBX
00d268e4  833df52c570100          CMP dword ptr [0x022995e0],0x0
00d268eb  750a                    JNZ 0x00d268f7
00d268ed  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00d268f5  eb24                    JMP 0x00d2691b
00d268f7  e804d474ff              CALL 0x00473d00
00d268fc  498903                  MOV qword ptr [R11],RAX
00d268ff  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d26903  49895308                MOV qword ptr [R11 + 0x8],RDX
00d26907  49894b10                MOV qword ptr [R11 + 0x10],RCX
00d2690b  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00d26913  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d26917  4d894318                MOV qword ptr [R11 + 0x18],R8
00d2691b  48894110                MOV qword ptr [RCX + 0x10],RAX
00d2691f  48894a08                MOV qword ptr [RDX + 0x8],RCX
00d26923  48899424f0010000        MOV qword ptr [RSP + 0x1f0],RDX
00d2692b  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d26933  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d2693a  4c8d4301                LEA R8,[RBX + 0x1]
00d2693e  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d26945  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d2694c  4c39c1                  CMP RCX,R8
00d2694f  7327                    JNC 0x00d26978
00d26951  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d26959  4c89c3                  MOV RBX,R8
00d2695c  bf01000000              MOV EDI,0x1
00d26961  488d35b8de2500          LEA RSI,[0xf84820]
00d26968  e873ed72ff              CALL 0x004556e0
00d2696d  4989d8                  MOV R8,RBX
00d26970  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d26978  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d26980  4c898424a0000000        MOV qword ptr [RSP + 0xa0],R8
00d26988  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00d26990  4889da                  MOV RDX,RBX
00d26993  4829cb                  SUB RBX,RCX
00d26996  4929d0                  SUB R8,RDX
00d26999  48c1e203                SHL RDX,0x3
00d2699d  48c1fb3f                SAR RBX,0x3f
00d269a1  4821da                  AND RDX,RBX
00d269a4  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d269a8  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00d269b0  be01000000              MOV ESI,0x1
00d269b5  488d0564de2500          LEA RAX,[0xf84820]
00d269bc  4c89c1                  MOV RCX,R8
00d269bf  90                      NOP
00d269c0  e89b226fff              CALL 0x00418c60
00d269c5  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d269cd  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00d269d5  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d269dc  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d269e4  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d269eb  833dee2b570100          CMP dword ptr [0x022995e0],0x0
00d269f2  750c                    JNZ 0x00d26a00
00d269f4  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d269fc  eb1d                    JMP 0x00d26a1b
00d26a00  e8bbd274ff              CALL 0x00473cc0
00d26a05  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d26a0d  49890b                  MOV qword ptr [R11],RCX
00d26a10  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d26a17  49895308                MOV qword ptr [R11 + 0x8],RDX
00d26a1b  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d26a22  e8393bfeff              CALL 0x00d0a560
00d26a27  4885ff                  TEST RDI,RDI
00d26a2a  0f84b1010000            JZ 0x00d26be1
00d26a30  4889bc2498000000        MOV qword ptr [RSP + 0x98],RDI
00d26a38  4889b42498010000        MOV qword ptr [RSP + 0x198],RSI
00d26a40  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d26a44  4889f0                  MOV RAX,RSI
00d26a47  ffd1                    CALL RCX
00d26a49  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d26a51  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d26a59  488d05208a2200          LEA RAX,[0xf4f480]
00d26a60  e81bb96eff              CALL 0x00412380
00d26a65  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00d26a6d  488d0d4c3a2100          LEA RCX,[0xf3a4c0]
00d26a74  488908                  MOV qword ptr [RAX],RCX
00d26a77  488d1592dcdc00          LEA RDX,[0x1af4710]
00d26a7e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d26a82  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d26a8a  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d26a92  e889926eff              CALL 0x0040fd20
00d26a97  488d0d223a2100          LEA RCX,[0xf3a4c0]
00d26a9e  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00d26aa6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d26aaa  833d2f2b570100          CMP dword ptr [0x022995e0],0x0
00d26ab1  7410                    JZ 0x00d26ac3
00d26ab3  e808d274ff              CALL 0x00473cc0
00d26ab8  498903                  MOV qword ptr [R11],RAX
00d26abb  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d26abf  49897308                MOV qword ptr [R11 + 0x8],RSI
00d26ac3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d26ac7  31c0                    XOR EAX,EAX
00d26ac9  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d26ad1  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d26ad9  e8222d73ff              CALL 0x00459800
00d26ade  6690                    NOP
00d26ae0  e83b926eff              CALL 0x0040fd20
00d26ae5  488d15d4392100          LEA RDX,[0xf3a4c0]
00d26aec  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00d26af4  48895120                MOV qword ptr [RCX + 0x20],RDX
00d26af8  833de12a570100          CMP dword ptr [0x022995e0],0x0
00d26aff  90                      NOP
00d26b00  7410                    JZ 0x00d26b12
00d26b02  e8b9d174ff              CALL 0x00473cc0
00d26b07  498903                  MOV qword ptr [R11],RAX
00d26b0a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d26b0e  49895308                MOV qword ptr [R11 + 0x8],RDX
00d26b12  48894128                MOV qword ptr [RCX + 0x28],RAX
00d26b16  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d26b1e  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d26b26  bf03000000              MOV EDI,0x3
00d26b2b  4889fe                  MOV RSI,RDI
00d26b2e  e86d53ffff              CALL 0x00d1bea0
00d26b33  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d26b3b  488b9c2498010000        MOV RBX,qword ptr [RSP + 0x198]
00d26b43  488d0d6d103e00          LEA RCX,[0x1107bb7]
00d26b4a  bf17000000              MOV EDI,0x17
00d26b4f  e8ec06d3ff              CALL 0x00a57240
00d26b54  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00d26b5c  4c8b02                  MOV R8,qword ptr [RDX]
00d26b5f  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d26b63  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d26b67  4c89842410020000        MOV qword ptr [RSP + 0x210],R8
00d26b6f  4c898c2418020000        MOV qword ptr [RSP + 0x218],R9
00d26b77  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00d26b7f  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d26b87  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d26b8f  48c744244082270000      MOV qword ptr [RSP + 0x40],0x2782
00d26b98  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d26b9d  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d26ba5  4c8b02                  MOV R8,qword ptr [RDX]
00d26ba8  41ffd0                  CALL R8
00d26bab  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d26bb0  488bbc2400020000        MOV RDI,qword ptr [RSP + 0x200]
00d26bb8  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d26bc0  488bb42408020000        MOV RSI,qword ptr [RSP + 0x208]
00d26bc8  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d26bd0  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d26bd8  4881c480020000          ADD RSP,0x280
00d26bdf  5d                      POP RBP
00d26be0  c3                      RET
00d26be1  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d26be6  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00d26bee  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d26bf3  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d26bfb  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d26c03  e8584dffff              CALL 0x00d1b960
00d26c08  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d26c10  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00d26c19  440f11bc2458020000      MOVUPS xmmword ptr [RSP + 0x258],XMM15
00d26c22  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00d26c2b  488d0d8e382100          LEA RCX,[0xf3a4c0]
00d26c32  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00d26c3a  488d15dfdadc00          LEA RDX,[0x1af4720]
00d26c41  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00d26c49  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d26c51  31c0                    XOR EAX,EAX
00d26c53  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d26c5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d26c60  e89b2b73ff              CALL 0x00459800
00d26c65  e8b6906eff              CALL 0x0040fd20
00d26c6a  488d0d4f382100          LEA RCX,[0xf3a4c0]
00d26c71  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00d26c79  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00d26c81  31c0                    XOR EAX,EAX
00d26c83  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d26c8b  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d26c90  e86b2b73ff              CALL 0x00459800
00d26c95  e886906eff              CALL 0x0040fd20
00d26c9a  488d0d1f382100          LEA RCX,[0xf3a4c0]
00d26ca1  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00d26ca9  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00d26cb1  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d26cb9  488d9c2448020000        LEA RBX,[RSP + 0x248]
00d26cc1  bf03000000              MOV EDI,0x3
00d26cc6  4889f9                  MOV RCX,RDI
00d26cc9  e872dcdaff              CALL 0x00ad4940
00d26cce  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00d26cd6  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d26cdb  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d26ce0  488d3db9021f00          LEA RDI,[0xf16fa0]
00d26ce7  488bb424f8010000        MOV RSI,qword ptr [RSP + 0x1f8]
00d26cef  e80c477fff              CALL 0x0051b400
00d26cf4  4885c0                  TEST RAX,RAX
00d26cf7  0f8532010000            JNZ 0x00d26e2f
00d26cfd  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d26d05  4883790800              CMP qword ptr [RCX + 0x8],0x0
00d26d0a  0f85a2000000            JNZ 0x00d26db2
00d26d10  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d26d18  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d26d20  e83b4cffff              CALL 0x00d1b960
00d26d25  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d26d2d  440f11bc2428020000      MOVUPS xmmword ptr [RSP + 0x228],XMM15
00d26d36  440f11bc2438020000      MOVUPS xmmword ptr [RSP + 0x238],XMM15
00d26d3f  488d0d7a372100          LEA RCX,[0xf3a4c0]
00d26d46  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d26d4e  488d15ebd9dc00          LEA RDX,[0x1af4740]
00d26d55  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00d26d5d  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d26d65  31c0                    XOR EAX,EAX
00d26d67  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d26d6c  e88f2a73ff              CALL 0x00459800
00d26d71  e8aa8f6eff              CALL 0x0040fd20
00d26d76  488d0d43372100          LEA RCX,[0xf3a4c0]
00d26d7d  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00d26d85  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00d26d8d  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d26d95  488d9c2428020000        LEA RBX,[RSP + 0x228]
00d26d9d  b902000000              MOV ECX,0x2
00d26da2  4889cf                  MOV RDI,RCX
00d26da5  e896dbdaff              CALL 0x00ad4940
00d26daa  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d26db2  488b01                  MOV RAX,qword ptr [RCX]
00d26db5  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00d26db9  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00d26dbd  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00d26dc5  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d26dcd  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00d26dd5  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00d26dde  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d26de7  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d26dec  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d26df4  488b02                  MOV RAX,qword ptr [RDX]
00d26df7  ffd0                    CALL RAX
00d26df9  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d26dfe  488bbc2400020000        MOV RDI,qword ptr [RSP + 0x200]
00d26e06  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d26e0e  488bb42408020000        MOV RSI,qword ptr [RSP + 0x208]
00d26e16  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d26e1e  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d26e26  4881c480020000          ADD RSP,0x280
00d26e2d  5d                      POP RBP
00d26e2e  c3                      RET
00d26e2f  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d26e37  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00d26e3f  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d26e43  4889d8                  MOV RAX,RBX
00d26e46  ffd1                    CALL RCX
00d26e48  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d26e50  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d26e58  488d0521862200          LEA RAX,[0xf4f480]
00d26e5f  90                      NOP
00d26e60  e81bb56eff              CALL 0x00412380
00d26e65  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00d26e6d  488d0d4c362100          LEA RCX,[0xf3a4c0]
00d26e74  488908                  MOV qword ptr [RAX],RCX
00d26e77  488d15b2d8dc00          LEA RDX,[0x1af4730]
00d26e7e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d26e82  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d26e8a  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d26e92  e8898e6eff              CALL 0x0040fd20
00d26e97  488d0d22362100          LEA RCX,[0xf3a4c0]
00d26e9e  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00d26ea6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d26eaa  833d2f27570100          CMP dword ptr [0x022995e0],0x0
00d26eb1  7410                    JZ 0x00d26ec3
00d26eb3  e808ce74ff              CALL 0x00473cc0
00d26eb8  498903                  MOV qword ptr [R11],RAX
00d26ebb  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d26ebf  49897308                MOV qword ptr [R11 + 0x8],RSI
00d26ec3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d26ec7  31c0                    XOR EAX,EAX
00d26ec9  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d26ed1  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d26ed6  e8252973ff              CALL 0x00459800
00d26edb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d26ee0  e83b8e6eff              CALL 0x0040fd20
00d26ee5  488d15d4352100          LEA RDX,[0xf3a4c0]
00d26eec  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d26ef4  48895120                MOV qword ptr [RCX + 0x20],RDX
00d26ef8  833de126570100          CMP dword ptr [0x022995e0],0x0
00d26eff  90                      NOP
00d26f00  7410                    JZ 0x00d26f12
00d26f02  e8b9cd74ff              CALL 0x00473cc0
00d26f07  498903                  MOV qword ptr [R11],RAX
00d26f0a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d26f0e  49895308                MOV qword ptr [R11 + 0x8],RDX
00d26f12  48894128                MOV qword ptr [RCX + 0x28],RAX
00d26f16  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d26f1e  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00d26f26  bf03000000              MOV EDI,0x3
00d26f2b  4889fe                  MOV RSI,RDI
00d26f2e  e86d4fffff              CALL 0x00d1bea0
00d26f33  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d26f3b  488b9c2498010000        MOV RBX,qword ptr [RSP + 0x198]
00d26f43  488d0d2e633f00          LEA RCX,[0x111d278]
00d26f4a  bf26000000              MOV EDI,0x26
00d26f4f  e8ec02d3ff              CALL 0x00a57240
00d26f54  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00d26f5c  4c8b02                  MOV R8,qword ptr [RDX]
00d26f5f  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d26f63  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d26f67  4c89842410020000        MOV qword ptr [RSP + 0x210],R8
00d26f6f  4c898c2418020000        MOV qword ptr [RSP + 0x218],R9
00d26f77  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00d26f7f  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d26f87  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d26f8f  48c744244083270000      MOV qword ptr [RSP + 0x40],0x2783
00d26f98  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00d26f9d  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d26fa5  4c8b02                  MOV R8,qword ptr [RDX]
00d26fa8  41ffd0                  CALL R8
00d26fab  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d26fb0  488bbc2400020000        MOV RDI,qword ptr [RSP + 0x200]
00d26fb8  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00d26fc0  488bb42408020000        MOV RSI,qword ptr [RSP + 0x208]
00d26fc8  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d26fd0  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d26fd8  4881c480020000          ADD RSP,0x280
00d26fdf  5d                      POP RBP
00d26fe0  c3                      RET
00d2701c  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d27024  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00d2702c  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d27034  4889bc24b0000000        MOV qword ptr [RSP + 0xb0],RDI
00d2703c  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00d27044  e897ad74ff              CALL 0x00471de0
00d27049  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d27051  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d27059  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d27061  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d27069  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00d27071  e98af0ffff              JMP 0x00d26100
