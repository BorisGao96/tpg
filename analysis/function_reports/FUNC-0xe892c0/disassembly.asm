// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser.func1.2
// function_id: FUNC-0xe892c0
// entry: 0xe892c0  body_end(excl): 0xe89302
// instructions: 21

00e892c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e892c4  7625                    JBE 0x00e892eb
00e892c6  55                      PUSH RBP
00e892c7  4889e5                  MOV RBP,RSP
00e892ca  4883ec08                SUB RSP,0x8
00e892ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e892d2  4d85e4                  TEST R12,R12
00e892d5  751b                    JNZ 0x00e892f2
00e892d7  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e892db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e892e0  e87b735fff              CALL 0x00480660
00e892e5  4883c408                ADD RSP,0x8
00e892e9  5d                      POP RBP
00e892ea  c3                      RET
00e892eb  e8508a5eff              CALL 0x00471d40
00e892f0  ebce                    JMP 0x00e892c0
00e892f2  4c8d6c2418              LEA R13,[RSP + 0x18]
00e892f7  4d392c24                CMP qword ptr [R12],R13
00e892fb  75da                    JNZ 0x00e892d7
00e892fd  49892424                MOV qword ptr [R12],RSP
00e89301  ebd4                    JMP 0x00e892d7
