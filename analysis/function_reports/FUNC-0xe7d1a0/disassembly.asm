// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesChangeBg
// function_id: FUNC-0xe7d1a0
// entry: 0xe7d1a0  body_end(excl): 0xe7d201
// instructions: 26

00e7d1a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7d1a4  764a                    JBE 0x00e7d1f0
00e7d1a6  55                      PUSH RBP
00e7d1a7  4889e5                  MOV RBP,RSP
00e7d1aa  4883ec10                SUB RSP,0x10
00e7d1ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7d1b3  488d0526b51500          LEA RAX,[0xfd86e0]
00e7d1ba  e8c15159ff              CALL 0x00412380
00e7d1bf  488d0d5a000000          LEA RCX,[0xe7d220]
00e7d1c6  488908                  MOV qword ptr [RAX],RCX
00e7d1c9  833d10c4410100          CMP dword ptr [0x022995e0],0x0
00e7d1d0  7507                    JNZ 0x00e7d1d9
00e7d1d2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7d1d7  eb0d                    JMP 0x00e7d1e6
00e7d1d9  e8c26a5fff              CALL 0x00473ca0
00e7d1de  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7d1e3  49890b                  MOV qword ptr [R11],RCX
00e7d1e6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7d1ea  4883c410                ADD RSP,0x10
00e7d1ee  5d                      POP RBP
00e7d1ef  c3                      RET
00e7d1f0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7d1f5  e8e64b5fff              CALL 0x00471de0
00e7d1fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7d1ff  90                      NOP
00e7d200  eb9e                    JMP 0x00e7d1a0
