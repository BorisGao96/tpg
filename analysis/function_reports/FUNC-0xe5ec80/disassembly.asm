// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidate
// function_id: FUNC-0xe5ec80
// entry: 0xe5ec80  body_end(excl): 0xe5ece1
// instructions: 26

00e5ec80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5ec84  764a                    JBE 0x00e5ecd0
00e5ec86  55                      PUSH RBP
00e5ec87  4889e5                  MOV RBP,RSP
00e5ec8a  4883ec10                SUB RSP,0x10
00e5ec8e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5ec93  488d05469a1700          LEA RAX,[0xfd86e0]
00e5ec9a  e8e1365bff              CALL 0x00412380
00e5ec9f  488d0d5a000000          LEA RCX,[0xe5ed00]
00e5eca6  488908                  MOV qword ptr [RAX],RCX
00e5eca9  833d30a9430100          CMP dword ptr [0x022995e0],0x0
00e5ecb0  7507                    JNZ 0x00e5ecb9
00e5ecb2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5ecb7  eb0d                    JMP 0x00e5ecc6
00e5ecb9  e8e24f61ff              CALL 0x00473ca0
00e5ecbe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5ecc3  49890b                  MOV qword ptr [R11],RCX
00e5ecc6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5ecca  4883c410                ADD RSP,0x10
00e5ecce  5d                      POP RBP
00e5eccf  c3                      RET
00e5ecd0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5ecd5  e8063161ff              CALL 0x00471de0
00e5ecda  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5ecdf  90                      NOP
00e5ece0  eb9e                    JMP 0x00e5ec80
