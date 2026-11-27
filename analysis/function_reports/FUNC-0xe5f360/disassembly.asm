// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForEvaluate
// function_id: FUNC-0xe5f360
// entry: 0xe5f360  body_end(excl): 0xe5f3c1
// instructions: 26

00e5f360  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5f364  764a                    JBE 0x00e5f3b0
00e5f366  55                      PUSH RBP
00e5f367  4889e5                  MOV RBP,RSP
00e5f36a  4883ec10                SUB RSP,0x10
00e5f36e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5f373  488d0566931700          LEA RAX,[0xfd86e0]
00e5f37a  e801305bff              CALL 0x00412380
00e5f37f  488d0d5a000000          LEA RCX,[0xe5f3e0]
00e5f386  488908                  MOV qword ptr [RAX],RCX
00e5f389  833d50a2430100          CMP dword ptr [0x022995e0],0x0
00e5f390  7507                    JNZ 0x00e5f399
00e5f392  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5f397  eb0d                    JMP 0x00e5f3a6
00e5f399  e8024961ff              CALL 0x00473ca0
00e5f39e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5f3a3  49890b                  MOV qword ptr [R11],RCX
00e5f3a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5f3aa  4883c410                ADD RSP,0x10
00e5f3ae  5d                      POP RBP
00e5f3af  c3                      RET
00e5f3b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5f3b5  e8262a61ff              CALL 0x00471de0
00e5f3ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5f3bf  90                      NOP
00e5f3c0  eb9e                    JMP 0x00e5f360
