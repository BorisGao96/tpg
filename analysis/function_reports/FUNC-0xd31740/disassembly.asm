// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).addSubscriber.func1
// function_id: FUNC-0xd31740
// entry: 0xd31740  body_end(excl): 0xd3178c
// instructions: 25

00d31740  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31744  762f                    JBE 0x00d31775
00d31746  55                      PUSH RBP
00d31747  4889e5                  MOV RBP,RSP
00d3174a  4883ec18                SUB RSP,0x18
00d3174e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d31752  4d85e4                  TEST R12,R12
00d31755  7525                    JNZ 0x00d3177c
00d31757  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d3175b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d3175f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d31763  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00d31767  488b3e                  MOV RDI,qword ptr [RSI]
00d3176a  4889f2                  MOV RDX,RSI
00d3176d  ffd7                    CALL RDI
00d3176f  4883c418                ADD RSP,0x18
00d31773  5d                      POP RBP
00d31774  c3                      RET
00d31775  e8c60574ff              CALL 0x00471d40
00d3177a  ebc4                    JMP 0x00d31740
00d3177c  4c8d6c2428              LEA R13,[RSP + 0x28]
00d31781  4d392c24                CMP qword ptr [R12],R13
00d31785  75d0                    JNZ 0x00d31757
00d31787  49892424                MOV qword ptr [R12],RSP
00d3178b  ebca                    JMP 0x00d31757
