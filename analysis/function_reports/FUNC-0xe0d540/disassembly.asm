// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processMainNotStream
// function_id: FUNC-0xe0d540
// entry: 0xe0d540  body_end(excl): 0xe108d9
// instructions: 2401

00e0d540  4c8da42480f1ffff        LEA R12,[RSP + -0xe80]
00e0d548  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e0d54c  0f8619330000            JBE 0x00e1086b
00e0d552  55                      PUSH RBP
00e0d553  4889e5                  MOV RBP,RSP
00e0d556  4881ecf80e0000          SUB RSP,0xef8
00e0d55d  4889842460100000        MOV qword ptr [RSP + 0x1060],RAX
00e0d565  48898c2470100000        MOV qword ptr [RSP + 0x1070],RCX
00e0d56d  4889b42480100000        MOV qword ptr [RSP + 0x1080],RSI
00e0d575  48899c2468100000        MOV qword ptr [RSP + 0x1068],RBX
00e0d57d  4c89842488100000        MOV qword ptr [RSP + 0x1088],R8
00e0d585  4889bc2478100000        MOV qword ptr [RSP + 0x1078],RDI
00e0d58d  488d05cc122700          LEA RAX,[0x107e860]
00e0d594  e8e74d60ff              CALL 0x00412380
00e0d599  48898424e8040000        MOV qword ptr [RSP + 0x4e8],RAX
00e0d5a1  488b9c2480100000        MOV RBX,qword ptr [RSP + 0x1080]
00e0d5a9  488b8c2488100000        MOV RCX,qword ptr [RSP + 0x1088]
00e0d5b1  488d3d68801000          LEA RDI,[0xf15620]
00e0d5b8  4889c6                  MOV RSI,RAX
00e0d5bb  488b842478100000        MOV RAX,qword ptr [RSP + 0x1078]
00e0d5c3  e838de70ff              CALL 0x0051b400
00e0d5c8  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0d5d0  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0d5d8  e803dcf0ff              CALL 0x00d1b1e0
00e0d5dd  488dbc24b8090000        LEA RDI,[RSP + 0x9b8]
00e0d5e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0d5ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0d5ef  e8496d66ff              CALL 0x0047433d
00e0d5f4  488b6d00                MOV RBP,qword ptr [RBP]
00e0d5f8  488b8c2460100000        MOV RCX,qword ptr [RSP + 0x1060]
00e0d600  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e0d604  488bb180000000          MOV RSI,qword ptr [RCX + 0x80]
00e0d60b  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e0d60f  4889c7                  MOV RDI,RAX
00e0d612  4889f0                  MOV RAX,RSI
00e0d615  4889de                  MOV RSI,RBX
00e0d618  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0d620  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0d628  ffd2                    CALL RDX
00e0d62a  488dbc24b8090000        LEA RDI,[RSP + 0x9b8]
00e0d632  4889e6                  MOV RSI,RSP
00e0d635  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0d63e  6690                    NOP
00e0d640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0d645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0d64a  e8d96f66ff              CALL 0x00474628
00e0d64f  488b6d00                MOV RBP,qword ptr [RBP]
00e0d653  488dbc2478080000        LEA RDI,[RSP + 0x878]
00e0d65b  488db424b8090000        LEA RSI,[RSP + 0x9b8]
00e0d663  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0d668  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0d66d  e8b66f66ff              CALL 0x00474628
00e0d672  488b6d00                MOV RBP,qword ptr [RBP]
00e0d676  4885c0                  TEST RAX,RAX
00e0d679  0f85bc000000            JNZ 0x00e0d73b
00e0d67f  80bc24b108000000        CMP byte ptr [RSP + 0x8b1],0x0
00e0d687  0f84c7000000            JZ 0x00e0d754
00e0d68d  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e0d695  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0d69a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0d6a0  0f848e000000            JZ 0x00e0d734
00e0d6a6  488b13                  MOV RDX,qword ptr [RBX]
00e0d6a9  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0d6ad  4d85c0                  TEST R8,R8
00e0d6b0  7471                    JZ 0x00e0d723
00e0d6b2  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e0d6b6  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e0d6ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0d6c0  4181f9b8cd7807          CMP R9D,0x778cdb8
00e0d6c7  7439                    JZ 0x00e0d702
00e0d6c9  4181f976de990d          CMP R9D,0xd99de76
00e0d6d0  7526                    JNZ 0x00e0d6f8
00e0d6d2  4c8d0d07c91100          LEA R9,[0xf29fe0]
00e0d6d9  4d39c8                  CMP R8,R9
00e0d6dc  754c                    JNZ 0x00e0d72a
00e0d6de  4c8b02                  MOV R8,qword ptr [RDX]
00e0d6e1  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0d6e5  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e0d6ed  31c0                    XOR EAX,EAX
00e0d6ef  31c9                    XOR ECX,ECX
00e0d6f1  31f6                    XOR ESI,ESI
00e0d6f3  e96e2f0000              JMP 0x00e10666
00e0d6f8  4c8d0de1c81100          LEA R9,[0xf29fe0]
00e0d6ff  90                      NOP
00e0d700  eb28                    JMP 0x00e0d72a
00e0d702  488d35b7cd1200          LEA RSI,[0xf3a4c0]
00e0d709  4939f0                  CMP R8,RSI
00e0d70c  750c                    JNZ 0x00e0d71a
00e0d70e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e0d712  488b12                  MOV RDX,qword ptr [RDX]
00e0d715  e91b2f0000              JMP 0x00e10635
00e0d71a  4c8d0dbfc81100          LEA R9,[0xf29fe0]
00e0d721  eb07                    JMP 0x00e0d72a
00e0d723  4c8d0db6c81100          LEA R9,[0xf29fe0]
00e0d72a  4531c0                  XOR R8D,R8D
00e0d72d  31d2                    XOR EDX,EDX
00e0d72f  e9012f0000              JMP 0x00e10635
00e0d734  31c0                    XOR EAX,EAX
00e0d736  e9fc220000              JMP 0x00e0fa37
00e0d73b  4889c7                  MOV RDI,RAX
00e0d73e  4889de                  MOV RSI,RBX
00e0d741  4989c8                  MOV R8,RCX
00e0d744  31c0                    XOR EAX,EAX
00e0d746  31db                    XOR EBX,EBX
00e0d748  4889d9                  MOV RCX,RBX
00e0d74b  4881c4f80e0000          ADD RSP,0xef8
00e0d752  5d                      POP RBP
00e0d753  c3                      RET
00e0d754  488d0505112700          LEA RAX,[0x107e860]
00e0d75b  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e0d763  e8582360ff              CALL 0x0040fac0
00e0d768  4889c3                  MOV RBX,RAX
00e0d76b  488d05ee102700          LEA RAX,[0x107e860]
00e0d772  e8e94471ff              CALL 0x00521c60
00e0d777  48898424d8040000        MOV qword ptr [RSP + 0x4d8],RAX
00e0d77f  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00e0d787  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e0d78f  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00e0d797  488b32                  MOV RSI,qword ptr [RDX]
00e0d79a  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e0d79e  4889bc2450030000        MOV qword ptr [RSP + 0x350],RDI
00e0d7a6  4531c0                  XOR R8D,R8D
00e0d7a9  4531c9                  XOR R9D,R9D
00e0d7ac  4531d2                  XOR R10D,R10D
00e0d7af  4531db                  XOR R11D,R11D
00e0d7b2  4531e4                  XOR R12D,R12D
00e0d7b5  4531ed                  XOR R13D,R13D
00e0d7b8  4531ff                  XOR R15D,R15D
00e0d7bb  eb62                    JMP 0x00e0d81f
00e0d7bd  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e0d7c5  4981c090000000          ADD R8,0x90
00e0d7cc  4c8b8c24b0020000        MOV R9,qword ptr [RSP + 0x2b0]
00e0d7d4  49ffc1                  INC R9
00e0d7d7  4c8b942450030000        MOV R10,qword ptr [RSP + 0x350]
00e0d7df  4989f2                  MOV R10,RSI
00e0d7e2  4989c3                  MOV R11,RAX
00e0d7e5  4989fc                  MOV R12,RDI
00e0d7e8  4989cd                  MOV R13,RCX
00e0d7eb  4989d7                  MOV R15,RDX
00e0d7ee  4c89c6                  MOV RSI,R8
00e0d7f1  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e0d7f9  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0d801  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00e0d809  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00e0d811  4d89c8                  MOV R8,R9
00e0d814  4989d9                  MOV R9,RBX
00e0d817  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e0d81f  4c898c2430020000        MOV qword ptr [RSP + 0x230],R9
00e0d827  4c899c24e0030000        MOV qword ptr [RSP + 0x3e0],R11
00e0d82f  4c89ac2440020000        MOV qword ptr [RSP + 0x240],R13
00e0d837  4c89bc24f8030000        MOV qword ptr [RSP + 0x3f8],R15
00e0d83f  90                      NOP
00e0d840  4939f8                  CMP R8,RDI
00e0d843  0f8d62030000            JGE 0x00e0dbab
00e0d849  4c898424b0020000        MOV qword ptr [RSP + 0x2b0],R8
00e0d851  4889b424d0040000        MOV qword ptr [RSP + 0x4d0],RSI
00e0d859  488dbc24f0050000        LEA RDI,[RSP + 0x5f0]
00e0d861  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0d866  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0d86b  e8526e66ff              CALL 0x004746c2
00e0d870  488b6d00                MOV RBP,qword ptr [RBP]
00e0d874  4d85c0                  TEST R8,R8
00e0d877  7467                    JZ 0x00e0d8e0
00e0d879  31c0                    XOR EAX,EAX
00e0d87b  4c89e3                  MOV RBX,R12
00e0d87e  4c89d1                  MOV RCX,R10
00e0d881  488d3d9805ce00          LEA RDI,[0x1aede20]
00e0d888  be01000000              MOV ESI,0x1
00e0d88d  e8eebb64ff              CALL 0x00459480
00e0d892  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0d89a  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00e0d8a2  4c8b8424b0020000        MOV R8,qword ptr [RSP + 0x2b0]
00e0d8aa  4c8b8c2430020000        MOV R9,qword ptr [RSP + 0x230]
00e0d8b2  4c8b9c24e0030000        MOV R11,qword ptr [RSP + 0x3e0]
00e0d8ba  4c8bac2440020000        MOV R13,qword ptr [RSP + 0x240]
00e0d8c2  4c8bbc24f8030000        MOV R15,qword ptr [RSP + 0x3f8]
00e0d8ca  4989da                  MOV R10,RBX
00e0d8cd  4989c4                  MOV R12,RAX
00e0d8d0  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e0d8d8  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e0d8e0  4c89942448020000        MOV qword ptr [RSP + 0x248],R10
00e0d8e8  4c89a42400040000        MOV qword ptr [RSP + 0x400],R12
00e0d8f0  488bb42400060000        MOV RSI,qword ptr [RSP + 0x600]
00e0d8f8  4889d7                  MOV RDI,RDX
00e0d8fb  488d15becb1200          LEA RDX,[0xf3a4c0]
00e0d902  4839d6                  CMP RSI,RDX
00e0d905  0f85b2000000            JNZ 0x00e0d9bd
00e0d90b  488b9c2408060000        MOV RBX,qword ptr [RSP + 0x608]
00e0d913  4889f0                  MOV RAX,RSI
00e0d916  488d0d733bce00          LEA RCX,[0x1af1490]
00e0d91d  0f1f00                  NOP dword ptr [RAX]
00e0d920  e89baf5fff              CALL 0x004088c0
00e0d925  84c0                    TEST AL,AL
00e0d927  7435                    JZ 0x00e0d95e
00e0d929  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00e0d931  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e0d939  488b8424e0030000        MOV RAX,qword ptr [RSP + 0x3e0]
00e0d941  488b9424f8030000        MOV RDX,qword ptr [RSP + 0x3f8]
00e0d949  488bb42448020000        MOV RSI,qword ptr [RSP + 0x248]
00e0d951  488bbc2400040000        MOV RDI,qword ptr [RSP + 0x400]
00e0d959  e95ffeffff              JMP 0x00e0d7bd
00e0d95e  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e0d966  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0d96e  488d154bcb1200          LEA RDX,[0xf3a4c0]
00e0d975  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e0d97d  488bbc24e8040000        MOV RDI,qword ptr [RSP + 0x4e8]
00e0d985  4c8b8424b0020000        MOV R8,qword ptr [RSP + 0x2b0]
00e0d98d  4c8b8c2430020000        MOV R9,qword ptr [RSP + 0x230]
00e0d995  4c8b942448020000        MOV R10,qword ptr [RSP + 0x248]
00e0d99d  4c8b9c24e0030000        MOV R11,qword ptr [RSP + 0x3e0]
00e0d9a5  4c8ba42400040000        MOV R12,qword ptr [RSP + 0x400]
00e0d9ad  4c8bac2440020000        MOV R13,qword ptr [RSP + 0x240]
00e0d9b5  4c8bbc24f8030000        MOV R15,qword ptr [RSP + 0x3f8]
00e0d9bd  488bb42400060000        MOV RSI,qword ptr [RSP + 0x600]
00e0d9c5  4885f6                  TEST RSI,RSI
00e0d9c8  0f84af000000            JZ 0x00e0da7d
00e0d9ce  8b4610                  MOV EAX,dword ptr [RSI + 0x10]
00e0d9d1  488b8c2408060000        MOV RCX,qword ptr [RSP + 0x608]
00e0d9d9  0f1f8000000000          NOP dword ptr [RAX]
00e0d9e0  3db8cd7807              CMP EAX,0x778cdb8
00e0d9e5  745b                    JZ 0x00e0da42
00e0d9e7  3d76de990d              CMP EAX,0xd99de76
00e0d9ec  7548                    JNZ 0x00e0da36
00e0d9ee  4c89c0                  MOV RAX,R8
00e0d9f1  4c8d05e8c51100          LEA R8,[0xf29fe0]
00e0d9f8  4c39c6                  CMP RSI,R8
00e0d9fb  7568                    JNZ 0x00e0da65
00e0d9fd  488b31                  MOV RSI,qword ptr [RCX]
00e0da00  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e0da04  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e0da0c  31d2                    XOR EDX,EDX
00e0da0e  4889942438030000        MOV qword ptr [RSP + 0x338],RDX
00e0da16  31d2                    XOR EDX,EDX
00e0da18  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e0da20  31d2                    XOR EDX,EDX
00e0da22  4889942418040000        MOV qword ptr [RSP + 0x418],RDX
00e0da2a  488d158fca1200          LEA RDX,[0xf3a4c0]
00e0da31  e9841d0000              JMP 0x00e0f7ba
00e0da36  4c89c0                  MOV RAX,R8
00e0da39  4c8d05a0c51100          LEA R8,[0xf29fe0]
00e0da40  eb23                    JMP 0x00e0da65
00e0da42  4839d6                  CMP RSI,RDX
00e0da45  7514                    JNZ 0x00e0da5b
00e0da47  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00e0da4b  488b09                  MOV RCX,qword ptr [RCX]
00e0da4e  4889c6                  MOV RSI,RAX
00e0da51  48898c2418040000        MOV qword ptr [RSP + 0x418],RCX
00e0da59  eb2e                    JMP 0x00e0da89
00e0da5b  4c89c0                  MOV RAX,R8
00e0da5e  4c8d057bc51100          LEA R8,[0xf29fe0]
00e0da65  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e0da6d  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0da75  4c8b8424b0020000        MOV R8,qword ptr [RSP + 0x2b0]
00e0da7d  31f6                    XOR ESI,ESI
00e0da7f  31d2                    XOR EDX,EDX
00e0da81  4889942418040000        MOV qword ptr [RSP + 0x418],RDX
00e0da89  31c0                    XOR EAX,EAX
00e0da8b  4c89e3                  MOV RBX,R12
00e0da8e  4c89d1                  MOV RCX,R10
00e0da91  488bbc2418040000        MOV RDI,qword ptr [RSP + 0x418]
00e0da99  e8e2b964ff              CALL 0x00459480
00e0da9e  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e0daa6  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e0daae  488b942400060000        MOV RDX,qword ptr [RSP + 0x600]
00e0dab6  4885d2                  TEST RDX,RDX
00e0dab9  746b                    JZ 0x00e0db26
00e0dabb  448b4210                MOV R8D,dword ptr [RDX + 0x10]
00e0dabf  4c8b8c2408060000        MOV R9,qword ptr [RSP + 0x608]
00e0dac7  4181f8b8cd7807          CMP R8D,0x778cdb8
00e0dace  7438                    JZ 0x00e0db08
00e0dad0  4181f876de990d          CMP R8D,0xd99de76
00e0dad7  7526                    JNZ 0x00e0daff
00e0dad9  4c8d0500c51100          LEA R8,[0xf29fe0]
00e0dae0  4c39c2                  CMP RDX,R8
00e0dae3  7548                    JNZ 0x00e0db2d
00e0dae5  498b11                  MOV RDX,qword ptr [R9]
00e0dae8  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e0daec  4c898c2448030000        MOV qword ptr [RSP + 0x348],R9
00e0daf4  31c9                    XOR ECX,ECX
00e0daf6  31f6                    XOR ESI,ESI
00e0daf8  31ff                    XOR EDI,EDI
00e0dafa  e96d1a0000              JMP 0x00e0f56c
00e0daff  4c8d05dac41100          LEA R8,[0xf29fe0]
00e0db06  eb25                    JMP 0x00e0db2d
00e0db08  4c8d05b1c91200          LEA R8,[0xf3a4c0]
00e0db0f  4c39c2                  CMP RDX,R8
00e0db12  7509                    JNZ 0x00e0db1d
00e0db14  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00e0db18  4d8b09                  MOV R9,qword ptr [R9]
00e0db1b  eb15                    JMP 0x00e0db32
00e0db1d  4c8d05bcc41100          LEA R8,[0xf29fe0]
00e0db24  eb07                    JMP 0x00e0db2d
00e0db26  4c8d05b3c41100          LEA R8,[0xf29fe0]
00e0db2d  31d2                    XOR EDX,EDX
00e0db2f  4531c9                  XOR R9D,R9D
00e0db32  31c0                    XOR EAX,EAX
00e0db34  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e0db3c  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e0db44  4c89cf                  MOV RDI,R9
00e0db47  4889d6                  MOV RSI,RDX
00e0db4a  e831b964ff              CALL 0x00459480
00e0db4f  48898424f8030000        MOV qword ptr [RSP + 0x3f8],RAX
00e0db57  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e0db5f  488bbc2410060000        MOV RDI,qword ptr [RSP + 0x610]
00e0db67  488bb42418060000        MOV RSI,qword ptr [RSP + 0x618]
00e0db6f  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e0db77  31c0                    XOR EAX,EAX
00e0db79  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0db81  e8fab864ff              CALL 0x00459480
00e0db86  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e0db8e  488b9424f8030000        MOV RDX,qword ptr [RSP + 0x3f8]
00e0db96  488bb42448020000        MOV RSI,qword ptr [RSP + 0x248]
00e0db9e  488bbc2400040000        MOV RDI,qword ptr [RSP + 0x400]
00e0dba6  e912fcffff              JMP 0x00e0d7bd
00e0dbab  4c89942440030000        MOV qword ptr [RSP + 0x340],R10
00e0dbb3  4c89a424c8040000        MOV qword ptr [RSP + 0x4c8],R12
00e0dbbb  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0dbc3  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0dbcb  e8f098f0ff              CALL 0x00d174c0
00e0dbd0  84c0                    TEST AL,AL
00e0dbd2  0f8524010000            JNZ 0x00e0dcfc
00e0dbd8  31c0                    XOR EAX,EAX
00e0dbda  bb0a000000              MOV EBX,0xa
00e0dbdf  90                      NOP
00e0dbe0  e87bf567ff              CALL 0x0048d160
00e0dbe5  e8362160ff              CALL 0x0040fd20
00e0dbea  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0dbf2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0dbf9  488d1df8232e00          LEA RBX,[0x10efff8]
00e0dc00  488d3db9c81200          LEA RDI,[0xf3a4c0]
00e0dc07  4889c6                  MOV RSI,RAX
00e0dc0a  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0dc12  b906000000              MOV ECX,0x6
00e0dc17  ffd2                    CALL RDX
00e0dc19  488b8424c8040000        MOV RAX,qword ptr [RSP + 0x4c8]
00e0dc21  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0dc29  e8f22060ff              CALL 0x0040fd20
00e0dc2e  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0dc36  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0dc3d  488d1d8d122e00          LEA RBX,[0x10eeed1]
00e0dc44  488d3d75c81200          LEA RDI,[0xf3a4c0]
00e0dc4b  4889c6                  MOV RSI,RAX
00e0dc4e  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0dc56  b905000000              MOV ECX,0x5
00e0dc5b  ffd2                    CALL RDX
00e0dc5d  488b8424e0030000        MOV RAX,qword ptr [RSP + 0x3e0]
00e0dc65  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00e0dc6d  e8ae2060ff              CALL 0x0040fd20
00e0dc72  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0dc7a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0dc81  488d1dc61f2f00          LEA RBX,[0x10ffc4e]
00e0dc88  488d3d31c81200          LEA RDI,[0xf3a4c0]
00e0dc8f  4889c6                  MOV RSI,RAX
00e0dc92  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0dc9a  b911000000              MOV ECX,0x11
00e0dc9f  90                      NOP
00e0dca0  ffd2                    CALL RDX
00e0dca2  31c0                    XOR EAX,EAX
00e0dca4  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e0dcac  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e0dcb4  488bbc24e0030000        MOV RDI,qword ptr [RSP + 0x3e0]
00e0dcbc  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e0dcc4  e8b7b764ff              CALL 0x00459480
00e0dcc9  488bbc24080f0000        MOV RDI,qword ptr [RSP + 0xf08]
00e0dcd1  488bb424100f0000        MOV RSI,qword ptr [RSP + 0xf10]
00e0dcd9  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0dce1  4989c0                  MOV R8,RAX
00e0dce4  4989d9                  MOV R9,RBX
00e0dce7  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e0dcef  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0dcf7  e884770100              CALL 0x00e25480
00e0dcfc  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00e0dd04  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0dd09  0f84e30a0000            JZ 0x00e0e7f2
00e0dd0f  488b32                  MOV RSI,qword ptr [RDX]
00e0dd12  48837e5000              CMP qword ptr [RSI + 0x50],0x0
00e0dd17  0f84d50a0000            JZ 0x00e0e7f2
00e0dd1d  488dbc2480050000        LEA RDI,[RSP + 0x580]
00e0dd25  488d7ff0                LEA RDI,[RDI + -0x10]
00e0dd29  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0dd2e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0dd33  e84e6666ff              CALL 0x00474386
00e0dd38  488b6d00                MOV RBP,qword ptr [RBP]
00e0dd3c  488d1dbb922e00          LEA RBX,[0x10f6ffe]
00e0dd43  48899c2480050000        MOV qword ptr [RSP + 0x580],RBX
00e0dd4b  48c784248805000009000000  MOV qword ptr [RSP + 0x588],0x9
00e0dd57  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0dd5c  0f1f4000                NOP dword ptr [RAX]
00e0dd60  0f86f1170000            JBE 0x00e0f557
00e0dd66  488b02                  MOV RAX,qword ptr [RDX]
00e0dd69  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e0dd6d  488b5050                MOV RDX,qword ptr [RAX + 0x50]
00e0dd71  488b4058                MOV RAX,qword ptr [RAX + 0x58]
00e0dd75  48898c24c8050000        MOV qword ptr [RSP + 0x5c8],RCX
00e0dd7d  48899424d0050000        MOV qword ptr [RSP + 0x5d0],RDX
00e0dd85  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00e0dd8d  488b05ec8b4301          MOV RAX,qword ptr [0x02246980]
00e0dd94  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e0dd9c  488b0de58b4301          MOV RCX,qword ptr [0x02246988]
00e0dda3  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e0ddab  488b15de8b4301          MOV RDX,qword ptr [0x02246990]
00e0ddb2  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e0ddba  488dbc24f80c0000        LEA RDI,[RSP + 0xcf8]
00e0ddc2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0ddc7  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0ddcc  e8276566ff              CALL 0x004742f8
00e0ddd1  488b6d00                MOV RBP,qword ptr [RBP]
00e0ddd5  e88693f0ff              CALL 0x00d17160
00e0ddda  488dbc24f80c0000        LEA RDI,[RSP + 0xcf8]
00e0dde2  4889e6                  MOV RSI,RSP
00e0dde5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0ddea  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0ddef  e88c6766ff              CALL 0x00474580
00e0ddf4  488b6d00                MOV RBP,qword ptr [RBP]
00e0ddf8  488dbc24f80a0000        LEA RDI,[RSP + 0xaf8]
00e0de00  488db424f80c0000        LEA RSI,[RSP + 0xcf8]
00e0de08  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0de0d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0de12  e8696766ff              CALL 0x00474580
00e0de17  488b6d00                MOV RBP,qword ptr [RBP]
00e0de1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0de20  4885c0                  TEST RAX,RAX
00e0de23  741a                    JZ 0x00e0de3f
00e0de25  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e0de2d  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e0de35  488b9c2480040000        MOV RBX,qword ptr [RSP + 0x480]
00e0de3d  eb34                    JMP 0x00e0de73
00e0de3f  488b8c24700c0000        MOV RCX,qword ptr [RSP + 0xc70]
00e0de47  4885c9                  TEST RCX,RCX
00e0de4a  7412                    JZ 0x00e0de5e
00e0de4c  488b9424780c0000        MOV RDX,qword ptr [RSP + 0xc78]
00e0de54  488b9c24680c0000        MOV RBX,qword ptr [RSP + 0xc68]
00e0de5c  eb15                    JMP 0x00e0de73
00e0de5e  488b1d1b8b4301          MOV RBX,qword ptr [0x02246980]
00e0de65  488b0d1c8b4301          MOV RCX,qword ptr [0x02246988]
00e0de6c  488b151d8b4301          MOV RDX,qword ptr [0x02246990]
00e0de73  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e0de7b  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e0de83  48899c2480040000        MOV qword ptr [RSP + 0x480],RBX
00e0de8b  488d05ce421400          LEA RAX,[0xf52160]
00e0de92  e8e94460ff              CALL 0x00412380
00e0de97  833d42b7480100          CMP dword ptr [0x022995e0],0x0
00e0de9e  6690                    NOP
00e0dea0  742b                    JZ 0x00e0decd
00e0dea2  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00e0deaa  4889c3                  MOV RBX,RAX
00e0dead  488d8c2480050000        LEA RCX,[RSP + 0x580]
00e0deb5  488d0564a22500          LEA RAX,[0x1068120]
00e0debc  0f1f4000                NOP dword ptr [RAX]
00e0dec0  e85bac60ff              CALL 0x00418b20
00e0dec5  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e0decd  4889c7                  MOV RDI,RAX
00e0ded0  488db42480050000        LEA RSI,[RSP + 0x580]
00e0ded8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e0dee0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0dee5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0deea  e8ef6766ff              CALL 0x004746de
00e0deef  488b6d00                MOV RBP,qword ptr [RBP]
00e0def3  488b942460100000        MOV RDX,qword ptr [RSP + 0x1060]
00e0defb  4c8b5a78                MOV R11,qword ptr [RDX + 0x78]
00e0deff  4c8ba280000000          MOV R12,qword ptr [RDX + 0x80]
00e0df06  4d8b5b40                MOV R11,qword ptr [R11 + 0x40]
00e0df0a  4c8bac2480040000        MOV R13,qword ptr [RSP + 0x480]
00e0df12  4c892c24                MOV qword ptr [RSP],R13
00e0df16  4c8bac2408030000        MOV R13,qword ptr [RSP + 0x308]
00e0df1e  4c896c2408              MOV qword ptr [RSP + 0x8],R13
00e0df23  4c8bac2410030000        MOV R13,qword ptr [RSP + 0x310]
00e0df2b  4c896c2410              MOV qword ptr [RSP + 0x10],R13
00e0df30  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0df38  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0df40  4889c7                  MOV RDI,RAX
00e0df43  be01000000              MOV ESI,0x1
00e0df48  4989f0                  MOV R8,RSI
00e0df4b  4c8d0ded7b2e00          LEA R9,[0x10f5b3f]
00e0df52  41ba08000000            MOV R10D,0x8
00e0df58  4c89e0                  MOV RAX,R12
00e0df5b  41ffd3                  CALL R11
00e0df5e  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00e0df66  48899c2400030000        MOV qword ptr [RSP + 0x300],RBX
00e0df6e  488d05ab892400          LEA RAX,[0x1056920]
00e0df75  e8064460ff              CALL 0x00412380
00e0df7a  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e0df82  488d05d7411400          LEA RAX,[0xf52160]
00e0df89  e8f24360ff              CALL 0x00412380
00e0df8e  833d4bb6480100          CMP dword ptr [0x022995e0],0x0
00e0df95  7427                    JZ 0x00e0dfbe
00e0df97  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00e0df9f  4889c3                  MOV RBX,RAX
00e0dfa2  488d8c2480050000        LEA RCX,[RSP + 0x580]
00e0dfaa  488d056fa12500          LEA RAX,[0x1068120]
00e0dfb1  e86aab60ff              CALL 0x00418b20
00e0dfb6  488b8424b8040000        MOV RAX,qword ptr [RSP + 0x4b8]
00e0dfbe  4889c7                  MOV RDI,RAX
00e0dfc1  488db42480050000        LEA RSI,[RSP + 0x580]
00e0dfc9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0dfce  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0dfd3  e8066766ff              CALL 0x004746de
00e0dfd8  488b6d00                MOV RBP,qword ptr [RBP]
00e0dfdc  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e0dfe4  48c7414801000000        MOV qword ptr [RCX + 0x48],0x1
00e0dfec  48c7415001000000        MOV qword ptr [RCX + 0x50],0x1
00e0dff4  833de5b5480100          CMP dword ptr [0x022995e0],0x0
00e0dffb  7413                    JZ 0x00e0e010
00e0dffd  0f1f00                  NOP dword ptr [RAX]
00e0e000  e8bb5c66ff              CALL 0x00473cc0
00e0e005  498903                  MOV qword ptr [R11],RAX
00e0e008  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00e0e00c  49895308                MOV qword ptr [R11 + 0x8],RDX
00e0e010  48894140                MOV qword ptr [RCX + 0x40],RAX
00e0e014  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e0e01c  0f1f4000                NOP dword ptr [RAX]
00e0e020  4885d2                  TEST RDX,RDX
00e0e023  740d                    JZ 0x00e0e032
00e0e025  488bb42478040000        MOV RSI,qword ptr [RSP + 0x478]
00e0e02d  e9a2000000              JMP 0x00e0e0d4
00e0e032  488bb42478040000        MOV RSI,qword ptr [RSP + 0x478]
00e0e03a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0e040  4885f6                  TEST RSI,RSI
00e0e043  0f848b000000            JZ 0x00e0e0d4
00e0e049  488b7e28                MOV RDI,qword ptr [RSI + 0x28]
00e0e04d  4c8b4620                MOV R8,qword ptr [RSI + 0x20]
00e0e051  48897908                MOV qword ptr [RCX + 0x8],RDI
00e0e055  833d84b5480100          CMP dword ptr [0x022995e0],0x0
00e0e05c  7411                    JZ 0x00e0e06f
00e0e05e  6690                    NOP
00e0e060  e85b5c66ff              CALL 0x00473cc0
00e0e065  4d8903                  MOV qword ptr [R11],R8
00e0e068  488b39                  MOV RDI,qword ptr [RCX]
00e0e06b  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0e06f  4c8901                  MOV qword ptr [RCX],R8
00e0e072  488b7e48                MOV RDI,qword ptr [RSI + 0x48]
00e0e076  4c8b4640                MOV R8,qword ptr [RSI + 0x40]
00e0e07a  48897918                MOV qword ptr [RCX + 0x18],RDI
00e0e07e  833d5bb5480100          CMP dword ptr [0x022995e0],0x0
00e0e085  7410                    JZ 0x00e0e097
00e0e087  e8345c66ff              CALL 0x00473cc0
00e0e08c  4d8903                  MOV qword ptr [R11],R8
00e0e08f  488b7910                MOV RDI,qword ptr [RCX + 0x10]
00e0e093  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0e097  4c894110                MOV qword ptr [RCX + 0x10],R8
00e0e09b  488b7e58                MOV RDI,qword ptr [RSI + 0x58]
00e0e09f  4c8b4660                MOV R8,qword ptr [RSI + 0x60]
00e0e0a3  4c8b4e50                MOV R9,qword ptr [RSI + 0x50]
00e0e0a7  48897928                MOV qword ptr [RCX + 0x28],RDI
00e0e0ab  4c894130                MOV qword ptr [RCX + 0x30],R8
00e0e0af  833d2ab5480100          CMP dword ptr [0x022995e0],0x0
00e0e0b6  7410                    JZ 0x00e0e0c8
00e0e0b8  e8035c66ff              CALL 0x00473cc0
00e0e0bd  4d890b                  MOV qword ptr [R11],R9
00e0e0c0  488b7920                MOV RDI,qword ptr [RCX + 0x20]
00e0e0c4  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0e0c8  4c894920                MOV qword ptr [RCX + 0x20],R9
00e0e0cc  488b7e78                MOV RDI,qword ptr [RSI + 0x78]
00e0e0d0  48897938                MOV qword ptr [RCX + 0x38],RDI
00e0e0d4  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e0dc  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e0e4  e8d793f0ff              CALL 0x00d174c0
00e0e0e9  84c0                    TEST AL,AL
00e0e0eb  740d                    JZ 0x00e0e0fa
00e0e0ed  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e0e0f5  4885d2                  TEST RDX,RDX
00e0e0f8  eb49                    JMP 0x00e0e143
00e0e0fa  488b942468100000        MOV RDX,qword ptr [RSP + 0x1068]
00e0e102  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e0e109  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0e111  488d1d70142f00          LEA RBX,[0x10ff588]
00e0e118  b911000000              MOV ECX,0x11
00e0e11d  488d3dbc7f1000          LEA RDI,[0xf160e0]
00e0e124  488bb424e8030000        MOV RSI,qword ptr [RSP + 0x3e8]
00e0e12c  41ffd0                  CALL R8
00e0e12f  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e0e137  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0e140  4885d2                  TEST RDX,RDX
00e0e143  0f85a9060000            JNZ 0x00e0e7f2
00e0e149  488b942478040000        MOV RDX,qword ptr [RSP + 0x478]
00e0e151  4885d2                  TEST RDX,RDX
00e0e154  0f8498060000            JZ 0x00e0e7f2
00e0e15a  48837a2805              CMP qword ptr [RDX + 0x28],0x5
00e0e15f  90                      NOP
00e0e160  0f858c060000            JNZ 0x00e0e7f2
00e0e166  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00e0e16a  813e424c4f43            CMP dword ptr [RSI],0x434f4c42
00e0e170  0f857c060000            JNZ 0x00e0e7f2
00e0e176  807e044b                CMP byte ptr [RSI + 0x4],0x4b
00e0e17a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0e180  0f856c060000            JNZ 0x00e0e7f2
00e0e186  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e18e  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e196  e8459cf0ff              CALL 0x00d17de0
00e0e19b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0e1a0  4885db                  TEST RBX,RBX
00e0e1a3  7508                    JNZ 0x00e0e1ad
00e0e1a5  31c9                    XOR ECX,ECX
00e0e1a7  31db                    XOR EBX,EBX
00e0e1a9  31c0                    XOR EAX,EAX
00e0e1ab  eb65                    JMP 0x00e0e212
00e0e1ad  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e1b5  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e1bd  0f1f00                  NOP dword ptr [RAX]
00e0e1c0  e81b9cf0ff              CALL 0x00d17de0
00e0e1c5  4889d9                  MOV RCX,RBX
00e0e1c8  4889c3                  MOV RBX,RAX
00e0e1cb  488d842488030000        LEA RAX,[RSP + 0x388]
00e0e1d3  e8e8b764ff              CALL 0x004599c0
00e0e1d8  e8c3d171ff              CALL 0x0052b3a0
00e0e1dd  0f1f00                  NOP dword ptr [RAX]
00e0e1e0  84c0                    TEST AL,AL
00e0e1e2  7508                    JNZ 0x00e0e1ec
00e0e1e4  31c9                    XOR ECX,ECX
00e0e1e6  31db                    XOR EBX,EBX
00e0e1e8  31c0                    XOR EAX,EAX
00e0e1ea  eb26                    JMP 0x00e0e212
00e0e1ec  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e1f4  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e1fc  0f1f4000                NOP dword ptr [RAX]
00e0e200  e8db9bf0ff              CALL 0x00d17de0
00e0e205  4889d9                  MOV RCX,RBX
00e0e208  4889c3                  MOV RBX,RAX
00e0e20b  31c0                    XOR EAX,EAX
00e0e20d  e8aeb764ff              CALL 0x004599c0
00e0e212  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e0e21a  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00e0e222  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00e0e22a  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e232  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e23a  e8819cf0ff              CALL 0x00d17ec0
00e0e23f  90                      NOP
00e0e240  4885db                  TEST RBX,RBX
00e0e243  7508                    JNZ 0x00e0e24d
00e0e245  31c9                    XOR ECX,ECX
00e0e247  31db                    XOR EBX,EBX
00e0e249  31c0                    XOR EAX,EAX
00e0e24b  eb25                    JMP 0x00e0e272
00e0e24d  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e255  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e25d  0f1f00                  NOP dword ptr [RAX]
00e0e260  e85b9cf0ff              CALL 0x00d17ec0
00e0e265  4889d9                  MOV RCX,RBX
00e0e268  4889c3                  MOV RBX,RAX
00e0e26b  31c0                    XOR EAX,EAX
00e0e26d  e84eb764ff              CALL 0x004599c0
00e0e272  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e0e27a  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e0e282  4889842460040000        MOV qword ptr [RSP + 0x460],RAX
00e0e28a  488b942478040000        MOV RDX,qword ptr [RSP + 0x478]
00e0e292  488b7240                MOV RSI,qword ptr [RDX + 0x40]
00e0e296  4889b42470040000        MOV qword ptr [RSP + 0x470],RSI
00e0e29e  488b7a48                MOV RDI,qword ptr [RDX + 0x48]
00e0e2a2  4889bc24f8020000        MOV qword ptr [RSP + 0x2f8],RDI
00e0e2aa  4c8b4238                MOV R8,qword ptr [RDX + 0x38]
00e0e2ae  4c89842460030000        MOV qword ptr [RSP + 0x360],R8
00e0e2b6  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00e0e2ba  48899424c8040000        MOV qword ptr [RSP + 0x4c8],RDX
00e0e2c2  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e2ca  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e2d2  e809a5f0ff              CALL 0x00d187e0
00e0e2d7  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e0e2df  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e2e7  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e2ef  e82c94f0ff              CALL 0x00d17720
00e0e2f4  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e0e2fc  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e0e304  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e30c  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e314  e84796f0ff              CALL 0x00d17960
00e0e319  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e0e321  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e0e329  488d0d69122f00          LEA RCX,[0x10ff599]
00e0e330  bf11000000              MOV EDI,0x11
00e0e335  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e33d  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e345  e8d6ad0000              CALL 0x00e19120
00e0e34a  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e0e352  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e35a  488d0d75cb2e00          LEA RCX,[0x10faed6]
00e0e361  bf0d000000              MOV EDI,0xd
00e0e366  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e36e  e8adad0000              CALL 0x00e19120
00e0e373  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e0e37b  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e383  488d0de7b92e00          LEA RCX,[0x10f9d71]
00e0e38a  bf0c000000              MOV EDI,0xc
00e0e38f  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e397  e884ad0000              CALL 0x00e19120
00e0e39c  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e0e3a4  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e3ac  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e3b4  e827c2f0ff              CALL 0x00d1a5e0
00e0e3b9  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e0e3c1  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e3c9  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e3d1  e84ac1f0ff              CALL 0x00d1a520
00e0e3d6  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e0e3de  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e3e6  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e3ee  e8edc1f0ff              CALL 0x00d1a5e0
00e0e3f3  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e0e3fb  440f11bc24d0070000      MOVUPS xmmword ptr [RSP + 0x7d0],XMM15
00e0e404  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00e0e40c  488d7fe0                LEA RDI,[RDI + -0x20]
00e0e410  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0e419  0f1f8000000000          NOP dword ptr [RAX]
00e0e420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0e425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0e42a  e8455f66ff              CALL 0x00474374
00e0e42f  488b6d00                MOV RBP,qword ptr [RBP]
00e0e433  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0e43b  48898c24e8070000        MOV qword ptr [RSP + 0x7e8],RCX
00e0e443  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0e44b  48898c24f0070000        MOV qword ptr [RSP + 0x7f0],RCX
00e0e453  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e0e45b  48898c24f8070000        MOV qword ptr [RSP + 0x7f8],RCX
00e0e463  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e0e46b  48898c2400080000        MOV qword ptr [RSP + 0x800],RCX
00e0e473  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e0e47b  48898c2408080000        MOV qword ptr [RSP + 0x808],RCX
00e0e483  488d0536db1400          LEA RAX,[0xf5bfc0]
00e0e48a  e8f13e60ff              CALL 0x00412380
00e0e48f  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e0e497  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00e0e49f  488d0d588b2e00          LEA RCX,[0x10f6ffe]
00e0e4a6  488908                  MOV qword ptr [RAX],RCX
00e0e4a9  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e0e4b1  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e0e4b9  4829d1                  SUB RCX,RDX
00e0e4bc  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e0e4c4  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e0e4cc  4885d2                  TEST RDX,RDX
00e0e4cf  488b9c24f8020000        MOV RBX,qword ptr [RSP + 0x2f8]
00e0e4d7  480f45da                CMOVNZ RBX,RDX
00e0e4db  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00e0e4e3  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00e0e4eb  488bb424c8040000        MOV RSI,qword ptr [RSP + 0x4c8]
00e0e4f3  480f45d6                CMOVNZ RDX,RSI
00e0e4f7  4889942470040000        MOV qword ptr [RSP + 0x470],RDX
00e0e4ff  4889d0                  MOV RAX,RDX
00e0e502  e8191860ff              CALL 0x0040fd20
00e0e507  488d0db2bf1200          LEA RCX,[0xf3a4c0]
00e0e50e  488b9424a0040000        MOV RDX,qword ptr [RSP + 0x4a0]
00e0e516  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e0e51a  833dbfb0480100          CMP dword ptr [0x022995e0],0x0
00e0e521  7410                    JZ 0x00e0e533
00e0e523  e8985766ff              CALL 0x00473cc0
00e0e528  498903                  MOV qword ptr [R11],RAX
00e0e52b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e0e52f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e0e533  48894218                MOV qword ptr [RDX + 0x18],RAX
00e0e537  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00e0e53f  833d9ab0480100          CMP dword ptr [0x022995e0],0x0
00e0e546  740c                    JZ 0x00e0e554
00e0e548  488b7260                MOV RSI,qword ptr [RDX + 0x60]
00e0e54c  e84f5766ff              CALL 0x00473ca0
00e0e551  498933                  MOV qword ptr [R11],RSI
00e0e554  488d0d30d82e00          LEA RCX,[0x10fbd8b]
00e0e55b  48894a60                MOV qword ptr [RDX + 0x60],RCX
00e0e55f  48899424d0070000        MOV qword ptr [RSP + 0x7d0],RDX
00e0e567  48c78424d807000001000000  MOV qword ptr [RSP + 0x7d8],0x1
00e0e573  48c78424e007000001000000  MOV qword ptr [RSP + 0x7e0],0x1
00e0e57f  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e0e587  48898c2420080000        MOV qword ptr [RSP + 0x820],RCX
00e0e58f  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e0e597  48898c2428080000        MOV qword ptr [RSP + 0x828],RCX
00e0e59f  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e0e5a7  48898c2430080000        MOV qword ptr [RSP + 0x830],RCX
00e0e5af  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e0e5b7  48898c2438080000        MOV qword ptr [RSP + 0x838],RCX
00e0e5bf  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0e5c7  48898c2440080000        MOV qword ptr [RSP + 0x840],RCX
00e0e5cf  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e0e5d7  48898c2448080000        MOV qword ptr [RSP + 0x848],RCX
00e0e5df  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e0e5e7  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e0e5ef  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e0e5f7  48898c2458080000        MOV qword ptr [RSP + 0x858],RCX
00e0e5ff  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e0e607  48898c2460080000        MOV qword ptr [RSP + 0x860],RCX
00e0e60f  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e0e617  48898c2468080000        MOV qword ptr [RSP + 0x868],RCX
00e0e61f  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e0e627  48898c2470080000        MOV qword ptr [RSP + 0x870],RCX
00e0e62f  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00e0e637  488b9c24f8020000        MOV RBX,qword ptr [RSP + 0x2f8]
00e0e63f  90                      NOP
00e0e640  e8db1660ff              CALL 0x0040fd20
00e0e645  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0e64d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0e654  488d1dec822e00          LEA RBX,[0x10f6947]
00e0e65b  488d3d5ebe1200          LEA RDI,[0xf3a4c0]
00e0e662  4889c6                  MOV RSI,RAX
00e0e665  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0e66d  b909000000              MOV ECX,0x9
00e0e672  ffd2                    CALL RDX
00e0e674  488d05e5012700          LEA RAX,[0x107e860]
00e0e67b  488d9c24d0070000        LEA RBX,[RSP + 0x7d0]
00e0e683  e8381460ff              CALL 0x0040fac0
00e0e688  4889c3                  MOV RBX,RAX
00e0e68b  488d05ce012700          LEA RAX,[0x107e860]
00e0e692  e8c93571ff              CALL 0x00521c60
00e0e697  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00e0e69f  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e0e6a7  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e0e6af  4889c2                  MOV RDX,RAX
00e0e6b2  31c0                    XOR EAX,EAX
00e0e6b4  4889de                  MOV RSI,RBX
00e0e6b7  4889d3                  MOV RBX,RDX
00e0e6ba  4889f1                  MOV RCX,RSI
00e0e6bd  0f1f00                  NOP dword ptr [RAX]
00e0e6c0  e83bb164ff              CALL 0x00459800
00e0e6c5  e8561660ff              CALL 0x0040fd20
00e0e6ca  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0e6d2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0e6d9  488d1d47742e00          LEA RBX,[0x10f5b27]
00e0e6e0  488d3dd9bd1200          LEA RDI,[0xf3a4c0]
00e0e6e7  4889c6                  MOV RSI,RAX
00e0e6ea  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0e6f2  b908000000              MOV ECX,0x8
00e0e6f7  ffd2                    CALL RDX
00e0e6f9  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e701  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e709  e852d2f0ff              CALL 0x00d1b960
00e0e70e  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0e716  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0e71e  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0e726  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e0e72e  e84dac0000              CALL 0x00e19380
00e0e733  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e0e73c  0f1f4000                NOP dword ptr [RAX]
00e0e740  e8db1560ff              CALL 0x0040fd20
00e0e745  488d0d74bd1200          LEA RCX,[0xf3a4c0]
00e0e74c  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e0e754  48898424f8040000        MOV qword ptr [RSP + 0x4f8],RAX
00e0e75c  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0e764  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e0e76c  bf01000000              MOV EDI,0x1
00e0e771  4889f9                  MOV RCX,RDI
00e0e774  e8c761ccff              CALL 0x00ad4940
00e0e779  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e781  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e789  e8d2d1f0ff              CALL 0x00d1b960
00e0e78e  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e0e797  488d0d22bd1200          LEA RCX,[0xf3a4c0]
00e0e79e  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e0e7a6  488d0d0358ce00          LEA RCX,[0x1af3fb0]
00e0e7ad  48898c24f8040000        MOV qword ptr [RSP + 0x4f8],RCX
00e0e7b5  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e0e7bd  b901000000              MOV ECX,0x1
00e0e7c2  4889cf                  MOV RDI,RCX
00e0e7c5  e87661ccff              CALL 0x00ad4940
00e0e7ca  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e0e7d2  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e0e7da  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e0e7e2  31ff                    XOR EDI,EDI
00e0e7e4  31f6                    XOR ESI,ESI
00e0e7e6  4531c0                  XOR R8D,R8D
00e0e7e9  4881c4f80e0000          ADD RSP,0xef8
00e0e7f0  5d                      POP RBP
00e0e7f1  c3                      RET
00e0e7f2  488b942420100000        MOV RDX,qword ptr [RSP + 0x1020]
00e0e7fa  0fb60a                  MOVZX ECX,byte ptr [RDX]
00e0e7fd  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e805  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e80d  e82e6cfeff              CALL 0x00df5440
00e0e812  84c0                    TEST AL,AL
00e0e814  751a                    JNZ 0x00e0e830
00e0e816  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e0e81e  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e0e826  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e0e82e  eb70                    JMP 0x00e0e8a0
00e0e830  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e0e838  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0e840  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0e848  488bbc24d8040000        MOV RDI,qword ptr [RSP + 0x4d8]
00e0e850  488bb42460030000        MOV RSI,qword ptr [RSP + 0x360]
00e0e858  4c8b842458030000        MOV R8,qword ptr [RSP + 0x358]
00e0e860  e81b4e0100              CALL 0x00e23680
00e0e865  4d85c0                  TEST R8,R8
00e0e868  0f85f3060000            JNZ 0x00e0ef61
00e0e86e  84c0                    TEST AL,AL
00e0e870  0f853c010000            JNZ 0x00e0e9b2
00e0e876  0fb6d3                  MOVZX EDX,BL
00e0e879  4885d2                  TEST RDX,RDX
00e0e87c  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e0e884  480f45d6                CMOVNZ RDX,RSI
00e0e888  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e0e890  480f45df                CMOVNZ RBX,RDI
00e0e894  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e0e89c  480f45c1                CMOVNZ RAX,RCX
00e0e8a0  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e0e8a8  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00e0e8b0  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e0e8b8  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e8c0  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e8c8  e8f38bf0ff              CALL 0x00d174c0
00e0e8cd  84c0                    TEST AL,AL
00e0e8cf  0f8532080000            JNZ 0x00e0f107
00e0e8d5  488d0584ff2600          LEA RAX,[0x107e860]
00e0e8dc  0f1f4000                NOP dword ptr [RAX]
00e0e8e0  e89b3a60ff              CALL 0x00412380
00e0e8e5  48898424e0040000        MOV qword ptr [RSP + 0x4e0],RAX
00e0e8ed  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e0e8f5  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e0e8fd  488d3d1c6d1000          LEA RDI,[0xf15620]
00e0e904  4889c6                  MOV RSI,RAX
00e0e907  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0e90f  e8ecca70ff              CALL 0x0051b400
00e0e914  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e0e91c  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0e921  0f847e000000            JZ 0x00e0e9a5
00e0e927  488b11                  MOV RDX,qword ptr [RCX]
00e0e92a  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0e92e  4d85c0                  TEST R8,R8
00e0e931  745e                    JZ 0x00e0e991
00e0e933  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e0e937  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e0e93b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0e940  4181f9b8cd7807          CMP R9D,0x778cdb8
00e0e947  742f                    JZ 0x00e0e978
00e0e949  4181f976de990d          CMP R9D,0xd99de76
00e0e950  753f                    JNZ 0x00e0e991
00e0e952  4c8d0d87b61100          LEA R9,[0xf29fe0]
00e0e959  4d39c8                  CMP R8,R9
00e0e95c  7533                    JNZ 0x00e0e991
00e0e95e  4c8b02                  MOV R8,qword ptr [RDX]
00e0e961  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0e965  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e0e96d  31c0                    XOR EAX,EAX
00e0e96f  31db                    XOR EBX,EBX
00e0e971  31f6                    XOR ESI,ESI
00e0e973  e9de090000              JMP 0x00e0f356
00e0e978  488d3541bb1200          LEA RSI,[0xf3a4c0]
00e0e97f  90                      NOP
00e0e980  4939f0                  CMP R8,RSI
00e0e983  750c                    JNZ 0x00e0e991
00e0e985  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e0e989  488b12                  MOV RDX,qword ptr [RDX]
00e0e98c  e994090000              JMP 0x00e0f325
00e0e991  488d3528bb1200          LEA RSI,[0xf3a4c0]
00e0e998  31ff                    XOR EDI,EDI
00e0e99a  31d2                    XOR EDX,EDX
00e0e99c  0f1f4000                NOP dword ptr [RAX]
00e0e9a0  e980090000              JMP 0x00e0f325
00e0e9a5  31c0                    XOR EAX,EAX
00e0e9a7  31c9                    XOR ECX,ECX
00e0e9a9  31d2                    XOR EDX,EDX
00e0e9ab  31db                    XOR EBX,EBX
00e0e9ad  e913080000              JMP 0x00e0f1c5
00e0e9b2  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e9ba  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e9c2  e81994f0ff              CALL 0x00d17de0
00e0e9c7  4885db                  TEST RBX,RBX
00e0e9ca  7508                    JNZ 0x00e0e9d4
00e0e9cc  31c9                    XOR ECX,ECX
00e0e9ce  31db                    XOR EBX,EBX
00e0e9d0  31c0                    XOR EAX,EAX
00e0e9d2  eb5f                    JMP 0x00e0ea33
00e0e9d4  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0e9dc  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0e9e4  e8f793f0ff              CALL 0x00d17de0
00e0e9e9  4889d9                  MOV RCX,RBX
00e0e9ec  4889c3                  MOV RBX,RAX
00e0e9ef  488d842468030000        LEA RAX,[RSP + 0x368]
00e0e9f7  e8c4af64ff              CALL 0x004599c0
00e0e9fc  0f1f4000                NOP dword ptr [RAX]
00e0ea00  e89bc971ff              CALL 0x0052b3a0
00e0ea05  84c0                    TEST AL,AL
00e0ea07  7508                    JNZ 0x00e0ea11
00e0ea09  31c9                    XOR ECX,ECX
00e0ea0b  31db                    XOR EBX,EBX
00e0ea0d  31c0                    XOR EAX,EAX
00e0ea0f  eb22                    JMP 0x00e0ea33
00e0ea11  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ea19  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ea21  e8ba93f0ff              CALL 0x00d17de0
00e0ea26  4889d9                  MOV RCX,RBX
00e0ea29  4889c3                  MOV RBX,RAX
00e0ea2c  31c0                    XOR EAX,EAX
00e0ea2e  e88daf64ff              CALL 0x004599c0
00e0ea33  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00e0ea3b  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00e0ea43  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e0ea4b  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ea53  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ea5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0ea60  e85b94f0ff              CALL 0x00d17ec0
00e0ea65  4885db                  TEST RBX,RBX
00e0ea68  7508                    JNZ 0x00e0ea72
00e0ea6a  31c9                    XOR ECX,ECX
00e0ea6c  31db                    XOR EBX,EBX
00e0ea6e  31c0                    XOR EAX,EAX
00e0ea70  eb22                    JMP 0x00e0ea94
00e0ea72  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ea7a  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ea82  e83994f0ff              CALL 0x00d17ec0
00e0ea87  4889d9                  MOV RCX,RBX
00e0ea8a  4889c3                  MOV RBX,RAX
00e0ea8d  31c0                    XOR EAX,EAX
00e0ea8f  e82caf64ff              CALL 0x004599c0
00e0ea94  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e0ea9c  48899c24c8020000        MOV qword ptr [RSP + 0x2c8],RBX
00e0eaa4  4889842458040000        MOV qword ptr [RSP + 0x458],RAX
00e0eaac  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eab4  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eabc  0f1f4000                NOP dword ptr [RAX]
00e0eac0  e81b9df0ff              CALL 0x00d187e0
00e0eac5  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e0eacd  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ead5  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eadd  0f1f00                  NOP dword ptr [RAX]
00e0eae0  e83b8cf0ff              CALL 0x00d17720
00e0eae5  48898424c8040000        MOV qword ptr [RSP + 0x4c8],RAX
00e0eaed  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00e0eaf5  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eafd  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eb05  e8568ef0ff              CALL 0x00d17960
00e0eb0a  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e0eb12  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e0eb1a  488d0d780a2f00          LEA RCX,[0x10ff599]
00e0eb21  bf11000000              MOV EDI,0x11
00e0eb26  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eb2e  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eb36  e8e5a50000              CALL 0x00e19120
00e0eb3b  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e0eb43  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eb4b  488d0d84c32e00          LEA RCX,[0x10faed6]
00e0eb52  bf0d000000              MOV EDI,0xd
00e0eb57  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eb5f  90                      NOP
00e0eb60  e8bba50000              CALL 0x00e19120
00e0eb65  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e0eb6d  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eb75  488d0df5b12e00          LEA RCX,[0x10f9d71]
00e0eb7c  bf0c000000              MOV EDI,0xc
00e0eb81  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eb89  e892a50000              CALL 0x00e19120
00e0eb8e  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e0eb96  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eb9e  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eba6  e835baf0ff              CALL 0x00d1a5e0
00e0ebab  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e0ebb3  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ebbb  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ebc3  e858b9f0ff              CALL 0x00d1a520
00e0ebc8  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e0ebd0  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ebd8  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ebe0  e8fbb9f0ff              CALL 0x00d1a5e0
00e0ebe5  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e0ebed  4829c1                  SUB RCX,RAX
00e0ebf0  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e0ebf8  440f11bc2480060000      MOVUPS xmmword ptr [RSP + 0x680],XMM15
00e0ec01  488dbc2488060000        LEA RDI,[RSP + 0x688]
00e0ec09  488d7fe0                LEA RDI,[RDI + -0x20]
00e0ec0d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0ec16  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0ec1f  90                      NOP
00e0ec20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0ec25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0ec2a  e8455766ff              CALL 0x00474374
00e0ec2f  488b6d00                MOV RBP,qword ptr [RBP]
00e0ec33  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e0ec3b  4889942498060000        MOV qword ptr [RSP + 0x698],RDX
00e0ec43  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e0ec4b  48899424a0060000        MOV qword ptr [RSP + 0x6a0],RDX
00e0ec53  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e0ec5b  48899424a8060000        MOV qword ptr [RSP + 0x6a8],RDX
00e0ec63  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0ec6b  48899424b0060000        MOV qword ptr [RSP + 0x6b0],RDX
00e0ec73  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e0ec7b  48899424b8060000        MOV qword ptr [RSP + 0x6b8],RDX
00e0ec83  488d0536d31400          LEA RAX,[0xf5bfc0]
00e0ec8a  e8f13660ff              CALL 0x00412380
00e0ec8f  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00e0ec97  488d0d60832e00          LEA RCX,[0x10f6ffe]
00e0ec9e  488908                  MOV qword ptr [RAX],RCX
00e0eca1  488d3d18b81200          LEA RDI,[0xf3a4c0]
00e0eca8  48897810                MOV qword ptr [RAX + 0x10],RDI
00e0ecac  488d0d2d53ce00          LEA RCX,[0x1af3fe0]
00e0ecb3  48894818                MOV qword ptr [RAX + 0x18],RCX
00e0ecb7  48c740680e000000        MOV qword ptr [RAX + 0x68],0xe
00e0ecbf  488d0dc5d02e00          LEA RCX,[0x10fbd8b]
00e0ecc6  48894860                MOV qword ptr [RAX + 0x60],RCX
00e0ecca  4889842480060000        MOV qword ptr [RSP + 0x680],RAX
00e0ecd2  48c784248806000001000000  MOV qword ptr [RSP + 0x688],0x1
00e0ecde  48c784249006000001000000  MOV qword ptr [RSP + 0x690],0x1
00e0ecea  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e0ecf2  48898c24d0060000        MOV qword ptr [RSP + 0x6d0],RCX
00e0ecfa  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e0ed02  48898c24d8060000        MOV qword ptr [RSP + 0x6d8],RCX
00e0ed0a  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e0ed12  48898c24e0060000        MOV qword ptr [RSP + 0x6e0],RCX
00e0ed1a  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e0ed22  48898c24e8060000        MOV qword ptr [RSP + 0x6e8],RCX
00e0ed2a  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e0ed32  48898c24f0060000        MOV qword ptr [RSP + 0x6f0],RCX
00e0ed3a  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e0ed42  48898c24f8060000        MOV qword ptr [RSP + 0x6f8],RCX
00e0ed4a  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e0ed52  48898c2400070000        MOV qword ptr [RSP + 0x700],RCX
00e0ed5a  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e0ed62  48898c2408070000        MOV qword ptr [RSP + 0x708],RCX
00e0ed6a  488b8c2458040000        MOV RCX,qword ptr [RSP + 0x458]
00e0ed72  48898c2410070000        MOV qword ptr [RSP + 0x710],RCX
00e0ed7a  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e0ed82  48898c2418070000        MOV qword ptr [RSP + 0x718],RCX
00e0ed8a  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e0ed92  48898c2420070000        MOV qword ptr [RSP + 0x720],RCX
00e0ed9a  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0eda2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0eda9  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0edb1  488d1d8f7b2e00          LEA RBX,[0x10f6947]
00e0edb8  488d352152ce00          LEA RSI,[0x1af3fe0]
00e0edbf  b909000000              MOV ECX,0x9
00e0edc4  ffd2                    CALL RDX
00e0edc6  488d0593fa2600          LEA RAX,[0x107e860]
00e0edcd  488d9c2480060000        LEA RBX,[RSP + 0x680]
00e0edd5  e8e60c60ff              CALL 0x0040fac0
00e0edda  4889c3                  MOV RBX,RAX
00e0eddd  488d057cfa2600          LEA RAX,[0x107e860]
00e0ede4  e8772e71ff              CALL 0x00521c60
00e0ede9  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e0edf1  48899c2400020000        MOV qword ptr [RSP + 0x200],RBX
00e0edf9  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e0ee01  4889c2                  MOV RDX,RAX
00e0ee04  31c0                    XOR EAX,EAX
00e0ee06  4889de                  MOV RSI,RBX
00e0ee09  4889d3                  MOV RBX,RDX
00e0ee0c  4889f1                  MOV RCX,RSI
00e0ee0f  e8eca964ff              CALL 0x00459800
00e0ee14  e8070f60ff              CALL 0x0040fd20
00e0ee19  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0ee21  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0ee28  488d1df86c2e00          LEA RBX,[0x10f5b27]
00e0ee2f  488d3d8ab61200          LEA RDI,[0xf3a4c0]
00e0ee36  4889c6                  MOV RSI,RAX
00e0ee39  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0ee41  b908000000              MOV ECX,0x8
00e0ee46  ffd2                    CALL RDX
00e0ee48  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ee50  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ee58  e803cbf0ff              CALL 0x00d1b960
00e0ee5d  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0ee65  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0ee6d  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0ee75  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e0ee7d  0f1f00                  NOP dword ptr [RAX]
00e0ee80  e8fba40000              CALL 0x00e19380
00e0ee85  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e0ee8e  e88d0e60ff              CALL 0x0040fd20
00e0ee93  488d0d26b61200          LEA RCX,[0xf3a4c0]
00e0ee9a  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e0eea2  48898424f8040000        MOV qword ptr [RSP + 0x4f8],RAX
00e0eeaa  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0eeb2  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e0eeba  bf01000000              MOV EDI,0x1
00e0eebf  4889f9                  MOV RCX,RDI
00e0eec2  e8795accff              CALL 0x00ad4940
00e0eec7  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0eecf  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0eed7  e884caf0ff              CALL 0x00d1b960
00e0eedc  440f11bc2400050000      MOVUPS xmmword ptr [RSP + 0x500],XMM15
00e0eee5  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00e0eeee  488d0dcbb51200          LEA RCX,[0xf3a4c0]
00e0eef5  48898c2400050000        MOV qword ptr [RSP + 0x500],RCX
00e0eefd  488d15bc50ce00          LEA RDX,[0x1af3fc0]
00e0ef04  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e0ef0c  48898c2410050000        MOV qword ptr [RSP + 0x510],RCX
00e0ef14  488d0dc550ce00          LEA RCX,[0x1af3fe0]
00e0ef1b  48898c2418050000        MOV qword ptr [RSP + 0x518],RCX
00e0ef23  488d9c2400050000        LEA RBX,[RSP + 0x500]
00e0ef2b  b902000000              MOV ECX,0x2
00e0ef30  4889cf                  MOV RDI,RCX
00e0ef33  e8085accff              CALL 0x00ad4940
00e0ef38  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e0ef40  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e0ef48  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00e0ef50  31ff                    XOR EDI,EDI
00e0ef52  31f6                    XOR ESI,ESI
00e0ef54  4531c0                  XOR R8D,R8D
00e0ef57  4881c4f80e0000          ADD RSP,0xef8
00e0ef5e  5d                      POP RBP
00e0ef5f  90                      NOP
00e0ef60  c3                      RET
00e0ef61  4c898c2450040000        MOV qword ptr [RSP + 0x450],R9
00e0ef69  4c899424b8020000        MOV qword ptr [RSP + 0x2b8],R10
00e0ef71  4c898424c0020000        MOV qword ptr [RSP + 0x2c0],R8
00e0ef79  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0ef81  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0ef89  e83285f0ff              CALL 0x00d174c0
00e0ef8e  84c0                    TEST AL,AL
00e0ef90  0f8543010000            JNZ 0x00e0f0d9
00e0ef96  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0ef9e  bb0a000000              MOV EBX,0xa
00e0efa3  e8b8e167ff              CALL 0x0048d160
00e0efa8  e8730d60ff              CALL 0x0040fd20
00e0efad  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0efb5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0efbc  488d1d35102e00          LEA RBX,[0x10efff8]
00e0efc3  488d3df6b41200          LEA RDI,[0xf3a4c0]
00e0efca  4889c6                  MOV RSI,RAX
00e0efcd  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0efd5  b906000000              MOV ECX,0x6
00e0efda  ffd2                    CALL RDX
00e0efdc  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0efe4  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0efeb  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0eff3  488d1def792e00          LEA RBX,[0x10f69e9]
00e0effa  488d3d3fb61200          LEA RDI,[0xf3a640]
00e0f001  488d354021ce00          LEA RSI,[0x1af1148]
00e0f008  b909000000              MOV ECX,0x9
00e0f00d  ffd2                    CALL RDX
00e0f00f  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0f017  e8c49f0000              CALL 0x00e18fe0
00e0f01c  4889d9                  MOV RCX,RBX
00e0f01f  4889c3                  MOV RBX,RAX
00e0f022  31c0                    XOR EAX,EAX
00e0f024  e8d7a764ff              CALL 0x00459800
00e0f029  e8f20c60ff              CALL 0x0040fd20
00e0f02e  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0f036  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0f03d  488d1d03792e00          LEA RBX,[0x10f6947]
00e0f044  488d3d75b41200          LEA RDI,[0xf3a4c0]
00e0f04b  4889c6                  MOV RSI,RAX
00e0f04e  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0f056  b909000000              MOV ECX,0x9
00e0f05b  ffd2                    CALL RDX
00e0f05d  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0f065  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0f06d  e8eec8f0ff              CALL 0x00d1b960
00e0f072  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0f07a  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0f082  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0f08a  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e0f092  e8e9a20000              CALL 0x00e19380
00e0f097  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e0f0a0  e87b0c60ff              CALL 0x0040fd20
00e0f0a5  488d0d14b41200          LEA RCX,[0xf3a4c0]
00e0f0ac  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e0f0b4  48898424f8040000        MOV qword ptr [RSP + 0x4f8],RAX
00e0f0bc  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0f0c4  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e0f0cc  b901000000              MOV ECX,0x1
00e0f0d1  4889cf                  MOV RDI,RCX
00e0f0d4  e86758ccff              CALL 0x00ad4940
00e0f0d9  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0f0e1  e8fa9e0000              CALL 0x00e18fe0
00e0f0e6  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00e0f0ee  488bb42450040000        MOV RSI,qword ptr [RSP + 0x450]
00e0f0f6  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00e0f0fe  4881c4f80e0000          ADD RSP,0xef8
00e0f105  5d                      POP RBP
00e0f106  c3                      RET
00e0f107  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0f10f  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0f117  e844c8f0ff              CALL 0x00d1b960
00e0f11c  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0f124  440f11bc2400050000      MOVUPS xmmword ptr [RSP + 0x500],XMM15
00e0f12d  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00e0f136  488d0d83b31200          LEA RCX,[0xf3a4c0]
00e0f13d  48898c2400050000        MOV qword ptr [RSP + 0x500],RCX
00e0f145  488d15744ece00          LEA RDX,[0x1af3fc0]
00e0f14c  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e0f154  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e0f15c  488b8424c8040000        MOV RAX,qword ptr [RSP + 0x4c8]
00e0f164  e8b70b60ff              CALL 0x0040fd20
00e0f169  488d0d50b31200          LEA RCX,[0xf3a4c0]
00e0f170  48898c2410050000        MOV qword ptr [RSP + 0x510],RCX
00e0f178  4889842418050000        MOV qword ptr [RSP + 0x518],RAX
00e0f180  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0f188  488d9c2400050000        LEA RBX,[RSP + 0x500]
00e0f190  b902000000              MOV ECX,0x2
00e0f195  4889cf                  MOV RDI,RCX
00e0f198  e8a357ccff              CALL 0x00ad4940
00e0f19d  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0f1a5  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e0f1ad  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e0f1b5  31ff                    XOR EDI,EDI
00e0f1b7  31f6                    XOR ESI,ESI
00e0f1b9  4531c0                  XOR R8D,R8D
00e0f1bc  4881c4f80e0000          ADD RSP,0xef8
00e0f1c3  5d                      POP RBP
00e0f1c4  c3                      RET
00e0f1c5  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e0f1cd  48899424f0030000        MOV qword ptr [RSP + 0x3f0],RDX
00e0f1d5  4889d8                  MOV RAX,RBX
00e0f1d8  4889cb                  MOV RBX,RCX
00e0f1db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0f1e0  e83b0b60ff              CALL 0x0040fd20
00e0f1e5  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0f1ed  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0f1f4  488d1d4c772e00          LEA RBX,[0x10f6947]
00e0f1fb  488d3dbeb21200          LEA RDI,[0xf3a4c0]
00e0f202  4889c6                  MOV RSI,RAX
00e0f205  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0f20d  b909000000              MOV ECX,0x9
00e0f212  ffd2                    CALL RDX
00e0f214  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e0f21c  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e0f224  e8f70a60ff              CALL 0x0040fd20
00e0f229  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0f231  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0f238  488d1d0f0a2f00          LEA RBX,[0x10ffc4e]
00e0f23f  488d3d7ab21200          LEA RDI,[0xf3a4c0]
00e0f246  4889c6                  MOV RSI,RAX
00e0f249  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0f251  b911000000              MOV ECX,0x11
00e0f256  ffd2                    CALL RDX
00e0f258  31c0                    XOR EAX,EAX
00e0f25a  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e0f262  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0f26a  e891a564ff              CALL 0x00459800
00e0f26f  e8ac0a60ff              CALL 0x0040fd20
00e0f274  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e0f27c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0f283  488d1d9d682e00          LEA RBX,[0x10f5b27]
00e0f28a  488d3d2fb21200          LEA RDI,[0xf3a4c0]
00e0f291  4889c6                  MOV RSI,RAX
00e0f294  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e0f29c  b908000000              MOV ECX,0x8
00e0f2a1  ffd2                    CALL RDX
00e0f2a3  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0f2ab  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0f2b3  e8a8c6f0ff              CALL 0x00d1b960
00e0f2b8  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0f2c0  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0f2c8  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0f2d0  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e0f2d8  e8a3a00000              CALL 0x00e19380
00e0f2dd  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e0f2e6  e8350a60ff              CALL 0x0040fd20
00e0f2eb  488d0dceb11200          LEA RCX,[0xf3a4c0]
00e0f2f2  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e0f2fa  48898424f8040000        MOV qword ptr [RSP + 0x4f8],RAX
00e0f302  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0f30a  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e0f312  bf01000000              MOV EDI,0x1
00e0f317  4889f9                  MOV RCX,RDI
00e0f31a  e82156ccff              CALL 0x00ad4940
00e0f31f  90                      NOP
00e0f320  e9e2fdffff              JMP 0x00e0f107
00e0f325  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0f32a  7619                    JBE 0x00e0f345
00e0f32c  4c8b01                  MOV R8,qword ptr [RCX]
00e0f32f  4d8b4820                MOV R9,qword ptr [R8 + 0x20]
00e0f333  498b4028                MOV RAX,qword ptr [R8 + 0x28]
00e0f337  4889f9                  MOV RCX,RDI
00e0f33a  4889d3                  MOV RBX,RDX
00e0f33d  4c89ca                  MOV RDX,R9
00e0f340  e980feffff              JMP 0x00e0f1c5
00e0f345  31c0                    XOR EAX,EAX
00e0f347  4889c1                  MOV RCX,RAX
00e0f34a  e8114d66ff              CALL 0x00474060
00e0f34f  4983c010                ADD R8,0x10
00e0f353  48ffc0                  INC RAX
00e0f356  4839d0                  CMP RAX,RDX
00e0f359  0f8d16010000            JGE 0x00e0f475
00e0f35f  4d8b08                  MOV R9,qword ptr [R8]
00e0f362  4d85c9                  TEST R9,R9
00e0f365  0f84fe000000            JZ 0x00e0f469
00e0f36b  4c898424d0040000        MOV qword ptr [RSP + 0x4d0],R8
00e0f373  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e0f37b  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e0f37f  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e0f383  4181fab8cd7807          CMP R10D,0x778cdb8
00e0f38a  755e                    JNZ 0x00e0f3ea
00e0f38c  4c8d152db11200          LEA R10,[0xf3a4c0]
00e0f393  4d39d1                  CMP R9,R10
00e0f396  7546                    JNZ 0x00e0f3de
00e0f398  498b3b                  MOV RDI,qword ptr [R11]
00e0f39b  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e0f39f  31c0                    XOR EAX,EAX
00e0f3a1  4889d9                  MOV RCX,RBX
00e0f3a4  4889f3                  MOV RBX,RSI
00e0f3a7  4889d6                  MOV RSI,RDX
00e0f3aa  e8d1a064ff              CALL 0x00459480
00e0f3af  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e0f3b7  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e0f3bf  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e0f3c7  4c8d1532d41700          LEA R10,[0xf8c800]
00e0f3ce  4889c6                  MOV RSI,RAX
00e0f3d1  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e0f3d9  e971ffffff              JMP 0x00e0f34f
00e0f3de  4c8d151bd41700          LEA R10,[0xf8c800]
00e0f3e5  e965ffffff              JMP 0x00e0f34f
00e0f3ea  4181faa495a138          CMP R10D,0x38a195a4
00e0f3f1  756a                    JNZ 0x00e0f45d
00e0f3f3  4c8d1506d41700          LEA R10,[0xf8c800]
00e0f3fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0f400  4d39d1                  CMP R9,R10
00e0f403  0f8546ffffff            JNZ 0x00e0f34f
00e0f409  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e0f411  4889b42408040000        MOV qword ptr [RSP + 0x408],RSI
00e0f419  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e0f421  488d7fe0                LEA RDI,[RDI + -0x20]
00e0f425  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0f42a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0f42f  e8574f66ff              CALL 0x0047438b
00e0f434  488b6d00                MOV RBP,qword ptr [RBP]
00e0f438  4c89d0                  MOV RAX,R10
00e0f43b  4c89db                  MOV RBX,R11
00e0f43e  488d8c2420050000        LEA RCX,[RSP + 0x520]
00e0f446  e8754d60ff              CALL 0x004141c0
00e0f44b  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e0f453  488b8c2408040000        MOV RCX,qword ptr [RSP + 0x408]
00e0f45b  eb58                    JMP 0x00e0f4b5
00e0f45d  4c8d159cd31700          LEA R10,[0xf8c800]
00e0f464  e9e6feffff              JMP 0x00e0f34f
00e0f469  4c8d1590d31700          LEA R10,[0xf8c800]
00e0f470  e9dafeffff              JMP 0x00e0f34f
00e0f475  4889df                  MOV RDI,RBX
00e0f478  4889f2                  MOV RDX,RSI
00e0f47b  488d353eb01200          LEA RSI,[0xf3a4c0]
00e0f482  e99efeffff              JMP 0x00e0f325
00e0f487  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e0f48f  48899c2438030000        MOV qword ptr [RSP + 0x338],RBX
00e0f497  488d842420050000        LEA RAX,[RSP + 0x520]
00e0f49f  90                      NOP
00e0f4a0  e8bb4f60ff              CALL 0x00414460
00e0f4a5  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e0f4ad  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e0f4b5  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e0f4be  6690                    NOP
00e0f4c0  7463                    JZ 0x00e0f525
00e0f4c2  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00e0f4ca  4c8b02                  MOV R8,qword ptr [RDX]
00e0f4cd  4d85c0                  TEST R8,R8
00e0f4d0  7447                    JZ 0x00e0f519
00e0f4d2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0f4da  752b                    JNZ 0x00e0f507
00e0f4dc  4c8d0dddaf1200          LEA R9,[0xf3a4c0]
00e0f4e3  4d39c8                  CMP R8,R9
00e0f4e6  7526                    JNZ 0x00e0f50e
00e0f4e8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0f4ec  488b3a                  MOV RDI,qword ptr [RDX]
00e0f4ef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0f4f3  4889cb                  MOV RBX,RCX
00e0f4f6  4889c1                  MOV RCX,RAX
00e0f4f9  31c0                    XOR EAX,EAX
00e0f4fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0f500  e87b9f64ff              CALL 0x00459480
00e0f505  eb80                    JMP 0x00e0f487
00e0f507  4c8d0db2af1200          LEA R9,[0xf3a4c0]
00e0f50e  4889c3                  MOV RBX,RAX
00e0f511  4889c8                  MOV RAX,RCX
00e0f514  e96effffff              JMP 0x00e0f487
00e0f519  4889c3                  MOV RBX,RAX
00e0f51c  4889c8                  MOV RAX,RCX
00e0f51f  90                      NOP
00e0f520  e962ffffff              JMP 0x00e0f487
00e0f525  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e0f52d  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e0f535  4c8d15c4d21700          LEA R10,[0xf8c800]
00e0f53c  4889c3                  MOV RBX,RAX
00e0f53f  4889ce                  MOV RSI,RCX
00e0f542  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e0f54a  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e0f552  e9f8fdffff              JMP 0x00e0f34f
00e0f557  31c0                    XOR EAX,EAX
00e0f559  4889c1                  MOV RCX,RAX
00e0f55c  0f1f4000                NOP dword ptr [RAX]
00e0f560  e8fb4a66ff              CALL 0x00474060
00e0f565  4883c210                ADD RDX,0x10
00e0f569  48ffc1                  INC RCX
00e0f56c  4c39c9                  CMP RCX,R9
00e0f56f  0f8d3c010000            JGE 0x00e0f6b1
00e0f575  4c8b12                  MOV R10,qword ptr [RDX]
00e0f578  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e0f580  4d85d2                  TEST R10,R10
00e0f583  0f841c010000            JZ 0x00e0f6a5
00e0f589  4889942488040000        MOV qword ptr [RSP + 0x488],RDX
00e0f591  48898c2438030000        MOV qword ptr [RSP + 0x338],RCX
00e0f599  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e0f59d  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e0f5a1  4181fbb8cd7807          CMP R11D,0x778cdb8
00e0f5a8  7576                    JNZ 0x00e0f620
00e0f5aa  4c8d1d0faf1200          LEA R11,[0xf3a4c0]
00e0f5b1  4d39da                  CMP R10,R11
00e0f5b4  755d                    JNZ 0x00e0f613
00e0f5b6  498b1424                MOV RDX,qword ptr [R12]
00e0f5ba  4d8b442408              MOV R8,qword ptr [R12 + 0x8]
00e0f5bf  31c0                    XOR EAX,EAX
00e0f5c1  4889fb                  MOV RBX,RDI
00e0f5c4  4889f1                  MOV RCX,RSI
00e0f5c7  4889d7                  MOV RDI,RDX
00e0f5ca  4c89c6                  MOV RSI,R8
00e0f5cd  e8ae9e64ff              CALL 0x00459480
00e0f5d2  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e0f5da  488b942488040000        MOV RDX,qword ptr [RSP + 0x488]
00e0f5e2  4c8d05f7a91100          LEA R8,[0xf29fe0]
00e0f5e9  4c8b8c2448030000        MOV R9,qword ptr [RSP + 0x348]
00e0f5f1  4c8d1d08d21700          LEA R11,[0xf8c800]
00e0f5f8  4889de                  MOV RSI,RBX
00e0f5fb  4889c7                  MOV RDI,RAX
00e0f5fe  488b842400040000        MOV RAX,qword ptr [RSP + 0x400]
00e0f606  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e0f60e  e952ffffff              JMP 0x00e0f565
00e0f613  4c8d1de6d11700          LEA R11,[0xf8c800]
00e0f61a  e946ffffff              JMP 0x00e0f565
00e0f620  4181fba495a138          CMP R11D,0x38a195a4
00e0f627  756f                    JNZ 0x00e0f698
00e0f629  4c8d1dd0d11700          LEA R11,[0xf8c800]
00e0f630  4d39da                  CMP R10,R11
00e0f633  0f852cffffff            JNZ 0x00e0f565
00e0f639  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e0f641  4889bc2410040000        MOV qword ptr [RSP + 0x410],RDI
00e0f649  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e0f651  488d7fe0                LEA RDI,[RDI + -0x20]
00e0f655  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0f65e  6690                    NOP
00e0f660  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0f665  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0f66a  e81c4d66ff              CALL 0x0047438b
00e0f66f  488b6d00                MOV RBP,qword ptr [RBP]
00e0f673  4c89d8                  MOV RAX,R11
00e0f676  4c89e3                  MOV RBX,R12
00e0f679  488d8c2420050000        LEA RCX,[RSP + 0x520]
00e0f681  e83a4b60ff              CALL 0x004141c0
00e0f686  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e0f68e  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e0f696  eb51                    JMP 0x00e0f6e9
00e0f698  4c8d1d61d11700          LEA R11,[0xf8c800]
00e0f69f  90                      NOP
00e0f6a0  e9c0feffff              JMP 0x00e0f565
00e0f6a5  4c8d1d54d11700          LEA R11,[0xf8c800]
00e0f6ac  e9b4feffff              JMP 0x00e0f565
00e0f6b1  4889f2                  MOV RDX,RSI
00e0f6b4  4989f9                  MOV R9,RDI
00e0f6b7  e976e4ffff              JMP 0x00e0db32
00e0f6bc  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00e0f6c4  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e0f6cc  488d842420050000        LEA RAX,[RSP + 0x520]
00e0f6d4  e8874d60ff              CALL 0x00414460
00e0f6d9  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e0f6e1  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0f6e9  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e0f6f2  745e                    JZ 0x00e0f752
00e0f6f4  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00e0f6fc  4c8b02                  MOV R8,qword ptr [RDX]
00e0f6ff  90                      NOP
00e0f700  4d85c0                  TEST R8,R8
00e0f703  7442                    JZ 0x00e0f747
00e0f705  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0f70d  7526                    JNZ 0x00e0f735
00e0f70f  4c8d0daaad1200          LEA R9,[0xf3a4c0]
00e0f716  4d39c8                  CMP R8,R9
00e0f719  7521                    JNZ 0x00e0f73c
00e0f71b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0f71f  488b3a                  MOV RDI,qword ptr [RDX]
00e0f722  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0f726  4889cb                  MOV RBX,RCX
00e0f729  4889c1                  MOV RCX,RAX
00e0f72c  31c0                    XOR EAX,EAX
00e0f72e  e84d9d64ff              CALL 0x00459480
00e0f733  eb87                    JMP 0x00e0f6bc
00e0f735  4c8d0d84ad1200          LEA R9,[0xf3a4c0]
00e0f73c  4889c3                  MOV RBX,RAX
00e0f73f  4889c8                  MOV RAX,RCX
00e0f742  e975ffffff              JMP 0x00e0f6bc
00e0f747  4889c3                  MOV RBX,RAX
00e0f74a  4889c8                  MOV RAX,RCX
00e0f74d  e96affffff              JMP 0x00e0f6bc
00e0f752  488b942488040000        MOV RDX,qword ptr [RSP + 0x488]
00e0f75a  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e0f762  4c8d0577a81100          LEA R8,[0xf29fe0]
00e0f769  4c8b8c2448030000        MOV R9,qword ptr [RSP + 0x348]
00e0f771  4c8d1d88d01700          LEA R11,[0xf8c800]
00e0f778  4889c6                  MOV RSI,RAX
00e0f77b  4889cf                  MOV RDI,RCX
00e0f77e  488b842400040000        MOV RAX,qword ptr [RSP + 0x400]
00e0f786  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e0f78e  e9d2fdffff              JMP 0x00e0f565
00e0f793  4883c610                ADD RSI,0x10
00e0f797  49ffc1                  INC R9
00e0f79a  4c898c2438030000        MOV qword ptr [RSP + 0x338],R9
00e0f7a2  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00e0f7aa  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e0f7b2  4c8b8c2430020000        MOV R9,qword ptr [RSP + 0x230]
00e0f7ba  4c8b8c2438030000        MOV R9,qword ptr [RSP + 0x338]
00e0f7c2  4939c9                  CMP R9,RCX
00e0f7c5  0f8d5c010000            JGE 0x00e0f927
00e0f7cb  488b1e                  MOV RBX,qword ptr [RSI]
00e0f7ce  4885db                  TEST RBX,RBX
00e0f7d1  0f8443010000            JZ 0x00e0f91a
00e0f7d7  4889b42488040000        MOV qword ptr [RSP + 0x488],RSI
00e0f7df  8b7b10                  MOV EDI,dword ptr [RBX + 0x10]
00e0f7e2  488b4608                MOV RAX,qword ptr [RSI + 0x8]
00e0f7e6  81ffb8cd7807            CMP EDI,0x778cdb8
00e0f7ec  0f859f000000            JNZ 0x00e0f891
00e0f7f2  4839d3                  CMP RBX,RDX
00e0f7f5  0f858a000000            JNZ 0x00e0f885
00e0f7fb  488b38                  MOV RDI,qword ptr [RAX]
00e0f7fe  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e0f802  31c0                    XOR EAX,EAX
00e0f804  488b9c2418040000        MOV RBX,qword ptr [RSP + 0x418]
00e0f80c  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e0f814  e8679c64ff              CALL 0x00459480
00e0f819  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e0f821  488d1598ac1200          LEA RDX,[0xf3a4c0]
00e0f828  488bb42488040000        MOV RSI,qword ptr [RSP + 0x488]
00e0f830  488bbc24e8040000        MOV RDI,qword ptr [RSP + 0x4e8]
00e0f838  4c8d05a1a71100          LEA R8,[0xf29fe0]
00e0f83f  4c8b8c2438030000        MOV R9,qword ptr [RSP + 0x338]
00e0f847  4c8b942448020000        MOV R10,qword ptr [RSP + 0x248]
00e0f84f  4c8b9c24e0030000        MOV R11,qword ptr [RSP + 0x3e0]
00e0f857  4c8ba42400040000        MOV R12,qword ptr [RSP + 0x400]
00e0f85f  4c8bac2440020000        MOV R13,qword ptr [RSP + 0x240]
00e0f867  4c8bbc24f8030000        MOV R15,qword ptr [RSP + 0x3f8]
00e0f86f  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00e0f877  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e0f87f  90                      NOP
00e0f880  e90effffff              JMP 0x00e0f793
00e0f885  4c89df                  MOV RDI,R11
00e0f888  4c8d1d71cf1700          LEA R11,[0xf8c800]
00e0f88f  eb71                    JMP 0x00e0f902
00e0f891  81ffa495a138            CMP EDI,0x38a195a4
00e0f897  755f                    JNZ 0x00e0f8f8
00e0f899  4c89df                  MOV RDI,R11
00e0f89c  4c8d1d5dcf1700          LEA R11,[0xf8c800]
00e0f8a3  4c39db                  CMP RBX,R11
00e0f8a6  755a                    JNZ 0x00e0f902
00e0f8a8  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e0f8b0  488d7fe0                LEA RDI,[RDI + -0x20]
00e0f8b4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0f8bd  0f1f00                  NOP dword ptr [RAX]
00e0f8c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0f8c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0f8ca  e8bc4a66ff              CALL 0x0047438b
00e0f8cf  488b6d00                MOV RBP,qword ptr [RBP]
00e0f8d3  4889c3                  MOV RBX,RAX
00e0f8d6  488d8c2420050000        LEA RCX,[RSP + 0x520]
00e0f8de  4c89d8                  MOV RAX,R11
00e0f8e1  e8da4860ff              CALL 0x004141c0
00e0f8e6  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00e0f8ee  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00e0f8f6  eb69                    JMP 0x00e0f961
00e0f8f8  4c89df                  MOV RDI,R11
00e0f8fb  4c8d1dfece1700          LEA R11,[0xf8c800]
00e0f902  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e0f90a  488bbc24e8040000        MOV RDI,qword ptr [RSP + 0x4e8]
00e0f912  4c8b9c24e0030000        MOV R11,qword ptr [RSP + 0x3e0]
00e0f91a  488b9c2460020000        MOV RBX,qword ptr [RSP + 0x260]
00e0f922  e96cfeffff              JMP 0x00e0f793
00e0f927  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e0f92f  e955e1ffff              JMP 0x00e0da89
00e0f934  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00e0f93c  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00e0f944  488d842420050000        LEA RAX,[RSP + 0x520]
00e0f94c  e80f4b60ff              CALL 0x00414460
00e0f951  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00e0f959  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00e0f961  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e0f96a  745d                    JZ 0x00e0f9c9
00e0f96c  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00e0f974  4c8b02                  MOV R8,qword ptr [RDX]
00e0f977  4d85c0                  TEST R8,R8
00e0f97a  7442                    JZ 0x00e0f9be
00e0f97c  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0f984  7526                    JNZ 0x00e0f9ac
00e0f986  4c8d0d33ab1200          LEA R9,[0xf3a4c0]
00e0f98d  4d39c8                  CMP R8,R9
00e0f990  7521                    JNZ 0x00e0f9b3
00e0f992  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0f996  488b3a                  MOV RDI,qword ptr [RDX]
00e0f999  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0f99d  4889cb                  MOV RBX,RCX
00e0f9a0  4889c1                  MOV RCX,RAX
00e0f9a3  31c0                    XOR EAX,EAX
00e0f9a5  e8d69a64ff              CALL 0x00459480
00e0f9aa  eb88                    JMP 0x00e0f934
00e0f9ac  4c8d0d0dab1200          LEA R9,[0xf3a4c0]
00e0f9b3  4889c3                  MOV RBX,RAX
00e0f9b6  4889c8                  MOV RAX,RCX
00e0f9b9  e976ffffff              JMP 0x00e0f934
00e0f9be  4889c3                  MOV RBX,RAX
00e0f9c1  4889c8                  MOV RAX,RCX
00e0f9c4  e96bffffff              JMP 0x00e0f934
00e0f9c9  488d15f0aa1200          LEA RDX,[0xf3a4c0]
00e0f9d0  488bb42488040000        MOV RSI,qword ptr [RSP + 0x488]
00e0f9d8  488bbc24e8040000        MOV RDI,qword ptr [RSP + 0x4e8]
00e0f9e0  4c8d05f9a51100          LEA R8,[0xf29fe0]
00e0f9e7  4c8b8c2438030000        MOV R9,qword ptr [RSP + 0x338]
00e0f9ef  4c8b942448020000        MOV R10,qword ptr [RSP + 0x248]
00e0f9f7  4c8b9c24e0030000        MOV R11,qword ptr [RSP + 0x3e0]
00e0f9ff  4c8ba42400040000        MOV R12,qword ptr [RSP + 0x400]
00e0fa07  4c8bac2440020000        MOV R13,qword ptr [RSP + 0x240]
00e0fa0f  4c8bbc24f8030000        MOV R15,qword ptr [RSP + 0x3f8]
00e0fa17  4889c3                  MOV RBX,RAX
00e0fa1a  48898c2418040000        MOV qword ptr [RSP + 0x418],RCX
00e0fa22  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e0fa2a  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e0fa32  e95cfdffff              JMP 0x00e0f793
00e0fa37  84c0                    TEST AL,AL
00e0fa39  0f8495000000            JZ 0x00e0fad4
00e0fa3f  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0fa44  0f86e10b0000            JBE 0x00e1062b
00e0fa4a  488b13                  MOV RDX,qword ptr [RBX]
00e0fa4d  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0fa51  4d85c0                  TEST R8,R8
00e0fa54  746d                    JZ 0x00e0fac3
00e0fa56  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e0fa5a  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e0fa5e  6690                    NOP
00e0fa60  4181f9b8cd7807          CMP R9D,0x778cdb8
00e0fa67  7439                    JZ 0x00e0faa2
00e0fa69  4181f976de990d          CMP R9D,0xd99de76
00e0fa70  7526                    JNZ 0x00e0fa98
00e0fa72  4c8d0d67a51100          LEA R9,[0xf29fe0]
00e0fa79  4d39c8                  CMP R8,R9
00e0fa7c  754c                    JNZ 0x00e0faca
00e0fa7e  4c8b02                  MOV R8,qword ptr [RDX]
00e0fa81  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0fa85  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e0fa8d  31c0                    XOR EAX,EAX
00e0fa8f  31c9                    XOR ECX,ECX
00e0fa91  31f6                    XOR ESI,ESI
00e0fa93  e98e090000              JMP 0x00e10426
00e0fa98  4c8d0d41a51100          LEA R9,[0xf29fe0]
00e0fa9f  90                      NOP
00e0faa0  eb28                    JMP 0x00e0faca
00e0faa2  488d3517aa1200          LEA RSI,[0xf3a4c0]
00e0faa9  4939f0                  CMP R8,RSI
00e0faac  750c                    JNZ 0x00e0faba
00e0faae  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e0fab2  488b12                  MOV RDX,qword ptr [RDX]
00e0fab5  e93b090000              JMP 0x00e103f5
00e0faba  4c8d0d1fa51100          LEA R9,[0xf29fe0]
00e0fac1  eb07                    JMP 0x00e0faca
00e0fac3  4c8d0d16a51100          LEA R9,[0xf29fe0]
00e0faca  4531c0                  XOR R8D,R8D
00e0facd  31d2                    XOR EDX,EDX
00e0facf  e921090000              JMP 0x00e103f5
00e0fad4  31c0                    XOR EAX,EAX
00e0fad6  84c0                    TEST AL,AL
00e0fad8  0f8476dcffff            JZ 0x00e0d754
00e0fade  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0fae3  0f8602090000            JBE 0x00e103eb
00e0fae9  488b13                  MOV RDX,qword ptr [RBX]
00e0faec  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0faf0  4d85c0                  TEST R8,R8
00e0faf3  746d                    JZ 0x00e0fb62
00e0faf5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e0faf9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e0fafd  0f1f00                  NOP dword ptr [RAX]
00e0fb00  4181f9b8cd7807          CMP R9D,0x778cdb8
00e0fb07  7439                    JZ 0x00e0fb42
00e0fb09  4181f976de990d          CMP R9D,0xd99de76
00e0fb10  7526                    JNZ 0x00e0fb38
00e0fb12  4c8d0dc7a41100          LEA R9,[0xf29fe0]
00e0fb19  4d39c8                  CMP R8,R9
00e0fb1c  754b                    JNZ 0x00e0fb69
00e0fb1e  4c8b02                  MOV R8,qword ptr [RDX]
00e0fb21  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0fb25  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e0fb2d  31c0                    XOR EAX,EAX
00e0fb2f  31c9                    XOR ECX,ECX
00e0fb31  31f6                    XOR ESI,ESI
00e0fb33  e9ab060000              JMP 0x00e101e3
00e0fb38  4c8d0da1a41100          LEA R9,[0xf29fe0]
00e0fb3f  90                      NOP
00e0fb40  eb27                    JMP 0x00e0fb69
00e0fb42  4c8d0d77a91200          LEA R9,[0xf3a4c0]
00e0fb49  4d39c8                  CMP R8,R9
00e0fb4c  7509                    JNZ 0x00e0fb57
00e0fb4e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e0fb52  488b12                  MOV RDX,qword ptr [RDX]
00e0fb55  eb17                    JMP 0x00e0fb6e
00e0fb57  4c8d0d82a41100          LEA R9,[0xf29fe0]
00e0fb5e  6690                    NOP
00e0fb60  eb07                    JMP 0x00e0fb69
00e0fb62  4c8d0d77a41100          LEA R9,[0xf29fe0]
00e0fb69  4531c0                  XOR R8D,R8D
00e0fb6c  31d2                    XOR EDX,EDX
00e0fb6e  4c8b8c2460100000        MOV R9,qword ptr [RSP + 0x1060]
00e0fb76  4d8b91c8000000          MOV R10,qword ptr [R9 + 0xc8]
00e0fb7d  498b81d0000000          MOV RAX,qword ptr [R9 + 0xd0]
00e0fb84  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e0fb88  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e0fb90  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e0fb98  4889d7                  MOV RDI,RDX
00e0fb9b  4c89c6                  MOV RSI,R8
00e0fb9e  6690                    NOP
00e0fba0  41ffd2                  CALL R10
00e0fba3  4885ff                  TEST RDI,RDI
00e0fba6  0f8582000000            JNZ 0x00e0fc2e
00e0fbac  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fbb4  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fbbc  488d0d41972e00          LEA RCX,[0x10f9304]
00e0fbc3  bf0b000000              MOV EDI,0xb
00e0fbc8  e87387f0ff              CALL 0x00d18340
00e0fbcd  4885db                  TEST RBX,RBX
00e0fbd0  7514                    JNZ 0x00e0fbe6
00e0fbd2  488d15e7a81200          LEA RDX,[0xf3a4c0]
00e0fbd9  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e0fbe1  e96edbffff              JMP 0x00e0d754
00e0fbe6  e8350160ff              CALL 0x0040fd20
00e0fbeb  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e0fbf3  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0fbf8  0f86d4050000            JBE 0x00e101d2
00e0fbfe  488b0b                  MOV RCX,qword ptr [RBX]
00e0fc01  488d15b8a81200          LEA RDX,[0xf3a4c0]
00e0fc08  48895110                MOV qword ptr [RCX + 0x10],RDX
00e0fc0c  833dcd99480100          CMP dword ptr [0x022995e0],0x0
00e0fc13  7410                    JZ 0x00e0fc25
00e0fc15  e8a64066ff              CALL 0x00473cc0
00e0fc1a  498903                  MOV qword ptr [R11],RAX
00e0fc1d  488b7118                MOV RSI,qword ptr [RCX + 0x18]
00e0fc21  49897308                MOV qword ptr [R11 + 0x8],RSI
00e0fc25  48894118                MOV qword ptr [RCX + 0x18],RAX
00e0fc29  e926dbffff              JMP 0x00e0d754
00e0fc2e  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fc36  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fc3e  6690                    NOP
00e0fc40  e89b81f0ff              CALL 0x00d17de0
00e0fc45  4885db                  TEST RBX,RBX
00e0fc48  7508                    JNZ 0x00e0fc52
00e0fc4a  31c9                    XOR ECX,ECX
00e0fc4c  31db                    XOR EBX,EBX
00e0fc4e  31c0                    XOR EAX,EAX
00e0fc50  eb60                    JMP 0x00e0fcb2
00e0fc52  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fc5a  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fc62  e87981f0ff              CALL 0x00d17de0
00e0fc67  4889d9                  MOV RCX,RBX
00e0fc6a  4889c3                  MOV RBX,RAX
00e0fc6d  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00e0fc75  e8469d64ff              CALL 0x004599c0
00e0fc7a  e821b771ff              CALL 0x0052b3a0
00e0fc7f  90                      NOP
00e0fc80  84c0                    TEST AL,AL
00e0fc82  7508                    JNZ 0x00e0fc8c
00e0fc84  31c9                    XOR ECX,ECX
00e0fc86  31db                    XOR EBX,EBX
00e0fc88  31c0                    XOR EAX,EAX
00e0fc8a  eb26                    JMP 0x00e0fcb2
00e0fc8c  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fc94  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fc9c  0f1f4000                NOP dword ptr [RAX]
00e0fca0  e83b81f0ff              CALL 0x00d17de0
00e0fca5  4889d9                  MOV RCX,RBX
00e0fca8  4889c3                  MOV RBX,RAX
00e0fcab  31c0                    XOR EAX,EAX
00e0fcad  e80e9d64ff              CALL 0x004599c0
00e0fcb2  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e0fcba  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00e0fcc2  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00e0fcca  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fcd2  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fcda  e8e181f0ff              CALL 0x00d17ec0
00e0fcdf  90                      NOP
00e0fce0  4885db                  TEST RBX,RBX
00e0fce3  7508                    JNZ 0x00e0fced
00e0fce5  31c9                    XOR ECX,ECX
00e0fce7  31db                    XOR EBX,EBX
00e0fce9  31c0                    XOR EAX,EAX
00e0fceb  eb25                    JMP 0x00e0fd12
00e0fced  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fcf5  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fcfd  0f1f00                  NOP dword ptr [RAX]
00e0fd00  e8bb81f0ff              CALL 0x00d17ec0
00e0fd05  4889d9                  MOV RCX,RBX
00e0fd08  4889c3                  MOV RBX,RAX
00e0fd0b  31c0                    XOR EAX,EAX
00e0fd0d  e8ae9c64ff              CALL 0x004599c0
00e0fd12  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00e0fd1a  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e0fd22  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e0fd2a  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fd32  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fd3a  e8a18af0ff              CALL 0x00d187e0
00e0fd3f  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e0fd47  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fd4f  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fd57  e8c479f0ff              CALL 0x00d17720
00e0fd5c  48898424c8040000        MOV qword ptr [RSP + 0x4c8],RAX
00e0fd64  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00e0fd6c  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fd74  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fd7c  0f1f4000                NOP dword ptr [RAX]
00e0fd80  e8db7bf0ff              CALL 0x00d17960
00e0fd85  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e0fd8d  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e0fd95  488d0dfdf72e00          LEA RCX,[0x10ff599]
00e0fd9c  bf11000000              MOV EDI,0x11
00e0fda1  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fda9  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fdb1  e86a930000              CALL 0x00e19120
00e0fdb6  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e0fdbe  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fdc6  488d0d09b12e00          LEA RCX,[0x10faed6]
00e0fdcd  bf0d000000              MOV EDI,0xd
00e0fdd2  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fdda  e841930000              CALL 0x00e19120
00e0fddf  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e0fde7  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fdef  488d0d7b9f2e00          LEA RCX,[0x10f9d71]
00e0fdf6  bf0c000000              MOV EDI,0xc
00e0fdfb  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fe03  e818930000              CALL 0x00e19120
00e0fe08  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e0fe10  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fe18  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fe20  e8bba7f0ff              CALL 0x00d1a5e0
00e0fe25  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e0fe2d  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fe35  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fe3d  0f1f00                  NOP dword ptr [RAX]
00e0fe40  e8dba6f0ff              CALL 0x00d1a520
00e0fe45  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e0fe4d  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e0fe55  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e0fe5d  0f1f00                  NOP dword ptr [RAX]
00e0fe60  e87ba7f0ff              CALL 0x00d1a5e0
00e0fe65  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e0fe6d  4829c1                  SUB RCX,RAX
00e0fe70  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e0fe78  440f11bc2428070000      MOVUPS xmmword ptr [RSP + 0x728],XMM15
00e0fe81  488dbc2430070000        LEA RDI,[RSP + 0x730]
00e0fe89  488d7fe0                LEA RDI,[RDI + -0x20]
00e0fe8d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0fe96  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0fe9f  90                      NOP
00e0fea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0fea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0feaa  e8c54466ff              CALL 0x00474374
00e0feaf  488b6d00                MOV RBP,qword ptr [RBP]
00e0feb3  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e0febb  4889942440070000        MOV qword ptr [RSP + 0x740],RDX
00e0fec3  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e0fecb  4889942448070000        MOV qword ptr [RSP + 0x748],RDX
00e0fed3  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e0fedb  4889942450070000        MOV qword ptr [RSP + 0x750],RDX
00e0fee3  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0feeb  4889942458070000        MOV qword ptr [RSP + 0x758],RDX
00e0fef3  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e0fefb  4889942460070000        MOV qword ptr [RSP + 0x760],RDX
00e0ff03  488d05b6c01400          LEA RAX,[0xf5bfc0]
00e0ff0a  e8712460ff              CALL 0x00412380
00e0ff0f  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00e0ff17  488d0de0702e00          LEA RCX,[0x10f6ffe]
00e0ff1e  488908                  MOV qword ptr [RAX],RCX
00e0ff21  488d3d98a51200          LEA RDI,[0xf3a4c0]
00e0ff28  48897810                MOV qword ptr [RAX + 0x10],RDI
00e0ff2c  488d0d9d40ce00          LEA RCX,[0x1af3fd0]
00e0ff33  48894818                MOV qword ptr [RAX + 0x18],RCX
00e0ff37  4889842428070000        MOV qword ptr [RSP + 0x728],RAX
00e0ff3f  48c784243007000001000000  MOV qword ptr [RSP + 0x730],0x1
00e0ff4b  48c784243807000001000000  MOV qword ptr [RSP + 0x738],0x1
00e0ff57  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e0ff5f  48898c2478070000        MOV qword ptr [RSP + 0x778],RCX
00e0ff67  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e0ff6f  48898c2480070000        MOV qword ptr [RSP + 0x780],RCX
00e0ff77  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e0ff7f  48898c2488070000        MOV qword ptr [RSP + 0x788],RCX
00e0ff87  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e0ff8f  48898c2490070000        MOV qword ptr [RSP + 0x790],RCX
00e0ff97  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e0ff9f  48898c2498070000        MOV qword ptr [RSP + 0x798],RCX
00e0ffa7  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e0ffaf  48898c24a0070000        MOV qword ptr [RSP + 0x7a0],RCX
00e0ffb7  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e0ffbf  48898c24a8070000        MOV qword ptr [RSP + 0x7a8],RCX
00e0ffc7  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e0ffcf  48898c24b0070000        MOV qword ptr [RSP + 0x7b0],RCX
00e0ffd7  488b8c2468040000        MOV RCX,qword ptr [RSP + 0x468]
00e0ffdf  48898c24b8070000        MOV qword ptr [RSP + 0x7b8],RCX
00e0ffe7  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e0ffef  48898c24c0070000        MOV qword ptr [RSP + 0x7c0],RCX
00e0fff7  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e0ffff  48898c24c8070000        MOV qword ptr [RSP + 0x7c8],RCX
00e10007  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e1000f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e10016  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e1001e  488d1d22692e00          LEA RBX,[0x10f6947]
00e10025  488d35a43fce00          LEA RSI,[0x1af3fd0]
00e1002c  b909000000              MOV ECX,0x9
00e10031  ffd2                    CALL RDX
00e10033  488d0526e82600          LEA RAX,[0x107e860]
00e1003a  488d9c2428070000        LEA RBX,[RSP + 0x728]
00e10042  e879fa5fff              CALL 0x0040fac0
00e10047  4889c3                  MOV RBX,RAX
00e1004a  488d050fe82600          LEA RAX,[0x107e860]
00e10051  e80a1c71ff              CALL 0x00521c60
00e10056  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00e1005e  48898424d8030000        MOV qword ptr [RSP + 0x3d8],RAX
00e10066  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e1006e  4889c2                  MOV RDX,RAX
00e10071  31c0                    XOR EAX,EAX
00e10073  4889de                  MOV RSI,RBX
00e10076  4889d3                  MOV RBX,RDX
00e10079  4889f1                  MOV RCX,RSI
00e1007c  0f1f4000                NOP dword ptr [RAX]
00e10080  e87b9764ff              CALL 0x00459800
00e10085  e896fc5fff              CALL 0x0040fd20
00e1008a  488b8c2468100000        MOV RCX,qword ptr [RSP + 0x1068]
00e10092  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e10099  488d1d875a2e00          LEA RBX,[0x10f5b27]
00e100a0  488d3d19a41200          LEA RDI,[0xf3a4c0]
00e100a7  4889c6                  MOV RSI,RAX
00e100aa  488b842470100000        MOV RAX,qword ptr [RSP + 0x1070]
00e100b2  b908000000              MOV ECX,0x8
00e100b7  ffd2                    CALL RDX
00e100b9  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e100c1  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e100c9  e892b8f0ff              CALL 0x00d1b960
00e100ce  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e100d6  488b9c2468100000        MOV RBX,qword ptr [RSP + 0x1068]
00e100de  488b8c2470100000        MOV RCX,qword ptr [RSP + 0x1070]
00e100e6  488b842460100000        MOV RAX,qword ptr [RSP + 0x1060]
00e100ee  e88d920000              CALL 0x00e19380
00e100f3  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e100fc  0f1f4000                NOP dword ptr [RAX]
00e10100  e81bfc5fff              CALL 0x0040fd20
00e10105  488d0db4a31200          LEA RCX,[0xf3a4c0]
00e1010c  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e10114  48898424f8040000        MOV qword ptr [RSP + 0x4f8],RAX
00e1011c  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e10124  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e1012c  bf01000000              MOV EDI,0x1
00e10131  4889f9                  MOV RCX,RDI
00e10134  e80748ccff              CALL 0x00ad4940
00e10139  488b842468100000        MOV RAX,qword ptr [RSP + 0x1068]
00e10141  488b9c2470100000        MOV RBX,qword ptr [RSP + 0x1070]
00e10149  e812b8f0ff              CALL 0x00d1b960
00e1014e  440f11bc2400050000      MOVUPS xmmword ptr [RSP + 0x500],XMM15
00e10157  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00e10160  488d0d59a31200          LEA RCX,[0xf3a4c0]
00e10167  48898c2400050000        MOV qword ptr [RSP + 0x500],RCX
00e1016f  488d154a3ece00          LEA RDX,[0x1af3fc0]
00e10176  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e1017e  48898c2410050000        MOV qword ptr [RSP + 0x510],RCX
00e10186  488d0d433ece00          LEA RCX,[0x1af3fd0]
00e1018d  48898c2418050000        MOV qword ptr [RSP + 0x518],RCX
00e10195  488d9c2400050000        LEA RBX,[RSP + 0x500]
00e1019d  b902000000              MOV ECX,0x2
00e101a2  4889cf                  MOV RDI,RCX
00e101a5  e89647ccff              CALL 0x00ad4940
00e101aa  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e101b2  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00e101ba  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e101c2  31ff                    XOR EDI,EDI
00e101c4  31f6                    XOR ESI,ESI
00e101c6  4531c0                  XOR R8D,R8D
00e101c9  4881c4f80e0000          ADD RSP,0xef8
00e101d0  5d                      POP RBP
00e101d1  c3                      RET
00e101d2  31c0                    XOR EAX,EAX
00e101d4  4889c1                  MOV RCX,RAX
00e101d7  e8843e66ff              CALL 0x00474060
00e101dc  4983c010                ADD R8,0x10
00e101e0  48ffc0                  INC RAX
00e101e3  4839d0                  CMP RAX,RDX
00e101e6  0f8d25010000            JGE 0x00e10311
00e101ec  4d8b10                  MOV R10,qword ptr [R8]
00e101ef  4d85d2                  TEST R10,R10
00e101f2  0f840d010000            JZ 0x00e10305
00e101f8  4c898424d0040000        MOV qword ptr [RSP + 0x4d0],R8
00e10200  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e10208  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1020c  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e10210  4181fbb8cd7807          CMP R11D,0x778cdb8
00e10217  756c                    JNZ 0x00e10285
00e10219  4c8d1da0a21200          LEA R11,[0xf3a4c0]
00e10220  4d39da                  CMP R10,R11
00e10223  754f                    JNZ 0x00e10274
00e10225  498b3c24                MOV RDI,qword ptr [R12]
00e10229  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e1022e  31c0                    XOR EAX,EAX
00e10230  4889f3                  MOV RBX,RSI
00e10233  4889d6                  MOV RSI,RDX
00e10236  e8459264ff              CALL 0x00459480
00e1023b  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e10243  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e1024b  4c8d0d8e9d1100          LEA R9,[0xf29fe0]
00e10252  4c8d1da7c51700          LEA R11,[0xf8c800]
00e10259  4889d9                  MOV RCX,RBX
00e1025c  4889c6                  MOV RSI,RAX
00e1025f  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e10267  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e1026f  e968ffffff              JMP 0x00e101dc
00e10274  4c8d1d85c51700          LEA R11,[0xf8c800]
00e1027b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e10280  e957ffffff              JMP 0x00e101dc
00e10285  4181fba495a138          CMP R11D,0x38a195a4
00e1028c  756a                    JNZ 0x00e102f8
00e1028e  4c8d1d6bc51700          LEA R11,[0xf8c800]
00e10295  4d39da                  CMP R10,R11
00e10298  0f853effffff            JNZ 0x00e101dc
00e1029e  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e102a6  4889b42420040000        MOV qword ptr [RSP + 0x420],RSI
00e102ae  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e102b6  488d7fe0                LEA RDI,[RDI + -0x20]
00e102ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e102c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e102c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e102ca  e8bc4066ff              CALL 0x0047438b
00e102cf  488b6d00                MOV RBP,qword ptr [RBP]
00e102d3  4c89d8                  MOV RAX,R11
00e102d6  4c89e3                  MOV RBX,R12
00e102d9  488d8c2420050000        LEA RCX,[RSP + 0x520]
00e102e1  e8da3e60ff              CALL 0x004141c0
00e102e6  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e102ee  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e102f6  eb51                    JMP 0x00e10349
00e102f8  4c8d1d01c51700          LEA R11,[0xf8c800]
00e102ff  90                      NOP
00e10300  e9d7feffff              JMP 0x00e101dc
00e10305  4c8d1df4c41700          LEA R11,[0xf8c800]
00e1030c  e9cbfeffff              JMP 0x00e101dc
00e10311  4989c8                  MOV R8,RCX
00e10314  4889f2                  MOV RDX,RSI
00e10317  e952f8ffff              JMP 0x00e0fb6e
00e1031c  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e10324  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e1032c  488d842420050000        LEA RAX,[RSP + 0x520]
00e10334  e8274160ff              CALL 0x00414460
00e10339  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e10341  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e10349  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e10352  745e                    JZ 0x00e103b2
00e10354  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00e1035c  4c8b02                  MOV R8,qword ptr [RDX]
00e1035f  90                      NOP
00e10360  4d85c0                  TEST R8,R8
00e10363  7442                    JZ 0x00e103a7
00e10365  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1036d  7526                    JNZ 0x00e10395
00e1036f  4c8d0d4aa11200          LEA R9,[0xf3a4c0]
00e10376  4d39c8                  CMP R8,R9
00e10379  7521                    JNZ 0x00e1039c
00e1037b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1037f  488b3a                  MOV RDI,qword ptr [RDX]
00e10382  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e10386  4889cb                  MOV RBX,RCX
00e10389  4889c1                  MOV RCX,RAX
00e1038c  31c0                    XOR EAX,EAX
00e1038e  e8ed9064ff              CALL 0x00459480
00e10393  eb87                    JMP 0x00e1031c
00e10395  4c8d0d24a11200          LEA R9,[0xf3a4c0]
00e1039c  4889c3                  MOV RBX,RAX
00e1039f  4889c8                  MOV RAX,RCX
00e103a2  e975ffffff              JMP 0x00e1031c
00e103a7  4889c3                  MOV RBX,RAX
00e103aa  4889c8                  MOV RAX,RCX
00e103ad  e96affffff              JMP 0x00e1031c
00e103b2  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e103ba  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e103c2  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e103ca  4c8d0d0f9c1100          LEA R9,[0xf29fe0]
00e103d1  4c8d1d28c41700          LEA R11,[0xf8c800]
00e103d8  4889ce                  MOV RSI,RCX
00e103db  4889c1                  MOV RCX,RAX
00e103de  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e103e6  e9f1fdffff              JMP 0x00e101dc
00e103eb  31c0                    XOR EAX,EAX
00e103ed  4889c1                  MOV RCX,RAX
00e103f0  e86b3c66ff              CALL 0x00474060
00e103f5  4889d0                  MOV RAX,RDX
00e103f8  4c89c3                  MOV RBX,R8
00e103fb  488d0d0c8d2d00          LEA RCX,[0x10e910e]
00e10402  bf02000000              MOV EDI,0x2
00e10407  e8f44d70ff              CALL 0x00515200
00e1040c  4885c0                  TEST RAX,RAX
00e1040f  0f9dc0                  SETGE AL
00e10412  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e1041a  e9b7f6ffff              JMP 0x00e0fad6
00e1041f  4983c010                ADD R8,0x10
00e10423  48ffc0                  INC RAX
00e10426  4839d0                  CMP RAX,RDX
00e10429  0f8d22010000            JGE 0x00e10551
00e1042f  4d8b10                  MOV R10,qword ptr [R8]
00e10432  4d85d2                  TEST R10,R10
00e10435  0f840a010000            JZ 0x00e10545
00e1043b  4c898424d0040000        MOV qword ptr [RSP + 0x4d0],R8
00e10443  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e1044b  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1044f  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e10453  4181fbb8cd7807          CMP R11D,0x778cdb8
00e1045a  7569                    JNZ 0x00e104c5
00e1045c  4c8d1d5da01200          LEA R11,[0xf3a4c0]
00e10463  4d39da                  CMP R10,R11
00e10466  754f                    JNZ 0x00e104b7
00e10468  498b3c24                MOV RDI,qword ptr [R12]
00e1046c  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e10471  31c0                    XOR EAX,EAX
00e10473  4889f3                  MOV RBX,RSI
00e10476  4889d6                  MOV RSI,RDX
00e10479  e8029064ff              CALL 0x00459480
00e1047e  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e10486  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e1048e  4c8d0d4b9b1100          LEA R9,[0xf29fe0]
00e10495  4c8d1d64c31700          LEA R11,[0xf8c800]
00e1049c  4889d9                  MOV RCX,RBX
00e1049f  4889c6                  MOV RSI,RAX
00e104a2  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e104aa  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e104b2  e968ffffff              JMP 0x00e1041f
00e104b7  4c8d1d42c31700          LEA R11,[0xf8c800]
00e104be  6690                    NOP
00e104c0  e95affffff              JMP 0x00e1041f
00e104c5  4181fba495a138          CMP R11D,0x38a195a4
00e104cc  756a                    JNZ 0x00e10538
00e104ce  4c8d1d2bc31700          LEA R11,[0xf8c800]
00e104d5  4d39da                  CMP R10,R11
00e104d8  0f8541ffffff            JNZ 0x00e1041f
00e104de  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e104e6  4889b42428040000        MOV qword ptr [RSP + 0x428],RSI
00e104ee  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e104f6  488d7fe0                LEA RDI,[RDI + -0x20]
00e104fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e10500  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e10505  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1050a  e87c3e66ff              CALL 0x0047438b
00e1050f  488b6d00                MOV RBP,qword ptr [RBP]
00e10513  4c89d8                  MOV RAX,R11
00e10516  4c89e3                  MOV RBX,R12
00e10519  488d8c2420050000        LEA RCX,[RSP + 0x520]
00e10521  e89a3c60ff              CALL 0x004141c0
00e10526  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e1052e  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e10536  eb51                    JMP 0x00e10589
00e10538  4c8d1dc1c21700          LEA R11,[0xf8c800]
00e1053f  90                      NOP
00e10540  e9dafeffff              JMP 0x00e1041f
00e10545  4c8d1db4c21700          LEA R11,[0xf8c800]
00e1054c  e9cefeffff              JMP 0x00e1041f
00e10551  4989c8                  MOV R8,RCX
00e10554  4889f2                  MOV RDX,RSI
00e10557  e999feffff              JMP 0x00e103f5
00e1055c  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e10564  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e1056c  488d842420050000        LEA RAX,[RSP + 0x520]
00e10574  e8e73e60ff              CALL 0x00414460
00e10579  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e10581  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e10589  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e10592  745e                    JZ 0x00e105f2
00e10594  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00e1059c  4c8b02                  MOV R8,qword ptr [RDX]
00e1059f  90                      NOP
00e105a0  4d85c0                  TEST R8,R8
00e105a3  7442                    JZ 0x00e105e7
00e105a5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e105ad  7526                    JNZ 0x00e105d5
00e105af  4c8d0d0a9f1200          LEA R9,[0xf3a4c0]
00e105b6  4d39c8                  CMP R8,R9
00e105b9  7521                    JNZ 0x00e105dc
00e105bb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e105bf  488b3a                  MOV RDI,qword ptr [RDX]
00e105c2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e105c6  4889cb                  MOV RBX,RCX
00e105c9  4889c1                  MOV RCX,RAX
00e105cc  31c0                    XOR EAX,EAX
00e105ce  e8ad8e64ff              CALL 0x00459480
00e105d3  eb87                    JMP 0x00e1055c
00e105d5  4c8d0de49e1200          LEA R9,[0xf3a4c0]
00e105dc  4889c3                  MOV RBX,RAX
00e105df  4889c8                  MOV RAX,RCX
00e105e2  e975ffffff              JMP 0x00e1055c
00e105e7  4889c3                  MOV RBX,RAX
00e105ea  4889c8                  MOV RAX,RCX
00e105ed  e96affffff              JMP 0x00e1055c
00e105f2  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e105fa  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e10602  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e1060a  4c8d0dcf991100          LEA R9,[0xf29fe0]
00e10611  4c8d1de8c11700          LEA R11,[0xf8c800]
00e10618  4889ce                  MOV RSI,RCX
00e1061b  4889c1                  MOV RCX,RAX
00e1061e  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e10626  e9f4fdffff              JMP 0x00e1041f
00e1062b  31c0                    XOR EAX,EAX
00e1062d  4889c1                  MOV RCX,RAX
00e10630  e82b3a66ff              CALL 0x00474060
00e10635  4889d0                  MOV RAX,RDX
00e10638  4c89c3                  MOV RBX,R8
00e1063b  488d0dca8a2d00          LEA RCX,[0x10e910c]
00e10642  bf02000000              MOV EDI,0x2
00e10647  e8b44b70ff              CALL 0x00515200
00e1064c  4885c0                  TEST RAX,RAX
00e1064f  0f9dc0                  SETGE AL
00e10652  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e1065a  e9d8f3ffff              JMP 0x00e0fa37
00e1065f  4983c010                ADD R8,0x10
00e10663  48ffc0                  INC RAX
00e10666  4839d0                  CMP RAX,RDX
00e10669  0f8d22010000            JGE 0x00e10791
00e1066f  4d8b10                  MOV R10,qword ptr [R8]
00e10672  4d85d2                  TEST R10,R10
00e10675  0f840a010000            JZ 0x00e10785
00e1067b  4c898424d0040000        MOV qword ptr [RSP + 0x4d0],R8
00e10683  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e1068b  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1068f  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e10693  4181fbb8cd7807          CMP R11D,0x778cdb8
00e1069a  7569                    JNZ 0x00e10705
00e1069c  4c8d1d1d9e1200          LEA R11,[0xf3a4c0]
00e106a3  4d39da                  CMP R10,R11
00e106a6  754f                    JNZ 0x00e106f7
00e106a8  498b3c24                MOV RDI,qword ptr [R12]
00e106ac  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e106b1  31c0                    XOR EAX,EAX
00e106b3  4889f3                  MOV RBX,RSI
00e106b6  4889d6                  MOV RSI,RDX
00e106b9  e8c28d64ff              CALL 0x00459480
00e106be  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e106c6  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e106ce  4c8d0d0b991100          LEA R9,[0xf29fe0]
00e106d5  4c8d1d24c11700          LEA R11,[0xf8c800]
00e106dc  4889d9                  MOV RCX,RBX
00e106df  4889c6                  MOV RSI,RAX
00e106e2  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e106ea  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e106f2  e968ffffff              JMP 0x00e1065f
00e106f7  4c8d1d02c11700          LEA R11,[0xf8c800]
00e106fe  6690                    NOP
00e10700  e95affffff              JMP 0x00e1065f
00e10705  4181fba495a138          CMP R11D,0x38a195a4
00e1070c  756a                    JNZ 0x00e10778
00e1070e  4c8d1debc01700          LEA R11,[0xf8c800]
00e10715  4d39da                  CMP R10,R11
00e10718  0f8541ffffff            JNZ 0x00e1065f
00e1071e  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e10726  4889b42430040000        MOV qword ptr [RSP + 0x430],RSI
00e1072e  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e10736  488d7fe0                LEA RDI,[RDI + -0x20]
00e1073a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e10740  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e10745  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1074a  e83c3c66ff              CALL 0x0047438b
00e1074f  488b6d00                MOV RBP,qword ptr [RBP]
00e10753  4c89d8                  MOV RAX,R11
00e10756  4c89e3                  MOV RBX,R12
00e10759  488d8c2420050000        LEA RCX,[RSP + 0x520]
00e10761  e85a3a60ff              CALL 0x004141c0
00e10766  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00e1076e  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e10776  eb51                    JMP 0x00e107c9
00e10778  4c8d1d81c01700          LEA R11,[0xf8c800]
00e1077f  90                      NOP
00e10780  e9dafeffff              JMP 0x00e1065f
00e10785  4c8d1d74c01700          LEA R11,[0xf8c800]
00e1078c  e9cefeffff              JMP 0x00e1065f
00e10791  4989c8                  MOV R8,RCX
00e10794  4889f2                  MOV RDX,RSI
00e10797  e999feffff              JMP 0x00e10635
00e1079c  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e107a4  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e107ac  488d842420050000        LEA RAX,[RSP + 0x520]
00e107b4  e8a73c60ff              CALL 0x00414460
00e107b9  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e107c1  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e107c9  4883bc242005000000      CMP qword ptr [RSP + 0x520],0x0
00e107d2  745e                    JZ 0x00e10832
00e107d4  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00e107dc  4c8b02                  MOV R8,qword ptr [RDX]
00e107df  90                      NOP
00e107e0  4d85c0                  TEST R8,R8
00e107e3  7442                    JZ 0x00e10827
00e107e5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e107ed  7526                    JNZ 0x00e10815
00e107ef  4c8d0dca9c1200          LEA R9,[0xf3a4c0]
00e107f6  4d39c8                  CMP R8,R9
00e107f9  7521                    JNZ 0x00e1081c
00e107fb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e107ff  488b3a                  MOV RDI,qword ptr [RDX]
00e10802  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e10806  4889cb                  MOV RBX,RCX
00e10809  4889c1                  MOV RCX,RAX
00e1080c  31c0                    XOR EAX,EAX
00e1080e  e86d8c64ff              CALL 0x00459480
00e10813  eb87                    JMP 0x00e1079c
00e10815  4c8d0da49c1200          LEA R9,[0xf3a4c0]
00e1081c  4889c3                  MOV RBX,RAX
00e1081f  4889c8                  MOV RAX,RCX
00e10822  e975ffffff              JMP 0x00e1079c
00e10827  4889c3                  MOV RBX,RAX
00e1082a  4889c8                  MOV RAX,RCX
00e1082d  e96affffff              JMP 0x00e1079c
00e10832  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e1083a  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e10842  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e1084a  4c8d0d8f971100          LEA R9,[0xf29fe0]
00e10851  4c8d1da8bf1700          LEA R11,[0xf8c800]
00e10858  4889ce                  MOV RSI,RCX
00e1085b  4889c1                  MOV RCX,RAX
00e1085e  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e10866  e9f4fdffff              JMP 0x00e1065f
00e1086b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e10873  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e1087b  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e10883  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e1088b  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e10893  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e1089b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e108a0  e83b1566ff              CALL 0x00471de0
00e108a5  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e108ad  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e108b5  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e108bd  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e108c5  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e108cd  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00e108d5  e966ccffff              JMP 0x00e0d540
