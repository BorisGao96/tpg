// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesBoxTextGen
// function_id: FUNC-0xe68c00
// entry: 0xe68c00  body_end(excl): 0xe68c61
// instructions: 26

00e68c00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e68c04  764a                    JBE 0x00e68c50
00e68c06  55                      PUSH RBP
00e68c07  4889e5                  MOV RBP,RSP
00e68c0a  4883ec10                SUB RSP,0x10
00e68c0e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e68c13  488d05c6fa1600          LEA RAX,[0xfd86e0]
00e68c1a  e861975aff              CALL 0x00412380
00e68c1f  488d0d5a000000          LEA RCX,[0xe68c80]
00e68c26  488908                  MOV qword ptr [RAX],RCX
00e68c29  833db009430100          CMP dword ptr [0x022995e0],0x0
00e68c30  7507                    JNZ 0x00e68c39
00e68c32  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e68c37  eb0d                    JMP 0x00e68c46
00e68c39  e862b060ff              CALL 0x00473ca0
00e68c3e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e68c43  49890b                  MOV qword ptr [R11],RCX
00e68c46  48894808                MOV qword ptr [RAX + 0x8],RCX
00e68c4a  4883c410                ADD RSP,0x10
00e68c4e  5d                      POP RBP
00e68c4f  c3                      RET
00e68c50  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68c55  e8869160ff              CALL 0x00471de0
00e68c5a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e68c5f  90                      NOP
00e68c60  eb9e                    JMP 0x00e68c00
