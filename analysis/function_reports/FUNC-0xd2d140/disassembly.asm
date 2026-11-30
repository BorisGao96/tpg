// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext
// function_id: FUNC-0xd2d140
// entry: 0xd2d140  body_end(excl): 0xd2d239
// instructions: 54

00d2d140  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2d144  0f86aa000000            JBE 0x00d2d1f4
00d2d14a  55                      PUSH RBP
00d2d14b  4889e5                  MOV RBP,RSP
00d2d14e  4883ec58                SUB RSP,0x58
00d2d152  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d2d157  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d2d15c  4889bc2480000000        MOV qword ptr [RSP + 0x80],RDI
00d2d164  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00d2d16a  440f117c2428            MOVUPS xmmword ptr [RSP + 0x28],XMM15
00d2d170  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00d2d176  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00d2d17c  488d15bd000000          LEA RDX,[0xd2d240]
00d2d183  4889542420              MOV qword ptr [RSP + 0x20],RDX
00d2d188  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d2d18d  4889742438              MOV qword ptr [RSP + 0x38],RSI
00d2d192  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00d2d197  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d2d19c  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d2d1a1  4c89442450              MOV qword ptr [RSP + 0x50],R8
00d2d1a6  488b5818                MOV RBX,qword ptr [RAX + 0x18]
00d2d1aa  4885db                  TEST RBX,RBX
00d2d1ad  7418                    JZ 0x00d2d1c7
00d2d1af  488b4820                MOV RCX,qword ptr [RAX + 0x20]
00d2d1b3  488b7848                MOV RDI,qword ptr [RAX + 0x48]
00d2d1b7  488d442420              LEA RAX,[RSP + 0x20]
00d2d1bc  0f1f4000                NOP dword ptr [RAX]
00d2d1c0  e89bf7ffff              CALL 0x00d2c960
00d2d1c5  eb27                    JMP 0x00d2d1ee
00d2d1c7  4889442468              MOV qword ptr [RSP + 0x68],RAX
00d2d1cc  e82ff1ffff              CALL 0x00d2c300
00d2d1d1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d2d1d6  488b7948                MOV RDI,qword ptr [RCX + 0x48]
00d2d1da  488d1ddfe5dc00          LEA RBX,[0x1afb7c0]
00d2d1e1  4889c1                  MOV RCX,RAX
00d2d1e4  488d442420              LEA RAX,[RSP + 0x20]
00d2d1e9  e872f7ffff              CALL 0x00d2c960
00d2d1ee  4883c458                ADD RSP,0x58
00d2d1f2  5d                      POP RBP
00d2d1f3  c3                      RET
00d2d1f4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2d1f9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2d1fe  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2d203  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2d208  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d2d20d  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d2d212  e8c94b74ff              CALL 0x00471de0
00d2d217  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2d21c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2d221  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2d226  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2d22b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d2d230  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d2d235  e906ffffff              JMP 0x00d2d140
