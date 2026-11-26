// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature
// function_id: FUNC-0xe51420
// entry: 0xe51420  body_end(excl): 0xe51481
// instructions: 26

00e51420  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e51424  764a                    JBE 0x00e51470
00e51426  55                      PUSH RBP
00e51427  4889e5                  MOV RBP,RSP
00e5142a  4883ec10                SUB RSP,0x10
00e5142e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e51433  488d05a6721800          LEA RAX,[0xfd86e0]
00e5143a  e8410f5cff              CALL 0x00412380
00e5143f  488d0d5a000000          LEA RCX,[0xe514a0]
00e51446  488908                  MOV qword ptr [RAX],RCX
00e51449  833d9081440100          CMP dword ptr [0x022995e0],0x0
00e51450  7507                    JNZ 0x00e51459
00e51452  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e51457  eb0d                    JMP 0x00e51466
00e51459  e8422862ff              CALL 0x00473ca0
00e5145e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e51463  49890b                  MOV qword ptr [R11],RCX
00e51466  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5146a  4883c410                ADD RSP,0x10
00e5146e  5d                      POP RBP
00e5146f  c3                      RET
00e51470  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e51475  e8660962ff              CALL 0x00471de0
00e5147a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5147f  90                      NOP
00e51480  eb9e                    JMP 0x00e51420
