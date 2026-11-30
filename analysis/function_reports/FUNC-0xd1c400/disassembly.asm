// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/log::app/internal/pkg/log.New.func4
// function_id: FUNC-0xd1c400
// entry: 0xd1c400  body_end(excl): 0xd1c442
// instructions: 21

00d1c400  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1c404  7625                    JBE 0x00d1c42b
00d1c406  55                      PUSH RBP
00d1c407  4889e5                  MOV RBP,RSP
00d1c40a  4883ec08                SUB RSP,0x8
00d1c40e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d1c412  4d85e4                  TEST R12,R12
00d1c415  751b                    JNZ 0x00d1c432
00d1c417  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d1c41b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1c420  e8fb2a76ff              CALL 0x0047ef20
00d1c425  4883c408                ADD RSP,0x8
00d1c429  5d                      POP RBP
00d1c42a  c3                      RET
00d1c42b  e8105975ff              CALL 0x00471d40
00d1c430  ebce                    JMP 0x00d1c400
00d1c432  4c8d6c2418              LEA R13,[RSP + 0x18]
00d1c437  4d392c24                CMP qword ptr [R12],R13
00d1c43b  75da                    JNZ 0x00d1c417
00d1c43d  49892424                MOV qword ptr [R12],RSP
00d1c441  ebd4                    JMP 0x00d1c417
