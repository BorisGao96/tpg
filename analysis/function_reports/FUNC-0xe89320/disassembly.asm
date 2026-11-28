// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getUrlContent
// function_id: FUNC-0xe89320
// entry: 0xe89320  body_end(excl): 0xe89547
// instructions: 123

00e89320  4c8da42470ffffff        LEA R12,[RSP + -0x90]
00e89328  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8932c  0f86ce010000            JBE 0x00e89500
00e89332  55                      PUSH RBP
00e89333  4889e5                  MOV RBP,RSP
00e89336  4881ec08010000          SUB RSP,0x108
00e8933d  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e89345  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e8934d  4889bc2430010000        MOV qword ptr [RSP + 0x130],RDI
00e89355  4c89842440010000        MOV qword ptr [RSP + 0x140],R8
00e8935d  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e89361  488b8080000000          MOV RAX,qword ptr [RAX + 0x80]
00e89368  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e8936c  ffd2                    CALL RDX
00e8936e  4885c9                  TEST RCX,RCX
00e89371  7572                    JNZ 0x00e893e5
00e89373  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e89378  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e89380  488d442440              LEA RAX,[RSP + 0x40]
00e89385  bb01000000              MOV EBX,0x1
00e8938a  31c9                    XOR ECX,ECX
00e8938c  4889df                  MOV RDI,RBX
00e8938f  488d352a110b00          LEA RSI,[0xf3a4c0]
00e89396  e845c35cff              CALL 0x004556e0
00e8939b  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e893a0  48895008                MOV qword ptr [RAX + 0x8],RDX
00e893a4  833d3502410100          CMP dword ptr [0x022995e0],0x0
00e893ab  750a                    JNZ 0x00e893b7
00e893ad  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e893b5  eb17                    JMP 0x00e893ce
00e893b7  e804a95eff              CALL 0x00473cc0
00e893bc  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e893c4  498913                  MOV qword ptr [R11],RDX
00e893c7  488b30                  MOV RSI,qword ptr [RAX]
00e893ca  49897308                MOV qword ptr [R11 + 0x8],RSI
00e893ce  488910                  MOV qword ptr [RAX],RDX
00e893d1  31c9                    XOR ECX,ECX
00e893d3  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e893db  31db                    XOR EBX,EBX
00e893dd  31f6                    XOR ESI,ESI
00e893df  90                      NOP
00e893e0  e9ac000000              JMP 0x00e89491
00e893e5  31c0                    XOR EAX,EAX
00e893e7  31db                    XOR EBX,EBX
00e893e9  4881c408010000          ADD RSP,0x108
00e893f0  5d                      POP RBP
00e893f1  c3                      RET
00e893f2  4889542458              MOV qword ptr [RSP + 0x58],RDX
00e893f7  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00e89400  4889c3                  MOV RBX,RAX
00e89403  4889cf                  MOV RDI,RCX
00e89406  31c0                    XOR EAX,EAX
00e89408  4889d1                  MOV RCX,RDX
00e8940b  e810085dff              CALL 0x00459c20
00e89410  e80b6958ff              CALL 0x0040fd20
00e89415  488d15a4100b00          LEA RDX,[0xf3a4c0]
00e8941c  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00e89424  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e8942c  488d05c65a2600          LEA RAX,[0x10eeef9]
00e89433  bb05000000              MOV EBX,0x5
00e89438  488d8c24f8000000        LEA RCX,[RSP + 0xf8]
00e89440  bf01000000              MOV EDI,0x1
00e89445  4889fe                  MOV RSI,RDI
00e89448  e8736d67ff              CALL 0x005001c0
00e8944d  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e89452  4889c7                  MOV RDI,RAX
00e89455  4889de                  MOV RSI,RBX
00e89458  31c0                    XOR EAX,EAX
00e8945a  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e89462  e819005dff              CALL 0x00459480
00e89467  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e8946f  4883c210                ADD RDX,0x10
00e89473  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e89478  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e8947d  4c29c6                  SUB RSI,R8
00e89480  b901000000              MOV ECX,0x1
00e89485  4889c7                  MOV RDI,RAX
00e89488  4889d0                  MOV RAX,RDX
00e8948b  4889f2                  MOV RDX,RSI
00e8948e  4889fe                  MOV RSI,RDI
00e89491  4885c9                  TEST RCX,RCX
00e89494  7f4f                    JG 0x00e894e5
00e89496  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00e8949e  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e894a3  4889542440              MOV qword ptr [RSP + 0x40],RDX
00e894a8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e894b0  488b18                  MOV RBX,qword ptr [RAX]
00e894b3  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e894b7  488d442460              LEA RAX,[RSP + 0x60]
00e894bc  0f1f4000                NOP dword ptr [RAX]
00e894c0  e8bb055dff              CALL 0x00459a80
00e894c5  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e894ca  4839d3                  CMP RBX,RDX
00e894cd  7e0b                    JLE 0x00e894da
00e894cf  4839d1                  CMP RCX,RDX
00e894d2  0f831affffff            JNC 0x00e893f2
00e894d8  eb17                    JMP 0x00e894f1
00e894da  4889da                  MOV RDX,RBX
00e894dd  0f1f00                  NOP dword ptr [RAX]
00e894e0  e90dffffff              JMP 0x00e893f2
00e894e5  4889f0                  MOV RAX,RSI
00e894e8  4881c408010000          ADD RSP,0x108
00e894ef  5d                      POP RBP
00e894f0  c3                      RET
00e894f1  4889c8                  MOV RAX,RCX
00e894f4  4889d1                  MOV RCX,RDX
00e894f7  4889c2                  MOV RDX,RAX
00e894fa  e8e1ab5eff              CALL 0x004740e0
00e89500  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e89505  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8950a  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8950f  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e89514  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e89519  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e8951e  6690                    NOP
00e89520  e8bb885eff              CALL 0x00471de0
00e89525  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8952a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8952f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e89534  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e89539  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e8953e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e89543  e9d8fdffff              JMP 0x00e89320
