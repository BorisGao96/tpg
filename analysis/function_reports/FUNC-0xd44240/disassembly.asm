// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/robot_repo::app/internal/web/repository/api_repo/robot_repo.(*repo).SendMessage.func1
// function_id: FUNC-0xd44240
// entry: 0xd44240  body_end(excl): 0xd44282
// instructions: 22

00d44240  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d44244  7625                    JBE 0x00d4426b
00d44246  55                      PUSH RBP
00d44247  4889e5                  MOV RBP,RSP
00d4424a  4883ec08                SUB RSP,0x8
00d4424e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d44252  4d85e4                  TEST R12,R12
00d44255  751b                    JNZ 0x00d44272
00d44257  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d4425b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d4425f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d44263  ffd1                    CALL RCX
00d44265  4883c408                ADD RSP,0x8
00d44269  5d                      POP RBP
00d4426a  c3                      RET
00d4426b  e8d0da72ff              CALL 0x00471d40
00d44270  ebce                    JMP 0x00d44240
00d44272  4c8d6c2418              LEA R13,[RSP + 0x18]
00d44277  4d392c24                CMP qword ptr [R12],R13
00d4427b  75da                    JNZ 0x00d44257
00d4427d  49892424                MOV qword ptr [R12],RSP
00d44281  ebd4                    JMP 0x00d44257
