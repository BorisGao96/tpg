// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.1
// function_id: FUNC-0xd2d920
// entry: 0xd2d920  body_end(excl): 0xd2d962
// instructions: 22

00d2d920  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2d924  7625                    JBE 0x00d2d94b
00d2d926  55                      PUSH RBP
00d2d927  4889e5                  MOV RBP,RSP
00d2d92a  4883ec08                SUB RSP,0x8
00d2d92e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d2d932  4d85e4                  TEST R12,R12
00d2d935  751b                    JNZ 0x00d2d952
00d2d937  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d2d93b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d2d93f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d2d943  ffd1                    CALL RCX
00d2d945  4883c408                ADD RSP,0x8
00d2d949  5d                      POP RBP
00d2d94a  c3                      RET
00d2d94b  e8f04374ff              CALL 0x00471d40
00d2d950  ebce                    JMP 0x00d2d920
00d2d952  4c8d6c2418              LEA R13,[RSP + 0x18]
00d2d957  4d392c24                CMP qword ptr [R12],R13
00d2d95b  75da                    JNZ 0x00d2d937
00d2d95d  49892424                MOV qword ptr [R12],RSP
00d2d961  ebd4                    JMP 0x00d2d937
