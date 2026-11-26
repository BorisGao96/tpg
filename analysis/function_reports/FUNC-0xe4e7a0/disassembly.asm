// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesIDPicture
// function_id: FUNC-0xe4e7a0
// entry: 0xe4e7a0  body_end(excl): 0xe4e801
// instructions: 26

00e4e7a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4e7a4  764a                    JBE 0x00e4e7f0
00e4e7a6  55                      PUSH RBP
00e4e7a7  4889e5                  MOV RBP,RSP
00e4e7aa  4883ec10                SUB RSP,0x10
00e4e7ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4e7b3  488d05269f1800          LEA RAX,[0xfd86e0]
00e4e7ba  e8c13b5cff              CALL 0x00412380
00e4e7bf  488d0d5a000000          LEA RCX,[0xe4e820]
00e4e7c6  488908                  MOV qword ptr [RAX],RCX
00e4e7c9  833d10ae440100          CMP dword ptr [0x022995e0],0x0
00e4e7d0  7507                    JNZ 0x00e4e7d9
00e4e7d2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4e7d7  eb0d                    JMP 0x00e4e7e6
00e4e7d9  e8c25462ff              CALL 0x00473ca0
00e4e7de  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4e7e3  49890b                  MOV qword ptr [R11],RCX
00e4e7e6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4e7ea  4883c410                ADD RSP,0x10
00e4e7ee  5d                      POP RBP
00e4e7ef  c3                      RET
00e4e7f0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4e7f5  e8e63562ff              CALL 0x00471de0
00e4e7fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4e7ff  90                      NOP
00e4e800  eb9e                    JMP 0x00e4e7a0
