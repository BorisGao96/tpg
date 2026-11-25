// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate
// function_id: FUNC-0xea4180
// entry: 0xea4180  body_end(excl): 0xea41e1
// instructions: 26

00ea4180  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea4184  764a                    JBE 0x00ea41d0
00ea4186  55                      PUSH RBP
00ea4187  4889e5                  MOV RBP,RSP
00ea418a  4883ec10                SUB RSP,0x10
00ea418e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00ea4193  488d05c6481300          LEA RAX,[0xfd8a60]
00ea419a  e8e1e156ff              CALL 0x00412380
00ea419f  488d0d5a000000          LEA RCX,[0xea4200]
00ea41a6  488908                  MOV qword ptr [RAX],RCX
00ea41a9  833d30543f0100          CMP dword ptr [0x022995e0],0x0
00ea41b0  7507                    JNZ 0x00ea41b9
00ea41b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea41b7  eb0d                    JMP 0x00ea41c6
00ea41b9  e8e2fa5cff              CALL 0x00473ca0
00ea41be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea41c3  49890b                  MOV qword ptr [R11],RCX
00ea41c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea41ca  4883c410                ADD RSP,0x10
00ea41ce  5d                      POP RBP
00ea41cf  c3                      RET
00ea41d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea41d5  e806dc5cff              CALL 0x00471de0
00ea41da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea41df  90                      NOP
00ea41e0  eb9e                    JMP 0x00ea4180
