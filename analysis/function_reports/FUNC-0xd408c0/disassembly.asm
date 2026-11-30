// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent.func1
// function_id: FUNC-0xd408c0
// entry: 0xd408c0  body_end(excl): 0xd40902
// instructions: 22

00d408c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d408c4  7625                    JBE 0x00d408eb
00d408c6  55                      PUSH RBP
00d408c7  4889e5                  MOV RBP,RSP
00d408ca  4883ec08                SUB RSP,0x8
00d408ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d408d2  4d85e4                  TEST R12,R12
00d408d5  751b                    JNZ 0x00d408f2
00d408d7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d408db  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d408df  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d408e3  ffd1                    CALL RCX
00d408e5  4883c408                ADD RSP,0x8
00d408e9  5d                      POP RBP
00d408ea  c3                      RET
00d408eb  e8501473ff              CALL 0x00471d40
00d408f0  ebce                    JMP 0x00d408c0
00d408f2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d408f7  4d392c24                CMP qword ptr [R12],R13
00d408fb  75da                    JNZ 0x00d408d7
00d408fd  49892424                MOV qword ptr [R12],RSP
00d40901  ebd4                    JMP 0x00d408d7
