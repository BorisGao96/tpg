// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.ClientRequestHeader.func3
// function_id: FUNC-0xd51c80
// entry: 0xd51c80  body_end(excl): 0xd51cfe
// instructions: 33

00d51c80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d51c84  7668                    JBE 0x00d51cee
00d51c86  55                      PUSH RBP
00d51c87  4889e5                  MOV RBP,RSP
00d51c8a  4883ec30                SUB RSP,0x30
00d51c8e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d51c92  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d51c96  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00d51c9a  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d51c9f  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d51ca3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d51ca7  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d51cac  488d05ada52300          LEA RAX,[0xf8c260]
00d51cb3  e8a8616cff              CALL 0x00417e60
00d51cb8  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d51cbd  48895008                MOV qword ptr [RAX + 0x8],RDX
00d51cc1  833d1879540100          CMP dword ptr [0x022995e0],0x0
00d51cc8  7507                    JNZ 0x00d51cd1
00d51cca  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d51ccf  eb14                    JMP 0x00d51ce5
00d51cd1  e8ea1f72ff              CALL 0x00473cc0
00d51cd6  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d51cdb  49890b                  MOV qword ptr [R11],RCX
00d51cde  488b10                  MOV RDX,qword ptr [RAX]
00d51ce1  49895308                MOV qword ptr [R11 + 0x8],RDX
00d51ce5  488908                  MOV qword ptr [RAX],RCX
00d51ce8  4883c430                ADD RSP,0x30
00d51cec  5d                      POP RBP
00d51ced  c3                      RET
00d51cee  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d51cf3  e8480072ff              CALL 0x00471d40
00d51cf8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d51cfd  eb81                    JMP 0x00d51c80
