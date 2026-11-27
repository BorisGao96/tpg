// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesAdsPicture
// function_id: FUNC-0xe69440
// entry: 0xe69440  body_end(excl): 0xe694a1
// instructions: 26

00e69440  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e69444  764a                    JBE 0x00e69490
00e69446  55                      PUSH RBP
00e69447  4889e5                  MOV RBP,RSP
00e6944a  4883ec10                SUB RSP,0x10
00e6944e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e69453  488d0586f21600          LEA RAX,[0xfd86e0]
00e6945a  e8218f5aff              CALL 0x00412380
00e6945f  488d0d5a000000          LEA RCX,[0xe694c0]
00e69466  488908                  MOV qword ptr [RAX],RCX
00e69469  833d7001430100          CMP dword ptr [0x022995e0],0x0
00e69470  7507                    JNZ 0x00e69479
00e69472  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69477  eb0d                    JMP 0x00e69486
00e69479  e822a860ff              CALL 0x00473ca0
00e6947e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69483  49890b                  MOV qword ptr [R11],RCX
00e69486  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6948a  4883c410                ADD RSP,0x10
00e6948e  5d                      POP RBP
00e6948f  c3                      RET
00e69490  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69495  e8468960ff              CALL 0x00471de0
00e6949a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6949f  90                      NOP
00e694a0  eb9e                    JMP 0x00e69440
