// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func2
// function_id: FUNC-0xe24200
// entry: 0xe24200  body_end(excl): 0xe24244
// instructions: 23

00e24200  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e24204  7627                    JBE 0x00e2422d
00e24206  55                      PUSH RBP
00e24207  4889e5                  MOV RBP,RSP
00e2420a  4883ec08                SUB RSP,0x8
00e2420e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e24212  4d85e4                  TEST R12,R12
00e24215  751d                    JNZ 0x00e24234
00e24217  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e2421b  488b19                  MOV RBX,qword ptr [RCX]
00e2421e  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e24222  4889ca                  MOV RDX,RCX
00e24225  ffd3                    CALL RBX
00e24227  4883c408                ADD RSP,0x8
00e2422b  5d                      POP RBP
00e2422c  c3                      RET
00e2422d  e80edb64ff              CALL 0x00471d40
00e24232  ebcc                    JMP 0x00e24200
00e24234  4c8d6c2418              LEA R13,[RSP + 0x18]
00e24239  4d392c24                CMP qword ptr [R12],R13
00e2423d  75d8                    JNZ 0x00e24217
00e2423f  49892424                MOV qword ptr [R12],RSP
00e24243  ebd2                    JMP 0x00e24217
