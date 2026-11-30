// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run.func1.1
// function_id: FUNC-0xd31e20
// entry: 0xd31e20  body_end(excl): 0xd31e6c
// instructions: 25

00d31e20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31e24  762f                    JBE 0x00d31e55
00d31e26  55                      PUSH RBP
00d31e27  4889e5                  MOV RBP,RSP
00d31e2a  4883ec18                SUB RSP,0x18
00d31e2e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d31e32  4d85e4                  TEST R12,R12
00d31e35  7525                    JNZ 0x00d31e5c
00d31e37  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d31e3b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d31e3f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d31e43  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00d31e47  488b3e                  MOV RDI,qword ptr [RSI]
00d31e4a  4889f2                  MOV RDX,RSI
00d31e4d  ffd7                    CALL RDI
00d31e4f  4883c418                ADD RSP,0x18
00d31e53  5d                      POP RBP
00d31e54  c3                      RET
00d31e55  e8e6fe73ff              CALL 0x00471d40
00d31e5a  ebc4                    JMP 0x00d31e20
00d31e5c  4c8d6c2428              LEA R13,[RSP + 0x28]
00d31e61  4d392c24                CMP qword ptr [R12],R13
00d31e65  75d0                    JNZ 0x00d31e37
00d31e67  49892424                MOV qword ptr [R12],RSP
00d31e6b  ebca                    JMP 0x00d31e37
