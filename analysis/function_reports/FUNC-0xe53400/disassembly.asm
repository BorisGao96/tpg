// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForModerations
// function_id: FUNC-0xe53400
// entry: 0xe53400  body_end(excl): 0xe53461
// instructions: 26

00e53400  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e53404  764a                    JBE 0x00e53450
00e53406  55                      PUSH RBP
00e53407  4889e5                  MOV RBP,RSP
00e5340a  4883ec10                SUB RSP,0x10
00e5340e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e53413  488d05c6521800          LEA RAX,[0xfd86e0]
00e5341a  e861ef5bff              CALL 0x00412380
00e5341f  488d0d5a000000          LEA RCX,[0xe53480]
00e53426  488908                  MOV qword ptr [RAX],RCX
00e53429  833db061440100          CMP dword ptr [0x022995e0],0x0
00e53430  7507                    JNZ 0x00e53439
00e53432  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e53437  eb0d                    JMP 0x00e53446
00e53439  e8620862ff              CALL 0x00473ca0
00e5343e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e53443  49890b                  MOV qword ptr [R11],RCX
00e53446  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5344a  4883c410                ADD RSP,0x10
00e5344e  5d                      POP RBP
00e5344f  c3                      RET
00e53450  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e53455  e886e961ff              CALL 0x00471de0
00e5345a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5345f  90                      NOP
00e53460  eb9e                    JMP 0x00e53400
