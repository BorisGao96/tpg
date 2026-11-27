// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesInfer
// function_id: FUNC-0xe69c80
// entry: 0xe69c80  body_end(excl): 0xe69ce1
// instructions: 26

00e69c80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e69c84  764a                    JBE 0x00e69cd0
00e69c86  55                      PUSH RBP
00e69c87  4889e5                  MOV RBP,RSP
00e69c8a  4883ec10                SUB RSP,0x10
00e69c8e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e69c93  488d0546ea1600          LEA RAX,[0xfd86e0]
00e69c9a  e8e1865aff              CALL 0x00412380
00e69c9f  488d0d5a000000          LEA RCX,[0xe69d00]
00e69ca6  488908                  MOV qword ptr [RAX],RCX
00e69ca9  833d30f9420100          CMP dword ptr [0x022995e0],0x0
00e69cb0  7507                    JNZ 0x00e69cb9
00e69cb2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69cb7  eb0d                    JMP 0x00e69cc6
00e69cb9  e8e29f60ff              CALL 0x00473ca0
00e69cbe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69cc3  49890b                  MOV qword ptr [R11],RCX
00e69cc6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e69cca  4883c410                ADD RSP,0x10
00e69cce  5d                      POP RBP
00e69ccf  c3                      RET
00e69cd0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69cd5  e8068160ff              CALL 0x00471de0
00e69cda  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69cdf  90                      NOP
00e69ce0  eb9e                    JMP 0x00e69c80
