// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelRedirect
// function_id: FUNC-0xe5d260
// entry: 0xe5d260  body_end(excl): 0xe5d2c1
// instructions: 26

00e5d260  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5d264  764a                    JBE 0x00e5d2b0
00e5d266  55                      PUSH RBP
00e5d267  4889e5                  MOV RBP,RSP
00e5d26a  4883ec10                SUB RSP,0x10
00e5d26e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5d273  488d0566b41700          LEA RAX,[0xfd86e0]
00e5d27a  e801515bff              CALL 0x00412380
00e5d27f  488d0d5a000000          LEA RCX,[0xe5d2e0]
00e5d286  488908                  MOV qword ptr [RAX],RCX
00e5d289  833d50c3430100          CMP dword ptr [0x022995e0],0x0
00e5d290  7507                    JNZ 0x00e5d299
00e5d292  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5d297  eb0d                    JMP 0x00e5d2a6
00e5d299  e8026a61ff              CALL 0x00473ca0
00e5d29e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5d2a3  49890b                  MOV qword ptr [R11],RCX
00e5d2a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5d2aa  4883c410                ADD RSP,0x10
00e5d2ae  5d                      POP RBP
00e5d2af  c3                      RET
00e5d2b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5d2b5  e8264b61ff              CALL 0x00471de0
00e5d2ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5d2bf  90                      NOP
00e5d2c0  eb9e                    JMP 0x00e5d260
