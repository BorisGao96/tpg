// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).UploadFile.func2
// function_id: FUNC-0xd3d8a0
// entry: 0xd3d8a0  body_end(excl): 0xd3d8e2
// instructions: 22

00d3d8a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3d8a4  7625                    JBE 0x00d3d8cb
00d3d8a6  55                      PUSH RBP
00d3d8a7  4889e5                  MOV RBP,RSP
00d3d8aa  4883ec08                SUB RSP,0x8
00d3d8ae  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3d8b2  4d85e4                  TEST R12,R12
00d3d8b5  751b                    JNZ 0x00d3d8d2
00d3d8b7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3d8bb  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3d8bf  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3d8c3  ffd1                    CALL RCX
00d3d8c5  4883c408                ADD RSP,0x8
00d3d8c9  5d                      POP RBP
00d3d8ca  c3                      RET
00d3d8cb  e8704473ff              CALL 0x00471d40
00d3d8d0  ebce                    JMP 0x00d3d8a0
00d3d8d2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3d8d7  4d392c24                CMP qword ptr [R12],R13
00d3d8db  75da                    JNZ 0x00d3d8b7
00d3d8dd  49892424                MOV qword ptr [R12],RSP
00d3d8e1  ebd4                    JMP 0x00d3d8b7
