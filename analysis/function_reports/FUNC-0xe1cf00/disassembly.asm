// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2
// function_id: FUNC-0xe1cf00
// entry: 0xe1cf00  body_end(excl): 0xe1cf4b
// instructions: 25

00e1cf00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e1cf04  762b                    JBE 0x00e1cf31
00e1cf06  55                      PUSH RBP
00e1cf07  4889e5                  MOV RBP,RSP
00e1cf0a  4883ec10                SUB RSP,0x10
00e1cf0e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00e1cf12  4d85e4                  TEST R12,R12
00e1cf15  7521                    JNZ 0x00e1cf38
00e1cf17  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e1cf1b  488b31                  MOV RSI,qword ptr [RCX]
00e1cf1e  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e1cf22  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e1cf26  4889ca                  MOV RDX,RCX
00e1cf29  ffd6                    CALL RSI
00e1cf2b  4883c410                ADD RSP,0x10
00e1cf2f  5d                      POP RBP
00e1cf30  c3                      RET
00e1cf31  e80a4e65ff              CALL 0x00471d40
00e1cf36  ebc8                    JMP 0x00e1cf00
00e1cf38  4c8d6c2420              LEA R13,[RSP + 0x20]
00e1cf3d  0f1f00                  NOP dword ptr [RAX]
00e1cf40  4d392c24                CMP qword ptr [R12],R13
00e1cf44  75d1                    JNZ 0x00e1cf17
00e1cf46  49892424                MOV qword ptr [R12],RSP
00e1cf4a  ebcb                    JMP 0x00e1cf17
