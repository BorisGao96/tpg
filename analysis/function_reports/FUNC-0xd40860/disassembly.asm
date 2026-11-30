// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent.func2
// function_id: FUNC-0xd40860
// entry: 0xd40860  body_end(excl): 0xd408a2
// instructions: 22

00d40860  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d40864  7625                    JBE 0x00d4088b
00d40866  55                      PUSH RBP
00d40867  4889e5                  MOV RBP,RSP
00d4086a  4883ec08                SUB RSP,0x8
00d4086e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d40872  4d85e4                  TEST R12,R12
00d40875  751b                    JNZ 0x00d40892
00d40877  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d4087b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d4087f  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d40883  ffd1                    CALL RCX
00d40885  4883c408                ADD RSP,0x8
00d40889  5d                      POP RBP
00d4088a  c3                      RET
00d4088b  e8b01473ff              CALL 0x00471d40
00d40890  ebce                    JMP 0x00d40860
00d40892  4c8d6c2418              LEA R13,[RSP + 0x18]
00d40897  4d392c24                CMP qword ptr [R12],R13
00d4089b  75da                    JNZ 0x00d40877
00d4089d  49892424                MOV qword ptr [R12],RSP
00d408a1  ebd4                    JMP 0x00d40877
