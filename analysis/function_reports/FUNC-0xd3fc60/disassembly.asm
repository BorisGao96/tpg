// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).DeleteFile.func2
// function_id: FUNC-0xd3fc60
// entry: 0xd3fc60  body_end(excl): 0xd3fca2
// instructions: 22

00d3fc60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3fc64  7625                    JBE 0x00d3fc8b
00d3fc66  55                      PUSH RBP
00d3fc67  4889e5                  MOV RBP,RSP
00d3fc6a  4883ec08                SUB RSP,0x8
00d3fc6e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3fc72  4d85e4                  TEST R12,R12
00d3fc75  751b                    JNZ 0x00d3fc92
00d3fc77  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3fc7b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3fc7f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3fc83  ffd1                    CALL RCX
00d3fc85  4883c408                ADD RSP,0x8
00d3fc89  5d                      POP RBP
00d3fc8a  c3                      RET
00d3fc8b  e8b02073ff              CALL 0x00471d40
00d3fc90  ebce                    JMP 0x00d3fc60
00d3fc92  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3fc97  4d392c24                CMP qword ptr [R12],R13
00d3fc9b  75da                    JNZ 0x00d3fc77
00d3fc9d  49892424                MOV qword ptr [R12],RSP
00d3fca1  ebd4                    JMP 0x00d3fc77
