// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForListMessages
// function_id: FUNC-0xe82f20
// entry: 0xe82f20  body_end(excl): 0xe82f81
// instructions: 26

00e82f20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e82f24  764a                    JBE 0x00e82f70
00e82f26  55                      PUSH RBP
00e82f27  4889e5                  MOV RBP,RSP
00e82f2a  4883ec10                SUB RSP,0x10
00e82f2e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e82f33  488d05a6571500          LEA RAX,[0xfd86e0]
00e82f3a  e841f458ff              CALL 0x00412380
00e82f3f  488d0d5a000000          LEA RCX,[0xe82fa0]
00e82f46  488908                  MOV qword ptr [RAX],RCX
00e82f49  833d9066410100          CMP dword ptr [0x022995e0],0x0
00e82f50  7507                    JNZ 0x00e82f59
00e82f52  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e82f57  eb0d                    JMP 0x00e82f66
00e82f59  e8420d5fff              CALL 0x00473ca0
00e82f5e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e82f63  49890b                  MOV qword ptr [R11],RCX
00e82f66  48894808                MOV qword ptr [RAX + 0x8],RCX
00e82f6a  4883c410                ADD RSP,0x10
00e82f6e  5d                      POP RBP
00e82f6f  c3                      RET
00e82f70  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e82f75  e866ee5eff              CALL 0x00471de0
00e82f7a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e82f7f  90                      NOP
00e82f80  eb9e                    JMP 0x00e82f20
