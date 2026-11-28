// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew.func2
// function_id: FUNC-0xe219c0
// entry: 0xe219c0  body_end(excl): 0xe21a04
// instructions: 23

00e219c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e219c4  7627                    JBE 0x00e219ed
00e219c6  55                      PUSH RBP
00e219c7  4889e5                  MOV RBP,RSP
00e219ca  4883ec08                SUB RSP,0x8
00e219ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e219d2  4d85e4                  TEST R12,R12
00e219d5  751d                    JNZ 0x00e219f4
00e219d7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e219db  488b19                  MOV RBX,qword ptr [RCX]
00e219de  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e219e2  4889ca                  MOV RDX,RCX
00e219e5  ffd3                    CALL RBX
00e219e7  4883c408                ADD RSP,0x8
00e219eb  5d                      POP RBP
00e219ec  c3                      RET
00e219ed  e84e0365ff              CALL 0x00471d40
00e219f2  ebcc                    JMP 0x00e219c0
00e219f4  4c8d6c2418              LEA R13,[RSP + 0x18]
00e219f9  4d392c24                CMP qword ptr [R12],R13
00e219fd  75d8                    JNZ 0x00e219d7
00e219ff  49892424                MOV qword ptr [R12],RSP
00e21a03  ebd2                    JMP 0x00e219d7
