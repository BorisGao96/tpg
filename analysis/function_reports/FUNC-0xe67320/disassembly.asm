// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesStyleTransfer
// function_id: FUNC-0xe67320
// entry: 0xe67320  body_end(excl): 0xe67381
// instructions: 26

00e67320  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e67324  764a                    JBE 0x00e67370
00e67326  55                      PUSH RBP
00e67327  4889e5                  MOV RBP,RSP
00e6732a  4883ec10                SUB RSP,0x10
00e6732e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e67333  488d05a6131700          LEA RAX,[0xfd86e0]
00e6733a  e841b05aff              CALL 0x00412380
00e6733f  488d0d5a000000          LEA RCX,[0xe673a0]
00e67346  488908                  MOV qword ptr [RAX],RCX
00e67349  833d9022430100          CMP dword ptr [0x022995e0],0x0
00e67350  7507                    JNZ 0x00e67359
00e67352  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e67357  eb0d                    JMP 0x00e67366
00e67359  e842c960ff              CALL 0x00473ca0
00e6735e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e67363  49890b                  MOV qword ptr [R11],RCX
00e67366  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6736a  4883c410                ADD RSP,0x10
00e6736e  5d                      POP RBP
00e6736f  c3                      RET
00e67370  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e67375  e866aa60ff              CALL 0x00471de0
00e6737a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6737f  90                      NOP
00e67380  eb9e                    JMP 0x00e67320
