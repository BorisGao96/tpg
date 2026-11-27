// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModifyAssistant
// function_id: FUNC-0xe806a0
// entry: 0xe806a0  body_end(excl): 0xe80701
// instructions: 26

00e806a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e806a4  764a                    JBE 0x00e806f0
00e806a6  55                      PUSH RBP
00e806a7  4889e5                  MOV RBP,RSP
00e806aa  4883ec10                SUB RSP,0x10
00e806ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e806b3  488d0526801500          LEA RAX,[0xfd86e0]
00e806ba  e8c11c59ff              CALL 0x00412380
00e806bf  488d0d5a000000          LEA RCX,[0xe80720]
00e806c6  488908                  MOV qword ptr [RAX],RCX
00e806c9  833d108f410100          CMP dword ptr [0x022995e0],0x0
00e806d0  7507                    JNZ 0x00e806d9
00e806d2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e806d7  eb0d                    JMP 0x00e806e6
00e806d9  e8c2355fff              CALL 0x00473ca0
00e806de  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e806e3  49890b                  MOV qword ptr [R11],RCX
00e806e6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e806ea  4883c410                ADD RSP,0x10
00e806ee  5d                      POP RBP
00e806ef  c3                      RET
00e806f0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e806f5  e8e6165fff              CALL 0x00471de0
00e806fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e806ff  90                      NOP
00e80700  eb9e                    JMP 0x00e806a0
