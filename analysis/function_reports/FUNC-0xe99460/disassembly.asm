// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1.2
// function_id: FUNC-0xe99460
// entry: 0xe99460  body_end(excl): 0xe994a2
// instructions: 21

00e99460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e99464  7625                    JBE 0x00e9948b
00e99466  55                      PUSH RBP
00e99467  4889e5                  MOV RBP,RSP
00e9946a  4883ec08                SUB RSP,0x8
00e9946e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e99472  4d85e4                  TEST R12,R12
00e99475  751b                    JNZ 0x00e99492
00e99477  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e9947b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e99480  e8db715eff              CALL 0x00480660
00e99485  4883c408                ADD RSP,0x8
00e99489  5d                      POP RBP
00e9948a  c3                      RET
00e9948b  e8b0885dff              CALL 0x00471d40
00e99490  ebce                    JMP 0x00e99460
00e99492  4c8d6c2418              LEA R13,[RSP + 0x18]
00e99497  4d392c24                CMP qword ptr [R12],R13
00e9949b  75da                    JNZ 0x00e99477
00e9949d  49892424                MOV qword ptr [R12],RSP
00e994a1  ebd4                    JMP 0x00e99477
