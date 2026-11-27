// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateAssistant
// function_id: FUNC-0xe7e220
// entry: 0xe7e220  body_end(excl): 0xe7e281
// instructions: 26

00e7e220  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7e224  764a                    JBE 0x00e7e270
00e7e226  55                      PUSH RBP
00e7e227  4889e5                  MOV RBP,RSP
00e7e22a  4883ec10                SUB RSP,0x10
00e7e22e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7e233  488d05a6a41500          LEA RAX,[0xfd86e0]
00e7e23a  e8414159ff              CALL 0x00412380
00e7e23f  488d0d5a000000          LEA RCX,[0xe7e2a0]
00e7e246  488908                  MOV qword ptr [RAX],RCX
00e7e249  833d90b3410100          CMP dword ptr [0x022995e0],0x0
00e7e250  7507                    JNZ 0x00e7e259
00e7e252  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7e257  eb0d                    JMP 0x00e7e266
00e7e259  e8425a5fff              CALL 0x00473ca0
00e7e25e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7e263  49890b                  MOV qword ptr [R11],RCX
00e7e266  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7e26a  4883c410                ADD RSP,0x10
00e7e26e  5d                      POP RBP
00e7e26f  c3                      RET
00e7e270  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7e275  e8663b5fff              CALL 0x00471de0
00e7e27a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7e27f  90                      NOP
00e7e280  eb9e                    JMP 0x00e7e220
