// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.2
// function_id: FUNC-0xd2b680
// entry: 0xd2b680  body_end(excl): 0xd2b6c2
// instructions: 21

00d2b680  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2b684  7625                    JBE 0x00d2b6ab
00d2b686  55                      PUSH RBP
00d2b687  4889e5                  MOV RBP,RSP
00d2b68a  4883ec08                SUB RSP,0x8
00d2b68e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d2b692  4d85e4                  TEST R12,R12
00d2b695  751b                    JNZ 0x00d2b6b2
00d2b697  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d2b69b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2b6a0  e8bb4f75ff              CALL 0x00480660
00d2b6a5  4883c408                ADD RSP,0x8
00d2b6a9  5d                      POP RBP
00d2b6aa  c3                      RET
00d2b6ab  e8906674ff              CALL 0x00471d40
00d2b6b0  ebce                    JMP 0x00d2b680
00d2b6b2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d2b6b7  4d392c24                CMP qword ptr [R12],R13
00d2b6bb  75da                    JNZ 0x00d2b697
00d2b6bd  49892424                MOV qword ptr [R12],RSP
00d2b6c1  ebd4                    JMP 0x00d2b697
