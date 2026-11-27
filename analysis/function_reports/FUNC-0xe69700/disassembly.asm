// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSR
// function_id: FUNC-0xe69700
// entry: 0xe69700  body_end(excl): 0xe69761
// instructions: 26

00e69700  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e69704  764a                    JBE 0x00e69750
00e69706  55                      PUSH RBP
00e69707  4889e5                  MOV RBP,RSP
00e6970a  4883ec10                SUB RSP,0x10
00e6970e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e69713  488d05c6ef1600          LEA RAX,[0xfd86e0]
00e6971a  e8618c5aff              CALL 0x00412380
00e6971f  488d0d5a000000          LEA RCX,[0xe69780]
00e69726  488908                  MOV qword ptr [RAX],RCX
00e69729  833db0fe420100          CMP dword ptr [0x022995e0],0x0
00e69730  7507                    JNZ 0x00e69739
00e69732  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69737  eb0d                    JMP 0x00e69746
00e69739  e862a560ff              CALL 0x00473ca0
00e6973e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69743  49890b                  MOV qword ptr [R11],RCX
00e69746  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6974a  4883c410                ADD RSP,0x10
00e6974e  5d                      POP RBP
00e6974f  c3                      RET
00e69750  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69755  e8868660ff              CALL 0x00471de0
00e6975a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6975f  90                      NOP
00e69760  eb9e                    JMP 0x00e69700
