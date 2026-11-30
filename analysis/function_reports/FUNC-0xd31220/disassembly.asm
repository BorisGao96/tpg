// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).getStream.func1
// function_id: FUNC-0xd31220
// entry: 0xd31220  body_end(excl): 0xd31262
// instructions: 21

00d31220  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31224  7625                    JBE 0x00d3124b
00d31226  55                      PUSH RBP
00d31227  4889e5                  MOV RBP,RSP
00d3122a  4883ec08                SUB RSP,0x8
00d3122e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d31232  4d85e4                  TEST R12,R12
00d31235  751b                    JNZ 0x00d31252
00d31237  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d3123b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d31240  e87bef74ff              CALL 0x004801c0
00d31245  4883c408                ADD RSP,0x8
00d31249  5d                      POP RBP
00d3124a  c3                      RET
00d3124b  e8f00a74ff              CALL 0x00471d40
00d31250  ebce                    JMP 0x00d31220
00d31252  4c8d6c2418              LEA R13,[RSP + 0x18]
00d31257  4d392c24                CMP qword ptr [R12],R13
00d3125b  75da                    JNZ 0x00d31237
00d3125d  49892424                MOV qword ptr [R12],RSP
00d31261  ebd4                    JMP 0x00d31237
