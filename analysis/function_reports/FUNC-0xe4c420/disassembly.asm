// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesDoodle
// function_id: FUNC-0xe4c420
// entry: 0xe4c420  body_end(excl): 0xe4c481
// instructions: 26

00e4c420  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4c424  764a                    JBE 0x00e4c470
00e4c426  55                      PUSH RBP
00e4c427  4889e5                  MOV RBP,RSP
00e4c42a  4883ec10                SUB RSP,0x10
00e4c42e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4c433  488d05a6c21800          LEA RAX,[0xfd86e0]
00e4c43a  e8415f5cff              CALL 0x00412380
00e4c43f  488d0d5a000000          LEA RCX,[0xe4c4a0]
00e4c446  488908                  MOV qword ptr [RAX],RCX
00e4c449  833d90d1440100          CMP dword ptr [0x022995e0],0x0
00e4c450  7507                    JNZ 0x00e4c459
00e4c452  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4c457  eb0d                    JMP 0x00e4c466
00e4c459  e8427862ff              CALL 0x00473ca0
00e4c45e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4c463  49890b                  MOV qword ptr [R11],RCX
00e4c466  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4c46a  4883c410                ADD RSP,0x10
00e4c46e  5d                      POP RBP
00e4c46f  c3                      RET
00e4c470  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4c475  e8665962ff              CALL 0x00471de0
00e4c47a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4c47f  90                      NOP
00e4c480  eb9e                    JMP 0x00e4c420
