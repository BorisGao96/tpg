// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).Completions
// function_id: FUNC-0xea3880
// entry: 0xea3880  body_end(excl): 0xea38e1
// instructions: 26

00ea3880  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea3884  764a                    JBE 0x00ea38d0
00ea3886  55                      PUSH RBP
00ea3887  4889e5                  MOV RBP,RSP
00ea388a  4883ec10                SUB RSP,0x10
00ea388e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00ea3893  488d05c6511300          LEA RAX,[0xfd8a60]
00ea389a  e8e1ea56ff              CALL 0x00412380
00ea389f  488d0d5a000000          LEA RCX,[0xea3900]
00ea38a6  488908                  MOV qword ptr [RAX],RCX
00ea38a9  833d305d3f0100          CMP dword ptr [0x022995e0],0x0
00ea38b0  7507                    JNZ 0x00ea38b9
00ea38b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea38b7  eb0d                    JMP 0x00ea38c6
00ea38b9  e8e2035dff              CALL 0x00473ca0
00ea38be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea38c3  49890b                  MOV qword ptr [R11],RCX
00ea38c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea38ca  4883c410                ADD RSP,0x10
00ea38ce  5d                      POP RBP
00ea38cf  c3                      RET
00ea38d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea38d5  e806e55cff              CALL 0x00471de0
00ea38da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea38df  90                      NOP
00ea38e0  eb9e                    JMP 0x00ea3880
