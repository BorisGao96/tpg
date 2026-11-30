// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func4
// function_id: FUNC-0xd36d80
// entry: 0xd36d80  body_end(excl): 0xd36dfe
// instructions: 33

00d36d80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36d84  7668                    JBE 0x00d36dee
00d36d86  55                      PUSH RBP
00d36d87  4889e5                  MOV RBP,RSP
00d36d8a  4883ec30                SUB RSP,0x30
00d36d8e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d36d92  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d36d96  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00d36d9a  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d36d9f  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d36da3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d36da7  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d36dac  488d05ad542500          LEA RAX,[0xf8c260]
00d36db3  e8a8106eff              CALL 0x00417e60
00d36db8  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d36dbd  48895008                MOV qword ptr [RAX + 0x8],RDX
00d36dc1  833d1828560100          CMP dword ptr [0x022995e0],0x0
00d36dc8  7507                    JNZ 0x00d36dd1
00d36dca  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36dcf  eb14                    JMP 0x00d36de5
00d36dd1  e8eace73ff              CALL 0x00473cc0
00d36dd6  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36ddb  49890b                  MOV qword ptr [R11],RCX
00d36dde  488b10                  MOV RDX,qword ptr [RAX]
00d36de1  49895308                MOV qword ptr [R11 + 0x8],RDX
00d36de5  488908                  MOV qword ptr [RAX],RCX
00d36de8  4883c430                ADD RSP,0x30
00d36dec  5d                      POP RBP
00d36ded  c3                      RET
00d36dee  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d36df3  e848af73ff              CALL 0x00471d40
00d36df8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d36dfd  eb81                    JMP 0x00d36d80
