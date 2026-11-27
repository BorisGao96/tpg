// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesOcrTable
// function_id: FUNC-0xe7dca0
// entry: 0xe7dca0  body_end(excl): 0xe7dd01
// instructions: 26

00e7dca0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7dca4  764a                    JBE 0x00e7dcf0
00e7dca6  55                      PUSH RBP
00e7dca7  4889e5                  MOV RBP,RSP
00e7dcaa  4883ec10                SUB RSP,0x10
00e7dcae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7dcb3  488d0526aa1500          LEA RAX,[0xfd86e0]
00e7dcba  e8c14659ff              CALL 0x00412380
00e7dcbf  488d0d5a000000          LEA RCX,[0xe7dd20]
00e7dcc6  488908                  MOV qword ptr [RAX],RCX
00e7dcc9  833d10b9410100          CMP dword ptr [0x022995e0],0x0
00e7dcd0  7507                    JNZ 0x00e7dcd9
00e7dcd2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7dcd7  eb0d                    JMP 0x00e7dce6
00e7dcd9  e8c25f5fff              CALL 0x00473ca0
00e7dcde  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7dce3  49890b                  MOV qword ptr [R11],RCX
00e7dce6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7dcea  4883c410                ADD RSP,0x10
00e7dcee  5d                      POP RBP
00e7dcef  c3                      RET
00e7dcf0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7dcf5  e8e6405fff              CALL 0x00471de0
00e7dcfa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7dcff  90                      NOP
00e7dd00  eb9e                    JMP 0x00e7dca0
