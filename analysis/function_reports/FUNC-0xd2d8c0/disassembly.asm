// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.2
// function_id: FUNC-0xd2d8c0
// entry: 0xd2d8c0  body_end(excl): 0xd2d902
// instructions: 22

00d2d8c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2d8c4  7625                    JBE 0x00d2d8eb
00d2d8c6  55                      PUSH RBP
00d2d8c7  4889e5                  MOV RBP,RSP
00d2d8ca  4883ec08                SUB RSP,0x8
00d2d8ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d2d8d2  4d85e4                  TEST R12,R12
00d2d8d5  751b                    JNZ 0x00d2d8f2
00d2d8d7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d2d8db  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d2d8df  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d2d8e3  ffd1                    CALL RCX
00d2d8e5  4883c408                ADD RSP,0x8
00d2d8e9  5d                      POP RBP
00d2d8ea  c3                      RET
00d2d8eb  e8504474ff              CALL 0x00471d40
00d2d8f0  ebce                    JMP 0x00d2d8c0
00d2d8f2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d2d8f7  4d392c24                CMP qword ptr [R12],R13
00d2d8fb  75da                    JNZ 0x00d2d8d7
00d2d8fd  49892424                MOV qword ptr [R12],RSP
00d2d901  ebd4                    JMP 0x00d2d8d7
