// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func3
// function_id: FUNC-0xd36e00
// entry: 0xd36e00  body_end(excl): 0xd36e7e
// instructions: 33

00d36e00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36e04  7668                    JBE 0x00d36e6e
00d36e06  55                      PUSH RBP
00d36e07  4889e5                  MOV RBP,RSP
00d36e0a  4883ec30                SUB RSP,0x30
00d36e0e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d36e12  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d36e16  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00d36e1a  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d36e1f  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d36e23  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d36e27  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d36e2c  488d052d542500          LEA RAX,[0xf8c260]
00d36e33  e828106eff              CALL 0x00417e60
00d36e38  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d36e3d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d36e41  833d9827560100          CMP dword ptr [0x022995e0],0x0
00d36e48  7507                    JNZ 0x00d36e51
00d36e4a  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36e4f  eb14                    JMP 0x00d36e65
00d36e51  e86ace73ff              CALL 0x00473cc0
00d36e56  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36e5b  49890b                  MOV qword ptr [R11],RCX
00d36e5e  488b10                  MOV RDX,qword ptr [RAX]
00d36e61  49895308                MOV qword ptr [R11 + 0x8],RDX
00d36e65  488908                  MOV qword ptr [RAX],RCX
00d36e68  4883c430                ADD RSP,0x30
00d36e6c  5d                      POP RBP
00d36e6d  c3                      RET
00d36e6e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d36e73  e8c8ae73ff              CALL 0x00471d40
00d36e78  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d36e7d  eb81                    JMP 0x00d36e00
