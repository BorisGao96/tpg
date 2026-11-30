// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run.func2
// function_id: FUNC-0xd31460
// entry: 0xd31460  body_end(excl): 0xd314a4
// instructions: 23

00d31460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31464  7627                    JBE 0x00d3148d
00d31466  55                      PUSH RBP
00d31467  4889e5                  MOV RBP,RSP
00d3146a  4883ec08                SUB RSP,0x8
00d3146e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d31472  4d85e4                  TEST R12,R12
00d31475  751d                    JNZ 0x00d31494
00d31477  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d3147b  488b19                  MOV RBX,qword ptr [RCX]
00d3147e  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d31482  4889ca                  MOV RDX,RCX
00d31485  ffd3                    CALL RBX
00d31487  4883c408                ADD RSP,0x8
00d3148b  5d                      POP RBP
00d3148c  c3                      RET
00d3148d  e8ae0874ff              CALL 0x00471d40
00d31492  ebcc                    JMP 0x00d31460
00d31494  4c8d6c2418              LEA R13,[RSP + 0x18]
00d31499  4d392c24                CMP qword ptr [R12],R13
00d3149d  75d8                    JNZ 0x00d31477
00d3149f  49892424                MOV qword ptr [R12],RSP
00d314a3  ebd2                    JMP 0x00d31477
