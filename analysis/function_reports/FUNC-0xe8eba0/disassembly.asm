// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessRetrieval
// function_id: FUNC-0xe8eba0
// entry: 0xe8eba0  body_end(excl): 0xe8ec01
// instructions: 26

00e8eba0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e8eba4  764a                    JBE 0x00e8ebf0
00e8eba6  55                      PUSH RBP
00e8eba7  4889e5                  MOV RBP,RSP
00e8ebaa  4883ec10                SUB RSP,0x10
00e8ebae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e8ebb3  488d05269b1400          LEA RAX,[0xfd86e0]
00e8ebba  e8c13758ff              CALL 0x00412380
00e8ebbf  488d0d5a000000          LEA RCX,[0xe8ec20]
00e8ebc6  488908                  MOV qword ptr [RAX],RCX
00e8ebc9  833d10aa400100          CMP dword ptr [0x022995e0],0x0
00e8ebd0  7507                    JNZ 0x00e8ebd9
00e8ebd2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e8ebd7  eb0d                    JMP 0x00e8ebe6
00e8ebd9  e8c2505eff              CALL 0x00473ca0
00e8ebde  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e8ebe3  49890b                  MOV qword ptr [R11],RCX
00e8ebe6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8ebea  4883c410                ADD RSP,0x10
00e8ebee  5d                      POP RBP
00e8ebef  c3                      RET
00e8ebf0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e8ebf5  e8e6315eff              CALL 0x00471de0
00e8ebfa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8ebff  90                      NOP
00e8ec00  eb9e                    JMP 0x00e8eba0
