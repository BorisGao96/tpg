// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func5
// function_id: FUNC-0xd36d00
// entry: 0xd36d00  body_end(excl): 0xd36d7e
// instructions: 33

00d36d00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36d04  7668                    JBE 0x00d36d6e
00d36d06  55                      PUSH RBP
00d36d07  4889e5                  MOV RBP,RSP
00d36d0a  4883ec30                SUB RSP,0x30
00d36d0e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d36d12  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d36d16  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00d36d1a  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d36d1f  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d36d23  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d36d27  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d36d2c  488d052d552500          LEA RAX,[0xf8c260]
00d36d33  e828116eff              CALL 0x00417e60
00d36d38  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d36d3d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d36d41  833d9828560100          CMP dword ptr [0x022995e0],0x0
00d36d48  7507                    JNZ 0x00d36d51
00d36d4a  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36d4f  eb14                    JMP 0x00d36d65
00d36d51  e86acf73ff              CALL 0x00473cc0
00d36d56  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36d5b  49890b                  MOV qword ptr [R11],RCX
00d36d5e  488b10                  MOV RDX,qword ptr [RAX]
00d36d61  49895308                MOV qword ptr [R11 + 0x8],RDX
00d36d65  488908                  MOV qword ptr [RAX],RCX
00d36d68  4883c430                ADD RSP,0x30
00d36d6c  5d                      POP RBP
00d36d6d  c3                      RET
00d36d6e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d36d73  e8c8af73ff              CALL 0x00471d40
00d36d78  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d36d7d  eb81                    JMP 0x00d36d00
