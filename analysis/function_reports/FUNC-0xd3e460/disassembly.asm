// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).ListFiles.func2
// function_id: FUNC-0xd3e460
// entry: 0xd3e460  body_end(excl): 0xd3e4a2
// instructions: 22

00d3e460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3e464  7625                    JBE 0x00d3e48b
00d3e466  55                      PUSH RBP
00d3e467  4889e5                  MOV RBP,RSP
00d3e46a  4883ec08                SUB RSP,0x8
00d3e46e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3e472  4d85e4                  TEST R12,R12
00d3e475  751b                    JNZ 0x00d3e492
00d3e477  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3e47b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3e47f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3e483  ffd1                    CALL RCX
00d3e485  4883c408                ADD RSP,0x8
00d3e489  5d                      POP RBP
00d3e48a  c3                      RET
00d3e48b  e8b03873ff              CALL 0x00471d40
00d3e490  ebce                    JMP 0x00d3e460
00d3e492  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3e497  4d392c24                CMP qword ptr [R12],R13
00d3e49b  75da                    JNZ 0x00d3e477
00d3e49d  49892424                MOV qword ptr [R12],RSP
00d3e4a1  ebd4                    JMP 0x00d3e477
