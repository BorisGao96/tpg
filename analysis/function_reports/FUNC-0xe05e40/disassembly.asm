// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func5
// function_id: FUNC-0xe05e40
// entry: 0xe05e40  body_end(excl): 0xe05e9d
// instructions: 21

00e05e40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e05e44  7651                    JBE 0x00e05e97
00e05e46  55                      PUSH RBP
00e05e47  4889e5                  MOV RBP,RSP
00e05e4a  4883ec28                SUB RSP,0x28
00e05e4e  66440fd67c2420          MOVQ qword ptr [RSP + 0x20],XMM15
00e05e55  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05e5a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e05e5e  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e05e62  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e05e66  488d159babbb00          LEA RDX,[0x19c0a08]
00e05e6d  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e05e72  c644241f01              MOV byte ptr [RSP + 0x1f],0x1
00e05e77  e844100000              CALL 0x00e06ec0
00e05e7c  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05e81  e8ba420200              CALL 0x00e2a140
00e05e86  4883c428                ADD RSP,0x28
00e05e8a  5d                      POP RBP
00e05e8b  c3                      RET
00e05e97  e8a4be66ff              CALL 0x00471d40
00e05e9c  eba2                    JMP 0x00e05e40
