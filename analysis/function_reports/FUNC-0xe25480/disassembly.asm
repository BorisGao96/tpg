// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTokens
// function_id: FUNC-0xe25480
// entry: 0xe25480  body_end(excl): 0xe259b4
// instructions: 220

00e25480  4c8da42468ffffff        LEA R12,[RSP + -0x98]
00e25488  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2548c  0f86d3040000            JBE 0x00e25965
00e25492  55                      PUSH RBP
00e25493  4889e5                  MOV RBP,RSP
00e25496  4881ec10010000          SUB RSP,0x110
00e2549d  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e254a5  4c898c2450010000        MOV qword ptr [RSP + 0x150],R9
00e254ad  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e254b5  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00e254bd  4889b42440010000        MOV qword ptr [RSP + 0x140],RSI
00e254c5  4889bc2438010000        MOV qword ptr [RSP + 0x138],RDI
00e254cd  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e254d5  4889d8                  MOV RAX,RBX
00e254d8  4889cb                  MOV RBX,RCX
00e254db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e254e0  e8fb53efff              CALL 0x00d1a8e0
00e254e5  4885c0                  TEST RAX,RAX
00e254e8  7e18                    JLE 0x00e25502
00e254ea  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e254f2  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e254fa  e8e153efff              CALL 0x00d1a8e0
00e254ff  90                      NOP
00e25500  eb4d                    JMP 0x00e2554f
00e25502  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e2550a  4c8b9288000000          MOV R10,qword ptr [RDX + 0x88]
00e25511  488b8290000000          MOV RAX,qword ptr [RDX + 0x90]
00e25518  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e2551c  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e25524  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e2552c  488bbc2438010000        MOV RDI,qword ptr [RSP + 0x138]
00e25534  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e2553c  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e25544  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00e2554c  41ffd2                  CALL R10
00e2554f  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e25554  e847a75eff              CALL 0x0040fca0
00e25559  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e25561  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e25568  488d1d2aa02d00          LEA RBX,[0x10ff599]
00e2556f  488d3dca501100          LEA RDI,[0xf3a640]
00e25576  4889c6                  MOV RSI,RAX
00e25579  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e25581  b911000000              MOV ECX,0x11
00e25586  ffd2                    CALL RDX
00e25588  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e25590  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e25598  488d0d37592d00          LEA RCX,[0x10faed6]
00e2559f  bf0d000000              MOV EDI,0xd
00e255a4  e8773bffff              CALL 0x00e19120
00e255a9  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e255ae  4801c8                  ADD RAX,RCX
00e255b1  e8eaa65eff              CALL 0x0040fca0
00e255b6  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e255be  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e255c5  488d1da5472d00          LEA RBX,[0x10f9d71]
00e255cc  488d3d6d501100          LEA RDI,[0xf3a640]
00e255d3  4889c6                  MOV RSI,RAX
00e255d6  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e255de  b90c000000              MOV ECX,0xc
00e255e3  ffd2                    CALL RDX
00e255e5  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e255ed  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e255f5  e86663efff              CALL 0x00d1b960
00e255fa  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e25602  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e2560b  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e25614  488d0da54e1100          LEA RCX,[0xf3a4c0]
00e2561b  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e25623  488d15a6eacc00          LEA RDX,[0x1af40d0]
00e2562a  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e25632  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e25637  e864a65eff              CALL 0x0040fca0
00e2563c  488d0dfd4f1100          LEA RCX,[0xf3a640]
00e25643  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e2564b  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e25653  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e2565b  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e25663  b902000000              MOV ECX,0x2
00e25668  4889cf                  MOV RDI,RCX
00e2566b  e8d0f2caff              CALL 0x00ad4940
00e25670  e88b2c6bff              CALL 0x004d8300
00e25675  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e2567d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e25685  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e2568d  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e25695  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e2569d  0f1f00                  NOP dword ptr [RAX]
00e256a0  e8fb52efff              CALL 0x00d1a9a0
00e256a5  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e256aa  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e256b2  488d0d1d582d00          LEA RCX,[0x10faed6]
00e256b9  bf0d000000              MOV EDI,0xd
00e256be  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e256c6  e8553affff              CALL 0x00e19120
00e256cb  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e256d0  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e256d8  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e256e0  e8fb4eefff              CALL 0x00d1a5e0
00e256e5  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e256ea  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e256f2  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e256fa  e8e120efff              CALL 0x00d177e0
00e256ff  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e25708  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e25711  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e2571a  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e25723  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e25728  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e25730  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e25735  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e2573d  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e25742  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e2574a  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e2574f  48899424f0000000        MOV qword ptr [RSP + 0xf0],RDX
00e25757  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e2575f  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e25767  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e2576f  488b5a78                MOV RBX,qword ptr [RDX + 0x78]
00e25773  488b8280000000          MOV RAX,qword ptr [RDX + 0x80]
00e2577a  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e25782  488b5b48                MOV RBX,qword ptr [RBX + 0x48]
00e25786  48891424                MOV qword ptr [RSP],RDX
00e2578a  0f108424e0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xe0]
00e25792  0f11442408              MOVUPS xmmword ptr [RSP + 0x8],XMM0
00e25797  0f108424f0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xf0]
00e2579f  0f11442418              MOVUPS xmmword ptr [RSP + 0x18],XMM0
00e257a4  0f10842400010000        MOVUPS XMM0,xmmword ptr [RSP + 0x100]
00e257ac  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e257b1  4889da                  MOV RDX,RBX
00e257b4  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e257bc  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e257c4  ffd2                    CALL RDX
00e257c6  4885ff                  TEST RDI,RDI
00e257c9  0f840b010000            JZ 0x00e258da
00e257cf  488d054a2d2400          LEA RAX,[0x1068520]
00e257d6  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e257de  6690                    NOP
00e257e0  e8dba25eff              CALL 0x0040fac0
00e257e5  4889c3                  MOV RBX,RAX
00e257e8  488d05312d2400          LEA RAX,[0x1068520]
00e257ef  e86cc46fff              CALL 0x00521c60
00e257f4  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e257fc  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e25801  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e25806  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e2580e  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e25816  e84561efff              CALL 0x00d1b960
00e2581b  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e25823  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e2582c  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e25835  488d0d844c1100          LEA RCX,[0xf3a4c0]
00e2583c  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e25844  488d1515e6cc00          LEA RDX,[0x1af3e60]
00e2584b  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e25853  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e25858  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e25860  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e25865  e856a55eff              CALL 0x0040fdc0
00e2586a  488d0d6f3b1000          LEA RCX,[0xf293e0]
00e25871  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e25879  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e25881  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e25889  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e25891  b902000000              MOV ECX,0x2
00e25896  4889cf                  MOV RDI,RCX
00e25899  e822efcaff              CALL 0x00ad47c0
00e2589e  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e258a7  488d0d124c1100          LEA RCX,[0xf3a4c0]
00e258ae  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e258b6  488d0d23e8cc00          LEA RCX,[0x1af40e0]
00e258bd  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e258c5  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e258cd  b901000000              MOV ECX,0x1
00e258d2  4889cf                  MOV RDI,RCX
00e258d5  e866f0caff              CALL 0x00ad4940
00e258da  e8212a6bff              CALL 0x004d8300
00e258df  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00e258e7  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e258ef  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e258f7  e844236bff              CALL 0x004d7c40
00e258fc  4889c1                  MOV RCX,RAX
00e258ff  48c1f83f                SAR RAX,0x3f
00e25903  4889c2                  MOV RDX,RAX
00e25906  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e25910  4889d3                  MOV RBX,RDX
00e25913  48f7e9                  IMUL RCX
00e25916  48c1fa12                SAR RDX,0x12
00e2591a  4829da                  SUB RDX,RBX
00e2591d  4889d0                  MOV RAX,RDX
00e25920  e87ba35eff              CALL 0x0040fca0
00e25925  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e2592d  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e25934  488d1d92392d00          LEA RBX,[0x10f92cd]
00e2593b  488d3dbe4d1100          LEA RDI,[0xf3a700]
00e25942  4889c6                  MOV RSI,RAX
00e25945  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e2594d  4889ca                  MOV RDX,RCX
00e25950  b90b000000              MOV ECX,0xb
00e25955  ffd2                    CALL RDX
00e25957  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e2595c  4881c410010000          ADD RSP,0x110
00e25963  5d                      POP RBP
00e25964  c3                      RET
00e25965  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e2596a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e2596f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e25974  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e25979  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e2597e  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e25983  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e25988  e853c464ff              CALL 0x00471de0
00e2598d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e25992  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e25997  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e2599c  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e259a1  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e259a6  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e259ab  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e259b0  e9cbfaffff              JMP 0x00e25480
