// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimit
// function_id: FUNC-0xe44320
// entry: 0xe44320  body_end(excl): 0xe44381
// instructions: 26

00e44320  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e44324  764a                    JBE 0x00e44370
00e44326  55                      PUSH RBP
00e44327  4889e5                  MOV RBP,RSP
00e4432a  4883ec10                SUB RSP,0x10
00e4432e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e44333  488d05a6431900          LEA RAX,[0xfd86e0]
00e4433a  e841e05cff              CALL 0x00412380
00e4433f  488d0d5a000000          LEA RCX,[0xe443a0]
00e44346  488908                  MOV qword ptr [RAX],RCX
00e44349  833d9052450100          CMP dword ptr [0x022995e0],0x0
00e44350  7507                    JNZ 0x00e44359
00e44352  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e44357  eb0d                    JMP 0x00e44366
00e44359  e842f962ff              CALL 0x00473ca0
00e4435e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e44363  49890b                  MOV qword ptr [R11],RCX
00e44366  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4436a  4883c410                ADD RSP,0x10
00e4436e  5d                      POP RBP
00e4436f  c3                      RET
00e44370  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e44375  e866da62ff              CALL 0x00471de0
00e4437a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4437f  90                      NOP
00e44380  eb9e                    JMP 0x00e44320
