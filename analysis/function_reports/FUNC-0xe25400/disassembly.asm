// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForStream
// function_id: FUNC-0xe25400
// entry: 0xe25400  body_end(excl): 0xe25463
// instructions: 25

00e25400  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e25404  7625                    JBE 0x00e2542b
00e25406  55                      PUSH RBP
00e25407  4889e5                  MOV RBP,RSP
00e2540a  4883ec28                SUB RSP,0x28
00e2540e  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e25413  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e25418  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00e2541d  0f1f00                  NOP dword ptr [RAX]
00e25420  e81bf5ffff              CALL 0x00e24940
00e25425  4883c428                ADD RSP,0x28
00e25429  5d                      POP RBP
00e2542a  c3                      RET
00e2542b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e25430  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e25435  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e2543a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e2543f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e25444  e897c964ff              CALL 0x00471de0
00e25449  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e2544e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e25453  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e25458  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e2545d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e25462  eb9c                    JMP 0x00e25400
