// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations
// function_id: FUNC-0xe486c0
// entry: 0xe486c0  body_end(excl): 0xe48721
// instructions: 26

00e486c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e486c4  764a                    JBE 0x00e48710
00e486c6  55                      PUSH RBP
00e486c7  4889e5                  MOV RBP,RSP
00e486ca  4883ec10                SUB RSP,0x10
00e486ce  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e486d3  488d0506001900          LEA RAX,[0xfd86e0]
00e486da  e8a19c5cff              CALL 0x00412380
00e486df  488d0d5a000000          LEA RCX,[0xe48740]
00e486e6  488908                  MOV qword ptr [RAX],RCX
00e486e9  833df00e450100          CMP dword ptr [0x022995e0],0x0
00e486f0  7507                    JNZ 0x00e486f9
00e486f2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e486f7  eb0d                    JMP 0x00e48706
00e486f9  e8a2b562ff              CALL 0x00473ca0
00e486fe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e48703  49890b                  MOV qword ptr [R11],RCX
00e48706  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4870a  4883c410                ADD RSP,0x10
00e4870e  5d                      POP RBP
00e4870f  c3                      RET
00e48710  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e48715  e8c69662ff              CALL 0x00471de0
00e4871a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4871f  90                      NOP
00e48720  eb9e                    JMP 0x00e486c0
