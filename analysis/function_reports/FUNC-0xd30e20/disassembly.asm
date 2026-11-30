// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).RemoveStream.func1
// function_id: FUNC-0xd30e20
// entry: 0xd30e20  body_end(excl): 0xd30e62
// instructions: 21

00d30e20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d30e24  7625                    JBE 0x00d30e4b
00d30e26  55                      PUSH RBP
00d30e27  4889e5                  MOV RBP,RSP
00d30e2a  4883ec08                SUB RSP,0x8
00d30e2e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d30e32  4d85e4                  TEST R12,R12
00d30e35  751b                    JNZ 0x00d30e52
00d30e37  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d30e3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d30e40  e89bf574ff              CALL 0x004803e0
00d30e45  4883c408                ADD RSP,0x8
00d30e49  5d                      POP RBP
00d30e4a  c3                      RET
00d30e4b  e8f00e74ff              CALL 0x00471d40
00d30e50  ebce                    JMP 0x00d30e20
00d30e52  4c8d6c2418              LEA R13,[RSP + 0x18]
00d30e57  4d392c24                CMP qword ptr [R12],R13
00d30e5b  75da                    JNZ 0x00d30e37
00d30e5d  49892424                MOV qword ptr [R12],RSP
00d30e61  ebd4                    JMP 0x00d30e37
