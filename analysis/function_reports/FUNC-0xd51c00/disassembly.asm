// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.ClientRequestHeader.func4
// function_id: FUNC-0xd51c00
// entry: 0xd51c00  body_end(excl): 0xd51c7e
// instructions: 33

00d51c00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d51c04  7668                    JBE 0x00d51c6e
00d51c06  55                      PUSH RBP
00d51c07  4889e5                  MOV RBP,RSP
00d51c0a  4883ec30                SUB RSP,0x30
00d51c0e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d51c12  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d51c16  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00d51c1a  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d51c1f  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d51c23  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d51c27  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d51c2c  488d052da62300          LEA RAX,[0xf8c260]
00d51c33  e828626cff              CALL 0x00417e60
00d51c38  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d51c3d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d51c41  833d9879540100          CMP dword ptr [0x022995e0],0x0
00d51c48  7507                    JNZ 0x00d51c51
00d51c4a  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d51c4f  eb14                    JMP 0x00d51c65
00d51c51  e86a2072ff              CALL 0x00473cc0
00d51c56  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d51c5b  49890b                  MOV qword ptr [R11],RCX
00d51c5e  488b10                  MOV RDX,qword ptr [RAX]
00d51c61  49895308                MOV qword ptr [R11 + 0x8],RDX
00d51c65  488908                  MOV qword ptr [RAX],RCX
00d51c68  4883c430                ADD RSP,0x30
00d51c6c  5d                      POP RBP
00d51c6d  c3                      RET
00d51c6e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d51c73  e8c80072ff              CALL 0x00471d40
00d51c78  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d51c7d  eb81                    JMP 0x00d51c00
