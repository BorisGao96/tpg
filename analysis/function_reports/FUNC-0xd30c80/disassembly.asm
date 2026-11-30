// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).CreateStream.func1
// function_id: FUNC-0xd30c80
// entry: 0xd30c80  body_end(excl): 0xd30cc2
// instructions: 21

00d30c80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d30c84  7625                    JBE 0x00d30cab
00d30c86  55                      PUSH RBP
00d30c87  4889e5                  MOV RBP,RSP
00d30c8a  4883ec08                SUB RSP,0x8
00d30c8e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d30c92  4d85e4                  TEST R12,R12
00d30c95  751b                    JNZ 0x00d30cb2
00d30c97  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d30c9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d30ca0  e83bf774ff              CALL 0x004803e0
00d30ca5  4883c408                ADD RSP,0x8
00d30ca9  5d                      POP RBP
00d30caa  c3                      RET
00d30cab  e8901074ff              CALL 0x00471d40
00d30cb0  ebce                    JMP 0x00d30c80
00d30cb2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d30cb7  4d392c24                CMP qword ptr [R12],R13
00d30cbb  75da                    JNZ 0x00d30c97
00d30cbd  49892424                MOV qword ptr [R12],RSP
00d30cc1  ebd4                    JMP 0x00d30c97
