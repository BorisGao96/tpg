// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForListAssistants
// function_id: FUNC-0xe7fb60
// entry: 0xe7fb60  body_end(excl): 0xe7fbc1
// instructions: 26

00e7fb60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7fb64  764a                    JBE 0x00e7fbb0
00e7fb66  55                      PUSH RBP
00e7fb67  4889e5                  MOV RBP,RSP
00e7fb6a  4883ec10                SUB RSP,0x10
00e7fb6e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7fb73  488d05668b1500          LEA RAX,[0xfd86e0]
00e7fb7a  e8012859ff              CALL 0x00412380
00e7fb7f  488d0d5a000000          LEA RCX,[0xe7fbe0]
00e7fb86  488908                  MOV qword ptr [RAX],RCX
00e7fb89  833d509a410100          CMP dword ptr [0x022995e0],0x0
00e7fb90  7507                    JNZ 0x00e7fb99
00e7fb92  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7fb97  eb0d                    JMP 0x00e7fba6
00e7fb99  e802415fff              CALL 0x00473ca0
00e7fb9e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7fba3  49890b                  MOV qword ptr [R11],RCX
00e7fba6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7fbaa  4883c410                ADD RSP,0x10
00e7fbae  5d                      POP RBP
00e7fbaf  c3                      RET
00e7fbb0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7fbb5  e826225fff              CALL 0x00471de0
00e7fbba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7fbbf  90                      NOP
00e7fbc0  eb9e                    JMP 0x00e7fb60
