// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesDoodle
// function_id: FUNC-0xe68680
// entry: 0xe68680  body_end(excl): 0xe686e1
// instructions: 26

00e68680  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e68684  764a                    JBE 0x00e686d0
00e68686  55                      PUSH RBP
00e68687  4889e5                  MOV RBP,RSP
00e6868a  4883ec10                SUB RSP,0x10
00e6868e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e68693  488d0546001700          LEA RAX,[0xfd86e0]
00e6869a  e8e19c5aff              CALL 0x00412380
00e6869f  488d0d5a000000          LEA RCX,[0xe68700]
00e686a6  488908                  MOV qword ptr [RAX],RCX
00e686a9  833d300f430100          CMP dword ptr [0x022995e0],0x0
00e686b0  7507                    JNZ 0x00e686b9
00e686b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e686b7  eb0d                    JMP 0x00e686c6
00e686b9  e8e2b560ff              CALL 0x00473ca0
00e686be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e686c3  49890b                  MOV qword ptr [R11],RCX
00e686c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e686ca  4883c410                ADD RSP,0x10
00e686ce  5d                      POP RBP
00e686cf  c3                      RET
00e686d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e686d5  e8069760ff              CALL 0x00471de0
00e686da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e686df  90                      NOP
00e686e0  eb9e                    JMP 0x00e68680
