// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModerations
// function_id: FUNC-0xe7c140
// entry: 0xe7c140  body_end(excl): 0xe7c1a1
// instructions: 26

00e7c140  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7c144  764a                    JBE 0x00e7c190
00e7c146  55                      PUSH RBP
00e7c147  4889e5                  MOV RBP,RSP
00e7c14a  4883ec10                SUB RSP,0x10
00e7c14e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7c153  488d0586c51500          LEA RAX,[0xfd86e0]
00e7c15a  e8216259ff              CALL 0x00412380
00e7c15f  488d0d5a000000          LEA RCX,[0xe7c1c0]
00e7c166  488908                  MOV qword ptr [RAX],RCX
00e7c169  833d70d4410100          CMP dword ptr [0x022995e0],0x0
00e7c170  7507                    JNZ 0x00e7c179
00e7c172  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7c177  eb0d                    JMP 0x00e7c186
00e7c179  e8227b5fff              CALL 0x00473ca0
00e7c17e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7c183  49890b                  MOV qword ptr [R11],RCX
00e7c186  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7c18a  4883c410                ADD RSP,0x10
00e7c18e  5d                      POP RBP
00e7c18f  c3                      RET
00e7c190  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7c195  e8465c5fff              CALL 0x00471de0
00e7c19a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7c19f  90                      NOP
00e7c1a0  eb9e                    JMP 0x00e7c140
