// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResultNotStream.func1
// function_id: FUNC-0xd3ae40
// entry: 0xd3ae40  body_end(excl): 0xd3ae82
// instructions: 22

00d3ae40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3ae44  7625                    JBE 0x00d3ae6b
00d3ae46  55                      PUSH RBP
00d3ae47  4889e5                  MOV RBP,RSP
00d3ae4a  4883ec08                SUB RSP,0x8
00d3ae4e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3ae52  4d85e4                  TEST R12,R12
00d3ae55  751b                    JNZ 0x00d3ae72
00d3ae57  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3ae5b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3ae5f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3ae63  ffd1                    CALL RCX
00d3ae65  4883c408                ADD RSP,0x8
00d3ae69  5d                      POP RBP
00d3ae6a  c3                      RET
00d3ae6b  e8d06e73ff              CALL 0x00471d40
00d3ae70  ebce                    JMP 0x00d3ae40
00d3ae72  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3ae77  4d392c24                CMP qword ptr [R12],R13
00d3ae7b  75da                    JNZ 0x00d3ae57
00d3ae7d  49892424                MOV qword ptr [R12],RSP
00d3ae81  ebd4                    JMP 0x00d3ae57
