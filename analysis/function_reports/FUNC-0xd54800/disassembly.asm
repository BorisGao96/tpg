// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.ClientRequestMethodPost.func2
// function_id: FUNC-0xd54800
// entry: 0xd54800  body_end(excl): 0xd5484d
// instructions: 18

00d54800  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d54804  7637                    JBE 0x00d5483d
00d54806  55                      PUSH RBP
00d54807  4889e5                  MOV RBP,RSP
00d5480a  48c780a800000004000000  MOV qword ptr [RAX + 0xa8],0x4
00d54815  833dc44d540100          CMP dword ptr [0x022995e0],0x0
00d5481c  740f                    JZ 0x00d5482d
00d5481e  488b88a0000000          MOV RCX,qword ptr [RAX + 0xa0]
00d54825  e876f471ff              CALL 0x00473ca0
00d5482a  49890b                  MOV qword ptr [R11],RCX
00d5482d  488d0dc3563900          LEA RCX,[0x10e9ef7]
00d54834  488988a0000000          MOV qword ptr [RAX + 0xa0],RCX
00d5483b  5d                      POP RBP
00d5483c  c3                      RET
00d5483d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d54842  e899d571ff              CALL 0x00471de0
00d54847  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d5484c  ebb2                    JMP 0x00d54800
