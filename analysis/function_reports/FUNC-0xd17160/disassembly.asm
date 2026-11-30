// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/config::app/internal/pkg/config.GetCnf
// function_id: FUNC-0xd17160
// entry: 0xd17160  body_end(excl): 0xd174aa
// instructions: 180

00d17160  4c8da42490fdffff        LEA R12,[RSP + -0x270]
00d17168  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1716c  0f862f030000            JBE 0x00d174a1
00d17172  55                      PUSH RBP
00d17173  4889e5                  MOV RBP,RSP
00d17176  4881ece8020000          SUB RSP,0x2e8
00d1717d  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00d17185  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1718a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1718f  e864d175ff              CALL 0x004742f8
00d17194  488b6d00                MOV RBP,qword ptr [RBP]
00d17198  488d05415d3b00          LEA RAX,[0x10ccee0]
00d1719f  90                      NOP
00d171a0  e8dbb16fff              CALL 0x00412380
00d171a5  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d171aa  488b354fa55401          MOV RSI,qword ptr [0x02261700]
00d171b1  8406                    TEST byte ptr [RSI],AL
00d171b3  488dbc2488000000        LEA RDI,[RSP + 0x88]
00d171bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d171c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d171c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d171ca  e85dd375ff              CALL 0x0047452c
00d171cf  488b6d00                MOV RBP,qword ptr [RBP]
00d171d3  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00d171db  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00d171e3  4889c8                  MOV RAX,RCX
00d171e6  e835f37dff              CALL 0x004f6520
00d171eb  4885ff                  TEST RDI,RDI
00d171ee  0f8432010000            JZ 0x00d17326
00d171f4  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00d171f9  4889742450              MOV qword ptr [RSP + 0x50],RSI
00d171fe  6690                    NOP
00d17200  e87ba3dbff              CALL 0x00ad1580
00d17205  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00d1720b  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00d17211  488d0da8322200          LEA RCX,[0xf3a4c0]
00d17218  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d1721d  488d0d5ccbdd00          LEA RCX,[0x1af3d80]
00d17224  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d17229  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d1722e  4885c9                  TEST RCX,RCX
00d17231  7406                    JZ 0x00d17239
00d17233  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00d17237  eb03                    JMP 0x00d1723c
00d17239  4889cf                  MOV RDI,RCX
00d1723c  48897c2478              MOV qword ptr [RSP + 0x78],RDI
00d17241  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d17246  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d1724e  488d5c2468              LEA RBX,[RSP + 0x68]
00d17253  b902000000              MOV ECX,0x2
00d17258  4889cf                  MOV RDI,RCX
00d1725b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d17260  e8dbd7dbff              CALL 0x00ad4a40
00d17265  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d1726a  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d1726e  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d17273  ffd2                    CALL RDX
00d17275  b914000000              MOV ECX,0x14
00d1727a  4889c7                  MOV RDI,RAX
00d1727d  4889de                  MOV RSI,RBX
00d17280  31c0                    XOR EAX,EAX
00d17282  488d1defc93e00          LEA RBX,[0x1103c78]
00d17289  e8f22174ff              CALL 0x00459480
00d1728e  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17293  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d17298  e8830fd4ff              CALL 0x00a58220
00d1729d  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d172a2  488d05d7e82e00          LEA RAX,[0x1005b80]
00d172a9  e8d2b06fff              CALL 0x00412380
00d172ae  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d172b3  48895008                MOV qword ptr [RAX + 0x8],RDX
00d172b7  833d2223580100          CMP dword ptr [0x022995e0],0x0
00d172be  6690                    NOP
00d172c0  750c                    JNZ 0x00d172ce
00d172c2  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d172c7  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d172cc  eb16                    JMP 0x00d172e4
00d172ce  e8edc975ff              CALL 0x00473cc0
00d172d3  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d172d8  49890b                  MOV qword ptr [R11],RCX
00d172db  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d172e0  49895308                MOV qword ptr [R11 + 0x8],RDX
00d172e4  488908                  MOV qword ptr [RAX],RCX
00d172e7  48895010                MOV qword ptr [RAX + 0x10],RDX
00d172eb  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00d172f3  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d172f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d17300  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d17305  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1730a  e871d275ff              CALL 0x00474580
00d1730f  488b6d00                MOV RBP,qword ptr [RBP]
00d17313  4889c3                  MOV RBX,RAX
00d17316  488d0503f2dd00          LEA RAX,[0x1af6520]
00d1731d  4881c4e8020000          ADD RSP,0x2e8
00d17324  5d                      POP RBP
00d17325  c3                      RET
00d17326  488d3df3581f00          LEA RDI,[0xf0cc20]
00d1732d  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d17332  e8c94080ff              CALL 0x0051b400
00d17337  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d17340  4885c0                  TEST RAX,RAX
00d17343  0f8421010000            JZ 0x00d1746a
00d17349  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d1734e  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d17353  e828a2dbff              CALL 0x00ad1580
00d17358  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00d1735e  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00d17364  488d0d55312200          LEA RCX,[0xf3a4c0]
00d1736b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d17370  488d0d09cadd00          LEA RCX,[0x1af3d80]
00d17377  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d1737c  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d17381  4885c9                  TEST RCX,RCX
00d17384  7406                    JZ 0x00d1738c
00d17386  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d1738a  eb03                    JMP 0x00d1738f
00d1738c  4889ca                  MOV RDX,RCX
00d1738f  4889542478              MOV qword ptr [RSP + 0x78],RDX
00d17394  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d17399  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d173a1  488d5c2468              LEA RBX,[RSP + 0x68]
00d173a6  b902000000              MOV ECX,0x2
00d173ab  4889cf                  MOV RDI,RCX
00d173ae  e88dd6dbff              CALL 0x00ad4a40
00d173b3  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d173b8  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d173bc  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d173c1  ffd2                    CALL RDX
00d173c3  b91e000000              MOV ECX,0x1e
00d173c8  4889c7                  MOV RDI,RAX
00d173cb  4889de                  MOV RSI,RBX
00d173ce  31c0                    XOR EAX,EAX
00d173d0  488d1d98a03f00          LEA RBX,[0x111146f]
00d173d7  e8a42074ff              CALL 0x00459480
00d173dc  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d173e1  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d173e6  e8350ed4ff              CALL 0x00a58220
00d173eb  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d173f0  488d0589e72e00          LEA RAX,[0x1005b80]
00d173f7  e884af6fff              CALL 0x00412380
00d173fc  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17401  48895008                MOV qword ptr [RAX + 0x8],RDX
00d17405  833dd421580100          CMP dword ptr [0x022995e0],0x0
00d1740c  750c                    JNZ 0x00d1741a
00d1740e  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d17413  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d17418  eb16                    JMP 0x00d17430
00d1741a  e8a1c875ff              CALL 0x00473cc0
00d1741f  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d17424  49890b                  MOV qword ptr [R11],RCX
00d17427  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d1742c  49895308                MOV qword ptr [R11 + 0x8],RDX
00d17430  488908                  MOV qword ptr [RAX],RCX
00d17433  48895010                MOV qword ptr [RAX + 0x10],RDX
00d17437  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00d1743f  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d17444  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d17449  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1744e  e82dd175ff              CALL 0x00474580
00d17453  488b6d00                MOV RBP,qword ptr [RBP]
00d17457  4889c3                  MOV RBX,RAX
00d1745a  488d05bff0dd00          LEA RAX,[0x1af6520]
00d17461  4881c4e8020000          ADD RSP,0x2e8
00d17468  5d                      POP RBP
00d17469  c3                      RET
00d1746a  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00d17472  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d17477  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d17480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d17485  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1748a  e8f1d075ff              CALL 0x00474580
00d1748f  488b6d00                MOV RBP,qword ptr [RBP]
00d17493  31c0                    XOR EAX,EAX
00d17495  31db                    XOR EBX,EBX
00d17497  4881c4e8020000          ADD RSP,0x2e8
00d1749e  5d                      POP RBP
00d1749f  90                      NOP
00d174a0  c3                      RET
00d174a1  e83aa975ff              CALL 0x00471de0
00d174a6  e9b5fcffff              JMP 0x00d17160
