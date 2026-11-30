// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestBody.func7
// function_id: FUNC-0xd36c20
// entry: 0xd36c20  body_end(excl): 0xd36c65
// instructions: 19

00d36c20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36c24  762f                    JBE 0x00d36c55
00d36c26  55                      PUSH RBP
00d36c27  4889e5                  MOV RBP,RSP
00d36c2a  8400                    TEST byte ptr [RAX],AL
00d36c2c  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d36c30  833da929560100          CMP dword ptr [0x022995e0],0x0
00d36c37  7413                    JZ 0x00d36c4c
00d36c39  e882d073ff              CALL 0x00473cc0
00d36c3e  49890b                  MOV qword ptr [R11],RCX
00d36c41  488b9098000000          MOV RDX,qword ptr [RAX + 0x98]
00d36c48  49895308                MOV qword ptr [R11 + 0x8],RDX
00d36c4c  48898898000000          MOV qword ptr [RAX + 0x98],RCX
00d36c53  5d                      POP RBP
00d36c54  c3                      RET
00d36c55  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d36c5a  e8e1b073ff              CALL 0x00471d40
00d36c5f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d36c64  ebba                    JMP 0x00d36c20
