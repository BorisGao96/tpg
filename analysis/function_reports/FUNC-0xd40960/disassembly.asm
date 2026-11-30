// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestMethodPost.func2
// function_id: FUNC-0xd40960
// entry: 0xd40960  body_end(excl): 0xd409ad
// instructions: 18

00d40960  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d40964  7637                    JBE 0x00d4099d
00d40966  55                      PUSH RBP
00d40967  4889e5                  MOV RBP,RSP
00d4096a  48c780a800000004000000  MOV qword ptr [RAX + 0xa8],0x4
00d40975  833d648c550100          CMP dword ptr [0x022995e0],0x0
00d4097c  740f                    JZ 0x00d4098d
00d4097e  488b88a0000000          MOV RCX,qword ptr [RAX + 0xa0]
00d40985  e8163373ff              CALL 0x00473ca0
00d4098a  49890b                  MOV qword ptr [R11],RCX
00d4098d  488d0d63953a00          LEA RCX,[0x10e9ef7]
00d40994  488988a0000000          MOV qword ptr [RAX + 0xa0],RCX
00d4099b  5d                      POP RBP
00d4099c  c3                      RET
00d4099d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d409a2  e8391473ff              CALL 0x00471de0
00d409a7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d409ac  ebb2                    JMP 0x00d40960
