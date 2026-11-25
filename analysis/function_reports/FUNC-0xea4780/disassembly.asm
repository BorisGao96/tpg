// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEval
// function_id: FUNC-0xea4780
// entry: 0xea4780  body_end(excl): 0xea47e1
// instructions: 26

00ea4780  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea4784  764a                    JBE 0x00ea47d0
00ea4786  55                      PUSH RBP
00ea4787  4889e5                  MOV RBP,RSP
00ea478a  4883ec10                SUB RSP,0x10
00ea478e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00ea4793  488d05c6421300          LEA RAX,[0xfd8a60]
00ea479a  e8e1db56ff              CALL 0x00412380
00ea479f  488d0d5a000000          LEA RCX,[0xea4800]
00ea47a6  488908                  MOV qword ptr [RAX],RCX
00ea47a9  833d304e3f0100          CMP dword ptr [0x022995e0],0x0
00ea47b0  7507                    JNZ 0x00ea47b9
00ea47b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea47b7  eb0d                    JMP 0x00ea47c6
00ea47b9  e8e2f45cff              CALL 0x00473ca0
00ea47be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea47c3  49890b                  MOV qword ptr [R11],RCX
00ea47c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea47ca  4883c410                ADD RSP,0x10
00ea47ce  5d                      POP RBP
00ea47cf  c3                      RET
00ea47d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea47d5  e806d65cff              CALL 0x00471de0
00ea47da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea47df  90                      NOP
00ea47e0  eb9e                    JMP 0x00ea4780
