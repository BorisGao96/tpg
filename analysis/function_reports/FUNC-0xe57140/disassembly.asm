// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSimpleDraw
// function_id: FUNC-0xe57140
// entry: 0xe57140  body_end(excl): 0xe571a1
// instructions: 26

00e57140  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e57144  764a                    JBE 0x00e57190
00e57146  55                      PUSH RBP
00e57147  4889e5                  MOV RBP,RSP
00e5714a  4883ec10                SUB RSP,0x10
00e5714e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e57153  488d0586151800          LEA RAX,[0xfd86e0]
00e5715a  e821b25bff              CALL 0x00412380
00e5715f  488d0d5a000000          LEA RCX,[0xe571c0]
00e57166  488908                  MOV qword ptr [RAX],RCX
00e57169  833d7024440100          CMP dword ptr [0x022995e0],0x0
00e57170  7507                    JNZ 0x00e57179
00e57172  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e57177  eb0d                    JMP 0x00e57186
00e57179  e822cb61ff              CALL 0x00473ca0
00e5717e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e57183  49890b                  MOV qword ptr [R11],RCX
00e57186  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5718a  4883c410                ADD RSP,0x10
00e5718e  5d                      POP RBP
00e5718f  c3                      RET
00e57190  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e57195  e846ac61ff              CALL 0x00471de0
00e5719a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5719f  90                      NOP
00e571a0  eb9e                    JMP 0x00e57140
