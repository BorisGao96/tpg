// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForNoFilter
// function_id: FUNC-0xe5f0a0
// entry: 0xe5f0a0  body_end(excl): 0xe5f101
// instructions: 26

00e5f0a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5f0a4  764a                    JBE 0x00e5f0f0
00e5f0a6  55                      PUSH RBP
00e5f0a7  4889e5                  MOV RBP,RSP
00e5f0aa  4883ec10                SUB RSP,0x10
00e5f0ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5f0b3  488d0526961700          LEA RAX,[0xfd86e0]
00e5f0ba  e8c1325bff              CALL 0x00412380
00e5f0bf  488d0d5a000000          LEA RCX,[0xe5f120]
00e5f0c6  488908                  MOV qword ptr [RAX],RCX
00e5f0c9  833d10a5430100          CMP dword ptr [0x022995e0],0x0
00e5f0d0  7507                    JNZ 0x00e5f0d9
00e5f0d2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5f0d7  eb0d                    JMP 0x00e5f0e6
00e5f0d9  e8c24b61ff              CALL 0x00473ca0
00e5f0de  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5f0e3  49890b                  MOV qword ptr [R11],RCX
00e5f0e6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5f0ea  4883c410                ADD RSP,0x10
00e5f0ee  5d                      POP RBP
00e5f0ef  c3                      RET
00e5f0f0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5f0f5  e8e62c61ff              CALL 0x00471de0
00e5f0fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5f0ff  90                      NOP
00e5f100  eb9e                    JMP 0x00e5f0a0
