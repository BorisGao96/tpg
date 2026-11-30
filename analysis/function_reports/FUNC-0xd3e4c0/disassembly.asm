// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).ListFiles.func1
// function_id: FUNC-0xd3e4c0
// entry: 0xd3e4c0  body_end(excl): 0xd3e502
// instructions: 22

00d3e4c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3e4c4  7625                    JBE 0x00d3e4eb
00d3e4c6  55                      PUSH RBP
00d3e4c7  4889e5                  MOV RBP,RSP
00d3e4ca  4883ec08                SUB RSP,0x8
00d3e4ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3e4d2  4d85e4                  TEST R12,R12
00d3e4d5  751b                    JNZ 0x00d3e4f2
00d3e4d7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3e4db  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3e4df  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3e4e3  ffd1                    CALL RCX
00d3e4e5  4883c408                ADD RSP,0x8
00d3e4e9  5d                      POP RBP
00d3e4ea  c3                      RET
00d3e4eb  e8503873ff              CALL 0x00471d40
00d3e4f0  ebce                    JMP 0x00d3e4c0
00d3e4f2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3e4f7  4d392c24                CMP qword ptr [R12],R13
00d3e4fb  75da                    JNZ 0x00d3e4d7
00d3e4fd  49892424                MOV qword ptr [R12],RSP
00d3e501  ebd4                    JMP 0x00d3e4d7
