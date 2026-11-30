// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).DeleteFile.func1
// function_id: FUNC-0xd3fcc0
// entry: 0xd3fcc0  body_end(excl): 0xd3fd02
// instructions: 22

00d3fcc0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d3fcc4  7625                    JBE 0x00d3fceb
00d3fcc6  55                      PUSH RBP
00d3fcc7  4889e5                  MOV RBP,RSP
00d3fcca  4883ec08                SUB RSP,0x8
00d3fcce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d3fcd2  4d85e4                  TEST R12,R12
00d3fcd5  751b                    JNZ 0x00d3fcf2
00d3fcd7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3fcdb  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3fcdf  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3fce3  ffd1                    CALL RCX
00d3fce5  4883c408                ADD RSP,0x8
00d3fce9  5d                      POP RBP
00d3fcea  c3                      RET
00d3fceb  e8502073ff              CALL 0x00471d40
00d3fcf0  ebce                    JMP 0x00d3fcc0
00d3fcf2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d3fcf7  4d392c24                CMP qword ptr [R12],R13
00d3fcfb  75da                    JNZ 0x00d3fcd7
00d3fcfd  49892424                MOV qword ptr [R12],RSP
00d3fd01  ebd4                    JMP 0x00d3fcd7
