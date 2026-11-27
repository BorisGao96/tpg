// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateThread
// function_id: FUNC-0xe81b20
// entry: 0xe81b20  body_end(excl): 0xe81b81
// instructions: 26

00e81b20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e81b24  764a                    JBE 0x00e81b70
00e81b26  55                      PUSH RBP
00e81b27  4889e5                  MOV RBP,RSP
00e81b2a  4883ec10                SUB RSP,0x10
00e81b2e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e81b33  488d05a66b1500          LEA RAX,[0xfd86e0]
00e81b3a  e8410859ff              CALL 0x00412380
00e81b3f  488d0d5a000000          LEA RCX,[0xe81ba0]
00e81b46  488908                  MOV qword ptr [RAX],RCX
00e81b49  833d907a410100          CMP dword ptr [0x022995e0],0x0
00e81b50  7507                    JNZ 0x00e81b59
00e81b52  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e81b57  eb0d                    JMP 0x00e81b66
00e81b59  e842215fff              CALL 0x00473ca0
00e81b5e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e81b63  49890b                  MOV qword ptr [R11],RCX
00e81b66  48894808                MOV qword ptr [RAX + 0x8],RCX
00e81b6a  4883c410                ADD RSP,0x10
00e81b6e  5d                      POP RBP
00e81b6f  c3                      RET
00e81b70  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e81b75  e866025fff              CALL 0x00471de0
00e81b7a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e81b7f  90                      NOP
00e81b80  eb9e                    JMP 0x00e81b20
