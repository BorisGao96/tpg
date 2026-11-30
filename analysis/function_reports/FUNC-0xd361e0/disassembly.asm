// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1
// function_id: FUNC-0xd361e0
// entry: 0xd361e0  body_end(excl): 0xd36b4e
// instructions: 440

00d361e0  4c8da42410feffff        LEA R12,[RSP + -0x1f0]
00d361e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d361ec  0f8648090000            JBE 0x00d36b3a
00d361f2  55                      PUSH RBP
00d361f3  4889e5                  MOV RBP,RSP
00d361f6  4881ec68020000          SUB RSP,0x268
00d361fd  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d36205  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d36209  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d36211  488b7230                MOV RSI,qword ptr [RDX + 0x30]
00d36215  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00d3621d  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00d36221  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d36226  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d3622a  4c898424a0000000        MOV qword ptr [RSP + 0xa0],R8
00d36232  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00d36236  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00d3623e  4c8b5250                MOV R10,qword ptr [RDX + 0x50]
00d36242  4c89542470              MOV qword ptr [RSP + 0x70],R10
00d36247  4c8b5a40                MOV R11,qword ptr [RDX + 0x40]
00d3624b  4c895c2458              MOV qword ptr [RSP + 0x58],R11
00d36250  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00d36254  4c89642478              MOV qword ptr [RSP + 0x78],R12
00d36259  4c8b6a18                MOV R13,qword ptr [RDX + 0x18]
00d3625d  4c89ac24e0000000        MOV qword ptr [RSP + 0xe0],R13
00d36265  4c8b7a38                MOV R15,qword ptr [RDX + 0x38]
00d36269  4c89bc2490000000        MOV qword ptr [RSP + 0x90],R15
00d36271  488b5a58                MOV RBX,qword ptr [RDX + 0x58]
00d36275  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d3627d  488b5260                MOV RDX,qword ptr [RDX + 0x60]
00d36281  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d36289  4883783806              CMP qword ptr [RAX + 0x38],0x6
00d3628e  0f85ba000000            JNZ 0x00d3634e
00d36294  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d36298  813a5b444f4e            CMP dword ptr [RDX],0x4e4f445b
00d3629e  6690                    NOP
00d362a0  0f85a8000000            JNZ 0x00d3634e
00d362a6  66817a04455d            CMP word ptr [RDX + 0x4],0x5d45
00d362ac  0f859c000000            JNZ 0x00d3634e
00d362b2  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d362bb  488d151e090000          LEA RDX,[0xd36be0]
00d362c2  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00d362ca  4c89a42410010000        MOV qword ptr [RSP + 0x110],R12
00d362d2  8b11                    MOV EDX,dword ptr [RCX]
00d362d4  85d2                    TEST EDX,EDX
00d362d6  7525                    JNZ 0x00d362fd
00d362d8  4889c8                  MOV RAX,RCX
00d362db  488d9c2408010000        LEA RBX,[RSP + 0x108]
00d362e3  e8988d74ff              CALL 0x0047f080
00d362e8  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d362ed  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00d362f5  4c8bac24e0000000        MOV R13,qword ptr [RSP + 0xe0]
00d362fd  41807d0000              CMP byte ptr [R13],0x0
00d36302  7441                    JZ 0x00d36345
00d36304  488d0535652100          LEA RAX,[0xf4c840]
00d3630b  e870c06dff              CALL 0x00412380
00d36310  488d0da9412000          LEA RCX,[0xf3a4c0]
00d36317  488908                  MOV qword ptr [RAX],RCX
00d3631a  488d0d7ff2db00          LEA RCX,[0x1af55a0]
00d36321  48894808                MOV qword ptr [RAX + 0x8],RCX
00d36325  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d3632d  4889c1                  MOV RCX,RAX
00d36330  bf01000000              MOV EDI,0x1
00d36335  4889fe                  MOV RSI,RDI
00d36338  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3633d  0f1f00                  NOP dword ptr [RAX]
00d36340  e85b5bfeff              CALL 0x00d1bea0
00d36345  4881c468020000          ADD RSP,0x268
00d3634c  5d                      POP RBP
00d3634d  c3                      RET
00d3634e  488d054b153600          LEA RAX,[0x10978a0]
00d36355  e826c06dff              CALL 0x00412380
00d3635a  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d36362  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00d3636a  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00d3636e  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00d36372  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00d36376  488d3d23f31d00          LEA RDI,[0xf156a0]
00d3637d  4889c6                  MOV RSI,RAX
00d36380  4889d0                  MOV RAX,RDX
00d36383  e878507eff              CALL 0x0051b400
00d36388  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d36390  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00d36394  4885d2                  TEST RDX,RDX
00d36397  0f84cd000000            JZ 0x00d3646a
00d3639d  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d363a1  4885c0                  TEST RAX,RAX
00d363a4  7e39                    JLE 0x00d363df
00d363a6  e8f5986dff              CALL 0x0040fca0
00d363ab  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d363b0  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d363b7  488d1d184b3c00          LEA RBX,[0x10faed6]
00d363be  488d3d7b422000          LEA RDI,[0xf3a640]
00d363c5  4889c6                  MOV RSI,RAX
00d363c8  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d363d0  b90d000000              MOV ECX,0xd
00d363d5  ffd2                    CALL RDX
00d363d7  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d363df  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00d363e3  488b02                  MOV RAX,qword ptr [RDX]
00d363e6  4885c0                  TEST RAX,RAX
00d363e9  7e39                    JLE 0x00d36424
00d363eb  e8b0986dff              CALL 0x0040fca0
00d363f0  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d363f5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d363fc  488d1d96913c00          LEA RBX,[0x10ff599]
00d36403  488d3d36422000          LEA RDI,[0xf3a640]
00d3640a  4889c6                  MOV RSI,RAX
00d3640d  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d36415  b911000000              MOV ECX,0x11
00d3641a  ffd2                    CALL RDX
00d3641c  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d36424  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00d36428  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3642c  4885c0                  TEST RAX,RAX
00d3642f  7e39                    JLE 0x00d3646a
00d36431  e86a986dff              CALL 0x0040fca0
00d36436  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d3643b  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d36442  488d1d28393c00          LEA RBX,[0x10f9d71]
00d36449  488d3df0412000          LEA RDI,[0xf3a640]
00d36450  4889c6                  MOV RSI,RAX
00d36453  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d3645b  b90c000000              MOV ECX,0xc
00d36460  ffd2                    CALL RDX
00d36462  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d3646a  4883790800              CMP qword ptr [RCX + 0x8],0x0
00d3646f  7549                    JNZ 0x00d364ba
00d36471  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00d3647a  488d0d1f070000          LEA RCX,[0xd36ba0]
00d36481  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00d36489  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d3648e  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00d36496  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d3649e  8b08                    MOV ECX,dword ptr [RAX]
00d364a0  85c9                    TEST ECX,ECX
00d364a2  750d                    JNZ 0x00d364b1
00d364a4  488d9c24f8000000        LEA RBX,[RSP + 0xf8]
00d364ac  e8cf8b74ff              CALL 0x0047f080
00d364b1  4881c468020000          ADD RSP,0x268
00d364b8  5d                      POP RBP
00d364b9  c3                      RET
00d364ba  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d364c2  803800                  CMP byte ptr [RAX],0x0
00d364c5  0f847e010000            JZ 0x00d36649
00d364cb  e8301e7aff              CALL 0x004d8300
00d364d0  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d364d8  488b3a                  MOV RDI,qword ptr [RDX]
00d364db  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d364df  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d364e3  e858177aff              CALL 0x004d7c40
00d364e8  4889c1                  MOV RCX,RAX
00d364eb  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d364f5  48f7e9                  IMUL RCX
00d364f8  48c1fa12                SAR RDX,0x12
00d364fc  48c1f93f                SAR RCX,0x3f
00d36500  4829ca                  SUB RDX,RCX
00d36503  4889d0                  MOV RAX,RDX
00d36506  e895976dff              CALL 0x0040fca0
00d3650b  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d36510  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d36517  488d1df6ea3c00          LEA RBX,[0x1105014]
00d3651e  488d3ddb412000          LEA RDI,[0xf3a700]
00d36525  4889c6                  MOV RSI,RAX
00d36528  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d36530  b915000000              MOV ECX,0x15
00d36535  ffd2                    CALL RDX
00d36537  e8c41d7aff              CALL 0x004d8300
00d3653c  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d36544  488b3a                  MOV RDI,qword ptr [RDX]
00d36547  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d3654b  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d3654f  e8ec167aff              CALL 0x004d7c40
00d36554  488b0d55be5201          MOV RCX,qword ptr [0x022623b0]
00d3655b  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d36564  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00d3656d  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d36576  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d3657f  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d36587  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d3658f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d36597  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d3659c  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d365a4  488d35ad0a3c00          LEA RSI,[0x10f7058]
00d365ab  4889b42468010000        MOV qword ptr [RSP + 0x168],RSI
00d365b3  48c784247001000009000000  MOV qword ptr [RSP + 0x170],0x9
00d365bf  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00d365c7  4c898c2478010000        MOV qword ptr [RSP + 0x178],R9
00d365cf  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00d365d4  4c89942480010000        MOV qword ptr [RSP + 0x180],R10
00d365dc  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d365e4  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00d365ec  4c8b842460010000        MOV R8,qword ptr [RSP + 0x160]
00d365f4  4889c8                  MOV RAX,RCX
00d365f7  4889f9                  MOV RCX,RDI
00d365fa  4c89c7                  MOV RDI,R8
00d365fd  41b809000000            MOV R8D,0x9
00d36603  e85836fcff              CALL 0x00cf9c60
00d36608  e8f31c7aff              CALL 0x004d8300
00d3660d  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d36615  488902                  MOV qword ptr [RDX],RAX
00d36618  48895a08                MOV qword ptr [RDX + 0x8],RBX
00d3661c  833dbd2f560100          CMP dword ptr [0x022995e0],0x0
00d36623  7410                    JZ 0x00d36635
00d36625  e896d673ff              CALL 0x00473cc0
00d3662a  49890b                  MOV qword ptr [R11],RCX
00d3662d  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d36631  4d894308                MOV qword ptr [R11 + 0x8],R8
00d36635  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d36639  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d36641  c60200                  MOV byte ptr [RDX],0x0
00d36644  e98d010000              JMP 0x00d367d6
00d36649  e8b21c7aff              CALL 0x004d8300
00d3664e  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d36656  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d3665a  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d3665e  488b3a                  MOV RDI,qword ptr [RDX]
00d36661  e8da157aff              CALL 0x004d7c40
00d36666  4889c1                  MOV RCX,RAX
00d36669  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d36673  48f7e9                  IMUL RCX
00d36676  48c1fa12                SAR RDX,0x12
00d3667a  48c1f93f                SAR RCX,0x3f
00d3667e  4829ca                  SUB RDX,RCX
00d36681  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d36689  483910                  CMP qword ptr [RAX],RDX
00d3668c  7d43                    JGE 0x00d366d1
00d3668e  e86d1c7aff              CALL 0x004d8300
00d36693  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d3669b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d3669f  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d366a3  488b3a                  MOV RDI,qword ptr [RDX]
00d366a6  e895157aff              CALL 0x004d7c40
00d366ab  4889c1                  MOV RCX,RAX
00d366ae  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d366b8  48f7e9                  IMUL RCX
00d366bb  48c1fa12                SAR RDX,0x12
00d366bf  48c1f93f                SAR RCX,0x3f
00d366c3  4829ca                  SUB RDX,RCX
00d366c6  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d366ce  488910                  MOV qword ptr [RAX],RDX
00d366d1  e82a1c7aff              CALL 0x004d8300
00d366d6  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d366de  488b3a                  MOV RDI,qword ptr [RDX]
00d366e1  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d366e5  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d366e9  e852157aff              CALL 0x004d7c40
00d366ee  488b0dbbbc5201          MOV RCX,qword ptr [0x022623b0]
00d366f5  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d366fe  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d36707  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d36710  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d36719  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d36721  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d36729  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d36731  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d36736  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00d3673e  488d351c093c00          LEA RSI,[0x10f7061]
00d36745  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00d3674d  48c784243801000009000000  MOV qword ptr [RSP + 0x138],0x9
00d36759  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00d36761  4c898c2440010000        MOV qword ptr [RSP + 0x140],R9
00d36769  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00d3676e  4c89942448010000        MOV qword ptr [RSP + 0x148],R10
00d36776  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d3677e  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d36786  4c8b842428010000        MOV R8,qword ptr [RSP + 0x128]
00d3678e  4889c8                  MOV RAX,RCX
00d36791  4889f9                  MOV RCX,RDI
00d36794  4c89c7                  MOV RDI,R8
00d36797  41b809000000            MOV R8D,0x9
00d3679d  0f1f00                  NOP dword ptr [RAX]
00d367a0  e8bb34fcff              CALL 0x00cf9c60
00d367a5  e8561b7aff              CALL 0x004d8300
00d367aa  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d367b2  488902                  MOV qword ptr [RDX],RAX
00d367b5  48895a08                MOV qword ptr [RDX + 0x8],RBX
00d367b9  833d202e560100          CMP dword ptr [0x022995e0],0x0
00d367c0  7410                    JZ 0x00d367d2
00d367c2  e8f9d473ff              CALL 0x00473cc0
00d367c7  49890b                  MOV qword ptr [R11],RCX
00d367ca  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d367ce  4d894308                MOV qword ptr [R11 + 0x8],R8
00d367d2  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d367d6  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d367de  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00d367e3  7464                    JZ 0x00d36849
00d367e5  4c8b02                  MOV R8,qword ptr [RDX]
00d367e8  498378680e              CMP qword ptr [R8 + 0x68],0xe
00d367ed  755a                    JNZ 0x00d36849
00d367ef  4d8b4060                MOV R8,qword ptr [R8 + 0x60]
00d367f3  49b9636f6e74656e745f    MOV R9,0x5f746e65746e6f63
00d367fd  0f1f00                  NOP dword ptr [RAX]
00d36800  4d3908                  CMP qword ptr [R8],R9
00d36803  7544                    JNZ 0x00d36849
00d36805  4181780866696c74        CMP dword ptr [R8 + 0x8],0x746c6966
00d3680d  753a                    JNZ 0x00d36849
00d3680f  664181780c6572          CMP word ptr [R8 + 0xc],0x7265
00d36816  7531                    JNZ 0x00d36849
00d36818  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d3681d  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d36824  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d3682c  488d1de5193c00          LEA RBX,[0x10f8218]
00d36833  b90a000000              MOV ECX,0xa
00d36838  488d3dc13c2000          LEA RDI,[0xf3a500]
00d3683f  488d3582c24d01          LEA RSI,[0x2212ac8]
00d36846  41ffd0                  CALL R8
00d36849  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3684e  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d36856  e8c50efeff              CALL 0x00d17720
00d3685b  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d36863  4c8b4928                MOV R9,qword ptr [RCX + 0x28]
00d36867  4d85c9                  TEST R9,R9
00d3686a  7423                    JZ 0x00d3688f
00d3686c  4c8b4120                MOV R8,qword ptr [RCX + 0x20]
00d36870  488d3da975db00          LEA RDI,[0x1aede20]
00d36877  be01000000              MOV ESI,0x1
00d3687c  4889c2                  MOV RDX,RAX
00d3687f  31c0                    XOR EAX,EAX
00d36881  4989da                  MOV R10,RBX
00d36884  4889d3                  MOV RBX,RDX
00d36887  4c89d1                  MOV RCX,R10
00d3688a  e8912c72ff              CALL 0x00459520
00d3688f  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d36894  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d3689c  488b150dbb5201          MOV RDX,qword ptr [0x022623b0]
00d368a3  90                      NOP
00d368a4  0f100d15b6dc00          MOVUPS XMM1,xmmword ptr [0x01b01ec0]
00d368ab  0f118c2488010000        MOVUPS xmmword ptr [RSP + 0x188],XMM1
00d368b3  0f100d16b6dc00          MOVUPS XMM1,xmmword ptr [0x01b01ed0]
00d368ba  0f118c2498010000        MOVUPS xmmword ptr [RSP + 0x198],XMM1
00d368c2  0f100d17b6dc00          MOVUPS XMM1,xmmword ptr [0x01b01ee0]
00d368c9  0f118c24a8010000        MOVUPS xmmword ptr [RSP + 0x1a8],XMM1
00d368d1  0f100d18b6dc00          MOVUPS XMM1,xmmword ptr [0x01b01ef0]
00d368d8  0f118c24b8010000        MOVUPS xmmword ptr [RSP + 0x1b8],XMM1
00d368e0  f20f100d90a5db00        MOVSD XMM1,qword ptr [0x01af0e78]
00d368e8  f20f118c2488010000      MOVSD qword ptr [RSP + 0x188],XMM1
00d368f1  4c8b9c2490000000        MOV R11,qword ptr [RSP + 0x90]
00d368f9  4c899c2490010000        MOV qword ptr [RSP + 0x190],R11
00d36901  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d36906  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d3690e  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00d36916  4c898424b0010000        MOV qword ptr [RSP + 0x1b0],R8
00d3691e  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00d36923  4c898c24b8010000        MOV qword ptr [RSP + 0x1b8],R9
00d3692b  48c78424c001000000000000  MOV qword ptr [RSP + 0x1c0],0x0
00d36937  f20f10842488010000      MOVSD XMM0,qword ptr [RSP + 0x188]
00d36940  4c8b9c2490010000        MOV R11,qword ptr [RSP + 0x190]
00d36948  488bbc24a0010000        MOV RDI,qword ptr [RSP + 0x1a0]
00d36950  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00d36958  4531d2                  XOR R10D,R10D
00d3695b  4889d0                  MOV RAX,RDX
00d3695e  4c89db                  MOV RBX,R11
00d36961  e8da2ffcff              CALL 0x00cf9940
00d36966  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3696b  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d36973  e8e80ffeff              CALL 0x00d17960
00d36978  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00d36980  488d7fe0                LEA RDI,[RDI + -0x20]
00d36984  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d36989  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3698e  e8e1d973ff              CALL 0x00474374
00d36993  488b6d00                MOV RBP,qword ptr [RBP]
00d36997  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00d3699f  48899c2400020000        MOV qword ptr [RSP + 0x200],RBX
00d369a7  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d369af  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00d369b3  4c899c24e0010000        MOV qword ptr [RSP + 0x1e0],R11
00d369bb  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d369c3  4c899c24e8010000        MOV qword ptr [RSP + 0x1e8],R11
00d369cb  4c8b5c2460              MOV R11,qword ptr [RSP + 0x60]
00d369d0  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00d369d8  4c8b1a                  MOV R11,qword ptr [RDX]
00d369db  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00d369df  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d369e3  4c899c24c8010000        MOV qword ptr [RSP + 0x1c8],R11
00d369eb  4c89a424d0010000        MOV qword ptr [RSP + 0x1d0],R12
00d369f3  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00d369fb  488d059e0e3600          LEA RAX,[0x10978a0]
00d36a02  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00d36a0a  e8b1906dff              CALL 0x0040fac0
00d36a0f  4889c3                  MOV RBX,RAX
00d36a12  488d05870e3600          LEA RAX,[0x10978a0]
00d36a19  e842b27eff              CALL 0x00521c60
00d36a1e  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d36a26  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d36a2b  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d36a30  488d0589112200          LEA RAX,[0xf57bc0]
00d36a37  e844b96dff              CALL 0x00412380
00d36a3c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d36a44  c7006d657373            MOV dword ptr [RAX],0x7373656d
00d36a4a  c7400373616765          MOV dword ptr [RAX + 0x3],0x65676173
00d36a51  488d05c8f53200          LEA RAX,[0x1066020]
00d36a58  e823b96dff              CALL 0x00412380
00d36a5d  48c7405007000000        MOV qword ptr [RAX + 0x50],0x7
00d36a65  48c7405807000000        MOV qword ptr [RAX + 0x58],0x7
00d36a6d  833d6c2b560100          CMP dword ptr [0x022995e0],0x0
00d36a74  750c                    JNZ 0x00d36a82
00d36a76  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d36a7e  6690                    NOP
00d36a80  eb10                    JMP 0x00d36a92
00d36a82  e819d273ff              CALL 0x00473ca0
00d36a87  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d36a8f  49890b                  MOV qword ptr [R11],RCX
00d36a92  48894848                MOV qword ptr [RAX + 0x48],RCX
00d36a96  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d36a9b  48894838                MOV qword ptr [RAX + 0x38],RCX
00d36a9f  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d36aa4  48894840                MOV qword ptr [RAX + 0x40],RCX
00d36aa8  833d312b560100          CMP dword ptr [0x022995e0],0x0
00d36aaf  750f                    JNZ 0x00d36ac0
00d36ab1  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d36ab9  eb15                    JMP 0x00d36ad0
00d36ac0  e8dbd173ff              CALL 0x00473ca0
00d36ac5  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d36acd  49890b                  MOV qword ptr [R11],RCX
00d36ad0  48894830                MOV qword ptr [RAX + 0x30],RCX
00d36ad4  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d36adc  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d36ae4  488d9c24b0000000        LEA RBX,[RSP + 0xb0]
00d36aec  e8ef396dff              CALL 0x0040a4e0
00d36af1  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00d36afa  488d0d5f000000          LEA RCX,[0xd36b60]
00d36b01  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00d36b09  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d36b0e  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00d36b16  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d36b1e  8b08                    MOV ECX,dword ptr [RAX]
00d36b20  85c9                    TEST ECX,ECX
00d36b22  750d                    JNZ 0x00d36b31
00d36b24  488d9c24e8000000        LEA RBX,[RSP + 0xe8]
00d36b2c  e84f8574ff              CALL 0x0047f080
00d36b31  4881c468020000          ADD RSP,0x268
00d36b38  5d                      POP RBP
00d36b39  c3                      RET
00d36b3a  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d36b3f  90                      NOP
00d36b40  e8fbb173ff              CALL 0x00471d40
00d36b45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d36b4a  e991f6ffff              JMP 0x00d361e0
