// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesColor
// function_id: FUNC-0xe7d460
// entry: 0xe7d460  body_end(excl): 0xe7d4c1
// instructions: 26

00e7d460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7d464  764a                    JBE 0x00e7d4b0
00e7d466  55                      PUSH RBP
00e7d467  4889e5                  MOV RBP,RSP
00e7d46a  4883ec10                SUB RSP,0x10
00e7d46e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7d473  488d0566b21500          LEA RAX,[0xfd86e0]
00e7d47a  e8014f59ff              CALL 0x00412380
00e7d47f  488d0d5a000000          LEA RCX,[0xe7d4e0]
00e7d486  488908                  MOV qword ptr [RAX],RCX
00e7d489  833d50c1410100          CMP dword ptr [0x022995e0],0x0
00e7d490  7507                    JNZ 0x00e7d499
00e7d492  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7d497  eb0d                    JMP 0x00e7d4a6
00e7d499  e802685fff              CALL 0x00473ca0
00e7d49e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7d4a3  49890b                  MOV qword ptr [R11],RCX
00e7d4a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7d4aa  4883c410                ADD RSP,0x10
00e7d4ae  5d                      POP RBP
00e7d4af  c3                      RET
00e7d4b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7d4b5  e826495fff              CALL 0x00471de0
00e7d4ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7d4bf  90                      NOP
00e7d4c0  eb9e                    JMP 0x00e7d460
