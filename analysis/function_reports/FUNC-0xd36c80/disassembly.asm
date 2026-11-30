// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func6
// function_id: FUNC-0xd36c80
// entry: 0xd36c80  body_end(excl): 0xd36cfe
// instructions: 33

00d36c80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36c84  7668                    JBE 0x00d36cee
00d36c86  55                      PUSH RBP
00d36c87  4889e5                  MOV RBP,RSP
00d36c8a  4883ec30                SUB RSP,0x30
00d36c8e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d36c92  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d36c96  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00d36c9a  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d36c9f  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d36ca3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d36ca7  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d36cac  488d05ad552500          LEA RAX,[0xf8c260]
00d36cb3  e8a8116eff              CALL 0x00417e60
00d36cb8  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d36cbd  48895008                MOV qword ptr [RAX + 0x8],RDX
00d36cc1  833d1829560100          CMP dword ptr [0x022995e0],0x0
00d36cc8  7507                    JNZ 0x00d36cd1
00d36cca  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36ccf  eb14                    JMP 0x00d36ce5
00d36cd1  e8eacf73ff              CALL 0x00473cc0
00d36cd6  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d36cdb  49890b                  MOV qword ptr [R11],RCX
00d36cde  488b10                  MOV RDX,qword ptr [RAX]
00d36ce1  49895308                MOV qword ptr [R11 + 0x8],RDX
00d36ce5  488908                  MOV qword ptr [RAX],RCX
00d36ce8  4883c430                ADD RSP,0x30
00d36cec  5d                      POP RBP
00d36ced  c3                      RET
00d36cee  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d36cf3  e848b073ff              CALL 0x00471d40
00d36cf8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d36cfd  eb81                    JMP 0x00d36c80
