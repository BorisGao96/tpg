// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).Close.func1
// function_id: FUNC-0xd308c0
// entry: 0xd308c0  body_end(excl): 0xd30902
// instructions: 21

00d308c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d308c4  7625                    JBE 0x00d308eb
00d308c6  55                      PUSH RBP
00d308c7  4889e5                  MOV RBP,RSP
00d308ca  4883ec08                SUB RSP,0x8
00d308ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d308d2  4d85e4                  TEST R12,R12
00d308d5  751b                    JNZ 0x00d308f2
00d308d7  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d308db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d308e0  e8fbfa74ff              CALL 0x004803e0
00d308e5  4883c408                ADD RSP,0x8
00d308e9  5d                      POP RBP
00d308ea  c3                      RET
00d308eb  e8501474ff              CALL 0x00471d40
00d308f0  ebce                    JMP 0x00d308c0
00d308f2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d308f7  4d392c24                CMP qword ptr [R12],R13
00d308fb  75da                    JNZ 0x00d308d7
00d308fd  49892424                MOV qword ptr [R12],RSP
00d30901  ebd4                    JMP 0x00d308d7
