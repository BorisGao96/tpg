// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFile.func2
// function_id: FUNC-0xd3f060
// entry: 0xd3f060  body_end(excl): 0xd3f0a2
// instructions: 22

00d3f060  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3f064  7625                    JBE 0x00d3f08b
00d3f066  55                      PUSH RBP
00d3f067  4889e5                  MOV RBP,RSP
00d3f06a  4883ec08                SUB RSP,0x8
00d3f06e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3f072  4d85e4                  TEST R12,R12
00d3f075  751b                    JNZ 0x00d3f092
00d3f077  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3f07b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3f07f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3f083  ffd1                    CALL RCX
00d3f085  4883c408                ADD RSP,0x8
00d3f089  5d                      POP RBP
00d3f08a  c3                      RET
00d3f08b  e8b02c73ff              CALL 0x00471d40
00d3f090  ebce                    JMP 0x00d3f060
00d3f092  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3f097  4d392c24                CMP qword ptr [R12],R13
00d3f09b  75da                    JNZ 0x00d3f077
00d3f09d  49892424                MOV qword ptr [R12],RSP
00d3f0a1  ebd4                    JMP 0x00d3f077
