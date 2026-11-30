// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).UploadFile.func1
// function_id: FUNC-0xd3d900
// entry: 0xd3d900  body_end(excl): 0xd3d942
// instructions: 22

00d3d900  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3d904  7625                    JBE 0x00d3d92b
00d3d906  55                      PUSH RBP
00d3d907  4889e5                  MOV RBP,RSP
00d3d90a  4883ec08                SUB RSP,0x8
00d3d90e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3d912  4d85e4                  TEST R12,R12
00d3d915  751b                    JNZ 0x00d3d932
00d3d917  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3d91b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3d91f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3d923  ffd1                    CALL RCX
00d3d925  4883c408                ADD RSP,0x8
00d3d929  5d                      POP RBP
00d3d92a  c3                      RET
00d3d92b  e8104473ff              CALL 0x00471d40
00d3d930  ebce                    JMP 0x00d3d900
00d3d932  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3d937  4d392c24                CMP qword ptr [R12],R13
00d3d93b  75da                    JNZ 0x00d3d917
00d3d93d  49892424                MOV qword ptr [R12],RSP
00d3d941  ebd4                    JMP 0x00d3d917
