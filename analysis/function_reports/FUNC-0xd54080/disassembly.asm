// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1.1
// function_id: FUNC-0xd54080
// entry: 0xd54080  body_end(excl): 0xd540c2
// instructions: 22

00d54080  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d54084  7625                    JBE 0x00d540ab
00d54086  55                      PUSH RBP
00d54087  4889e5                  MOV RBP,RSP
00d5408a  4883ec08                SUB RSP,0x8
00d5408e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d54092  4d85e4                  TEST R12,R12
00d54095  751b                    JNZ 0x00d540b2
00d54097  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d5409b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d5409f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d540a3  ffd1                    CALL RCX
00d540a5  4883c408                ADD RSP,0x8
00d540a9  5d                      POP RBP
00d540aa  c3                      RET
00d540ab  e890dc71ff              CALL 0x00471d40
00d540b0  ebce                    JMP 0x00d54080
00d540b2  4c8d6c2418              LEA R13,[RSP + 0x18]
00d540b7  4d392c24                CMP qword ptr [R12],R13
00d540bb  75da                    JNZ 0x00d54097
00d540bd  49892424                MOV qword ptr [R12],RSP
00d540c1  ebd4                    JMP 0x00d54097
