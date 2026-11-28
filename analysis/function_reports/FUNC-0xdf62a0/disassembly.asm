// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).GetChatPrompt
// function_id: FUNC-0xdf62a0
// entry: 0xdf62a0  body_end(excl): 0xdf675b
// instructions: 242

00df62a0  4c8d642490              LEA R12,[RSP + -0x70]
00df62a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df62a9  0f8671040000            JBE 0x00df6720
00df62af  55                      PUSH RBP
00df62b0  4889e5                  MOV RBP,RSP
00df62b3  4881ece8000000          SUB RSP,0xe8
00df62ba  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00df62c2  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00df62ca  4889bc2410010000        MOV qword ptr [RSP + 0x110],RDI
00df62d2  488b5058                MOV RDX,qword ptr [RAX + 0x58]
00df62d6  488b4060                MOV RAX,qword ptr [RAX + 0x60]
00df62da  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00df62de  4c8d05db2a4a01          LEA R8,[0x2298dc0]
00df62e5  4531c9                  XOR R9D,R9D
00df62e8  4d89ca                  MOV R10,R9
00df62eb  ffd2                    CALL RDX
00df62ed  4885ff                  TEST RDI,RDI
00df62f0  0f8590000000            JNZ 0x00df6386
00df62f6  4885db                  TEST RBX,RBX
00df62f9  741d                    JZ 0x00df6318
00df62fb  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00df6300  4889442478              MOV qword ptr [RSP + 0x78],RAX
00df6305  4989c0                  MOV R8,RAX
00df6308  31c9                    XOR ECX,ECX
00df630a  31d2                    XOR EDX,EDX
00df630c  488d742440              LEA RSI,[RSP + 0x40]
00df6311  31ff                    XOR EDI,EDI
00df6313  e9a9000000              JMP 0x00df63c1
00df6318  e8031fc6ff              CALL 0x00a58220
00df631d  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00df6325  488d0554f82000          LEA RAX,[0x1005b80]
00df632c  e84fc061ff              CALL 0x00412380
00df6331  48c7400819000000        MOV qword ptr [RAX + 0x8],0x19
00df6339  488d0df1403100          LEA RCX,[0x110a431]
00df6340  488908                  MOV qword ptr [RAX],RCX
00df6343  833d96324a0100          CMP dword ptr [0x022995e0],0x0
00df634a  750a                    JNZ 0x00df6356
00df634c  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df6354  eb10                    JMP 0x00df6366
00df6356  e845d967ff              CALL 0x00473ca0
00df635b  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00df6363  498913                  MOV qword ptr [R11],RDX
00df6366  48895010                MOV qword ptr [RAX + 0x10],RDX
00df636a  31db                    XOR EBX,EBX
00df636c  488d0dad01d000          LEA RCX,[0x1af6520]
00df6373  4889c7                  MOV RDI,RAX
00df6376  be8b270000              MOV ESI,0x278b
00df637b  31c0                    XOR EAX,EAX
00df637d  4881c4e8000000          ADD RSP,0xe8
00df6384  5d                      POP RBP
00df6385  c3                      RET
00df6386  31c0                    XOR EAX,EAX
00df6388  31db                    XOR EBX,EBX
00df638a  4889f9                  MOV RCX,RDI
00df638d  4889f7                  MOV RDI,RSI
00df6390  4c89c6                  MOV RSI,R8
00df6393  4881c4e8000000          ADD RSP,0xe8
00df639a  5d                      POP RBP
00df639b  c3                      RET
00df639c  4a890406                MOV qword ptr [RSI + R8*0x1],RAX
00df63a0  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00df63a8  4883c020                ADD RAX,0x20
00df63ac  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00df63b1  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00df63b6  4889d7                  MOV RDI,RDX
00df63b9  4889ca                  MOV RDX,RCX
00df63bc  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df63c1  4889542448              MOV qword ptr [RSP + 0x48],RDX
00df63c6  4889b42480000000        MOV qword ptr [RSP + 0x80],RSI
00df63ce  4839cb                  CMP RBX,RCX
00df63d1  0f8e73010000            JLE 0x00df654a
00df63d7  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00df63df  488b10                  MOV RDX,qword ptr [RAX]
00df63e2  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00df63ea  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00df63ee  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00df63f3  488b7010                MOV RSI,qword ptr [RAX + 0x10]
00df63f7  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00df63ff  4c8b4018                MOV R8,qword ptr [RAX + 0x18]
00df6403  4c89442468              MOV qword ptr [RSP + 0x68],R8
00df6408  48ffc7                  INC RDI
00df640b  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00df6410  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00df6419  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00df6422  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00df642b  48ffc1                  INC RCX
00df642e  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00df6433  4889c8                  MOV RAX,RCX
00df6436  e8659861ff              CALL 0x0040fca0
00df643b  488d0dfe411400          LEA RCX,[0xf3a640]
00df6442  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00df644a  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00df6452  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00df645a  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00df645f  90                      NOP
00df6460  e8bb9861ff              CALL 0x0040fd20
00df6465  488d0d54401400          LEA RCX,[0xf3a4c0]
00df646c  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00df6474  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00df647c  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00df6484  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00df6489  e8929861ff              CALL 0x0040fd20
00df648e  488d0d2b401400          LEA RCX,[0xf3a4c0]
00df6495  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00df649d  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00df64a5  488d05dfc23000          LEA RAX,[0x110278b]
00df64ac  bb13000000              MOV EBX,0x13
00df64b1  bf03000000              MOV EDI,0x3
00df64b6  4889fe                  MOV RSI,RDI
00df64b9  488d8c24b8000000        LEA RCX,[RSP + 0xb8]
00df64c1  e8fa9c70ff              CALL 0x005001c0
00df64c6  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00df64cb  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00df64d0  4839d1                  CMP RCX,RDX
00df64d3  720a                    JC 0x00df64df
00df64d5  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00df64dd  eb3c                    JMP 0x00df651b
00df64df  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00df64e7  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00df64ec  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00df64f4  4889d3                  MOV RBX,RDX
00df64f7  bf01000000              MOV EDI,0x1
00df64fc  488d35bd3f1400          LEA RSI,[0xf3a4c0]
00df6503  e8d8f165ff              CALL 0x004556e0
00df6508  4889c6                  MOV RSI,RAX
00df650b  4889da                  MOV RDX,RBX
00df650e  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00df6516  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00df651b  4c8d42ff                LEA R8,[RDX + -0x1]
00df651f  49c1e004                SHL R8,0x4
00df6523  4a895c0608              MOV qword ptr [RSI + R8*0x1 + 0x8],RBX
00df6528  833db1304a0100          CMP dword ptr [0x022995e0],0x0
00df652f  0f8467feffff            JZ 0x00df639c
00df6535  e886d767ff              CALL 0x00473cc0
00df653a  498903                  MOV qword ptr [R11],RAX
00df653d  4e8b0c06                MOV R9,qword ptr [RSI + R8*0x1]
00df6541  4d894b08                MOV qword ptr [R11 + 0x8],R9
00df6545  e952feffff              JMP 0x00df639c
00df654a  31c0                    XOR EAX,EAX
00df654c  31c9                    XOR ECX,ECX
00df654e  eb20                    JMP 0x00df6570
00df6550  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00df6555  48ffcf                  DEC RDI
00df6558  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00df655d  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00df6565  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00df656a  4889c1                  MOV RCX,RAX
00df656d  4889d8                  MOV RAX,RBX
00df6570  4885ff                  TEST RDI,RDI
00df6573  7e75                    JLE 0x00df65ea
00df6575  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00df657a  4889f0                  MOV RAX,RSI
00df657d  4889fb                  MOV RBX,RDI
00df6580  4889d1                  MOV RCX,RDX
00df6583  31ff                    XOR EDI,EDI
00df6585  31f6                    XOR ESI,ESI
00df6587  e8b4b971ff              CALL 0x00511f40
00df658c  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00df6595  e8869761ff              CALL 0x0040fd20
00df659a  488d151f3f1400          LEA RDX,[0xf3a4c0]
00df65a1  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00df65a9  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00df65b1  488d05a02a2f00          LEA RAX,[0x10e9058]
00df65b8  bb02000000              MOV EBX,0x2
00df65bd  488d8c24a8000000        LEA RCX,[RSP + 0xa8]
00df65c5  bf01000000              MOV EDI,0x1
00df65ca  4889fe                  MOV RSI,RDI
00df65cd  e8ee9b70ff              CALL 0x005001c0
00df65d2  4881fbb80b0000          CMP RBX,0xbb8
00df65d9  0f8f71ffffff            JG 0x00df6550
00df65df  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00df65e4  4889c1                  MOV RCX,RAX
00df65e7  4889d8                  MOV RAX,RBX
00df65ea  483db80b0000            CMP RAX,0xbb8
00df65f0  0f8e09010000            JLE 0x00df66ff
00df65f6  498b4818                MOV RCX,qword ptr [R8 + 0x18]
00df65fa  4889cb                  MOV RBX,RCX
00df65fd  4829c3                  SUB RBX,RAX
00df6600  4881c3b80b0000          ADD RBX,0xbb8
00df6607  4839d9                  CMP RCX,RBX
00df660a  0f8204010000            JC 0x00df6714
00df6610  498b4010                MOV RAX,qword ptr [R8 + 0x10]
00df6614  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00df661d  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00df6626  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00df662f  488d0d0a401400          LEA RCX,[0xf3a640]
00df6636  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00df663e  488d0d7372cf00          LEA RCX,[0x1aed8b8]
00df6645  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00df664d  e8ce9661ff              CALL 0x0040fd20
00df6652  488d0d673e1400          LEA RCX,[0xf3a4c0]
00df6659  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00df6661  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00df6669  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00df666e  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00df6672  488b02                  MOV RAX,qword ptr [RDX]
00df6675  e8a69661ff              CALL 0x0040fd20
00df667a  488d0d3f3e1400          LEA RCX,[0xf3a4c0]
00df6681  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00df6689  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00df6691  488d05f3c03000          LEA RAX,[0x110278b]
00df6698  bb13000000              MOV EBX,0x13
00df669d  bf03000000              MOV EDI,0x3
00df66a2  4889fe                  MOV RSI,RDI
00df66a5  488d8c24b8000000        LEA RCX,[RSP + 0xb8]
00df66ad  e80e9b70ff              CALL 0x005001c0
00df66b2  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00df66bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df66c0  e85b9661ff              CALL 0x0040fd20
00df66c5  488d0df43d1400          LEA RCX,[0xf3a4c0]
00df66cc  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00df66d4  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00df66dc  488d0575292f00          LEA RAX,[0x10e9058]
00df66e3  bb02000000              MOV EBX,0x2
00df66e8  488d8c24a8000000        LEA RCX,[RSP + 0xa8]
00df66f0  bf01000000              MOV EDI,0x1
00df66f5  4889fe                  MOV RSI,RDI
00df66f8  e8c39a70ff              CALL 0x005001c0
00df66fd  eb06                    JMP 0x00df6705
00df66ff  4889c3                  MOV RBX,RAX
00df6702  4889c8                  MOV RAX,RCX
00df6705  31c9                    XOR ECX,ECX
00df6707  31ff                    XOR EDI,EDI
00df6709  31f6                    XOR ESI,ESI
00df670b  4881c4e8000000          ADD RSP,0xe8
00df6712  5d                      POP RBP
00df6713  c3                      RET
00df6714  4889ca                  MOV RDX,RCX
00df6717  4889d9                  MOV RCX,RBX
00df671a  e881d967ff              CALL 0x004740a0
00df6720  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df6725  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df672a  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00df672f  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00df6734  4889742428              MOV qword ptr [RSP + 0x28],RSI
00df6739  e8a2b667ff              CALL 0x00471de0
00df673e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df6743  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df6748  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df674d  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00df6752  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00df6757  e944fbffff              JMP 0x00df62a0
