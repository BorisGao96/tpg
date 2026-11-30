// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.ClientRequestBody.func5
// function_id: FUNC-0xd51ba0
// entry: 0xd51ba0  body_end(excl): 0xd51be5
// instructions: 19

00d51ba0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d51ba4  762f                    JBE 0x00d51bd5
00d51ba6  55                      PUSH RBP
00d51ba7  4889e5                  MOV RBP,RSP
00d51baa  8400                    TEST byte ptr [RAX],AL
00d51bac  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d51bb0  833d297a540100          CMP dword ptr [0x022995e0],0x0
00d51bb7  7413                    JZ 0x00d51bcc
00d51bb9  e8022172ff              CALL 0x00473cc0
00d51bbe  49890b                  MOV qword ptr [R11],RCX
00d51bc1  488b9098000000          MOV RDX,qword ptr [RAX + 0x98]
00d51bc8  49895308                MOV qword ptr [R11 + 0x8],RDX
00d51bcc  48898898000000          MOV qword ptr [RAX + 0x98],RCX
00d51bd3  5d                      POP RBP
00d51bd4  c3                      RET
00d51bd5  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d51bda  e8610172ff              CALL 0x00471d40
00d51bdf  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d51be4  ebba                    JMP 0x00d51ba0
