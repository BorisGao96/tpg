// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser.func2
// function_id: FUNC-0xe890e0
// entry: 0xe890e0  body_end(excl): 0xe8912c
// instructions: 25

00e890e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e890e4  762f                    JBE 0x00e89115
00e890e6  55                      PUSH RBP
00e890e7  4889e5                  MOV RBP,RSP
00e890ea  4883ec18                SUB RSP,0x18
00e890ee  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e890f2  4d85e4                  TEST R12,R12
00e890f5  7525                    JNZ 0x00e8911c
00e890f7  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e890fb  488b3e                  MOV RDI,qword ptr [RSI]
00e890fe  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e89102  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e89106  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00e8910a  4889f2                  MOV RDX,RSI
00e8910d  ffd7                    CALL RDI
00e8910f  4883c418                ADD RSP,0x18
00e89113  5d                      POP RBP
00e89114  c3                      RET
00e89115  e8268c5eff              CALL 0x00471d40
00e8911a  ebc4                    JMP 0x00e890e0
00e8911c  4c8d6c2428              LEA R13,[RSP + 0x28]
00e89121  4d392c24                CMP qword ptr [R12],R13
00e89125  75d0                    JNZ 0x00e890f7
00e89127  49892424                MOV qword ptr [R12],RSP
00e8912b  ebca                    JMP 0x00e890f7
