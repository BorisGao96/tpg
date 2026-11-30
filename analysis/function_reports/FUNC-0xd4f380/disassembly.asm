// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.getDomain
// function_id: FUNC-0xd4f380
// entry: 0xd4f380  body_end(excl): 0xd4f66c
// instructions: 151

00d4f380  4c8da42440f8ffff        LEA R12,[RSP + -0x7c0]
00d4f388  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4f38c  0f8695020000            JBE 0x00d4f627
00d4f392  55                      PUSH RBP
00d4f393  4889e5                  MOV RBP,RSP
00d4f396  4881ec38080000          SUB RSP,0x838
00d4f39d  4889842448080000        MOV qword ptr [RSP + 0x848],RAX
00d4f3a5  48899c2450080000        MOV qword ptr [RSP + 0x850],RBX
00d4f3ad  4c89842470080000        MOV qword ptr [RSP + 0x870],R8
00d4f3b5  4889b42468080000        MOV qword ptr [RSP + 0x868],RSI
00d4f3bd  4889bc2460080000        MOV qword ptr [RSP + 0x860],RDI
00d4f3c5  48898c2458080000        MOV qword ptr [RSP + 0x858],RCX
00d4f3cd  e8ceacfcff              CALL 0x00d1a0a0
00d4f3d2  84c0                    TEST AL,AL
00d4f3d4  0f84d6000000            JZ 0x00d4f4b0
00d4f3da  488dbc2438060000        LEA RDI,[RSP + 0x638]
00d4f3e2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f3e7  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f3ec  e8074f72ff              CALL 0x004742f8
00d4f3f1  488b6d00                MOV RBP,qword ptr [RBP]
00d4f3f5  e8667dfcff              CALL 0x00d17160
00d4f3fa  488dbc2438060000        LEA RDI,[RSP + 0x638]
00d4f402  4889e6                  MOV RSI,RSP
00d4f405  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f40a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f40f  e86c5172ff              CALL 0x00474580
00d4f414  488b6d00                MOV RBP,qword ptr [RBP]
00d4f418  488dbc2438040000        LEA RDI,[RSP + 0x438]
00d4f420  488db42438060000        LEA RSI,[RSP + 0x638]
00d4f428  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f42d  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f432  e8495172ff              CALL 0x00474580
00d4f437  488b6d00                MOV RBP,qword ptr [RBP]
00d4f43b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4f440  4885c0                  TEST RAX,RAX
00d4f443  756b                    JNZ 0x00d4f4b0
00d4f445  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d4f44d  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00d4f455  488d842400020000        LEA RAX,[RSP + 0x200]
00d4f45d  488b9c2458080000        MOV RBX,qword ptr [RSP + 0x858]
00d4f465  488b8c2460080000        MOV RCX,qword ptr [RSP + 0x860]
00d4f46d  488d3d841ada00          LEA RDI,[0x1af0ef8]
00d4f474  be01000000              MOV ESI,0x1
00d4f479  4c8b842468080000        MOV R8,qword ptr [RSP + 0x868]
00d4f481  4c8b8c2470080000        MOV R9,qword ptr [RSP + 0x870]
00d4f489  e892a070ff              CALL 0x00459520
00d4f48e  4889c1                  MOV RCX,RAX
00d4f491  4889df                  MOV RDI,RBX
00d4f494  488d0525d12300          LEA RAX,[0xf8c5c0]
00d4f49b  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00d4f4a3  e8d8856cff              CALL 0x00417a80
00d4f4a8  84db                    TEST BL,BL
00d4f4aa  0f852a010000            JNZ 0x00d4f5da
00d4f4b0  488dbc2438060000        LEA RDI,[RSP + 0x638]
00d4f4b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d4f4c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f4c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f4ca  e8294e72ff              CALL 0x004742f8
00d4f4cf  488b6d00                MOV RBP,qword ptr [RBP]
00d4f4d3  e8887cfcff              CALL 0x00d17160
00d4f4d8  488dbc2438060000        LEA RDI,[RSP + 0x638]
00d4f4e0  4889e6                  MOV RSI,RSP
00d4f4e3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f4e8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f4ed  e88e5072ff              CALL 0x00474580
00d4f4f2  488b6d00                MOV RBP,qword ptr [RBP]
00d4f4f6  488dbc2438020000        LEA RDI,[RSP + 0x238]
00d4f4fe  488db42438060000        LEA RSI,[RSP + 0x638]
00d4f506  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4f50b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4f510  e86b5072ff              CALL 0x00474580
00d4f515  488b6d00                MOV RBP,qword ptr [RBP]
00d4f519  4885c0                  TEST RAX,RAX
00d4f51c  7552                    JNZ 0x00d4f570
00d4f51e  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d4f526  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d4f52e  488b152b3c5101          MOV RDX,qword ptr [0x02263160]
00d4f535  488b052c3c5101          MOV RAX,qword ptr [0x02263168]
00d4f53c  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00d4f540  ffd2                    CALL RDX
00d4f542  4889c1                  MOV RCX,RAX
00d4f545  4889df                  MOV RDI,RBX
00d4f548  488d0511cd2300          LEA RAX,[0xf8c260]
00d4f54f  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d4f557  e864816cff              CALL 0x004176c0
00d4f55c  4883780800              CMP qword ptr [RAX + 0x8],0x0
00d4f561  7535                    JNZ 0x00d4f598
00d4f563  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00d4f56b  4885db                  TEST RBX,RBX
00d4f56e  7513                    JNZ 0x00d4f583
00d4f570  31c0                    XOR EAX,EAX
00d4f572  31db                    XOR EBX,EBX
00d4f574  4889c1                  MOV RCX,RAX
00d4f577  4889df                  MOV RDI,RBX
00d4f57a  4881c438080000          ADD RSP,0x838
00d4f581  5d                      POP RBP
00d4f582  c3                      RET
00d4f583  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d4f58b  31c9                    XOR ECX,ECX
00d4f58d  31ff                    XOR EDI,EDI
00d4f58f  4881c438080000          ADD RSP,0x838
00d4f596  5d                      POP RBP
00d4f597  c3                      RET
00d4f598  488b0dc13b5101          MOV RCX,qword ptr [0x02263160]
00d4f59f  488b05c23b5101          MOV RAX,qword ptr [0x02263168]
00d4f5a6  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00d4f5aa  ffd1                    CALL RCX
00d4f5ac  4889c1                  MOV RCX,RAX
00d4f5af  4889df                  MOV RDI,RBX
00d4f5b2  488d05a7cc2300          LEA RAX,[0xf8c260]
00d4f5b9  488b9c2428020000        MOV RBX,qword ptr [RSP + 0x228]
00d4f5c1  e8fa806cff              CALL 0x004176c0
00d4f5c6  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4f5ca  488b00                  MOV RAX,qword ptr [RAX]
00d4f5cd  31c9                    XOR ECX,ECX
00d4f5cf  31ff                    XOR EDI,EDI
00d4f5d1  4881c438080000          ADD RSP,0x838
00d4f5d8  5d                      POP RBP
00d4f5d9  c3                      RET
00d4f5da  488b08                  MOV RCX,qword ptr [RAX]
00d4f5dd  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00d4f5e5  488b15743b5101          MOV RDX,qword ptr [0x02263160]
00d4f5ec  488b05753b5101          MOV RAX,qword ptr [0x02263168]
00d4f5f3  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00d4f5f7  ffd2                    CALL RDX
00d4f5f9  4889c1                  MOV RCX,RAX
00d4f5fc  4889df                  MOV RDI,RBX
00d4f5ff  488d055acc2300          LEA RAX,[0xf8c260]
00d4f606  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00d4f60e  e8ad806cff              CALL 0x004176c0
00d4f613  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4f617  488b00                  MOV RAX,qword ptr [RAX]
00d4f61a  31c9                    XOR ECX,ECX
00d4f61c  31ff                    XOR EDI,EDI
00d4f61e  4881c438080000          ADD RSP,0x838
00d4f625  5d                      POP RBP
00d4f626  c3                      RET
00d4f627  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4f62c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4f631  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4f636  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4f63b  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4f640  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d4f645  e8962772ff              CALL 0x00471de0
00d4f64a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4f64f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4f654  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4f659  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4f65e  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4f663  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d4f668  e913fdffff              JMP 0x00d4f380
