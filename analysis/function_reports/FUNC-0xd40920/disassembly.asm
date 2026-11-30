// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.init
// function_id: FUNC-0xd40920
// entry: 0xd40920  body_end(excl): 0xd4095a
// instructions: 16

00d40920  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d40924  762e                    JBE 0x00d40954
00d40926  55                      PUSH RBP
00d40927  4889e5                  MOV RBP,RSP
00d4092a  e8b131ffff              CALL 0x00d33ae0
00d4092f  833daa8c550100          CMP dword ptr [0x022995e0],0x0
00d40936  7413                    JZ 0x00d4094b
00d40938  e8833373ff              CALL 0x00473cc0
00d4093d  498903                  MOV qword ptr [R11],RAX
00d40940  488b0df1215201          MOV RCX,qword ptr [0x02262b38]
00d40947  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4094b  488905e6215201          MOV qword ptr [0x02262b38],RAX
00d40952  5d                      POP RBP
00d40953  c3                      RET
00d40954  e8871473ff              CALL 0x00471de0
00d40959  ebc5                    JMP 0x00d40920
