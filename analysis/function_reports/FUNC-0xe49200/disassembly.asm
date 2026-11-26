// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImages
// function_id: FUNC-0xe49200
// entry: 0xe49200  body_end(excl): 0xe49261
// instructions: 26

00e49200  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e49204  764a                    JBE 0x00e49250
00e49206  55                      PUSH RBP
00e49207  4889e5                  MOV RBP,RSP
00e4920a  4883ec10                SUB RSP,0x10
00e4920e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e49213  488d05c6f41800          LEA RAX,[0xfd86e0]
00e4921a  e861915cff              CALL 0x00412380
00e4921f  488d0d5a000000          LEA RCX,[0xe49280]
00e49226  488908                  MOV qword ptr [RAX],RCX
00e49229  833db003450100          CMP dword ptr [0x022995e0],0x0
00e49230  7507                    JNZ 0x00e49239
00e49232  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e49237  eb0d                    JMP 0x00e49246
00e49239  e862aa62ff              CALL 0x00473ca0
00e4923e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e49243  49890b                  MOV qword ptr [R11],RCX
00e49246  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4924a  4883c410                ADD RSP,0x10
00e4924e  5d                      POP RBP
00e4924f  c3                      RET
00e49250  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e49255  e8868b62ff              CALL 0x00471de0
00e4925a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4925f  90                      NOP
00e49260  eb9e                    JMP 0x00e49200
