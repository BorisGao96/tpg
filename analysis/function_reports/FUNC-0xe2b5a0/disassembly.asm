// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1.1
// function_id: FUNC-0xe2b5a0
// entry: 0xe2b5a0  body_end(excl): 0xe2b602
// instructions: 29

00e2b5a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e2b5a4  7645                    JBE 0x00e2b5eb
00e2b5a6  55                      PUSH RBP
00e2b5a7  4889e5                  MOV RBP,RSP
00e2b5aa  4883ec48                SUB RSP,0x48
00e2b5ae  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e2b5b2  4d85e4                  TEST R12,R12
00e2b5b5  753b                    JNZ 0x00e2b5f2
00e2b5b7  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e2b5bb  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e2b5bf  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e2b5c3  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00e2b5c7  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00e2b5cb  4c8b4230                MOV R8,qword ptr [RDX + 0x30]
00e2b5cf  4c8b4a38                MOV R9,qword ptr [RDX + 0x38]
00e2b5d3  4c8b5240                MOV R10,qword ptr [RDX + 0x40]
00e2b5d7  4c8b5a48                MOV R11,qword ptr [RDX + 0x48]
00e2b5db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e2b5e0  e87b22efff              CALL 0x00d1d860
00e2b5e5  4883c448                ADD RSP,0x48
00e2b5e9  5d                      POP RBP
00e2b5ea  c3                      RET
00e2b5eb  e8506764ff              CALL 0x00471d40
00e2b5f0  ebae                    JMP 0x00e2b5a0
00e2b5f2  4c8d6c2458              LEA R13,[RSP + 0x58]
00e2b5f7  4d392c24                CMP qword ptr [R12],R13
00e2b5fb  75ba                    JNZ 0x00e2b5b7
00e2b5fd  49892424                MOV qword ptr [R12],RSP
00e2b601  ebb4                    JMP 0x00e2b5b7
